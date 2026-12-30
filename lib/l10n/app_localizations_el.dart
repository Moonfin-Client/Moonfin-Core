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
  String get animeMarkerMixed => 'Μεικτό';

  @override
  String get animeMarkerAnimeCanon => 'Anime Canon';

  @override
  String get animeMarkerMangaCanon => 'Manga Canon';

  @override
  String get animeMarkerSubbed => 'Υποτιτλισμένο';

  @override
  String get animeMarkerDubbed => 'Μεταγλωττισμένο';

  @override
  String get animeMarkerSubbedAndDubbed => 'Υποτιτλισμένο/Μεταγλωττισμένο';

  @override
  String get animeMarkerSubbedShort => 'Sub';

  @override
  String get animeMarkerDubbedShort => 'Dub';

  @override
  String get animeMarkerSubbedAndDubbedShort => 'Sub/Dub';

  @override
  String get animeMarkerPending => 'Εκκρεμής';

  @override
  String get animeMarkerRecap => 'Ανασκόπηση';

  @override
  String get interfaceLanguage => 'Γλώσσα περιβάλλοντος';

  @override
  String get systemLanguageDefault => 'Προεπιλογή συστήματος';

  @override
  String get signIn => 'Είσοδος';

  @override
  String get signingIn => 'Γίνεται είσοδος...';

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
      'Ή σαρώστε το με ένα τηλέφωνο που είναι συνδεδεμένο στον διακομιστή σας';

  @override
  String get quickConnectTapOrScanHint =>
      'Πατήστε για έγκριση στο πρόγραμμα περιήγησης ή σαρώστε το με άλλη συσκευή';

  @override
  String get timesUpTitle => 'Ο χρόνος έληξε';

  @override
  String get timesUpMessage =>
      'Αυτός ο λογαριασμός δεν είναι διαθέσιμος αυτή τη στιγμή.';

  @override
  String timesUpMessageNamed(String name) {
    return 'Ο λογαριασμός του χρήστη $name δεν είναι διαθέσιμος αυτή τη στιγμή.';
  }

  @override
  String timesUpBackIn(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Επιστροφή σε $minutes λεπτά',
      one: 'Επιστροφή σε 1 λεπτό',
    );
    return '$_temp0';
  }

  @override
  String timesUpResumesToday(String time) {
    return 'Μπορείτε να έχετε ξανά πρόσβαση σήμερα στις $time.';
  }

  @override
  String timesUpResumesTomorrow(String time) {
    return 'Μπορείτε να έχετε ξανά πρόσβαση αύριο στις $time.';
  }

  @override
  String timesUpResumesOn(String day, String time) {
    return 'Μπορείτε να έχετε ξανά πρόσβαση: $day στις $time.';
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
      'Δεν είναι δυνατή η είσοδος σε αυτόν τον λογαριασμό αυτή τη στιγμή. Ενδέχεται να βρίσκεται εκτός επιτρεπόμενων ωρών, να είναι κλειδωμένος ή απενεργοποιημένος. Δοκιμάστε ξανά αργότερα ή απευθυνθείτε σε έναν διαχειριστή.';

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
  String get signedInOnThisDevice => 'Ενεργή σύνδεση σε αυτή τη συσκευή';

  @override
  String get pinRequired => 'Απαιτείται PIN';

  @override
  String get passwordRequired => 'Απαιτείται κωδικός πρόσβασης';

  @override
  String continueAsUser(String name) {
    return 'Συνέχεια ως $name';
  }

  @override
  String switchToUser(String name) {
    return 'Εναλλαγή σε $name';
  }

  @override
  String signedInAsOnServer(String user, String server) {
    return 'Έχετε συνδεθεί ως $user στον διακομιστή $server';
  }

  @override
  String get accountActive => 'Ενεργός';

  @override
  String get profilePictureChange => 'Αλλαγή εικόνας';

  @override
  String get profilePictureRemove => 'Αφαίρεση εικόνας';

  @override
  String get profilePictureEditHint => 'Αλλαγή εικόνας προφίλ';

  @override
  String profilePictureUnsupported(String server) {
    return 'Αυτή η εικόνα δεν μπορεί να χρησιμοποιηθεί ως εικόνα προφίλ στο $server';
  }

  @override
  String get profilePictureFailed =>
      'Δεν ήταν δυνατή η ενημέρωση της εικόνας προφίλ';

  @override
  String get avatarPickerTitle => 'Επιλογή άβαταρ';

  @override
  String get avatarPickerSubtitle =>
      'Αυτή θα είναι η εικόνα προφίλ σας σε αυτόν τον διακομιστή.';

  @override
  String get avatarPickerPeople => 'Ανθρωποι';

  @override
  String get avatarPickerAnimals => 'Ζώα';

  @override
  String get avatarPickerUse => 'Χρήση αυτού του άβαταρ';

  @override
  String get avatarPickerUpdated => 'Η εικόνα προφίλ ενημερώθηκε';

  @override
  String get avatarPickerUploadPhoto => 'Μεταφόρτωση φωτογραφίας';

  @override
  String get avatarPickerNow => 'Τώρα';

  @override
  String get avatarPickerNew => 'Νέο';

  @override
  String get avatarPickerYourPicture => 'Η τρέχουσα εικόνα σας';

  @override
  String get avatarPickerKeepCurrent => 'Διατήρηση τρέχουσας εικόνας';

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
    return 'Χρησιμοποιείται για μουσική, βιβλία και λίστες αναπαραγωγής όσο είναι ενεργή η διάταξη του θέματος $themeName';
  }

  @override
  String get detailScreenStyleMoonfin => 'Κλασικό';

  @override
  String get detailScreenStyleModern => 'Μοντέρνο';

  @override
  String get detailScreenStyleSpotlight => 'Επίκεντρο';

  @override
  String get spotlightMoreActions => 'Περισσότερες ενέργειες';

  @override
  String get spotlightCastCrewStudios => 'Ηθοποιοί, συντελεστές και στούντιο';

  @override
  String get spotlightChaptersExtras => 'Κεφάλαια και πρόσθετα';

  @override
  String get spotlightFileDetails => 'Λεπτομέρειες αρχείου';

  @override
  String get spotlightSimilarRecommendations => 'Παρόμοια και προτάσεις';

  @override
  String get spotlightSeasonsEpisodes => 'Κύκλοι και επεισόδια';

  @override
  String get spotlightMoreEpisodes => 'Περισσότερα επεισόδια';

  @override
  String get spotlightFilmography => 'Φιλμογραφία';

  @override
  String get spotlightCollectionsCard => 'Συλλογές';

  @override
  String get spotlightPlaylistOrder => 'Σειρά λίστας αναπαραγωγής';

  @override
  String get spotlightMoviesAndShows => 'Ταινίες και σειρές';

  @override
  String get spotlightSimilarSeerr => 'Παρόμοια (Seerr)';

  @override
  String get spotlightRecommendationsSeerr => 'Προτάσεις (Seerr)';

  @override
  String spotlightPeopleCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count άτομα',
      one: '1 άτομο',
    );
    return '$_temp0';
  }

  @override
  String spotlightFactsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count πληροφορίες',
      one: '1 πληροφορία',
    );
    return '$_temp0';
  }

  @override
  String spotlightTagsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ετικέτες',
      one: '1 ετικέτα',
    );
    return '$_temp0';
  }

  @override
  String spotlightStudiosCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count στούντιο',
      one: '1 στούντιο',
    );
    return '$_temp0';
  }

  @override
  String spotlightChaptersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count κεφάλαια',
      one: '1 κεφάλαιο',
    );
    return '$_temp0';
  }

  @override
  String spotlightExtrasCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count έξτρα',
      one: '1 έξτρα',
    );
    return '$_temp0';
  }

  @override
  String spotlightSeasonsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count κύκλοι',
      one: '1 κύκλος',
    );
    return '$_temp0';
  }

  @override
  String spotlightEpisodesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count επεισόδια',
      one: '1 επεισόδιο',
    );
    return '$_temp0';
  }

  @override
  String spotlightMoviesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ταινίες',
      one: '1 ταινία',
    );
    return '$_temp0';
  }

  @override
  String spotlightShowsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count σειρές',
      one: '1 σειρά',
    );
    return '$_temp0';
  }

  @override
  String spotlightTracksCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count κομμάτια',
      one: '1 κομμάτι',
    );
    return '$_temp0';
  }

  @override
  String spotlightItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count στοιχεία',
      one: '1 στοιχείο',
    );
    return '$_temp0';
  }

  @override
  String spotlightAlbumsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count άλμπουμ',
      one: '1 άλμπουμ',
    );
    return '$_temp0';
  }

  @override
  String spotlightCollectionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count συλλογές',
      one: '1 συλλογή',
    );
    return '$_temp0';
  }

  @override
  String spotlightTitlesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count τίτλοι',
      one: '1 τίτλος',
    );
    return '$_temp0';
  }

  @override
  String get detailScreenStyleNouveau => 'Nouveau';

  @override
  String get detailScreenStyleMinimalist => 'Μινιμαλιστικό';

  @override
  String get detailScreenStyleStage => 'Σκηνή';

  @override
  String get detailScreenStylePremiere => 'Πρεμιέρα';

  @override
  String get detailScreenStyleQuickLook => 'Γρήγορη προβολή';

  @override
  String get detailScreenStyleFrost => 'Παγωμένο γυαλί';

  @override
  String get detailScreenStyleMarquee => 'Μαρκίζα';

  @override
  String get quickLookOpenFullPage => 'Άνοιγμα πλήρους σελίδας';

  @override
  String get quickLookBackToClose => '«Πίσω» για κλείσιμο';

  @override
  String quickLookSeasonPlayed(int played, int total) {
    return '$played από $total';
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
  String get detailShowFullDate => 'Εμφάνιση πλήρους ημερομηνίας';

  @override
  String get detailShowFullDateSubtitle =>
      'Εμφάνιση της πλήρους ημερομηνίας κυκλοφορίας ή προβολής αντί μόνο του έτους στις σελίδες λεπτομερειών';

  @override
  String get recommendationSystem => 'Σύστημα προτάσεων';

  @override
  String get recommendationSystemSubtitle =>
      'Χρησιμοποιήστε τον αλγόριθμο τοπικής βιβλιοθήκης «Προτάσεις Moonfin» ή τις διαδικτυακές μετρήσεις ομοιότητας του TMDb. Σημείωση: οι διαδικτυακές προτάσεις απαιτούν ενσωμάτωση με το Seerr.';

  @override
  String get recommendationSystemMoonfin => 'Προτάσεις Moonfin';

  @override
  String get recommendationSystemJellyfin => 'Προτάσεις διακομιστή';

  @override
  String get recommendationSystemTmdb => 'Ομοιότητα TMDb';

  @override
  String get recommendationSystemHybrid => 'Υβριδικό';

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
  String get appIcon => 'Εικονίδιο εφαρμογής';

  @override
  String get appIconClassic => 'Κλασικό';

  @override
  String get appIconDeepSea => 'Βαθιά θάλασσα';

  @override
  String get appIconPearl => 'Μαργαριτάρι';

  @override
  String get appIconAurora => 'Σέλας';

  @override
  String get appIconDusk => 'Λυκόφως';

  @override
  String get appIconEmber => 'Θράκα';

  @override
  String get appIconLagoon => 'Λιμνοθάλασσα';

  @override
  String get appIconGilded => 'Επίχρυσο';

  @override
  String get appIconNeon => 'Νέον';

  @override
  String get appIconGraphite => 'Γραφίτης';

  @override
  String get appIconBlossom => 'Άνθος';

  @override
  String get appIconStarlight => 'Αστροφεγγιά';

  @override
  String get appIconAndroidCloses =>
      'Το Moonfin θα κλείσει για να αλλάξει το εικονίδιό του. Ανοίξτε το ξανά από το νέο εικονίδιο.';

  @override
  String get interfaceStyleAutomatic => 'Αυτόματο';

  @override
  String get interfaceStyleApple => 'Apple';

  @override
  String get interfaceStyleMaterial => 'Material';

  @override
  String get interfaceLayout => 'Διάταξη περιβάλλοντος';

  @override
  String get interfaceLayoutSubtitle =>
      'Παρακάμψτε τη διάταξη που εντοπίστηκε αν η συσκευή δεν αναγνωρίζεται σωστά. Επανεκκινήστε το Moonfin για να εφαρμοστούν οι αλλαγές.';

  @override
  String get interfaceLayoutAutomatic => 'Αυτόματο';

  @override
  String get interfaceLayoutTv => 'τηλεόραση';

  @override
  String get interfaceLayoutDesktop => 'Επιτραπέζιος υπολογιστής';

  @override
  String get interfaceLayoutPhone => 'Τηλέφωνο';

  @override
  String get glassQuality => 'Ποιότητα γυαλιού';

  @override
  String get oledMode => 'Λειτουργία OLED';

  @override
  String get oledModeSubtitle =>
      'Πιο βαθύ μαύρο και πιο ζωντανά χρώματα στις εικόνες. Ιδανικό για οθόνες OLED.';

  @override
  String get oledModeSubtle => 'Διακριτικό';

  @override
  String get oledModeVivid => 'Ζωντανό';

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
      'Η επιλογή «Αυτόματη» αξιολογεί αυτή τη συσκευή και περιορίζει τους πόρους σε όσες έχουν λίγη μνήμη, κρατώντας λιγότερες εικόνες και αφήνοντας τα τρέιλερ ως στατικές εικόνες. Εφαρμόζεται πλήρως στην επόμενη εκκίνηση.';

  @override
  String get performanceModeAuto => 'Αυτόματο';

  @override
  String get performanceModeStandard => 'Τυπική';

  @override
  String get performanceModeReduced => 'Μειωμένο';

  @override
  String get rendererMode => 'Μηχανή απόδοσης';

  @override
  String get rendererModeSubtitle =>
      'Η επιλογή «Αυτόματη» χρησιμοποιεί το Impeller σε συσκευές με γραφικά που το εκτελούν ομαλά και το Skia σε όλες τις υπόλοιπες. Επιλέξτε Skia αν τα κινούμενα γραφικά ή το βίντεο δεν εμφανίζονται σωστά. Εφαρμόζεται στην επόμενη εκκίνηση.';

  @override
  String get rendererModeAuto => 'Αυτόματο';

  @override
  String get rendererModeSkia => 'Skia';

  @override
  String get trailerPreviewHeldBack =>
      'Ανενεργή επειδή η «Απόδοση» έχει οριστεί σε «Μειωμένη» για αυτή τη συσκευή';

  @override
  String get settingsAppearanceThemeSubtitle =>
      'Εφαρμόστε ένα πλήρως προσαρμοσμένο θέμα και επιλέξτε ανάμεσα σε περιβάλλον χρήστη εμπνευσμένο από την Apple ή το Material.';

  @override
  String get customThemeTitle => 'Προσαρμοσμένο θέμα';

  @override
  String get customThemeSubtitle =>
      'Τα προσαρμοσμένα θέματα αλλάζουν τα οπτικά στοιχεία σε όλο το Moonfin. Επιλέξτε μία από αυτές τις επιλογές που ταιριάζει στο στυλ σας.';

  @override
  String get keyboardStyle => 'Στυλ πληκτρολογίου';

  @override
  String get keyboardStyleDescription =>
      'Το «Εγγενές» χρησιμοποιεί το πληκτρολόγιο της τηλεόρασής σας. Το «Κλασικό» είναι το αρχικό πληκτρολόγιο του Moonfin. Το «Γυάλινο» είναι ένα θαμπό ημιδιαφανές πλαίσιο με μεγαλύτερα πλήκτρα. Το «Προσαρτημένο» γεμίζει το κάτω μέρος της οθόνης και εμφανίζει όσα πληκτρολογείτε πάνω από τα πλήκτρα.';

  @override
  String get keyboardStyleNative => 'Εγγενές';

  @override
  String get keyboardStyleClassic => 'Κλασικό';

  @override
  String get keyboardStyleGlass => 'Γυαλί';

  @override
  String get keyboardStyleDocked => 'Προσαρτημένο';

  @override
  String get keyboardSpace => 'διάστημα';

  @override
  String get keyboardHoldForAccents => 'παρατεταμένα για τόνους';

  @override
  String get keyboardClose => 'κλείσιμο';

  @override
  String get controller => 'Χειριστήριο';

  @override
  String get gamepadNavigation => 'Πλοήγηση με χειριστήριο';

  @override
  String get gamepadNavigationDescription =>
      'Επιτρέπει σε συνδεδεμένο χειριστήριο να μετακινεί την εστίαση και να επιλέγει στοιχεία';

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
  String get signInWithPlex => 'Είσοδος με Plex';

  @override
  String get plexLinkInstructions =>
      'Μεταβείτε στο plex.tv/link από οποιαδήποτε συσκευή και εισαγάγετε αυτόν τον κωδικό';

  @override
  String get plexOpenLink => 'Άνοιγμα plex.tv/link';

  @override
  String get plexWaitingForApproval => 'Αναμονή για έγκριση του κωδικού...';

  @override
  String get plexSignInWithPassword => 'Είσοδος με κωδικό πρόσβασης';

  @override
  String get plexVerificationCode => 'Κωδικός επαλήθευσης';

  @override
  String get plexNoServers =>
      'Δεν βρέθηκαν διακομιστές Plex σε αυτόν τον λογαριασμό';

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
  String get gameOrientation => 'Προσανατολισμός παιχνιδιού';

  @override
  String get gameOrientationSubtitle =>
      'Προσανατολισμός οθόνης κατά το παιχνίδι';

  @override
  String get landscape => 'Οριζόντιος';

  @override
  String get portrait => 'Κατακόρυφος';

  @override
  String get gameEmulatorSettings => 'Ρυθμίσεις εξομοιωτή';

  @override
  String get gameNoCoreOptions =>
      'Αυτός ο πυρήνας δεν διαθέτει ρυθμιζόμενες επιλογές.';

  @override
  String get gameHoldToOpenMenu => 'Κρατήστε πατημένο για άνοιγμα του μενού';

  @override
  String get gameKeepPlaying => 'Συνέχεια παιχνιδιού';

  @override
  String get gameSaveAndExit => 'Αποθήκευση και έξοδος';

  @override
  String get gameExitGame => 'Έξοδος από το παιχνίδι';

  @override
  String get gameSavingBeforeExit => 'Αποθήκευση…';

  @override
  String get gameSaveFailedStillPlaying =>
      'Δεν ήταν δυνατή η αποθήκευση της κατάστασης. Το παιχνίδι συνεχίζεται.';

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
  String get seriesStatusUnreleased => 'Ακυκλοφόρητη';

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
  String get uiScaleGrandparents => 'Παππούδες';

  @override
  String get uiScaleGreatGrandparents => 'Προπαππούδες';

  @override
  String get scrollDirection => 'Κατεύθυνση κύλισης';

  @override
  String get scrollDirectionVertical => 'Κατακόρυφη';

  @override
  String get scrollDirectionHorizontal => 'Οριζόντια';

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
  String get scrollToTop => 'Κύλιση στην κορυφή';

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
  String get latestComics => 'Πρόσφατα κόμικς';

  @override
  String get comics => 'Κόμικς';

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
  String get bookFormatComic => 'Κόμικ';

  @override
  String get noBooksFound => 'Δεν βρέθηκαν βιβλία για αυτόν τον συγγραφέα.';

  @override
  String get noBooksFoundDescription =>
      'Αυτή η βιβλιοθήκη δεν περιέχει ακόμη βιβλία, ηχητικά βιβλία ή κόμικς.';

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
  String get additionalParts => 'Επιπλέον μέρη';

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
  String get queuedDownload => 'Στην ουρά';

  @override
  String queuedMoreCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ακόμα στην ουρά',
      one: '1 ακόμα στην ουρά',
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
  String get goToAlbumOrArtist => 'Μετάβαση στο άλμπουμ ή στον καλλιτέχνη';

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
  String get noOtherAudioTracks => 'Δεν υπάρχουν άλλα κομμάτια ήχου';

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
  String get searchingSubtitles => 'Αναζήτηση υποτίτλων…';

  @override
  String get fetchingSubtitles => 'Λήψη υποτίτλων';

  @override
  String get downloadingSubtitle => 'Λήψη υπότιτλου…';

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
  String get downloadQualityHigh => 'Ψηλά';

  @override
  String get downloadQualityMedium => 'Μέσον';

  @override
  String get downloadQualityLow => 'Χαμηλός';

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
  String get downloadScopeTitle => 'Επιλογή λήψης';

  @override
  String get downloadAllEpisodes => 'Όλα τα επεισόδια';

  @override
  String get downloadUnwatchedEpisodes => 'Όλα τα μη προβληθέντα επεισόδια';

  @override
  String get downloadAllMovies => 'Όλες οι ταινίες';

  @override
  String get downloadUnwatchedMovies => 'Όλες οι μη προβληθείσες ταινίες';

  @override
  String get downloadAllItems => 'Όλα τα στοιχεία';

  @override
  String get downloadUnwatchedItems => 'Όλα τα μη προβληθέντα στοιχεία';

  @override
  String get downloadScopeLoading => 'Φόρτωση στοιχείων...';

  @override
  String get downloadScopeLoadFailed =>
      'Δεν ήταν δυνατή η φόρτωση των στοιχείων προς λήψη';

  @override
  String downloadEstimateTotal(String size) {
    return '~$size συνολικά';
  }

  @override
  String downloadBytesOfTotal(String received, String total) {
    return '$received από $total';
  }

  @override
  String downloadSpeed(String speed) {
    return '$speed/s';
  }

  @override
  String downloadSizeTotal(String size) {
    return '$size συνολικά';
  }

  @override
  String downloadEstimateUnknownCount(int count) {
    return 'άγνωστα: $count';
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
  String get starring => 'ΠΡΩΤΑΓΩΝΙΣΤΟΥΝ';

  @override
  String get directors => 'ΣΚΗΝΟΘΕΣΙΑ';

  @override
  String get writer => 'ΣΕΝΑΡΙΟ';

  @override
  String get writers => 'ΣΕΝΑΡΙΟΓΡΑΦΟΙ';

  @override
  String get episodeDirector => 'Σκηνοθέτης επεισοδίου';

  @override
  String episodeDirectorWithRole(String role) {
    return '$role (Σκηνοθέτης επεισοδίου)';
  }

  @override
  String get episodeWriter => 'Σεναριογράφος επεισοδίου';

  @override
  String episodeWriterWithRole(String role) {
    return '$role (Σεναριογράφος επεισοδίου)';
  }

  @override
  String get guestStar => 'Έκτακτη συμμετοχή';

  @override
  String guestStarWithRole(String role) {
    return '$role (Έκτακτη συμμετοχή)';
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
  String get carListenNow => 'Ακούστε τώρα';

  @override
  String get carRecentlyPlayed => 'Πρόσφατες ακροάσεις';

  @override
  String get carInstantMix => 'Άμεση μίξη';

  @override
  String downloadsCount(int count) {
    return '$count λήψεις';
  }

  @override
  String get perfectMatch => 'Τέλειο ταίρι';

  @override
  String get aiTranslated => 'Μετάφραση AI';

  @override
  String get machineTranslated => 'Μηχανική μετάφραση';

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
  String get playerQueue => 'Ουρά αναπαραγωγής';

  @override
  String get playerPreviousQueueItem => 'Προηγούμενο στοιχείο ουράς';

  @override
  String get playerNextQueueItem => 'Επόμενο στοιχείο ουράς';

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
  String get unknownSize => 'Άγνωστο μέγεθος';

  @override
  String get unknownCodec => 'Άγνωστος κωδικοποιητής';

  @override
  String get playbackInformation => 'Πληροφορίες αναπαραγωγής';

  @override
  String get showMpvStats => 'Εμφάνιση στατιστικών mpv (Shift+I)';

  @override
  String get hideMpvStats => 'Απόκρυψη στατιστικών mpv (Shift+I)';

  @override
  String get showPlaybackStats => 'Εμφάνιση στατιστικών αναπαραγωγής';

  @override
  String get hidePlaybackStats => 'Απόκρυψη στατιστικών αναπαραγωγής';

  @override
  String get playbackStatsNetworkActivity => 'Δραστηριότητα δικτύου';

  @override
  String get playbackStatsBufferHealth => 'Κατάσταση buffer';

  @override
  String get playbackStatsBufferMemory => 'Μνήμη προσωρινής αποθήκευσης';

  @override
  String get playbackStatsRebuffers => 'Επαναφορτώσεις buffer';

  @override
  String get keyboardShortcutsTitle => 'Συντομεύσεις πληκτρολογίου';

  @override
  String get keyboardShortcutsSubtitle =>
      'Πλήκτρα για την εφαρμογή, το πρόγραμμα αναπαραγωγής βίντεο και τον αναγνώστη';

  @override
  String get keyboardShortcutsPlayerHint =>
      'Πατήστε ? ή F1 κατά την αναπαραγωγή βίντεο για να δείτε αυτή τη λίστα χωρίς να βγείτε από το πρόγραμμα αναπαραγωγής.';

  @override
  String get keyboardShortcutsSectionApp => 'Παντού';

  @override
  String get keyboardShortcutsSectionAppScope => 'Σε κάθε οθόνη';

  @override
  String get keyboardShortcutsSectionPlayer => 'Πρόγραμμα αναπαραγωγής βίντεο';

  @override
  String get keyboardShortcutsSectionPlayerScope =>
      'Όσο είναι ανοιχτό ένα βίντεο, σε αναπαραγωγή ή παύση';

  @override
  String get keyboardShortcutsSectionReader => 'Αναγνώστης βιβλίων και κόμικς';

  @override
  String get keyboardShortcutsSectionReaderScope =>
      'Κατά την ανάγνωση βιβλίου ή κόμικ';

  @override
  String get keyNameArrowKeys => 'Πλήκτρα βελών';

  @override
  String get keyNameSpace => 'Space';

  @override
  String get keyNameEnter => 'Enter';

  @override
  String get keyNameEsc => 'Esc';

  @override
  String get keyNameBackspace => 'Διαγραφή';

  @override
  String get keyNameDelete => 'Διαγραφή';

  @override
  String get keyNamePageUp => 'Page Up';

  @override
  String get keyNamePageDown => 'Page Down';

  @override
  String get keyNameHome => 'Αρχική';

  @override
  String get keyNameEnd => 'Λήξη';

  @override
  String get keyNameShift => 'Shift';

  @override
  String get keyNameCtrl => 'Ctrl';

  @override
  String get keyNameAlt => 'Alt';

  @override
  String get keyNameScrollWheel => 'Τροχός κύλισης';

  @override
  String get shortcutMoveFocus => 'Μετακίνηση μεταξύ στοιχείων';

  @override
  String get shortcutActivate => 'Άνοιγμα επιλεγμένου στοιχείου';

  @override
  String get shortcutGoBack => 'Επιστροφή';

  @override
  String get shortcutToggleFullscreen => 'Εναλλαγή πλήρους οθόνης';

  @override
  String get shortcutQuit => 'Έξοδος από το Moonfin';

  @override
  String get shortcutPlayPause => 'Αναπαραγωγή ή παύση';

  @override
  String get shortcutShowControlsOrPlayPause =>
      'Εμφάνιση χειριστηρίων ή αναπαραγωγή/παύση αν εμφανίζονται';

  @override
  String get shortcutSeekBack =>
      'Μετάβαση προς τα πίσω (πατήστε παρατεταμένα για μεγαλύτερα άλματα)';

  @override
  String get shortcutSeekForward =>
      'Μετάβαση προς τα εμπρός (πατήστε παρατεταμένα για μεγαλύτερα άλματα)';

  @override
  String get shortcutVolumeUp => 'Αύξηση έντασης';

  @override
  String get shortcutVolumeDown => 'Μείωση έντασης';

  @override
  String get shortcutMute => 'Σίγαση ή κατάργηση σίγασης';

  @override
  String get shortcutToggleSubtitles =>
      'Ενεργοποίηση ή απενεργοποίηση υποτίτλων';

  @override
  String get shortcutSlower => 'Μείωση ταχύτητας';

  @override
  String get shortcutFaster => 'Επιτάχυνση';

  @override
  String get shortcutPlaybackInfo => 'Εμφάνιση πληροφοριών αναπαραγωγής';

  @override
  String get shortcutMpvStats => 'Εμφάνιση ή απόκρυψη στατιστικών mpv';

  @override
  String get shortcutRecropBlackBars => 'Νέα περικοπή μαύρων λωρίδων';

  @override
  String get shortcutLeaveFullscreenOrStop =>
      'Έξοδος από πλήρη οθόνη ή διακοπή αν δεν είναι σε πλήρη οθόνη';

  @override
  String get shortcutHideControls => 'Απόκρυψη στοιχείων ελέγχου';

  @override
  String get shortcutStopPlayback => 'Διακοπή αναπαραγωγής';

  @override
  String get shortcutNextItem => 'Επόμενο στοιχείο';

  @override
  String get shortcutPreviousItem => 'Προηγούμενο στοιχείο';

  @override
  String get shortcutSkipSegment =>
      'Παράλειψη εισαγωγής ή τίτλων τέλους όταν εμφανίζεται';

  @override
  String get shortcutShowShortcuts => 'Εμφάνιση αυτής της λίστας';

  @override
  String get shortcutNextPage => 'Επόμενη σελίδα';

  @override
  String get shortcutPreviousPage => 'Προηγούμενη σελίδα';

  @override
  String get shortcutScrollPage => 'Κύλιση σελίδας (ηλεκτρονικά βιβλία)';

  @override
  String get shortcutFirstPage => 'Πρώτη σελίδα ή αρχή κεφαλαίου';

  @override
  String get shortcutLastPage => 'Τελευταία σελίδα ή τέλος κεφαλαίου';

  @override
  String get shortcutZoom => 'Μεγέθυνση ή σμίκρυνση (κόμικς)';

  @override
  String get shortcutResetZoom => 'Επαναφορά ζουμ (κόμικς)';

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
  String get videoRenderer => 'Μηχανή απόδοσης βίντεο';

  @override
  String get videoRendererDescription =>
      'Το εγγενές παράθυρο προσφέρει την πιο ομαλή κίνηση και στέλνει το HDR ανέπαφο στην οθόνη. Δοκιμάστε άλλη επιλογή αν το βίντεο δεν λειτουργεί σωστά.';

  @override
  String get videoRendererNativeWindow => 'Εγγενές παράθυρο (προτείνεται)';

  @override
  String get videoRendererNativeHdrOnly => 'Εγγενές παράθυρο μόνο για HDR';

  @override
  String get videoRendererInApp => 'Εντός εφαρμογής (παλαιού τύπου)';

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
  String get bookReadingUnavailableTitle =>
      'Δεν είναι δυνατή η ανάγνωση βιβλίων στο Apple TV';

  @override
  String get bookReadingUnavailableMessage =>
      'Ανοίξτε το στο Moonfin σε τηλέφωνο, tablet ή υπολογιστή για να το διαβάσετε. Τα ηχητικά βιβλία εξακολουθούν να αναπαράγονται εδώ.';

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
  String get noProgramData => 'Χωρίς δεδομένα προγράμματος';

  @override
  String get liveBadge => 'ΖΩ';

  @override
  String get liveTvJumpToLive => 'Μετάβαση σε ζωντανή μετάδοση';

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
    return 'Επόμενη εγγραφή σειράς: $dateTime';
  }

  @override
  String get noUpcomingSeriesRecording =>
      'Έχει προγραμματιστεί εγγραφή σειράς, αλλά ο οδηγός προγράμματος δεν έχει επερχόμενα επεισόδια';

  @override
  String get seriesRecordingSkipsShowing =>
      'Η εγγραφή σειράς θα παραλείψει αυτή την προβολή';

  @override
  String get seriesRecordingEpisodesQuestion =>
      'Ποια επεισόδια θέλετε να εγγραφούν;';

  @override
  String get seriesRecordingAllEpisodes => 'Όλα τα επεισόδια';

  @override
  String get seriesRecordingAllEpisodesDescription =>
      'Κάθε προβολή, συμπεριλαμβανομένων των επαναλήψεων';

  @override
  String get seriesRecordingNotRecordedEpisodes =>
      'Επεισόδια που δεν έχουν ήδη εγγραφεί';

  @override
  String get seriesRecordingNotRecordedEpisodesDescription =>
      'Παραλείπει επεισόδια που υπάρχουν ήδη στη βιβλιοθήκη σας και εγγράφει κάθε επεισόδιο μία φορά';

  @override
  String get seriesRecordingNewEpisodesOnly => 'Μόνο νέα επεισόδια';

  @override
  String get seriesRecordingNewEpisodesOnlyDescription =>
      'Μόνο πρώτες προβολές, χωρίς επαναλήψεις';

  @override
  String get seriesRecordingSettings => 'Ρυθμίσεις σειράς';

  @override
  String get seriesRecordingUpdated => 'Η εγγραφή σειράς ενημερώθηκε';

  @override
  String get failedToUpdateSeriesRecording =>
      'Αδυναμία ενημέρωσης εγγραφής σειράς';

  @override
  String get recordCurrentEpisode => 'Εγγραφή αυτού του επεισοδίου';

  @override
  String get recordCurrentProgram => 'Εγγραφή αυτού του προγράμματος';

  @override
  String get cancelCurrentRecording => 'Ακύρωση αυτής της εγγραφής';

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
  String get recordSeries => 'Εγγραφή σειράς';

  @override
  String get seriesSetToRecord => 'Η σειρά ορίστηκε για εγγραφή';

  @override
  String get seriesRecordingCancelled => 'Η εγγραφή της σειράς ακυρώθηκε';

  @override
  String get unableToCreateSeriesRecording =>
      'Αδυναμία δημιουργίας εγγραφής σειράς';

  @override
  String get watch => 'Παρακολούθηση';

  @override
  String get watchChannelLive => 'Ζωντανή παρακολούθηση καναλιού';

  @override
  String get liveTvWatchFromStart => 'Παρακολούθηση από την αρχή';

  @override
  String get liveTvRecordingFromStartPrompt =>
      'Αυτό το πρόγραμμα εγγράφεται αυτή τη στιγμή, οπότε μπορείτε να το παρακολουθήσετε από την αρχή.';

  @override
  String get close => 'Κλείσιμο';

  @override
  String failedToPlayChannel(String name) {
    return 'Αποτυχία αναπαραγωγής $name';
  }

  @override
  String get playbackStreamLost =>
      'Η αναπαραγωγή διακόπηκε και δεν ήταν δυνατή η επαναφορά της.';

  @override
  String get playbackVideoUnsupported =>
      'Αυτή η συσκευή δεν μπορεί να αναπαράγει τη μορφή αυτού του βίντεο. Δοκιμάστε ένα εξωτερικό πρόγραμμα αναπαραγωγής.';

  @override
  String liveReconnecting(int attempt, int total) {
    return 'Επανασύνδεση… ($attempt από $total)';
  }

  @override
  String playerMatchingDisplayRate(String fps) {
    return 'Προσαρμογή οθόνης στα $fps fps…';
  }

  @override
  String get playerLoadingStream => 'Φόρτωση ροής...';

  @override
  String get playerStoppingPrevious => 'Διακοπή προηγούμενης αναπαραγωγής...';

  @override
  String get playerRestoringPosition => 'Επαναφορά θέσης...';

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
    return 'Συνεχίζεται η αναζήτηση σε $sources';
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
    return 'Κ$season:Ε$first-$last';
  }

  @override
  String episodeNumber(int number) {
    return 'Επεισόδιο $number';
  }

  @override
  String episodeRangeLabel(int first, int last) {
    return 'Επεισόδια $first-$last';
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
  String get activeDownloads => 'Ενεργές λήψεις';

  @override
  String savedMediaCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count στοιχεία',
      one: '1 στοιχείο',
    );
    return '$_temp0';
  }

  @override
  String savedMediaOfLimit(String used, String limit) {
    return '$used από $limit';
  }

  @override
  String get savedMediaSelectItems => 'Επιλογή στοιχείων';

  @override
  String get savedMediaNoDownloads => 'Δεν έχει αποθηκευτεί τίποτα ακόμα';

  @override
  String get savedMediaNoDownloadsDetail =>
      'Οι λήψεις που ξεκινάτε εμφανίζονται εδώ και αναπαράγονται χωρίς σύνδεση.';

  @override
  String get savedMediaNoActiveDownloads =>
      'Δεν γίνεται καμία λήψη αυτή τη στιγμή';

  @override
  String get savedMediaNoResults =>
      'Καμία λήψη δεν ταιριάζει με αυτή την αναζήτηση';

  @override
  String get savedMediaPlayFromStart => 'Αναπαραγωγή από την αρχή';

  @override
  String get savedMediaGoToDetails => 'Προβολή λεπτομερειών';

  @override
  String get savedMediaDeleteDownload => 'Διαγραφή λήψης';

  @override
  String savedMediaDeleteSeason(String season) {
    return 'Διαγραφή: $season';
  }

  @override
  String savedMediaDeleteEpisodes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Διαγραφή $count επεισοδίων',
      one: 'Διαγραφή 1 επεισοδίου',
    );
    return '$_temp0';
  }

  @override
  String get savedMediaOpenShow => 'Άνοιγμα σειράς';

  @override
  String get savedMediaPlayNextUnwatched =>
      'Αναπαραγωγή επόμενου μη προβληθέντος';

  @override
  String get savedMediaRead => 'Ανάγνωση';

  @override
  String get savedMediaCancelDownload => 'Ακύρωση λήψης';

  @override
  String get sortBySize => 'Μέγεθος';

  @override
  String get sortByName => 'Ονομα';

  @override
  String get sortByDateAdded => 'Ημερομηνία προσθήκης';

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
  String get focusColorThemeDefault => 'Προεπιλογή θέματος';

  @override
  String get watchedIndicators => 'Παρακολούθησαν δείκτες';

  @override
  String get showPosterLabels => 'Ετικέτες αφισών';

  @override
  String get showPosterLabelsSubtitle =>
      'Εμφάνιση ετικετών στις αφίσες, όπως 4K ή HDR.';

  @override
  String get always => 'Πάντοτε';

  @override
  String get mixedRowsOnly => 'Μόνο σε μικτές γραμμές';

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
  String get loadingAnimation => 'Κινούμενη εικόνα φόρτωσης';

  @override
  String get loadingAnimationDescription =>
      'Προσαρμόστε τα εφέ φόρτωσης που χρησιμοποιούνται σε όλο το Moonfin';

  @override
  String get loadingAnimationConfiguration =>
      'Ρύθμιση κινούμενης εικόνας φόρτωσης';

  @override
  String get loadingAnimationImage => 'Εικόνα';

  @override
  String get loadingAnimationImageMoonfinLogo => 'Λογότυπο Moonfin';

  @override
  String get loadingAnimationImageSpinner => 'Περιστρεφόμενος δείκτης';

  @override
  String get loadingAnimationImageRunner => 'Δρομέας';

  @override
  String get loadingAnimationImageMoonPhases => 'Φάσεις της σελήνης';

  @override
  String get loadingAnimationImageMoonfinPhases => 'Φάσεις Moonfin';

  @override
  String get loadingAnimationImageNeonfinPhases => 'Φάσεις Neonfin';

  @override
  String get loadingAnimationSize => 'Μέγεθος εφέ κίνησης';

  @override
  String get loadingAnimationSizeThumbnail => 'Μικρογραφία';

  @override
  String get loadingAnimationSizeSmall => 'Μικρό';

  @override
  String get loadingAnimationSizeMedium => 'Μέσον';

  @override
  String get loadingAnimationSizeLarge => 'Μεγάλο';

  @override
  String get loadingAnimationPosition => 'Θέση εφέ κίνησης';

  @override
  String get loadingAnimationPositionTopLeft => 'Επάνω αριστερά';

  @override
  String get loadingAnimationPositionTopCenter => 'Επάνω κέντρο';

  @override
  String get loadingAnimationPositionTopRight => 'Επάνω δεξιά';

  @override
  String get loadingAnimationPositionMiddleLeft => 'Μέση αριστερά';

  @override
  String get loadingAnimationPositionMiddle => 'Κέντρο';

  @override
  String get loadingAnimationPositionMiddleRight => 'Μέση δεξιά';

  @override
  String get loadingAnimationPositionBottomLeft => 'Κάτω αριστερά';

  @override
  String get loadingAnimationPositionBottomCenter => 'Κάτω κέντρο';

  @override
  String get loadingAnimationPositionBottomRight => 'Κάτω δεξιά';

  @override
  String get loadingAnimationPositionBouncing => 'Αναπηδώμενο';

  @override
  String get loadingAnimationSpeed => 'Ταχύτητα εφέ κίνησης';

  @override
  String get loadingAnimationSpeedSlow => 'Αργή';

  @override
  String get loadingAnimationSpeedModerate => 'Μέτρια';

  @override
  String get loadingAnimationSpeedFast => 'Γρήγορη';

  @override
  String get loadingAnimationSpeedUltra => 'Υπεργρήγορη';

  @override
  String get showLoadingAnimationText => 'Εμφάνιση κειμένου';

  @override
  String get loadingAnimationPreview => 'Προεπισκόπηση';

  @override
  String get snow => 'Χιόνι';

  @override
  String get fireworks => 'Πυροτεχνήματα';

  @override
  String get confetti => 'Κομφετί';

  @override
  String get fallingLeaves => 'Πτώση Φύλλων';

  @override
  String get seasonalChristmas => 'Χριστούγεννα';

  @override
  String get seasonalPetals => 'Ανοιξιάτικα πέταλα';

  @override
  String get seasonalFireflies => 'Πυγολαμπίδες';

  @override
  String get seasonalHalloween => 'Halloween';

  @override
  String get seasonalDensity => 'Πυκνότητα';

  @override
  String get seasonalDensityLight => 'Ελαφρύ';

  @override
  String get seasonalDensityNormal => 'Κανονικός';

  @override
  String get seasonalDensityHeavy => 'Έντονο';

  @override
  String get seasonalFollower => 'Δείκτης εστίασης';

  @override
  String get seasonalFollowerDescription =>
      'Ένα εορταστικό στοιχείο, όπως η πλανσέτα του Halloween, ακολουθεί ό,τι επιλέγετε στην Αρχική';

  @override
  String get seasonalFollowerPointerDescription =>
      'Ένα εορταστικό στοιχείο, όπως η πλανσέτα του Halloween, αντικαθιστά τον δείκτη του ποντικιού στην Αρχική';

  @override
  String get seasonalRow => 'Εποχική γραμμή';

  @override
  String get seasonalRowDescription =>
      'Εμφάνιση γραμμής με εορταστικές ταινίες από τη βιβλιοθήκη σας, με προτάσεις από το Seerr όταν είναι διαθέσιμες.';

  @override
  String get seasonalRowSubtitle => 'Εποχικό';

  @override
  String get seasonalRowCountry => 'Χώρα';

  @override
  String get seasonalRowCountryAuto => 'Αυτόματο';

  @override
  String get countryUnitedStates => 'Ηνωμένες Πολιτείες';

  @override
  String get countryCanada => 'Καναδάς';

  @override
  String get seasonalRowCountryOther => 'Αλλος';

  @override
  String get seasonalRowHolidays => 'Γιορτές';

  @override
  String get seasonalRowHolidaysHint =>
      'Καταργήστε την επιλογή μιας γιορτής για να αποκρύψετε τη γραμμή της.';

  @override
  String get seasonalRowAllYear => 'Εμφάνιση όλο τον χρόνο';

  @override
  String get seasonalRowAllYearDescription =>
      'Εμφάνιση γραμμής γιορτής και εκτός των ημερομηνιών της, με διαφορετική επιλεγμένη γιορτή κάθε μέρα.';

  @override
  String get holidayNewYear => 'Πρωτοχρονιά';

  @override
  String get holidayValentines => 'Ημέρα του Αγίου Βαλεντίνου';

  @override
  String get holidayEaster => 'Πάσχα';

  @override
  String get holidayPride => 'Pride';

  @override
  String get holidayHalloween => 'Halloween';

  @override
  String get holidayThanksgiving => 'Ημέρα των Ευχαριστιών';

  @override
  String get holidayChristmas => 'Χριστουγεννιάτικες ταινίες';

  @override
  String get holidayLunarNewYear => 'Σεληνιακή Πρωτοχρονιά';

  @override
  String get holidayDiwali => 'Ντιβάλι';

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
  String get cropBlackBars => 'Περικοπή μαύρων λωρίδων';

  @override
  String get settingsCropBlackBarsDescription =>
      'Εντοπισμός ενσωματωμένων μαύρων λωρίδων (letterbox) μετά την έναρξη της αναπαραγωγής, περικοπή τους και πλήρωση της οθόνης. Κάντε νέα περικοπή από το κουμπί ζουμ του προγράμματος αναπαραγωγής.';

  @override
  String get cropBlackBarsRecropInterval => 'Διάστημα νέας περικοπής';

  @override
  String get cropBlackBarsOnce => 'Μία φορά στην έναρξη';

  @override
  String get cropBlackBarsEverySecond => 'Κάθε δευτερόλεπτο';

  @override
  String get settingsCropBlackBarsIntervalDescription =>
      'Προσαρμογή στις αλλαγές αναλογίας εικόνας κατά την αναπαραγωγή.';

  @override
  String get playerRecroppingBlackBars => 'Γίνεται νέα περικοπή μαύρων λωρίδων';

  @override
  String get playerBlackBarsCropped => 'Οι μαύρες λωρίδες περικόπηκαν';

  @override
  String get playerNoBlackBarsFound => 'Δεν βρέθηκαν μαύρες λωρίδες';

  @override
  String get playerBlackBarsNotDetected =>
      'Δεν ήταν δυνατός ο εντοπισμός μαύρων λωρίδων. Δοκιμάστε ξανά σε πιο φωτεινή σκηνή';

  @override
  String get stretch => 'Τέντωμα';

  @override
  String get refreshRateSwitching => 'Εναλλαγή ρυθμού ανανέωσης';

  @override
  String get disabled => 'Απενεργοποιημένο';

  @override
  String get manual => 'Χειροκίνητο';

  @override
  String get autoDetect => 'Αυτόματος εντοπισμός';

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
  String get trickplayDisplayStyleSingle => 'Μία μικρογραφία';

  @override
  String get trickplayDisplayStyleStrip => 'Λωρίδα καρέ';

  @override
  String get trickplayModeFull => 'Πλήρης οθόνη';

  @override
  String get trickplaySettingsPreviewHint =>
      'Σύρετε το ρυθμιστικό για προεπισκόπηση της γρήγορης μετακίνησης';

  @override
  String get trickplayPreviewScale => 'Μέγεθος προεπισκόπησης';

  @override
  String get trickplayVerticalOffset => 'Απόσταση από τη γραμμή προόδου';

  @override
  String get trickplayFollowScrubPosition => 'Παρακολούθηση θέσης δείκτη';

  @override
  String get trickplayFollowScrubPositionSubtitle =>
      'Η προεπισκόπηση κινείται κατά μήκος της γραμμής προόδου καθώς μετακινείστε, αντί να παραμένει στο κέντρο';

  @override
  String get trickplayPauseWhileScrubbing => 'Παύση κατά τη μετακίνηση';

  @override
  String get trickplayPauseWhileScrubbingSubtitle =>
      'Η αναπαραγωγή τίθεται σε παύση όσο μετακινείστε στη γραμμή χρόνου και συνεχίζεται όταν πατήσετε αναπαραγωγή. Απενεργοποιήστε το για να συνεχίζεται η αναπαραγωγή και να μεταβαίνετε απευθείας στο νέο σημείο';

  @override
  String get showDescriptionOnPause => 'Εμφάνιση Περιγραφής σε Παύση';

  @override
  String get dimVideoShowOverview =>
      'Χαμηλώστε το βίντεο και εμφανίστε κείμενο επισκόπησης κατά την παύση';

  @override
  String get showChapterMarkers => 'Δείκτες κεφαλαίων';

  @override
  String get showChapterMarkersDescription =>
      'Σήμανση της έναρξης κάθε κεφαλαίου στη γραμμή προόδου';

  @override
  String get osdLockButton => 'Κουμπί κλειδώματος OSD';

  @override
  String get osdLockButtonDescription =>
      'Εμφάνιση ενός κουμπιού κλειδώματος που εμποδίζει την είσοδο αφής μέχρι να πατηθεί παρατεταμένα';

  @override
  String get playerSwipeGestures => 'Σάρωση για ένταση και φωτεινότητα';

  @override
  String get playerSwipeGesturesDescription =>
      'Σύρετε προς τα πάνω ή κάτω στο πρόγραμμα αναπαραγωγής για να αλλάξετε τη φωτεινότητα αριστερά και την ένταση δεξιά';

  @override
  String get playerSwipeSeek => 'Σάρωση για μετακίνηση στον χρόνο';

  @override
  String get playerSwipeSeekDescription =>
      'Σύρετε αριστερά ή δεξιά στο πρόγραμμα αναπαραγωγής για να μετακινηθείτε πίσω ή μπροστά όταν τα στοιχεία ελέγχου είναι κρυφά';

  @override
  String get invertGestureIndicators => 'Αντιστροφή ενδείξεων χειρονομιών';

  @override
  String get invertGestureIndicatorsDescription =>
      'Εμφάνιση των οπτικών ενδείξεων φωτεινότητας και έντασης στην ίδια ή στην αντίθετη πλευρά της οθόνης από τη σάρωση';

  @override
  String get gestureIndicatorSame => 'Ίδια';

  @override
  String get gestureIndicatorInverted => 'Αντεστραμμένη';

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
  String get actionButtonsOnScreen => 'Κουμπιά ενεργειών στην οθόνη';

  @override
  String get actionButtonsOnScreenDescription =>
      'Προσαρμόστε πόσα κουμπιά ενεργειών εμφανίζονται πριν μεταφερθούν στο μενού «Περισσότερες ενέργειες».';

  @override
  String get actionButtonsOnScreenCappedDescription =>
      'Το Stage εμφανίζει το πολύ 5 κουμπιά, το Quick Look 6 και το Frost 5 ή 6 ανάλογα με την οθόνη. Τα υπόλοιπα βρίσκονται στο «Περισσότερα».';

  @override
  String get actionButtonsOnScreenAuto => 'Αυτόματο (Προεπιλογή θέματος)';

  @override
  String get actionButtonsOnScreenPlayOnly => '1 (Μόνο αναπαραγωγή)';

  @override
  String get actionButtonsOnScreenAll => 'Όλα (Οριζόντια κύλιση)';

  @override
  String get detailMetadata => 'Γραμμή μεταδεδομένων';

  @override
  String get detailMetadataDescription =>
      'Επιλέξτε και αναδιατάξτε τα μεταδεδομένα που εμφανίζονται στην οθόνη λεπτομερειών';

  @override
  String get detailMetadataSectionDescription =>
      'Ενεργοποιήστε ή απενεργοποιήστε στοιχεία μεταδεδομένων και ορίστε τη σειρά εμφάνισής τους στην οθόνη λεπτομερειών. Κάθε τύπος συσκευής διατηρεί τη δική του λίστα.';

  @override
  String get detailMetadataYear => 'Έτος κυκλοφορίας';

  @override
  String get detailMetadataParentalRating => 'Καταλληλότητα';

  @override
  String get detailMetadataRuntimeAndSeasons => 'Διάρκεια και κύκλοι';

  @override
  String get detailMetadataStatus => 'Κατάσταση σειράς';

  @override
  String get detailMetadataStatusSubtitle =>
      'Εμφανίζει αν η σειρά συνεχίζεται, έχει ολοκληρωθεί ή επιστρέφει';

  @override
  String get detailMetadataGenres => 'Είδη';

  @override
  String get detailMetadataSeerrAvailability => 'Διαθεσιμότητα Seerr';

  @override
  String get detailMetadataSeerrAvailabilitySubtitle =>
      'Εμφανίζει την κατάσταση αιτημάτων και διαθεσιμότητας πολυμέσων από το Seerr';

  @override
  String get detailMetadataUpcomingEpisodeDate => 'Επερχόμενα επεισόδια';

  @override
  String get detailMetadataUpcomingEpisodeDateSubtitle =>
      'Χρησιμοποιεί το Sonarr και το TMDB για εμφάνιση επερχόμενων ημερομηνιών κυκλοφορίας';

  @override
  String get detailSections => 'Ενότητες';

  @override
  String get detailSectionsDescription =>
      'Επιλέξτε ποιες ενότητες της οθόνης λεπτομερειών θα εμφανίζονται';

  @override
  String get detailSectionsScreenDescription =>
      'Εμφανίζονται μόνο οι ενότητες που υποστηρίζει το τρέχον στιλ της οθόνης λεπτομερειών. Αν αποκρύψετε μία, αποκρύπτεται σε κάθε στιλ που τη διαθέτει.';

  @override
  String get detailSectionGroupHeader => 'Κεφαλίδα';

  @override
  String get detailSectionGroupSections => 'Ενότητες';

  @override
  String get detailSectionGroupPerson => 'Σελίδες προσώπων';

  @override
  String get detailSectionGroupCollection => 'Σελίδες συλλογών';

  @override
  String get detailSectionGroupOther => 'Αλλος';

  @override
  String get detailSectionLogo => 'Λογότυπο';

  @override
  String get detailSectionLogoSubtitle =>
      'Εμφανίζει τον τίτλο ως κείμενο όταν είναι απενεργοποιημένο';

  @override
  String get detailSectionTagline => 'Περιγραφή';

  @override
  String get detailSectionPoster => 'Αφίσα';

  @override
  String get detailSectionVersionBadge => 'Σήμα έκδοσης';

  @override
  String get detailSectionUpNext => 'Επόμενο';

  @override
  String get detailSectionLyrics => 'Στίχοι';

  @override
  String get detailSectionCast => 'Μετάδοση';

  @override
  String get detailSectionCastSubtitle => 'Επίσης στις σελίδες συλλογών';

  @override
  String get detailSectionCrew => 'Σκηνοθεσία & σενάριο';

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
      'Επίσης παρόμοια άλμπουμ και καλλιτέχνες';

  @override
  String get detailSectionMoreEpisodes => 'Περισσότερα επεισόδια';

  @override
  String get detailSectionMoreEpisodesSubtitle => 'Στις σελίδες επεισοδίων';

  @override
  String get detailSectionMediaInfo => 'Πληροφορίες πολυμέσων';

  @override
  String get detailSectionMediaInfoSubtitle =>
      'Αρχείο, ροές και έλεγχος άμεσης αναπαραγωγής';

  @override
  String get detailSectionSeerrGenresTags => 'Είδη & ετικέτες';

  @override
  String get detailSectionSeerrStats => 'Στατιστικά';

  @override
  String get detailSectionSeerrStreaming => 'Υπηρεσίες streaming';

  @override
  String get seerrStreamingOn => 'Διαθέσιμο σε';

  @override
  String get detailSectionSeerrRecommendations => 'συστάσεις';

  @override
  String get detailSectionSeerrSimilar => 'Παρόμοιοι τίτλοι';

  @override
  String get detailSectionSeerrCollection => 'Μπάνερ συλλογής';

  @override
  String get detailSectionSeerrPersonAppearances => 'Εμφανίσεις';

  @override
  String get detailSectionSeerrPersonCrew => 'Συμμετοχές ως συντελεστής';

  @override
  String get detailSectionPersonPagesSubtitle => 'Στις σελίδες προσώπων';

  @override
  String get detailSectionBiography => 'Βιογραφία';

  @override
  String get detailSectionBirthplace => 'Τόπος γέννησης';

  @override
  String get detailSectionPersonLinks => 'Σύνδεσμοι';

  @override
  String get detailSectionPersonLinksSubtitle =>
      'IMDb, TMDB και μέσα κοινωνικής δικτύωσης';

  @override
  String get detailSectionMinimalistFallbackSubtitle =>
      'Εμφανίζεται στις σελίδες που το Minimalist παραχωρεί στο Spotlight';

  @override
  String get detailSectionGuestAppearances => 'Έκτακτες συμμετοχές';

  @override
  String get detailSectionMusicVideos => 'Μουσικά βίντεο';

  @override
  String get detailSectionPlaylistOrder => 'Σειρά λίστας αναπαραγωγής';

  @override
  String get detailSectionBookGenres => 'Είδη βιβλίων';

  @override
  String get detailSectionPhotoExif => 'Λεπτομέρειες φωτογραφίας';

  @override
  String upcomingEpisodeNext(String date, int season, int episode) {
    return 'Επόμενο: $date (Κ$season:Ε$episode)';
  }

  @override
  String get upcomingEpisodeToday => 'Σήμερα';

  @override
  String get upcomingEpisodeTomorrow => 'Αύριο';

  @override
  String get radarrCalendarRow => 'Προσεχείς ταινίες (Radarr)';

  @override
  String get sonarrCalendarRow => 'Προσεχείς σειρές (Sonarr)';

  @override
  String get mergedCalendarRow => 'Επερχόμενες κυκλοφορίες';

  @override
  String get arrCalendarsRowSubtitle => 'Ημερολόγια Radarr και Sonarr';

  @override
  String get radarrCalendarRowSubtitle => 'Ημερολόγιο Radarr';

  @override
  String get sonarrCalendarRowSubtitle => 'Ημερολόγιο Sonarr';

  @override
  String calendarReleaseIn(int days, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Σε $days ημέρες',
      one: 'Αύριο',
      zero: 'Σήμερα',
    );
    return '$_temp0 ($date)';
  }

  @override
  String get calendarReleaseCinema => 'Κινηματογράφος';

  @override
  String get calendarReleaseDigital => 'Ψηφιακή';

  @override
  String get calendarReleasePhysical => 'Φυσική έκδοση';

  @override
  String get upcomingCalendars => 'Ημερολόγια επερχόμενων';

  @override
  String get upcomingCalendarsDescription =>
      'Επιλέξτε τι εμφανίζουν οι γραμμές Radarr και Sonarr.';

  @override
  String get radarrCalendarShowCinema =>
      'Εμφάνιση επερχόμενων κινηματογραφικών κυκλοφοριών';

  @override
  String get radarrCalendarShowDigital =>
      'Εμφάνιση επερχόμενων ψηφιακών κυκλοφοριών';

  @override
  String get radarrCalendarShowPhysical =>
      'Εμφάνιση επερχόμενων κυκλοφοριών σε φυσική μορφή';

  @override
  String get calendarShowReleaseDate =>
      'Εμφάνιση ημερομηνίας κυκλοφορίας στην αρχική οθόνη';

  @override
  String get radarrCalendarHideDownloaded =>
      'Απόκρυψη ταινιών που υπάρχουν ήδη στον διακομιστή';

  @override
  String get sonarrCalendarShowEpisodeInfo => 'Εμφάνιση πληροφοριών επεισοδίου';

  @override
  String get sonarrCalendarHideDownloaded =>
      'Απόκρυψη επεισοδίων που υπάρχουν ήδη στον διακομιστή';

  @override
  String get mergeRadarrSonarrCalendars =>
      'Συγχώνευση ημερολογίων Sonarr και Radarr';

  @override
  String get moveUp => 'Μετακίνηση προς τα πάνω';

  @override
  String get moveDown => 'Μετακίνηση προς τα κάτω';

  @override
  String get buttonOrderHint =>
      'Χρησιμοποιήστε τα βέλη για να αλλάξετε τη σειρά. Στο τηλεχειριστήριο, τα βέλη αριστερά και δεξιά μετακινούν το επιλεγμένο κουμπί. Αν απενεργοποιήσετε ένα κουμπί, αυτό μετακινείται κάτω από τα υπόλοιπα.';

  @override
  String get buttonShownInSyncPlayGroup =>
      'Εμφανίζεται μόνο όσο βρίσκεστε σε ομαδική προβολή';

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
      'Επιλογή του κομματιού που το αρχείο ορίζει ως προεπιλεγμένο πριν από την αντιστοίχιση γλωσσών.';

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
  String get transcodeAudioCodecs => 'Κωδικοποιητές ήχου για μετακωδικοποίηση';

  @override
  String get transcodeAudioCodecsDescription =>
      'Ο διακομιστής μετατρέπει τον ήχο αυτών των μορφών αντί να τον αποστέλλει αυτούσιο.';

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
      'Πώς φτάνει ο συμπιεσμένος ήχος surround στην τηλεόραση ή στον ενισχυτή σας.';

  @override
  String get settingsAudioDelayDecoded =>
      'Καθυστέρηση ήχου (αποκωδικοποιημένος)';

  @override
  String get settingsAudioDelayDecodedDescription =>
      'Εφαρμόζεται σε κάθε βίντεο όταν αυτή η συσκευή αποκωδικοποιεί τον ήχο. Οι αρνητικές τιμές αναπαράγουν τον ήχο νωρίτερα.';

  @override
  String get settingsAudioDelayPassthrough => 'Καθυστέρηση ήχου (διέλευση)';

  @override
  String get settingsAudioDelayPassthroughDescription =>
      'Εφαρμόζεται σε κάθε βίντεο όταν ο ήχος αποστέλλεται με διέλευση στην τηλεόραση ή στον ενισχυτή σας. Οι αρνητικές τιμές αναπαράγουν τον ήχο νωρίτερα.';

  @override
  String get settingsAudioPassthroughModeDisabled =>
      'Απενεργοποιημένο (πάντα αποκωδικοποίηση σε αυτή τη συσκευή)';

  @override
  String get settingsAudioPassthroughModeAuto =>
      'Αυτόματο (βάσει υποστήριξης συσκευής)';

  @override
  String get settingsAudioPassthroughModeManual =>
      'Χειροκίνητα (επιλέξτε μορφές παρακάτω)';

  @override
  String get settingsAudioPassthroughSystemNote =>
      'Η συσκευή σας Apple αποφασίζει μόνη της ποιος ήχος φτάνει ανέπαφος στον ενισχυτή σας. Τα DTS και TrueHD αποκωδικοποιούνται πάντα πρώτα στη συσκευή.';

  @override
  String get settingsAudioPassthroughOutput => 'Έξοδος διέλευσης ήχου';

  @override
  String get settingsAudioPassthroughOutputDescription =>
      'Ο μηχανισμός που συσκευάζει το bitstream για τη σύνδεση HDMI. Δοκιμάστε τον μηχανισμό εφαρμογής αν δεν ακούγεται ήχος ή παρουσιάζονται διακοπές κατά τη διέλευση σε αυτή τη συσκευή.';

  @override
  String get settingsAudioPassthroughOutputPlatform =>
      'Αυτόματα, μηχανισμός συστήματος (AudioTrack RAW)';

  @override
  String get settingsAudioPassthroughOutputIec =>
      'Μηχανισμός εφαρμογής (AudioTrack IEC)';

  @override
  String get settingsAudioPassthroughOutputIecLabel => 'Εφαρμογή (IEC)';

  @override
  String get settingsAudioPassthroughOutputIecTrueHd =>
      'Μηχανισμός εφαρμογής μόνο για TrueHD';

  @override
  String get settingsAudioPassthroughOutputIecTrueHdLabel =>
      'Εφαρμογή (μόνο TrueHD)';

  @override
  String get settingsAudioPassthroughOutputPlatformHint =>
      'Λειτουργεί με τις περισσότερες τηλεοράσεις και τους περισσότερους ενισχυτές. Ξεκινήστε από εδώ.';

  @override
  String get settingsAudioPassthroughOutputIecHint =>
      'Δοκιμάστε το αν δεν ακούγεται ήχος ή παρουσιάζονται διακοπές κατά τη διέλευση με την επιλογή «Αυτόματα».';

  @override
  String get settingsAudioPassthroughOutputIecTrueHdHint =>
      'Δοκιμάστε το αν το TrueHD αναπαράγεται χωρίς Atmos με την επιλογή «Αυτόματα», αλλά άλλες μορφές δεν ξεκινούν με τον μηχανισμό εφαρμογής.';

  @override
  String get settingsAudioPassthroughFallback =>
      'Αποκωδικοποίηση αθόρυβης διέλευσης ήχου';

  @override
  String get settingsAudioPassthroughFallbackDescription =>
      'Αν η έξοδος δεν μπορεί να αναπαράγει ένα κομμάτι διέλευσης ήχου και παραμένει αθόρυβη, να γίνεται αποκωδικοποίηση σε αυτή τη συσκευή.';

  @override
  String get settingsDownmixToStereoDescription =>
      'Μίξη όλου του αποκωδικοποιημένου ήχου σε δύο κανάλια.';

  @override
  String get settingsAudioEac3IncludesAtmos =>
      'Διέλευση ήχου E-AC-3, συμπεριλαμβανομένου του Dolby Atmos (JOC).';

  @override
  String get settingsAudioDtsHdIncludesDtsX =>
      'Διέλευση ήχου DTS-HD, συμπεριλαμβανομένου του DTS:X.';

  @override
  String get settingsAudioTrueHdIncludesAtmos =>
      'Διέλευση ήχου TrueHD, συμπεριλαμβανομένου του Dolby Atmos.';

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
  String get subtitleDownloadLanguages => 'Γλώσσες λήψης υποτίτλων';

  @override
  String get subtitleDownloadLanguagesDescription =>
      'Γλώσσες αναζήτησης κατά τη λήψη υποτίτλων, έως 5. Η επιλογή «Αυτόματα» αναζητά μία γλώσσα με βάση την προεπιλεγμένη γλώσσα υποτίτλων σας ή το βίντεο.';

  @override
  String get preferredSecondarySubtitleLanguage =>
      'Προτιμώμενη δευτερεύουσα γλώσσα υποτίτλων';

  @override
  String get secondarySubtitlesEnabledSubtitle =>
      'Ταυτόχρονη εμφάνιση δεύτερου κομματιού υποτίτλων. Το μενού υποτίτλων θα σας ζητά πρώτα να επιλέξετε το κύριο ή το δευτερεύον κομμάτι';

  @override
  String get defaultToNoSubtitles => 'Προεπιλογή σε Χωρίς υπότιτλους';

  @override
  String get turnOffSubtitlesByDefault =>
      'Απενεργοποιήστε τους υπότιτλους από προεπιλογή';

  @override
  String get subtitleSize => 'Μέγεθος υπότιτλων';

  @override
  String get primarySubtitleSlot => 'Κύριο κομμάτι';

  @override
  String get secondarySubtitleSlot => 'Δευτερεύον κομμάτι';

  @override
  String get secondarySubtitleTrack => 'Δευτερεύοντες υπότιτλοι';

  @override
  String get secondaryDelayAdjustment =>
      'Προσαρμογή δευτερεύουσας καθυστέρησης';

  @override
  String decreaseValue(String setting) {
    return 'Μείωση: $setting';
  }

  @override
  String increaseValue(String setting) {
    return 'Αύξηση: $setting';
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
  String get semiTransparentWhite => 'Ημιδιαφανές λευκό';

  @override
  String get lightGray => 'Ανοιχτό γκρι';

  @override
  String get darkGray => 'Σκούρο γκρι';

  @override
  String get blue => 'Μπλε';

  @override
  String get magenta => 'Ματζέντα';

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
    return 'Επαναφορά του προφίλ $profile;';
  }

  @override
  String resetProfileDescription(String profile) {
    return 'Αυτό διαγράφει το προφίλ $profile από τον διακομιστή και επαναφέρει όλες τις συγχρονισμένες ρυθμίσεις αυτής της συσκευής στις προεπιλογές τους.';
  }

  @override
  String get resetGlobalProfileDescription =>
      'Αυτό διαγράφει κάθε αποθηκευμένο προφίλ από τον διακομιστή και επαναφέρει όλες τις συγχρονισμένες ρυθμίσεις αυτής της συσκευής στις προεπιλογές τους.';

  @override
  String profileReset(String profile) {
    return 'Έγινε επαναφορά του προφίλ $profile στις προεπιλογές.';
  }

  @override
  String get resetRatingsTitle => 'Επαναφορά βαθμολογιών;';

  @override
  String get resetRatingsDescription =>
      'Αυτό επαναφέρει όλες τις ρυθμίσεις βαθμολογιών στις προεπιλεγμένες τιμές τους, συμπεριλαμβανομένων των πηγών που εμφανίζονται και της σειράς εμφάνισής τους.';

  @override
  String get ratingsReset =>
      'Οι ρυθμίσεις βαθμολογιών επαναφέρθηκαν στις προεπιλογές.';

  @override
  String failedToResetProfile(String profile) {
    return 'Αποτυχία επαναφοράς του προφίλ $profile.';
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
  String get tvOfflineDownloads => 'Ενεργοποίηση λήψεων εκτός σύνδεσης';

  @override
  String get tvOfflineDownloadsSubtitle =>
      'Εμφάνιση ενεργειών λήψης στις σελίδες στοιχείων';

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
  String get sdCard => 'Κάρτα SD';

  @override
  String get downloadLocationLimitedByAndroid =>
      'Το Android επιτρέπει στο Moonfin να γράφει μόνο στους φακέλους που του ανήκουν και αυτή η συσκευή δεν διαθέτει αφαιρούμενο αποθηκευτικό χώρο. Ενεργοποιήστε την επιλογή «Αποθήκευση στον φάκελο Λήψεις» παραπάνω για να αποθηκεύετε τις λήψεις σε σημείο προσβάσιμο από άλλες εφαρμογές.';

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
  String get showLiveTvButton => 'Εμφάνιση κουμπιού ζωντανής τηλεόρασης';

  @override
  String get showDownloadsButton => 'Εμφάνιση κουμπιού λήψεων';

  @override
  String get showLibrariesInButton => 'Εμφάνιση βιβλιοθηκών στο Toolbar';

  @override
  String get showLibrariesIndividually => 'Εμφάνιση βιβλιοθηκών ξεχωριστά';

  @override
  String get showLibrariesIndividuallySubtitle =>
      'Εμφάνιση κάθε βιβλιοθήκης ως ξεχωριστού κουμπιού στη γραμμή πλοήγησης αντί για το μενού «Βιβλιοθήκες»';

  @override
  String get navbarAlwaysExpanded => 'Πάντα αναπτυγμένες ετικέτες πλοήγησης';

  @override
  String get showSeerrButton => 'Εμφάνιση κουμπιού Seerr';

  @override
  String get navbarOpacity => 'Αδιαφάνεια γραμμής πλοήγησης';

  @override
  String get navbarColor => 'Χρώμα γραμμής πλοήγησης';

  @override
  String get mediaBarOverlayColor => 'Χρώμα επικάλυψης';

  @override
  String get mediaBarOverlayOpacity => 'Αδιαφάνεια επικάλυψης';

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
  String get mergeLibrariesByType =>
      'Συγχώνευση βιβλιοθηκών ταινιών και σειρών';

  @override
  String get mergeLibrariesByTypeDescription =>
      'Όταν είναι ενεργές οι βιβλιοθήκες πολλαπλών διακομιστών, εμφανίζεται μία βιβλιοθήκη «Ταινίες» και μία βιβλιοθήκη «Σειρές» για όλους τους διακομιστές. Κάθε τίτλος που υπάρχει σε πολλούς διακομιστές εμφανίζεται μία φορά.';

  @override
  String mergedServerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Σε $count διακομιστές',
    );
    return '$_temp0';
  }

  @override
  String mergedCopiesNotChanged(String servers) {
    return 'Δεν άλλαξε σε: $servers';
  }

  @override
  String get recentlyAddedAndReleased => 'Πρόσφατες προσθήκες και κυκλοφορίες';

  @override
  String get hideWatchedInRecentRows => 'Απόκρυψη προβληθέντων';

  @override
  String get hideWatchedInRecentRowsDescription =>
      'Κρύβει το προβληθέν περιεχόμενο από τις γραμμές «Πρόσφατες προσθήκες» και «Πρόσφατες κυκλοφορίες» της Αρχικής.';

  @override
  String get mergeRecentRowsByType => 'Συγχώνευση πρόσφατων γραμμών ανά τύπο';

  @override
  String get mergeRecentRowsByTypeDescription =>
      'Συνδυάστε ξεχωριστές βιβλιοθήκες του ίδιου τύπου για τις γραμμές «Πρόσφατες προσθήκες» και «Πρόσφατες κυκλοφορίες» στην Αρχική.';

  @override
  String get libraryView => 'Προβολή βιβλιοθήκης';

  @override
  String get libraryStyle => 'Στιλ βιβλιοθήκης βίντεο';

  @override
  String get libraryStyleDescription =>
      'Το «Κλασικό» είναι η αρχική κεφαλίδα με κουμπιά εικονιδίων. Το «Μοντέρνο» τοποθετεί την αναζήτηση και τα κουμπιά με ετικέτες για ταξινόμηση, ομαδοποίηση και φιλτράρισμα σε μία γραμμή. Το «Προσαρτημένο» μεταφέρει τα στοιχεία ελέγχου και τα γράμματα σε πλαϊνό πλαίσιο.';

  @override
  String get libraryStyleDescriptionPhone =>
      'Το «Κλασικό» είναι η αρχική κεφαλίδα με κουμπιά εικονιδίων. Το «Μοντέρνο» προσθέτει επιλογές με ετικέτες για ταξινόμηση, ομαδοποίηση και φιλτράρισμα κάτω από την αναζήτηση. Το «Προσαρτημένο» κρατά τα στοιχεία ελέγχου σε μια γραμμή στο κάτω μέρος της οθόνης.';

  @override
  String get libraryStyleClassic => 'Κλασικό';

  @override
  String get libraryStyleModern => 'Μοντέρνο';

  @override
  String get libraryStyleDocked => 'Προσαρτημένο';

  @override
  String get bookLibraryStyle => 'Στιλ βιβλιοθήκης βιβλίων';

  @override
  String get bookLibraryStyleDescription =>
      'Η Κλασική εμφανίζει τα αρχικά ράφια κάτω από έναν προτεινόμενο τίτλο. Το Αναγνωστήριο προβάλλει πρώτα όσα διαβάζετε σε μεγάλες κάρτες. Στο Βιβλιοπωλείο περιηγείστε σε ολόκληρη τη βιβλιοθήκη σε μορφή πλέγματος.';

  @override
  String get bookLibraryStyleClassic => 'Κλασικό';

  @override
  String get bookLibraryStyleReadingRoom => 'Αναγνωστήριο';

  @override
  String get bookLibraryStyleBookstore => 'Βιβλιοπωλείο';

  @override
  String get musicLibraryStyle => 'Στιλ βιβλιοθήκης μουσικής';

  @override
  String get musicLibraryStyleDescription =>
      'Η Κλασική εμφανίζει τις αρχικές γραμμές κάτω από μια κάρτα «Γρήγορη επιστροφή». Η Γρήγορη πρόσβαση ξεκινά με ένα πλέγμα των πρόσφατων άλμπουμ και λιστών αναπαραγωγής σας. Η Καθηλωτική προβάλλει πρώτο το άλμπουμ που ακούτε.';

  @override
  String get musicLibraryStyleClassic => 'Κλασικό';

  @override
  String get musicLibraryStyleQuickAccess => 'Γρήγορη πρόσβαση';

  @override
  String get musicLibraryStyleImmersive => 'Καθηλωτικό';

  @override
  String get jumpBackIn => 'Συνεχίστε την ακρόαση';

  @override
  String get yourPlaylists => 'Οι λίστες αναπαραγωγής σας';

  @override
  String get fromThisAlbum => 'Από αυτό το άλμπουμ';

  @override
  String get searchMusic => 'Αναζήτηση μουσικής';

  @override
  String bookSeriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count σειρές',
      one: '1 σειρά',
    );
    return '$_temp0';
  }

  @override
  String bookInProgressCount(int count) {
    return '$count σε εξέλιξη';
  }

  @override
  String bookBrowseAllTitles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Περιήγηση σε όλους τους $count τίτλους',
      one: 'Περιήγηση σε 1 τίτλο',
    );
    return '$_temp0';
  }

  @override
  String get searchBooks => 'Αναζήτηση βιβλίων';

  @override
  String get libraryShowLabel => 'Εμφάνιση';

  @override
  String get libraryAToZ => 'Α έως Ω';

  @override
  String get libraryJumpToLetter => 'Μετάβαση σε γράμμα';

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
  String get libraryOrder => 'Σειρά βιβλιοθηκών';

  @override
  String get libraryOrderSubtitle => 'Επιλέξτε τη σειρά των βιβλιοθηκών σας';

  @override
  String get libraryOrderDescription =>
      'Οι βιβλιοθήκες σας εμφανίζονται με αυτή τη σειρά στην ενότητα «Τα πολυμέσα μου», στις γραμμές πρόσφατων προσθηκών και στη γραμμή πλοήγησης. Η σειρά αποθηκεύεται στον λογαριασμό σας στον διακομιστή, οπότε τη χρησιμοποιούν και άλλες εφαρμογές στις οποίες συνδέεστε.';

  @override
  String get libraryOrderTvHint =>
      'Πατήστε αριστερά ή δεξιά για να μετακινήσετε την επισημασμένη βιβλιοθήκη.';

  @override
  String get libraryOrderSaveFailed =>
      'Δεν ήταν δυνατή η αποθήκευση της σειράς των βιβλιοθηκών';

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
  String get peekHomeRows => 'Μερική εμφάνιση γραμμών Αρχικής';

  @override
  String get peekHomeRowsDescription =>
      'Εμφάνιση του επάνω μισού της πρώτης γραμμής στο κάτω μέρος της γραμμής πολυμέσων';

  @override
  String get mediaBarModeMoonfin => 'Moonfin';

  @override
  String get mediaBarModeMakd => 'MakD';

  @override
  String get mediaBarModeOff => 'Ανενεργό';

  @override
  String get mediaBarModeBookshelf => 'Ράφι βιβλίων';

  @override
  String get mediaBarModeGallery => 'Γκαλερί';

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
  String get mediaBarSourceType => 'Πηγή';

  @override
  String get mediaBarSourceRandom => 'Τυχαίο';

  @override
  String get mediaBarSortOrder => 'Σειρά ταξινόμησης';

  @override
  String get mediaBarSortOrderDescription =>
      'Σειρά εμφάνισης των επιλεγμένων διαφανειών της γραμμής πολυμέσων';

  @override
  String get mediaBarSortDefault => 'Προεπιλογή πηγής';

  @override
  String get mediaBarSortRandom => 'Τυχαίο';

  @override
  String get mediaBarSortDateAddedNewest =>
      'Ημερομηνία προσθήκης (νεότερα πρώτα)';

  @override
  String get mediaBarSortDateAddedOldest =>
      'Ημερομηνία προσθήκης (παλαιότερα πρώτα)';

  @override
  String get mediaBarSortReleaseDateNewest =>
      'Ημερομηνία κυκλοφορίας (νεότερα πρώτα)';

  @override
  String get mediaBarSortReleaseDateOldest =>
      'Ημερομηνία κυκλοφορίας (παλαιότερα πρώτα)';

  @override
  String get mediaBarNewReleaseBanner => 'Μπάνερ νέας κυκλοφορίας';

  @override
  String get mediaBarNewReleaseDaysDescription =>
      'Πόσο καιρό μετά την προβολή ενός επεισοδίου εξακολουθεί να θεωρείται νέο.';

  @override
  String get mediaBarNewSeries => 'Νέα σειρά';

  @override
  String get mediaBarNewSeason => 'Νέος κύκλος';

  @override
  String get mediaBarNewEpisode => 'Νέο επεισόδιο';

  @override
  String get mediaBarNewEpisodes => 'Νέα επεισόδια';

  @override
  String get mediaBarNewMovie => 'Νέα ταινία';

  @override
  String get mediaBarNewReleasesSection => 'Νέες κυκλοφορίες';

  @override
  String get mediaBarSourceNewReleasesAll => 'Νέες κυκλοφορίες';

  @override
  String get mediaBarNewReleaseBannerAllDescription =>
      'Επισήμανση νέων σειρών, κύκλων, επεισοδίων και ταινιών.';

  @override
  String get mediaBarNewReleaseKinds => 'Ετικέτες';

  @override
  String get mediaBarNewEpisodeDays => 'Χρονικό διάστημα νέου επεισοδίου';

  @override
  String get mediaBarNewMovieDays => 'Χρονικό διάστημα νέας ταινίας';

  @override
  String get mediaBarNewMovieDaysDescription =>
      'Πόσο καιρό παραμένει μια ταινία ως νέα μετά την κυκλοφορία της. Οι κινηματογραφικές ταινίες φτάνουν συχνά στους διακομιστές αρκετά μετά την κυκλοφορία τους, οπότε ορίστε μεγαλύτερο διάστημα σε σχέση με τα επεισόδια.';

  @override
  String get mediaBarNewMovieDetail => 'Εμφάνιση σλόγκαν';

  @override
  String get mediaBarNewMovieDetailDescription =>
      'Κάτω από το «Νέα ταινία» εμφανίζεται το σλόγκαν της ταινίας. Αν δεν υπάρχει, η ετικέτα εμφανίζεται μόνη της.';

  @override
  String get mediaBarFollowedFirst => 'Πρώτα οι σειρές που παρακολουθείτε';

  @override
  String get mediaBarFollowedFirstDescription =>
      'Οι σειρές που έχετε ξεκινήσει ή προσθέσει στα αγαπημένα εμφανίζονται πρώτες.';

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
  String get trailerVolume => 'Ένταση τρέιλερ';

  @override
  String get trailerVolumeDescription =>
      'Ένταση ήχου των τρέιλερ στη γραμμή πολυμέσων';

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
  String get previewVolume => 'Ένταση προεπισκόπησης';

  @override
  String get previewVolumeDescription =>
      'Ένταση αναπαραγωγής των προεπισκοπήσεων πολυμέσων στις κάρτες';

  @override
  String get latestMedia => 'Πρόσφατα Προστεθέντα Πολυμέσα';

  @override
  String get recentlyReleased => 'Πρόσφατα κυκλοφόρησε';

  @override
  String get recentlyReleasedSeriesType =>
      'Ταξινόμηση σειρών πρόσφατης κυκλοφορίας κατά';

  @override
  String get recentlyReleasedSeriesTypeDescription =>
      'Ταξινόμηση των γραμμών «Πρόσφατες κυκλοφορίες σειρών» στην Αρχική κατά ημερομηνία προβολής σειράς, τελευταίου κύκλου ή τελευταίου επεισοδίου';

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
  String get favoriteChannels => 'Αγαπημένα κανάλια';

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
  String get continueWatchingDefaultAction => 'Προεπιλεγμένη ενέργεια';

  @override
  String get continueWatchingDefaultActionDescription =>
      'Τι συμβαίνει όταν επιλέγετε ένα στοιχείο από τη «Συνέχεια παρακολούθησης» ή το «Επόμενο»';

  @override
  String get goToDetailsScreen => 'Μετάβαση στις λεπτομέρειες';

  @override
  String get playImmediately => 'Αναπαραγωγή αμέσως';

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
  String get homeRowsPadding => 'Απόσταση γραμμών';

  @override
  String get homeRowsPaddingDescription =>
      'Προσαρμόστε την απόσταση μεταξύ των γραμμών της Αρχικής';

  @override
  String get homeRowsPaddingClassic => 'Απόσταση κλασικών γραμμών';

  @override
  String get homeRowsPaddingModern => 'Απόσταση μοντέρνων γραμμών';

  @override
  String get homeRowsGenresAndStudios => 'Είδη και στούντιο';

  @override
  String get homeRowsExternalLists => 'Εξωτερικές λίστες';

  @override
  String get homeRowsStreamingServices => 'Υπηρεσίες streaming';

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
  String get pinSynced => 'Το PIN συγχρονίστηκε';

  @override
  String get pinResetFailed =>
      'Δεν ήταν δυνατή η εκκαθάριση του PIN στον διακομιστή. Αν παραμένει ορισμένο, ζητήστε από έναν διαχειριστή του διακομιστή να το αφαιρέσει.';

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
  String get screensaverDuringAudio =>
      'Εμφάνιση κατά τη μουσική και τα ηχητικά βιβλία';

  @override
  String get screensaverDuringAudioDescription =>
      'Επιτρέπει στην προφύλαξη οθόνης να ξεκινά όσο παίζει ήχος, ώστε το εξώφυλλο να μη μένει στην οθόνη για ώρες.';

  @override
  String get sleepAfterIdle => 'Αναστολή τηλεόρασης μετά από';

  @override
  String get sleepAfterIdleDescriptionAndroid =>
      'Κλείνει το Moonfin μετά από αυτό το διάστημα χωρίς πάτημα κουμπιού, ώστε να ενεργοποιηθούν η προφύλαξη οθόνης και ο χρονοδιακόπτης ύπνου της τηλεόρασής σας. Ό,τι βρίσκεται σε παύση διακόπτεται πρώτα, ώστε να διατηρείται το σημείο συνέχισης.';

  @override
  String get sleepAfterIdleDescriptionAppleTv =>
      'Μετά από αυτό το διάστημα χωρίς πάτημα κουμπιού, ο έλεγχος της οθόνης επιστρέφει στην προφύλαξη οθόνης και τη ρύθμιση αναστολής λειτουργίας του Apple TV σας. Το Moonfin παραμένει ανοιχτό, ώστε να συνεχίζετε ακριβώς από εκεί που μείνατε.';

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
  String get screensaverVisualComponents => 'Οπτικά στοιχεία';

  @override
  String get screensaverLibraryContent => 'Περιεχόμενο βιβλιοθήκης';

  @override
  String get screensaverBackdrop => 'σκηνικό';

  @override
  String get screensaverBackdropBlack => 'Μαύρος';

  @override
  String get screensaverBackdropMoonfin => 'Moonfin';

  @override
  String get screensaverBackdropCalm => 'Ήρεμο';

  @override
  String get screensaverBackdropNeonPulse => 'Neon Pulse';

  @override
  String get screensaverBackdropAurora => 'Σέλας';

  @override
  String get screensaverAdditionalComponent => 'Επιπλέον στοιχείο';

  @override
  String get screensaverComponentMoonfinLogo => 'Λογότυπο Moonfin';

  @override
  String get screensaverComponentRunner => 'Δρομέας';

  @override
  String get screensaverComponentMovement => 'Κίνηση στοιχείων';

  @override
  String get screensaverComponentPosition => 'Θέση στοιχείων';

  @override
  String get screensaverComponentSize => 'Μέγεθος στοιχείων';

  @override
  String get screensaverSourceLibrariesDefault => 'Όλα (Προεπιλογή)';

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
  String get mdblistWatchingNow => 'Παρακολουθούν στο MDBList';

  @override
  String watchingNowWatchersCount(int count) {
    return '$count βλέπουν';
  }

  @override
  String watchingNowLiveSummary(String users, String movies, String shows) {
    return '$users παρακολουθούν τώρα · $movies ταινίες · $shows σειρές';
  }

  @override
  String watchingNowLiveSummaryToday(
    String users,
    String movies,
    String shows,
  ) {
    return '$users παρακολούθησαν σήμερα · $movies ταινίες · $shows σειρές';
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
  String get moonbaseAddress => 'Διεύθυνση Moonbase';

  @override
  String get pluginConnected => 'Συνδεδεμένο';

  @override
  String pluginConnectedVersion(String version) {
    return 'Συνδεδεμένο, έκδοση $version';
  }

  @override
  String get pluginSyncOn => 'Συγχρονισμός ενεργός';

  @override
  String get pluginSyncOff => 'Συγχρονισμός ανενεργός';

  @override
  String get syncProfileDescription =>
      'Αυτή η συσκευή συγχρονίζεται με το προφίλ που επιλέγετε μέχρι να επιλέξετε κάποιο άλλο.';

  @override
  String get profileAppliesEverywhere => 'Ισχύει παντού';

  @override
  String get profileOverridesGlobal => 'Παρακάμπτει τις καθολικές ρυθμίσεις';

  @override
  String get profileThisDevice => 'Αυτή η συσκευή';

  @override
  String get profileLoad => 'Φόρτωση';

  @override
  String get profileLoadSubtitle => 'Από τον διακομιστή σε αυτή τη συσκευή';

  @override
  String get profileSaveSubtitle => 'Από αυτή τη συσκευή στον διακομιστή';

  @override
  String resetNamedProfile(String profile) {
    return 'Επαναφορά προφίλ $profile';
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
  String get genresAndTags => 'Είδη και ετικέτες';

  @override
  String get seerrDiscoveryRows => 'Σειρές ανακάλυψης Seerr';

  @override
  String get seerrDiscoverSliders => 'Καρουζέλ ανακάλυψης Seerr';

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
  String get showMissingCollectionItems =>
      'Εμφάνιση στοιχείων συλλογής που λείπουν';

  @override
  String get showMissingCollectionItemsDesc =>
      'Συμπερίληψη των στοιχείων που λείπουν στις σελίδες συλλογών';

  @override
  String get showSeerrAvailabilityBadges =>
      'Εμφάνιση σημάτων διαθεσιμότητας Seerr';

  @override
  String get showSeerrAvailabilityBadgesDescription =>
      'Εμφάνιση της κατάστασης Seerr στις αφίσες και στους κύκλους σε όλη την εφαρμογή';

  @override
  String get seerrBadgeStyle => 'Στιλ σήματος';

  @override
  String get seerrBadgeStyleDescription =>
      'Το σήμα τοποθετεί την κουκκίδα του Seerr σε μια γωνία. Το μπάνερ εμφανίζει την κατάσταση σε όλο το πάνω μέρος της αφίσας.';

  @override
  String get seerrBadgeStyleBadge => 'Σήμα';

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
  String get seerrTestNotification => 'Αποστολή δοκιμαστικής ειδοποίησης';

  @override
  String get seerrTestNotificationDesc =>
      'Επαλήθευση παράδοσης ειδοποιήσεων push εντός εφαρμογής και στο παρασκήνιο';

  @override
  String seerrTestNotificationSentBody(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString συσκευές',
      one: '1 συσκευή',
    );
    return 'Απεστάλη σε $_temp0.';
  }

  @override
  String get seerrTestNotificationPushDisabled =>
      'Η ειδοποίηση εντός εφαρμογής στάλθηκε. Οι ειδοποιήσεις push του διακομιστή δεν είναι ενεργοποιημένες.';

  @override
  String get seerrTestNotificationFailed =>
      'Αποτυχία αποστολής δοκιμαστικής ειδοποίησης';

  @override
  String get seerrPushServerStatus => 'Push διακομιστή';

  @override
  String get seerrPushDeviceStatus => 'Push συσκευής';

  @override
  String get seerrPushDeviceRegistered => 'Εγγεγραμμένη';

  @override
  String get seerrPushDeviceNotRegistered => 'Μη εγγεγραμμένη';

  @override
  String get notificationsTitle => 'Ειδοποιήσεις';

  @override
  String get notificationsSettingsSubtitle =>
      'Ειδοποιήσεις από τον διακομιστή σας, ώρες ησυχίας και ιστορικό';

  @override
  String get notificationsSeerrLink =>
      'Επιλέξτε ποιες ειδοποιήσεις για αιτήματα, προβλήματα και τη βιβλιοθήκη θα λαμβάνετε';

  @override
  String get notificationsLibrarySection => 'Βιβλιοθήκη';

  @override
  String get notificationsNewEpisodes => 'Νέα επεισόδια';

  @override
  String get notificationsNewEpisodesDescription =>
      'Για τις ταινίες λαμβάνετε πάντα ειδοποιήσεις. Ως σειρές που παρακολουθείτε θεωρούνται όσες έχετε στα Αγαπημένα ή έχετε ξεκινήσει.';

  @override
  String get notificationsNewEpisodesAll => 'Όλες οι σειρές';

  @override
  String get notificationsNewEpisodesWatching => 'Μόνο σειρές που παρακολουθώ';

  @override
  String get notificationsRecordings => 'Εγγραφές';

  @override
  String get notificationsRecordingsSubtitle =>
      'Όταν μια προγραμματισμένη εγγραφή ολοκληρωθεί ή αποτύχει';

  @override
  String get notificationsOtherSection => 'Αλλος';

  @override
  String get quietHours => 'Ώρες ησυχίας';

  @override
  String get quietHoursSubtitle =>
      'Αναστολή ειδοποιήσεων τηλεφώνου και αποστολή μίας σύνοψης όταν ολοκληρωθούν';

  @override
  String get quietHoursStart => 'Έναρξη';

  @override
  String get quietHoursEnd => 'Λήξη';

  @override
  String get notificationHistory => 'Ιστορικό ειδοποιήσεων';

  @override
  String notificationHistoryUnread(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString μη αναγνωσμένες',
      one: '1 μη αναγνωσμένη',
      zero: 'Καμία μη αναγνωσμένη',
    );
    return '$_temp0';
  }

  @override
  String get notificationHistoryEmpty => 'Δεν υπάρχουν ακόμη ειδοποιήσεις';

  @override
  String testNotificationSent(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString συσκευές',
      one: '1 συσκευή',
    );
    return 'Στάλθηκε σε $_temp0.';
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
          '$countString συσκευές δεν είναι πλέον καταχωρισμένες και αφαιρέθηκαν.',
      one: '1 συσκευή δεν είναι πλέον καταχωρισμένη και αφαιρέθηκε.',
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
      other: 'Δεν ήταν δυνατή η επικοινωνία με $countString συσκευές.',
      one: 'Δεν ήταν δυνατή η επικοινωνία με 1 συσκευή.',
    );
    return '$_temp0';
  }

  @override
  String get testNotificationNoDevices =>
      'Η ειδοποίηση εντός εφαρμογής στάλθηκε. Δεν υπάρχουν συσκευές εγγεγραμμένες για ειδοποιήσεις push.';

  @override
  String get notificationChannelGeneral => 'Γενικά';

  @override
  String get notificationChannelRequests => 'Νέα αιτήματα';

  @override
  String get notificationChannelRequestUpdates => 'Ενημερώσεις αιτημάτων';

  @override
  String get notificationChannelIssues => 'Ζητήματα';

  @override
  String get notificationChannelNewMedia => 'Νέο περιεχόμενο';

  @override
  String get notificationChannelReminders => 'Υπενθυμίσεις';

  @override
  String get notificationChannelMessages => 'Μηνύματα διακομιστή';

  @override
  String get notificationChannelWatchParty => 'Ομαδικές προβολές';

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
    return 'Λήψη · $done / $total';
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
  String get seerrWaitingForImport => 'Έγινε λήψη, αναμονή εισαγωγής';

  @override
  String get seerrDownloadStalled => 'Στάσιμο';

  @override
  String get seerrDownloadFailed => 'Αποτυχία λήψης';

  @override
  String get seerrImportBlocked => 'Η εισαγωγή αποκλείστηκε';

  @override
  String get seerrNotFoundYet => 'Δεν βρέθηκε ακόμα';

  @override
  String get seerrSearchingIndexers => 'Αναζήτηση σε ευρετήρια';

  @override
  String seerrNotFoundYetSearched(String when) {
    return 'Δεν βρέθηκε ακόμη · αναζήτηση $when';
  }

  @override
  String get seerrNotAvailableYet => 'Δεν είναι ακόμη διαθέσιμο';

  @override
  String seerrAvailableOn(String date) {
    return 'Διαθέσιμο: $date';
  }

  @override
  String seerrNextEpisodeOn(String date) {
    return 'Επόμενο επεισόδιο: $date';
  }

  @override
  String get seerrGetDifferentRelease => 'Λήψη άλλης έκδοσης';

  @override
  String seerrGetDifferentReleaseConfirm(String service, String release) {
    return 'Η υπηρεσία $service θα αφαιρέσει την έκδοση $release από το πρόγραμμα λήψεων, θα την αποκλείσει ώστε να μη ληφθεί ξανά και θα αναζητήσει άλλη.';
  }

  @override
  String seerrGetDifferentReleaseDone(String service) {
    return 'Αφαιρέθηκε. Η υπηρεσία $service αναζητά άλλη έκδοση.';
  }

  @override
  String get seerrGetDifferentReleaseFailed =>
      'Δεν ήταν δυνατή η αφαίρεση της λήψης';

  @override
  String itemsCount(int count) {
    return '$count Είδη';
  }

  @override
  String get seerrSettings => 'Ρυθμίσεις Seerr';

  @override
  String get requestMore => 'Ζητήστε περισσότερα';

  @override
  String get requestMore4k => 'Αίτημα για περισσότερα σε 4K';

  @override
  String get request => 'Αίτηση';

  @override
  String get request4k => 'Αίτημα 4K';

  @override
  String get requested4k => 'Ζητήθηκε σε 4K';

  @override
  String get cancelRequest => 'Ακύρωση αιτήματος';

  @override
  String get cancelRequest4k => 'Ακύρωση αιτήματος 4K';

  @override
  String get playInMoonfin => 'Αναπαραγωγή στο Moonfin';

  @override
  String get requestedByLabel => 'Αίτημα από';

  @override
  String requestedByName(String name) {
    return 'Ζητήθηκε από $name';
  }

  @override
  String get manageRequests => 'Διαχείριση αιτημάτων';

  @override
  String get watchlist => 'Λίστα παρακολούθησης';

  @override
  String get onWatchlist => 'Στη λίστα παρακολούθησης';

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
  String get removeRequest => 'Αφαίρεση αιτήματος';

  @override
  String removeFailedRequestForTitle(String title) {
    return 'Το αποτυχημένο αίτημά σας για «$title» θα διαγραφεί. Μπορείτε να το ζητήσετε ξανά αργότερα.';
  }

  @override
  String get removeFailedRequestRefused =>
      'Το αίτημα δεν αφαιρέθηκε. Έγινε νέα προσπάθεια ή έφτασε μέρος του.';

  @override
  String removeOthersFailedRequestForTitle(String title, String name) {
    return 'Το αποτυχημένο αίτημα του χρήστη $name για «$title» θα διαγραφεί. Μπορεί να το ζητήσει ξανά αργότερα.';
  }

  @override
  String get removeFailedRequestError =>
      'Δεν ήταν δυνατή η αφαίρεση του αιτήματος. Δοκιμάστε ξανά.';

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
    return 'Αίτημα για $type σε 4K';
  }

  @override
  String get submitRequest => 'Υποβολή Αίτησης';

  @override
  String get allSeasons => 'Όλες τις εποχές';

  @override
  String get seerrSeriesContinuing =>
      'Η σειρά συνεχίζεται · Μπορείτε να ζητήσετε μελλοντικούς κύκλους';

  @override
  String get seerrSeriesMatchDescription =>
      'Δεν μπορέσαμε να αντιστοιχίσουμε αυτόματα αυτή τη σειρά. Επιλέξτε τη σωστή παρακάτω.';

  @override
  String get seerrSeriesNoMatch =>
      'Δεν μπορέσαμε να βρούμε αντιστοίχιση για αυτή τη σειρά, οπότε δεν είναι δυνατή η αποστολή αιτήματος.';

  @override
  String get seerrSeriesMatchFailed =>
      'Το Sonarr δεν μπόρεσε να βρει αντιστοίχιση για αυτή τη σειρά ή δεν ήταν δυνατή η σύνδεση μαζί του. Δοκιμάστε ξανά ή ελέγξτε τη σειρά στο Seerr.';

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
  String get issueTypeMetadata => 'Λεπτομέρειες ή εικαστικά';

  @override
  String get issueTypeVersion => 'Λάθος έκδοση';

  @override
  String get issueDetailsOptional => 'Λεπτομέρειες (προαιρετικό)';

  @override
  String get issueDetailsRequiredHint =>
      'Περιγράψτε το πρόβλημα για να το αναφέρετε στην κατηγορία «Άλλο».';

  @override
  String issueDetailsTooLong(int max) {
    return 'Χρησιμοποιήστε έως $max χαρακτήρες.';
  }

  @override
  String get issueReportPrivate =>
      'Μόνο εσείς και οι διαχειριστές μπορείτε να δείτε την αναφορά σας.';

  @override
  String get issueReportSharedWithTracker =>
      'Μόνο εσείς και οι διαχειριστές μπορείτε να δείτε την αναφορά σας στο Silo. Αποστέλλεται επίσης, με το όνομά σας, στο σύστημα παρακολούθησης προβλημάτων που χρησιμοποιούν οι διαχειριστές.';

  @override
  String get issueReported => 'Το πρόβλημα αναφέρθηκε';

  @override
  String get issueStatusDismissed => 'Απορρίφθηκε';

  @override
  String issueReportCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count αναφορές',
      one: '1 αναφορά',
    );
    return '$_temp0';
  }

  @override
  String reportedByNameAndOthers(String name, int count) {
    return 'Αναφορά από $name και $count ακόμα';
  }

  @override
  String get issueCommentSharedWithTracker =>
      'Τα σχόλια αποστέλλονται επίσης στο σύστημα παρακολούθησης προβλημάτων που χρησιμοποιούν οι διαχειριστές του διακομιστή σας.';

  @override
  String get withdrawIssueAction => 'Απόσυρση προβλήματος';

  @override
  String get withdrawIssueConfirm =>
      'Απόσυρση αυτού του προβλήματος; Η αναφορά και τα σχόλιά σας θα διαγραφούν.';

  @override
  String get deleteSiloIssueConfirm =>
      'Διαγραφή αυτού του προβλήματος; Οι αναφορές και το χρονολόγιό του θα διαγραφούν. Τυχόν αντίγραφο στο σύστημα παρακολούθησης προβλημάτων παραμένει.';

  @override
  String get issueReportDisabled =>
      'Η αναφορά προβλημάτων είναι απενεργοποιημένη σε αυτόν τον διακομιστή.';

  @override
  String get issueReportUnavailable =>
      'Αυτός ο τίτλος δεν είναι πλέον διαθέσιμος για εσάς.';

  @override
  String get issueReportQuota =>
      'Έχετε πάρα πολλά ανοιχτά προβλήματα. Μπορείτε να αναφέρετε περισσότερα μόλις επιλυθούν ορισμένα.';

  @override
  String get issueReportLater =>
      'Δεν μπορείτε να αναφέρετε άλλα προβλήματα αυτή τη στιγμή. Δοκιμάστε ξανά αργότερα.';

  @override
  String get issueReportFailed =>
      'Δεν ήταν δυνατή η αναφορά αυτού του προβλήματος. Δοκιμάστε ξανά.';

  @override
  String get issueActionFailed =>
      'Δεν ήταν δυνατή η ενημέρωση αυτού του προβλήματος. Δοκιμάστε ξανά.';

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
      'Η ζωντανή τηλεόραση απαιτεί Emby Premiere. Χωρίς αυτό, ο διακομιστής δεν εισάγει κανάλια και δεν πραγματοποιεί εγγραφές.';

  @override
  String get adminPremiereNoteBackups =>
      'Η λειτουργία «Αντίγραφα ασφαλείας και επαναφορά» απαιτεί Emby Premiere μετά τη λήξη της δοκιμαστικής περιόδου.';

  @override
  String get adminGeneralRunAtStartup =>
      'Εκτέλεση του διακομιστή κατά την εκκίνηση';

  @override
  String get adminGeneralLaunchWebApp =>
      'Άνοιγμα της εφαρμογής web σε πρόγραμμα περιήγησης κατά την εκκίνηση του διακομιστή';

  @override
  String get adminGeneralBannerText => 'Κείμενο μπάνερ αρχικής οθόνης';

  @override
  String get adminGeneralBannerTextHelp =>
      'Εμφανίζεται σε κάθε χρήστη στην αρχική του οθόνη';

  @override
  String get adminGeneralSectionMaintenance => 'Λειτουργία συντήρησης';

  @override
  String get adminGeneralMaintenanceMode =>
      'Ενεργοποίηση λειτουργίας συντήρησης στον διακομιστή';

  @override
  String get adminGeneralMaintenanceModeHelp =>
      'Οι χρήστες βλέπουν μόνο το μήνυμα συντήρησης.';

  @override
  String get adminGeneralMaintenanceMessage => 'Μήνυμα συντήρησης';

  @override
  String get adminGeneralMaintenanceMessageHelp =>
      'Αφήστε το κενό για να εμφανίζεται ένα γενικό μήνυμα στη γλώσσα κάθε χρήστη.';

  @override
  String get adminGeneralSectionUpdates => 'Αυτόματες ενημερώσεις';

  @override
  String get adminGeneralAutoUpdate => 'Αυτόματη ενημέρωση του διακομιστή';

  @override
  String get adminGeneralAutoRestart =>
      'Αυτόματη επανεκκίνηση για εφαρμογή ενημερώσεων';

  @override
  String get adminGeneralAutoRestartHelp =>
      'Ο διακομιστής επανεκκινείται μόνο όταν δεν υπάρχουν ενεργοί χρήστες.';

  @override
  String adminTaskTriggerSystemEvent(String event) {
    return 'Μετά από συμβάν συστήματος ($event)';
  }

  @override
  String get adminPluginNeedsPremiere =>
      'Απαιτεί Emby Premiere μετά από δωρεάν δοκιμή 14 ημερών';

  @override
  String get adminEmbyBackupsHelp =>
      'Το Emby δημιουργεί αντίγραφα ασφαλείας μέσω του πρόσθετου «Αντίγραφα ασφαλείας και επαναφορά».';

  @override
  String get adminEmbyBackupsNoPlugin =>
      'Το πρόσθετο «Αντίγραφα ασφαλείας και επαναφορά» δεν είναι εγκατεστημένο. Εγκαταστήστε το από τον κατάλογο πρόσθετων για να δημιουργήσετε αντίγραφα ασφαλείας αυτού του διακομιστή.';

  @override
  String get adminEmbyBackupNow => 'Δημιουργία αντιγράφου ασφαλείας τώρα';

  @override
  String get adminEmbyFullBackup => 'Πλήρες αντίγραφο ασφαλείας';

  @override
  String get adminEmbyLightBackups => 'Αντίγραφα ασφαλείας βάσης δεδομένων';

  @override
  String adminEmbyBackupServerVersion(String version) {
    return 'Emby $version';
  }

  @override
  String adminEmbyRestoreConfirm(String name) {
    return 'Επαναφορά του «$name»; Θα αντικαταστήσει τις βιβλιοθήκες, τις ρυθμίσεις, τους χρήστες και τους κωδικούς πρόσβασης αυτού του διακομιστή και θα τον τερματίσει μόλις ολοκληρωθεί. Ίσως χρειαστεί να τον εκκινήσετε ξανά μόνοι σας.';
  }

  @override
  String get adminEmbyRestoreServerId =>
      'Επαναφορά του αναγνωριστικού διακομιστή';

  @override
  String get adminEmbyRestoreServerIdHelp =>
      'Απενεργοποιήστε το όταν επαναφέρετε το ίδιο αντίγραφο ασφαλείας σε περισσότερους από έναν διακομιστές.';

  @override
  String get adminEmbyRestoreShuttingDown =>
      'Η επαναφορά ολοκληρώθηκε και ο διακομιστής τερματίζεται. Εκκινήστε τον ξανά αν δεν επανεκκινηθεί μόνος του.';

  @override
  String get adminHiddenRemotely =>
      'Απόκρυψη από τις οθόνες εισόδου σε απομακρυσμένη σύνδεση';

  @override
  String get adminHiddenFromUnusedDevices =>
      'Απόκρυψη από τις οθόνες εισόδου σε συσκευές όπου δεν έχει συνδεθεί ποτέ';

  @override
  String get adminSimultaneousStreamLimitHelp =>
      'Περιορίζει πόσα βίντεο μπορεί να αναπαράγει ταυτόχρονα αυτός ο χρήστης.';

  @override
  String get adminUnlimited => 'Χωρίς όριο';

  @override
  String get adminAutoRemoteQuality => 'Αυτόματη απομακρυσμένη ποιότητα (Mbps)';

  @override
  String get adminAutoRemoteQualityHelp =>
      'Χρησιμοποιείται απομακρυσμένα όταν το πρόγραμμα αναπαραγωγής είναι ρυθμισμένο σε αυτόματη ποιότητα. Αφήστε το κενό για αυτόματο εντοπισμό.';

  @override
  String get adminAllowCameraUpload =>
      'Να επιτρέπεται η μεταφόρτωση από κάμερα';

  @override
  String get adminAllowSubtitleDownloading => 'Να επιτρέπεται η λήψη υποτίτλων';

  @override
  String get adminAllowMediaConversion =>
      'Να επιτρέπεται η μετατροπή πολυμέσων';

  @override
  String get adminAllowSyncTranscoding =>
      'Να επιτρέπονται οι λήψεις που απαιτούν μετακωδικοποίηση';

  @override
  String get adminAllowSharingPersonalItems =>
      'Να επιτρέπεται η κοινή χρήση λιστών αναπαραγωγής με άλλους χρήστες';

  @override
  String get adminAllowPreferenceAccess =>
      'Να επιτρέπεται η αλλαγή του κωδικού πρόσβασης και της εικόνας προφίλ';

  @override
  String get adminTagMode => 'Λειτουργία ετικετών';

  @override
  String get adminEmbyConnect => 'Emby Συνδεθείτε';

  @override
  String get adminEmbyConnectUser => 'Όνομα χρήστη ή email του Emby Connect';

  @override
  String get adminEmbyConnectHelp =>
      'Επιτρέπει σε αυτόν τον χρήστη να συνδεθεί από οποιαδήποτε εφαρμογή Emby χωρίς να γνωρίζει τη διεύθυνση του διακομιστή.';

  @override
  String get adminEmbyConnectLink => 'Σύνδεση';

  @override
  String get adminEmbyConnectUnlink => 'Αποσύνδεση';

  @override
  String get adminEmbyConnectLinked => 'Συνδεδεμένο με Emby Connect';

  @override
  String get adminEmbyConnectPending =>
      'Η πρόσκληση στάλθηκε. Η σύνδεση θα πραγματοποιηθεί μόλις γίνει αποδεκτή.';

  @override
  String get adminEmbyConnectUnlinked =>
      'Η σύνδεση με το Emby Connect αφαιρέθηκε';

  @override
  String get adminEmbyConnectNotFound =>
      'Δεν υπάρχει λογαριασμός Emby Connect με αυτό το όνομα χρήστη ή email.';

  @override
  String get adminLibImportPlaylists => 'Εισαγωγή αρχείων λίστας αναπαραγωγής';

  @override
  String get adminLibExcludeFromSearch => 'Εξαίρεση από την καθολική αναζήτηση';

  @override
  String get adminLibForcedSubtitlesOnly => 'Λήψη μόνο υποχρεωτικών υποτίτλων';

  @override
  String get adminLibImportCollections =>
      'Εισαγωγή συλλογών από υπηρεσίες λήψης μεταδεδομένων';

  @override
  String get adminLibThumbnailInterval =>
      'Χρονικό διάστημα μικρογραφιών προεπισκόπησης';

  @override
  String adminLibThumbnailEverySeconds(int count) {
    return 'Κάθε $count δευτερόλεπτα';
  }

  @override
  String get adminLibThumbnailAtChapters => 'Στους δείκτες κεφαλαίων';

  @override
  String get adminLibSaveThumbnailsWithMedia =>
      'Αποθήκευση μικρογραφιών προεπισκόπησης στους φακέλους πολυμέσων';

  @override
  String get adminLibrarySectionMarkers => 'Δείκτες εισαγωγής';

  @override
  String get adminLibIntroDetection => 'Εντοπισμός εισαγωγών';

  @override
  String get adminLibIntroDetectionDuringScan =>
      'Εντοπισμός εισαγωγών κατά τη σάρωση της βιβλιοθήκης';

  @override
  String get adminProviderEmbyGuide => 'Δεδομένα οδηγού Emby';

  @override
  String get adminLiveTvEmbyGuideSelectLineup =>
      'Επιλέξτε μια λίστα καναλιών. Αν δεν εμφανίζεται καμία, ελέγξτε τον ταχυδρομικό κώδικα. Οι λίστες καναλιών απαιτούν Emby Premiere.';

  @override
  String get adminLiveTvWakeServer => 'Αφύπνιση του διακομιστή για εγγραφές';

  @override
  String get adminDrawerLiveTvChannels => 'Κανάλια ζωντανής τηλεόρασης';

  @override
  String get adminPageDescLiveTvChannels =>
      'Ενεργοποιήστε ή απενεργοποιήστε κανάλια και ορίστε τη σειρά τους';

  @override
  String get adminLiveTvChannelsEmpty =>
      'Δεν υπάρχουν ακόμη κανάλια. Θα εμφανιστούν εδώ μόλις ρυθμιστεί ένας δέκτης και ο διακομιστής εισαγάγει τα κανάλια του.';

  @override
  String get adminTranscodingHwaAdvanced => 'Προχωρημένος';

  @override
  String get adminTranscodingHwaHelp =>
      'Η επιλογή «Για προχωρημένους» σας επιτρέπει να επιλέξετε και να ορίσετε τη σειρά των κωδικοποιητών υλικού.';

  @override
  String get adminTranscodingHwDecoders =>
      'Προτιμώμενοι αποκωδικοποιητές υλικού';

  @override
  String get adminTranscodingHwEncoders => 'Προτιμώμενοι κωδικοποιητές υλικού';

  @override
  String get adminTranscodingTempPathHelp =>
      'Πού αποθηκεύει ο μετακωδικοποιητής τα αρχεία εργασίας του. Αφήστε το κενό για να χρησιμοποιηθεί ο φάκελος δεδομένων του διακομιστή.';

  @override
  String get adminTranscodingThrottleHelp =>
      'Επιβραδύνει τη μετακωδικοποίηση μόλις αποθηκευτεί επαρκές υλικό στην προσωρινή μνήμη, για μείωση της χρήσης CPU.';

  @override
  String get adminTranscodingDownmixHelp =>
      'Αυξάνει την ένταση όταν γίνεται μίξη ήχου σε λιγότερα κανάλια. Η τιμή 1 διατηρεί την αρχική ένταση.';

  @override
  String get adminTranscodingFontExtraction =>
      'Να επιτρέπεται η εξαγωγή γραμματοσειρών σε πραγματικό χρόνο';

  @override
  String get adminTranscodingMaxResolution =>
      'Μέγιστη ανάλυση μετακωδικοποίησης';

  @override
  String get adminTranscodingMaxResolutionHelp =>
      'Όριο για κάθε μετακωδικοποίηση, ανεξάρτητα από την ποιότητα που ζητά η εφαρμογή.';

  @override
  String get adminTranscodingToneMapSoftware =>
      'Χαρτογράφηση τόνων σε μετακωδικοποιήσεις λογισμικού';

  @override
  String get adminTranscodingToneMapHardware =>
      'Χαρτογράφηση τόνων σε μετακωδικοποιήσεις υλικού';

  @override
  String get adminTranscodingToneMapHelp =>
      'Αποτρέπει τη σκοτεινή και ξεθωριασμένη εμφάνιση των βίντεο HDR κατά τη μετακωδικοποίηση.';

  @override
  String get adminNetworkingLocalAddress => 'Τοπική διεύθυνση IP';

  @override
  String get adminNetworkingLocalAddressHelp =>
      'Η τοπική διεύθυνση που παρέχει ο διακομιστής στις εφαρμογές. Αφήστε το κενό για αυτόματο εντοπισμό.';

  @override
  String get adminNetworkingBehindProxy =>
      'Η διαχείριση του HTTPS γίνεται από αντίστροφο διακομιστή μεσολάβησης';

  @override
  String get adminNetworkingExternalDomain => 'Εξωτερικός τομέας';

  @override
  String get adminNetworkingExternalDomainHelp =>
      'Ένας τομέας ή όνομα δυναμικού DNS για απομακρυσμένες συνδέσεις, χωρίς πρωτόκολλο ή θύρα. Απαιτείται για προσαρμοσμένο πιστοποιητικό.';

  @override
  String get adminNetworkingUpnp =>
      'Ενεργοποίηση αυτόματης αντιστοίχισης θυρών';

  @override
  String get adminNetworkingUpnpHelp =>
      'Προσπαθεί να αντιστοιχίσει τη δημόσια θύρα στην τοπική μέσω UPnP. Ορισμένοι δρομολογητές δεν το υποστηρίζουν.';

  @override
  String get adminNetworkingProxyHeaders =>
      'Ανάγνωση κεφαλίδων διακομιστή μεσολάβησης για διευθύνσεις πελατών';

  @override
  String get adminNetworkingProxyHeadersHelp =>
      'Χρησιμοποιεί κεφαλίδες όπως X-Forwarded-For για τον εντοπισμό της διεύθυνσης κάθε πελάτη. Ενεργοποιήστε το μόνο πίσω από αντίστροφο διακομιστή μεσολάβησης.';

  @override
  String get adminNetworkingProxyHeadersRemote =>
      'Μόνο όταν περιέχουν απομακρυσμένες διευθύνσεις';

  @override
  String get adminNetworkingIpv4Only => 'Χρήση IPv4 για εξερχόμενα αιτήματα';

  @override
  String get adminNetworkingIpv4OnlyHelp =>
      'Για περιπτώσεις όπου οι πάροχοι μεταδεδομένων και άλλες υπηρεσίες δεν είναι προσβάσιμοι μέσω IPv6.';

  @override
  String get adminOnePerLine => 'Ένα ανά γραμμή';

  @override
  String get adminStreamingStreamLimit => 'Μέγιστες ταυτόχρονες ροές βίντεο';

  @override
  String get adminStreamingStreamLimitHelp =>
      'Πόσα βίντεο μπορούν να αναπαράγονται ταυτόχρονα στον διακομιστή. Το 0 σημαίνει χωρίς όριο.';

  @override
  String get adminSyncJobsConversions => 'Εργασίες μετατροπής';

  @override
  String get adminSyncJobsDownloads => 'Εργασίες λήψης';

  @override
  String get adminSyncJobsEmpty => 'Δεν υπάρχουν εργασίες';

  @override
  String get adminSyncJobCancel => 'Ακύρωση εργασίας';

  @override
  String adminSyncJobCancelConfirm(String name) {
    return 'Να ακυρωθεί η εργασία $name και να αφαιρεθεί από τη λίστα;';
  }

  @override
  String get adminSyncJobConverting => 'Μετατρέπεται';

  @override
  String get adminSyncJobReady => 'Έτοιμο για μεταφορά';

  @override
  String get adminSyncJobTransferring => 'Μεταφέρεται';

  @override
  String get adminSyncJobCompletedWithError => 'Ολοκληρώθηκε με σφάλματα';

  @override
  String adminSyncJobItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count στοιχεία',
      one: '1 στοιχείο',
    );
    return '$_temp0';
  }

  @override
  String get adminDrawerDatabase => 'Βάση δεδομένων';

  @override
  String get adminPageDescDatabase => 'Μέγεθος και συντήρηση κρυφής μνήμης';

  @override
  String get adminDatabaseWarning =>
      'Αυτές είναι επιλογές για προχωρημένους. Αφήστε τις στις προεπιλεγμένες τιμές, εκτός αν έχετε λόγο να τις αλλάξετε.';

  @override
  String get adminDatabaseCacheSize =>
      'Μέγεθος κρυφής μνήμης βάσης δεδομένων (MB)';

  @override
  String get adminDatabaseCacheSizeHelp =>
      'Πόσο μέρος κάθε αρχείου της βάσης δεδομένων διατηρεί ο διακομιστής στη μνήμη. Μεγαλύτερη τιμή μπορεί να επιταχύνει τον διακομιστή. Ισχύει μετά από επανεκκίνηση.';

  @override
  String get adminDatabaseOptimize =>
      'Βελτιστοποίηση της βάσης δεδομένων κατά τον τερματισμό του διακομιστή';

  @override
  String get adminDatabaseOptimizeHelp =>
      'Συνήθως δεν κάνει τίποτα, αλλά κατά διαστήματα εκτελεί μια ανάλυση που βοηθά τα ερωτήματα του διακομιστή. Ο τερματισμός μπορεί να διαρκεί περισσότερο.';

  @override
  String get adminDatabaseAnalysisLimit => 'Όριο γραμμών ανάλυσης';

  @override
  String get adminDatabaseAnalysisLimitHelp =>
      'Περίπου πόσες γραμμές από κάθε ευρετήριο διαβάζει το βήμα βελτιστοποίησης. Περισσότερες γραμμές αποδίδουν καλύτερα, αλλά μπορεί να καθυστερούν τον τερματισμό.';

  @override
  String get adminDatabaseVacuum =>
      'Αναδόμηση και συμπίεση της βάσης δεδομένων στην επόμενη εκκίνηση';

  @override
  String get adminDatabaseVacuumHelp =>
      'Αναδομεί το αρχείο της βάσης δεδομένων ώστε να καταλαμβάνει τον ελάχιστο δυνατό χώρο, κάτι που μπορεί να βελτιώσει την απόδοση. Ο διακομιστής δεν μπορεί να χρησιμοποιηθεί όσο εκτελείται και δεν εμφανίζεται πρόοδος, γι\' αυτό μην τον κλείσετε αναγκαστικά. Απενεργοποιείται αυτόματα μετά από εκείνη την εκκίνηση.';

  @override
  String get adminDrawerCinemaIntros => 'Κινηματογραφικές εισαγωγές';

  @override
  String get adminPageDescCinemaIntros =>
      'Τρέιλερ και εισαγωγές πριν από την αναπαραγωγή';

  @override
  String get adminCinemaIntrosPlayBefore => 'Αναπαραγωγή εισαγωγών πριν από';

  @override
  String get adminCinemaIntrosUpcoming =>
      'Συμπερίληψη τρέιλερ από νέες και επερχόμενες ταινίες';

  @override
  String get adminCinemaIntrosOlder =>
      'Συμπερίληψη τρέιλερ από παλαιότερες ταινίες';

  @override
  String get adminCinemaIntrosLibrary =>
      'Συμπερίληψη τρέιλερ από ταινίες στις βιβλιοθήκες μου';

  @override
  String get adminCinemaIntrosLibraryHelp => 'Απαιτεί ρύθμιση τοπικών τρέιλερ.';

  @override
  String get adminCinemaIntrosCount => 'Αριθμός τρέιλερ προς αναπαραγωγή';

  @override
  String get adminCinemaIntrosParental => 'Έξυπνος γονικός έλεγχος';

  @override
  String get adminCinemaIntrosParentalHelp =>
      'Επιλέγει μόνο τρέιλερ με την ίδια ή χαμηλότερη καταλληλότητα από το περιεχόμενο που παρακολουθείτε.';

  @override
  String get adminCinemaIntrosUnwatchedOnly =>
      'Αναπαραγωγή εισαγωγών μόνο πριν από μη προβληθέν περιεχόμενο';

  @override
  String get adminCinemaIntrosSimilarOnly =>
      'Αναπαραγωγή μόνο τρέιλερ παρόμοιων με το περιεχόμενο που παρακολουθείτε';

  @override
  String get adminCinemaIntrosSimilarOnlyHelp =>
      'Με βάση κοινά είδη, ετικέτες, στούντιο και άλλα.';

  @override
  String get adminCinemaIntrosCustom => 'Προσαρμοσμένες εισαγωγές';

  @override
  String get adminCinemaIntrosCustomPath => 'Φάκελος προσαρμοσμένων εισαγωγών';

  @override
  String get adminCinemaIntrosCustomPathHelp =>
      'Ένας φάκελος με βίντεο. Επιλέγεται ένα τυχαία και αναπαράγεται μετά τα τρέιλερ.';

  @override
  String get adminCinemaIntrosCodecPath => 'Φάκελος εισαγωγών κωδικοποιητή';

  @override
  String get adminCinemaIntrosCodecPathHelp =>
      'Ένας φάκελος με βίντεο. Όποιο έχει όνομα αρχείου που ταιριάζει με τον κωδικοποιητή βίντεο, τον κωδικοποιητή ήχου, το προφίλ ήχου ή μια ετικέτα αναπαράγεται πριν από το κύριο περιεχόμενο.';

  @override
  String get adminDrawerDlna => 'DLNA';

  @override
  String get adminPageDescDlna => 'Play To και διακομιστής DLNA';

  @override
  String get adminDlnaPlayTo => 'Ενεργοποίηση DLNA Play To';

  @override
  String get adminDlnaPlayToHelp =>
      'Το Emby μπορεί να εντοπίζει συσκευές στο δίκτυό σας και να τις ελέγχει απομακρυσμένα.';

  @override
  String get adminDlnaServer => 'Ενεργοποίηση διακομιστή DLNA';

  @override
  String get adminDlnaServerHelp =>
      'Επιτρέπει στον διακομιστή να μεταδίδει πολυμέσα σε συσκευές DLNA.';

  @override
  String get adminDlnaDefaultUser => 'Προεπιλεγμένος χρήστης';

  @override
  String get adminDlnaDefaultUserHelp =>
      'Ο χρήστης του οποίου τις βιβλιοθήκες βλέπουν οι συνδεδεμένες συσκευές. Ένα προφίλ συσκευής μπορεί να το παρακάμψει.';

  @override
  String get adminDlnaDebugLog => 'Ενεργοποίηση καταγραφής αποσφαλμάτωσης DLNA';

  @override
  String get adminDlnaDebugLogHelp =>
      'Δημιουργεί μεγάλα αρχεία καταγραφής. Ενεργοποιήστε το μόνο κατά την αντιμετώπιση προβλημάτων.';

  @override
  String get adminDrawerCameraUpload => 'Μεταφόρτωση από κάμερα';

  @override
  String get adminPageDescCameraUpload =>
      'Πού αποθηκεύονται οι φωτογραφίες από τηλέφωνα';

  @override
  String get adminCameraUploadPath => 'Φάκελος μεταφόρτωσης από κάμερα';

  @override
  String get adminCameraUploadPathHelp =>
      'Αφήστε το κενό για χρήση του προεπιλεγμένου φακέλου. Ένας προσαρμοσμένος φάκελος πρέπει επίσης να προστεθεί ως βιβλιοθήκη.';

  @override
  String get adminCameraUploadSubfolders =>
      'Δημιουργία υποφακέλου για κάθε συσκευή';

  @override
  String get adminDrawerConversions => 'Μετατροπές';

  @override
  String get adminPageDescConversions => 'Μετατραπέντα πολυμέσα και λήψεις';

  @override
  String get adminConversionsTempPath => 'Φάκελος προσωρινών αρχείων';

  @override
  String get adminConversionsTempPathHelp =>
      'Πού αποθηκεύονται τα πολυμέσα όσο διαρκεί η μετατροπή.';

  @override
  String get adminConversionsFullSpeed => 'Μετατροπή σε πλήρη ταχύτητα';

  @override
  String get adminConversionsFullSpeedHelp =>
      'Οι μετατροπές εκτελούνται αργά από προεπιλογή για χαμηλότερο φόρτο.';

  @override
  String get adminDrawerPremiere => 'Emby Premiere';

  @override
  String get adminPageDescPremiere => 'Κατάσταση άδειας και κλειδί';

  @override
  String get adminPremiereActive =>
      'Το Premiere είναι ενεργό σε αυτόν τον διακομιστή.';

  @override
  String get adminPremiereInactive =>
      'Αυτός ο διακομιστής δεν έχει κλειδί Premiere.';

  @override
  String get adminPremiereKeyInvalid =>
      'Έχει οριστεί κλειδί, αλλά δεν είναι ενεργό. Ενδέχεται να έχει πληκτρολογηθεί λάθος ή να έχει λήξει.';

  @override
  String get adminPremiereCurrentKey => 'Τρέχον κλειδί';

  @override
  String get adminPremiereNewKey => 'Νέο κλειδί';

  @override
  String get adminPremiereNewKeyHint =>
      'Επικολλήστε το κλειδί από το email του Emby Premiere.';

  @override
  String get adminPremiereSaveKey => 'Αποθήκευση κλειδιού';

  @override
  String get adminPremiereRemoveKey => 'Αφαίρεση κλειδιού';

  @override
  String get adminPremiereKeyRejected =>
      'Το Emby αποθήκευσε το κλειδί, αλλά δεν το αποδέχτηκε.';

  @override
  String get adminPremiereLoadFailed =>
      'Δεν ήταν δυνατή η φόρτωση της κατάστασης Premiere';

  @override
  String get embyPremiereRequiredTitle => 'Απαιτείται Emby Premiere';

  @override
  String get embyPremiereRequiredBody =>
      'Απαιτείται ενεργή συνδρομή Emby Premiere στον διακομιστή.';

  @override
  String get embyPremiereRequiredSaveBody =>
      'Απαιτείται ενεργή συνδρομή Emby Premiere. Το Emby διατηρεί τη ρύθμιση, αλλά δεν θα τη χρησιμοποιήσει μέχρι να ενεργοποιηθεί το Premiere.';

  @override
  String get embyPremiereLearnMore => 'Μάθετε περισσότερα';

  @override
  String get embyPremiereSaveAnyway => 'Αποθήκευση ούτως ή άλλως';

  @override
  String get embyPremiereEnterKey => 'Εισαγωγή κλειδιού';

  @override
  String get adminPremiereNote =>
      'Απαιτείται Emby Premiere. Ο διακομιστής διατηρεί αυτή τη ρύθμιση, αλλά δεν θα τη χρησιμοποιήσει μέχρι να ενεργοποιηθεί το Premiere.';

  @override
  String adminExternalIdLabel(String name) {
    return 'Αναγνωριστικό $name';
  }

  @override
  String get adminExternalIdTypePerson => 'Άτομο';

  @override
  String get adminExternalIdTypeArtist => 'Καλλιτέχνης';

  @override
  String get adminExternalIdTypeAlbumArtist => 'Καλλιτέχνης άλμπουμ';

  @override
  String get adminExternalIdTypeOtherArtist => 'Άλλος καλλιτέχνης';

  @override
  String get adminExternalIdTypeReleaseGroup => 'Ομάδα κυκλοφορίας';

  @override
  String get adminExternalIdTypeBook => 'Βιβλίο';

  @override
  String get adminPlaybackHwAccelWarning =>
      'Η επιτάχυνση υλικού μπορεί να είναι ασταθής σε ορισμένα συστήματα. Διατηρείτε το λειτουργικό σύστημα και τα προγράμματα οδήγησης βίντεο ενημερωμένα και επαναφέρετε αυτή την επιλογή σε «Κανένα» αν σταματήσει η αναπαραγωγή βίντεο.';

  @override
  String get adminLibMetadataChangeHelp =>
      'Οι αλλαγές στις ρυθμίσεις μεταδεδομένων εφαρμόζονται σε νέο περιεχόμενο. Για να ενημερώσετε το υπάρχον περιεχόμενο, ανανεώστε το από τη σελίδα λεπτομερειών του ή ανανεώστε τη βιβλιοθήκη.';

  @override
  String get adminLibFetcherSettings => 'Ρυθμίσεις ανάκτησης';

  @override
  String adminLibImageOptionsTitle(String type) {
    return 'Επιλογές εικόνων για $type';
  }

  @override
  String get adminLibFetchImages => 'Ανάκτηση εικόνων';

  @override
  String get adminLibMaxBackdrops =>
      'Μέγιστος αριθμός εικόνων φόντου ανά στοιχείο';

  @override
  String get adminLibMinBackdropWidth => 'Ελάχιστο πλάτος λήψης εικόνας φόντου';

  @override
  String get adminImageTypeArt => 'Clearart';

  @override
  String get adminImageTypeBox => 'Κουτί';

  @override
  String get adminImageTypeBoxRear => 'Κουτί (οπισθόφυλλο)';

  @override
  String get adminImageTypeDisc => 'Δίσκος';

  @override
  String get adminImageTypeMenu => 'Μενού';

  @override
  String get adminActivityMediaDetails => 'Λεπτομέρειες πολυμέσων';

  @override
  String get adminNetworkingOtherPublishedUriHint =>
      'π.χ. 192.168.1.0/24=http://192.168.1.5:8096';

  @override
  String get adminMetadataFieldOriginalLanguage => 'Αρχική γλώσσα';

  @override
  String get adminMetadataFieldDateAdded => 'Ημερομηνία προσθήκης';

  @override
  String get adminMetadataFieldArtists => 'Καλλιτέχνες';

  @override
  String get adminMetadataFieldAlbumArtists => 'Καλλιτέχνες άλμπουμ';

  @override
  String get adminMetadataFieldAlbum => 'Αλμπουμ';

  @override
  String get adminMetadataFieldSeriesName => 'Όνομα σειράς';

  @override
  String get adminMetadataFieldEpisodeNumber => 'Αριθμός επεισοδίου';

  @override
  String get adminMetadataFieldSeasonNumber => 'Αριθμός κύκλου';

  @override
  String get adminMetadataFieldTrackNumber => 'Αριθμός κομματιού';

  @override
  String get adminMetadataFieldDiscNumber => 'Αριθμός δίσκου';

  @override
  String get adminMetadataFieldAirTime => 'Ώρα προβολής';

  @override
  String get adminMetadataFieldRuntime => 'Διάρκεια σε λεπτά';

  @override
  String get adminMetadataFieldPlaceOfBirth => 'Τόπος γέννησης';

  @override
  String get adminMetadataFieldBirthDate => 'Ημερομηνία γέννησης';

  @override
  String get adminMetadataFieldBirthYear => 'Έτος γέννησης';

  @override
  String get adminMetadataFieldDeathDate => 'Ημερομηνία θανάτου';

  @override
  String get adminMetadataFieldAspectRatio => 'Αρχική αναλογία εικόνας';

  @override
  String get adminMetadataFieldAirsBeforeSeason =>
      'Προβάλλεται πριν από τον κύκλο';

  @override
  String get adminMetadataFieldAirsAfterSeason => 'Προβάλλεται μετά τον κύκλο';

  @override
  String get adminMetadataFieldAirsBeforeEpisode =>
      'Προβάλλεται πριν από το επεισόδιο';

  @override
  String get adminMetadataNamesHelp =>
      'Διαχωρίστε πολλά ονόματα με ερωτηματικό (;).';

  @override
  String get adminMetadataSectionRatings => 'Ακροαματικότητα';

  @override
  String get adminMetadataItemLocked =>
      'Τα μεταδεδομένα αυτού του στοιχείου είναι κλειδωμένα. Ξεκλειδώστε τα πριν το ταυτοποιήσετε.';

  @override
  String get adminMetadataNameOrIdRequired =>
      'Εισαγάγετε όνομα ή εξωτερικό ID.';

  @override
  String get adminLibMetadataReaders => 'Αναγνώστες μεταδεδομένων';

  @override
  String adminLibSimilarProvidersFor(String type) {
    return 'Πάροχοι παρόμοιων στοιχείων: $type';
  }

  @override
  String get adminLibMediaSegmentProviders => 'Πάροχοι τμημάτων πολυμέσων';

  @override
  String get adminLibEnableLibrary => 'Ενεργοποίηση βιβλιοθήκης';

  @override
  String get adminLibEnableLibraryHelp =>
      'Η απενεργοποίηση της βιβλιοθήκης την αποκρύπτει από όλες τις προβολές χρηστών.';

  @override
  String get adminLibSaveLyricsWithMedia =>
      'Αποθήκευση στίχων στους φακέλους πολυμέσων';

  @override
  String get adminLibUseCustomTagDelimiters =>
      'Χρήση προσαρμοσμένου διαχωριστή ετικετών';

  @override
  String get adminLibCustomTagDelimiters =>
      'Προσαρμοσμένος διαχωριστής ετικετών';

  @override
  String get adminLibCustomTagDelimitersHelp =>
      'Χαρακτήρες που χρησιμοποιούνται ως διαχωριστές ετικετών.';

  @override
  String get adminLibDelimiterWhitelist => 'Λίστα εξαιρέσεων διαχωριστών';

  @override
  String get adminLibDelimiterWhitelistHelp =>
      'Στοιχεία που εξαιρούνται από τον διαχωρισμό ετικετών, ένα ανά γραμμή.';

  @override
  String get adminLibDownloadLanguages => 'Γλώσσες λήψης';

  @override
  String get adminLibraryFolderRequired =>
      'Προσθέστε τουλάχιστον έναν φάκελο σε αυτή τη βιβλιοθήκη.';

  @override
  String get adminRenameLibraryWarning =>
      'Με τη μετονομασία μιας βιβλιοθήκης χάνονται όλα τα μεταδεδομένα της. Προχωρήστε με προσοχή.';

  @override
  String adminDeleteLibraryConfirm(String name) {
    return 'Να αφαιρεθεί η βιβλιοθήκη «$name»; Τα αρχεία στον δίσκο δεν διαγράφονται.';
  }

  @override
  String get adminDeleteLibraryLocations =>
      'Αυτές οι τοποθεσίες πολυμέσων θα αφαιρεθούν από τη βιβλιοθήκη:';

  @override
  String get adminRefreshMode => 'Λειτουργία ανανέωσης';

  @override
  String get adminRefreshModeScan => 'Σάρωση για νέα και ενημερωμένα αρχεία';

  @override
  String get adminRefreshModeMissing => 'Αναζήτηση μεταδεδομένων που λείπουν';

  @override
  String get adminReplaceTrickplayImages =>
      'Αντικατάσταση υπαρχουσών εικόνων trickplay';

  @override
  String get adminRefreshDialogHelp =>
      'Τα μεταδεδομένα ανανεώνονται βάσει των ρυθμίσεων και των διαδικτυακών υπηρεσιών που είναι ενεργοποιημένες στον πίνακα ελέγχου.';

  @override
  String adminActivityCount(String shown, String total) {
    return '$shown από $total';
  }

  @override
  String get adminLiveTvTabSources => 'Δέκτες και οδηγός προγράμματος';

  @override
  String get adminLiveTvTabRecordings => 'Εγγραφές';

  @override
  String get adminLiveTvAddTuner => 'Προσθήκη συσκευής δέκτη';

  @override
  String get adminLiveTvEditTuner => 'Επεξεργασία συσκευής δέκτη';

  @override
  String get adminLiveTvTunerType => 'Τύπος δέκτη';

  @override
  String get adminLiveTvDetectDevices => 'Εντοπισμός συσκευών';

  @override
  String get adminLiveTvNoNewDevices => 'Δεν βρέθηκαν νέες συσκευές';

  @override
  String get adminLiveTvDrmNote => 'Τα κανάλια με DRM δεν θα εισαχθούν.';

  @override
  String get adminLiveTvTunerSaved => 'Ο δέκτης αποθηκεύτηκε';

  @override
  String get adminLiveTvDeleteTuner => 'Διαγραφή συσκευής δέκτη';

  @override
  String get adminLiveTvDeleteTunerConfirm =>
      'Θέλετε σίγουρα να διαγράψετε αυτή τη συσκευή δέκτη;';

  @override
  String get adminLiveTvDeleteProvider =>
      'Διαγραφή παρόχου οδηγού προγράμματος';

  @override
  String get adminLiveTvDeleteProviderConfirm =>
      'Θέλετε σίγουρα να διαγράψετε αυτόν τον πάροχο οδηγού προγράμματος;';

  @override
  String get adminLiveTvProviderSaved =>
      'Ο πάροχος οδηγού προγράμματος αποθηκεύτηκε';

  @override
  String get adminLiveTvAddProvider => 'Προσθήκη παρόχου';

  @override
  String get adminLiveTvRefreshGuide => 'Ανανέωση δεδομένων οδηγού';

  @override
  String get adminLiveTvMapChannels => 'Αντιστοίχιση καναλιών';

  @override
  String get adminLiveTvNoTunerChannels => 'Δεν βρέθηκαν κανάλια δέκτη';

  @override
  String get adminLiveTvXmltvPathHelp =>
      'Διαδρομή ή URL προς ένα αρχείο XMLTV. Ο διακομιστής το διαβάζει και ελέγχει για ενημερώσεις. Είστε υπεύθυνοι για τη δημιουργία και την ενημέρωση του αρχείου.';

  @override
  String adminLiveTvSdCreateAccount(String url) {
    return 'Δημιουργήστε λογαριασμό στο $url';
  }

  @override
  String get adminLiveTvSdSignIn => 'Είσοδος';

  @override
  String get adminLiveTvSdLineup => 'Λίστα καναλιών';

  @override
  String get adminLiveTvSdSelectLineup =>
      'Επιλέξτε μια λίστα καναλιών. Αν δεν εμφανίζεται καμία, ελέγξτε το όνομα χρήστη, τον κωδικό πρόσβασης και τον ταχυδρομικό κώδικα.';

  @override
  String get adminLiveTvGuideDays =>
      'Αριθμός ημερών για λήψη δεδομένων οδηγού προγράμματος';

  @override
  String get adminLiveTvGuideDaysHelp =>
      'Περισσότερες ημέρες σάς επιτρέπουν να προγραμματίζετε σε μεγαλύτερο βάθος χρόνου και να βλέπετε περισσότερες εκπομπές, αλλά η λήψη διαρκεί περισσότερο. Η επιλογή «Αυτόματα» ορίζει μια τιμή με βάση τον αριθμό των καναλιών.';

  @override
  String get adminLiveTvRecordingPath => 'Προεπιλεγμένη διαδρομή εγγραφών';

  @override
  String get adminLiveTvRecordingPathHelp =>
      'Τοποθεσία αποθήκευσης των εγγραφών. Αν είναι κενή, χρησιμοποιείται ο φάκελος δεδομένων προγράμματος του διακομιστή.';

  @override
  String get adminLiveTvStartWhenPossible => 'Έναρξη όταν είναι δυνατό';

  @override
  String get adminLiveTvStopWhenPossible => 'Διακοπή όταν είναι δυνατό';

  @override
  String get adminLiveTvMinutesBefore => 'λεπτά πριν';

  @override
  String get adminLiveTvMinutesAfter => 'λεπτά μετά';

  @override
  String get adminLiveTvSectionGuide => 'Δεδομένα οδηγού προγράμματος';

  @override
  String get adminLiveTvSectionDefaultRecording =>
      'Προεπιλεγμένες ρυθμίσεις εγγραφής';

  @override
  String get adminLiveTvSectionMetadata => 'Μεταδεδομένα εγγραφής';

  @override
  String adminUserLastActivity(String time) {
    return 'Τελευταία δραστηριότητα $time';
  }

  @override
  String get adminCurrentPassword => 'Τρέχων κωδικός πρόσβασης';

  @override
  String get adminChannelAccess => 'Πρόσβαση σε κανάλια';

  @override
  String get adminDeviceAccess => 'Πρόσβαση σε συσκευές';

  @override
  String get adminDeleteFromAllLibraries => 'Όλες οι βιβλιοθήκες';

  @override
  String get adminUserDisabledBanner =>
      'Αυτός ο χρήστης είναι απενεργοποιημένος. Απενεργοποιήστε την επιλογή «Απενεργοποιημένος» στα Δικαιώματα για να μπορέσει να συνδεθεί ξανά.';

  @override
  String get adminNewPasswordEmpty =>
      'Ο νέος κωδικός πρόσβασης δεν μπορεί να είναι κενός';

  @override
  String get adminScheduleStartBeforeEnd =>
      'Η ώρα έναρξης πρέπει να είναι πριν από την ώρα λήξης';

  @override
  String get adminDashboardAlerts => 'Ειδοποιήσεις';

  @override
  String get adminSessionGoHome => 'Μετάβαση στην αρχική οθόνη';

  @override
  String get adminPlayMethodRemux => 'Remuxing';

  @override
  String get adminPlayMethodDirectStream => 'Άμεση ροή';

  @override
  String get adminPlayMethodDirectPlay => 'Άμεση αναπαραγωγή';

  @override
  String get adminLogLevelTrace => 'Ανίχνευση';

  @override
  String get adminLogLevelDebug => 'Αποσφαλμάτωση';

  @override
  String get adminLogLevelInformation => 'Πληροφορίες';

  @override
  String get adminLogLevelWarning => 'Προειδοποίηση';

  @override
  String get adminLogLevelError => 'Σφάλμα';

  @override
  String get adminLogLevelCritical => 'Κρίσιμο';

  @override
  String get adminLogLevelNone => 'Κανένα';

  @override
  String get adminActivityAllUsers => 'Όλοι οι χρήστες';

  @override
  String adminTaskLastRan(String time, String duration) {
    return 'Τελευταία εκτέλεση $time, διάρκεια $duration.';
  }

  @override
  String get adminTaskResultFailed => 'Απέτυχε';

  @override
  String get adminTaskResultCancelled => 'Ακυρώθηκε';

  @override
  String get adminTaskResultAborted =>
      'Διακόπηκε λόγω τερματισμού του διακομιστή';

  @override
  String adminDurationSecondsShort(String seconds) {
    return '${seconds}s';
  }

  @override
  String get adminDeleteTaskTrigger => 'Διαγραφή εναύσματος εργασίας';

  @override
  String get adminDeleteTaskTriggerConfirm =>
      'Θέλετε σίγουρα να διαγράψετε αυτό το έναυσμα εργασίας;';

  @override
  String adminTaskTriggerEveryMinutes(String minutes) {
    return 'Κάθε $minutes λεπτά';
  }

  @override
  String adminTaskTriggerEveryHours(String hours) {
    return 'Κάθε $hours ώρες';
  }

  @override
  String adminTaskMinutesValue(String minutes) {
    return '$minutes λεπτά';
  }

  @override
  String adminTaskHoursValue(String hours) {
    return '$hours ώρες';
  }

  @override
  String get adminTimeLimitHours => 'Χρονικό όριο (ώρες)';

  @override
  String get adminTranscodingDecodingFor =>
      'Ενεργοποίηση αποκωδικοποίησης υλικού για';

  @override
  String get adminTranscodingThreadCountHelp =>
      'Ο μέγιστος αριθμός νημάτων που μπορεί να χρησιμοποιήσει μια μετακωδικοποίηση. Λιγότερα νήματα μειώνουν τη χρήση CPU, αλλά μπορεί να μην επαρκούν για ομαλή αναπαραγωγή.';

  @override
  String get adminTranscodingThreadMax => 'Μέγιστο';

  @override
  String get adminTranscodingFfmpegPath => 'Διαδρομή FFmpeg';

  @override
  String get adminTranscodingFfmpegPathHelp =>
      'Το FFmpeg που εκτελεί ο διακομιστής. Ορίζεται στον διακομιστή, όχι εδώ.';

  @override
  String get adminTranscodingAudioSeek => 'Στρατηγική μετάβασης ήχου';

  @override
  String get adminTranscodingAudioSeekHelp =>
      'Ο τρόπος με τον οποίο ο διακομιστής χειρίζεται τον ήχο κατά τη μετάβαση σε διαφορετικό σημείο μιας ροής HLS.';

  @override
  String get adminTranscodingTrimCopiedAudio => 'Περικοπή αντιγραμμένου ήχου';

  @override
  String get adminTranscodingTranscodeAudio => 'Μετακωδικοποίηση ήχου';

  @override
  String get adminResumeMinAudiobookMinutes =>
      'Ελάχιστος χρόνος για συνέχιση ηχητικού βιβλίου (λεπτά)';

  @override
  String get adminResumeMinAudiobookHelp =>
      'Τα ηχητικά βιβλία που διακόπτονται πριν από αυτόν τον χρόνο θεωρούνται ότι δεν έχουν αναπαραχθεί.';

  @override
  String get adminResumeAudiobookRemaining =>
      'Υπολειπόμενα λεπτά ηχητικού βιβλίου για συνέχιση';

  @override
  String get adminResumeAudiobookRemainingHelp =>
      'Τα ηχητικά βιβλία που διακόπτονται ενώ απομένουν λιγότερα από αυτά τα λεπτά θεωρούνται ότι έχουν αναπαραχθεί.';

  @override
  String get adminBrandingSplashSection => 'Οθόνη έναρξης';

  @override
  String get adminBrandingSectionWebClient => 'Εφαρμογή ιστού';

  @override
  String get adminBrandingSplashSizeHint =>
      'Οι προσαρμοσμένες εικόνες πρέπει να έχουν αναλογία εικόνας 16x9 και ελάχιστο μέγεθος 1920x1080.';

  @override
  String get adminNetworkingSectionServerAddress =>
      'Ρυθμίσεις διεύθυνσης διακομιστή';

  @override
  String get adminNetworkingSectionHttps => 'Ρυθμίσεις HTTPS';

  @override
  String get adminNetworkingSectionRemoteAccess =>
      'Ρυθμίσεις απομακρυσμένης πρόσβασης';

  @override
  String get adminNetworkingSectionIpProtocols => 'Πρωτόκολλα IP';

  @override
  String get adminNetworkingSectionDiscovery => 'Εντοπισμός δικτύου';

  @override
  String get adminNetworkingSectionFirewall =>
      'Ρυθμίσεις τείχους προστασίας και διακομιστή μεσολάβησης';

  @override
  String get adminNetworkingLocalHttpPort => 'Αριθμός τοπικής θύρας HTTP';

  @override
  String get adminNetworkingLocalHttpPortHelp =>
      'Ο αριθμός θύρας TCP για τον διακομιστή HTTP.';

  @override
  String get adminNetworkingEnableHttpsHelp =>
      'Αναμονή συνδέσεων στη θύρα HTTPS. Πρέπει επίσης να έχει οριστεί έγκυρο πιστοποιητικό για να τεθεί σε ισχύ.';

  @override
  String get adminNetworkingLocalHttpsPort => 'Αριθμός τοπικής θύρας HTTPS';

  @override
  String get adminNetworkingLocalHttpsPortHelp =>
      'Ο αριθμός θύρας TCP για τον διακομιστή HTTPS.';

  @override
  String get adminNetworkingBaseUrlHelp =>
      'Προσθέτει έναν υποκατάλογο στο URL του διακομιστή, για παράδειγμα https://example.com/jellyfin.';

  @override
  String get adminNetworkingBindAddress =>
      'Δέσμευση σε διεύθυνση τοπικού δικτύου';

  @override
  String get adminNetworkingBindAddressHelp =>
      'Παρακάμπτει την τοπική διεύθυνση IP του διακομιστή HTTP. Αφήστε το πεδίο κενό για δέσμευση σε όλες τις διευθύνσεις. Η αλλαγή απαιτεί επανεκκίνηση.';

  @override
  String get adminNetworkingLanNetworksHelp =>
      'Διευθύνσεις IP ή καταχωρίσεις IP/μάσκας δικτύου για δίκτυα που θεωρούνται τοπικά όσον αφορά τα όρια εύρους ζώνης και απομακρυσμένης πρόσβασης. Αφήστε το πεδίο κενό για να θεωρούνται τοπικές όλες οι διευθύνσεις RFC1918.';

  @override
  String get adminNetworkingKnownProxiesHelp =>
      'Διευθύνσεις IP ή ονόματα κεντρικού υπολογιστή των διακομιστών μεσολάβησης μπροστά από αυτόν τον διακομιστή. Απαιτούνται για την ανάγνωση των κεφαλίδων X-Forwarded-For. Η αλλαγή απαιτεί επανεκκίνηση.';

  @override
  String get adminNetworkingCustomCertPath =>
      'Διαδρομή προσαρμοσμένου πιστοποιητικού SSL';

  @override
  String get adminNetworkingCertPathHelp =>
      'Διαδρομή προς ένα αρχείο PKCS #12 με πιστοποιητικό και ιδιωτικό κλειδί, για TLS σε προσαρμοσμένο τομέα.';

  @override
  String get adminNetworkingCertPasswordHelp =>
      'Εισαγάγετε τον κωδικό πρόσβασης, αν απαιτείται από το πιστοποιητικό σας.';

  @override
  String get adminNetworkingAllowRemote =>
      'Να επιτρέπονται απομακρυσμένες συνδέσεις σε αυτόν τον διακομιστή';

  @override
  String get adminNetworkingAllowRemoteHelp =>
      'Όταν είναι απενεργοποιημένο, όλες οι απομακρυσμένες συνδέσεις αποκλείονται.';

  @override
  String get adminNetworkingRemoteIpFilterHelp =>
      'Διευθύνσεις IP ή καταχωρίσεις IP/μάσκας δικτύου απομακρυσμένων δικτύων. Αφήστε το πεδίο κενό για να επιτρέπεται κάθε απομακρυσμένη διεύθυνση.';

  @override
  String get adminNetworkingRemoteIpFilterMode =>
      'Λειτουργία φίλτρου απομακρυσμένων διευθύνσεων IP';

  @override
  String get adminNetworkingPublicHttpPortHelp =>
      'Η δημόσια θύρα που αντιστοιχίζεται στην τοπική θύρα HTTP.';

  @override
  String get adminNetworkingPublicHttpsPortHelp =>
      'Η δημόσια θύρα που αντιστοιχίζεται στην τοπική θύρα HTTPS.';

  @override
  String get adminNetworkingAutoDiscoveryLabel =>
      'Ενεργοποίηση αυτόματου εντοπισμού';

  @override
  String get adminNetworkingAutoDiscoveryHelp =>
      'Επιτρέπει στις εφαρμογές να εντοπίζουν αυτόν τον διακομιστή στη θύρα UDP 7359.';

  @override
  String get adminNetworkingSamePublishedUri =>
      'Χρήση του ίδιου δημοσιευμένου URI διακομιστή για εσωτερική και εξωτερική πρόσβαση';

  @override
  String get adminNetworkingPublishedUri => 'Δημοσιευμένο URI διακομιστή';

  @override
  String get adminNetworkingPublishedUriHelp =>
      'Παρακάμπτει το URI που παρέχει ο διακομιστής, ανάλογα με τη διεπαφή ή τη διεύθυνση IP του πελάτη.';

  @override
  String get adminNetworkingInternalUri => 'Εσωτερικό URI';

  @override
  String get adminNetworkingInternalUriHelp =>
      'Δημοσιευμένο URI διακομιστή για εσωτερική πρόσβαση.';

  @override
  String get adminNetworkingExternalUri => 'Εξωτερικό URI';

  @override
  String get adminNetworkingExternalUriHelp =>
      'Δημοσιευμένο URI διακομιστή για εξωτερική πρόσβαση.';

  @override
  String get adminNetworkingOtherPublishedUris => 'Άλλα δημοσιευμένα URI';

  @override
  String get adminNetworkingOtherPublishedUrisHelp =>
      'URI για ένα υποδίκτυο ή μία διεπαφή, στη μορφή subnet=URI.';

  @override
  String get adminBackupsHelp =>
      'Δημιουργήστε και επαναφέρετε στιγμιότυπα του διακομιστή σας. Μπορούν να περιλαμβάνουν τη βάση δεδομένων, τα μεταδεδομένα, τους υπότιτλους και τις εικόνες trickplay.';

  @override
  String get adminBackupDisclaimer =>
      'Ανάλογα με το μέγεθος της βιβλιοθήκης σας, η δημιουργία αντιγράφου ασφαλείας μπορεί να διαρκέσει λίγο.';

  @override
  String get adminBackupTasksWarningTitle =>
      'Εκτελούνται προγραμματισμένες εργασίες';

  @override
  String get adminBackupTasksWarning =>
      'Διακόψτε αυτές τις εργασίες ή περιμένετε να ολοκληρωθούν πριν δημιουργήσετε αντίγραφο ασφαλείας.';

  @override
  String get adminBackupArchiveNotFound =>
      'Ο διακομιστής δεν μπόρεσε να βρει αυτό το αρχείο αντιγράφου ασφαλείας.';

  @override
  String get adminRestoreInProgress => 'Επαναφορά σε εξέλιξη';

  @override
  String get adminRestoreWaitingForServer =>
      'Αναμονή να επανέλθει ο διακομιστής σε λειτουργία.';

  @override
  String get adminRestoreSucceeded => 'Η επαναφορά ολοκληρώθηκε';

  @override
  String get adminLogWatch => 'Παρακολούθηση';

  @override
  String get adminLogStopWatching => 'Διακοπή παρακολούθησης';

  @override
  String get adminPluginInstallConfirmTitle =>
      'Επιβεβαίωση εγκατάστασης προσθέτου';

  @override
  String get adminPluginInstallDisclaimer =>
      'Η εγκατάσταση ενός προσθέτου τρίτων ενέχει κινδύνους. Ενδέχεται να περιέχει ασταθή ή κακόβουλο κώδικα και να αλλάξει ανά πάσα στιγμή. Να εγκαθιστάτε πρόσθετα μόνο από δημιουργούς που εμπιστεύεστε και να γνωρίζετε τι μπορούν να κάνουν, όπως να στέλνουν αιτήματα σε εξωτερικές υπηρεσίες, να επιβραδύνουν τις σαρώσεις της βιβλιοθήκης ή να προσθέτουν εργασίες παρασκηνίου.';

  @override
  String get adminGroupOverview => 'Επισκόπηση';

  @override
  String get adminGroupLibrary => 'Βιβλιοθήκη';

  @override
  String get adminGroupPlayback => 'Αναπαραγωγή';

  @override
  String get adminGroupPeople => 'Ανθρωποι';

  @override
  String get adminGroupSystem => 'Σύστημα';

  @override
  String get adminAreasLabel => 'Ενότητες διαχείρισης';

  @override
  String get adminPagesLabel => 'Σελίδες';

  @override
  String get adminPageDescDashboard =>
      'Κατάσταση διακομιστή, συνεδρίες και πρόσφατη δραστηριότητα';

  @override
  String get adminPageDescAnalytics =>
      'Μεγέθη βιβλιοθηκών, κωδικοποιητές και μορφές';

  @override
  String get adminPageDescActivity => 'Όλα όσα συνέβησαν στον διακομιστή';

  @override
  String get adminPageDescTasks =>
      'Σαρώσεις, εκκαθαρίσεις και οι ενεργοποιητές τους';

  @override
  String get adminPageDescLibraries =>
      'Φάκελοι, σαρωτές και πηγές μεταδεδομένων';

  @override
  String get adminPageDescDisplay =>
      'Τρόπος εμφάνισης των βιβλιοθηκών στους χρήστες';

  @override
  String get adminPageDescMetadata => 'Προεπιλεγμένη γλώσσα, χώρα και εικόνες';

  @override
  String get adminPageDescNfo => 'Ανάγνωση και αποθήκευση Kodi NFO';

  @override
  String get adminPageDescLiveTv =>
      'Δέκτες, δεδομένα οδηγού προγράμματος και εγγραφές';

  @override
  String get adminPageDescTranscoding =>
      'Επιτάχυνση υλικού, κωδικοποιητές, αντιστοίχιση τόνων';

  @override
  String get adminPageDescResume =>
      'Πότε τα στοιχεία θεωρούνται ότι ξεκίνησαν ή αναπαράχθηκαν';

  @override
  String get adminPageDescStreaming =>
      'Όριο ρυθμού bit για απομακρυσμένη πρόσβαση';

  @override
  String get adminPageDescTrickplay =>
      'Μικρογραφίες προεπισκόπησης μετακίνησης';

  @override
  String get adminPageDescUsers => 'Λογαριασμοί, πρόσβαση και γονικός έλεγχος';

  @override
  String get adminPageDescDevices =>
      'Συνδεδεμένες συσκευές και τα ονόματά τους';

  @override
  String get adminPageDescApiKeys =>
      'Κλειδιά για εφαρμογές και δέσμες ενεργειών';

  @override
  String get adminPageDescSettings =>
      'Όνομα διακομιστή, γλώσσα, διαδρομές, επιδόσεις';

  @override
  String get adminPageDescBranding =>
      'Μήνυμα εισόδου, προσαρμοσμένο CSS, οθόνη έναρξης';

  @override
  String get adminPageDescNetworking =>
      'Θύρες, HTTPS, LAN και απομακρυσμένη πρόσβαση';

  @override
  String get adminPageDescPlugins => 'Εγκατεστημένα πρόσθετα και κατάλογος';

  @override
  String get adminPageDescRepositories => 'Προέλευση προσθέτων';

  @override
  String get adminPageDescBackups =>
      'Δημιουργία και επαναφορά αντιγράφων ασφαλείας διακομιστή';

  @override
  String get adminPageDescLogs => 'Αρχεία καταγραφής διακομιστή';

  @override
  String adminSearchSettingsHint(int count) {
    return 'Αναζήτηση σε $count ρυθμίσεις';
  }

  @override
  String get adminSearchNoResults => 'Δεν βρέθηκαν αντίστοιχες ρυθμίσεις';

  @override
  String get adminSearchClear => 'Εκκαθάριση αναζήτησης';

  @override
  String get adminUnsavedChanges => 'Μη αποθηκευμένες αλλαγές';

  @override
  String get adminDiscard => 'Απόρριψη';

  @override
  String get adminLeaveTitle => 'Απόρριψη μη αποθηκευμένων αλλαγών;';

  @override
  String get adminLeaveMessage =>
      'Οι αλλαγές σε αυτή τη σελίδα δεν έχουν αποθηκευτεί ακόμα.';

  @override
  String get adminKeepEditing => 'Συνέχεια επεξεργασίας';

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
  String get adminMetadataFieldCustomRating => 'Προσαρμοσμένη καταλληλότητα';

  @override
  String get adminMetadataFieldTagline => 'Περιγραφή';

  @override
  String get adminMetadataFieldOverview => 'Επισκόπηση';

  @override
  String get adminMetadataFieldDisplayOrder => 'Σειρά εμφάνισης';

  @override
  String get adminMetadataDisplayOrderAired => 'Προβολής';

  @override
  String get adminMetadataDisplayOrderOriginalAirDate =>
      'Αρχική ημερομηνία προβολής';

  @override
  String get adminMetadataDisplayOrderAbsolute => 'Απόλυτη';

  @override
  String get adminMetadataDisplayOrderDvd => 'DVD';

  @override
  String get adminMetadataDisplayOrderDigital => 'Ψηφιακή';

  @override
  String get adminMetadataDisplayOrderStoryArc => 'Αφηγηματικό τόξο';

  @override
  String get adminMetadataDisplayOrderProduction => 'Παραγωγής';

  @override
  String get adminMetadataDisplayOrderTv => 'τηλεόραση';

  @override
  String get adminMetadataDisplayOrderAlternate => 'Εναλλακτική';

  @override
  String get adminMetadataDisplayOrderRegional => 'Περιφερειακή';

  @override
  String get adminMetadataDisplayOrderAlternateDvd => 'Εναλλακτική DVD';

  @override
  String get adminMetadataDisplayOrderDateModified => 'Ημερομηνία τροποποίησης';

  @override
  String get adminMetadataDisplayOrderSortName => 'Όνομα ταξινόμησης';

  @override
  String get adminMetadataDisplayOrderReleaseDate => 'Ημερομηνία κυκλοφορίας';

  @override
  String get adminMetadataSettings => 'Ρυθμίσεις μεταδεδομένων';

  @override
  String get adminMetadataDownloadLanguage => 'Προτιμώμενη γλώσσα λήψης';

  @override
  String get adminMetadataCountryRegion => 'Χώρα/Περιοχή';

  @override
  String get adminMetadataInheritHelp =>
      'Αφήστε αυτή την επιλογή στο «Προεπιλογή» για να κληρονομηθεί η ρύθμιση από το γονικό στοιχείο ή από την προεπιλογή του διακομιστή.';

  @override
  String get adminMetadataField3DFormat => 'Μορφή 3D';

  @override
  String get adminMetadataPersonKindActor => 'Ηθοποιός';

  @override
  String get adminMetadataPersonKindDirector => 'Σκηνοθέτης';

  @override
  String get adminMetadataPersonKindComposer => 'Συνθέτης';

  @override
  String get adminMetadataPersonKindWriter => 'Σεναριογράφος';

  @override
  String get adminMetadataPersonKindGuestStar => 'Έκτακτη συμμετοχή';

  @override
  String get adminMetadataPersonKindProducer => 'Παραγωγός';

  @override
  String get adminMetadataPersonKindConductor => 'Διευθυντής ορχήστρας';

  @override
  String get adminMetadataPersonKindLyricist => 'Στιχουργός';

  @override
  String get adminMetadataPersonKindArranger => 'Ενορχηστρωτής';

  @override
  String get adminMetadataPersonKindEngineer => 'Μηχανικός ήχου';

  @override
  String get adminMetadataPersonKindMixer => 'Μηχανικός μίξης';

  @override
  String get adminMetadataPersonKindRemixer => 'Δημιουργός remix';

  @override
  String get adminMetadataPersonKindCreator => 'Δημιουργός';

  @override
  String get adminMetadataPersonKindArtist => 'Καλλιτέχνης';

  @override
  String get adminMetadataPersonKindAlbumArtist => 'Καλλιτέχνης άλμπουμ';

  @override
  String get adminMetadataPersonKindAuthor => 'Συγγραφέας';

  @override
  String get adminMetadataPersonKindIllustrator => 'Εικονογράφος';

  @override
  String get adminMetadataPersonKindPenciller => 'Σχεδιαστής (μολύβι)';

  @override
  String get adminMetadataPersonKindInker => 'Μελανωτής';

  @override
  String get adminMetadataPersonKindColorist => 'Χρωματιστής';

  @override
  String get adminMetadataPersonKindLetterer => 'Γραμματογράφος';

  @override
  String get adminMetadataPersonKindCoverArtist => 'Καλλιτέχνης εξωφύλλου';

  @override
  String get adminMetadataPersonKindEditor => 'Επιμελητής';

  @override
  String get adminMetadataPersonKindTranslator => 'Μεταφραστής';

  @override
  String get adminMetadataPersonKindNarrator => 'Αφηγητής';

  @override
  String get adminMetadataAirDays => 'Ημέρες προβολής';

  @override
  String get adminMetadataLockItem =>
      'Κλείδωμα αυτού του στοιχείου για αποτροπή μελλοντικών αλλαγών στα μεταδεδομένα';

  @override
  String get adminMetadataEnabledFields => 'Ενεργοποιημένα πεδία';

  @override
  String get adminMetadataEnabledFieldsHelp =>
      'Αποεπιλέξτε ένα πεδίο για να το κλειδώσετε και να αποτρέψετε την αλλαγή των δεδομένων του.';

  @override
  String get adminMetadataLockFieldName => 'Ονομα';

  @override
  String get adminMetadataLockFieldOverview => 'Επισκόπηση';

  @override
  String get adminMetadataLockFieldGenres => 'Είδη';

  @override
  String get adminMetadataLockFieldOfficialRating => 'Ηλικιακή διαβάθμιση';

  @override
  String get adminMetadataLockFieldCast => 'Ανθρωποι';

  @override
  String get adminMetadataLockFieldProductionLocations =>
      'Τοποθεσίες παραγωγής';

  @override
  String get adminMetadataLockFieldBirthLocation => 'Τόπος γέννησης';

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
  String get adminPluginsRestartRequired => 'Απαιτείται επανεκκίνηση';

  @override
  String get adminPluginsNoSearchResults =>
      'Δεν υπάρχουν πρόσθετα που να αντιστοιχούν στην αναζήτησή σας';

  @override
  String get adminPluginsNoneInstalled => 'Δεν έχουν εγκατασταθεί πρόσθετα';

  @override
  String get adminPluginsNoneActive => 'Δεν υπάρχουν ενεργά πρόσθετα';

  @override
  String get adminPluginsNoneRequireRestart =>
      'Κανένα πρόσθετο δεν απαιτεί επανεκκίνηση του διακομιστή';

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
  String get syncPlayRepeatSubtitle =>
      'Επανάληψη ενός στοιχείου ή όλης της ουράς αναπαραγωγής';

  @override
  String get syncPlayRepeatOne => 'Ενας';

  @override
  String get syncPlayShuffleSubtitle =>
      'Αναπαραγωγή της ουράς με τη σειρά ή τυχαία';

  @override
  String get syncPlayShuffleModeShuffled => 'Ανακατεμένα';

  @override
  String get syncPlayShuffleModeSorted => 'Ταξινομημένο';

  @override
  String get syncPlayParticipantYou => 'Εσείς';

  @override
  String syncPlayGroupSubtitle(String participants, String detail) {
    return '$participants · $detail';
  }

  @override
  String get syncPlayNothingQueued => 'τίποτα στην ουρά ακόμα';

  @override
  String get syncPlayOthersCanJoinHint =>
      'Οι υπόλοιποι μπορούν να συμμετάσχουν από την οθόνη SyncPlay όσο υπάρχει αυτή η ομάδα.';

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
      'Παρακολουθήστε μαζί με όσους συμμετέχουν';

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
    return 'Διαθέσιμες ομάδες · $count';
  }

  @override
  String get syncPlayNoGroupsAvailable => 'Δεν υπάρχουν διαθέσιμες ομάδες';

  @override
  String get syncPlayNoGroupsAvailableHint =>
      'Οι ομάδες που δημιουργούν άλλοι χρήστες σε αυτόν τον διακομιστή θα εμφανίζονται εδώ.';

  @override
  String get syncPlayJoinGroupQuestion => 'Εγγραφείτε στην ομάδα SyncPlay;';

  @override
  String get syncPlayJoinGroupWarning =>
      'Η συμμετοχή σε μια ομάδα SyncPlay μπορεί να αντικαταστήσει την τρέχουσα ουρά αναπαραγωγής. Συνεχίζω;';

  @override
  String get syncPlayJoinReplacesQueueNote =>
      'Η συμμετοχή σε μια ομάδα ενδέχεται να αντικαταστήσει την τρέχουσα ουρά αναπαραγωγής σας.';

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
  String get kidsMode => 'Παιδική λειτουργία';

  @override
  String get kidsModeSubtitle =>
      'Απλοποίηση της εφαρμογής και κλείδωμα της εξόδου με PIN';

  @override
  String get kidsModeExit => 'Έξοδος από την παιδική λειτουργία';

  @override
  String get kidsModeExitSubtitle =>
      'Εισαγάγετε το PIN σας για να επαναφέρετε την πλήρη εφαρμογή';

  @override
  String get kidsModeNoPin =>
      'Δεν υπάρχει PIN για την Παιδική λειτουργία σε αυτή τη συσκευή, οπότε η Παιδική λειτουργία παραμένει ενεργή. Για να την απενεργοποιήσετε, κάντε εκκαθάριση των δεδομένων της εφαρμογής.';

  @override
  String get kidsShowsTitle => 'Οι σειρές μου';

  @override
  String get kidsShowsSayIt => 'Πες το';

  @override
  String get kidsShowsSpellIt => 'Γράψε το';

  @override
  String get kidsShowsEmpty => 'Δεν υπάρχουν σειρές εδώ ακόμα';

  @override
  String get kidsSpellPickLetter => 'Διάλεξε ένα γράμμα';

  @override
  String kidsSpellNoMatch(String letters) {
    return 'Τίποτα δεν λέγεται «$letters»';
  }

  @override
  String get kidsSpellTryAnother =>
      'Δοκίμασε άλλο γράμμα ή διάλεξε ένα από αυτά';

  @override
  String get kidsMoviesTitle => 'Οι ταινίες μου';

  @override
  String get kidsMoviesEmpty => 'Δεν υπάρχουν ταινίες εδώ ακόμα';

  @override
  String get kidsGamesTitle => 'Τα παιχνίδια μου';

  @override
  String get kidsGamesEmpty => 'Δεν υπάρχουν παιχνίδια εδώ ακόμα';

  @override
  String kidsHomeGreeting(String name) {
    return 'Γεια σου, $name!';
  }

  @override
  String kidsModeAsk(String names) {
    return 'Ρώτησε $names';
  }

  @override
  String get kidsModeAskSubtitle =>
      'Τους στέλνει μήνυμα για να κλείσουν την Παιδική λειτουργία';

  @override
  String kidsModeAskOr(String first, String last) {
    return '$first ή $last';
  }

  @override
  String kidsModeAskWaiting(String names) {
    return 'Περιμένουμε απάντηση από $names';
  }

  @override
  String kidsModeAskYes(String title) {
    return '$title είπε ναι';
  }

  @override
  String kidsModeAskNo(String title) {
    return '$title είπε όχι τώρα';
  }

  @override
  String get kidsModeAskEnded =>
      'Δεν απάντησε κανείς. Μπορείς να ξαναρωτήσεις αργότερα.';

  @override
  String get kidsModeAskFailed => 'Το μήνυμα δεν στάλθηκε. Δοκίμασε ξανά.';

  @override
  String kidsAskTitle(String name) {
    return 'Το προφίλ $name θέλει να βγει από την Παιδική λειτουργία';
  }

  @override
  String kidsAskBody(String name) {
    return 'Η έγκριση απενεργοποιεί την Παιδική λειτουργία στη συσκευή που χρησιμοποιεί το προφίλ $name.';
  }

  @override
  String kidsAskApproved(String name) {
    return 'Η Παιδική λειτουργία απενεργοποιείται για το προφίλ $name';
  }

  @override
  String kidsAskDenied(String name) {
    return 'Η Παιδική λειτουργία παραμένει ενεργή για το προφίλ $name';
  }

  @override
  String kidsAskAlreadyAnswered(String title) {
    return 'Δόθηκε ήδη απάντηση ($title)';
  }

  @override
  String get kidsAskGone => 'Αυτό το αίτημα έχει λήξει';

  @override
  String get kidsAskInKidsMode =>
      'Αυτή η συσκευή βρίσκεται σε Παιδική λειτουργία, οπότε ένας ενήλικας πρέπει να απαντήσει από τη δική του συσκευή.';

  @override
  String kidsModePinToSwitchUser(String name) {
    return 'Εισαγάγετε το PIN της Παιδικής λειτουργίας για εναλλαγή στο προφίλ $name';
  }

  @override
  String get kidsPlayerWords => 'Λέξεις στην οθόνη';

  @override
  String get kidsPlayerAlmostDone => 'Σχεδόν τελείωσε!';

  @override
  String get pinIncorrect => 'Λανθασμένο PIN';

  @override
  String pinTryAgainIn(String wait) {
    return 'Πάρα πολλές προσπάθειες. Δοκιμάστε ξανά σε $wait.';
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
  String get removeFromPlaylist => 'Αφαίρεση από τη λίστα αναπαραγωγής';

  @override
  String removeFromPlaylistConfirm(String item, String playlist) {
    return 'Αφαίρεση του στοιχείου «$item» από τη λίστα αναπαραγωγής «$playlist»;';
  }

  @override
  String get removeFromPlaylistFailed =>
      'Αποτυχία αφαίρεσης από τη λίστα αναπαραγωγής';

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
  String get playerTooltipPictureInPicture => 'Εικόνα σε εικόνα';

  @override
  String get playerTooltipExitPictureInPicture => 'Έξοδος από εικόνα σε εικόνα';

  @override
  String get playerPlayingInPictureInPicture =>
      'Αναπαραγωγή σε εικόνα σε εικόνα';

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
  String get playerTooltipMinimize =>
      'Ελαχιστοποίηση προγράμματος αναπαραγωγής';

  @override
  String get miniPlayerOpenPlayer => 'Άνοιγμα προγράμματος αναπαραγωγής';

  @override
  String get contextMenuMarkWatched => 'Επισήμανση ως παρακολούθησης';

  @override
  String get contextMenuMarkUnwatched => 'Επισήμανση ως απαρατήρητος';

  @override
  String get contextMenuAddToFavorites => 'Προσθήκη στα Αγαπημένα';

  @override
  String get contextMenuRemoveFromFavorites => 'Αφαίρεση από τα Αγαπημένα';

  @override
  String get contextMenuGoToSeason => 'Μετάβαση στον κύκλο';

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
  String get contextMenuRemoveFromCollection => 'Αφαίρεση από τη συλλογή';

  @override
  String removeFromCollectionConfirm(String item, String collection) {
    return 'Θέλετε να αφαιρέσετε το «$item» από τη συλλογή «$collection»; Το στοιχείο παραμένει στη βιβλιοθήκη σας.';
  }

  @override
  String get removeFromCollectionFailed => 'Αποτυχία αφαίρεσης από τη συλλογή';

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
      'Το πιστοποιητικό αυτού του διακομιστή δεν είναι αξιόπιστο. Αν πρόκειται για δικό σας διακομιστή με αυτοϋπογεγραμμένο ή ιδιωτικό πιστοποιητικό, μπορείτε να το επιτρέψετε εδώ.';

  @override
  String get clientCertTitle => 'Πιστοποιητικό πελάτη';

  @override
  String clientCertHost(String host) {
    return 'Πιστοποιητικό για $host';
  }

  @override
  String get clientCertChooseFile => 'Επιλογή αρχείου';

  @override
  String get clientCertPassword => 'Κωδικός πρόσβασης πιστοποιητικού';

  @override
  String get clientCertStartUpload => 'Αποστολή από τηλέφωνο';

  @override
  String get clientCertUploadHint =>
      'Σαρώστε αυτόν τον κωδικό με το τηλέφωνό σας ή ανοίξτε τη διεύθυνση στο πρόγραμμα περιήγησής του και, στη συνέχεια, επιλέξτε το αρχείο και εισαγάγετε τον κωδικό πρόσβασής του.';

  @override
  String get clientCertStopUpload => 'Διακοπή αναμονής';

  @override
  String get clientCertNoFileData =>
      'Δεν ήταν δυνατή η ανάγνωση του αρχείου. Δοκιμάστε ξανά.';

  @override
  String get clientCertPickFailed =>
      'Δεν ήταν δυνατό το άνοιγμα του επιλογέα αρχείων.';

  @override
  String get clientCertUploadFailed =>
      'Δεν ήταν δυνατή η έναρξη της σελίδας μεταφόρτωσης. Δοκιμάστε ξανά.';

  @override
  String get clientCertNoSecureStorage =>
      'Αυτή η συσκευή δεν διαθέτει ασφαλή χώρο αποθήκευσης, οπότε το πιστοποιητικό δεν μπορεί να αποθηκευτεί. Σε Linux, εγκαταστήστε το libsecret και δοκιμάστε ξανά.';

  @override
  String get clientCertDecodeFailed =>
      'Δεν ήταν δυνατή η ανάγνωση αυτού του αρχείου ως πιστοποιητικού. Βεβαιωθείτε ότι έχει μορφή .p12 ή .pfx.';

  @override
  String get clientCertWrongPassword =>
      'Αυτός ο κωδικός πρόσβασης δεν ξεκλειδώνει αυτό το πιστοποιητικό.';

  @override
  String get clientCertRequired =>
      'Αυτός ο διακομιστής απαιτεί πιστοποιητικό πελάτη (mTLS). Προσθέστε ένα για αυτόν τον κεντρικό υπολογιστή για να συνεχίσετε.';

  @override
  String clientCertExpired(String date) {
    return 'Το πιστοποιητικό για αυτόν τον διακομιστή έληξε στις $date. Αντικαταστήστε το για να συνεχίσετε.';
  }

  @override
  String get clientCertAddButton => 'Προσθήκη πιστοποιητικού πελάτη';

  @override
  String get settingsClientCertificates => 'Πιστοποιητικά πελάτη';

  @override
  String get settingsClientCertificatesSubtitle =>
      'Πιστοποιητικά που παρουσιάζει αυτή η εφαρμογή σε διακομιστές που το απαιτούν (mTLS)';

  @override
  String get clientCertSubject => 'Θέμα';

  @override
  String clientCertExpires(String date) {
    return 'Λήγει στις $date';
  }

  @override
  String get clientCertReplace => 'Αντικατάσταση';

  @override
  String get clientCertAdd => 'Προσθήκη πιστοποιητικού';

  @override
  String get clientCertAddHostPrompt =>
      'Ποιος κεντρικός υπολογιστής διακομιστή χρειάζεται πιστοποιητικό;';

  @override
  String get itemBlockedByParentalControls => 'Αυτό δεν είναι διαθέσιμο';

  @override
  String get blockedRatingsCeilingHint =>
      'Ο αποκλεισμός μιας ηλικιακής διαβάθμισης αποκλείει και όλες τις αυστηρότερες από αυτήν.';

  @override
  String get blockedRatingsUnrankedSection => 'Αποκλείει μόνο τη συγκεκριμένη';

  @override
  String get settingsHomePage => 'Αρχική Σελίδα';

  @override
  String get settingsTwentyFourHourClock => '24ωρο ρολόι';

  @override
  String get settingsTwentyFourHourClockSubtitle =>
      'Χρησιμοποιήστε τη μορφοποίηση ώρας 24 ωρών όπου κι αν εμφανίζεται το ρολόι';

  @override
  String get settingsDateFormat => 'Μορφή ημερομηνίας';

  @override
  String get settingsDateFormatDescription =>
      'Επιλέξτε μήνα-ημέρα, ημέρα-μήνα ή την προεπιλογή τοπικών ρυθμίσεων για το ημερολόγιο και τις ημερομηνίες κυκλοφορίας';

  @override
  String get dateFormatSystem => 'Προεπιλογή τοπικών ρυθμίσεων';

  @override
  String get dateFormatMonthDay => 'Μήνας / ημέρα (Νοε 10)';

  @override
  String get dateFormatDayMonth => 'Ημέρα / μήνας (10 Νοε)';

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
      'Εμφάνιση του κουμπιού ζωντανής τηλεόρασης στη γραμμή πλοήγησης όταν ο διακομιστής διαθέτει βιβλιοθήκη ζωντανής τηλεόρασης';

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
  String get useNativeEmulator => 'Εγγενής εξομοίωση';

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
    return 'Επαναφορά των ρυθμίσεων για $system στις προεπιλογές';
  }

  @override
  String get emulatorCoreSettingsReset =>
      'Οι ρυθμίσεις επαναφέρθηκαν στις προεπιλογές.';

  @override
  String get emulatorCoreResetSettingsFailed =>
      'Δεν ήταν δυνατή η επαναφορά των ρυθμίσεων. Ελέγξτε τη σύνδεσή σας και δοκιμάστε ξανά.';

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
    return 'Τμήματα $segment';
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
  String get settingsSkipButtonAutoHide =>
      'Αυτόματη απόκρυψη κουμπιού παράλειψης';

  @override
  String get settingsSkipButtonAutoHideDescription =>
      'Αυτόματη απόκρυψη του κουμπιού παράλειψης εισαγωγής και τίτλων τέλους μετά από λίγα δευτερόλεπτα.';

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
  String get settingsRedetectDisplay => 'Επανανίχνευση οθόνης';

  @override
  String get settingsRedetectDisplayDescription =>
      'Ζητήστε ξανά από την τηλεόραση να αναφέρει ποιες μορφές HDR υποστηρίζει. Χρησιμοποιήστε αυτή την επιλογή αν τίτλοι Dolby Vision ή HDR10 μετακωδικοποιούνται επειδή η τηλεόραση ή ο ενισχυτής ενεργοποιήθηκε αργότερα.';

  @override
  String get settingsDisplayIsSdr => 'Η τηλεόρασή μου δεν είναι HDR';

  @override
  String get settingsDisplayIsSdrDescription =>
      'Διακοπή δήλωσης υποστήριξης HDR για αυτή την οθόνη. Χρησιμοποιήστε αυτή την επιλογή μόνο αν η ανίχνευση συνεχίζει να αναφέρει HDR που η τηλεόρασή σας δεν μπορεί πραγματικά να εμφανίσει.';

  @override
  String settingsDisplayRedetected(String formats) {
    return 'Έγινε επανανίχνευση οθόνης: $formats';
  }

  @override
  String get settingsDisplayNoHdrDetected => 'Δεν ανιχνεύτηκαν μορφές HDR';

  @override
  String get settingsDisplayMarkedSdr => 'Η οθόνη αποθηκεύτηκε ως SDR';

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
  String get settingsHideControlsAfter => 'Απόκρυψη χειριστηρίων μετά από';

  @override
  String get settingsHideControlsAfterDescription =>
      'Πόσο χρόνο παραμένουν στην οθόνη τα στοιχεία ελέγχου αναπαραγωγής μετά το τελευταίο πάτημα κουμπιού, άγγιγμα ή κίνηση του ποντικιού.';

  @override
  String get settingsHdrControlsDimming =>
      'Μείωση φωτεινότητας χειριστηρίων σε HDR';

  @override
  String get settingsHdrControlsDimmingDescription =>
      'Το λευκό φαίνεται πολύ πιο φωτεινό δίπλα σε βίντεο HDR, οπότε η φωτεινότητα των χειριστηρίων μειώνεται τόσο κατά την αναπαραγωγή.';

  @override
  String get settingsBitstreamAc3ToExternalDecoder =>
      'Bitstream AC3 σε εξωτερικό αποκωδικοποιητή';

  @override
  String get settingsCinemaMode => 'Λειτουργία κινηματογράφου';

  @override
  String get settingsCinemaModeSubtitle =>
      'Αναπαραγωγή τρέιλερ/προ-διαφημίσεων πριν από την κύρια προβολή';

  @override
  String get settingsCinemaModeEpisodes =>
      'Λειτουργία κινηματογράφου για επεισόδια';

  @override
  String get settingsCinemaModeEpisodesSubtitle =>
      'Αναπαραγωγή εισαγωγικών βίντεο και πριν από επεισόδια σειρών';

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
      'Αναπαραγωγή Dolby Vision με HDR10+ ως HDR10+';

  @override
  String get stripDolbyVisionHdr10PlusSubtitle =>
      'Παράλειψη του επιπέδου Dolby Vision σε βίντεο που διαθέτουν επίσης HDR10+. Ενεργοποιήστε αυτή την επιλογή αν αυτά τα βίντεο παίζουν με ήχο αλλά μαύρη οθόνη.';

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
  String get libraryCardTitles => 'Τίτλοι κάτω από τις αφίσες';

  @override
  String get libraryCardTitlesDescription =>
      'Εμφάνιση του τίτλου και των λεπτομερειών κάθε στοιχείου κάτω από την εικόνα του στα πλέγματα βιβλιοθήκης.';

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
      'Δεν ήταν δυνατή η λήψη αυτού του θέματος. Ελέγξτε τη σύνδεσή σας και δοκιμάστε ξανά.';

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
      'Θέματα από τον διακομιστή σας και όσα αποθηκεύσατε από το κατάστημα θεμάτων. Εδώ μπορούν να διαγραφούν μόνο θέματα από το κατάστημα θεμάτων.';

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
  String get themePreview => 'Προεπισκόπηση';

  @override
  String get themePreviewKeep => 'Διατήρηση';

  @override
  String get themePreviewRevert => 'Επαναφορά';

  @override
  String themeLayoutPromptTitle(String themeName) {
    return 'Το θέμα «$themeName» έχει δική του διάταξη';
  }

  @override
  String themeLayoutPromptMessage(String settings) {
    return 'Να χρησιμοποιηθεί η διάταξή του και σε αυτή τη συσκευή; Αλλάζει: $settings.';
  }

  @override
  String get themeLayoutUse => 'Χρήση της διάταξής του';

  @override
  String get themeLayoutKeepMine => 'Διατήρηση των δικών μου';

  @override
  String get themeLayoutRestore => 'Επαναφορά προηγούμενης διάταξης';

  @override
  String get themeLayoutScreens => 'Διάταξη σελίδας λεπτομερειών';

  @override
  String get themeLayoutMediaBar => 'Διάταξη γραμμής πολυμέσων';

  @override
  String get themeScreenLayouts => 'Χρήση διάταξης θέματος';

  @override
  String themeMediaBarLayoutSubtitle(String themeName) {
    return 'Το θέμα «$themeName» διαμορφώνει τη γραμμή πολυμέσων με τον δικό του τρόπο, αντί για την παραπάνω λειτουργία';
  }

  @override
  String themeScreenLayoutsSubtitle(String themeName) {
    return 'Το θέμα «$themeName» διαμορφώνει αυτή τη σελίδα με τον δικό του τρόπο, αντί για το παραπάνω στυλ';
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
  String get homeRowsStyleCarousel => 'Καρουζέλ';

  @override
  String get homeRowsSection => 'Αρχικές Σειρές';

  @override
  String get rowsType => 'Τύπος σειρών';

  @override
  String get rowsTypeDescription =>
      'Το Classic διατηρεί τον τύπο εικόνας ανά σειρά και την επικάλυψη πληροφοριών. Το Modern χρησιμοποιεί σειρές από πορτραίτο σε φόντο.';

  @override
  String get modernCardsOnMyMediaRow =>
      'Σύγχρονες κάρτες στη γραμμή «Τα πολυμέσα μου»';

  @override
  String get modernCardsOnMyMediaRowDescription =>
      'Εμφάνιση προσαρμόσιμων αφισών που μεγεθύνονται κατά την εστίαση. Απενεργοποιήστε την επιλογή για να εμφανίζεται πάντα οριζόντια μικρογραφία.';

  @override
  String get homeRowsAllRows => 'Όλες οι γραμμές';

  @override
  String get homeRowsAllRowsTypeDescription =>
      'Οι γραμμές με ρύθμιση «Όπως όλες οι γραμμές» χρησιμοποιούν αυτή την επιλογή';

  @override
  String get homeRowsAllRowsImageTypeDescription =>
      'Εικόνα κάρτας για τις γραμμές με ρύθμιση «Όπως όλες οι γραμμές»';

  @override
  String get homeRowTypeCarouselDescription =>
      'Πλαίσιο λεπτομερειών κάτω από τη γραμμή';

  @override
  String get homeRowTypeModernDescription =>
      'Σύντομη γραμμή πληροφοριών κάτω από την κάρτα';

  @override
  String get homeRowTypeClassicDescription =>
      'Επιλέξτε τύπο εικόνας, λεπτομέρειες στο επάνω μέρος της Αρχικής';

  @override
  String get homeRowTypeClassicPlainDescription =>
      'Οι κάρτες διατηρούν το σχήμα τους, χωρίς λεπτομέρειες';

  @override
  String get homeRowFollowAllRows => 'Όπως όλες οι γραμμές';

  @override
  String homeRowFollowAllRowsNow(String type) {
    return '$type αυτή τη στιγμή';
  }

  @override
  String homeRowFollowAllRowsLine(String type) {
    return 'Όπως όλες οι γραμμές ($type)';
  }

  @override
  String get homeRowDetailsOn => 'Λεπτομέρειες ενεργές';

  @override
  String get homeRowDetailsOff => 'Λεπτομέρειες ανενεργές';

  @override
  String get homeRowDetailsCarouselDescription =>
      'Εμφάνιση των λεπτομερειών του επιλεγμένου στοιχείου στο πλαίσιο κάτω από τη γραμμή';

  @override
  String get homeRowDetailsModernDescription =>
      'Εμφάνιση των βαθμολογιών και της σύνοψης του επιλεγμένου στοιχείου κάτω από την κάρτα του';

  @override
  String get homeRowDetailsClassicDescription =>
      'Εμφάνιση των λεπτομερειών του επιλεγμένου στοιχείου στο επάνω μέρος της Αρχικής';

  @override
  String get homeRowImageTypeDescription => 'Εικόνα κάρτας για αυτή τη γραμμή';

  @override
  String get homeRowOptions => 'Επιλογές';

  @override
  String get homeRowShowOnHome => 'Εμφάνιση στην Αρχική';

  @override
  String get homeRowMusicNote =>
      'Οι γραμμές μουσικής διατηρούν τετράγωνα εξώφυλλα και δεν εμφανίζουν ποτέ λεπτομέρειες, οπότε δεν διατίθενται οι επιλογές Καρουζέλ, Τύπος εικόνας και Λεπτομέρειες.';

  @override
  String get homeRowMyMediaNote =>
      'Η ενότητα «Τα πολυμέσα μου» διατηρεί τα πλακίδια βιβλιοθηκών της και δεν εμφανίζει ποτέ λεπτομέρειες, οπότε δεν διατίθενται οι επιλογές Καρουζέλ, Τύπος εικόνας και Λεπτομέρειες.';

  @override
  String get homeRowMergedNextUpNote =>
      'Έχει συγχωνευτεί με τη «Συνέχεια παρακολούθησης», η οποία καθορίζει την εμφάνιση αυτής της γραμμής.';

  @override
  String get sortOrder => 'Σειρά ταξινόμησης';

  @override
  String get ascending => 'Αύξουσα';

  @override
  String get descending => 'Φθίνουσα';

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
      'Ταξινόμηση των γραμμών αγαπημένων σε αύξουσα ή φθίνουσα σειρά.';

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
      'Ταξινόμηση των γραμμών συλλογών σε αύξουσα ή φθίνουσα σειρά.';

  @override
  String get collectionsRowShowEpisodes => 'Εμφάνιση μεμονωμένων επεισοδίων';

  @override
  String get collectionsRowShowEpisodesSubtitle =>
      'Ανάπτυξη των σειρών ώστε κάθε επεισόδιο να εμφανίζεται ξεχωριστά.';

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
      'Ταξινόμηση των γραμμών ειδών σε αύξουσα ή φθίνουσα σειρά.';

  @override
  String get genresRowItems => 'Είδη Στοιχείων σειρών';

  @override
  String get genresRowItemsDescription =>
      'Εμφάνιση Ταινιών, Σειρών ή και των δύο στις σειρές Ειδών.';

  @override
  String get displayStudiosRows => 'Εμφάνιση γραμμής στούντιο';

  @override
  String get displayStudiosRowsSubtitle =>
      'Εμφάνιση της γραμμής «Στούντιο» στις ενότητες της Αρχικής.';

  @override
  String get sinceYouWatched => 'Επειδή παρακολουθήσατε';

  @override
  String get sinceYouWatchedRowTitle => 'Επειδή είδατε';

  @override
  String sinceYouWatchedItemRowTitle(String title) {
    return 'Επειδή παρακολουθήσατε «$title»';
  }

  @override
  String sinceYouWatchedRowNumber(int number) {
    return 'Γραμμή «Επειδή παρακολουθήσατε» $number';
  }

  @override
  String get displaySinceYouWatchedRows =>
      'Εμφάνιση γραμμών «Επειδή παρακολουθήσατε»';

  @override
  String get displaySinceYouWatchedRowsSubtitle =>
      'Εμφάνιση και προσαρμογή των γραμμών «Επειδή παρακολουθήσατε» στις ενότητες της Αρχικής.';

  @override
  String get sinceYouWatchedSource => 'Πηγή προτάσεων';

  @override
  String get sinceYouWatchedSourceDescription =>
      'Επιλέξτε πηγή προτάσεων (προσαρμοσμένος τοπικός αλγόριθμος «Προτάσεις Moonfin», «Προτάσεις διακομιστή» από τον διακομιστή πολυμέσων σας ή μετρικές ομοιότητας του TMDb. Σημείωση: Οι διαδικτυακές προτάσεις απαιτούν ενσωμάτωση με το Seerr).';

  @override
  String get sinceYouWatchedSourceLocal => 'Προτάσεις Moonfin';

  @override
  String get sinceYouWatchedSourceServer => 'Προτάσεις διακομιστή';

  @override
  String get sinceYouWatchedSourceOnline => 'Ομοιότητα TMDb';

  @override
  String get sinceYouWatchedSourceType => 'Τύπος πηγής';

  @override
  String get sinceYouWatchedSourceTypeDescription =>
      'Επιλέξτε τύπο στοιχείων για προτάσεις';

  @override
  String get sinceYouWatchedSourceItem => 'Στοιχείο πηγής';

  @override
  String get sinceYouWatchedSourceItemDescription =>
      'Επιλέξτε το στοιχείο πηγής στο οποίο θα βασίζονται οι προτάσεις';

  @override
  String get sinceYouWatchedRecentlyWatched => 'Πρόσφατα προβληθέντα';

  @override
  String get sinceYouWatchedNumRows => 'Αριθμός γραμμών προς προσθήκη';

  @override
  String get sinceYouWatchedNumRowsDescription =>
      'Επιλέξτε πόσες γραμμές «Επειδή παρακολουθήσατε» θα εμφανίζονται (1-5)';

  @override
  String get sinceYouWatchedIncludeWatched =>
      'Συμπερίληψη προηγουμένως προβληθέντων';

  @override
  String get sinceYouWatchedIncludeWatchedSubtitle =>
      'Συμπερίληψη προβληθέντων στοιχείων στις προτάσεις';

  @override
  String get studiosRowSorting => 'Ταξινόμηση γραμμής στούντιο';

  @override
  String get studiosRowSortingDescription =>
      'Γραμμή στούντιο ανά όνομα, πρόσφατες προσθήκες και άλλα.';

  @override
  String get studiosRowSortOrderDescription =>
      'Επιλέξτε αύξουσα ή φθίνουσα σειρά ταξινόμησης.';

  @override
  String get selectStudiosToInclude => 'Επιλογή στούντιο προς συμπερίληψη';

  @override
  String get selectStudiosToIncludeDescription =>
      'Επιλέξτε ποια στούντιο θα περιλαμβάνονται στη γραμμή της Αρχικής.';

  @override
  String get selectAllStudios => 'Επιλέξτε Όλα';

  @override
  String get deselectAllStudios => 'Αποεπιλογή όλων';

  @override
  String get tvStudiosFilter => 'Τηλεοπτικά στούντιο';

  @override
  String get movieStudiosFilter => 'Κινηματογραφικά στούντιο';

  @override
  String get selectedStudiosFilter => 'Επιλεγμένα στούντιο';

  @override
  String get unselectedStudiosFilter => 'Μη επιλεγμένα στούντιο';

  @override
  String get filtersHeader => 'Φίλτρα';

  @override
  String get showHeader => 'Εμφάνιση';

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
      'Ταξινόμηση των γραμμών λιστών αναπαραγωγής σε αύξουσα ή φθίνουσα σειρά.';

  @override
  String get playlistsRowShowEpisodes => 'Εμφάνιση μεμονωμένων επεισοδίων';

  @override
  String get playlistsRowShowEpisodesSubtitle =>
      'Ανάπτυξη των σειρών ώστε κάθε επεισόδιο να εμφανίζεται ξεχωριστά.';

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
      'Ταξινόμηση των γραμμών ήχου σε αύξουσα ή φθίνουσα σειρά.';

  @override
  String get sorting => 'Ταξινόμηση';

  @override
  String get imdbRowsSorting => 'Ταξινόμηση γραμμών IMDb';

  @override
  String get imdbRowsSortingDescription =>
      'Ταξινόμηση των γραμμών IMDb κατά όνομα, ημερομηνία κυκλοφορίας, βαθμολογία και άλλα.';

  @override
  String get imdbRowsSortOrderDescription =>
      'Ταξινόμηση των γραμμών IMDb σε αύξουσα ή φθίνουσα σειρά.';

  @override
  String get tmdbRowsSorting => 'Ταξινόμηση γραμμών TMDB';

  @override
  String get tmdbRowsSortingDescription =>
      'Ταξινόμηση των γραμμών TMDB κατά όνομα, ημερομηνία κυκλοφορίας, βαθμολογία και άλλα.';

  @override
  String get tmdbRowsSortOrderDescription =>
      'Ταξινόμηση των γραμμών TMDB σε αύξουσα ή φθίνουσα σειρά.';

  @override
  String get seerrRowsSorting => 'Ταξινόμηση γραμμών Seerr';

  @override
  String get seerrRowsSortingDescription =>
      'Ταξινόμηση των γραμμών Seerr κατά όνομα, ημερομηνία κυκλοφορίας, βαθμολογία και άλλα.';

  @override
  String get seerrRowsSortOrderDescription =>
      'Ταξινόμηση των γραμμών Seerr σε αύξουσα ή φθίνουσα σειρά.';

  @override
  String get externalRowSortDefault => 'Προεπιλογή (σειρά λίστας)';

  @override
  String get externalRowSortName => 'Ονομα';

  @override
  String get externalRowSortReleaseDate => 'Ημερομηνία κυκλοφορίας';

  @override
  String get externalRowSortRating => 'Βαθμολογία';

  @override
  String get externalRowSortPopularity => 'Δημοτικότητα';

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
  String get locallyDecodedCodecs => 'Κωδικοποιητές τοπικής αποκωδικοποίησης';

  @override
  String get transcodeTargetCodecs =>
      'Κωδικοποιητές προορισμού μετακωδικοποίησης';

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
  String get hevcSoftwareDirectPlay =>
      'Άμεση αναπαραγωγή HEVC (αποκωδικοποίηση λογισμικού)';

  @override
  String get hevcSoftwareDirectPlaySubtitle =>
      'Αναπαραγωγή HEVC έως 1080p από το αρχικό αρχείο αντί να ζητείται μετακωδικοποίηση από τον διακομιστή. Αυτό το Apple TV το αποκωδικοποιεί μέσω λογισμικού, οπότε βαριά αρχεία 10-bit ή υψηλού ρυθμού bit ενδέχεται να παρουσιάζουν διακοπές.';

  @override
  String get av1SoftwareUhdDirectPlay =>
      'Άμεση αναπαραγωγή 4K AV1 (αποκωδικοποίηση λογισμικού)';

  @override
  String get av1SoftwareUhdDirectPlaySubtitle =>
      'Αναπαραγωγή AV1 άνω των 1080p, συμπεριλαμβανομένου του HDR10, από το αρχικό αρχείο αντί να ζητείται μετακωδικοποίηση από τον διακομιστή. Αυτή η συσκευή αποκωδικοποιεί το AV1 μέσω λογισμικού, οπότε βαριά αρχεία 4K ή υψηλού ρυθμού bit ενδέχεται να παρουσιάζουν διακοπές.';

  @override
  String get cadenceSlowdown => 'Ομαλή κίνηση 24 fps σε τηλεόραση 60 Hz';

  @override
  String get cadenceSlowdownSubtitle =>
      'Όταν η «Αντιστοίχιση ρυθμού καρέ» είναι απενεργοποιημένη, τα βίντεο 24 fps αναπαράγονται 0,1% πιο αργά ώστε να προσαρμόζονται στην τηλεόραση χωρίς απώλεια καρέ. Δεν χρησιμοποιείται όταν υπάρχει διέλευση ήχου προς ενισχυτή.';

  @override
  String get upscaleLowResolutionVideo =>
      'Αναβάθμιση ανάλυσης βίντεο κάτω των 1080p';

  @override
  String get upscaleLowResolutionVideoSubtitle =>
      'Βελτιώνει την ευκρίνεια βίντεο SD και 720p για να ταιριάζουν στην οθόνη σας. Απαιτεί iOS, tvOS ή macOS 26 και καταναλώνει περισσότερη ενέργεια. Τα HDR και Dolby Vision αναπαράγονται κανονικά.';

  @override
  String get upscaleFullHdVideo => 'Αναβάθμιση ανάλυσης βίντεο 1080p';

  @override
  String get upscaleFullHdVideoSubtitle =>
      'Βελτιώνει την ευκρίνεια βίντεο 1080p σε οθόνες άνω των 1080p, όπως σε τηλεόραση 4K. Απαιτεί iOS, tvOS ή macOS 26 και καταναλώνει περισσότερη ενέργεια. Στο Apple TV, ο ήχος Dolby Atmos σε Dolby Digital Plus αναπαράγεται ως απλός ήχος surround.';

  @override
  String get upscaleAnimationLineArt =>
      'Αναβάθμιση ανάλυσης anime με γραμμικό σχέδιο';

  @override
  String get upscaleAnimationLineArtSubtitle =>
      'Χρησιμοποιεί αλγόριθμο αναβάθμισης ειδικά για σχεδιασμένα κινούμενα σχέδια σε σειρές κινουμένων σχεδίων και σε ό,τι ανήκει στο είδος Anime, έως 1080p. Απαιτεί iOS, tvOS ή macOS 26 και καταναλώνει περισσότερη ενέργεια.';

  @override
  String get hdrToneMapping => 'Χαρτογράφηση τόνων HDR';

  @override
  String get hdrToneMappingDescription =>
      'Ορίστε αυτή την τιμή στη μέγιστη φωτεινότητα της οθόνης σας, ώστε οι τίτλοι HDR10 με υψηλότερη φωτεινότητα να προσαρμόζονται μέσω χαρτογράφησης τόνων από το Moonfin αντί από την οθόνη. Απαιτεί tvOS ή macOS 26. Τα Dolby Vision και HDR10+ αναπαράγονται κανονικά. Στο Apple TV, ο ήχος Dolby Atmos σε Dolby Digital Plus αναπαράγεται ως απλός ήχος surround.';

  @override
  String get binauralHeadphones => 'Διωτικός ήχος για ακουστικά';

  @override
  String get binauralHeadphonesSubtitle =>
      'Αναπαράγει τον ήχο 5.1 και 7.1 ως τρισδιάστατο στερεοφωνικό (3D), ώστε ο ήχος surround να σας περιβάλλει. Χρησιμοποιείται μόνο όταν είναι συνδεδεμένα ακουστικά.';

  @override
  String get atmosSpeakerLayout => 'Διάταξη ηχείων Atmos';

  @override
  String get atmosSpeakerLayoutDescription =>
      'Διατηρεί τον ήχο Dolby Atmos σε βίντεο που αποκωδικοποιεί το ίδιο το Apple TV, όπως AV1. Επιλέξτε τη διάταξη ηχείων του ενισχυτή ή της ηχομπάρας σας ή αφήστε την επιλογή ανενεργή αν δεν υποστηρίζεται Atmos.';

  @override
  String get loudnessTarget => 'Στόχος έντασης ήχου';

  @override
  String get loudnessTargetDescription =>
      'Αυξάνει την ένταση σε ταινίες και σειρές με χαμηλή μίξη ώστε να ακούγονται ομοιόμορφα. Δεν μειώνει ποτέ την ένταση. Όσο η επιλογή είναι ενεργή, ο ήχος Atmos αναπαράγεται ως απλός ήχος surround και η διέλευση ήχου είναι απενεργοποιημένη.';

  @override
  String get loudnessTargetStandard => 'Τυπικό (-24 LUFS)';

  @override
  String get loudnessTargetLoud => 'Δυνατό (-16 LUFS)';

  @override
  String get bufferAhead => 'Προφόρτωση';

  @override
  String get bufferAheadDescription =>
      'Πόσο εκ των προτέρων φορτώνεται ένα βίντεο κατά την αναπαραγωγή. Μεγαλύτερη τιμή βοηθά σε αδύναμη σύνδεση, αλλά χρησιμοποιεί περισσότερο αποθηκευτικό χώρο. Η ζωντανή τηλεόραση και τα μετακωδικοποιημένα βίντεο δεν επηρεάζονται.';

  @override
  String get bufferAheadWholeVideo => 'Ολόκληρο το βίντεο';

  @override
  String get cadenceTipTitle => 'Ενεργοποίηση αντιστοίχισης ρυθμού καρέ';

  @override
  String get cadenceTipMessage =>
      'Αυτό το βίντεο δεν μπορεί να αναπαραχθεί ομαλά με τον τρέχοντα ρυθμό ανανέωσης της τηλεόρασής σας. Στο Apple TV σας, ανοίξτε Ρυθμίσεις > Βίντεο και ήχος > Αντιστοίχιση περιεχομένου και ενεργοποιήστε την Αντιστοίχιση ρυθμού καρέ.';

  @override
  String get cadenceTipSlowdownHint =>
      'Ή ενεργοποιήστε το «Ομαλά 24 fps» σε τηλεόραση 60 Hz στο Moonfin, στην ενότητα Αναπαραγωγή > Ποιότητα και αποκωδικοποίηση.';

  @override
  String get useExternalPlayer =>
      'Χρησιμοποιήστε εξωτερική συσκευή αναπαραγωγής';

  @override
  String get useExternalPlayerSubtitle =>
      'Ανοίξτε την αναπαραγωγή βίντεο στην επιλεγμένη εξωτερική εφαρμογή στο Android TV.';

  @override
  String get externalPlayerLiveTvOnly => 'Μόνο ζωντανή τηλεόραση';

  @override
  String get externalPlayerLiveTvOnlySubtitle =>
      'Χρησιμοποιήστε το εξωτερικό πρόγραμμα αναπαραγωγής για τη ζωντανή τηλεόραση και κρατήστε όλα τα υπόλοιπα στο ενσωματωμένο.';

  @override
  String get automaticQueuing => 'Αυτόματη ουρά';

  @override
  String get preferSdhSubtitles => 'Προτιμήστε υπότιτλους SDH';

  @override
  String get preferSdhSubtitlesSubtitle =>
      'Δώστε προτεραιότητα στα κομμάτια υποτίτλων SDH/CC κατά την αυτόματη επιλογή.';

  @override
  String get preferTextSubtitles => 'Προτίμηση υποτίτλων κειμένου';

  @override
  String get preferTextSubtitlesSubtitle =>
      'Δώστε προτεραιότητα στους υπότιτλους κειμένου (SRT, VTT) έναντι των μορφών εικόνας (PGS, VobSub).';

  @override
  String get preferExternalSubtitles => 'Προτίμηση εξωτερικών υποτίτλων';

  @override
  String get preferExternalSubtitlesSubtitle =>
      'Δώστε προτεραιότητα στα εξωτερικά αρχεία υποτίτλων έναντι των ενσωματωμένων κομματιών.';

  @override
  String get rewindSubtitles => 'Υπότιτλοι σε σύντομη επαναφορά';

  @override
  String get rewindSubtitlesDescription =>
      'Όταν οι υπότιτλοι είναι απενεργοποιημένοι, η επιστροφή κατά 30 δευτερόλεπτα ή λιγότερο τους εμφανίζει μέχρι η αναπαραγωγή να φτάσει στο προηγούμενο σημείο.';

  @override
  String get quickSubtitleToggle => 'Γρήγορη εναλλαγή υποτίτλων';

  @override
  String get quickSubtitleToggleDescriptionTv =>
      'Πατήστε Πάνω ενώ τα στοιχεία ελέγχου είναι κρυμμένα ή πατήστε σύντομα το κουμπί CC στο τηλεχειριστήριο για ενεργοποίηση ή απενεργοποίηση των υποτίτλων. Πατήστε παρατεταμένα το CC για επιλογή κομματιού.';

  @override
  String get quickSubtitleToggleDescriptionMobile =>
      'Πατήστε το κουμπί υποτίτλων για να τους ενεργοποιήσετε ή να τους απενεργοποιήσετε. Πατήστε το παρατεταμένα για επιλογή κομματιού.';

  @override
  String get quickSubtitleToggleDescriptionDesktop =>
      'Πατήστε C ή κάντε κλικ στο κουμπί υποτίτλων για να τους ενεργοποιήσετε ή να τους απενεργοποιήσετε. Πατήστε το παρατεταμένα για επιλογή κομματιού.';

  @override
  String get quickSubtitleToggleToast => 'Ειδοποίηση εναλλαγής υποτίτλων';

  @override
  String get quickSubtitleToggleToastDescription =>
      'Εμφάνιση σύντομης ειδοποίησης κατά τη γρήγορη εναλλαγή υποτίτλων.';

  @override
  String get playerSubtitlesOff => 'Υπότιτλοι: Ανενεργοί';

  @override
  String playerSubtitlesOn(String track) {
    return 'Υπότιτλοι: $track';
  }

  @override
  String get playerNoSubtitlesAvailable => 'Δεν υπάρχουν διαθέσιμοι υπότιτλοι';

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
  String get personWebsite => 'Επίσημος ιστότοπος';

  @override
  String get watchWithGroup => 'Παρακολουθήστε με ομάδα';

  @override
  String get watchPartyGroupSubtitles => 'Υπότιτλοι για όλους';

  @override
  String get watchPartyOwnSubtitles => 'Επιλογή κάθε μέλους';

  @override
  String get watchPartyLobby => 'Στο λόμπι';

  @override
  String get watchPartyUpNextLabel => 'Επόμενο';

  @override
  String get watchPartyRoomSettings => 'Ρυθμίσεις δωματίου';

  @override
  String get watchPartyCodeOrLink => 'Κωδικός δωματίου ή σύνδεσμος πρόσκλησης';

  @override
  String get watchPartyCopyInvite => 'Αντιγραφή συνδέσμου πρόσκλησης';

  @override
  String get watchPartyInviteCopied => 'Ο σύνδεσμος πρόσκλησης αντιγράφηκε';

  @override
  String get watchPartyLetEveryoneVote => 'Ψηφοφορία ταινιών από όλους';

  @override
  String get watchPartyVoteHelp =>
      'Προσθέστε ταινίες για να ψηφίσουν όλοι και μετά ξεκινήστε όποια θέλετε. Τα επεισόδια σειρών εξακολουθείτε να τα επιλέγετε εσείς.';

  @override
  String get watchPartyGuestVoteHelp =>
      'Ψηφίστε τι θέλετε να δείτε. Ο διοργανωτής ξεκινά την αναπαραγωγή.';

  @override
  String get watchPartySearchMovies => 'Αναζήτηση ταινιών';

  @override
  String get watchPartyNoSuggestions =>
      'Δεν υπάρχουν ακόμα ταινίες για ψηφοφορία.';

  @override
  String get watchPartySuggested => 'Προστέθηκε στην ψηφοφορία του Watch Party';

  @override
  String watchPartyVoteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ψήφοι',
      one: '$count ψήφος',
    );
    return '$_temp0';
  }

  @override
  String get watchParty => 'Watch Party';

  @override
  String get watchPartyUnavailable =>
      'Αυτός ο διακομιστής δεν διαθέτει Watch Party.';

  @override
  String get watchPartyRoomCode => 'Κωδικός δωματίου';

  @override
  String get watchPartyStart => 'Έναρξη κοινής προβολής';

  @override
  String get watchPartyPickTitle =>
      'Ανοίξτε έναν τίτλο και επιλέξτε «Παρακολούθηση με ομάδα» για να διαλέξετε τι θα δουν όλοι.';

  @override
  String get watchPartyWaitingForHost => 'Αναμονή επιλογής από τον διοργανωτή.';

  @override
  String get watchPartyShareCode =>
      'Οι υπόλοιποι συνδέονται με αυτόν τον κωδικό από την οθόνη Watch Party.';

  @override
  String get watchPartyReconnecting => 'Επανασύνδεση...';

  @override
  String get watchPartyOffline => 'εκτός σύνδεσης';

  @override
  String get watchPartyStartForEveryone => 'Έναρξη για όλους';

  @override
  String watchPartyResumeAt(String time) {
    return 'Συνέχιση από $time';
  }

  @override
  String get watchPartyStartFromBeginning => 'Έναρξη από την αρχή';

  @override
  String watchPartyResumeWhere(String name) {
    return 'Εκεί που σταμάτησε ($name), το πιο αρχικό σημείο από όσους βρίσκονται εδώ.';
  }

  @override
  String get watchPartyResumeEarliest =>
      'Το νωρίτερο σημείο που έχει φτάσει κάποιος εδώ.';

  @override
  String get watchPartyResumeYours =>
      'Από εκεί που σταματήσατε. Όλοι ξεκινούν από αυτό το σημείο.';

  @override
  String watchPartyResumeNotStarted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count άτομα δεν το έχουν ξεκινήσει ακόμα.',
      one: '1 άτομο δεν το έχει ξεκινήσει ακόμα.',
    );
    return '$_temp0';
  }

  @override
  String get watchPartyBackToLobby => 'Επιστροφή στο λόμπι';

  @override
  String get watchPartyGuestsCanPause =>
      'Οι καλεσμένοι μπορούν να κάνουν αναπαραγωγή και παύση';

  @override
  String get watchPartyEnd => 'Λήξη για όλους';

  @override
  String get watchPartyEnded => 'Το Watch Party έληξε.';

  @override
  String get watchPartyStaged => 'Επιλέχθηκε για το Watch Party';

  @override
  String watchPartyUpNext(String title) {
    return 'Επόμενο: $title';
  }

  @override
  String get watchParties => 'SyncPlay Ενεργοποιήθηκε';

  @override
  String get watchPartyStartWith => 'Έναρξη κοινών προβολών με';

  @override
  String get watchPartyServiceMoonbaseHint =>
      'Συνομιλία, αντιδράσεις και ψηφοφορία. Λειτουργεί μέσω Moonbase.';

  @override
  String get watchPartyServiceSyncPlayHint =>
      'Η ενσωματωμένη λειτουργία του Jellyfin. Μπορούν να συμμετάσχουν φίλοι από άλλες εφαρμογές Jellyfin.';

  @override
  String get watchPartyServiceNote =>
      'Μπορείτε να συμμετέχετε σε δωμάτια και των δύο τύπων. Αυτό ορίζει μόνο ποιον τύπο ξεκινάτε.';

  @override
  String get watchPartyDuringParty => 'Κατά τη διάρκεια ομαδικής προβολής';

  @override
  String get watchPartyChatOverlay => 'Εμφάνιση συνομιλίας πάνω από το βίντεο';

  @override
  String get watchPartyChatOverlaySubtitle =>
      'Τα νέα μηνύματα εμφανίζονται για λίγα δευτερόλεπτα';

  @override
  String get watchPartyAlerts => 'Ειδοποιήσεις ομαδικής προβολής';

  @override
  String get watchPartyAlertsSubtitle =>
      'Ειδοποιήστε με όταν κάποιος σε αυτόν τον διακομιστή ξεκινήσει μία';

  @override
  String get watchPartyJoinWithCode => 'Συμμετοχή με κωδικό';

  @override
  String get watchPartyOnThisServer => 'Σε αυτόν τον διακομιστή';

  @override
  String watchPartyCountOnServer(int count) {
    return '$count σε αυτόν τον διακομιστή';
  }

  @override
  String get watchPartyRoomsHint =>
      'Χρειάζεστε πρόσβαση στο στοιχείο για να συμμετάσχετε. Το δωμάτιο κλείνει όταν αποχωρήσει και το τελευταίο άτομο.';

  @override
  String get watchPartyRoomsEmpty =>
      'Εδώ εμφανίζονται οι ομαδικές προβολές που μπορείτε να παρακολουθήσετε. Έχετε κωδικό από κάποιον; Επιλέξτε «Συμμετοχή με κωδικό».';

  @override
  String get watchPartyPasteHint =>
      'Μπορείτε επίσης να επικολλήσετε εδώ έναν σύνδεσμο πρόσκλησης. Σε κινητό, ο σύνδεσμος ανοίγει το Moonfin απευθείας στην ομαδική προβολή.';

  @override
  String watchPartyWatchingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count παρακολουθούν',
      one: '$count παρακολουθεί',
    );
    return '$_temp0';
  }

  @override
  String watchPartyHostsParty(String name) {
    return 'Ομαδική προβολή: $name';
  }

  @override
  String get watchPartyEveryoneControlsShort => 'Έλεγχος από όλους';

  @override
  String get watchPartyVotingNow => 'Ψηφοφορία για το τι θα δείτε';

  @override
  String get watchPartyNeedsMoonbase =>
      'Οι ομαδικές προβολές απαιτούν το Moonbase σε αυτόν τον διακομιστή';

  @override
  String get watchPartyNeedsMoonbaseHint =>
      'Ζητήστε από τον διαχειριστή του διακομιστή να εγκαταστήσει το πρόσθετο Moonbase. Στο Jellyfin, το SyncPlay λειτουργεί και χωρίς αυτό.';

  @override
  String get watchPartyWrongPin =>
      'Αυτό το PIN δεν είναι σωστό. Δοκιμάστε ξανά.';

  @override
  String get watchPartyTooManyTries =>
      'Πάρα πολλές προσπάθειες. Περιμένετε ένα λεπτό.';

  @override
  String get watchPartyFull => 'Αυτή η κοινή προβολή είναι γεμάτη.';

  @override
  String get watchPartyNoSuchCode => 'Δεν υπάρχει δωμάτιο με αυτόν τον κωδικό.';

  @override
  String get watchPartyNoAccess =>
      'Δεν έχετε πρόσβαση σε αυτό που παρακολουθούν.';

  @override
  String get watchPartyRemoved =>
      'Ο οικοδεσπότης σάς αφαίρεσε από την κοινή προβολή.';

  @override
  String get watchPartyYours => 'Η ομαδική σας προβολή';

  @override
  String get watchPartyInviteHint =>
      'Επικολλήστε τον σε οποιαδήποτε συνομιλία. Ανοίγει μια σελίδα σε αυτόν τον διακομιστή με κουμπί «Άνοιγμα στο Moonfin».';

  @override
  String get watchPartySendInvite => 'Αποστολή πρόσκλησης';

  @override
  String get watchPartyScanInvite =>
      'Σαρώστε με το τηλέφωνό σας για να λάβετε τον σύνδεσμο πρόσκλησης και στείλτε τον από εκεί. Ή απλώς μοιραστείτε τον κωδικό.';

  @override
  String get watchPartyStartsTogether =>
      'Η αναπαραγωγή περιμένει να είναι όλοι έτοιμοι, το πολύ 10 δευτερόλεπτα, και μετά μετρά αντίστροφα 3, 2, 1.';

  @override
  String get watchPartyStatusInSync => 'Σε συγχρονισμό';

  @override
  String get watchPartyStatusCatchingUp => 'Συγχρονίζεται';

  @override
  String get watchPartyStatusBuffering => 'Φόρτωση';

  @override
  String get watchPartyStatusNotWatching => 'Δεν παρακολουθεί';

  @override
  String get watchPartyStatusReady => 'Έτοιμος';

  @override
  String get watchPartyStatusJoining => 'Συνδέεται';

  @override
  String get watchPartyHost => 'Οικοδεσπότης';

  @override
  String watchPartyWaitingFor(String name) {
    return 'Αναμονή για το πρόγραμμα αναπαραγωγής ($name)';
  }

  @override
  String watchPartyWaitingForCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Αναμονή για $count προγράμματα αναπαραγωγής',
      one: 'Αναμονή για $count πρόγραμμα αναπαραγωγής',
    );
    return '$_temp0';
  }

  @override
  String watchPartyStartingAnyway(int seconds) {
    return 'Έναρξη ούτως ή άλλως σε $seconds s';
  }

  @override
  String get watchPartyStartingTogether => 'Ξεκινάμε μαζί';

  @override
  String watchPartyToastPaused(String name) {
    return 'Ο/Η $name έκανε παύση';
  }

  @override
  String watchPartyToastResumed(String name) {
    return 'Ο/Η $name συνέχισε';
  }

  @override
  String watchPartyToastSkipped(String name, String time) {
    return 'Ο/Η $name μετέβη στο $time';
  }

  @override
  String watchPartyToastJoined(String name) {
    return 'Ο/Η $name μπήκε';
  }

  @override
  String watchPartyToastLeft(String name) {
    return 'Ο/Η $name αποχώρησε';
  }

  @override
  String watchPartyToastSwitched(String name, String title) {
    return 'Ο/Η $name άλλαξε σε «$title»';
  }

  @override
  String get watchPartyToastYouAreHost => 'Είστε πλέον οικοδεσπότης';

  @override
  String watchPartyToastNewHost(String name) {
    return 'Νέος οικοδεσπότης: $name';
  }

  @override
  String get watchPartyToastEveryoneControls =>
      'Πλέον όλοι μπορούν να ελέγχουν την αναπαραγωγή';

  @override
  String get watchPartyToastHostControls =>
      'Πλέον μόνο ο οικοδεσπότης ελέγχει την αναπαραγωγή';

  @override
  String get watchPartyOnlyHostControls =>
      'Μόνο ο οικοδεσπότης μπορεί να ελέγχει την αναπαραγωγή.';

  @override
  String get watchPartyToastReconnecting =>
      'Επανασύνδεση στην κοινή προβολή...';

  @override
  String get watchPartyToastReconnected => 'Ξανά στο πάρτι';

  @override
  String watchPartyToastEnded(String name) {
    return '$name τερμάτισε την ομαδική προβολή';
  }

  @override
  String get watchPartyChat => 'Συνομιλία';

  @override
  String get watchPartySendToParty => 'Αποστολή στην κοινή προβολή';

  @override
  String get watchPartyBackToClose => '«Πίσω» για κλείσιμο';

  @override
  String get watchPartyType => 'Τύπος';

  @override
  String get watchPartyReplyHaha => 'Χαχα';

  @override
  String get watchPartyReplyNoWay => 'Αποκλείεται';

  @override
  String get watchPartyReplyPausePlease => 'Παύση, παρακαλώ';

  @override
  String get watchPartyReplyBrb => 'Επιστρέφω σε λίγο';

  @override
  String get watchPartyReplyAgain => 'Ξανά!';

  @override
  String get watchPartyReactionLove => 'Αγάπη';

  @override
  String get watchPartyReactionHaha => 'Χαχα';

  @override
  String get watchPartyReactionWow => 'Ουάου';

  @override
  String get watchPartyReactionSad => 'Λύπη';

  @override
  String get watchPartyReactionFire => 'Φωτιά';

  @override
  String get watchPartyReactionPopcorn => 'Ποπ κορν';

  @override
  String get watchPartyMakeHost => 'Ορισμός ως διοργανωτή';

  @override
  String get watchPartyEveryoneControls =>
      'Όλοι μπορούν να ελέγχουν την αναπαραγωγή';

  @override
  String get watchPartyEveryoneControlsHint =>
      'Οποιοσδήποτε μπορεί να κάνει αναπαραγωγή, παύση και παράλειψη';

  @override
  String get watchPartyRoomPin => 'PIN δωματίου';

  @override
  String get watchPartyRoomPinHint => 'Απαίτηση PIN πριν από τη συμμετοχή';

  @override
  String get watchPartyPinDigits => '4 έως 8 ψηφία';

  @override
  String get watchPartyLeave => 'Αποχώρηση';

  @override
  String watchPartyLeaveHandsOver(String name) {
    return 'Αποχώρηση · Αναλαμβάνει: $name';
  }

  @override
  String watchPartyStartedBy(String name) {
    return 'Ο/Η $name ξεκίνησε μια ομαδική προβολή';
  }

  @override
  String watchPartyInLobbyCount(String title, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$title · $count στον χώρο αναμονής',
      one: '$title · $count στον χώρο αναμονής',
    );
    return '$_temp0';
  }

  @override
  String get watchPartyFirstOnHome =>
      'Εμφανίζεται πρώτο στις Ομαδικές προβολές στην Αρχική';

  @override
  String watchPartyAddServerQuestion(String address) {
    return 'Αυτή η πρόσκληση αφορά έναν διακομιστή που δεν έχετε προσθέσει ακόμη ($address). Προσθέστε τον και συνδεθείτε για να συμμετάσχετε.';
  }

  @override
  String get disk => 'Δίσκος';

  @override
  String get openInBrowser => 'Άνοιγμα στο πρόγραμμα περιήγησης';

  @override
  String get achievementBadges => 'Σήματα επιτευγμάτων';

  @override
  String get achievementBadgesSubtitle =>
      'Σήματα, κατατάξεις και αποστολές που κερδίζετε από όσα παρακολουθείτε';

  @override
  String get achievementsBadges => 'Σήματα';

  @override
  String achievementsBadgeCount(int unlocked, int total) {
    return '$unlocked από $total σήματα';
  }

  @override
  String get achievementsUnlockToasts => 'Ειδοποιήσεις ξεκλειδώματος';

  @override
  String get achievementsUnlockToastsSubtitle =>
      'Εμφάνιση ειδοποίησης όταν ξεκλειδώνετε ένα σήμα';

  @override
  String get achievementsUnlockedNotification => 'Ξεκλειδώθηκε επίτευγμα';

  @override
  String achievementsUnlockedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count επιτεύγματα ξεκλειδώθηκαν',
      one: '$count επίτευγμα ξεκλειδώθηκε',
    );
    return '$_temp0';
  }

  @override
  String achievementsUnlockedMore(int count) {
    return '+$count περισσότερα';
  }

  @override
  String get achievementsQuests => 'Αποστολές';

  @override
  String achievementsQuestCount(int count) {
    return '$count ολοκληρώθηκαν';
  }

  @override
  String get achievementsLeaderboard => 'Πίνακας κατάταξης';

  @override
  String get achievementsLeaderboardSubtitle =>
      'Πώς συγκρίνεστε με άλλους χρήστες σε αυτόν τον διακομιστή';

  @override
  String get achievementsRecap => 'Ανασκόπηση';

  @override
  String get achievementsRecapSubtitle => 'Τι παρακολουθήσατε πρόσφατα';

  @override
  String get achievementsLibraryCompletion => 'Ολοκλήρωση βιβλιοθήκης';

  @override
  String achievementsLibraryCount(int count) {
    return '$count βιβλιοθήκες';
  }

  @override
  String achievementsScore(int score) {
    return '$score πόντοι';
  }

  @override
  String get achievementsScoreLabel => 'Σκορ';

  @override
  String get achievementsTopRank => 'Φτάσατε στην κορυφαία κατάταξη';

  @override
  String achievementsPointsToNextRank(int points, String tier) {
    return '$points πόντοι για το επίπεδο $tier';
  }

  @override
  String achievementsCurrentStreak(int days) {
    return 'Σερί $days ημερών';
  }

  @override
  String achievementsBestStreak(int days) {
    return 'Καλύτερο: $days ημέρες';
  }

  @override
  String get achievementsShowcase => 'Βιτρίνα';

  @override
  String get achievementsUnlocked => 'Ξεκλειδωμένα';

  @override
  String get achievementsLocked => 'Κλειδωμένα';

  @override
  String get achievementsNothingHere => 'Δεν υπάρχει τίποτα εδώ ακόμα.';

  @override
  String get achievementsHiddenBadge => 'Κρυφό επίτευγμα';

  @override
  String achievementsUnlockedOn(String date) {
    return 'Ξεκλειδώθηκε: $date';
  }

  @override
  String achievementsPoints(int points) {
    return '$points πόντοι';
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
  String get achievementsRerollDaily => 'Νέα κλήρωση ημερήσιων αποστολών';

  @override
  String get achievementsRerollWeekly => 'Νέα κλήρωση εβδομαδιαίων αποστολών';

  @override
  String get achievementsRerollOffer =>
      'Αντικαταστήστε αυτό το σετ με ένα άλλο';

  @override
  String get achievementsRerollSpentDaily =>
      'Χρησιμοποιήθηκε σήμερα, επανέρχεται τα μεσάνυχτα UTC';

  @override
  String get achievementsRerollSpentWeekly =>
      'Χρησιμοποιήθηκε αυτή την εβδομάδα, επανέρχεται τη Δευτέρα UTC';

  @override
  String get achievementsRerollConfirm => 'Νέα κλήρωση αυτών των αποστολών;';

  @override
  String get achievementsRerollConfirmBody =>
      'Δικαιούστε μία ημερήσια και μία εβδομαδιαία αλλαγή και αυτή η ενέργεια θα τη χρησιμοποιήσει.';

  @override
  String get achievementsRerollFailed =>
      'Δεν ήταν δυνατή η ανανέωση αυτών των αποστολών.';

  @override
  String get achievementsSuggested => 'Προτεινόμενα για παρακολούθηση';

  @override
  String get achievementsNoSuggestions =>
      'Δεν υπάρχουν προτάσεις για αυτό το σήμα.';

  @override
  String get achievementsProgressLabel => 'Πρόοδος';

  @override
  String get achievementsLoadout => 'Εξοπλισμός';

  @override
  String get achievementsLoadoutSubtitle =>
      'Διαθέσιμο σκορ και οι ενισχύσεις σας';

  @override
  String get achievementsAppearance => 'Εμφάνιση';

  @override
  String get achievementsAppearanceSubtitle =>
      'Το άβαταρ και ο τίτλος στο προφίλ σας';

  @override
  String get achievementsAvatars => 'Άβαταρ';

  @override
  String get achievementsTitles => 'Τίτλοι';

  @override
  String get achievementsEquipped => 'Σε χρήση';

  @override
  String get achievementsOwned => 'Σε κατοχή';

  @override
  String achievementsEarnedAt(int score) {
    return 'Αποκτάται με συνολική βαθμολογία $score';
  }

  @override
  String get achievementsAppearanceEmpty =>
      'Αυτός ο διακομιστής δεν διαθέτει άβαταρ ή τίτλους για χρήση.';

  @override
  String get achievementsAppearanceFailed =>
      'Δεν ήταν δυνατή η αλλαγή της εμφάνισης του προφίλ.';

  @override
  String get achievementsPowerUps => 'Ενισχυτικά';

  @override
  String get achievementsStats => 'Στατιστικά';

  @override
  String get achievementsStatsSubtitle =>
      'Τα ρεκόρ σας και η κατάσταση του διακομιστή';

  @override
  String get achievementsStatsWatched => 'Παρακολουθημένα';

  @override
  String get achievementsStatsBests => 'Ρεκόρ';

  @override
  String get achievementsStatsHabits => 'Συνήθειες';

  @override
  String get achievementsStatsVariety => 'Ποικιλία';

  @override
  String get achievementsStatsServer => 'Αυτός ο διακομιστής';

  @override
  String get achievementsStatsClock => 'Πότε παρακολουθείτε';

  @override
  String get achievementsStatItems => 'Προβληθέντα στοιχεία';

  @override
  String get achievementsStatMovies => 'Ταινίες που παρακολουθήσατε';

  @override
  String get achievementsStatSeries => 'Ολοκληρωμένες σειρές';

  @override
  String get achievementsStatHours => 'Ώρες παρακολούθησης';

  @override
  String get achievementsStatDays => 'Ημέρες παρακολούθησης';

  @override
  String get achievementsStatRewatches => 'Επαναπροβολές';

  @override
  String get achievementsStatBestWatchStreak => 'Καλύτερο σερί παρακολούθησης';

  @override
  String get achievementsStatBestLoginStreak => 'Καλύτερο σερί συνδέσεων';

  @override
  String get achievementsStatMostEpisodes =>
      'Περισσότερα επεισόδια σε μία ημέρα';

  @override
  String get achievementsStatMostMovies => 'Περισσότερες ταινίες σε μία ημέρα';

  @override
  String get achievementsStatLongestItem => 'Μεγαλύτερο μεμονωμένο στοιχείο';

  @override
  String get achievementsStatBestCombo => 'Καλύτερος συνδυασμός';

  @override
  String get achievementsStatLateNight => 'Νυχτερινές προβολές';

  @override
  String get achievementsStatEarlyMorning => 'Πολύ πρωινές προβολές';

  @override
  String get achievementsStatWeekend => 'Προβολές Σαββατοκύριακου';

  @override
  String get achievementsStatDaysSignedIn => 'Ημέρες σύνδεσης';

  @override
  String get achievementsStatLibraries => 'Βιβλιοθήκες που επισκεφθήκατε';

  @override
  String get achievementsStatGenres => 'Είδη που προβλήθηκαν';

  @override
  String get achievementsStatDecades => 'Δεκαετίες που παρακολουθήσατε';

  @override
  String get achievementsStatCountries => 'Χώρες που παρακολουθήσατε';

  @override
  String get achievementsStatLanguages => 'Γλώσσες παρακολούθησης';

  @override
  String get achievementsStatUsers => 'Χρήστες';

  @override
  String get achievementsStatBadgesUnlocked => 'Ξεκλειδωμένα σήματα';

  @override
  String get achievementsStatScoreEarned => 'Κερδισμένο σκορ';

  @override
  String get achievementsStatCommonBadge => 'Συχνότερο σήμα';

  @override
  String get achievementsActivity => 'Δραστηριότητα';

  @override
  String get achievementsActivitySubtitle =>
      'Τι ξεκλείδωσε πρόσφατα ο διακομιστής';

  @override
  String achievementsActivityUnlocked(String user, String badge) {
    return '$user ξεκλείδωσε το σήμα «$badge»';
  }

  @override
  String get achievementsShop => 'Κατάστημα';

  @override
  String get achievementsShopSubtitle =>
      'Ξοδέψτε πόντους για περισσότερες ενισχύσεις';

  @override
  String achievementsShopPack(String name, int count) {
    return '$name ×$count';
  }

  @override
  String get achievementsShopEmpty =>
      'Δεν υπάρχει τίποτα προς πώληση αυτή τη στιγμή.';

  @override
  String get achievementsBuyConfirm => 'Θέλετε να το αγοράσετε;';

  @override
  String get achievementsBuyConfirmBody =>
      'Αφαιρείται απευθείας από το υπόλοιπο των πόντων σας.';

  @override
  String get achievementsBuyFailed => 'Δεν ήταν δυνατή η αγορά.';

  @override
  String get achievementsScoreBank => 'Διαθέσιμο σκορ';

  @override
  String get achievementsBoost => 'Ενίσχυση XP';

  @override
  String get achievementsBoostBody =>
      'Διπλασιάζει τη βαθμολογία για μία ώρα. Αν το χρησιμοποιήσετε ξανά, η ώρα ξεκινά από την αρχή.';

  @override
  String get achievementsDoubleCredit => 'Διπλή καταμέτρηση';

  @override
  String get achievementsDoubleCreditBody =>
      'Ό,τι ολοκληρώσετε στη συνέχεια μετράει διπλά για τα σήματα.';

  @override
  String get achievementsStreakFreeze => 'Πάγωμα σερί';

  @override
  String get achievementsStreakFreezeBody =>
      'Καλύπτει μία χαμένη ημέρα. Μπορείτε να αποθηκεύσετε μόνο ένα.';

  @override
  String achievementsPowerUpHeld(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Έχετε $count',
      one: 'Έχετε 1',
      zero: 'Δεν έχετε κανένα',
    );
    return '$_temp0';
  }

  @override
  String get achievementsPowerUpActive => 'Ενεργό τώρα';

  @override
  String get achievementsUsePowerUp => 'Χρήση αυτής της ενίσχυσης;';

  @override
  String get achievementsUsePowerUpBody => 'Καταναλώνεται μόλις επιβεβαιώσετε.';

  @override
  String get achievementsPowerUpFailed =>
      'Δεν ήταν δυνατή η χρήση αυτής της ενίσχυσης.';

  @override
  String get achievementsHours => 'Ώρες';

  @override
  String get achievementsStreak => 'Σερί';

  @override
  String get achievementsPeriodWeek => 'Εβδομάδα';

  @override
  String get achievementsPeriodMonth => 'Μήνας';

  @override
  String get achievementsPeriodYear => 'Έτος';

  @override
  String achievementsDaysWatched(int count) {
    return '$count ημέρες παρακολούθησης';
  }

  @override
  String achievementsBadgesEarned(int count) {
    return '$count σήματα αποκτήθηκαν';
  }

  @override
  String get achievementsTopDirectors => 'Κορυφαίοι σκηνοθέτες';

  @override
  String get achievementsTopActors => 'Κορυφαίοι ηθοποιοί';

  @override
  String get achievementsLoadFailed =>
      'Δεν ήταν δυνατή η φόρτωση των επιτευγμάτων σας.';

  @override
  String get friends => 'Φίλοι';

  @override
  String get friendsSubtitle =>
      'Δείτε ποιοι είναι συνδεδεμένοι και συνομιλήστε με άτομα σε αυτόν τον διακομιστή';

  @override
  String get friendsShowButton => 'Εμφάνιση κουμπιού φίλων';

  @override
  String get friendsShowButtonSubtitle =>
      'Φίλοι και συνομιλία από το πρόσθετο Achievement Badges';

  @override
  String get friendsMessages => 'Μηνύματα';

  @override
  String friendsUnreadCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count μη αναγνωσμένα μηνύματα',
      one: '1 μη αναγνωσμένο μήνυμα',
      zero: 'Κανένα μη αναγνωσμένο μήνυμα',
    );
    return '$_temp0';
  }

  @override
  String get friendsRequests => 'Αιτήματα φιλίας';

  @override
  String friendsRequestCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count σας περιμένουν',
      one: '1 σας περιμένει',
      zero: 'Κανένα σε αναμονή',
    );
    return '$_temp0';
  }

  @override
  String get friendsAdd => 'Προσθήκη φίλων';

  @override
  String get friendsAddSubtitle => 'Βρείτε άτομα σε αυτόν τον διακομιστή';

  @override
  String get friendsPrivacy => 'Απόρρητο';

  @override
  String get friendsPrivacySubtitle => 'Τι μπορούν να βλέπουν οι φίλοι σας';

  @override
  String get friendsOnline => 'Σε σύνδεση';

  @override
  String get friendsOffline => 'Εκτός σύνδεσης';

  @override
  String get friendsNone =>
      'Δεν έχετε φίλους ακόμα. Προσθέστε άτομα από αυτόν τον διακομιστή για να τα δείτε εδώ.';

  @override
  String friendsWatching(String title) {
    return 'Παρακολουθεί: «$title»';
  }

  @override
  String friendsLastWatched(String title) {
    return 'Παρακολούθησε τελευταία $title';
  }

  @override
  String friendsLastSeen(String time) {
    return 'Τελευταία εμφάνιση $time';
  }

  @override
  String get friendsLoadFailed =>
      'Δεν ήταν δυνατή η φόρτωση. Ελέγξτε τη σύνδεσή σας και δοκιμάστε ξανά.';

  @override
  String get friendsActionFailed =>
      'Κάτι δεν πήγε καλά. Δοκιμάστε ξανά σε λίγο.';

  @override
  String get friendsIncoming => 'Σας περιμένουν';

  @override
  String get friendsOutgoing => 'Απεσταλμένα από εσάς';

  @override
  String get friendsNoRequests => 'Δεν υπάρχουν αιτήματα φιλίας.';

  @override
  String get friendsAccept => 'Αποδοχή';

  @override
  String get friendsDecline => 'Πτώση';

  @override
  String get friendsCancelRequest => 'Ακύρωση αιτήματος';

  @override
  String friendsRequestFrom(String name) {
    return 'Ο χρήστης $name θέλει να γίνετε φίλοι';
  }

  @override
  String friendsCancelRequestBody(String name) {
    return 'Θέλετε να ανακαλέσετε το αίτημα που στείλατε στον χρήστη $name;';
  }

  @override
  String get friendsSearchHint => 'Αναζήτηση ανθρώπων';

  @override
  String get friendsNoMatches => 'Δεν βρέθηκε κανείς με αυτό το όνομα.';

  @override
  String friendsRequestSent(String name) {
    return 'Το αίτημα στάλθηκε στον χρήστη $name';
  }

  @override
  String get friendsSendRequest => 'Προσθήκη στους φίλους';

  @override
  String get friendsSendMessage => 'Αποστολή μηνύματος';

  @override
  String friendsOpenItem(String title) {
    return 'Άνοιγμα «$title»';
  }

  @override
  String get friendsRemove => 'Αφαίρεση φίλου';

  @override
  String friendsRemoveBody(String name) {
    return 'Θέλετε να αφαιρέσετε τον χρήστη $name από τους φίλους σας; Μπορείτε να τον προσθέσετε ξανά αργότερα.';
  }

  @override
  String get friendsBlock => 'Αποκλεισμός';

  @override
  String get friendsUnblock => 'Άρση αποκλεισμού';

  @override
  String friendsBlockBody(String name) {
    return 'Αποκλεισμός του χρήστη $name; Κανείς από τους δύο σας δεν θα μπορεί να στείλει απευθείας μήνυμα στον άλλον. Οι κοινές ομαδικές συνομιλίες παραμένουν ανοιχτές.';
  }

  @override
  String friendsUnblockBody(String name) {
    return 'Να αρθεί ο αποκλεισμός του χρήστη $name;';
  }

  @override
  String get friendsBlocked => 'Αποκλεισμένοι χρήστες';

  @override
  String friendsProfileHidden(String name) {
    return 'Ο χρήστης $name έχει ιδιωτικό προφίλ.';
  }

  @override
  String get friendsAppearOffline => 'Εμφάνιση εκτός σύνδεσης';

  @override
  String get friendsAppearOfflineSubtitle =>
      'Οι φίλοι σας σάς βλέπουν πάντα εκτός σύνδεσης';

  @override
  String get friendsHideNowPlaying => 'Απόκρυψη όσων παρακολουθώ';

  @override
  String get friendsHideNowPlayingSubtitle =>
      'Οι φίλοι σας σάς βλέπουν ακόμα σε σύνδεση, αλλά όχι τι αναπαράγεται';

  @override
  String get friendsHideLastWatched => 'Απόκρυψη τελευταίας προβολής';

  @override
  String get friendsHideLastWatchedSubtitle =>
      'Οι φίλοι σας δεν θα βλέπουν τι παρακολουθήσατε τελευταία όσο είστε εκτός σύνδεσης';

  @override
  String get friendsMessageNotifications => 'Ειδοποιήσεις μηνυμάτων';

  @override
  String get friendsMessageNotificationsSubtitle =>
      'Εμφάνιση μπάνερ όταν σας στέλνει μήνυμα ένας φίλος';

  @override
  String get friendsMuteDuringPlayback => 'Σίγαση κατά την αναπαραγωγή';

  @override
  String get friendsMuteDuringPlaybackSubtitle =>
      'Χωρίς μπάνερ μηνυμάτων κατά την αναπαραγωγή βίντεο ή παιχνιδιού';

  @override
  String get friendsSaveFailed =>
      'Δεν ήταν δυνατή η αποθήκευση των ρυθμίσεών σας.';

  @override
  String get chatNew => 'Νέο μήνυμα';

  @override
  String get chatNewSubtitle => 'Έναρξη συνομιλίας με φίλο';

  @override
  String get chatNewGroup => 'Νέα ομάδα';

  @override
  String get chatNewGroupSubtitle => 'Συνομιλήστε με πολλούς φίλους ταυτόχρονα';

  @override
  String get chatNone => 'Δεν υπάρχουν μηνύματα ακόμα.';

  @override
  String get chatYou => 'Εσείς';

  @override
  String chatYouSaid(String text) {
    return 'Εσείς: $text';
  }

  @override
  String get chatPhoto => 'Φωτογραφία';

  @override
  String get chatEmoji => 'Emoji';

  @override
  String get chatEmojiSearch => 'Αναζήτηση emoji';

  @override
  String get chatNoRecentEmoji => 'Δεν υπάρχουν πρόσφατα emoji';

  @override
  String get chatViewPhoto => 'Προβολή φωτογραφίας';

  @override
  String get chatHint => 'Γράψτε ένα μήνυμα';

  @override
  String get chatAttach => 'Αποστολή φωτογραφίας';

  @override
  String get chatEdited => 'επεξεργάστηκε';

  @override
  String get chatSeen => 'Διαβάστηκε';

  @override
  String get chatSent => 'Απεστάλη';

  @override
  String get chatEditing => 'Επεξεργασία μηνύματος';

  @override
  String get chatMessageOptions => 'Επιλογές μηνύματος';

  @override
  String get chatDeleteBody => 'Να διαγραφεί αυτό το μήνυμα για όλους;';

  @override
  String get chatClear => 'Εκκαθάριση συνομιλίας';

  @override
  String get chatClearBody =>
      'Να διαγραφούν όλα τα μηνύματα αυτής της συνομιλίας για όλους τους συμμετέχοντες;';

  @override
  String get chatGroupInfo => 'Πληροφορίες ομάδας';

  @override
  String get chatGroupName => 'Όνομα ομάδας';

  @override
  String chatMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count μέλη',
      one: '1 μέλος',
    );
    return '$_temp0';
  }

  @override
  String get chatOwner => 'Κάτοχος';

  @override
  String get chatAdmin => 'Διαχειρ';

  @override
  String get chatMakeAdmin => 'Ορισμός ως διαχειριστή';

  @override
  String get chatRemoveAdmin => 'Αφαίρεση ρόλου διαχειριστή';

  @override
  String get chatRemoveMember => 'Αφαίρεση από την ομάδα';

  @override
  String get chatAddMember => 'Προσθήκη ατόμων';

  @override
  String get chatNobodyToAdd => 'Δεν έμεινε κανείς για προσθήκη.';

  @override
  String get chatLeave => 'Αποχώρηση από την ομάδα';

  @override
  String get chatLeaveBody =>
      'Θέλετε να αποχωρήσετε από αυτήν την ομάδα; Κάποιος θα πρέπει να σας προσθέσει ξανά για να επιστρέψετε.';

  @override
  String get chatCreate => 'Δημιουργία ομάδας';

  @override
  String get chatPickMembers => 'Επιλέξτε τουλάχιστον δύο φίλους';

  @override
  String chatNewMessageFrom(String name) {
    return 'Νέο μήνυμα από $name';
  }

  @override
  String get chatImageTooLarge => 'Αυτή η εικόνα ξεπερνά τα 8 MB.';

  @override
  String get chatImageUnsupported =>
      'Μπορούν να σταλούν μόνο εικόνες PNG, JPEG, GIF και WebP.';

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
  String get analyticsLibraryShare => 'Ποσοστό στοιχείων ανά βιβλιοθήκη';

  @override
  String get analyticsTopRating => 'Συχνότερη βαθμολογία';

  @override
  String get analyticsTypicalRuntime => 'Τυπική διάρκεια';

  @override
  String analyticsShareOfItems(String percent) {
    return '$percent% των στοιχείων';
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
  String get audiobookFullTimeline => 'Πλήρες χρονολόγιο';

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
    return 'Ημερομηνία προσθήκης: $date';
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
    return 'Ο κωδικοποιητής ήχου ($codec) δεν υποστηρίζεται άμεσα.';
  }

  @override
  String transcodeAudioCodecHintPassthrough(String codec) {
    return 'Συμβουλή: Αν ο δέκτης ήχου ή το soundbar σας υποστηρίζει $codec, ενεργοποιήστε τη διέλευση ήχου στις ρυθμίσεις ήχου.';
  }

  @override
  String transcodeAudioChannelsExceeded(int channels) {
    return 'Ο αριθμός καναλιών ήχου (${channels}ch) υπερβαίνει το όριο του προγράμματος αναπαραγωγής.';
  }

  @override
  String get transcodeAudioChannelsHint =>
      'Συμβουλή: Προσαρμόστε τα «Μέγιστα κανάλια ήχου» ή τη μίξη πολυκαναλικού ήχου στις ρυθμίσεις ήχου.';

  @override
  String get transcodeSubtitleBurnInAssDisabled =>
      'Οι υπότιτλοι ASS/SSA απαιτούν μετακωδικοποίηση, επειδή η άμεση αναπαραγωγή είναι απενεργοποιημένη.';

  @override
  String get transcodeSubtitleBurnInAssHint =>
      'Συμβουλή: Ενεργοποιήστε την επιλογή «Άμεση αναπαραγωγή ASS/SSA» στις ρυθμίσεις αναπαραγωγής για άμεση αναπαραγωγή χωρίς μετακωδικοποίηση.';

  @override
  String get transcodeSubtitleBurnInPgsDisabled =>
      'Οι υπότιτλοι PGS απαιτούν μετακωδικοποίηση επειδή η άμεση αναπαραγωγή είναι απενεργοποιημένη.';

  @override
  String get transcodeSubtitleBurnInPgsHint =>
      'Συμβουλή: Ενεργοποιήστε την επιλογή «Άμεση αναπαραγωγή PGS» στις ρυθμίσεις αναπαραγωγής για άμεση αναπαραγωγή χωρίς μετακωδικοποίηση.';

  @override
  String transcodeSubtitleNotSupportedWithCodec(String codec) {
    return 'Η μορφή υποτίτλων ($codec) δεν υποστηρίζεται άμεσα και πρέπει να ενσωματωθεί στην εικόνα.';
  }

  @override
  String transcodeBitrateExceededWithValues(
    String fileBitrate,
    String maxBitrate,
  ) {
    return 'Ο ρυθμός bit του αρχείου ($fileBitrate) υπερβαίνει το καθορισμένο όριο ροής ($maxBitrate).';
  }

  @override
  String transcodeServerBitrateExceededWithValues(
    String fileBitrate,
    String maxBitrate,
  ) {
    return 'Ο ρυθμός bit του αρχείου ($fileBitrate) υπερβαίνει το όριο ροής που έχει οριστεί στον διακομιστή ($maxBitrate).';
  }

  @override
  String get transcodeBitrateHint =>
      'Συμβουλή: Αυξήστε τον «Μέγιστο ρυθμό bit ροής» στις ρυθμίσεις αναπαραγωγής για να επιτραπεί η άμεση ροή.';

  @override
  String get transcodeResolutionHint =>
      'Συμβουλή: Αυξήστε τη «Μέγιστη ανάλυση» στις ρυθμίσεις αναπαραγωγής για να επιτραπεί η άμεση ροή.';

  @override
  String get transcodeVideoRangeNotSupported =>
      'Το δυναμικό εύρος βίντεο (π.χ. Dolby Vision / HDR) δεν υποστηρίζεται από αυτή την οθόνη.';

  @override
  String get transcodeDolbyVisionProfile7ElDisabled =>
      'Η άμεση αναπαραγωγή του επιπέδου βελτίωσης Dolby Vision Profile 7 είναι απενεργοποιημένη.';

  @override
  String get transcodeDolbyVisionProfile7ElHint =>
      'Συμβουλή: Ενεργοποιήστε την επιλογή «Άμεση αναπαραγωγή Dolby Vision Profile 7» στις ρυθμίσεις αναπαραγωγής αν την υποστηρίζει η οθόνη σας.';

  @override
  String get transcodeDolbyVisionFallbackPreferenceTranscode =>
      'Προτιμάται η μετακωδικοποίηση ως εναλλακτική για το Dolby Vision βάσει των ρυθμίσεων χρήστη.';

  @override
  String get transcodeDolbyVisionFallbackHint =>
      'Συμβουλή: Ορίστε την «Εναλλακτική λειτουργία Dolby Vision» σε «Αναπαραγωγή ως HDR10» στις ρυθμίσεις αναπαραγωγής για να αποφύγετε τη μετακωδικοποίηση.';

  @override
  String get transcodeDisplayReportsNoHdr =>
      'Η συνδεδεμένη οθόνη δεν αναφέρει υποστήριξη για HDR ή Dolby Vision.';

  @override
  String get transcodeDisplayLacksHdr10ForFallback =>
      'Η συνδεδεμένη οθόνη δεν διαθέτει υποστήριξη HDR10, η οποία απαιτείται ως εναλλακτική για το Dolby Vision.';

  @override
  String get transcodeAudioSampleRateNotSupported =>
      'Ο ρυθμός δειγματοληψίας ήχου δεν υποστηρίζεται.';

  @override
  String get transcodeAudioBitDepthNotSupported =>
      'Το βάθος bit του ήχου δεν υποστηρίζεται.';

  @override
  String get transcodeRefFramesNotSupported =>
      'Τα καρέ αναφοράς βίντεο υπερβαίνουν τα όρια του προγράμματος αναπαραγωγής.';

  @override
  String get transcodeAnamorphicVideoNotSupported =>
      'Το αναμορφικό βίντεο δεν υποστηρίζεται.';

  @override
  String get transcodeInterlacedVideoNotSupported =>
      'Το πεπλεγμένο βίντεο (interlaced) δεν υποστηρίζεται.';

  @override
  String get transcodeSecondaryAudioNotSupported =>
      'Η δευτερεύουσα ροή ήχου απαιτεί μετακωδικοποίηση.';

  @override
  String get transcodeDirectPlayError =>
      'Η άμεση αναπαραγωγή δεν υποστηρίζεται για αυτή τη μορφή πολυμέσων.';

  @override
  String get sortServerOrder => 'Σειρά διακομιστή';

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
    return 'Ταξινόμηση: $option';
  }

  @override
  String get playlistSortOptions => 'Επιλογές ταξινόμησης λίστας αναπαραγωγής';

  @override
  String playlistSortPill(String sort) {
    return 'Ταξινόμηση: $sort';
  }

  @override
  String playlistFilterPill(String filter) {
    return 'Φίλτρο: $filter';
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
  String get grouping => 'Ομαδοποίηση';

  @override
  String get groupByType => 'Ομαδοποίηση κατά τύπο';

  @override
  String get playlistTypes => 'Τύποι λιστών αναπαραγωγής';

  @override
  String get playlistTypeVideo => 'Βίντεο';

  @override
  String get playlistTypeMusicVideo => 'Μουσικό βίντεο';

  @override
  String get playlistTypeAudio => 'Ήχος (Μουσική)';

  @override
  String get playlistTypeAudiobook => 'Ηχητικό βιβλίο';

  @override
  String get playlistTypeBook => 'Βιβλίο';

  @override
  String get playlistTypePhoto => 'Φωτογραφία';

  @override
  String get playlistTypeMixed => 'Μεικτό';

  @override
  String get videoPlaylistsSection => 'Λίστες αναπαραγωγής βίντεο';

  @override
  String get musicVideoPlaylistsSection =>
      'Λίστες αναπαραγωγής μουσικών βίντεο';

  @override
  String get audioPlaylistsSection => 'Λίστες αναπαραγωγής ήχου';

  @override
  String get audiobookPlaylistsSection =>
      'Λίστες αναπαραγωγής ηχητικών βιβλίων';

  @override
  String get bookPlaylistsSection => 'Λίστες αναπαραγωγής βιβλίων';

  @override
  String get photoPlaylistsSection => 'Λίστες αναπαραγωγής φωτογραφιών';

  @override
  String get mixedPlaylistsSection => 'Μικτές λίστες αναπαραγωγής';

  @override
  String get currentTime => 'Τρέχουσα ώρα';

  @override
  String get playbackTimeDisplay => 'Χρόνος γραμμής προόδου';

  @override
  String get settingsPlaybackTimeDisplayDescription =>
      'Επιλέξτε ποιες ενδείξεις χρόνου εμφανίζονται γύρω από τη γραμμή προόδου αναπαραγωγής.';

  @override
  String get playbackTimeTotal => 'Συνολική διάρκεια';

  @override
  String get playbackTimeRemaining => 'Υπολειπόμενος χρόνος';

  @override
  String get playbackTimeEndsAt => 'Λήξη στις';

  @override
  String get playbackTimeElapsed => 'Χρόνος που έχει παρέλθει';

  @override
  String get playbackTimeVideoSection => 'Πρόγραμμα αναπαραγωγής βίντεο';

  @override
  String get playbackTimeMusicSection => 'Αναπαραγωγή μουσικής';

  @override
  String get playbackTimeSlotDescription =>
      'Επιλέξτε τι εμφανίζεται εδώ ή αποκρύψτε το.';

  @override
  String get playbackTimeAboveBarLeft => 'Πάνω από τη γραμμή, αριστερά';

  @override
  String get playbackTimeAboveBarCenter => 'Πάνω από τη γραμμή, κέντρο';

  @override
  String get playbackTimeAboveBarRight => 'Πάνω από τη γραμμή, δεξιά';

  @override
  String get playbackTimeBelowBarLeft => 'Κάτω από τη γραμμή, αριστερά';

  @override
  String get playbackTimeBelowBarCenter => 'Κάτω από τη γραμμή, κέντρο';

  @override
  String get playbackTimeBelowBarRight => 'Κάτω από τη γραμμή, δεξιά';

  @override
  String get settingsMusicPlaybackTimeDescription =>
      'Επιλέξτε τι εμφανίζεται στη δεξιά πλευρά της γραμμής προόδου μουσικής.';

  @override
  String get groupByTitle => 'Ομαδοποίηση κατά';

  @override
  String get groupByDecade => 'Δεκαετία (έτος)';

  @override
  String get groupByParentalRating => 'Καταλληλότητα';

  @override
  String get groupByStudio => 'Στούντιο';

  @override
  String get showAlphabeticalFilters => 'Εμφάνιση αλφαβήτου';

  @override
  String get libraryFolderView => 'Προβολή φακέλων';

  @override
  String get personalRatingStyle => 'Στιλ προσωπικής βαθμολογίας';

  @override
  String get personalRatingThumbs => 'Μου αρέσει / Δεν μου αρέσει';

  @override
  String get personalRatingStars => '5 αστέρια';

  @override
  String get personalRatingNumeric => 'Αριθμητική βαθμολογία με άριστα το 10';

  @override
  String get personalRatingIntervals => 'Βήμα βαθμολογίας';

  @override
  String get personalRatingIntervalWhole => 'Ακέραιο (1)';

  @override
  String get personalRatingIntervalHalf => 'Μισό (0,5)';

  @override
  String get personalRatingIntervalQuarter => 'Τέταρτο (0,25)';

  @override
  String get rate => 'Βαθμολόγηση';

  @override
  String get like => 'Μου αρέσει';

  @override
  String get dislike => 'Δεν μου αρέσει';

  @override
  String get personalRatingClear => 'Εκκαθάριση βαθμολογίας';

  @override
  String get personalRatingRated => 'Βαθμολογημένο';

  @override
  String get personalRatingMine => 'Η βαθμολογία μου';

  @override
  String get personalRatingSaveFailed =>
      'Δεν ήταν δυνατή η αποθήκευση της βαθμολογίας';

  @override
  String get increase => 'Αύξηση';

  @override
  String get decrease => 'Μείωση';

  @override
  String personalRatingOutOfTen(String rating) {
    return '$rating / 10';
  }

  @override
  String personalRatingOutOfFive(String rating) {
    return '$rating / 5';
  }

  @override
  String get filterInProgress => 'Σε εξέλιξη';

  @override
  String get filterUnreleased => 'Ακυκλοφόρητη';

  @override
  String get filterTrailers => 'Τρέιλερ';

  @override
  String get filterExtras => 'Πρόσθετα';

  @override
  String get filterThemeSongs => 'Τραγούδια θέματος';

  @override
  String get filterThemeVideos => 'Βίντεο θέματος';

  @override
  String get source => 'Πηγή';

  @override
  String get years => 'Έτη';

  @override
  String get audioLanguage => 'Γλώσσα ήχου';

  @override
  String get subtitleLanguage => 'Γλώσσα υποτίτλων';

  @override
  String get clearFilters => 'Εκκαθάριση φίλτρων';

  @override
  String get seerrShortcutsRow => 'Περιήγηση Seerr';

  @override
  String get seerrReleased => 'Κυκλοφορία';

  @override
  String get seerrMinRating => 'Ελάχιστη βαθμολογία';

  @override
  String get seerrMinVotes => 'Ελάχιστες ψήφοι';

  @override
  String get seerrOriginalLanguage => 'Γλώσσα Πρωτότυπου';

  @override
  String get seerrRuntime => 'Χρόνος εκτέλεσης';

  @override
  String get seerrStatusReturning => 'Επιστρέφει';

  @override
  String get seerrStatusPlanned => 'Προγραμματισμένο';

  @override
  String get seerrStatusInProduction => 'Σε παραγωγή';

  @override
  String get seerrStatusCanceled => 'Ακυρώθηκε';

  @override
  String get seerrStatusPilot => 'Πιλοτικό';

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
  String get subtitleHdrSeparate => 'Ξεχωριστό στιλ HDR';

  @override
  String get subtitleHdrSeparateSubtitle =>
      'Το λευκό είναι πολύ πιο φωτεινό σε HDR από ό,τι σε SDR, οπότε ένα πιο απαλό στιλ εδώ αποφεύγει την εκτυφλωτική λάμψη';

  @override
  String get subtitleBold => 'Έντονο κείμενο';

  @override
  String get subtitleStrokeWidth => 'Πάχος περιγράμματος κειμένου';

  @override
  String get subtitleFont => 'Γραμματοσειρά';

  @override
  String get subtitleFontDescription =>
      'Οι γραμματοσειρές λαμβάνονται από το Google Fonts την πρώτη φορά που τις επιλέγετε';

  @override
  String subtitleFontDownloadFailed(String font) {
    return 'Δεν ήταν δυνατή η λήψη της γραμματοσειράς $font';
  }

  @override
  String get subtitleShadow => 'Σκιά κειμένου';

  @override
  String get subtitleShadowIntensity => 'Ένταση σκιάς';

  @override
  String get subtitleShadowOffset => 'Μετατόπιση σκιάς';

  @override
  String get subtitleShadowBlur => 'Θόλωμα σκιάς';

  @override
  String get scrollSensitivity => 'Ευαισθησία κύλισης';

  @override
  String get scrollSensitivitySubtitle =>
      'Απόσταση κύλισης για κάθε βήμα του τροχού του ποντικιού';

  @override
  String get mediaDetailsAndSpoilers => 'Λεπτομέρειες πολυμέσων και spoilers';

  @override
  String get openTrailersExternally => 'Άνοιγμα τρέιλερ σε εξωτερική εφαρμογή';

  @override
  String get openTrailersExternallySubtitle =>
      'Τα τρέιλερ ανοίγουν στην εφαρμογή YouTube ή στο πρόγραμμα περιήγησης αντί για το ενσωματωμένο πρόγραμμα αναπαραγωγής';

  @override
  String get hideDetailsMediaDescription => 'Απόκρυψη περιγραφής πολυμέσων';

  @override
  String get hideDetailsMediaDescriptionSubtitle =>
      'Απόκρυψη της περιγραφής της ταινίας ή του επεισοδίου.';

  @override
  String get toggleMediaDescriptionVisibility =>
      'Εμφάνιση/απόκρυψη περιγραφών πολυμέσων';

  @override
  String get toggleMediaDescriptionVisibilityDescription =>
      'Απόκρυψη περιγραφών πολυμέσων από διάφορες σελίδες λεπτομερειών.';

  @override
  String get mediaDescriptionVisibilityTitle =>
      'Ορατότητα περιγραφών πολυμέσων';

  @override
  String get hideMediaDescriptionMovie => 'Σελίδες ταινιών';

  @override
  String get hideMediaDescriptionMovieSubtitle =>
      'Απόκρυψη περιγραφών στις σελίδες λεπτομερειών ταινιών';

  @override
  String get hideMediaDescriptionShow => 'Σελίδες σειρών';

  @override
  String get hideMediaDescriptionShowSubtitle =>
      'Απόκρυψη περιγραφών στις σελίδες λεπτομερειών σειρών';

  @override
  String get hideMediaDescriptionSeason => 'Σελίδες κύκλων';

  @override
  String get hideMediaDescriptionSeasonSubtitle =>
      'Απόκρυψη περιγραφών στις σελίδες λεπτομερειών κύκλων';

  @override
  String get hideMediaDescriptionEpisode => 'Σελίδες επεισοδίων';

  @override
  String get hideMediaDescriptionEpisodeSubtitle =>
      'Απόκρυψη περιγραφών στις σελίδες λεπτομερειών επεισοδίων, στις λίστες επεισοδίων κύκλου και στο μενού αναπαραγωγής';

  @override
  String get hideMediaDescriptionBoxSet => 'Σελίδες συλλογών';

  @override
  String get hideMediaDescriptionBoxSetSubtitle =>
      'Απόκρυψη περιγραφών στις σελίδες συλλογών και box set';

  @override
  String get detailUseSeriesThumbnails => 'Χρήση μικρογραφιών σειράς';

  @override
  String get detailUseSeriesThumbnailsSubtitle =>
      'Αντικατάσταση όλων των μικρογραφιών στην κλασική σελίδα λεπτομερειών με τη μικρογραφία της σειράς';

  @override
  String get minimalistEpisodeDetails =>
      'Λεπτομέρειες επεισοδίων (Μινιμαλιστικό)';

  @override
  String get minimalistEpisodeDetailsSubtitle =>
      'Εμφάνιση της περιγραφής, της διάρκειας και της προόδου κάθε επεισοδίου στις κάρτες επεισοδίων του στυλ Μινιμαλιστικό.';

  @override
  String get hideHomeMediaDescription => 'Απόκρυψη περιγραφής πολυμέσων';

  @override
  String get hideHomeMediaDescriptionSubtitle =>
      'Απόκρυψη της περιγραφής της ταινίας ή του επεισοδίου.';

  @override
  String get hideHomeWatchProgress => 'Απόκρυψη προόδου παρακολούθησης';

  @override
  String get hideHomeWatchProgressSubtitle =>
      'Κρύβει την μπάρα προόδου στις αφίσες που έχετε αρχίσει να παρακολουθείτε.';

  @override
  String get hideHomeUnwatchedCount => 'Απόκρυψη αριθμού μη προβληθέντων';

  @override
  String get hideHomeUnwatchedCountSubtitle =>
      'Κρύβει το σήμα που δείχνει πόσα επεισόδια απομένουν για παρακολούθηση.';

  @override
  String get continueWatchingAndNextUpHeader =>
      'Συνέχεια παρακολούθησης και Επόμενα';

  @override
  String get setupSkip => 'Παράλειψη ρύθμισης';

  @override
  String get setupNavbarQuestion => 'Πού θέλετε να βρίσκεται η πλοήγηση;';

  @override
  String get setupMediaBarQuestion =>
      'Πώς θέλετε να εμφανίζεται το επάνω μέρος της αρχικής σας οθόνης;';

  @override
  String get setupHomeRowsQuestion =>
      'Πώς θέλετε να εμφανίζονται οι γραμμές σας;';

  @override
  String get setupDetailQuestion =>
      'Πώς θέλετε να εμφανίζεται μια ταινία ή σειρά όταν την ανοίγετε;';

  @override
  String get setupTourQuestion => 'Όλα έτοιμα. Δείτε τι άλλο θα βρείτε εδώ.';

  @override
  String get setupPlaybackLanguages => 'Γλώσσες αναπαραγωγής';

  @override
  String get setupOptional => 'Προαιρετικό';

  @override
  String get setupStyleClassic => 'Κλασικό';

  @override
  String get setupStyleModern => 'Μοντέρνο';

  @override
  String get setupRowsClassicHint =>
      'Συμπαγής. Περισσότερες γραμμές ταυτόχρονα στην οθόνη.';

  @override
  String get setupRowsModernHint => 'Μεγαλύτερες κάρτες με τίτλους από κάτω.';

  @override
  String get setupRowsCarouselHint =>
      'Αφίσες με μεγάλο πλαίσιο λεπτομερειών από κάτω.';

  @override
  String get setupDetailClassicHint =>
      'Όλα στοιχισμένα στο κέντρο σε μία στήλη.';

  @override
  String get setupDetailModernHint =>
      'Κινηματογραφική εμφάνιση, με καρτέλες για ηθοποιούς και πρόσθετα.';

  @override
  String get setupStyleSpotlight => 'Επίκεντρο';

  @override
  String get setupDetailSpotlightHint =>
      'Με έμφαση στην κεντρική εικόνα και αναδυόμενες κάρτες για ηθοποιούς και πρόσθετο υλικό.';

  @override
  String get setupStyleNouveau => 'Nouveau';

  @override
  String get setupDetailNouveauHint =>
      'Πλήρης οθόνη, με τις ενότητες σε κατακόρυφη διάταξη αντί για καρτέλες.';

  @override
  String get setupStyleMinimalist => 'Μινιμαλιστικό';

  @override
  String get setupDetailMinimalistHint =>
      'Εικόνες, ένα κουμπί αναπαραγωγής και τα επεισόδια.';

  @override
  String get setupStyleStage => 'Σκηνή';

  @override
  String get setupDetailStageHint =>
      'Η αφίσα σε πρώτο πλάνο, με το κουμπί αναπαραγωγής από κάτω και τις λεπτομέρειες δίπλα.';

  @override
  String get setupStylePremiere => 'Πρεμιέρα';

  @override
  String get setupDetailPremiereHint =>
      'Ο τίτλος στο κέντρο πάνω σε φόντο πλήρους οθόνης, με όλα τα υπόλοιπα πιο κάτω στη σελίδα.';

  @override
  String get setupStyleQuickLook => 'Γρήγορη προβολή';

  @override
  String get setupDetailQuickLookHint =>
      'Ένα συρόμενο πλαίσιο πάνω από την τρέχουσα οθόνη, με την αναπαραγωγή και τα βασικά στοιχεία, και την πλήρη σελίδα διαθέσιμη με ένα πάτημα.';

  @override
  String get setupStyleFrost => 'Παγωμένο γυαλί';

  @override
  String get setupDetailFrostHint =>
      'Ο τίτλος σε ένα γυάλινο πλαίσιο πάνω από το θολωμένο εικαστικό του, με καρτέλες κάτω από τα κουμπιά.';

  @override
  String get setupStyleMarquee => 'Μαρκίζα';

  @override
  String get setupDetailMarqueeHint =>
      'Φωτιζόμενες καρτέλες πάνω από τον τίτλο, εισιτήριο αναπαραγωγής και κάθε ενότητα της σελίδας στη δική της καρτέλα.';

  @override
  String get marqueeNowShowing => 'Προβάλλεται τώρα';

  @override
  String get marqueeDirectorsWriters => 'Σκηνοθέτες και σεναριογράφοι';

  @override
  String get marqueePartOf => 'Ανήκει σε';

  @override
  String marqueeEpisodeNumber(int episode) {
    return 'Ε$episode';
  }

  @override
  String marqueeEpisodeRange(int first, int last) {
    return 'E$first-$last';
  }

  @override
  String get marqueeDirectPlayYes => 'Άμεση αναπαραγωγή σε αυτήν τη συσκευή';

  @override
  String get marqueeEpisodeDetails => 'Λεπτομέρειες επεισοδίου';

  @override
  String get marqueeOpenSeason => 'Άνοιγμα κύκλου';

  @override
  String get marqueeNowReading => 'Διαβάζεται τώρα';

  @override
  String marqueeSeriesBook(String series, int number) {
    return '$series, βιβλίο $number';
  }

  @override
  String marqueeChapterOf(int number, int count) {
    return 'Κεφάλαιο $number από $count';
  }

  @override
  String get marqueePerson => 'Άτομο';

  @override
  String marqueeInTitles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Σε $count τίτλους',
      one: 'Σε 1 τίτλο',
    );
    return '$_temp0';
  }

  @override
  String get marqueeComingSoon => 'Προσεχώς';

  @override
  String get marqueeNotInLibrary => 'Δεν υπάρχει στη βιβλιοθήκη σας';

  @override
  String marqueeRequestedOn(String date) {
    return 'Ζητήθηκε στις $date';
  }

  @override
  String get marqueeArtist => 'Καλλιτέχνης';

  @override
  String marqueeItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count στοιχεία',
      one: '1 στοιχείο',
    );
    return '$_temp0';
  }

  @override
  String marqueeFilmCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ταινίες',
      one: '1 ταινία',
    );
    return '$_temp0';
  }

  @override
  String marqueeFilmOf(int position, int count) {
    return '$position από $count';
  }

  @override
  String marqueeInLibrary(int count) {
    return '$count στη βιβλιοθήκη σας';
  }

  @override
  String get marqueeDirectPlayNo => 'Μετακωδικοποιείται σε αυτήν τη συσκευή';

  @override
  String get setupNavbarStyleQuestion =>
      'Πώς θέλετε να φαίνεται η κάτω γραμμή;';

  @override
  String get setupTopNavbarStyleQuestion =>
      'Πώς θέλετε να εμφανίζεται η επάνω γραμμή;';

  @override
  String get setupSidebarStyleQuestion =>
      'Πώς θέλετε να εμφανίζεται η πλαϊνή γραμμή;';

  @override
  String get setupNavbarStyleDockHint =>
      'Ένα αιωρούμενο πλαίσιο με ετικέτες κάτω από κάθε καρτέλα.';

  @override
  String get setupNavbarStyleSplitHint =>
      'Η αναζήτηση αποκτά δικό της κουμπί και η γραμμή μικραίνει καθώς κάνετε κύλιση.';

  @override
  String get setupNavbarStyleStripHint =>
      'Γραμμή πλήρους πλάτους κατά μήκος του κάτω άκρου.';

  @override
  String get setupPickALook => 'Επιλέξτε εμφάνιση';

  @override
  String get setupTourMoreHeader => 'Σας περιμένουν κι άλλα στις Ρυθμίσεις';

  @override
  String get setupTourBulletRequests => 'Αιτήματα Seerr';

  @override
  String get setupTourBulletThemes => 'Προσαρμοσμένα θέματα';

  @override
  String get setupTourBulletDownloads => 'Λήψεις εκτός σύνδεσης';

  @override
  String get setupTourBulletMore => 'Και πολλά άλλα';

  @override
  String setupStepOf(int current, int total) {
    return 'Βήμα $current από $total';
  }

  @override
  String get setupCurrent => 'Τρέχον';

  @override
  String get setupMoonbaseTitle => 'Προσθήκη του Moonbase στον διακομιστή σας';

  @override
  String get setupMoonbaseHint =>
      'Δωρεάν πρόσθετο διακομιστή που ξεκλειδώνει περισσότερες δυνατότητες του Moonfin';

  @override
  String get setupMoonbaseIntro =>
      'Το Moonbase είναι δωρεάν και εκτελείται στον διακομιστή σας. Με αυτό, το Moonfin αποκτά:';

  @override
  String get setupMoonbaseAskAdmin =>
      'Μόνο ένας διαχειριστής του διακομιστή μπορεί να το εγκαταστήσει. Στείλτε του αυτόν τον σύνδεσμο.';

  @override
  String get setupMoonbaseManualSteps =>
      'Η εγκατάσταση απαιτεί λίγα βήματα στον διακομιστή σας. Θα τα βρείτε όλα σε αυτόν τον σύνδεσμο.';

  @override
  String get setupMoonbaseInstalling => 'Εγκατάσταση του Moonbase...';

  @override
  String get setupMoonbaseInstalled =>
      'Το Moonbase εγκαταστάθηκε. Θα ενεργοποιηθεί με την επανεκκίνηση του διακομιστή, η οποία θα διακόψει ό,τι αναπαράγεται αυτή τη στιγμή.';

  @override
  String get setupMoonbaseRestarting =>
      'Ο διακομιστής επανεκκινείται. Το Moonbase θα ενεργοποιηθεί μόλις επανέλθει.';

  @override
  String get moonbaseFeatureSync =>
      'Συγχρονισμός ρυθμίσεων σε όλες τις συσκευές σας';

  @override
  String get moonbaseFeatureRatings => 'Επιπλέον βαθμολογίες και κριτικές TMDB';

  @override
  String get moonbaseFeatureRows =>
      'Προσαρμοσμένες γραμμές από τις αγαπημένες σας λίστες';

  @override
  String get moonbaseFeatureGames =>
      'Ρετρό παιχνίδια με συγχρονισμό αποθηκεύσεων';

  @override
  String get moonbaseFeatureCalendar => 'Ημερολόγιο με όσα έρχονται';

  @override
  String get moonbaseFeatureCollections => 'Η δική σας σειρά για κάθε συλλογή';

  @override
  String get moonbaseFeatureMessages =>
      'Μηνύματα από τον διαχειριστή του διακομιστή σας';

  @override
  String setupMoonbaseInstallFailed(String error) {
    return 'Δεν ήταν δυνατή η εγκατάσταση του Moonbase. $error';
  }

  @override
  String get setupTvHint =>
      'Πάνω και κάτω για προεπισκόπηση · OK για επιλογή · Πίσω δύο φορές για παράλειψη';

  @override
  String get setupNavbarTopHint => 'Καρτέλες στο επάνω μέρος της οθόνης.';

  @override
  String get setupNavbarLeftHint =>
      'Μια λεπτή στήλη εικονιδίων στην αριστερή πλευρά.';

  @override
  String get setupNavbarBottomHint =>
      'Καρτέλες στο κάτω μέρος, εύκολα προσβάσιμες με τον αντίχειρα.';

  @override
  String get setupMediaBarMoonfinHint =>
      'Μεγάλη εικόνα με τον τίτλο, τις λεπτομέρειες και τη σύνοψη επάνω της.';

  @override
  String get setupMediaBarMakdHint =>
      'Μεγάλη εικόνα με κυρίαρχο το λογότυπο του τίτλου.';

  @override
  String get setupMediaBarBookshelfHint =>
      'Οι τίτλοι σε ράφι σαν ράχες βιβλίων, με τον προβεβλημένο στραμμένο προς τα εμπρός.';

  @override
  String get setupMediaBarGalleryHint =>
      'Ο προβεβλημένος τίτλος σε ανάπτυξη, με τους αμέσως επόμενους σε σειρά δίπλα του.';

  @override
  String get setupMediaBarBannerHint =>
      'Ένα μπάνερ μικρότερου ύψους πάνω από τις γραμμές σας, ώστε να χωρούν περισσότερες στην οθόνη.';

  @override
  String get setupMediaBarAyaHint =>
      'Εικόνες σε πρώτο πλάνο μέσα σε πλαίσιο, με τις γραμμές σας ακριβώς από κάτω.';

  @override
  String get setupMediaBarOffHint =>
      'Χωρίς περιοχή προτεινόμενων. Η Αρχική ανοίγει κατευθείαν στις γραμμές σας.';

  @override
  String get runSetupAgain => 'Επανάληψη αρχικής ρύθμισης';

  @override
  String get serverMessages => 'Μηνύματα';

  @override
  String get serverMessagesEmpty =>
      'Δεν υπάρχουν ακόμη μηνύματα από τον διακομιστή σας';

  @override
  String get serverMessagesMarkAllRead => 'Σήμανση όλων ως αναγνωσμένων';

  @override
  String get serverMessagesShowButton => 'Εμφάνιση κουμπιού μηνυμάτων';

  @override
  String get serverMessagesShowButtonSubtitle =>
      'Προσθέτει ένα κουμπί στο μενού για μηνύματα από τον διαχειριστή του διακομιστή σας';

  @override
  String get showBookDiscoverTab =>
      'Εμφάνιση ανακάλυψης στη βιβλιοθήκη βιβλίων';

  @override
  String get showBookDiscoverTabDescription =>
      'Περιηγηθείτε σε τίτλους από το Open Library και το LibriVox στις βιβλιοθήκες βιβλίων και ηχητικών βιβλίων σας';

  @override
  String get bookFoldersAsSeries => 'Αντιμετώπιση φακέλων βιβλίων ως σειρών';

  @override
  String get bookFoldersAsSeriesDescription =>
      'Αντιμετωπίζει τους φακέλους με βιβλία ως σειρές αντί να βασίζεται στα μεταδεδομένα των επιμέρους βιβλίων';

  @override
  String get autoDownloadNewEpisodes => 'Αυτόματη λήψη νέων επεισοδίων';

  @override
  String get autoDownloadStop => 'Διακοπή αυτόματης λήψης';

  @override
  String autoDownloadKeepUnwatchedSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Κάνει λήψη νέων επεισοδίων, κρατώντας ταυτόχρονα έως $count επεισόδια που δεν έχετε δει',
      one: 'Κάνει λήψη νέων επεισοδίων, κρατώντας ταυτόχρονα έως 1 επεισόδιο που δεν έχετε δει',
      zero: 'Κάνει λήψη κάθε νέου επεισοδίου',
    );
    return '$_temp0';
  }

  @override
  String autoDownloadStopSubtitle(String quality) {
    return 'Ενεργή • $quality';
  }

  @override
  String get autoDownloadTranscodedForegroundNote =>
      'Οι μετακωδικοποιημένες ποιότητες λαμβάνονται μόνο όσο το Moonfin είναι ανοιχτό. Η αρχική ποιότητα λαμβάνεται και στο παρασκήνιο.';

  @override
  String get autoDownloadTranscodedRunningNote =>
      'Οι μετακωδικοποιημένες λήψεις δεν μπορούν να συνεχιστούν μετά από διακοπή και ξεκινούν από την αρχή. Η αρχική ποιότητα μπορεί να συνεχιστεί.';

  @override
  String get autoDownloadForegroundOnly =>
      'Λήψη μόνο όσο το Moonfin είναι ανοιχτό';

  @override
  String get autoDownloadQualityTitle => 'Ποιότητα αυτόματης λήψης';

  @override
  String autoDownloadEnabledFor(String title) {
    return 'Η αυτόματη λήψη ενεργοποιήθηκε για: $title';
  }

  @override
  String autoDownloadStoppedFor(String title) {
    return 'Η αυτόματη λήψη διακόπηκε για: $title';
  }

  @override
  String get smartDownloadsSection => 'Έξυπνες λήψεις';

  @override
  String get smartDownloadsEnable => 'Λήψη επόμενων επεισοδίων';

  @override
  String get smartDownloadsEnableDescription =>
      'Όταν ολοκληρώνετε ένα επεισόδιο σε οποιαδήποτε συσκευή, το Moonfin λαμβάνει τα επόμενα. Τα επεισόδια που λαμβάνει διαγράφονται μόλις προβληθούν.';

  @override
  String get smartDownloadsKeepReady => 'Ληφθέντα επεισόδια προς διατήρηση';

  @override
  String smartDownloadsKeepReadySubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Διατηρεί τα επόμενα $count επεισόδια κατεβασμένα',
      one: 'Διατηρεί το επόμενο επεισόδιο κατεβασμένο',
    );
    return '$_temp0';
  }

  @override
  String get smartDownloadsKeepReadyLowered =>
      'Τα επεισόδια που έχουν ήδη ληφθεί παραμένουν στη συσκευή σας. Ο νέος αριθμός ισχύει για μελλοντικές λήψεις.';

  @override
  String get autoDownloadSection => 'Αυτόματες λήψεις';

  @override
  String get autoDownloadEnable => 'Ενεργοποίηση αυτόματων λήψεων';

  @override
  String get autoDownloadEnableSubtitle =>
      'Λαμβάνει νέα επεισόδια των σειρών που ακολουθείτε. Τα υπάρχοντα επεισόδια εξακολουθούν να μπορούν να ληφθούν χειροκίνητα.';

  @override
  String get autoDownloadKeepUnwatched =>
      'Διατήρηση μη προβληθέντων επεισοδίων';

  @override
  String get autoDownloadKeepAll => 'Ολοι';

  @override
  String get autoDownloadDelete => 'Διαγραφή ληφθέντων επεισοδίων';

  @override
  String get autoDownloadDeleteFollowedSubtitle =>
      'Πότε να αφαιρούνται τα επεισόδια που λήφθηκαν για τις σειρές που ακολουθείτε, αφού τα παρακολουθήσετε';

  @override
  String get removeWatchedDownloads => 'Αφαίρεση λήψεων που προβλήθηκαν';

  @override
  String get removeWatchedDownloadsSubtitle =>
      'Πότε να αφαιρούνται τα επεισόδια και οι ταινίες που λάβατε οι ίδιοι. Αφαιρούνται μόνο όσα παρακολουθήσετε αφού ενεργοποιήσετε αυτήν τη ρύθμιση';

  @override
  String get removeWatchedAsk => 'Ερώτηση';

  @override
  String get deleteFinishedDownloadTitle => 'Διαγραφή αυτής της λήψης;';

  @override
  String deleteFinishedDownloadMessage(String title) {
    return 'Ολοκληρώσατε την προβολή του «$title». Διαγράψτε τη λήψη για να ελευθερώσετε χώρο ή διατηρήστε την για να μη σας ξαναρωτήσουμε.';
  }

  @override
  String get notNow => 'Όχι τώρα';

  @override
  String get keepDownloaded => 'Διατήρηση λήψης';

  @override
  String get keepDownloadedSubtitle =>
      'Να μην αφαιρείται αυτόματα μετά την προβολή';

  @override
  String get autoDownloadDeleteNever => 'Ποτέ';

  @override
  String get autoDownloadDeleteImmediately => 'Αμέσως μετά την προβολή';

  @override
  String get autoDownloadDeleteAfterDay => '1 ημέρα μετά την προβολή';

  @override
  String get autoDownloadDeleteAfterWeek => '1 εβδομάδα μετά την προβολή';

  @override
  String get autoDownloadBackgroundRefresh => 'Έλεγχος στο παρασκήνιο';

  @override
  String get autoDownloadBackgroundRefreshSubtitle =>
      'Να επιτρέπεται στο σύστημα να ελέγχει περιοδικά για νέα επεισόδια όσο το Moonfin είναι κλειστό';

  @override
  String get autoDownloadBackgroundRefreshDenied =>
      'Η ανανέωση εφαρμογών στο παρασκήνιο είναι απενεργοποιημένη για το Moonfin. Ενεργοποιήστε την στις Ρυθμίσεις του iOS.';

  @override
  String get autoDownloadBackgroundRestrictedAndroid =>
      'Η χρήση στο παρασκήνιο είναι περιορισμένη για το Moonfin στις Ρυθμίσεις του Android.';

  @override
  String get autoDownloadCheckNow => 'Έλεγχος τώρα';

  @override
  String get autoDownloadChecking => 'Έλεγχος...';

  @override
  String get autoDownloadNeverChecked => 'Δεν έχει γίνει ακόμα έλεγχος';

  @override
  String autoDownloadLastCheck(String when, int queued) {
    String _temp0 = intl.Intl.pluralLogic(
      queued,
      locale: localeName,
      other: '$queued επεισόδια στην ουρά',
      one: '1 επεισόδιο στην ουρά',
      zero: 'τίποτα νέο',
    );
    return 'Τελευταίος έλεγχος $when: $_temp0';
  }

  @override
  String autoDownloadLastCheckFailed(String when, String error) {
    return 'Ο τελευταίος έλεγχος ($when) απέτυχε: $error';
  }

  @override
  String get autoDownloadFollowedSeries => 'Σειρές που ακολουθείτε';

  @override
  String get autoDownloadNoSubscriptions =>
      'Ανοίξτε μια σειρά και επιλέξτε «Αυτόματη λήψη νέων επεισοδίων» από το μενού λήψεων';

  @override
  String get autoDownloadRemove => 'Να μην ακολουθείται';

  @override
  String get autoDownloadStorageFull => 'Ανεπαρκής αποθηκευτικός χώρος';

  @override
  String get autoDownloadWaitingForWifi => 'Αναμονή για Wi-Fi';

  @override
  String get downloadNotificationRunning => 'Λήψη';

  @override
  String downloadNotificationRunningBatch(int done, int total) {
    return 'Λήψη ($done/$total)';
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
      other: 'Οι λήψεις ολοκληρώθηκαν',
      one: 'Η λήψη ολοκληρώθηκε',
    );
    return '$_temp0';
  }

  @override
  String downloadNotificationSaved(String name) {
    return '$name — αποθηκεύτηκε για προβολή εκτός σύνδεσης';
  }

  @override
  String downloadNotificationSavedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count στοιχεία αποθηκεύτηκαν για χρήση εκτός σύνδεσης',
      one: '1 στοιχείο αποθηκεύτηκε για χρήση εκτός σύνδεσης',
    );
    return '$_temp0';
  }

  @override
  String downloadNotificationSeriesEpisodes(String series, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count επεισόδια',
      one: '1 επεισόδιο',
    );
    return '$series: $_temp0';
  }

  @override
  String get downloadNotificationFailedTitle => 'Αποτυχία λήψης';

  @override
  String downloadNotificationFailedBody(String name, String error) {
    return '$name: $error';
  }

  @override
  String get serverMessagesNotificationTitle => 'Απομακρυσμένο μήνυμα';

  @override
  String get serverMessagesNotificationReceived => 'Λήφθηκε μήνυμα';

  @override
  String get downloadStorageLimitReached =>
      'Φτάσατε στο όριο αποθηκευτικού χώρου. Ελευθερώστε χώρο ή αυξήστε το όριο.';

  @override
  String downloadNotEnoughStorage(String needed, String free) {
    return 'Ανεπαρκής αποθηκευτικός χώρος: απαιτούνται $needed, διαθέσιμα $free';
  }

  @override
  String get autoDownloadStorageFullTitle =>
      'Ανεπαρκής αποθηκευτικός χώρος για νέα επεισόδια';

  @override
  String autoDownloadStorageFullBody(int count, String name, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count επεισόδια περιμένουν ελεύθερο χώρο.',
      one: 'Το επεισόδιο $name χρειάζεται $size.',
    );
    return '$_temp0 Αποδεσμεύστε χώρο ή αυξήστε το όριο λήψεων.';
  }

  @override
  String get pageTransitions => 'Μεταβάσεις σελίδων';

  @override
  String get pageTransitionsSubtitle =>
      'Ρυθμίζει τη διάρκεια της εξασθένισης κατά την πλοήγηση μεταξύ σελίδων';

  @override
  String get navigationSpeed => 'Ταχύτητα πλοήγησης';

  @override
  String get navigationSpeedSubtitle =>
      'Ρυθμίζει πόσο γρήγορα μετακινείται η ένδειξη εστίασης ανάμεσα σε στοιχεία και γραμμές';

  @override
  String get modernCardsTransitionSpeed =>
      'Ταχύτητα μετάβασης μοντέρνων καρτών';

  @override
  String get modernCardsTransitionSpeedSubtitle =>
      'Ρυθμίζει την ταχύτητα εφέ κίνησης όταν επεκτείνονται οι μοντέρνες κάρτες σε εστίαση';

  @override
  String get animationSpeedExtraSlow => 'Εξαιρετικά αργή';

  @override
  String get animationSpeedSlow => 'Αργή';

  @override
  String get animationSpeedMedium => 'Μέσον';

  @override
  String get animationSpeedFast => 'Γρήγορη';

  @override
  String get animationSpeedOff => 'Ανενεργό';

  @override
  String get pageTransitionFadeNone => 'Χωρίς εξασθένιση';

  @override
  String get pageTransitionFadeShort => 'Σύντομη εξασθένιση';

  @override
  String get pageTransitionFadeMedium => 'Μέτρια εξασθένιση';

  @override
  String get pageTransitionFadeLong => 'Μεγάλη εξασθένιση';

  @override
  String get siriRemoteSwipeSensitivity => 'Ευαισθησία σάρωσης επιφάνειας αφής';

  @override
  String get siriRemoteSwipeSensitivityDescription =>
      'Πόσο μετακινείται η εστίαση με κάθε σάρωση στην επιφάνεια αφής του Siri Remote';

  @override
  String get appleTvHomeScreen => 'Αρχική οθόνη Apple TV';

  @override
  String get topShelf => 'Top Shelf';

  @override
  String get topShelfDescription =>
      'Τι εμφανίζει η αρχική οθόνη του Apple TV πάνω από το εικονίδιο του Moonfin όταν είναι επιλεγμένο. Αυτή η ρύθμιση παραμένει σε αυτή τη συσκευή.';

  @override
  String get topShelfLatestMedia => 'Πιο πρόσφατο περιεχόμενο';

  @override
  String get topShelfAppBanner => 'Μπάνερ Moonfin';

  @override
  String get keepVideoClearOfDynamicIsland =>
      'Διατήρηση βίντεο εκτός Dynamic Island';

  @override
  String get keepVideoClearOfDynamicIslandDescription =>
      'Σε οριζόντιο προσανατολισμό, η κάμερα καλύπτει τη μία άκρη της οθόνης. Αυτή η επιλογή κρατά την εικόνα μακριά της, κάτι που επηρεάζει μόνο βίντεο αρκετά ευρεία ώστε να φτάνουν ως εκεί.';

  @override
  String get bottomNavbarStyle => 'Στιλ κάτω γραμμής';

  @override
  String get bottomNavbarStyleDock => 'Dock';

  @override
  String get bottomNavbarStyleSplit => 'Διαχωρισμένη';

  @override
  String get bottomNavbarStyleStrip => 'Λωρίδα';

  @override
  String get bottomNavbarTabs => 'Καρτέλες κάτω γραμμής';

  @override
  String get bottomNavbarTabsDescription =>
      'Καρφιτσώστε έως 3 καρτέλες ανάμεσα σε Αρχική και Εσείς. Όλα τα υπόλοιπα βρίσκονται στο μενού της κάτω γραμμής.';

  @override
  String get bottomNavbarTabsAutomatic => 'Αυτόματο';

  @override
  String get bottomNavbarTabsPinned => 'Καρφιτσωμένες';

  @override
  String get bottomNavbarTabsAvailable => 'Διαθέσιμος';

  @override
  String get bottomNavbarTabsReset => 'Επαναφορά σε αυτόματη επιλογή';

  @override
  String get bottomNavbarTabsLimit =>
      'Μπορείτε να καρφιτσώσετε έως 3 καρτέλες. Αφαιρέστε μία για να καρφιτσώσετε άλλη.';

  @override
  String get bottomNavbarTabTurnedOff =>
      'Απενεργοποιημένη στην ενότητα «Κουμπιά»';

  @override
  String get bottomNavbarSplitSearchNote =>
      'Στο στιλ «Διαχωρισμένη», η Αναζήτηση έχει πάντα δικό της κουμπί.';

  @override
  String get bottomNavbarButtonsNote =>
      'Αυτές οι ρυθμίσεις καθορίζουν τι εμφανίζεται στο μενού της κάτω γραμμής και ποιες καρτέλες μπορείτε να καρφιτσώσετε σε αυτή. Οι καρτέλες που βρίσκονται ήδη στη γραμμή δεν εμφανίζονται εδώ.';

  @override
  String get navYou => 'Εσείς';

  @override
  String get cinemaSkipPrerolls =>
      'Κουμπί παράλειψης λειτουργίας κινηματογράφου';

  @override
  String get cinemaSkipPrerollsDescription =>
      'Εμφάνιση κουμπιού «Παράλειψη» κατά τα τρέιλερ, τις διαφημίσεις και άλλα εισαγωγικά βίντεο στη λειτουργία κινηματογράφου.';

  @override
  String get detailsPage => 'Σελίδα λεπτομερειών';

  @override
  String get storageAndDownloads => 'Αποθηκευτικός χώρος & λήψεις';

  @override
  String get integrations => 'Ενσωματώσεις';

  @override
  String get settingsSync => 'Συγχρονισμός ρυθμίσεων';

  @override
  String get settingsSyncSubtitle =>
      'Συγχρονισμός προσθέτου Moonbase και προφίλ προσαρμογής';

  @override
  String get navigationBar => 'Γραμμή πλοήγησης';

  @override
  String get homeRows => 'Γραμμές';

  @override
  String get arrangeRows => 'Διάταξη γραμμών';

  @override
  String get arrangeRowsSubtitle =>
      'Ενεργοποιήστε ή απενεργοποιήστε γραμμές και μετακινήστε τες με Αριστερά και Δεξιά';

  @override
  String get homeRowsSubtitle =>
      'Ενεργοποιήστε ή απενεργοποιήστε γραμμές και αλλάξτε τη σειρά τους';

  @override
  String get rowOptions => 'Επιλογές γραμμών';

  @override
  String get rowOptionsSubtitle => 'Ταξινόμηση και περιεχόμενο για κάθε γραμμή';

  @override
  String get imageTypePerRow => 'Τύπος εικόνας ανά γραμμή';

  @override
  String get externalSources => 'Εξωτερικές πηγές';

  @override
  String get qualityAndDecoding => 'Ποιότητα & αποκωδικοποίηση';

  @override
  String get qualityAndDecodingSubtitle =>
      'Ρυθμός bit, ανάλυση, αποκωδικοποίηση, HDR και Dolby Vision';

  @override
  String get skippingAndAutoplay => 'Παράλειψη και αυτόματη αναπαραγωγή';

  @override
  String get advancedPlayback => 'Προηγμένη αναπαραγωγή';

  @override
  String get advancedPlaybackSubtitle =>
      'Δρομολόγηση προγράμματος αναπαραγωγής, εξωτερικές εφαρμογές και mpv';

  @override
  String get advancedPlaybackOpenInExternalPlayer =>
      'Άνοιγμα σε εξωτερικό πρόγραμμα αναπαραγωγής';

  @override
  String get advancedPlaybackTranscodeHigh =>
      'Μετακωδικοποίηση ροής: Υψηλή ποιότητα (1080p)';

  @override
  String get advancedPlaybackTranscodeMedium =>
      'Μετακωδικοποίηση ροής: Μέτρια ποιότητα (720p)';

  @override
  String get advancedPlaybackTranscodeLow =>
      'Μετακωδικοποίηση ροής: Χαμηλή ποιότητα (480p)';

  @override
  String get settingsAccountSubtitle =>
      'Είσοδος, κωδικός PIN, Παιδική λειτουργία, γονικός έλεγχος και συγχρονισμός ρυθμίσεων';

  @override
  String get settingsGeneralSubtitle => 'Γλώσσα, ρολόι, χειρισμός και απόδοση';

  @override
  String get settingsAppearanceSubtitle =>
      'Πλοήγηση, αρχική οθόνη, βιβλιοθήκες, σελίδα λεπτομερειών και θέματα';

  @override
  String get settingsHomeScreenSubtitle =>
      'Γραμμές, μπάρα πολυμέσων, εμφάνιση και εξωτερικές πηγές';

  @override
  String get settingsLibrariesEntrySubtitle =>
      'Ορατότητα, σειρά και σελίδες βιβλιοθηκών';

  @override
  String get settingsDetailsPageSubtitle =>
      'Διάταξη, κουμπιά, ενότητες, βαθμολογίες και μουσική θέματος';

  @override
  String get settingsPlaybackSubtitle =>
      'Πρόγραμμα αναπαραγωγής, ποιότητα, ήχος, υπότιτλοι, παράλειψη και ομαδική προβολή';

  @override
  String get settingsStorageSubtitle =>
      'Λήψεις, τοποθεσία αποθήκευσης και κρυφή μνήμη εικόνων';

  @override
  String get settingsServicesSubtitle => 'Seerr και σήματα επιτευγμάτων';

  @override
  String get settingsSignInSection => 'Είσοδος';

  @override
  String get settingsFamilySection => 'Οικογένεια';

  @override
  String get settingsServersSection => 'Διακομιστές';

  @override
  String get settingsLanguageSection => 'Γλώσσα';

  @override
  String get settingsInputSection => 'Χειρισμός';

  @override
  String get settingsMotionSection => 'Κίνηση';

  @override
  String get settingsContentsSection => 'Περιεχόμενα';

  @override
  String get settingsLooksSection => 'Εμφάνιση';

  @override
  String get settingsAudioAndSubtitlesSection => 'Ήχος και υπότιτλοι';

  @override
  String get settingsSkippingAndQueueSection =>
      'Παράλειψη και ουρά αναπαραγωγής';

  @override
  String get settingsWatchTogetherSection => 'SyncPlay Ενεργοποιήθηκε';

  @override
  String get settingsAdvancedSection => 'Προχωρημένος';

  @override
  String get settingsDecodingAndRenderingSection => 'Αποκωδικοποίηση & απόδοση';

  @override
  String get settingsAudioStreamSection => 'Ροή ήχου';

  @override
  String get settingsAudioOutputSection => 'Έξοδος ήχου';

  @override
  String get settingsPassthroughSettingsSection => 'Ρυθμίσεις διέλευσης ήχου';

  @override
  String get settingsSeerrHomePageRowsSection => 'Γραμμές Seerr στην αρχική';

  @override
  String get settingsSavedCustomHomeRowsSection =>
      'Αποθηκευμένες προσαρμοσμένες γραμμές αρχικής';

  @override
  String get settingsRewatchSection => 'Δείτε ξανά';

  @override
  String get favoritesSwitchViewSection => 'Εναλλαγή προβολής';

  @override
  String get playerSettingsSubtitle =>
      'Χειριστήρια, μετάβαση, κουμπιά αναπαραγωγής και προεπισκόπηση κύλισης';

  @override
  String get siloPasswordChangeTitle => 'Επιλογή νέου κωδικού πρόσβασης';

  @override
  String get siloPasswordChangeMessage =>
      'Αυτός ο λογαριασμός διαθέτει προσωρινό κωδικό πρόσβασης. Επιλέξτε έναν νέο για να ολοκληρώσετε την είσοδο.';

  @override
  String get siloPasswordChangeNew => 'Νέος κωδικός πρόσβασης';

  @override
  String get siloPasswordChangeConfirm => 'Επιβεβαίωση νέου κωδικού πρόσβασης';

  @override
  String get siloPasswordChangeSubmit => 'Αλλαγή κωδικού πρόσβασης';

  @override
  String siloPasswordChangeTooShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Χρησιμοποιήστε τουλάχιστον $count χαρακτήρες',
      one: 'Χρησιμοποιήστε τουλάχιστον 1 χαρακτήρα',
    );
    return '$_temp0';
  }

  @override
  String get siloPasswordChangeTooLong =>
      'Ο κωδικός πρόσβασης είναι πολύ μεγάλος';

  @override
  String get siloPasswordChangeMismatch =>
      'Οι κωδικοί πρόσβασης δεν ταιριάζουν';

  @override
  String get siloPasswordChangeSameAsTemporary =>
      'Επιλέξτε έναν κωδικό πρόσβασης διαφορετικό από τον προσωρινό';

  @override
  String get siloPasswordChangeFailed =>
      'Δεν ήταν δυνατή η αλλαγή του κωδικού πρόσβασης. Δοκιμάστε ξανά.';

  @override
  String get siloPasswordChangeUnavailable =>
      'Αυτός ο λογαριασμός διαθέτει προσωρινό κωδικό πρόσβασης και ο διακομιστής δεν επιτρέπει την αλλαγή του εδώ. Αλλάξτε τον στην εφαρμογή ιστού του Silo και συνδεθείτε ξανά.';

  @override
  String get siloPasswordChangedSignInAgain =>
      'Ο κωδικός πρόσβασής σας άλλαξε. Συνδεθείτε με τον νέο κωδικό πρόσβασης.';

  @override
  String get siloServerRowSubtitle => 'Από τον διακομιστή σας';

  @override
  String get playlistSortReleaseDate => 'Ημερομηνία κυκλοφορίας';

  @override
  String get playlistSortCriticRating => 'Βαθμολογία κριτικών';

  @override
  String get playlistSortRuntime => 'Χρόνος εκτέλεσης';

  @override
  String get playlistSortLastPlayed => 'Τελευταία αναπαραγωγή';

  @override
  String get playlistSortPlayCount => 'Αριθμός αναπαραγωγών';

  @override
  String get playlistSortRandom => 'Τυχαίο';

  @override
  String playlistFilterActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ενεργά',
      one: '1 ενεργό',
    );
    return '$_temp0';
  }

  @override
  String get playlistNoMatchingTracks =>
      'Κανένα κομμάτι δεν ταιριάζει με τα ενεργά φίλτρα';

  @override
  String get librarySortPlaylistOrder => 'Σειρά λίστας αναπαραγωγής';

  @override
  String get librarySortDateAdded => 'Ημερομηνία προσθήκης';

  @override
  String get librarySortDateEpisodeAdded => 'Ημερομηνία προσθήκης επεισοδίου';

  @override
  String get librarySortParentalRating => 'Καταλληλότητα';

  @override
  String get librarySortMyRating => 'Η βαθμολογία μου';

  @override
  String get librarySortAlbumArtist => 'Καλλιτέχνης άλμπουμ';

  @override
  String get librarySortAlbum => 'Αλμπουμ';

  @override
  String get librarySortArtist => 'Καλλιτέχνης';

  @override
  String get librarySortTrackNumber => 'Αριθμός κομματιού';

  @override
  String get librarySortGenre => 'Είδος';

  @override
  String get librarySortFoldersFirst => 'Πρώτα οι φάκελοι';

  @override
  String get librarySortLength => 'Διάρκεια';

  @override
  String get homeScreenBackdrop => 'Φόντο αρχικής οθόνης';

  @override
  String get homeScreenBackdropFullScreen => 'Πλήρης οθόνη';

  @override
  String get homeScreenBackdropCorner => 'Γωνία';

  @override
  String get homeScreenBackdropTop => 'Επάνω';

  @override
  String get detailsScreenBackdrop => 'Φόντο οθόνης λεπτομερειών';

  @override
  String get shuffleBackdrops => 'Τυχαία σειρά φόντου';

  @override
  String get shuffleBackdropsDescription =>
      'Εμφάνιση εικόνων φόντου με τη σειρά του διακομιστή ή σε τυχαία σειρά';

  @override
  String get backdropDuration => 'Διάρκεια φόντου';

  @override
  String get detailsBackdropSize => 'Μέγεθος εικόνας φόντου';

  @override
  String get detailsBackdropFullScreen => 'Πλήρης οθόνη';

  @override
  String get detailsBackdropFit => 'Κατάλληλος';

  @override
  String get libraryBackdrops => 'Εικόνες φόντου βιβλιοθήκης';

  @override
  String get playbackInfoChannel => 'Κανάλι';

  @override
  String get playbackInfoProgram => 'Πρόγραμμα';

  @override
  String get playbackInfoWhy => 'Λόγος';

  @override
  String get playbackInfoServerCompatibilityCheck =>
      'Έλεγχος συμβατότητας διακομιστή';

  @override
  String get playbackInfoBitrateUnavailable => 'Μη διαθέσιμος ρυθμός bit';

  @override
  String get playbackInfoQualityLimit => 'Όριο ποιότητας';

  @override
  String get playbackInfoFrameRate => 'Ρυθμός καρέ';

  @override
  String get playbackInfoDelivery => 'Τρόπος παράδοσης';

  @override
  String get playbackInfoFile => 'Αρχείο';

  @override
  String get playbackInfoTechnical => 'Τεχνικά';

  @override
  String get playbackInfoDevice => 'Συσκευή';

  @override
  String get playbackInfoAudioRoute => 'Διαδρομή ήχου';

  @override
  String get playbackInfoSurround51 => '5.1 surround';

  @override
  String get playbackInfoSurround71 => '7.1 surround';

  @override
  String playbackInfoChannelCount(int count) {
    return '$count κανάλια';
  }

  @override
  String get playbackInfoBurnedIn =>
      'Ενσωματωμένοι στην εικόνα από τον διακομιστή';

  @override
  String playbackInfoOriginal(String value, String original) {
    return '$value (αρχικά $original)';
  }

  @override
  String playbackInfoConvertedFrom(String value, String source) {
    return '$value (μετατροπή από $source)';
  }

  @override
  String playbackInfoResolutionConverted(
    String name,
    String size,
    String source,
  ) {
    return '$name ($size, μετατροπή από $source)';
  }

  @override
  String get playbackInfoNoteDirectPlay =>
      'Αναπαραγωγή του αρχικού αρχείου ως έχει.';

  @override
  String get playbackInfoNoteDirectStream =>
      'Ο διακομιστής ανασυσκευάζει το αρχείο χωρίς να το μετατρέπει.';

  @override
  String get playbackInfoNoteLiveRelay =>
      'Ο διακομιστής αναμεταδίδει το κανάλι χωρίς μετατροπή.';

  @override
  String playbackInfoFrameRateFrom(String rate, String source) {
    return '$rate fps ($source)';
  }

  @override
  String get playbackInfoRateSourceHeader => 'κεφαλίδα ροής';

  @override
  String get playbackInfoRateSourceMeasured => 'μέτρηση';

  @override
  String get playbackInfoRateSourceServer => 'διακομιστής';

  @override
  String get playbackInfoServerFrameRate => 'Ρυθμός καρέ διακομιστή';

  @override
  String get playbackInfoScan => 'Σάρωση';

  @override
  String get playbackInfoProgressive => 'Προοδευτική';

  @override
  String get playbackInfoInterlaced => 'Πεπλεγμένη';

  @override
  String get playbackInfoRepeatedFields => 'Telecine (επαναλαμβανόμενα πεδία)';

  @override
  String get playbackInfoHdmiOutput => 'Έξοδος HDMI';

  @override
  String playbackInfoDisplayMode(String width, String height, String rate) {
    return '$width×$height @ $rate Hz';
  }

  @override
  String get playbackInfoRateCorrections => 'Διορθώσεις ρυθμού';

  @override
  String get playbackInfoAudioOutput => 'Έξοδος';

  @override
  String playbackInfoPassthroughOf(String codec) {
    return 'Διέλευση ήχου ($codec)';
  }

  @override
  String playbackInfoDecodedTo(String channels) {
    return 'Αποκωδικοποίηση ($channels)';
  }

  @override
  String get playbackInfoNoteTranscodeVideo =>
      'Ο διακομιστής μετατρέπει το βίντεο ώστε να μπορεί να αναπαραχθεί σε αυτή τη συσκευή.';

  @override
  String get playbackInfoNoteTranscodeAudio =>
      'Ο διακομιστής μετατρέπει τον ήχο ώστε να μπορεί να αναπαραχθεί σε αυτή τη συσκευή.';

  @override
  String get playbackInfoNoteTranscodeBoth =>
      'Ο διακομιστής μετατρέπει το βίντεο και τον ήχο ώστε να μπορούν να αναπαραχθούν σε αυτή τη συσκευή.';

  @override
  String get playbackInfoNoteTranscodeUnknown =>
      'Ο διακομιστής μετατρέπει αυτό το αρχείο ώστε να μπορεί να αναπαραχθεί σε αυτή τη συσκευή.';

  @override
  String get playbackInfoNoteTranscodeVideoBitrate =>
      'Ο διακομιστής μετατρέπει το βίντεο για να παραμείνει κάτω από το όριο ροής.';

  @override
  String get playbackInfoNoteTranscodeAudioBitrate =>
      'Ο διακομιστής μετατρέπει τον ήχο για να παραμείνει κάτω από το όριο ροής.';

  @override
  String get playbackInfoNoteTranscodeBothBitrate =>
      'Ο διακομιστής μετατρέπει το βίντεο και τον ήχο για να παραμείνουν κάτω από το όριο ροής.';

  @override
  String get playbackInfoNoteTranscodeUnknownBitrate =>
      'Ο διακομιστής μετατρέπει αυτό το αρχείο ώστε να παραμείνει εντός του ορίου ροής.';

  @override
  String get playbackInfoNoteOffline => 'Αναπαραγωγή αποθηκευμένου αντιγράφου.';

  @override
  String get playbackInfoWhyForced =>
      'Η μετακωδικοποίηση επιβάλλεται από τις ρυθμίσεις';

  @override
  String get playbackInfoWhyBitrate => 'Ο ρυθμός bit υπερβαίνει το όριο ροής';

  @override
  String get playbackInfoWhyContainer =>
      'Αυτή η συσκευή δεν μπορεί να αναπαράγει αυτόν τον τύπο αρχείου';

  @override
  String get playbackInfoWhyVideo =>
      'Αυτή η συσκευή δεν μπορεί να αναπαράγει αυτή τη μορφή βίντεο';

  @override
  String get playbackInfoWhyHdr =>
      'Αυτή η συσκευή δεν μπορεί να προβάλει αυτή τη μορφή HDR';

  @override
  String get playbackInfoWhyAudio =>
      'Αυτή η συσκευή δεν μπορεί να αναπαράγει αυτή τη μορφή ήχου';

  @override
  String get playbackInfoWhySubtitles =>
      'Οι υπότιτλοι ενσωματώνονται μόνιμα στο βίντεο';

  @override
  String get playbackInfoWhyOther =>
      'Δεν ήταν δυνατή η άμεση αναπαραγωγή του αρχείου';

  @override
  String playbackInfoWhyBitrateLimit(String bitrate, String limit) {
    return 'Ο ρυθμός bit ($bitrate) υπερβαίνει το όριο ροής ($limit)';
  }

  @override
  String playbackInfoWhyContainerName(String container) {
    return 'Αυτή η συσκευή δεν μπορεί να ανοίξει αρχεία $container';
  }

  @override
  String playbackInfoWhyVideoCodec(String codec) {
    return 'Αυτή η συσκευή δεν μπορεί να αναπαράγει βίντεο $codec';
  }

  @override
  String playbackInfoWhyVideoProfileUnknown(String codec) {
    return 'Ο διακομιστής δεν μπόρεσε να επαληθεύσει το προφίλ $codec αυτής της ροής.';
  }

  @override
  String playbackInfoWhyVideoProfile(String codec, String profile) {
    return 'Αυτή η συσκευή δεν μπορεί να αναπαράγει βίντεο $codec $profile';
  }

  @override
  String playbackInfoWhyVideoLevel(String codec, String level) {
    return 'Αυτή η συσκευή δεν μπορεί να αναπαράγει βίντεο $codec επιπέδου $level';
  }

  @override
  String playbackInfoWhyVideoBitDepth(int bits) {
    return 'Αυτή η συσκευή δεν μπορεί να αναπαράγει βίντεο $bits-bit';
  }

  @override
  String playbackInfoWhyVideoResolution(String resolution) {
    return 'Αυτή η συσκευή δεν μπορεί να αναπαράγει βίντεο $resolution';
  }

  @override
  String playbackInfoWhyVideoFrameRate(String fps) {
    return 'Αυτή η συσκευή δεν μπορεί να αναπαράγει βίντεο $fps fps';
  }

  @override
  String get playbackInfoWhyInterlaced =>
      'Αυτή η συσκευή δεν μπορεί να αναπαράγει πεπλεγμένο βίντεο';

  @override
  String get playbackInfoWhyAnamorphic =>
      'Αυτή η συσκευή δεν μπορεί να αναπαράγει αναμορφικό βίντεο';

  @override
  String playbackInfoWhyHdrName(String range) {
    return 'Αυτή η συσκευή δεν μπορεί να προβάλει $range';
  }

  @override
  String playbackInfoWhyAudioCodec(String format) {
    return 'Αυτή η συσκευή δεν μπορεί να αναπαράγει ήχο $format';
  }

  @override
  String playbackInfoWhyAudioProfile(String fullFormat) {
    return 'Αυτή η συσκευή δεν μπορεί να αναπαράγει $fullFormat';
  }

  @override
  String playbackInfoWhyAudioChannels(String channels) {
    return 'Αυτή η συσκευή δεν μπορεί να αναπαράγει ήχο $channels';
  }

  @override
  String playbackInfoWhyAudioSampleRate(String rate) {
    return 'Αυτή η συσκευή δεν μπορεί να αναπαράγει ήχο $rate kHz';
  }

  @override
  String playbackInfoWhyAudioBitDepth(int bits) {
    return 'Αυτή η συσκευή δεν μπορεί να αναπαράγει ήχο $bits-bit';
  }

  @override
  String get playbackInfoWhyAudioExternal =>
      'Το κομμάτι ήχου βρίσκεται σε ξεχωριστό αρχείο';

  @override
  String get playbackInfoWhySecondaryAudio =>
      'Αυτή η συσκευή μπορεί να αναπαράγει μόνο το πρώτο κομμάτι ήχου';

  @override
  String playbackInfoWhySubtitleFormat(String format) {
    return 'Οι υπότιτλοι $format ενσωματώνονται μόνιμα στο βίντεο';
  }

  @override
  String get playbackInfoDroppedFrames => 'Χαμένα καρέ';

  @override
  String get playFromServer => 'Αναπαραγωγή από τον διακομιστή';

  @override
  String get settingsApplePlayerUi => 'Πρόγραμμα αναπαραγωγής βίντεο';

  @override
  String get settingsApplePlayerUiStandard => 'Τυπική';

  @override
  String get settingsApplePlayerUiNative => 'Εγγενές στιλ Apple';

  @override
  String get playerTransportPosition => 'Κουμπιά αναπαραγωγής';

  @override
  String get playerTransportPositionDescription =>
      'Εμφάνιση των κουμπιών αναπαραγωγής, παράλειψης και μετακίνησης στο κέντρο του βίντεο ή στην κάτω γραμμή';

  @override
  String get playerTransportOnScreen => 'Στην οθόνη';

  @override
  String get playerTransportDocked => 'Προσαρτημένο';

  @override
  String get incompleteRecording => 'Ημιτελής';

  @override
  String incompleteRecordingMinutes(int recorded, int expected) {
    return '$recorded από $expected λεπτά';
  }

  @override
  String completeShowingScheduled(String dateTime) {
    return 'Προγραμματίστηκε πλήρης προβολή ($dateTime)';
  }

  @override
  String completeCopyRecorded(String dateTime) {
    return 'Εγγράφηκε πλήρες αντίγραφο ($dateTime)';
  }

  @override
  String get noCompleteShowingFound => 'Δεν βρέθηκε ολοκληρωμένη προβολή';

  @override
  String get keepAsComplete => 'Διατήρηση ως ολοκληρωμένη';

  @override
  String get keptAsComplete => 'Σημάνθηκε ως ολοκληρωμένο';

  @override
  String get unableToKeepAsComplete =>
      'Δεν ήταν δυνατή η σήμανση ως ολοκληρωμένο';

  @override
  String recordPromptTitle(String name) {
    return 'Εγγραφή: $name';
  }

  @override
  String recordPromptStarted(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other:
          'Αυτή η προβολή ξεκίνησε πριν από $minutes λεπτά, οπότε η εγγραφή δεν θα περιλαμβάνει την αρχή.',
      one: 'Αυτή η προβολή ξεκίνησε πριν από 1 λεπτό, οπότε η εγγραφή δεν θα περιλαμβάνει την αρχή.',
    );
    return '$_temp0';
  }

  @override
  String get recordPromptAlsoRecordLater =>
      'Να εγγραφεί και η μελλοντική προβολή για πλήρη εγγραφή;';

  @override
  String get recordPromptSearchLater =>
      'Να εγγραφεί αυτόματα και μια μελλοντική προβολή μόλις βρεθεί, για πλήρη εγγραφή;';

  @override
  String get recordPromptNow => 'Τώρα';

  @override
  String get recordPromptLater => 'Μελλοντική προβολή';

  @override
  String recordPromptAired(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes λεπ. έχουν ήδη προβληθεί',
      one: '1 λεπ. έχει ήδη προβληθεί',
    );
    return '$_temp0';
  }

  @override
  String get recordPromptUncertainMatch =>
      'Αντιστοίχιση μόνο βάσει τίτλου και περιγραφής. Βεβαιωθείτε ότι πρόκειται για το ίδιο πρόγραμμα.';

  @override
  String get recordPromptDescriptionsDiffer =>
      'Οι περιγραφές διαφέρουν, οπότε ενδέχεται να πρόκειται για διαφορετικό πρόγραμμα.';

  @override
  String recordPromptSameEpisode(int season, int episode) {
    return 'Ίδιο επεισόδιο (Κ$season:Ε$episode)';
  }

  @override
  String get recordPromptAlreadyScheduled => 'Έχει ήδη προγραμματιστεί εγγραφή';

  @override
  String get recordPromptTomorrow => 'Αύριο';

  @override
  String get recordNowOnly => 'Εγγραφή μόνο τώρα';

  @override
  String recordNowAnd(String when) {
    return 'Εγγραφή τώρα και $when';
  }

  @override
  String get recordNowAndLater => 'Εγγραφή τώρα και μελλοντικής προβολής';

  @override
  String recordOnlyLater(String when) {
    return 'Εγγραφή μόνο $when';
  }

  @override
  String get recordLaterShowingOnly => 'Εγγραφή μόνο μελλοντικής προβολής';

  @override
  String get laterShowingOnlyRequested => 'Η μελλοντική προβολή θα εγγραφεί.';

  @override
  String get unableToRequestLaterShowingOnly =>
      'Δεν ήταν δυνατό το αίτημα για τη μελλοντική προβολή, οπότε δεν θα γίνει εγγραφή.';

  @override
  String get laterShowingRequested =>
      'Η εγγραφή ξεκίνησε. Θα γίνει εγγραφή και σε μελλοντική προβολή.';

  @override
  String get unableToRequestLaterShowing =>
      'Η εγγραφή ξεκίνησε, αλλά δεν ήταν δυνατό να ζητηθεί μελλοντική προβολή.';

  @override
  String get siloCodeSignIn => 'Είσοδος με κωδικό';

  @override
  String siloCodeSignInInstruction(String address) {
    return 'Σαρώστε τον κωδικό QR με το τηλέφωνό σας ή μεταβείτε στη διεύθυνση $address σε οποιαδήποτε συνδεδεμένη συσκευή και εισαγάγετε αυτόν τον κωδικό:';
  }

  @override
  String get siloCodeSignInInstructionNoLink =>
      'Εισαγάγετε αυτόν τον κωδικό στο Silo σε μια συσκευή όπου είστε συνδεδεμένοι:';

  @override
  String get siloCodeSignInOpened =>
      'Ο κωδικός βρέθηκε. Εγκρίνετε την είσοδο στην άλλη συσκευή σας.';

  @override
  String get siloCodeSignInDenied => 'Αυτή η είσοδος απορρίφθηκε.';

  @override
  String get siloCodeSignInNewCode => 'Λήψη νέου κωδικού';

  @override
  String get siloCodeSignInOff =>
      'Η είσοδος με κωδικό είναι απενεργοποιημένη σε αυτόν τον διακομιστή.';

  @override
  String get siloCodeSignInPasswordChangeRequired =>
      'Αυτός ο λογαριασμός διαθέτει προσωρινό κωδικό πρόσβασης. Συνδεθείτε μία φορά με τον κωδικό πρόσβασης για να τον αντικαταστήσετε.';

  @override
  String get siloApproveSignIn => 'Έγκριση εισόδου';

  @override
  String get siloApproveSignInHint =>
      'Κωδικός που εμφανίζεται στην άλλη συσκευή';

  @override
  String get siloApproveSignInApprove => 'Εγκρίνω';

  @override
  String get siloApproveSignInDone =>
      'Εγκρίθηκε. Η άλλη συσκευή πραγματοποιεί είσοδο.';

  @override
  String get siloApproveSignInNoRequest =>
      'Δεν εκκρεμεί καμία είσοδος με αυτόν τον κωδικό. Ελέγξτε τον ή ζητήστε νέο κωδικό στην άλλη συσκευή.';

  @override
  String get siloNativeOfferTitle => 'Άμεση σύνδεση στο Silo;';

  @override
  String siloNativeOfferMessage(String serverName, String address) {
    return 'Αυτή η διεύθυνση είναι η υπηρεσία του $serverName συμβατή με Jellyfin. Το Moonfin μπορεί να συνδεθεί απευθείας στο Silo στη διεύθυνση $address, με τις λειτουργίες του ίδιου του Silo.';
  }

  @override
  String get siloNativeOfferUse => 'Χρήση Silo';

  @override
  String get siloNativeOfferKeep => 'Διατήρηση Jellyfin';

  @override
  String get siloAppUpdateRequired =>
      'Αυτός ο διακομιστής Silo απαιτεί νεότερη έκδοση του Moonfin. Ενημερώστε το Moonfin για να τον χρησιμοποιήσετε.';

  @override
  String get siloServerUpdateRequired =>
      'Αυτός ο διακομιστής Silo είναι πολύ παλιός για αυτή την έκδοση του Moonfin. Ενημερώστε το Silo για να τον χρησιμοποιήσετε.';

  @override
  String get siloTooManyAttempts =>
      'Πάρα πολλές προσπάθειες. Δοκιμάστε ξανά αργότερα.';

  @override
  String siloTooManyAttemptsWait(String wait) {
    return 'Πάρα πολλές προσπάθειες. Δοκιμάστε ξανά σε $wait.';
  }

  @override
  String get siloServerBusy =>
      'Ο διακομιστής είναι απασχολημένος ή ξεκινά ακόμα. Δοκιμάστε ξανά αργότερα.';

  @override
  String siloServerBusyWait(String wait) {
    return 'Ο διακομιστής είναι απασχολημένος ή ξεκινά ακόμα. Δοκιμάστε ξανά σε $wait.';
  }

  @override
  String siloWaitSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count δευτερόλεπτα',
      one: '1 δευτερόλεπτο',
    );
    return '$_temp0';
  }

  @override
  String siloWaitMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count λεπτά',
      one: '1 λεπτό',
    );
    return '$_temp0';
  }

  @override
  String get siloPlaybackUnavailable =>
      'Η αναπαραγωγή δεν είναι διαθέσιμη σε αυτόν τον διακομιστή Silo.';

  @override
  String get siloPlaybackUpdateRequired =>
      'Αυτός ο διακομιστής Silo χρειάζεται νεότερη έκδοση του Moonfin για αναπαραγωγή.';

  @override
  String get siloPlaybackEndedOnServer =>
      'Η αναπαραγωγή τερματίστηκε στον διακομιστή Silo.';

  @override
  String get siloPlaybackStoppedOnServer =>
      'Η αναπαραγωγή διακόπηκε στον διακομιστή Silo.';

  @override
  String siloPinTitle(String name) {
    return 'PIN για $name';
  }

  @override
  String get siloPinHint => 'PIN';

  @override
  String get siloPinUnlock => 'Ξεκλείδωμα';

  @override
  String get siloPinRemember => 'Απομνημόνευση PIN σε αυτή τη συσκευή';

  @override
  String get siloPinWrong => 'Το PIN δεν είναι σωστό.';

  @override
  String get siloPinLocked => 'Πάρα πολλά λάθος PIN. Δοκιμάστε ξανά αργότερα.';

  @override
  String siloPinLockedWait(String wait) {
    return 'Πάρα πολλά λάθος PIN. Δοκιμάστε ξανά σε $wait.';
  }

  @override
  String get siloPinFailed =>
      'Δεν ήταν δυνατός ο έλεγχος του PIN. Δοκιμάστε ξανά.';

  @override
  String trailerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count τρέιλερ',
      one: '1 τρέιλερ',
    );
    return '$_temp0';
  }

  @override
  String trailerNumber(int number) {
    return 'Τρέιλερ $number';
  }

  @override
  String get subtitled => 'Με υπότιτλους';

  @override
  String get rommAccount => 'Λογαριασμός RomM';

  @override
  String get rommAccountIntro =>
      'Συνδέστε τον λογαριασμό σας στο RomM για να παίζετε από τη δική σας βιβλιοθήκη RomM και να διατηρείτε τις αποθηκεύσεις σας στο RomM.';

  @override
  String get rommLinkAccount => 'Σύνδεση λογαριασμού RomM';

  @override
  String get rommLinkInstructions =>
      'Συνδεθείτε στο RomM και εισαγάγετε αυτόν τον κωδικό για να συνδέσετε τον λογαριασμό σας.';

  @override
  String rommLinkScanOrVisit(String url) {
    return 'Σαρώστε τον κωδικό QR με το τηλέφωνό σας ή μεταβείτε στο $url';
  }

  @override
  String get rommOpen => 'Άνοιγμα RomM';

  @override
  String get rommWaitingForApproval =>
      'Αναμονή έγκρισης του κωδικού στο RomM...';

  @override
  String rommLinkedAs(String username) {
    return 'Συνδεδεμένος λογαριασμός: $username';
  }

  @override
  String get rommLinked => 'Ο λογαριασμός σας στο RomM είναι συνδεδεμένος.';

  @override
  String get rommUnlinkNote =>
      'Με την αποσύνδεση, το Moonfin σταματά να χρησιμοποιεί το κλειδί σας για το RomM. Το κλειδί παραμένει στο RomM μέχρι να το αφαιρέσετε από τα διακριτικά API σας εκεί.';

  @override
  String get rommUnlink => 'Αποσύνδεση';

  @override
  String get rommLinkExpired =>
      'Ο κωδικός έληξε πριν εγκριθεί. Επαναλάβετε τη σύνδεση για να λάβετε νέο.';

  @override
  String get rommLinkDenied => 'Η σύνδεση απορρίφθηκε στο RomM.';

  @override
  String get rommUnreachable =>
      'Το Moonfin δεν μπόρεσε να επικοινωνήσει με το RomM. Δοκιμάστε ξανά σε λίγο.';

  @override
  String get rommNotAvailable =>
      'Αυτός ο διακομιστής δεν διαθέτει βιβλιοθήκη RomM.';

  @override
  String get rommAccountLoadFailed =>
      'Δεν ήταν δυνατή η φόρτωση του λογαριασμού σας στο RomM.';

  @override
  String get reviews => 'Κριτικές';

  @override
  String get detailSectionReviews => 'Κριτικές';

  @override
  String spotlightReviewsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count κριτικές',
      one: '1 κριτική',
    );
    return '$_temp0';
  }

  @override
  String get readOnTmdb => 'Ανάγνωση στο TMDB';

  @override
  String get addServerButtonSubtitle =>
      'Με διεύθυνση ή με λογαριασμό Plex ή Emby Connect';

  @override
  String get addServerChooseHow => 'Επιλέξτε πώς θέλετε να συνδεθείτε.';

  @override
  String get addServerAddressChoice =>
      'Jellyfin, Emby ή Silo στο δίκτυό σας ή στο διαδίκτυο';

  @override
  String get addServerPlexChoice =>
      'Χρησιμοποιήστε τον λογαριασμό σας Plex για να βρείτε τους διακομιστές του';

  @override
  String get addServerAddressHelp =>
      'Η ίδια διεύθυνση που θα ανοίγατε σε πρόγραμμα περιήγησης, συμπεριλαμβανομένης της θύρας.';

  @override
  String get addServerDetectNote =>
      'Λειτουργεί με Jellyfin, Emby και Silo. Μια διεύθυνση Plex ανοίγει την είσοδο στο Plex.';

  @override
  String addServerChecking(String address) {
    return 'Έλεγχος της διεύθυνσης $address';
  }

  @override
  String get addServerUnreachableDetail =>
      'Ελέγξτε τη διεύθυνση και τη θύρα και βεβαιωθείτε ότι ο διακομιστής εκτελείται.';

  @override
  String get addServerFound => 'Βρέθηκε διακομιστής';

  @override
  String get addServerFoundNote =>
      'Συνεχίστε για να επιλέξετε ποιος συνδέεται.';

  @override
  String get addServerUseDifferentAddress => 'Χρήση διαφορετικής διεύθυνσης';

  @override
  String musicArtistCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count καλλιτέχνες',
      one: '1 καλλιτέχνης',
    );
    return '$_temp0';
  }

  @override
  String musicSongCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count τραγούδια',
      one: '1 τραγούδι',
    );
    return '$_temp0';
  }

  @override
  String musicPlaylistCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count λίστες αναπαραγωγής',
      one: '1 λίστα αναπαραγωγής',
    );
    return '$_temp0';
  }

  @override
  String musicPlayCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count αναπαραγωγές',
      one: '1 αναπαραγωγή',
    );
    return '$_temp0';
  }

  @override
  String get allArtists => 'Όλοι οι καλλιτέχνες';

  @override
  String get libraryZToA => 'Ω έως Α';

  @override
  String get musicSortYear => 'Έτος';

  @override
  String get musicFilter => 'Φίλτρο';

  @override
  String get musicGenreFilterTitle => 'Φιλτράρισμα κατά είδος';

  @override
  String get openAlbum => 'Άνοιγμα άλμπουμ';

  @override
  String get openPlaylist => 'Άνοιγμα λίστας αναπαραγωγής';

  @override
  String get allSongsAToZ => 'Όλα τα τραγούδια Α έως Ω';

  @override
  String get musicMix => 'Mix';

  @override
  String get musicMixEverything => 'Όλα';

  @override
  String get musicMixEverythingSubtitle => '300 τραγούδια σε τυχαία σειρά';

  @override
  String get mostPlayed => 'Περισσότερες αναπαραγωγές';

  @override
  String get musicMixMostPlayedSubtitle => 'Τα κορυφαία 100 σας';

  @override
  String get musicMixFreshArrivals => 'Νέες αφίξεις';

  @override
  String get musicMixFreshArrivalsSubtitle => 'Τα 100 πιο πρόσφατα τραγούδια';

  @override
  String get musicMixRediscover => 'Ανακαλύψτε ξανά';

  @override
  String get musicMixRediscoverSubtitle =>
      'Αγαπημένα που δεν έχετε ακούσει πρόσφατα';

  @override
  String get musicSortMostAlbums => 'Περισσότερα άλμπουμ';

  @override
  String bookSeriesPosition(int index, int total) {
    return 'Βιβλίο $index από $total';
  }

  @override
  String bookFavoriteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count αγαπημένα',
      one: '1 αγαπημένο',
    );
    return '$_temp0';
  }

  @override
  String get bookSortZToA => 'Ω έως Α';

  @override
  String get bookSortMostTitles => 'Περισσότεροι τίτλοι';

  @override
  String get bookSurpriseMe => 'Εκπλήξτε με';

  @override
  String get bookShuffleAudiobooks => 'Τυχαία αναπαραγωγή ηχητικών βιβλίων';

  @override
  String get bookStartReading => 'Έναρξη ανάγνωσης';

  @override
  String get bookOtherBooks => 'Άλλα βιβλία';

  @override
  String get bookDiscoverSearchBooks => 'Αναζήτηση στο Open Library';

  @override
  String get bookDiscoverSearchAudiobooks => 'Αναζήτηση στο LibriVox';

  @override
  String get bookDiscoverFeatured => 'Προτεινόμενο';

  @override
  String get bookReaderControlsAutoHide => 'Τα χειριστήρια κρύβονται αυτόματα';

  @override
  String get bookReaderControlsStayVisible => 'Τα χειριστήρια παραμένουν ορατά';

  @override
  String get settingsLivePreview => 'Ζωντανή προεπισκόπηση';

  @override
  String get settingsHide => 'Hide settings';

  @override
  String get settingsShow => 'Show settings';

  @override
  String settingsPreviewShowsOn(String screen) {
    return 'Εμφανίζεται στην προεπισκόπηση «$screen»';
  }

  @override
  String get settingsPreviewNotShown => 'Δεν εμφανίζεται στην προεπισκόπηση';

  @override
  String settingsPreviewAudioRowsOffInHomeRows(String group, String disabled) {
    return 'Τα Άλμπουμ, οι Καλλιτέχνες και οι Λίστες αναπαραγωγής ήχου είναι όλα απενεργοποιημένα. Για να εμφανίσετε κάποιο από αυτά, μεταβείτε στις Γραμμές, ανοίξτε το «$group» στην ενότητα «$disabled» και ενεργοποιήστε το.';
  }

  @override
  String settingsPreviewAudioRowsOffInHomeRowsSwitchOff(
    String setting,
    String group,
    String disabled,
  ) {
    return 'Για να βλέπετε Άλμπουμ, Καλλιτέχνες ή Λίστες αναπαραγωγής ήχου στην Αρχική, ενεργοποιήστε πρώτα την επιλογή «$setting». Έπειτα, μεταβείτε στις Γραμμές, ανοίξτε το «$group» στην ενότητα «$disabled» και ενεργοποιήστε κάποιο από αυτά.';
  }

  @override
  String settingsPreviewCollectionsOffInHomeRows(
    String group,
    String disabled,
  ) {
    return 'Η γραμμή «Συλλογές» είναι απενεργοποιημένη. Για να την εμφανίσετε, μεταβείτε στις Γραμμές, ανοίξτε την ομάδα $group στην ενότητα $disabled και ενεργοποιήστε την.';
  }

  @override
  String settingsPreviewCollectionsOffInHomeRowsSwitchOff(
    String setting,
    String group,
    String disabled,
  ) {
    return 'Για να βλέπετε τη γραμμή «Συλλογές» στην Αρχική, ενεργοποιήστε πρώτα τη ρύθμιση $setting. Στη συνέχεια, μεταβείτε στις Γραμμές, ανοίξτε την ομάδα $group στην ενότητα $disabled και ενεργοποιήστε την.';
  }

  @override
  String get settingsPreviewRowsOffInKidsMode =>
      'Η Παιδική λειτουργία αποκρύπτει αυτές τις γραμμές από την Αρχική, οπότε αυτές οι ρυθμίσεις δεν την επηρεάζουν.';

  @override
  String settingsPreviewNeedsRowInRows(String disabled) {
    return 'Ενεργοποιήστε μια γραμμή στις «Γραμμές», στην ενότητα «$disabled»';
  }

  @override
  String settingsPreviewNeedsSwitchAndRow(String setting) {
    return 'Ενεργοποιήστε τη ρύθμιση $setting και μετά ενεργοποιήστε μια γραμμή στις Γραμμές';
  }

  @override
  String get settingsPreviewKeptOffByKidsMode =>
      'Η Παιδική λειτουργία το αποκρύπτει από την Αρχική';

  @override
  String get settingsPreviewAudioRowsEmpty =>
      'Δεν υπάρχει μουσική για εμφάνιση, οπότε η Αρχική παραλείπει αυτές τις γραμμές.';

  @override
  String get settingsPreviewRowsEmpty =>
      'Δεν υπάρχει περιεχόμενο για εμφάνιση σε αυτές τις γραμμές, οπότε η Αρχική τις παραλείπει.';

  @override
  String get settingsPreviewCollectionsEmpty =>
      'Δεν υπάρχουν συλλογές για εμφάνιση, οπότε η Αρχική παραλείπει αυτή τη γραμμή.';

  @override
  String get settingsPreviewShowEpisodesNote =>
      'Αυτό αλλάζει μόνο τις γραμμές για μια μεμονωμένη συλλογή που έχει προστεθεί στις Γραμμές. Η γραμμή «Συλλογές» παραμένει ίδια.';

  @override
  String get settingsPreviewSaved => 'Αποθηκεύτηκε';

  @override
  String get smartSearch => 'Έξυπνη αναζήτηση';

  @override
  String smartSearchOnSeerr(String seerr) {
    return 'Έξυπνη αναζήτηση στο $seerr';
  }

  @override
  String get calendar => 'Ημερολόγιο';

  @override
  String get showCalendarButton => 'Εμφάνιση κουμπιού ημερολογίου';

  @override
  String get showCalendarButtonSubtitle =>
      'Εμφάνιση του ημερολογίου με τα επερχόμενα επεισόδια και τις ταινίες στη γραμμή πλοήγησης';

  @override
  String get calendarFullCalendar => 'Πλήρες ημερολόγιο';

  @override
  String get calendarUpcoming => 'Προσεχώς';

  @override
  String get calendarRecentlyAired => 'Πρόσφατες κυκλοφορίες';

  @override
  String get calendarRemindMe => 'Υπενθύμισέ μου';

  @override
  String get calendarReminderSet => 'Ορίστηκε υπενθύμιση';

  @override
  String get calendarReminderFailed =>
      'Δεν ήταν δυνατή η αποθήκευση της υπενθύμισης';

  @override
  String get calendarReadyToWatch => 'Έτοιμα για προβολή';

  @override
  String get calendarComingUpThisWeek => 'Επερχόμενα αυτή την εβδομάδα';

  @override
  String get calendarNothingUpcoming => 'Δεν υπάρχει τίποτα προσεχώς';

  @override
  String get calendarNothingRecent => 'Δεν προβλήθηκε τίποτα πρόσφατα';

  @override
  String get calendarEmptyDay => 'Τίποτα αυτήν την ημέρα';

  @override
  String get calendarStartsIn => 'Ξεκινά σε';

  @override
  String get calendarUnitDays => 'ημέρες';

  @override
  String get calendarUnitHours => 'ώρ';

  @override
  String get calendarUnitMinutes => 'λεπ';

  @override
  String calendarDayAtTime(String day, String time) {
    return '$day στις $time';
  }

  @override
  String get calendarAllDay => 'Ολοήμερο';

  @override
  String get calendarBadgeSeriesPremiere => 'Πρεμιέρα σειράς';

  @override
  String get calendarBadgeSeasonPremiere => 'Νέος κύκλος';

  @override
  String get calendarBadgeSeasonFinale => 'Φινάλε';

  @override
  String get calendarBadgeMidseasonFinale => 'Φινάλε μέσου κύκλου';

  @override
  String get calendarBadgeSeriesFinale => 'Φινάλε σειράς';

  @override
  String get calendarBadgeNew => 'ΝΕΟ';

  @override
  String get calendarStatusInLibrary => 'Στη βιβλιοθήκη';

  @override
  String get calendarNotMonitored => 'Δεν παρακολουθείται';

  @override
  String get calendarMovieDetails => 'Λεπτομέρειες ταινίας';

  @override
  String get calendarProblemAdminsOnly =>
      'Το ημερολόγιο είναι διαθέσιμο μόνο στους διαχειριστές αυτού του διακομιστή.';

  @override
  String get calendarProblemNeedsSeerr =>
      'Ένας διαχειριστής πρέπει να συνδεθεί στο Seerr μέσω του Moonfin για να φορτώσει το ημερολόγιο.';

  @override
  String get calendarProblemNotConfigured =>
      'Δεν έχει συνδεθεί ακόμα διακομιστής Sonarr ή Radarr.';

  @override
  String get calendarProblemFailed =>
      'Δεν ήταν δυνατή η φόρτωση του ημερολογίου.';

  @override
  String get calendarSettingsSubtitle =>
      'Στιλ, φίλτρα και ενέργειες για το ημερολόγιο';

  @override
  String get calendarSettingsView => 'Θέα';

  @override
  String get calendarSettingsStyle => 'Στιλ ημερολογίου';

  @override
  String get calendarSettingsStyleDescription =>
      'Τι ανοίγει το κουμπί «Ημερολόγιο». Ο πλήρης μήνας απέχει ένα πάτημα και στις δύο περιπτώσεις.';

  @override
  String get calendarSettingsStyleAgenda => 'Ατζέντα';

  @override
  String get calendarSettingsStyleCountdown => 'Αντίστροφη μέτρηση';

  @override
  String get calendarSettingsWeekStart => 'Έναρξη εβδομάδας';

  @override
  String get calendarSettingsWhatShows => 'Τι εμφανίζεται';

  @override
  String get calendarSettingsScope => 'Εμφάνιση';

  @override
  String get calendarSettingsScopeDescription =>
      'Η επιλογή «Οι σειρές μου» κρατά τις σειρές που προσθέσατε στα αγαπημένα ή αρχίσατε να παρακολουθείτε';

  @override
  String get calendarSettingsScopeEverything => 'Όλα';

  @override
  String get calendarSettingsScopeMyShows => 'Οι σειρές μου';

  @override
  String get calendarSettingsUnmonitored => 'Συμπερίληψη μη παρακολουθούμενων';

  @override
  String get calendarSettingsUnmonitoredSubtitle =>
      'Εμφανίζει επίσης επεισόδια και ταινίες που δεν έχουν οριστεί για λήψη στο Sonarr και το Radarr';

  @override
  String get calendarSettingsSpecials => 'Ειδικά';

  @override
  String get calendarSettingsSpecialsSubtitle =>
      'Επεισόδια κύκλου 0, όπως έξτρα και εορταστικά αφιερώματα';

  @override
  String get calendarSettingsBadges => 'Ετικέτες πρεμιέρας και φινάλε';

  @override
  String get calendarSettingsBadgesSubtitle =>
      'Επισήμανση πρεμιερών, φινάλε και νέων κύκλων';

  @override
  String get calendarSettingsColorBy => 'Χρωματισμός κατά';

  @override
  String get calendarSettingsColorByDescription =>
      'Ο τύπος ξεχωρίζει τα επεισόδια από τις ταινίες. Η κατάσταση δείχνει τι υπάρχει στη βιβλιοθήκη σας, τι έρχεται ή τι λείπει.';

  @override
  String get calendarSettingsColorByType => 'Τύπος';

  @override
  String get calendarSettingsImageType => 'Εικόνα κάρτας';

  @override
  String get calendarSettingsImageTypeDescription =>
      'Η εικόνα στις γραμμές αντίστροφης μέτρησης';

  @override
  String get calendarSettingsSpoilerSafe => 'Χωρίς spoiler';

  @override
  String get calendarSettingsSpoilerSafeSubtitle =>
      'Απόκρυψη τίτλων και στιγμιοτύπων επεισοδίων για σειρές στις οποίες έχετε μείνει πίσω';

  @override
  String get calendarSettingsActions => 'Δράσεις';

  @override
  String get calendarSettingsSelectAction => 'Επιλογή στοιχείου';

  @override
  String get calendarSettingsSelectActionDescription =>
      'Τι κάνει το πάτημα του OK ή το άγγιγμα σε κάτι που υπάρχει ήδη στη βιβλιοθήκη σας';

  @override
  String get calendarSettingsSelectDetails => 'Άνοιγμα λεπτομερειών';

  @override
  String get calendarSettingsSelectPlay =>
      'Αναπαραγωγή αν υπάρχει στη βιβλιοθήκη';

  @override
  String get calendarSettingsRequestButton => 'Κουμπί αιτήματος';

  @override
  String get calendarSettingsRequestButtonSubtitle =>
      'Εμφάνιση του κουμπιού αιτήματος Seerr σε ταινίες και κύκλους που λείπουν';

  @override
  String get calendarSettingsReminders => 'Υπενθυμίσεις';

  @override
  String get calendarSettingsRemindersSubtitle =>
      'Εμφάνιση του «Υπενθύμισέ μου», που στέλνει ειδοποίηση όταν ένας τίτλος προστεθεί στη βιβλιοθήκη σας';

  @override
  String get calendarRowSeeAll => 'Κάρτα «Προβολή όλων»';

  @override
  String get calendarRowSeeAllSubtitle =>
      'Προσθήκη κάρτας στο τέλος των γραμμών επερχομένων που ανοίγει το ημερολόγιο';

  @override
  String get showNextAirDate => 'Ημερομηνία επόμενης προβολής στο τέλος';

  @override
  String get showNextAirDateSubtitle =>
      'Όταν το επόμενο επεισόδιο δεν υπάρχει ακόμη στη βιβλιοθήκη σας, η κάρτα τέλους επεισοδίου δείχνει πότε προβάλλεται';

  @override
  String get afterHoursTitle => 'After Hours';

  @override
  String get afterHoursUnlocked => 'Το After Hours ξεκλειδώθηκε';

  @override
  String afterHoursPressesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ακόμα πατήματα',
      one: '1 ακόμα πάτημα',
    );
    return '$_temp0';
  }

  @override
  String afterHoursTapsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ακόμα αγγίγματα',
      one: '1 ακόμα άγγιγμα',
    );
    return '$_temp0';
  }

  @override
  String get afterHoursPlay => 'Αναπαραγωγή';

  @override
  String get afterHoursLeaderboards => 'Πίνακες κατάταξης';

  @override
  String get afterHoursTop3 => 'Κορυφαία 3';

  @override
  String afterHoursScoresFrom(String server) {
    return 'Σκορ από $server';
  }

  @override
  String get afterHoursScoresOnDevice => 'Σκορ σε αυτή τη συσκευή';

  @override
  String get afterHoursGameOver => 'Τέλος παιχνιδιού';

  @override
  String afterHoursNewRank(int rank) {
    return 'Νέα θέση #$rank στον πίνακα';
  }

  @override
  String get afterHoursPlayAgain => 'Παίξτε ξανά';

  @override
  String get afterHoursBackToArcade => 'Επιστροφή στο arcade';

  @override
  String get afterHoursArcade => 'Arcade';

  @override
  String get afterHoursLandscapeNote =>
      'Περιστρέφεται σε οριζόντια προβολή όσο παίζετε';

  @override
  String get afterHoursTouch => 'Αφή';

  @override
  String get afterHoursNewTag => 'ΝΕΟ';

  @override
  String get afterHoursNoScores => 'Δεν υπάρχουν σκορ ακόμα';

  @override
  String get afterHoursPerfect => 'ΤΕΛΕΙΟ';

  @override
  String get afterHoursBoxSet => 'ΚΑΣΕΤΙΝΑ';

  @override
  String get afterHoursBufferRun => 'Buffer Run';

  @override
  String get afterHoursBufferRunGenre =>
      'Endless runner με αναστροφή βαρύτητας';

  @override
  String get afterHoursBufferRunPitch =>
      'Ο δρομέας της οθόνης φόρτωσης έχει επιτέλους πού να τρέξει. Με διπλό άλμα, η βαρύτητα τον αναποδογυρίζει στο ταβάνι.';

  @override
  String get afterHoursBufferRunRemote =>
      'OK: άλμα, ξανά στον αέρα για αναστροφή. Κάτω: ολίσθηση. Στο ταβάνι, Πάνω/Κάτω αλλάζουν.';

  @override
  String get afterHoursBufferRunTouch =>
      'Αγγίξτε για άλμα, ξανά στον αέρα για αναστροφή. Σύρετε προς την πλευρά σας για ολίσθηση.';

  @override
  String get afterHoursFastForward => 'Fast Forward';

  @override
  String get afterHoursFastForwardGenre => 'Runner τριών λωρίδων';

  @override
  String get afterHoursFastForwardPitch =>
      'Ένα σπριντ σε τρεις διαδρόμους του φουαγιέ. Πηδήξτε τα χαμηλά εμπόδια και θυμηθείτε πως τα καρότσια ποπ κορν δεν κάνουν στην άκρη για κανέναν.';

  @override
  String get afterHoursFastForwardRemote =>
      'Πάνω και Κάτω αλλάζουν λωρίδα. OK για άλμα.';

  @override
  String get afterHoursFastForwardTouch =>
      'Σύρετε πάνω ή κάτω για αλλαγή λωρίδας. Αγγίξτε για άλμα.';

  @override
  String get afterHoursCableCrawl => 'Cable Crawl';

  @override
  String get afterHoursCableCrawlGenre => 'Φιδάκι σε πλέγμα';

  @override
  String get afterHoursCableCrawlPitch =>
      'Οδηγήστε ένα καλώδιο HDMI πίσω από το έπιπλο της τηλεόρασης και συνδέστε το στο σήμα. Κάθε γραμμή σήματος το μεγαλώνει.';

  @override
  String get afterHoursCableCrawlRemote =>
      'Τα βέλη στρίβουν. Το καλώδιο δεν σταματά ποτέ.';

  @override
  String get afterHoursCableCrawlTouch => 'Σύρετε για στροφή.';

  @override
  String get afterHoursCaseStack => 'Case Stack';

  @override
  String get afterHoursCaseStackGenre => 'Παιχνίδι στοίβαξης με ένα κουμπί';

  @override
  String get afterHoursCaseStackPitch =>
      'Χτίστε έναν πύργο μέχρι το ράφι από θήκες Blu-ray, καθεμία με έναν τίτλο από τη βιβλιοθήκη σας. Ό,τι προεξέχει κόβεται, οπότε προσγειώστε τες με ακρίβεια.';

  @override
  String get afterHoursCaseStackRemote => 'Το OK ρίχνει τη θήκη.';

  @override
  String get afterHoursCaseStackTouch =>
      'Αγγίξτε οπουδήποτε για να την αφήσετε.';

  @override
  String get afterHoursPixelPurge => 'Pixel Purge';

  @override
  String get afterHoursPixelPurgeGenre => 'Brick breaker με ρακέτα';

  @override
  String get afterHoursPixelPurgePitch =>
      'Μια κακή κωδικοποίηση γέμισε την εικόνα με πιξελιασμένα τετράγωνα που κατεβαίνουν λίγο κάθε δευτερόλεπτο. Κάντε το κουμπί αναπαραγωγής να αναπηδά στη γραμμή προόδου για να τα καθαρίσετε προτού τη φτάσουν.';

  @override
  String get afterHoursPixelPurgeRemote =>
      'Με Αριστερά και Δεξιά κινείτε τη μπάρα. Η μπάλα ξεκινά μόνη της.';

  @override
  String get afterHoursPixelPurgeTouch =>
      'Σύρετε για να μετακινήσετε τη μπάρα.';

  @override
  String get afterHoursHowToPlay => 'Πώς παίζεται';

  @override
  String get afterHoursStart => 'Έναρξη';

  @override
  String get afterHoursBackToGame => 'Επιστροφή στο παιχνίδι';

  @override
  String get afterHoursEnemies => 'Εχθροί';

  @override
  String get afterHoursObstacles => 'Εμπόδια';

  @override
  String get afterHoursPowerups => 'Ενισχύσεις';

  @override
  String get afterHoursCastShieldLine => 'Ασπίδα που αντέχει ένα χτύπημα.';

  @override
  String get afterHoursCastPointsLine => '25 πόντοι το καθένα.';

  @override
  String get afterHoursCastLagBat => 'Νυχτερίδα Lag';

  @override
  String get afterHoursCastLagBatLine =>
      'Εφορμά στο ύψος του κεφαλιού. Γλιστρήστε από κάτω.';

  @override
  String get afterHoursCastGremlin => 'Γκρέμλιν παρασίτων';

  @override
  String get afterHoursCastGremlinLine =>
      'Χοροπηδά στο πάτωμα ή το ταβάνι προς εσάς. Πηδήξτε το.';

  @override
  String get afterHoursCastCable => 'Κουλούρα καλωδίου';

  @override
  String get afterHoursCastCableLine =>
      'Χαμηλά στο πάτωμα ή το ταβάνι. Πηδήξτε την.';

  @override
  String get afterHoursCastBanner => 'Μπάνερ buffering';

  @override
  String get afterHoursCastBannerLine =>
      'Γλιστρήστε από κάτω. Από την άλλη, ο στύλος είναι τοίχος.';

  @override
  String get afterHoursCastSkipIntro => 'Παράλειψη εισαγωγής';

  @override
  String get afterHoursCastSkipIntroLine =>
      'Τρία δευτερόλεπτα εφόρμησης που διαλύουν τα πάντα.';

  @override
  String get afterHoursCastPopcorn => 'Ποπ κορν';

  @override
  String get afterHoursCastRollingReel => 'Αδέσποτη μπομπίνα';

  @override
  String get afterHoursCastRollingReelLine =>
      'Κυλά στη λωρίδα σας πιο γρήγορα από εσάς. Πηδήξτε την.';

  @override
  String get afterHoursCastUsher => 'Ταξιθέτης';

  @override
  String get afterHoursCastUsherLine =>
      'Έρχεται προς εσάς και αλλάζει λωρίδα μία φορά.';

  @override
  String get afterHoursCastVelvetRope => 'Βελούδινο σκοινί';

  @override
  String get afterHoursCastVelvetRopeLine =>
      'Χαμηλό. Πηδήξτε το ή αλλάξτε λωρίδα.';

  @override
  String get afterHoursCastPopcornCart => 'Καρότσι ποπ κορν';

  @override
  String get afterHoursCastPopcornCartLine =>
      'Πολύ ψηλό για άλμα. Αλλάξτε λωρίδα.';

  @override
  String get afterHoursCastFrontRowPass => 'Πάσο πρώτης σειράς';

  @override
  String get afterHoursCastMagnet => 'Μαγνήτης';

  @override
  String get afterHoursCastMagnetLine =>
      'Τραβά εισιτήρια από κάθε λωρίδα για οκτώ δευτερόλεπτα.';

  @override
  String get afterHoursCastTicket => 'Εισιτήριο';

  @override
  String get afterHoursCastBug => 'Έντομο παρεμβολών';

  @override
  String get afterHoursCastBugLine => 'Περιπλανιέται τυχαία.';

  @override
  String get afterHoursCastTangle => 'Κουβάρι';

  @override
  String get afterHoursCastTangleLine => 'Κυνηγά αργά το βύσμα σας.';

  @override
  String get afterHoursCastStatic => 'Στατικό';

  @override
  String get afterHoursCastStaticLine =>
      'Νεκρό κελί. Εμφανίζεται ένα ανά τρία σήματα.';

  @override
  String get afterHoursCastBrick => 'Τροφοδοτικό';

  @override
  String get afterHoursCastBrickLine => 'Ένα μπλοκ 2×2 ανά πέντε σήματα.';

  @override
  String get afterHoursCastGhost => 'Φάντασμα';

  @override
  String get afterHoursCastGhostLine =>
      'Διαπερνάτε τα πάντα για 5 δευτ., εκτός από το όριο.';

  @override
  String get afterHoursCastSnip => 'Ψαλίδισμα';

  @override
  String get afterHoursCastSnipLine =>
      'Κόβει το καλώδιο στη μέση για επιπλέον πόντους.';

  @override
  String get afterHoursCastSignal => 'Σήμα';

  @override
  String get afterHoursCastSignalLine => 'Πόντοι και δύο επιπλέον τμήματα.';

  @override
  String get afterHoursCastShelfCat => 'Γάτα ραφιού';

  @override
  String get afterHoursCastShelfCatLine =>
      'Χτυπά μια θήκη καθώς μπαίνει και την επιταχύνει.';

  @override
  String get afterHoursCastBluCase => 'Θήκη Blu-ray';

  @override
  String get afterHoursCastBluCaseLine =>
      'Τίτλος της βιβλιοθήκης σας. Ό,τι προεξέχει κόβεται.';

  @override
  String get afterHoursCastSteelbook => 'Steelbook';

  @override
  String get afterHoursCastSteelbookLine =>
      'Κάθε δέκατη θήκη. Γλιστράει πολύ πιο γρήγορα.';

  @override
  String get afterHoursCastPerfect => 'Τέλεια πτώση';

  @override
  String get afterHoursCastPerfectLine =>
      'Αν πέσει ακριβώς στη θέση της, η στοίβα φαρδαίνει λίγο.';

  @override
  String get afterHoursCastBoxSet => 'Κασετίνα';

  @override
  String get afterHoursCastBoxSetLine =>
      'Τρεις τέλειες πτώσεις στη σειρά φαρδαίνουν πολύ τη στοίβα.';

  @override
  String get afterHoursCastDeadPixel => 'Νεκρό pixel';

  @override
  String get afterHoursCastDeadPixelLine =>
      'Πέφτει από σπασμένα μπλοκ. Αν το πιάσετε, μικραίνει η μπάρα.';

  @override
  String get afterHoursCastMacroblock => 'Macroblock';

  @override
  String get afterHoursCastMacroblockLine => 'Καθαρίζει με ένα χτύπημα.';

  @override
  String get afterHoursCastKeyframe => 'Keyframe';

  @override
  String get afterHoursCastKeyframeLine =>
      'Αντέχει τρία χτυπήματα και ρίχνει ενίσχυση.';

  @override
  String get afterHoursCastHdrLine =>
      'Διπλά φαρδιά μπάρα προόδου για 8 δευτερόλεπτα.';

  @override
  String get afterHoursCastBufferNet => 'Buffer';

  @override
  String get afterHoursCastBufferNetLine =>
      'Δίχτυ κάτω από την μπάρα που σώζει μία αστοχία.';

  @override
  String get afterHoursBufferRunCardTouch =>
      'Άλμα: άγγιγμα (ξανά για αναστροφή). Ολίσθηση: σύρσιμο προς την πλευρά σας.';

  @override
  String get afterHoursPixelPurgeCardRemote =>
      'Αριστερά και Δεξιά μετακινούν την μπάρα προόδου.';

  @override
  String get remoteMediaNotificationTitle =>
      'Ειδοποίηση απομακρυσμένης αναπαραγωγής';

  @override
  String get remoteMediaNotificationSubtitle =>
      'Εμφάνιση στοιχείων ελέγχου πολυμέσων συστήματος όταν παρακολουθείτε σε άλλη συσκευή';

  @override
  String get remoteActivityWatching => 'Παρακολουθείτε στο Moonfin';

  @override
  String get remoteActivityListening => 'Ακούτε στο Moonfin';

  @override
  String get clickpadSeeking => 'Μεταπήδηση με clickpad';

  @override
  String get clickpadSeekingDescription =>
      'Πότε το Αριστερά, το Δεξιά και το σύρσιμο στο touchpad μπορούν να μετακινούν τη θέση αναπαραγωγής. Διαφορετικά, το πρώτο πάτημα εμφανίζει τα στοιχεία ελέγχου.';

  @override
  String get clickpadSeekingControlsVisible =>
      'Όταν εμφανίζονται τα στοιχεία ελέγχου';

  @override
  String get clickpadSeekingPausedOnly => 'Μόνο σε παύση';

  @override
  String get topNavbarStyle => 'Στιλ επάνω γραμμής';

  @override
  String get topNavbarStyleClassic => 'Κλασικό';

  @override
  String get topNavbarStyleTabline => 'Γραμμή καρτελών';

  @override
  String get topNavbarStyleAtlas => 'Άτλας';

  @override
  String get topNavbarStyleClassicHint => 'Η τυπική γραμμή';

  @override
  String get topNavbarStyleTablineHint =>
      'Καρτέλες κειμένου με υπογράμμιση, χωρίς πλαίσιο';

  @override
  String get topNavbarStyleAtlasHint =>
      'Οι καρτέλες ανοίγουν πλαίσιο με συντομεύσεις και εικόνες';

  @override
  String get sidebarStyle => 'Στιλ πλευρικής γραμμής';

  @override
  String get sidebarStyleClassic => 'Κλασικό';

  @override
  String get sidebarStyleReel => 'Τροχός';

  @override
  String get sidebarStyleMosaic => 'Μωσαϊκό';

  @override
  String get sidebarStyleClassicHint => 'Η τυπική πλευρική γραμμή';

  @override
  String get sidebarStyleReelHint =>
      'Τροχός που περιστρέφεται ανάμεσα στους προορισμούς';

  @override
  String get sidebarStyleMosaicHint =>
      'Πλαίσιο πλακιδίων με εικόνες βιβλιοθηκών';

  @override
  String navContinueIn(String section) {
    return 'Συνέχεια σε: $section';
  }

  @override
  String navFeatured(String title) {
    return 'Προτεινόμενο: $title';
  }

  @override
  String get navOpenMenu => 'Άνοιγμα μενού';

  @override
  String get navReelSwipeHint =>
      'Σύρετε για περιστροφή, αγγίξτε στο κέντρο για επιλογή';

  @override
  String siloSectionBecauseYouEnjoy(String genres) {
    return 'Επειδή απολαμβάνετε: $genres';
  }

  @override
  String get siloSectionBecauseYouWatched => 'Επειδή παρακολουθήσατε';

  @override
  String siloSectionBecauseYouWatchedTitle(String title) {
    return 'Επειδή παρακολουθήσατε «$title»';
  }

  @override
  String get siloSectionForYou => 'Για εσάς';

  @override
  String get siloSectionHiddenGems => 'Κρυμμένα διαμάντια';

  @override
  String get siloSectionHighlyRatedInLibrary =>
      'Με υψηλή βαθμολογία στη βιβλιοθήκη σας';

  @override
  String get siloSectionNextInYourSeries => 'Επόμενο στις σειρές σας';

  @override
  String get siloSectionPickedFromYourHistory =>
      'Επιλεγμένα από το ιστορικό σας';

  @override
  String get siloSectionPopularOnServer => 'Δημοφιλή σε αυτόν τον διακομιστή';

  @override
  String get siloSectionProfilesLikeYouEnjoyed =>
      'Άρεσε σε προφίλ σαν το δικό σας';

  @override
  String get siloSectionRandomPicks => 'Τυχαίες επιλογές';

  @override
  String get siloSectionRecentlyAddedAudiobooks =>
      'Πρόσφατες προσθήκες ηχητικών βιβλίων';

  @override
  String get siloSectionRecentlyAddedEbooks =>
      'Πρόσφατες προσθήκες ηλεκτρονικών βιβλίων';

  @override
  String siloSectionRecentlyAddedIn(String library) {
    return 'Πρόσφατες προσθήκες: $library';
  }

  @override
  String get siloSectionRecentlyAddedManga => 'Πρόσφατες προσθήκες μάνγκα';

  @override
  String get siloSectionRecentlyAddedMovies => 'Πρόσφατες προσθήκες ταινιών';

  @override
  String get siloSectionRecentlyAddedTv => 'Πρόσφατες προσθήκες σειρών';

  @override
  String get siloSectionRecentlyReleasedAudiobooks =>
      'Πρόσφατες κυκλοφορίες ηχητικών βιβλίων';

  @override
  String get siloSectionRecentlyReleasedEbooks =>
      'Πρόσφατες κυκλοφορίες ηλεκτρονικών βιβλίων';

  @override
  String siloSectionRecentlyReleasedEpisodesIn(String library) {
    return 'Πρόσφατες κυκλοφορίες επεισοδίων: $library';
  }

  @override
  String siloSectionRecentlyReleasedIn(String library) {
    return 'Πρόσφατες κυκλοφορίες: $library';
  }

  @override
  String get siloSectionRecentlyReleasedManga => 'Πρόσφατες κυκλοφορίες μάνγκα';

  @override
  String get siloSectionRecentlyReleasedMovies =>
      'Πρόσφατες κυκλοφορίες ταινιών';

  @override
  String get siloSectionRecommendedForYou => 'Προτεινόμενα για εσάς';

  @override
  String get siloSectionReturningShows => 'Σειρές που επιστρέφουν';

  @override
  String get siloSectionSeasonalChristmasClassics =>
      'Κλασικά χριστουγεννιάτικα';

  @override
  String get siloSectionSeasonalChristmasComedies =>
      'Χριστουγεννιάτικες κωμωδίες';

  @override
  String get siloSectionSeasonalChristmasFamily => 'Οικογενειακά Χριστούγεννα';

  @override
  String get siloSectionSeasonalChristmasFavorites =>
      'Αγαπημένα των Χριστουγέννων';

  @override
  String get siloSectionSeasonalChristmasHallmark =>
      'Χριστουγεννιάτικες ταινίες Hallmark';

  @override
  String get siloSectionSeasonalChristmasRomcoms =>
      'Χριστουγεννιάτικες ρομαντικές κωμωδίες';

  @override
  String get siloSectionSeasonalEasterFaith => 'Πασχαλινές ιστορίες';

  @override
  String get siloSectionSeasonalEasterFamily => 'Πασχαλινές ταινίες';

  @override
  String get siloSectionSeasonalFamilyMovieNightFavorites =>
      'Οικογενειακά αγαπημένα';

  @override
  String get siloSectionSeasonalFamilyMovieNight =>
      'Οικογενειακή βραδιά ταινιών';

  @override
  String get siloSectionSeasonalHalloweenAnimated =>
      'Κινούμενα σχέδια Halloween';

  @override
  String get siloSectionSeasonalHalloweenFamily => 'Οικογενειακό Halloween';

  @override
  String get siloSectionSeasonalHalloweenFavorites => 'Αγαπημένα Halloween';

  @override
  String get siloSectionSeasonalHalloweenHorror => 'Τρόμος Halloween';

  @override
  String get siloSectionSeasonalHalloweenTv => 'Σειρές Halloween';

  @override
  String get siloSectionSeasonalNewYearFavorites => 'Πρωτοχρονιάτικες ταινίες';

  @override
  String get siloSectionSeasonalSaturdayMorningCartoons =>
      'Πρωινά κινούμενα σχέδια Σαββάτου';

  @override
  String get siloSectionSeasonalSaturdayMorningModern =>
      'Αγαπημένα τα πρωινά του Σαββάτου';

  @override
  String get siloSectionSeasonalSaturdayMorningNineties =>
      'Σαββατιάτικα πρωινά των 90s';

  @override
  String get siloSectionSeasonalStPatricksIrishFilm =>
      'Ιρλανδικός κινηματογράφος';

  @override
  String get siloSectionSeasonalStPatricksIrishTv => 'Ιρλανδική τηλεόραση';

  @override
  String get siloSectionSeasonalSummerBlockbusters =>
      'Καλοκαιρινές υπερπαραγωγές';

  @override
  String get siloSectionSeasonalSummerClassicSummer =>
      'Κλασικές καλοκαιρινές ταινίες';

  @override
  String get siloSectionSeasonalSummerNostalgia => 'Καλοκαιρινή νοσταλγία';

  @override
  String get siloSectionSeasonalThanksgivingFavorites =>
      'Ταινίες για την Ημέρα των Ευχαριστιών';

  @override
  String get siloSectionSeasonalThanksgivingFeelGood =>
      'Αγαπημένα που φτιάχνουν τη διάθεση';

  @override
  String get siloSectionSeasonalValentinesFavorites =>
      'Αγαπημένα Αγίου Βαλεντίνου';

  @override
  String get siloSectionSeasonalValentinesLoveStories =>
      'Κλασικές ιστορίες αγάπης';

  @override
  String get siloSectionSeasonalValentinesRomanticDramas => 'Ρομαντικά δράματα';

  @override
  String get siloSectionSeasonalValentinesRomcoms =>
      'Ρομαντικές κομεντί Αγίου Βαλεντίνου';

  @override
  String get siloSectionSeasonalPicks => 'Εποχικές επιλογές';

  @override
  String siloSectionTopGenre(String genre) {
    return 'Κορυφαία: $genre';
  }

  @override
  String get siloSectionTopPicksToday => 'Κορυφαίες επιλογές σήμερα';

  @override
  String get siloSectionTopRated => 'Κορυφαία βαθμολογία';

  @override
  String get siloSectionTopRatedMovies => 'Ταινίες με κορυφαία βαθμολογία';

  @override
  String get siloSectionTopRatedTv => 'Σειρές με κορυφαία βαθμολογία';

  @override
  String get siloSectionTrendingOnServer => 'Δημοφιλή στον διακομιστή';

  @override
  String get siloSectionTrendingThisWeek => 'Δημοφιλή αυτή την εβδομάδα';

  @override
  String get recordingsScopeMine => 'Δικές μου';

  @override
  String get recordingsScopeEveryone => 'Όλων';

  @override
  String get myRecordings => 'Οι εγγραφές μου';

  @override
  String get myRecordingsEmpty =>
      'Οι εγγραφές που προγραμματίζετε θα εμφανίζονται εδώ.';

  @override
  String get addToMyRecordings => 'Προσθήκη στις εγγραφές μου';

  @override
  String get addedToMyRecordings => 'Προστέθηκε στις εγγραφές μου';

  @override
  String get addSeriesToMyRecordings => 'Προσθήκη σειράς στις εγγραφές μου';

  @override
  String ownerRecordingOne(String name) {
    return 'Ο χρήστης $name κάνει αυτή την εγγραφή';
  }

  @override
  String ownerRecordingTwo(String first, String second) {
    return 'Οι χρήστες $first και $second κάνουν αυτή την εγγραφή';
  }

  @override
  String ownerRecordingMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count άλλοι χρήστες το εγγράφουν',
    );
    return '$_temp0';
  }

  @override
  String ownerWaitingOne(String name) {
    return 'Ο/Η $name το περιμένει επίσης';
  }

  @override
  String ownerWaitingTwo(String first, String second) {
    return '$first και $second το περιμένουν επίσης';
  }

  @override
  String ownerWaitingMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count άλλοι χρήστες το περιμένουν επίσης',
    );
    return '$_temp0';
  }

  @override
  String sharedCancelOne(String name) {
    return 'Ο/Η $name το έχει επίσης στις «Εγγραφές μου». Η ακύρωση το σταματά για όλους.';
  }

  @override
  String sharedCancelTwo(String first, String second) {
    return '$first και $second το έχουν επίσης στις «Εγγραφές μου». Η ακύρωση το σταματά για όλους.';
  }

  @override
  String sharedCancelMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count άλλοι χρήστες το έχουν επίσης στις «Εγγραφές μου». Η ακύρωση θα διακόψει την εγγραφή για όλους.',
    );
    return '$_temp0';
  }

  @override
  String sharedDeleteOne(String name) {
    return 'Ο χρήστης $name το έχει επίσης στη λίστα «Οι εγγραφές μου». Η διαγραφή το αφαιρεί για όλους.';
  }

  @override
  String sharedDeleteTwo(String first, String second) {
    return 'Οι χρήστες $first και $second το έχουν επίσης στη λίστα «Οι εγγραφές μου». Η διαγραφή το αφαιρεί για όλους.';
  }

  @override
  String sharedDeleteMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count άλλοι χρήστες το έχουν επίσης στις «Εγγραφές μου». Η διαγραφή θα αφαιρέσει την εγγραφή για όλους.',
    );
    return '$_temp0';
  }

  @override
  String get sharedKeep => 'Διατήρηση';

  @override
  String get sharedCancelForEveryone => 'Ακύρωση για όλους';

  @override
  String get sharedDeleteForEveryone => 'Διαγραφή για όλους';

  @override
  String get sharedSeriesChange =>
      'Και άλλοι χρήστες κάνουν εγγραφή αυτής της σειράς. Οι αλλαγές ισχύουν για όλους.';

  @override
  String get sharedKeepAsIs => 'Διατήρηση ως έχει';

  @override
  String get sharedChangeForEveryone => 'Αλλαγή για όλους';

  @override
  String get showOriginalTitle => 'Εμφάνιση πρωτότυπου τίτλου';

  @override
  String get showOriginalTitleDetailsDescription =>
      'Εμφάνιση του πρωτότυπου τίτλου στις σελίδες λεπτομερειών όταν διαφέρει από τον μεταφρασμένο τίτλο';

  @override
  String get showOriginalTitleLibraryDescription =>
      'Εμφάνιση του πρωτότυπου τίτλου στα στοιχεία βιβλιοθήκης όταν διαφέρει από τον μεταφρασμένο τίτλο';

  @override
  String get originalTitleModeOff => 'Ανενεργό';

  @override
  String get originalTitleModeReplace => 'Εμφάνιση πρωτότυπου τίτλου';

  @override
  String get originalTitleModeSubtitle => 'Εμφάνιση ως δευτερεύοντος τίτλου';

  @override
  String get originalTitleModeParentheses => 'Εμφάνιση σε παρένθεση';

  @override
  String get readerLayoutSingle => 'Μονή σελίδα';

  @override
  String get readerLayoutTwoPage => 'Διπλή σελίδα';

  @override
  String get readerLayoutVertical => 'Κατακόρυφη';

  @override
  String get readerRightToLeft => 'Από δεξιά προς αριστερά (manga)';

  @override
  String get readerLeftToRight => 'Από αριστερά προς τα δεξιά';

  @override
  String get readerThumbnails => 'Μικρογραφίες';

  @override
  String get readerHighlight => 'Επισήμανση';

  @override
  String get readerHighlightSaved => 'Η επισήμανση αποθηκεύτηκε';

  @override
  String get readerTextSelected => 'Επιλεγμένο κείμενο';

  @override
  String get readerSearchInDocument => 'Αναζήτηση στο έγγραφο';

  @override
  String get readerContents => 'Περιεχόμενα';

  @override
  String get readerHighlights => 'Επισημάνσεις';

  @override
  String get readerNoHighlights => 'Δεν υπάρχουν ακόμη επισημάνσεις';

  @override
  String get readerSettings => 'Ρυθμίσεις ανάγνωσης';

  @override
  String get readerThemeOriginal => 'Πρωτότυπο';

  @override
  String get readerThemePaper => 'Χαρτί';

  @override
  String get readerThemeQuiet => 'Ήρεμο';

  @override
  String get readerThemeCalm => 'Ήρεμο';

  @override
  String get readerThemeNight => 'Νύχτα';

  @override
  String get readerFontSystem => 'Σύστημα';

  @override
  String get readerFontSerif => 'Serif';

  @override
  String get readerFontSans => 'Sans';

  @override
  String get readerFontMono => 'Μονοφωνικό';

  @override
  String get readerJustify => 'Πλήρης στοίχιση';

  @override
  String get readerBold => 'Έντονα';

  @override
  String get readerScroll => 'Κύλιση';

  @override
  String get readerInvertColors => 'Αντιστροφή χρωμάτων';

  @override
  String get readerMarkRead => 'Σήμανση ως αναγνωσμένο';

  @override
  String get readerReload => 'Επαναφόρτωση';

  @override
  String get readerFontBook => 'Βιβλίο';

  @override
  String get readerLinkFailed =>
      'Δεν ήταν δυνατό το άνοιγμα αυτού του συνδέσμου';

  @override
  String get readerFitPage => 'Προσαρμογή στη σελίδα';

  @override
  String get readerFitWidth => 'Προσαρμογή στο πλάτος';

  @override
  String get readerFitHeight => 'Προσαρμογή στο ύψος';

  @override
  String get readerZoom => 'Ζουμ';

  @override
  String get readerReadNextIssue => 'Ανάγνωση επόμενου τεύχους';

  @override
  String get readerPdfWrongPassword =>
      'Αυτός ο κωδικός πρόσβασης δεν ανοίγει αυτό το PDF';

  @override
  String get shufflePickBadge => 'ΒΟΗΘΕΙΑ ΕΠΙΛΟΓΗΣ';

  @override
  String shufflePickProgress(int current, int total) {
    return 'Ερώτηση $current από $total';
  }

  @override
  String shufflePickProgressShort(int current, int total) {
    return '$current από $total';
  }

  @override
  String get shufflePickYourAnswers => 'ΟΙ ΑΠΑΝΤΗΣΕΙΣ ΣΑΣ';

  @override
  String get shufflePickChange => 'Αλλαγή';

  @override
  String shufflePickQuestionCaption(int number) {
    return 'ΕΡΩΤΗΣΗ $number';
  }

  @override
  String get shufflePickTypeTitle => 'Ταινία ή σειρά;';

  @override
  String get shufflePickTypeSub => 'Επιλέξτε ένα ή αφήστε και τα δύο.';

  @override
  String get shufflePickMovie => 'Ταινία';

  @override
  String get shufflePickShow => 'Σειρά';

  @override
  String get shufflePickEither => 'Οποιοδήποτε';

  @override
  String get shufflePickAnythingGoes => 'Όλα δεκτά';

  @override
  String get shufflePickMovieOrShow => 'Ταινία ή σειρά';

  @override
  String shufflePickMovieCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ταινίες',
      one: '1 ταινία',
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
      other: '$countString σειρές',
      one: '1 σειρά',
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
      other: '$countString τίτλοι',
      one: '1 τίτλος',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickLibraryTitle => 'Ποια βιβλιοθήκη;';

  @override
  String get shufflePickLibrarySubMovies =>
      'Εμφανίζονται μόνο βιβλιοθήκες με ταινίες.';

  @override
  String get shufflePickLibrarySubShows =>
      'Εμφανίζονται μόνο βιβλιοθήκες με σειρές.';

  @override
  String get shufflePickLibrarySubBoth =>
      'Εμφανίζονται μόνο βιβλιοθήκες με ταινίες ή σειρές.';

  @override
  String get shufflePickAllLibraries => 'Όλες οι βιβλιοθήκες';

  @override
  String get shufflePickGenreTitle => 'Έχετε κάποιο είδος κατά νου;';

  @override
  String get shufflePickGenreSub => 'Επιλέξτε ένα ή αφήστε το ανοιχτό.';

  @override
  String get shufflePickAnyGenre => 'Οποιοδήποτε είδος';

  @override
  String get shufflePickTimeTitle => 'Πόσο χρόνο έχετε;';

  @override
  String get shufflePickTimeSub =>
      'Θα επιλέξουμε μόνο ταινίες ανάλογης διάρκειας.';

  @override
  String get shufflePickTimeShort => 'Κάτω από 90 λεπτά';

  @override
  String get shufflePickTimeShortHint => 'Κάτι σύντομο';

  @override
  String get shufflePickTimeNormal => 'Περίπου 2 ώρες';

  @override
  String get shufflePickTimeNormalHint => 'Μια κλασική βραδιά ταινίας';

  @override
  String get shufflePickTimeLong => 'Κάτι επικό';

  @override
  String get shufflePickTimeLongHint => 'Και οι μεγάλες ευπρόσδεκτες';

  @override
  String get shufflePickDoesntMatter => 'Δεν έχει σημασία';

  @override
  String get shufflePickAnyLength => 'Οποιαδήποτε διάρκεια';

  @override
  String get shufflePickSeenTitle => 'Το έχετε ξαναδεί;';

  @override
  String get shufflePickSeenSub =>
      'Επιλέξτε κάτι νέο ή ξαναδείτε ένα παλιό αγαπημένο.';

  @override
  String get shufflePickSomethingNew => 'Κάτι νέο';

  @override
  String get shufflePickSomethingNewHint => 'Δεν το έχετε δει';

  @override
  String get shufflePickRewatch => 'Προβολή ξανά';

  @override
  String get shufflePickRewatchHint => 'Ένα παλιό αγαπημένο';

  @override
  String get shufflePickSeenOrNot => 'Προβληθέν ή μη';

  @override
  String get shufflePickProgressTitle => 'Κάτι νέο ή συνέχεια παρακολούθησης;';

  @override
  String get shufflePickProgressSub =>
      'Ξεκινήστε μια νέα σειρά ή συνεχίστε κάποια που αρχίσατε.';

  @override
  String get shufflePickStartNew => 'Ξεκινήστε κάτι νέο';

  @override
  String get shufflePickStartNewHint => 'Σειρές που δεν έχετε ξεκινήσει';

  @override
  String get shufflePickKeepWatching => 'Συνέχεια παρακολούθησης';

  @override
  String get shufflePickKeepWatchingHint => 'Συνεχίστε από εκεί που μείνατε';

  @override
  String get shufflePickNewOrStarted => 'Νέο ή σε εξέλιξη';

  @override
  String get shufflePickSurprise => 'Εκπλήξτε με';

  @override
  String get shufflePickPicked => 'ΕΠΙΛΟΓΗ ΓΙΑ ΕΣΑΣ';

  @override
  String get shufflePickClosest => 'ΠΛΗΣΙΕΣΤΕΡΗ ΑΝΤΙΣΤΟΙΧΙΑ';

  @override
  String shufflePickRelaxed(int count, String answers) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Δεν βρέθηκε κάτι που να ταιριάζει με όλες τις απαντήσεις, οπότε αυτή η επιλογή αγνοεί τις απαντήσεις σας ($answers).',
      one:
          'Δεν βρέθηκε κάτι που να ταιριάζει με όλες τις απαντήσεις, οπότε αυτή η επιλογή αγνοεί την απάντησή σας ($answers).',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickRelaxSeen => 'προηγούμενη προβολή';

  @override
  String get shufflePickRelaxProgress => 'νέο ή σε εξέλιξη';

  @override
  String get shufflePickRelaxTime => 'διάρκεια';

  @override
  String get shufflePickRelaxGenre => 'είδος';

  @override
  String get shufflePickRelaxLibrary => 'βιβλιοθήκη';

  @override
  String shufflePickAnd(String first, String second) {
    return '$first και $second';
  }

  @override
  String get shufflePickMoreInfo => 'Περισσότερες πληροφορίες';

  @override
  String get shufflePickNotThisOne => 'Όχι αυτό';

  @override
  String get shufflePickShuffleAgain => 'Νέα τυχαία επιλογή';

  @override
  String get shufflePickStartOver => 'Από την αρχή';

  @override
  String shufflePickCount(int current, int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: 'Επιλογή $current από $totalString αποτελέσματα',
      one: 'Επιλογή $current από 1 αποτέλεσμα',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickAlsoFits => 'ΕΠΙΣΗΣ ΤΑΙΡΙΑΖΟΥΝ';

  @override
  String get shufflePickInProgress => 'Σε εξέλιξη';

  @override
  String get shufflePickNothing => 'Δεν υπάρχουν διαθέσιμοι τίτλοι';

  @override
  String get shufflePickLoadFailed =>
      'Δεν ήταν δυνατή η φόρτωση από τον διακομιστή.';

  @override
  String get subtitleSyncTitle => 'Συγχρονισμός με τον ήχο';

  @override
  String get subtitleSyncAction => 'Συγχρονισμός';

  @override
  String get subtitleSyncReset => 'Επαναφορά συγχρονισμού';

  @override
  String get subtitleSyncOriginalTiming => 'Αρχικός συγχρονισμός';

  @override
  String get subtitleSyncHint =>
      'Ο διακομιστής αναλύει τον ήχο και μετατοπίζει τους υπότιτλους ώστε να ταιριάζουν. Σε ένα μεγάλο βίντεο αυτό μπορεί να διαρκέσει λίγα λεπτά.';

  @override
  String get subtitleSyncQueued => 'Αναμονή για τον διακομιστή';

  @override
  String get subtitleSyncAnalyzing => 'Ανάλυση του ήχου';

  @override
  String get subtitleSyncMatching => 'Αντιστοίχιση των υποτίτλων';

  @override
  String get subtitleSyncAlreadySynced =>
      'Οι υπότιτλοι είναι ήδη συγχρονισμένοι με τον ήχο.';

  @override
  String get subtitleSyncNoMatch =>
      'Αυτοί οι υπότιτλοι δεν ταιριάζουν με τον ήχο. Πιθανώς προορίζονται για άλλη έκδοση.';

  @override
  String get subtitleSyncNoAudio =>
      'Ο διακομιστής δεν μπορεί να διαβάσει τον ήχο αυτού του βίντεο.';

  @override
  String get subtitleSyncUnavailable =>
      'Ο διακομιστής δεν μπορεί να συγχρονίσει τους υπότιτλους αυτή τη στιγμή. Δοκιμάστε ξανά αργότερα.';

  @override
  String get subtitleSyncChanged =>
      'Οι υπότιτλοι άλλαξαν κατά τη διάρκεια του συγχρονισμού. Δοκιμάστε ξανά.';

  @override
  String get subtitleSyncFailed =>
      'Δεν ήταν δυνατός ο συγχρονισμός των υποτίτλων.';

  @override
  String get subtitleSyncResetDone => 'Επαναφέρθηκε ο αρχικός συγχρονισμός.';

  @override
  String get subtitleSyncError =>
      'Δεν ήταν δυνατή η επικοινωνία με τον συγχρονισμό υποτίτλων του διακομιστή.';

  @override
  String get subtitleSyncForbidden =>
      'Αυτός ο λογαριασμός δεν μπορεί να συγχρονίσει υπότιτλους.';

  @override
  String subtitleSyncSynced(String offset) {
    return 'Συγχρονίστηκαν ($offset)';
  }

  @override
  String get subtitleSyncStillRunning =>
      'Ο διακομιστής εξακολουθεί να συγχρονίζει. Ο νέος χρονισμός θα εμφανιστεί την επόμενη φορά που θα φορτωθούν οι υπότιτλοι.';

  @override
  String get favoriteMoviesRow => 'Αγαπημένες ταινίες';

  @override
  String get favoriteSeriesRow => 'Αγαπημένες σειρές';

  @override
  String get favoriteEpisodesRow => 'Αγαπημένα επεισόδια';

  @override
  String get favoritePeopleRow => 'Αγαπημένοι άνθρωποι';

  @override
  String get favoriteArtistsRow => 'Αγαπημένοι καλλιτέχνες';

  @override
  String get favoriteMusicVideosRow => 'Αγαπημένα μουσικά βίντεο';

  @override
  String get favoriteAlbumsRow => 'Αγαπημένα άλμπουμ';

  @override
  String get favoriteSongsRow => 'Αγαπημένα τραγούδια';

  @override
  String get imdbListsTitle => 'Λίστες IMDb';

  @override
  String get imdbListsSubtitle => 'Ταξινομήστε τις γραμμές κατάταξης του IMDb.';

  @override
  String get tmdbListsTitle => 'Λίστες TMDB';

  @override
  String get tmdbListsSubtitle => 'Ταξινομήστε τις γραμμές κατάταξης του TMDB.';

  @override
  String get tmdbListsNeedsKey =>
      'Για να χρησιμοποιήσετε αυτή τη λειτουργία, πρέπει να ρυθμίσετε το κλειδί API του TMDB στις ρυθμίσεις του Moonbase.';

  @override
  String get seerrRowsTitle => 'Γραμμές Seerr';

  @override
  String get seerrRowsSubtitle =>
      'Διαμορφώστε τις γραμμές ανακάλυψης του Seerr.';

  @override
  String get customRowsTitle => 'Προσαρμοσμένες γραμμές';

  @override
  String get customRowsSubtitle =>
      'ΓΙΑ ΠΡΟΧΩΡΗΜΕΝΟΥΣ: Ρυθμίστε προσαρμοσμένες γραμμές για την Αρχική από διάφορες πηγές.';

  @override
  String get mediaTypeBadgesTitle => 'Σήματα τύπου πολυμέσων';

  @override
  String get mediaTypeBadgesSubtitle =>
      'Εμφάνιση ετικετών ΤΑΙΝΙΑ / ΣΕΙΡΑ στις κάρτες εξωτερικών γραμμών της αρχικής οθόνης';

  @override
  String get refreshCustomRowsTitle => 'Ανανέωση προσαρμοσμένων γραμμών';

  @override
  String get refreshCustomRowsSubtitle =>
      'Επιβολή πλήρους ενημέρωσης της κρυφής μνήμης των προσαρμοσμένων γραμμών.';

  @override
  String get refreshCustomRowsProgressTitle =>
      'Ανανέωση προσαρμοσμένων γραμμών';

  @override
  String get refreshCustomRowsProgressBody =>
      'Ανανέωση των προσαρμοσμένων γραμμών σας και ενημέρωση της κρυφής μνήμης τους...';

  @override
  String get refreshCustomRowsDone =>
      'Οι προσαρμοσμένες γραμμές σας ανανεώθηκαν.';

  @override
  String refreshCustomRowsFailed(String detail) {
    return 'Αποτυχία ανανέωσης προσαρμοσμένων γραμμών: $detail';
  }

  @override
  String get rewatchRowTitle => 'Δείτε ξανά';

  @override
  String get displayRewatchRow => 'Εμφάνιση γραμμής επαναπροβολής';

  @override
  String get displayRewatchRowSubtitle =>
      'Εμφάνιση της γραμμής «Ξαναδείτε» στις ενότητες της Αρχικής.';

  @override
  String get rewatchSortDescription =>
      'Επιλέξτε τη μέθοδο ταξινόμησης για τα ολοκληρωμένα στοιχεία';

  @override
  String get rewatchSortRecentlyWatched => 'Πρόσφατα προβληθέντα';

  @override
  String get rewatchSortRandom => 'Τυχαίο';

  @override
  String get rewatchIncludeMovies => 'Συμπερίληψη ταινιών';

  @override
  String get rewatchIncludeMoviesSubtitle =>
      'Εμφάνιση ταινιών που έχετε δει στη γραμμή «Ξαναδείτε»';

  @override
  String get rewatchIncludeShows => 'Συμπερίληψη σειρών';

  @override
  String get rewatchIncludeShowsSubtitle =>
      'Εμφάνιση σειρών που έχετε δει στη γραμμή «Ξαναδείτε»';

  @override
  String get rewatchIncludeCollections => 'Συμπερίληψη συλλογών';

  @override
  String get rewatchIncludeCollectionsSubtitle =>
      'Εμφάνιση συλλογών που έχετε δει στη γραμμή «Ξαναδείτε»';

  @override
  String get homeRowKindCollections => 'Γραμμή συλλογών';

  @override
  String homeRowKindCollectionsFrom(String server) {
    return 'Γραμμή συλλογών από $server';
  }

  @override
  String get homeRowKindGenres => 'Γραμμή ειδών';

  @override
  String get homeRowKindPlaylists => 'Γραμμή λιστών αναπαραγωγής';

  @override
  String get homeRowKindAudio => 'Γραμμή ήχου';

  @override
  String get stillWatchingPromptDescription =>
      'Ερώτηση για συνέχεια παρακολούθησης μετά από X διαδοχικά επεισόδια.';

  @override
  String get audioRedetectTitle => 'Επανεντοπισμός και εφαρμογή προτεινόμενων';

  @override
  String get audioRedetectSubtitle =>
      'Εκ νέου εντοπισμός ήχου και επαναφορά στις προτεινόμενες ρυθμίσεις.';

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
