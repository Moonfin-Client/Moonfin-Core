// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Croatian (`hr`).
class AppLocalizationsHr extends AppLocalizations {
  AppLocalizationsHr([String locale = 'hr']) : super(locale);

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
  String get animeMarkerPending => 'Na čekanju';

  @override
  String get animeMarkerRecap => 'Recap';

  @override
  String get interfaceLanguage => 'Jezik sučelja';

  @override
  String get systemLanguageDefault => 'Zadano sustavom';

  @override
  String get signIn => 'Prijavite se';

  @override
  String get signingIn => 'Signing in...';

  @override
  String get empty => 'Prazno';

  @override
  String connectingToServer(String serverName) {
    return 'Povezivanje s poslužiteljem $serverName';
  }

  @override
  String get quickConnect => 'Quick Connect';

  @override
  String get password => 'Lozinka';

  @override
  String get username => 'Korisničko ime';

  @override
  String get email => 'E-mail';

  @override
  String get quickConnectInstruction =>
      'Unesite ovaj kod na web nadzornu ploču vašeg poslužitelja:';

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
  String get waitingForAuthorization => 'Čeka se autorizacija...';

  @override
  String get back => 'Natrag';

  @override
  String get serverUnavailable => 'Poslužitelj je nedostupan';

  @override
  String get loginFailed => 'Prijava nije uspjela';

  @override
  String get loginForbidden =>
      'This account can\'t sign in right now. It may be outside its allowed hours, locked or disabled. Try again later or ask an administrator.';

  @override
  String quickConnectUnavailable(String detail) {
    return 'QuickConnect nije dostupan: $detail';
  }

  @override
  String quickConnectUnavailableWithStatus(String status, String detail) {
    return 'QuickConnect nije dostupan ($status): $detail';
  }

  @override
  String get whosWatching => 'Tko gleda?';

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
  String get accountActive => 'Aktivan';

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
  String get avatarPickerPeople => 'Osobe';

  @override
  String get avatarPickerAnimals => 'Animals';

  @override
  String get avatarPickerUse => 'Use this avatar';

  @override
  String get avatarPickerUpdated => 'Profile picture updated';

  @override
  String get avatarPickerUploadPhoto => 'Upload a photo';

  @override
  String get avatarPickerNow => 'Sada';

  @override
  String get avatarPickerNew => 'New';

  @override
  String get avatarPickerYourPicture => 'Your picture now';

  @override
  String get avatarPickerKeepCurrent => 'Keep your current picture';

  @override
  String get addUser => 'Dodaj korisnika';

  @override
  String get selectServer => 'Odaberite poslužitelj';

  @override
  String appVersionFooter(String version) {
    return 'Moonfin verzija $version';
  }

  @override
  String get savedServers => 'Spremljeni poslužitelji';

  @override
  String get discoveredServers => 'Otkriveni poslužitelji';

  @override
  String get noneFound => 'Nijedan nije pronađen';

  @override
  String get unableToConnectToServer => 'Nije moguće spojiti se na poslužitelj';

  @override
  String get addServer => 'Dodaj poslužitelj';

  @override
  String get embyConnect => 'Emby Povežite se';

  @override
  String get removeServer => 'Ukloni poslužitelj';

  @override
  String removeServerConfirmation(String serverName) {
    return 'Ukloniti „$serverName” s popisa poslužitelja?';
  }

  @override
  String get cancel => 'Otkazati';

  @override
  String get remove => 'Ukloni';

  @override
  String get connectToServer => 'Spojite se na poslužitelj';

  @override
  String get serverAddress => 'Adresa poslužitelja';

  @override
  String get serverAddressHint => 'https://vaš-poslužitelj.primjer.com';

  @override
  String get connect => 'Poveži se';

  @override
  String get secureStorageUnavailable => 'Sigurna pohrana nije dostupna';

  @override
  String get secureStorageUnavailableMessage =>
      'Moonfin nije mogao pristupiti privjesku za ključeve vašeg sustava. Prijava se može nastaviti, ali sigurna pohrana tokena može biti nedostupna dok se privjesak za ključeve ne otključa.';

  @override
  String get ok => 'U REDU';

  @override
  String get settingsAppearanceTheme => 'Tema aplikacije';

  @override
  String get detailScreenStyle => 'Stil zaslona s detaljima';

  @override
  String get detailScreenStyleSubtitle =>
      'Klasični je izvorni centrirani Moonfin raspored. Moderni je responzivni filmski raspored.';

  @override
  String detailScreenStyleTreeDescription(String themeName) {
    return 'Used for music, books and playlists while $themeName\'s layout is on';
  }

  @override
  String get detailScreenStyleMoonfin => 'Klasični';

  @override
  String get detailScreenStyleModern => 'Moderni';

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
  String get spotlightCollectionsCard => 'Zbirke';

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
  String get detailScreenStylePremiere => 'Premijera';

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
  String get expandedTabs => 'Proširene kartice';

  @override
  String get expandedTabsSubtitle =>
      'Automatski prikazuj sadržaj kartice dok pregledavate kartice. Isključite za ručno otvaranje i zatvaranje svake kartice.';

  @override
  String get showTechnicalDetails => 'Prikazati tehničke detalje?';

  @override
  String get showTechnicalDetailsSubtitle =>
      'Prikaži kodek, razlučivost i podatke o streamu u sažetku na banneru';

  @override
  String get detailShowFullDate => 'Show Full Date';

  @override
  String get detailShowFullDateSubtitle =>
      'Show the full release or air date instead of only the year on details pages';

  @override
  String get recommendationSystem => 'Sustav preporuka';

  @override
  String get recommendationSystemSubtitle =>
      'Koristite algoritam lokalne biblioteke Moonfin Recommends ili mrežne TMDb metrike sličnosti. Napomena: mrežne preporuke zahtijevaju Seerr integraciju.';

  @override
  String get recommendationSystemMoonfin => 'Moonfin Recommends';

  @override
  String get recommendationSystemJellyfin => 'Server Recommends';

  @override
  String get recommendationSystemTmdb => 'TMDb sličnost';

  @override
  String get recommendationSystemHybrid => 'Hybrid';

  @override
  String get recommendationsApplyParentalRatingCap =>
      'Primijeniti ograničenje dobne ocjene?';

  @override
  String get recommendationsApplyParentalRatingCapSubtitle =>
      'Ograniči prijedloge značajke Moonfin Recommends prema dobnoj ocjeni odabranog sadržaja';

  @override
  String get interfaceStyle => 'Stil sučelja';

  @override
  String get interfaceStyleSubtitle =>
      'Automatski se prilagođava vašem uređaju. Odaberite Apple ili Material za željeni izgled.';

  @override
  String get appIcon => 'App Icon';

  @override
  String get appIconClassic => 'Klasični';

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
  String get interfaceStyleAutomatic => 'Automatski';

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
  String get interfaceLayoutAutomatic => 'Automatski';

  @override
  String get interfaceLayoutTv => 'televizor';

  @override
  String get interfaceLayoutDesktop => 'Radna površina';

  @override
  String get interfaceLayoutPhone => 'Phone';

  @override
  String get glassQuality => 'Kvaliteta stakla';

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
      'Automatski odabire najbolji efekt stakla za ovaj uređaj. Puna nameće stvarno zamućenje, a Smanjena koristi lagano staklo koje štedi GPU.';

  @override
  String get glassQualityAuto => 'Automatski';

  @override
  String get glassQualityFull => 'Puna';

  @override
  String get glassQualityReduced => 'Smanjena';

  @override
  String get performanceMode => 'Performanse';

  @override
  String get performanceModeSubtitle =>
      'Auto measures this device and holds back on the ones short on memory, which keeps fewer images in memory and leaves trailers as still images. Takes full effect on the next launch.';

  @override
  String get performanceModeAuto => 'Automatski';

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
  String get rendererModeAuto => 'Automatski';

  @override
  String get rendererModeSkia => 'Skia';

  @override
  String get trailerPreviewHeldBack =>
      'Off because Performance is set to Reduced for this device';

  @override
  String get settingsAppearanceThemeSubtitle =>
      'Prebacite se između Moonfin i Neon Pulse bez ponovnog pokretanja aplikacije';

  @override
  String get customThemeTitle => 'Prilagođena tema';

  @override
  String get customThemeSubtitle =>
      'Prilagođene teme mijenjaju vizualne elemente u cijelom Moonfinu. Odaberite jednu od ovih opcija koja odgovara vašem stilu.';

  @override
  String get keyboardStyle => 'Keyboard Style';

  @override
  String get keyboardStyleDescription =>
      'Native uses your TV\'s own keyboard. Classic is the original Moonfin keyboard. Glass is a frosted panel with larger keys. Docked fills the bottom of the screen and shows what you type above the keys.';

  @override
  String get keyboardStyleNative => 'Native';

  @override
  String get keyboardStyleClassic => 'Klasični';

  @override
  String get keyboardStyleGlass => 'Staklo';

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
      'Trenutačni Moonfin izgled koji ste svi zavoljeli';

  @override
  String get themeNeonPulse => 'Neonski puls';

  @override
  String get themeNeonPulseSubtitle =>
      'Synthwave stil s magenta sjajem, cijan tekstom i jačim kromiranim kontrastom';

  @override
  String get themeGlass => 'Staklo';

  @override
  String get themeGlassSubtitle =>
      'Stil tekućeg stakla s pomičnom gradijentnom pozadinom, matiranim površinama i Apple-plavim naglaskom';

  @override
  String get theme8BitHero => '8-bitni heroj';

  @override
  String get theme8BitHeroSubtitle =>
      'Retro pixel-art stil s izraženom paletom, blokovskim rubovima, oštrim sjenama i pikselnim fontom';

  @override
  String get embyConnectSignInSubtitle =>
      'Prijavite se svojim Emby Connect računom';

  @override
  String get emailOrUsername => 'Email ili korisničko ime';

  @override
  String get selectAServer => 'Odaberite poslužitelj';

  @override
  String get tryAgain => 'Pokušajte ponovno';

  @override
  String get noLinkedServers =>
      'Nema poslužitelja povezanih s ovim Emby Connect računom';

  @override
  String get invalidEmbyConnectCredentials =>
      'Nevažeće vjerodajnice za Emby Connect';

  @override
  String get invalidEmbyConnectLogin =>
      'Nevažeće korisničko ime ili lozinka za Emby Connect';

  @override
  String get embyConnectExchangeNotSupported =>
      'Poslužitelj ne podržava Emby Connect razmjenu';

  @override
  String get embyConnectNetworkError =>
      'Mrežna pogreška prilikom kontaktiranja Emby Connecta ili odabranog poslužitelja';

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
  String get loadingLinkedServers => 'Učitavanje povezanih poslužitelja...';

  @override
  String get connectingToServerEllipsis => 'Spajanje na poslužitelj...';

  @override
  String get noReachableAddress => 'Nije navedena dostupna adresa';

  @override
  String get invalidServerExchangeResponse =>
      'Nevažeći odgovor krajnje točke razmjene poslužitelja';

  @override
  String unableToConnectTo(String target) {
    return 'Povezivanje s $target nije uspjelo';
  }

  @override
  String get exitApp => 'Napustiti Moonfin?';

  @override
  String get exitAppConfirmation => 'Jeste li sigurni da želite izaći?';

  @override
  String get exit => 'Izlaz';

  @override
  String get gameMenu => 'Izbornik';

  @override
  String get gamePaused => 'Pauzirano';

  @override
  String get gameSaveState => 'Spremi stanje';

  @override
  String get games => 'Igre';

  @override
  String get gameLoadState => 'Učitaj stanje';

  @override
  String get gameFastForward => 'Ubrzano naprijed';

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
  String get gameEmulatorSettings => 'Postavke emulatora';

  @override
  String get gameNoCoreOptions => 'Ova jezgra nema podesivih opcija.';

  @override
  String get gameHoldToOpenMenu => 'Držite za otvaranje izbornika';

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
      'Pokretanje igara još nije podržano na ovom uređaju.';

  @override
  String get noHomeRowsLoaded => 'Nije moguće učitati nijedan početni redak';

  @override
  String get noHomeRowsHint =>
      'Pokušajte osvježiti ili smanjiti aktivne početne odjeljke.';

  @override
  String get retryHomeRows => 'Ponovo pokušajte s početnim redovima';

  @override
  String get guide => 'Vodič';

  @override
  String get recordings => 'Snimke';

  @override
  String get schedule => 'Raspored';

  @override
  String get series => 'Serije';

  @override
  String get noItemsFound => 'Nema pronađenih stavki';

  @override
  String get home => 'Početna';

  @override
  String get browseAll => 'Pregledaj sve';

  @override
  String get genres => 'Žanrovi';

  @override
  String get collectionPlaceholder => 'Ovdje će se pojaviti stavke zbirke';

  @override
  String get browseByLetter => 'Pregledaj po slovu';

  @override
  String get alphabeticalBrowsePlaceholder =>
      'Ovdje će se pojaviti abecedno pretraživanje';

  @override
  String get suggestions => 'Prijedlozi';

  @override
  String get suggestionsPlaceholder => 'Ovdje će se pojaviti predložene stavke';

  @override
  String get failedToLoadLibraries => 'Učitavanje biblioteka nije uspjelo';

  @override
  String get noLibrariesFound => 'Nisu pronađene knjižnice';

  @override
  String get library => 'Biblioteka';

  @override
  String get displaySettings => 'Postavke zaslona';

  @override
  String get allGenres => 'Svi žanrovi';

  @override
  String get noGenresFound => 'Nema pronađenih žanrova';

  @override
  String failedToLoadFolderError(String error) {
    return 'Učitavanje mape nije uspjelo: $error';
  }

  @override
  String get thisFolderIsEmpty => 'Ova mapa je prazna';

  @override
  String itemCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count stavki',
      few: '$count stavke',
      one: '$count stavka',
    );
    return '$_temp0';
  }

  @override
  String get failedToLoadFavorites => 'Učitavanje favorita nije uspjelo';

  @override
  String get retry => 'Pokušaj ponovo';

  @override
  String get noFavoritesYet => 'Još nema favorita';

  @override
  String get favorites => 'Favoriti';

  @override
  String totalCountItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count stavki',
      few: '$count stavke',
      one: '$count stavka',
    );
    return '$_temp0';
  }

  @override
  String get continuing => 'Nastavljajući';

  @override
  String get ended => 'Završeno';

  @override
  String get seriesStatusUnreleased => 'Unreleased';

  @override
  String get sortAndFilter => 'Poredaj i filtriraj';

  @override
  String get type => 'Tip';

  @override
  String get sortBy => 'Poredaj po';

  @override
  String get display => 'Prikaz';

  @override
  String get imageType => 'Vrsta slike';

  @override
  String get posterSize => 'Veličina postera';

  @override
  String get small => 'Mali';

  @override
  String get medium => 'srednje';

  @override
  String get large => 'velika';

  @override
  String get extraLarge => 'Iznimno velik';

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
    return '$name — žanrovi';
  }

  @override
  String get views => 'Pogledi';

  @override
  String get albums => 'Albumi';

  @override
  String get albumArtists => 'Izvođači albuma';

  @override
  String get artists => 'Izvođači';

  @override
  String get bookmarks => 'Knjižne oznake';

  @override
  String get noSavedBookmarks => 'Još nema spremljenih oznaka za ovaj naslov.';

  @override
  String get openBook => 'Otvorena knjiga';

  @override
  String get chapter => 'Poglavlje';

  @override
  String get page => 'Stranica';

  @override
  String get bookmark => 'Knjižna oznaka';

  @override
  String get justNow => 'Upravo sada';

  @override
  String minutesAgo(int count) {
    return 'prije $count min';
  }

  @override
  String hoursAgo(int count) {
    return 'prije $count h';
  }

  @override
  String daysAgo(int count) {
    return 'prije $count d';
  }

  @override
  String get discoverySubjects => 'Predmeti otkrića';

  @override
  String get apply => 'Primijeni';

  @override
  String get openLink => 'Otvori vezu';

  @override
  String get scanWithYourPhone => 'Skenirajte svojim telefonom';

  @override
  String get audiobookGenres => 'Žanrovi audio knjiga';

  @override
  String get scrollLeft => 'Pomaknite se lijevo';

  @override
  String get scrollRight => 'Pomaknite se desno';

  @override
  String get scrollToTop => 'Scroll to top';

  @override
  String get couldNotLoadGenre => 'Trenutačno nije moguće učitati ovaj žanr.';

  @override
  String get continueReading => 'Nastavite čitati';

  @override
  String get savedHighlights => 'Spremljene istaknute stavke';

  @override
  String get continueListening => 'Nastavite sa slušanjem';

  @override
  String get listen => 'Slušati';

  @override
  String get resume => 'Nastavi';

  @override
  String get failedToLoadLibrary => 'Učitavanje biblioteke nije uspjelo';

  @override
  String get popularNow => 'Popularno sada';

  @override
  String get savedForLater => 'Sačuvano za kasnije';

  @override
  String get topListens => 'Najbolja slušanja';

  @override
  String get unreadDiscoveries => 'Nepročitana otkrića';

  @override
  String get pickUpAgain => 'Javi se ponovno';

  @override
  String get bookHighlightsDescription =>
      'Vaše knjige s istaknutim točkama, favoritima ili napretkom čitanja.';

  @override
  String get handPickedFromLibrary => 'Ručno odabrano iz vaše knjižnice.';

  @override
  String get handPickedFromListeningQueue =>
      'Ručno odabrano iz vašeg reda slušanja.';

  @override
  String get booksWithHighlights =>
      'Knjige s istaknutim točkama, favoritima ili napretkom čitanja.';

  @override
  String get jumpBackNarration =>
      'Vratite se u naraciju bez traženja svog mjesta.';

  @override
  String get unreadBooksReady =>
      'Nepročitane knjige spremne za sljedeći mirni sat.';

  @override
  String get quickAccessFavorites =>
      'Brzi pristup knjigama kojima se stalno vraćate.';

  @override
  String get searchAudiobooks => 'Pretraživanje audioknjiga';

  @override
  String get searchYourLibrary => 'Pretražite svoju knjižnicu';

  @override
  String get pickUpStory => 'Nastavite priču tamo gdje ste stali';

  @override
  String get savedPlacesChapters =>
      'Vaša spremljena mjesta i nedovršena poglavlja';

  @override
  String authorsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count autora',
      few: '$count autora',
      one: '$count autor',
    );
    return '$_temp0';
  }

  @override
  String genresCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count žanrova',
      few: '$count žanra',
      one: '$count žanr',
    );
    return '$_temp0';
  }

  @override
  String percentCompleted(int percent) {
    return '$percent% dovršeno';
  }

  @override
  String get readyWhenYouAre => 'Spreman kad i ti';

  @override
  String get details => 'pojedinosti';

  @override
  String get listeningRoom => 'Slušaonica';

  @override
  String get bookmarksAndProgress => 'Oznake i napredak';

  @override
  String titlesArrangedForBrowsing(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count naslova raspoređeno za pregledavanje s naglaskom na čitanju.',
      few:
          '$count naslova raspoređena za pregledavanje s naglaskom na čitanju.',
      one: '$count naslov raspoređen za pregledavanje s naglaskom na čitanju.',
    );
    return '$_temp0';
  }

  @override
  String get titles => 'Naslovi';

  @override
  String get allTitles => 'Svi naslovi';

  @override
  String get authors => 'Autori';

  @override
  String get browseByAuthor => 'Pregledaj po autoru';

  @override
  String get browseByGenre => 'Pregledaj po žanru';

  @override
  String get discover => 'Otkriti';

  @override
  String get noBookmarkedItems => 'Još nema označenih stavki';

  @override
  String get nothingMatchesSection =>
      'Još ništa ne odgovara ovom odjeljku. Pokušajte s drugom karticom ili se vratite nakon završetka sinkronizacije knjižnice.';

  @override
  String get audiobooks => 'audio knjige';

  @override
  String noLabelFound(String label) {
    return 'Nema rezultata za $label';
  }

  @override
  String get folder => 'Mapa';

  @override
  String get filters => 'Filteri';

  @override
  String get readingStatus => 'Status čitanja';

  @override
  String get playedStatus => 'Igrano stanje';

  @override
  String get readStatus => 'čitati';

  @override
  String get watched => 'Gledano';

  @override
  String get unread => 'Nepročitano';

  @override
  String get unwatched => 'Negledano';

  @override
  String get seriesStatus => 'Status serije';

  @override
  String get allLibraries => 'Sve knjižnice';

  @override
  String get books => 'knjige';

  @override
  String get latestBooks => 'Najnovije knjige';

  @override
  String get latestAudiobooks => 'Najnovije audioknjige';

  @override
  String get latestComics => 'Latest Comics';

  @override
  String get comics => 'Comics';

  @override
  String bookSeriesItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count knjiga',
      few: '$count knjige',
      one: '$count knjiga',
    );
    return '$_temp0';
  }

  @override
  String get bookFormatBook => 'Knjiga';

  @override
  String get bookFormatAudiobook => 'Audioknjiga';

  @override
  String get bookFormatComic => 'Comic';

  @override
  String get noBooksFound => 'Nema pronađenih knjiga za ovog autora.';

  @override
  String get noBooksFoundDescription =>
      'This library does not contain any books, audiobooks, or comics yet.';

  @override
  String bookPercentRead(int percent) {
    return '$percent% pročitano';
  }

  @override
  String bookTimeLeft(String time) {
    return 'još $time';
  }

  @override
  String get bookHeroRead => 'Čitaj';

  @override
  String get bookHeroListen => 'Slušaj';

  @override
  String get author => 'Autor';

  @override
  String get unknownAuthor => 'Nepoznati autor';

  @override
  String get uncategorized => 'Nekategorizirano';

  @override
  String get overview => 'Pregled';

  @override
  String get noLibrivoxDescription => 'LibriVox još nema opisa za ovaj naslov.';

  @override
  String get readers => 'Čitatelji';

  @override
  String get openLinks => 'Otvori veze';

  @override
  String get librivoxPage => 'LibriVox Stranica';

  @override
  String get internetArchive => 'Internetska arhiva';

  @override
  String get rssFeed => 'RSS feed';

  @override
  String get downloadZip => 'Preuzmite Zip';

  @override
  String sectionCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count odjeljaka',
      few: '$count odjeljka',
      one: '$count odjeljak',
    );
    return '$_temp0';
  }

  @override
  String firstPublished(int year) {
    return 'Prvi put objavljeno $year.';
  }

  @override
  String get noOpenLibraryOverview =>
      'Za ovaj naslov još nema dostupnog pregleda iz Open Library.';

  @override
  String get subjects => 'Predmeti';

  @override
  String get all => 'Sve';

  @override
  String booksCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count knjiga',
      few: '$count knjige',
      one: '$count knjiga',
    );
    return '$_temp0';
  }

  @override
  String get couldNotLoadSubject => 'Trenutačno ne mogu učitati ovu temu.';

  @override
  String get audiobookDetails => 'Pojedinosti o audioknjigi';

  @override
  String authorsCountTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count autora',
      few: '$count autora',
      one: '$count autor',
    );
    return '$_temp0';
  }

  @override
  String audiobookCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count audioknjiga',
      few: '$count audioknjige',
      one: '$count audioknjiga',
    );
    return '$_temp0';
  }

  @override
  String get trackList => 'Popis pjesama';

  @override
  String get itemListPlaceholder => 'Ovdje će se pojaviti popis stavki';

  @override
  String get failedToLoad => 'Učitavanje nije uspjelo';

  @override
  String get delete => 'Izbriši';

  @override
  String get save => 'Spremi';

  @override
  String get moreLikeThis => 'Više poput ovoga';

  @override
  String get castAndCrew => 'Glumci i ekipa';

  @override
  String get collection => 'Kolekcija';

  @override
  String get episodes => 'Epizode';

  @override
  String get nextUp => 'Sljedeći';

  @override
  String get seasons => 'Sezone';

  @override
  String get chapters => 'poglavlja';

  @override
  String get features => 'Značajke';

  @override
  String get movies => 'Filmovi';

  @override
  String get musicVideos => 'Glazbeni spotovi';

  @override
  String get other => 'ostalo';

  @override
  String get discography => 'Diskografija';

  @override
  String get similarArtists => 'Slični umjetnici';

  @override
  String get tableOfContents => 'Sadržaj';

  @override
  String get tracklist => 'Popis pjesama';

  @override
  String discNumber(int number) {
    return 'Disk $number';
  }

  @override
  String get biography => 'Biografija';

  @override
  String get authorDetails => 'Podaci o autoru';

  @override
  String get noOverviewAvailable =>
      'Još nema dostupnog pregleda za ovaj naslov.';

  @override
  String get noBiographyAvailable => 'Nema dostupne biografije ovog autora.';

  @override
  String get unableToLoadAuthorDetails =>
      'Trenutačno nije moguće učitati podatke o autoru.';

  @override
  String published(int year) {
    return 'Objavljeno $year.';
  }

  @override
  String get publicationDateUnknown => 'Datum objave nepoznat';

  @override
  String seasonCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sezona',
      few: '$count sezone',
      one: '$count sezona',
    );
    return '$_temp0';
  }

  @override
  String endsAt(String time) {
    return 'Završava u $time';
  }

  @override
  String get items => 'Stavke';

  @override
  String get extras => 'Dodaci';

  @override
  String get additionalParts => 'Additional Parts';

  @override
  String get behindTheScenes => 'Iza scene';

  @override
  String get deletedScenes => 'Izbrisane scene';

  @override
  String get featurettes => 'Kratki prilozi';

  @override
  String get interviews => 'Intervjui';

  @override
  String get scenes => 'Scene';

  @override
  String get shorts => 'Kratki filmovi';

  @override
  String get trailers => 'Najave';

  @override
  String timeRemaining(String time) {
    return 'još $time';
  }

  @override
  String endsIn(String time) {
    return 'Završava za $time';
  }

  @override
  String get view => 'Pogled';

  @override
  String get resumeReading => 'Nastavite s čitanjem';

  @override
  String get read => 'čitati';

  @override
  String resumeFrom(String position) {
    return 'Nastavi od $position';
  }

  @override
  String get play => 'Reproduciraj';

  @override
  String get startOver => 'Počni ispočetka';

  @override
  String get restart => 'Ponovno pokretanje';

  @override
  String get readOffline => 'Čitajte izvan mreže';

  @override
  String get playOffline => 'Igrajte izvan mreže';

  @override
  String get audio => 'Audio';

  @override
  String get subtitles => 'titlovi';

  @override
  String get version => 'Verzija';

  @override
  String get cast => 'Prenesi';

  @override
  String get castMembers => 'Prenesi';

  @override
  String get trailer => 'Najava';

  @override
  String get finished => 'Gotovo';

  @override
  String get favorited => 'Omiljeno';

  @override
  String get favorite => 'omiljena';

  @override
  String get playlist => 'Popis pjesama';

  @override
  String get downloaded => 'Preuzeto';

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
  String get downloadAll => 'Preuzmi sve';

  @override
  String get download => 'preuzimanje';

  @override
  String get deleteDownloaded => 'Izbriši preuzeto';

  @override
  String get goToSeries => 'Idite na Serije';

  @override
  String get goToAlbum => 'Idite na Album';

  @override
  String get goToArtist => 'Idite na Umjetnik';

  @override
  String get goToAlbumOrArtist => 'Go to Album or Artist';

  @override
  String get editMetadata => 'Uredi metapodatke';

  @override
  String get less => 'Manje';

  @override
  String get more => 'Više';

  @override
  String get deleteItem => 'Izbriši stavku';

  @override
  String get deletePlaylist => 'Izbriši popis za reprodukciju';

  @override
  String get deletePlaylistMessage =>
      'Izbrisati ovaj popis za reprodukciju s poslužitelja?';

  @override
  String get deleteItemMessage => 'Izbrisati ovu stavku s poslužitelja?';

  @override
  String get failedToDeletePlaylist =>
      'Brisanje popisa za reprodukciju nije uspjelo';

  @override
  String get failedToDeleteItem => 'Brisanje stavke nije uspjelo';

  @override
  String failedToDeleteItemWithError(String error) {
    return 'Deletion operation failed with the following error: $error';
  }

  @override
  String get renamePlaylist => 'Preimenuj popis pjesama';

  @override
  String get playlistName => 'Naziv popisa za reprodukciju';

  @override
  String get deleteDownloadedAlbum => 'Izbriši preuzeti album';

  @override
  String deleteDownloadedTracksMessage(String title) {
    return 'Izbrisati preuzete pjesme za „$title”?';
  }

  @override
  String get downloadedTracksDeleted => 'Preuzete pjesme izbrisane';

  @override
  String get downloadedTracksDeleteFailed =>
      'Neke preuzete pjesme nije bilo moguće izbrisati';

  @override
  String get noTracksLoaded => 'Nisu učitane staze';

  @override
  String noItemsLoaded(String itemLabel) {
    return 'Nema učitanih stavki: $itemLabel';
  }

  @override
  String downloadingTitle(String title, int count) {
    return 'Preuzimanje: $title ($count stavki)...';
  }

  @override
  String deleteConfirmMessage(String name) {
    return 'Jeste li sigurni da želite izbrisati „$name” s poslužitelja? Ova se radnja ne može poništiti.';
  }

  @override
  String get itemDeleted => 'Stavka izbrisana';

  @override
  String get noPlayableTrailerFound => 'Nije pronađena najava za reprodukciju.';

  @override
  String unsupportedBookFormat(String extension) {
    return 'Nepodržani format knjige: .$extension';
  }

  @override
  String get audioTrack => 'Audio zapis';

  @override
  String get noOtherAudioTracks => 'No other audio tracks';

  @override
  String get subtitleTrack => 'Zapis titlova';

  @override
  String get none => 'Ništa';

  @override
  String get downloadSubtitlesLabel => 'Preuzmi titlove...';

  @override
  String get searchOpenSubtitlesPlugin =>
      'Pretražujte pomoću dodatka OpenSubtitles';

  @override
  String get downloadSubtitles => 'Preuzmite titlove';

  @override
  String get searchingSubtitles => 'Searching for subtitles…';

  @override
  String get fetchingSubtitles => 'Fetching subtitles';

  @override
  String get downloadingSubtitle => 'Downloading subtitle…';

  @override
  String get selectedSubtitleInvalid => 'Odabrani podnaslov je nevažeći.';

  @override
  String subtitleDownloadedSelected(String name) {
    return 'Titl preuzet i odabran: $name';
  }

  @override
  String get subtitleDownloadedPending =>
      'Podnaslov je preuzet. Može proći neko vrijeme da se pojavi dok Jellyfin ne osvježi stavku.';

  @override
  String noRemoteSubtitlesFound(String language) {
    return 'Nisu pronađeni mrežni titlovi za $language.';
  }

  @override
  String get selectVersion => 'Odaberite verziju';

  @override
  String versionNumber(int number) {
    return 'Verzija $number';
  }

  @override
  String get downloadAllQuality => 'Preuzmite sve — kvaliteta';

  @override
  String get downloadQuality => 'Kvaliteta preuzimanja';

  @override
  String get downloadQualityHigh => 'High';

  @override
  String get downloadQualityMedium => 'srednje';

  @override
  String get downloadQualityLow => 'Low';

  @override
  String get downloadQualityMobile => 'Mobilni';

  @override
  String get originalFileNoReencoding =>
      'Izvorna datoteka, bez ponovnog kodiranja';

  @override
  String get originalFilesNoReencoding =>
      'Izvorne datoteke, bez ponovnog kodiranja';

  @override
  String get noEpisodesLoaded => 'Nema učitanih epizoda';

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
    return 'Preuzimanje: $name ($quality)...';
  }

  @override
  String get deleteDownloadedFiles => 'Brisanje preuzetih datoteka';

  @override
  String deleteLocalFilesMessage(String typeLabel) {
    return 'Izbrisati lokalne datoteke za $typeLabel?\n\nTime ćete osloboditi prostor za pohranu. Možete ih ponovno preuzeti kasnije.';
  }

  @override
  String get downloadedFilesDeleted => 'Preuzete datoteke izbrisane';

  @override
  String get failedToDeleteFiles => 'Brisanje datoteka nije uspjelo';

  @override
  String get deleteFiles => 'Brisanje datoteka';

  @override
  String get director => 'DIREKTOR';

  @override
  String get starring => 'STARRING';

  @override
  String get directors => 'REDATELJI';

  @override
  String get writer => 'SCENARIST';

  @override
  String get writers => 'SCENARISTI';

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
  String get studio => 'STUDIO';

  @override
  String studioMoreCount(int count) {
    return '+$count više';
  }

  @override
  String totalEpisodes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count epizoda',
      few: '$count epizode',
      one: '$count epizoda',
    );
    return '$_temp0';
  }

  @override
  String episodeProgress(int watched, int total) {
    return '$watched / $total';
  }

  @override
  String episodeLabel(int number) {
    return 'Epizoda $number';
  }

  @override
  String chapterNumber(int number) {
    return 'Poglavlje $number';
  }

  @override
  String trackCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pjesama',
      few: '$count pjesme',
      one: '$count pjesma',
    );
    return '$_temp0';
  }

  @override
  String chapterCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count poglavlja',
      few: '$count poglavlja',
      one: '$count poglavlje',
    );
    return '$_temp0';
  }

  @override
  String born(String date) {
    return 'Rođenje: $date';
  }

  @override
  String died(String date) {
    return 'Smrt: $date';
  }

  @override
  String age(int age) {
    return 'Dob: $age';
  }

  @override
  String get showLess => 'Prikaži manje';

  @override
  String get readMore => 'Pročitajte više';

  @override
  String get shuffle => 'Nasumično';

  @override
  String get shuffleAll => 'Shuffle All';

  @override
  String get shuffleAllMusic => 'Nasumično pusti svu glazbu';

  @override
  String get carSignInPrompt => 'Prijavite se u Moonfin na telefonu';

  @override
  String get carServerUnreachable => 'Poslužitelj nije dostupan';

  @override
  String get carListenNow => 'Listen Now';

  @override
  String get carRecentlyPlayed => 'Recently Played';

  @override
  String get carInstantMix => 'Instant Mix';

  @override
  String downloadsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count preuzimanja',
      few: '$count preuzimanja',
      one: '$count preuzimanje',
    );
    return '$_temp0';
  }

  @override
  String get perfectMatch => 'Savršen spoj';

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
  String get mono => 'Mono';

  @override
  String get stereo => 'Stereo';

  @override
  String remoteSubtitlePermissionError(String action) {
    return 'Radnja „$action” za mrežne titlove zahtijeva Jellyfin dopuštenje za upravljanje titlovima za ovog korisnika.';
  }

  @override
  String remoteSubtitleNotFoundError(String action) {
    return 'Ova stavka nije pronađena na poslužitelju za radnju „$action” s mrežnim titlovima.';
  }

  @override
  String remoteSubtitleDetailError(String action, String detail) {
    return 'Radnja „$action” za mrežne titlove nije uspjela: $detail';
  }

  @override
  String remoteSubtitleHttpError(String action, int status) {
    return 'Radnja „$action” za mrežne titlove nije uspjela (HTTP $status).';
  }

  @override
  String remoteSubtitleGenericError(String action) {
    return 'Radnja „$action” za mrežne titlove nije uspjela.';
  }

  @override
  String deleteSeriesFiles(String name) {
    return 'sve preuzete epizode za „$name”';
  }

  @override
  String get deleteSeasonFiles => 'sve preuzete epizode u ovoj sezoni';

  @override
  String get stillWatching => 'Još uvijek gledate?';

  @override
  String get unableToLoadTrailerStream => 'Nije moguće učitati stream najave.';

  @override
  String get trailerTimedOut => 'Najava je istekla tijekom učitavanja.';

  @override
  String get playbackFailedForTrailer =>
      'Reprodukcija ove najave nije uspjela.';

  @override
  String photoCountOf(int current, int total) {
    return '$current / $total';
  }

  @override
  String get castingUnavailableOffline =>
      'Emitiranje nije dostupno tijekom izvanmrežne reprodukcije.';

  @override
  String castActionFailed(String label, String error) {
    return 'Radnja „$label” nije uspjela: $error';
  }

  @override
  String failedToSetCastVolume(String error) {
    return 'Postavljanje glasnoće za Cast nije uspjelo: $error';
  }

  @override
  String castControlsTitle(String label) {
    return 'Kontrole – $label';
  }

  @override
  String get deviceVolume => 'Glasnoća uređaja';

  @override
  String get unavailable => 'Nedostupan';

  @override
  String get pause => 'Pauza';

  @override
  String get syncPosition => 'Položaj sinkronizacije';

  @override
  String stopCast(String label) {
    return 'Zaustavi $label';
  }

  @override
  String get playerQueue => 'Playback queue';

  @override
  String get playerPreviousQueueItem => 'Previous queue item';

  @override
  String get playerNextQueueItem => 'Next queue item';

  @override
  String get queueIsEmpty => 'Red čekanja je prazan';

  @override
  String trackNumber(int number) {
    return 'Pjesma $number';
  }

  @override
  String get remotePlayback => 'Udaljena reprodukcija';

  @override
  String get castingToGoogleCast => 'Emitiranje na Google Cast';

  @override
  String get castingViaAirPlay => 'Emitiranje putem AirPlay';

  @override
  String get castingViaDlna => 'Emitiranje putem DLNA';

  @override
  String secondsCount(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds sekundi',
      few: '$seconds sekunde',
      one: '$seconds sekunda',
    );
    return '$_temp0';
  }

  @override
  String get longPressToUnlock => 'Dugo pritisnite za otključavanje';

  @override
  String get off => 'Isključeno';

  @override
  String streamTypeFallback(String streamType, int number) {
    return '$streamType $number';
  }

  @override
  String get auto => 'Automatski';

  @override
  String bitrateValueMbps(int mbps) {
    return '$mbps Mbps';
  }

  @override
  String bitrateValueKbps(int kbps) {
    return '$kbps kbps';
  }

  @override
  String get audioDelay => 'Kašnjenje zvuka';

  @override
  String delayMinusMs(int value) {
    return '-$value ms';
  }

  @override
  String delayPlusMs(int value) {
    return '+$value ms';
  }

  @override
  String get subtitleDelay => 'Odgoda titla';

  @override
  String get reset => 'Resetiraj';

  @override
  String get unknown => 'Nepoznato';

  @override
  String get unknownSize => 'Unknown Size';

  @override
  String get unknownCodec => 'Unknown Codec';

  @override
  String get playbackInformation => 'Informacije o reprodukciji';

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
  String get keyNameDelete => 'Izbriši';

  @override
  String get keyNamePageUp => 'Page Up';

  @override
  String get keyNamePageDown => 'Page Down';

  @override
  String get keyNameHome => 'Početna';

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
  String get playback => 'Reprodukcija';

  @override
  String get playMethod => 'Metoda igranja';

  @override
  String get directPlay => 'Izravna igra';

  @override
  String get directStream => 'Izravni tok';

  @override
  String get transcoding => 'Transkodiranje';

  @override
  String get transcodeReasons => 'Razlozi transkodiranja';

  @override
  String get player => 'Player';

  @override
  String get container => 'Kontejner';

  @override
  String get bitrate => 'Brzina prijenosa';

  @override
  String get video => 'Video';

  @override
  String get resolution => 'Rezolucija';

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
  String get track => 'Zapis';

  @override
  String get channels => 'Kanali';

  @override
  String get format => 'Format';

  @override
  String get external => 'Vanjski';

  @override
  String get embedded => 'Ugrađen';

  @override
  String castSessionError(String protocol) {
    return 'Greška $protocol sesije';
  }

  @override
  String failedToLoadBookDetails(String error) {
    return 'Učitavanje podataka o knjizi nije uspjelo: $error';
  }

  @override
  String get epubUnavailableOnPlatform =>
      'EPUB renderiranje u aplikaciji još nije dostupno na ovoj platformi.';

  @override
  String get bookReadingUnavailableTitle => 'Books can\'t be read on Apple TV';

  @override
  String get bookReadingUnavailableMessage =>
      'Open it in Moonfin on a phone, tablet or computer to read it. Audiobooks still play here.';

  @override
  String formatCannotRenderInApp(String extension) {
    return 'Ovaj format (.$extension) još se ne može prikazati u aplikaciji.';
  }

  @override
  String get embeddedRenderingUnavailable =>
      'Ugrađeno iscrtavanje dokumenata nije dostupno na ovoj platformi.';

  @override
  String get couldNotOpenExternalViewer =>
      'Nije moguće otvoriti vanjski preglednik.';

  @override
  String failedToOpenInAppReader(String error) {
    return 'Otvaranje čitača u aplikaciji nije uspjelo: $error';
  }

  @override
  String bookmarkAlreadySaved(String label) {
    return 'Oznaka je već spremljena na $label.';
  }

  @override
  String bookmarkAdded(String label) {
    return 'Oznaka dodana: $label';
  }

  @override
  String get noBookmarksYet =>
      'Još nema oznaka.\nDodirnite ikonu oznake dok čitate da biste spremili svoju poziciju.';

  @override
  String get noTableOfContentsAvailable => 'Nema dostupnog sadržaja';

  @override
  String pageLabel(int number) {
    return 'Stranica $number';
  }

  @override
  String get position => 'Položaj';

  @override
  String get bookReader => 'Čitač knjiga';

  @override
  String formatExtension(String extension) {
    return 'Format: .$extension';
  }

  @override
  String percentRead(String percent) {
    return '$percent% pročitano';
  }

  @override
  String get updating => 'Ažuriranje...';

  @override
  String get markUnread => 'Označi kao nepročitano';

  @override
  String get markAsRead => 'Označi kao pročitano';

  @override
  String get reloadReader => 'Ponovno učitaj čitač';

  @override
  String get noPagesFound => 'Nema pronađenih stranica.';

  @override
  String get failedToDecodePageImage =>
      'Dekodiranje slike stranice nije uspjelo.';

  @override
  String resetZoom(String zoom) {
    return 'Poništi zumiranje (${zoom}x)';
  }

  @override
  String get singlePage => 'Jedna stranica';

  @override
  String get twoPageSpread => 'Spread na dvije stranice';

  @override
  String get addBookmark => 'Dodaj oznaku';

  @override
  String get bookmarksEllipsis => 'Oznake...';

  @override
  String get markedAsRead => 'Označeno kao pročitano';

  @override
  String get markedAsUnread => 'Označeno kao nepročitano';

  @override
  String failedToUpdateReadState(String error) {
    return 'Ažuriranje statusa čitanja nije uspjelo: $error';
  }

  @override
  String get themeSystem => 'Tema: Sustav';

  @override
  String get themeLight => 'Tema: Svjetlo';

  @override
  String get themeDark => 'Tema: tamno';

  @override
  String get themeSepia => 'Tema: Sepia';

  @override
  String get invertColorsFixedLayout => 'Invertiraj boje (fiksni izgled)';

  @override
  String get invertColorsPdf => 'Invertiraj boje (PDF)';

  @override
  String get preparingInAppReader => 'Priprema čitača unutar aplikacije...';

  @override
  String get pdfDataNotAvailable => 'PDF podaci nisu dostupni.';

  @override
  String get readerFallbackModeActive => 'Aktivan rezervni način čitača';

  @override
  String platformCannotHostDocumentEngine(String extension) {
    return 'Ova platforma ne može pokrenuti ugrađeni mehanizam za dokumente za $extension datoteke.';
  }

  @override
  String get reloadReaderPlatformHint =>
      'Upotrijebite Reload Reader nakon prebacivanja na podržanu ciljnu platformu (Android, iOS, macOS).';

  @override
  String get openExternally => 'Otvoreno izvana';

  @override
  String get noEpubChaptersFound => 'Nema pronađenih EPUB poglavlja.';

  @override
  String get readerNotReady => 'Čitatelj nije spreman.';

  @override
  String get seriesRecordings => 'Snimke serije';

  @override
  String get now => 'Sada';

  @override
  String get sports => 'Sportski';

  @override
  String get news => 'Vijesti';

  @override
  String get kids => 'djeca';

  @override
  String get premiere => 'Premijera';

  @override
  String get guideRepeatBadge => 'Ponoviti';

  @override
  String get guideTimeline => 'Vremenska crta vodiča';

  @override
  String failedToLoadGuide(String error) {
    return 'Učitavanje TV vodiča nije uspjelo: $error';
  }

  @override
  String get noChannelsFound => 'Nema pronađenih kanala';

  @override
  String get noProgramData => 'No program data';

  @override
  String get liveBadge => 'ŽIVJETI';

  @override
  String get liveTvJumpToLive => 'Jump to Live';

  @override
  String guideNextProgram(String time, String title) {
    return 'Sljedeće: $time  $title';
  }

  @override
  String guideMinutesLeft(int minutes) {
    return 'još $minutes min';
  }

  @override
  String guideHoursLeft(int hours) {
    return 'još $hours h';
  }

  @override
  String guideHoursMinutesLeft(int hours, int minutes) {
    return 'još $hours h $minutes min';
  }

  @override
  String get movie => 'Film';

  @override
  String get removedFromFavoriteChannels => 'Uklonjeno s omiljenih kanala';

  @override
  String get addedToFavoriteChannels => 'Dodano omiljenim kanalima';

  @override
  String get failedToUpdateFavoriteChannel =>
      'Ažuriranje omiljenog kanala nije uspjelo';

  @override
  String get unfavoriteChannel => 'Neomiljeni kanal';

  @override
  String get favoriteChannel => 'Omiljeni kanal';

  @override
  String get record => 'Snimi';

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
  String get seriesRecordingAllEpisodes => 'Sve epizode';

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
  String get cancelRecordingAction => 'Otkaži snimanje';

  @override
  String get programSetToRecord => 'Emisija je zakazana za snimanje';

  @override
  String get recordingCancelled => 'Snimanje je otkazano';

  @override
  String get unableToCreateRecording => 'Nije moguće stvoriti snimku';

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
  String get watch => 'Gledaj';

  @override
  String get watchChannelLive => 'Watch channel live';

  @override
  String get liveTvWatchFromStart => 'Watch from the start';

  @override
  String get liveTvRecordingFromStartPrompt =>
      'This program is being recorded, so you can watch it from the beginning.';

  @override
  String get close => 'Zatvori';

  @override
  String failedToPlayChannel(String name) {
    return 'Reprodukcija kanala $name nije uspjela';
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
  String get failedToLoadRecordings => 'Učitavanje snimaka nije uspjelo';

  @override
  String get scheduledInNext24Hours => 'Zakazano za sljedeća 24 sata';

  @override
  String get recentRecordings => 'Nedavne snimke';

  @override
  String get tvSeries => 'TV serija';

  @override
  String get failedToLoadSchedule => 'Učitavanje rasporeda nije uspjelo';

  @override
  String get noScheduledRecordings => 'Nema zakazanih snimanja';

  @override
  String get cancelRecording => 'Otkazati snimanje?';

  @override
  String cancelScheduledRecordingOf(String name) {
    return 'Otkazati zakazano snimanje emisije „$name”?';
  }

  @override
  String get no => 'Ne';

  @override
  String get yesCancel => 'Da, odustani';

  @override
  String get failedToCancelRecording => 'Otkazivanje snimanja nije uspjelo';

  @override
  String get failedToLoadSeriesRecordings =>
      'Učitavanje snimaka serije nije uspjelo';

  @override
  String get noSeriesRecordings => 'Nema snimanja serije';

  @override
  String get cancelSeriesRecording => 'Otkaži snimanje serije';

  @override
  String get cancelSeriesRecordingQuestion => 'Otkazati snimanje serije?';

  @override
  String stopRecordingName(String name) {
    return 'Zaustaviti snimanje serije „$name”?';
  }

  @override
  String get failedToCancelSeriesRecording =>
      'Otkazivanje snimanja serije nije uspjelo';

  @override
  String get searchThisLibrary => 'Pretraži ovu knjižnicu...';

  @override
  String get searchEllipsis => 'Pretraživanje...';

  @override
  String noResultsForQuery(String query) {
    return 'Nema rezultata za „$query”';
  }

  @override
  String searchFailedError(String error) {
    return 'Pretraživanje nije uspjelo: $error';
  }

  @override
  String searchStillSearching(String sources) {
    return 'Still searching $sources';
  }

  @override
  String get seerr => 'Seerr';

  @override
  String get seerrAccountType => 'Vrsta računa Seerr';

  @override
  String get jellyfinAccount => 'Jellyfin';

  @override
  String get localAccount => 'Lokalno';

  @override
  String get savedMedia => 'Spremljeni mediji';

  @override
  String get tvShows => 'TV emisije';

  @override
  String get music => 'Glazba';

  @override
  String get musicAlbums => 'Glazbeni albumi';

  @override
  String get noMediaInFilter => 'Nema medija u ovom filtru';

  @override
  String get noDownloadedMediaYet => 'Još nema preuzetih medija';

  @override
  String get browseLibrary => 'Pregledajte biblioteku';

  @override
  String get deleteDownload => 'Izbriši preuzimanje';

  @override
  String removeItemAndFiles(String name) {
    return 'Ukloniti „$name” i pripadajuće datoteke?';
  }

  @override
  String tracksCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pjesama',
      few: '$count pjesme',
      one: '$count pjesma',
    );
    return '$_temp0';
  }

  @override
  String get album => 'Album';

  @override
  String get playAlbum => 'Reproduciraj album';

  @override
  String failedToLoadAlbum(String error) {
    return 'Učitavanje albuma nije uspjelo: $error';
  }

  @override
  String noDownloadedTracksForAlbum(String name) {
    return 'Nema preuzetih pjesama za $name.';
  }

  @override
  String get season => 'Sezona';

  @override
  String get errorLoadingEpisodes => 'Pogreška pri učitavanju epizoda';

  @override
  String get noDownloadedEpisodes => 'Nema preuzetih epizoda';

  @override
  String get deleteEpisode => 'Izbriši epizodu';

  @override
  String removeName(String name) {
    return 'Ukloniti „$name”?';
  }

  @override
  String durationMinutes(int minutes) {
    return '$minutes min';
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
    return 'Epizoda $number';
  }

  @override
  String episodeRangeLabel(int first, int last) {
    return 'Episode $first-$last';
  }

  @override
  String get seriesNotFound => 'Serija nije pronađena';

  @override
  String get errorLoadingSeries => 'Pogreška pri učitavanju serije';

  @override
  String get downloadedEpisodes => 'Preuzete epizode';

  @override
  String seasonNumber(int number) {
    return 'Sezona $number';
  }

  @override
  String seasonChip(int number) {
    return 'S$number';
  }

  @override
  String get specials => 'Posebne ponude';

  @override
  String get deleteSeason => 'Izbriši sezonu';

  @override
  String deleteAllEpisodesInSeason(String season) {
    return 'Izbrisati sve preuzete epizode u $season?';
  }

  @override
  String episodeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count epizoda',
      few: '$count epizode',
      one: '$count epizoda',
    );
    return '$_temp0';
  }

  @override
  String get storageManagement => 'Upravljanje pohranom';

  @override
  String get storageBreakdown => 'Raspad pohrane';

  @override
  String get downloadedItems => 'Preuzete stavke';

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
  String get savedMediaRead => 'čitati';

  @override
  String get savedMediaCancelDownload => 'Cancel download';

  @override
  String get sortBySize => 'Size';

  @override
  String get sortByName => 'Ime';

  @override
  String get sortByDateAdded => 'Date added';

  @override
  String get storageLimit => 'Ograničenje pohrane';

  @override
  String get noLimit => 'Bez ograničenja';

  @override
  String get deleteAllDownloads => 'Izbriši sva preuzimanja';

  @override
  String get deleteAllDownloadsWarning =>
      'Ovo će ukloniti sve preuzete medijske datoteke i ne može se poništiti.';

  @override
  String get deleteAll => 'Obriši sve';

  @override
  String get deleteSelected => 'Izbriši odabrano';

  @override
  String deleteSelectedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Izbrisati $count preuzetih stavki?',
      few: 'Izbrisati $count preuzete stavke?',
      one: 'Izbrisati $count preuzetu stavku?',
    );
    return '$_temp0';
  }

  @override
  String get musicAndAudiobooks => 'Glazba i audio knjige';

  @override
  String get images => 'Slike';

  @override
  String get database => 'Baza podataka';

  @override
  String ofStorageLimit(String limit) {
    return 'od ograničenja $limit';
  }

  @override
  String get settings => 'postavke';

  @override
  String get settingsSearchHint => 'Search settings';

  @override
  String get authentication => 'Autentifikacija';

  @override
  String get autoLoginServerManagement =>
      'Automatska prijava, upravljanje poslužiteljem';

  @override
  String get pinCode => 'PIN kod';

  @override
  String get setUpPinCodeProtection => 'Postavite zaštitu PIN kodom';

  @override
  String get parentalControls => 'Roditeljski nadzor';

  @override
  String get contentRatingRestrictions => 'Ograničenja ocjenjivanja sadržaja';

  @override
  String get bitRateResolutionBehavior => 'Bitrate, rezolucija, ponašanje';

  @override
  String get languageSizeAppearance => 'Jezik, veličina, izgled';

  @override
  String get qualityStorage => 'Kvaliteta, skladištenje';

  @override
  String get mediaRequestIntegration => 'Integracija medijskih zahtjeva';

  @override
  String get switchServer => 'Promjena poslužitelja';

  @override
  String get signOut => 'Odjavi se';

  @override
  String get versionLicenses => 'Verzija, licence';

  @override
  String get account => 'Račun';

  @override
  String get signInAndSecurity => 'Prijava i sigurnost';

  @override
  String get administration => 'administracija';

  @override
  String get serverSettingsUsersLibraries =>
      'Postavke poslužitelja, korisnici, biblioteke';

  @override
  String get customization => 'Prilagodba';

  @override
  String get themeAndLayout => 'Tema i izgled';

  @override
  String get videoAndSubtitles => 'Video i titlovi';

  @override
  String get pluginAndRequests => 'Dodatak i zahtjevi';

  @override
  String get customizeAccountPlaybackInterface =>
      'Prilagodite račun, reprodukciju i ponašanje sučelja';

  @override
  String optionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count opcija',
      few: '$count opcije',
      one: '$count opcija',
    );
    return '$_temp0';
  }

  @override
  String get themeAndAppearance => 'Tema i izgled';

  @override
  String get focusBorderColor => 'Boja obruba fokusa';

  @override
  String get focusColorThemeDefault => 'Theme Default';

  @override
  String get watchedIndicators => 'Gledani indikatori';

  @override
  String get showPosterLabels => 'Poster Labels';

  @override
  String get showPosterLabelsSubtitle =>
      'Show the labels on posters, such as 4K or HDR.';

  @override
  String get always => 'Uvijek';

  @override
  String get mixedRowsOnly => 'Mixed rows only';

  @override
  String get hideUnwatched => 'Sakrij negledano';

  @override
  String get episodesOnly => 'Samo epizode';

  @override
  String get never => 'Nikada';

  @override
  String get focusExpansionAnimation => 'Animacija proširenja fokusa';

  @override
  String get desktopUiScale => 'Mjerilo korisničkog sučelja stolnog računala';

  @override
  String get scaleFocusedCards =>
      'Skalirajte fokusirane ili lebdeće kartice i pločice';

  @override
  String get seriesThumbnails => 'Sličice serije';

  @override
  String get seriesThumbnailsDescription =>
      'Samo epizode: koristite sliku serije koja odgovara vrsti slike svakog retka';

  @override
  String get homeRowInfoOverlay => 'Prekrivanje informacija o početnom redu';

  @override
  String get showTitleMetadataOnHomeRows =>
      'Prikaži naslov i metapodatke prilikom pregledavanja početnih redaka';

  @override
  String get clockDisplay => 'Prikaz sata';

  @override
  String get inMenus => 'U izbornicima';

  @override
  String get inVideo => 'U videu';

  @override
  String get seasonalEffects => 'Sezonski učinci';

  @override
  String get seasonalEffectsDescription => 'Vizualni efekti i sezonski ukrasi';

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
  String get loadingAnimationSizeThumbnail => 'Sličica';

  @override
  String get loadingAnimationSizeSmall => 'Mali';

  @override
  String get loadingAnimationSizeMedium => 'srednje';

  @override
  String get loadingAnimationSizeLarge => 'velika';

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
  String get loadingAnimationPositionBouncing => 'Odbijajući';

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
  String get snow => 'Snijeg';

  @override
  String get fireworks => 'Vatromet';

  @override
  String get confetti => 'Konfete';

  @override
  String get fallingLeaves => 'Padajuće lišće';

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
  String get seasonalDensityNormal => 'Normalan';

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
  String get seasonalRowCountry => 'Država';

  @override
  String get seasonalRowCountryAuto => 'Automatski';

  @override
  String get countryUnitedStates => 'United States';

  @override
  String get countryCanada => 'Canada';

  @override
  String get seasonalRowCountryOther => 'ostalo';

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
  String get themeMusic => 'Tematska glazba';

  @override
  String get playThemeMusicOnDetailPages =>
      'Pustite tematsku glazbu na stranicama s detaljima';

  @override
  String get themeMusicVolume => 'Glasnoća tematske glazbe';

  @override
  String percentValue(int value) {
    return '$value%';
  }

  @override
  String get themeMusicOnHomeRows => 'Glazbena tema na Home Rows';

  @override
  String get playWhenBrowsingHomeScreen =>
      'Igrajte dok pregledavate početni zaslon';

  @override
  String get loopThemeMusic => 'Ponavljaj tematsku glazbu';

  @override
  String get loopThemeMusicSubtitle =>
      'Ponavljaj pjesmu umjesto jednokratne reprodukcije';

  @override
  String get detailsBackgroundBlur => 'Zamućenje pozadine detalja';

  @override
  String get detailsBackgroundOpacity => 'Background Opacity';

  @override
  String pixelValue(int value) {
    return '$value px';
  }

  @override
  String get browsingBackgroundBlur => 'Pregledavanje zamućenja pozadine';

  @override
  String get maxStreamingBitrate => 'Maksimalna brzina prijenosa';

  @override
  String get maxResolution => 'Maksimalna razlučivost';

  @override
  String get playerZoomMode => 'Način zumiranja igrača';

  @override
  String get settingsScrollWheelAction => 'Kotačić miša';

  @override
  String get settingsScrollWheelActionDescription =>
      'Odaberite što radi pomicanje kotačića miša preko videa tijekom reprodukcije.';

  @override
  String get scrollWheelActionOff => 'Isključeno';

  @override
  String get scrollWheelActionSeek => 'Premotavanje (naprijed / natrag)';

  @override
  String get scrollWheelActionVolume => 'Glasnoća';

  @override
  String get playerTooltipVolume => 'Glasnoća';

  @override
  String get fit => 'Fit';

  @override
  String get autoCrop => 'Automatsko obrezivanje';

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
  String get stretch => 'Istegnite se';

  @override
  String get refreshRateSwitching => 'Promjena brzine osvježavanja';

  @override
  String get disabled => 'Onemogućeno';

  @override
  String get manual => 'Manual';

  @override
  String get autoDetect => 'Auto Detect';

  @override
  String get scaleOnTv => 'Skala na TV-u';

  @override
  String get scaleOnDevice => 'Mjerilo na uređaju';

  @override
  String get trickPlay => 'Igra trikova';

  @override
  String get showPreviewThumbnailsWhenSeeking =>
      'Prikaži sličice pregleda prilikom traženja';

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
  String get showDescriptionOnPause => 'Prikaži opis na pauzi';

  @override
  String get dimVideoShowOverview =>
      'Zatamnite video i prikažite tekst pregleda dok je pauziran';

  @override
  String get showChapterMarkers => 'Chapter Marks';

  @override
  String get showChapterMarkersDescription =>
      'Mark where each chapter starts on the seek bar';

  @override
  String get osdLockButton => 'Gumb za zaključavanje OSD-a';

  @override
  String get osdLockButtonDescription =>
      'Prikaži gumb za zaključavanje koji blokira unos dodirom dok se ne pritisne dugo';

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
  String get detailMetadataStatus => 'Status serije';

  @override
  String get detailMetadataStatusSubtitle =>
      'Shows whether the series is continuing, ended, or returning';

  @override
  String get detailMetadataGenres => 'Žanrovi';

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
  String get detailSectionGroupOther => 'ostalo';

  @override
  String get detailSectionLogo => 'Logotip';

  @override
  String get detailSectionLogoSubtitle => 'Shows the title as text when off';

  @override
  String get detailSectionTagline => 'Slogan';

  @override
  String get detailSectionPoster => 'Plakat';

  @override
  String get detailSectionVersionBadge => 'Version badge';

  @override
  String get detailSectionUpNext => 'Sljedeći';

  @override
  String get detailSectionLyrics => 'Tekst';

  @override
  String get detailSectionCast => 'Prenesi';

  @override
  String get detailSectionCastSubtitle => 'Also on collection pages';

  @override
  String get detailSectionCrew => 'Directors & writers';

  @override
  String get detailSectionStudios => 'Studiji';

  @override
  String get detailSectionChapters => 'poglavlja';

  @override
  String get detailSectionExtras => 'Dodaci';

  @override
  String get detailSectionCollections => 'Zbirke';

  @override
  String get detailSectionMoreLikeThis => 'Više poput ovoga';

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
  String get detailSectionSeerrRecommendations => 'Preporuke';

  @override
  String get detailSectionSeerrSimilar => 'Similar titles';

  @override
  String get detailSectionSeerrCollection => 'Collection banner';

  @override
  String get detailSectionSeerrPersonAppearances => 'Filmografija';

  @override
  String get detailSectionSeerrPersonCrew => 'Crew credits';

  @override
  String get detailSectionPersonPagesSubtitle => 'On person pages';

  @override
  String get detailSectionBiography => 'Biografija';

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
  String get upcomingEpisodeToday => 'Danas';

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
  String get moveUp => 'Pomakni se gore';

  @override
  String get moveDown => 'Pomakni dolje';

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
  String get audioBehavior => 'Ponašanje zvuka';

  @override
  String get downmixToStereo => 'Smanjivanje u stereo';

  @override
  String get defaultAudioLanguage => 'Zadani audio jezik';

  @override
  String get fallbackAudioLanguage => 'Rezervni jezik zvuka';

  @override
  String get preferDefaultAudioTrack => 'Preferiraj zadani audiozapis';

  @override
  String get preferFileDefaultAudioTrackDescription =>
      'Pick the track the file marks as default before matching languages.';

  @override
  String get preferAudioDescription => 'Preferiraj zapise s audiodeskripcijom';

  @override
  String get preferAudioDescriptionDescription =>
      'Preferiraj zapise s audiodeskripcijom umjesto uobičajenih zapisa.';

  @override
  String get autoServerDefault => 'Automatski (zadano za poslužitelj)';

  @override
  String get english => 'engleski';

  @override
  String get spanish => 'španjolski';

  @override
  String get french => 'francuski';

  @override
  String get german => 'njemački';

  @override
  String get italian => 'talijanski';

  @override
  String get portuguese => 'portugalski';

  @override
  String get japanese => 'japanski';

  @override
  String get korean => 'korejski';

  @override
  String get chinese => 'kineski';

  @override
  String get russian => 'ruski';

  @override
  String get arabic => 'arapski';

  @override
  String get hindi => 'hindski';

  @override
  String get dutch => 'nizozemski';

  @override
  String get swedish => 'švedski';

  @override
  String get norwegian => 'norveški';

  @override
  String get danish => 'danski';

  @override
  String get finnish => 'finski';

  @override
  String get polish => 'Polirati';

  @override
  String get ac3Passthrough => 'AC3 prolaz';

  @override
  String get dtsPassthrough => 'DTS prolaz';

  @override
  String get trueHdSupport => 'Podrška za TrueHD';

  @override
  String get enableDtsPassthrough =>
      'Bitstream DTS audio samo na AVR; zahtijeva podršku prijemnika i DTS izvorni trag';

  @override
  String get settingsAudioFallbackCodec => 'Rezervni audiokodek';

  @override
  String get settingsAudioFallbackCodecDescription =>
      'Odaberite ciljni format za transkodiranje višekanalnog zvuka kada se izvorni stream ne može izravno reproducirati ni proslijediti.';

  @override
  String get transcodeAudioCodecs => 'Transcode Audio Codecs';

  @override
  String get transcodeAudioCodecsDescription =>
      'The server converts audio in these formats instead of sending it as is.';

  @override
  String get settingsAudioFallbackCodecAuto =>
      'Automatsko otkrivanje\n(preporučeno)';

  @override
  String get settingsAudioFallbackCodecAac => 'AAC\n(zadano)';

  @override
  String get settingsAudioFallbackCodecAc3 => 'AC3\n(Dolby Digital)';

  @override
  String get settingsAudioFallbackCodecEac3 => 'EAC3\n(Dolby Digital Plus)';

  @override
  String get settingsAudioFallbackCodecMp3 => 'MP3\n(samo stereo)';

  @override
  String get settingsAudioFallbackCodecOpus => 'Opus\n(učinkovit)';

  @override
  String get settingsAudioFallbackCodecFlac => 'FLAC\n(bez gubitaka)';

  @override
  String get settingsMaxAudioChannels => 'Najveći broj audiokanala';

  @override
  String get settingsMaxAudioChannelsDescription =>
      'Postavite najveći broj kanala vaše audiokonfiguracije. Višekanalni streamovi koji premašuju ovo ograničenje bit će downmiksani ili transkodirani.';

  @override
  String get settingsMaxAudioChannelsAuto =>
      'Automatsko otkrivanje\n(zadano hardverom)';

  @override
  String get settingsMaxAudioChannelsMono => '1.0 Mono';

  @override
  String get settingsMaxAudioChannelsStereo => '2.0 Stereo';

  @override
  String get settingsMaxAudioChannels3_0 => '3.0 / 2.1 Surround';

  @override
  String get settingsMaxAudioChannels4_0 => '4.0 / 3.1 kvadrofonija';

  @override
  String get settingsMaxAudioChannels5_0 => '5.0 / 4.1 Surround';

  @override
  String get settingsMaxAudioChannels5_1 => '5.1 Surround';

  @override
  String get settingsMaxAudioChannels6_1 => '6.1 Surround';

  @override
  String get settingsMaxAudioChannels7_1 => '7.1 Surround';

  @override
  String get settingsAudioPassthroughAdvanced => 'Passthrough (napredno)';

  @override
  String get settingsAudioCodecPassthrough => 'Passthrough kodeka';

  @override
  String get settingsAudioCodecPassthroughDescription =>
      'Omogućite samo formate koje podržava vaš AVR ili HDMI uređaj.';

  @override
  String get settingsAudioEac3Passthrough => 'EAC3 Passthrough';

  @override
  String get settingsAudioDtsCorePassthrough => 'DTS Core Passthrough';

  @override
  String get settingsAudioDtsHdPassthrough => 'DTS-HD MA Passthrough';

  @override
  String get settingsAudioPassthroughMode => 'Passthrough';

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
  String get settingsAudioTrueHdPassthrough => 'TrueHD Passthrough';

  @override
  String get settingsDetectedAudioCapabilities => 'Otkrivene audiomogućnosti';

  @override
  String get settingsDetectedAudioCapabilitiesUnavailable =>
      'Snimka mogućnosti tijekom izvođenja još nije dostupna.';

  @override
  String get settingsAudioRouteLabel => 'Ruta';

  @override
  String get settingsAudioDecodeLabel => 'Dekodiranje';

  @override
  String get settingsAudioPassthroughLabel => 'Passthrough';

  @override
  String get settingsAudioHdRoute => 'HD audioruta';

  @override
  String get settingsAudioRouteHdmi => 'HDMI';

  @override
  String get settingsAudioRouteArc => 'ARC';

  @override
  String get settingsAudioRouteEarc => 'eARC';

  @override
  String get settingsAudioRouteBluetooth => 'Bluetooth';

  @override
  String get settingsAudioRouteSpeaker => 'Zvučnik';

  @override
  String get settingsAudioRouteHeadphones => 'Slušalice';

  @override
  String settingsAudioPcmChannels(int count) {
    return '$count kan. PCM';
  }

  @override
  String get nightMode => 'Noćni način rada';

  @override
  String get compressDynamicRange => 'Sažimanje dinamičkog raspona';

  @override
  String get advancedMpv => 'Napredno mpv';

  @override
  String get enableCustomMpvConf => 'Omogući prilagođeni mpv.conf';

  @override
  String get applyMpvConfBeforePlayback =>
      'Prije početka reprodukcije primijenite korisnički naveden mpv.conf';

  @override
  String get unsafeAdvancedMpvOptions => 'Nesigurne napredne mpv opcije';

  @override
  String get unsafeMpvOptionsDescription =>
      'Dopusti širi skup opcija mpv. Može prekinuti reprodukciju.';

  @override
  String get hardwareDecoding => 'Hardversko dekodiranje';

  @override
  String get hardwareDecodingSubtitle =>
      'Može poboljšati performanse, ali može uzrokovati probleme s reprodukcijom na nekim uređajima.';

  @override
  String get nextUpAndQueuing => 'Sljedeće i čekanje';

  @override
  String get nextUpDisplay => 'Sljedeći zaslon';

  @override
  String get extended => 'Prošireno';

  @override
  String get minimal => 'Minimalno';

  @override
  String get nextUpTimeout => 'Sljedeće Istek';

  @override
  String secondsValue(int value) {
    return '$value s';
  }

  @override
  String get mediaQueuing => 'Red čekanja medija';

  @override
  String get autoQueueNextEpisodes =>
      'Automatsko stavljanje sljedećih epizoda u red čekanja';

  @override
  String get stillWatchingPrompt => 'Još uvijek gledam upit';

  @override
  String afterEpisodesAndHours(int episodes, double hours) {
    return 'Nakon $episodes epizoda / $hours h';
  }

  @override
  String get resumeAndSkip => 'Nastavi i preskoči';

  @override
  String get resumeRewind => 'Nastavi premotavanje unatrag';

  @override
  String get unpauseRewind => 'Poništavanje pauze premotavanje unatrag';

  @override
  String get fiveSeconds => '5 sekundi';

  @override
  String get tenSeconds => '10 sekundi';

  @override
  String get fifteenSeconds => '15 sekundi';

  @override
  String get thirtySeconds => '30 sekundi';

  @override
  String get skipBackLength => 'Duljina premotavanja unatrag';

  @override
  String get skipForwardLength => 'Duljina preskakanja unaprijed';

  @override
  String get customMpvConfPath => 'Prilagođeni mpv.conf put';

  @override
  String get notSetMpvConf =>
      'Nije postavljeno. Moonfin će pokušati sa zadanim mpv.conf u mapama app/data.';

  @override
  String get selectMpvConf => 'Odaberite mpv.conf';

  @override
  String get pathToMpvConf => '/putanja/do/mpv.conf';

  @override
  String get subtitleStyleDescription =>
      'Postavke stila (veličina, boja, pomak) primjenjuju se na tekstualne titlove (SRT, VTT, TTML). ASS/SSA titlovi koriste vlastiti ugrađeni stil osim ako je \"ASS/SSA Direct Play\" isključen. Bitmap titlovi (PGS, DVB, VobSub) ne mogu se mijenjati.';

  @override
  String get defaultSubtitleLanguage => 'Zadani jezik titlova';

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
  String get defaultToNoSubtitles => 'Zadano je Bez titlova';

  @override
  String get turnOffSubtitlesByDefault =>
      'Isključite titlove prema zadanim postavkama';

  @override
  String get subtitleSize => 'Veličina podnaslova';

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
  String get textFillColor => 'Boja ispune teksta';

  @override
  String get backgroundColor => 'Boja pozadine';

  @override
  String get textStrokeColor => 'Boja poteza teksta';

  @override
  String get subtitleCustomization => 'Prilagodba titlova';

  @override
  String get subtitleCustomizationDescription =>
      'Prilagodite izgled podnaslova';

  @override
  String get subtitleMode => 'Način titlova';

  @override
  String get subtitleModeFlagged => 'Označeni';

  @override
  String get subtitleModeAlways => 'Uvijek';

  @override
  String get subtitleModeForeign => 'Strani jezik';

  @override
  String get subtitleModeForced => 'Prisilni';

  @override
  String get subtitleModeFlaggedDescription =>
      'Reproducira zapise koji su u metapodacima medijske datoteke označeni kao „default” ili „forced”.';

  @override
  String get subtitleModeAlwaysDescription =>
      'Automatski učitava i prikazuje titlove svaki put kad video započne.';

  @override
  String get subtitleModeForeignDescription =>
      'Automatski uključuje titlove ako je zadani audiozapis na stranom jeziku.';

  @override
  String get subtitleModeForcedDescription =>
      'Učitava samo titlove izričito označene oznakom „forced” u metapodacima.';

  @override
  String get subtitleModeNoneDescription =>
      'Potpuno onemogućuje automatsko učitavanje titlova.';

  @override
  String get fallbackSubtitleLanguage => 'Rezervni jezik titlova';

  @override
  String get subtitleStream => 'Stream titlova';

  @override
  String get subtitlePreviewText => 'Brza smeđa lisica preskače lijenog psa';

  @override
  String get verticalOffset => 'Vertikalni pomak';

  @override
  String get pgsDirectPlay => 'PGS izravna igra';

  @override
  String get directPlayPgsSubtitles => 'Izravna reprodukcija PGS titlova';

  @override
  String get assSsaDirectPlay => 'ASS/SSA izravna igra';

  @override
  String get directPlayAssSsaSubtitles =>
      'Izravna reprodukcija ASS/SSA titlova';

  @override
  String get white => 'Bijela';

  @override
  String get black => 'Crna';

  @override
  String get yellow => 'Žuta boja';

  @override
  String get green => 'zelena';

  @override
  String get cyan => 'cijan';

  @override
  String get red => 'crvena';

  @override
  String get transparent => 'Transparentan';

  @override
  String get semiTransparentBlack => 'Poluprozirna crna';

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
  String get global => 'Globalno';

  @override
  String get desktop => 'Radna površina';

  @override
  String get mobile => 'Mobilni';

  @override
  String get tv => 'televizor';

  @override
  String loadedProfileSettings(String profile) {
    return 'Učitane su postavke profila $profile.';
  }

  @override
  String failedToLoadProfileSettings(String profile) {
    return 'Učitavanje postavki profila $profile nije uspjelo.';
  }

  @override
  String syncedSettingsToProfile(String profile) {
    return 'Lokalne postavke sinkronizirane su s profilom $profile.';
  }

  @override
  String get syncing => 'Sinkronizacija...';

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
  String get profileSyncHidden => 'Sinkronizacija profila skrivena';

  @override
  String get enablePluginSyncDescription =>
      'Omogućite sinkronizaciju dodatka poslužitelja u postavkama dodatka da biste ovdje prikazali kontrole profila.';

  @override
  String get quality => 'Kvaliteta';

  @override
  String get defaultDownloadQuality => 'Zadana kvaliteta preuzimanja';

  @override
  String get network => 'Mreža';

  @override
  String get wifiOnlyDownloads => 'Preuzimanja samo za WiFi';

  @override
  String get tvOfflineDownloads => 'Enable Offline Downloads';

  @override
  String get tvOfflineDownloadsSubtitle =>
      'Show download actions on item pages';

  @override
  String get reportDownloadsActivity => 'Prikaži preuzimanja na poslužitelju';

  @override
  String get reportDownloadsActivitySubtitle =>
      'Dopustite administratoru poslužitelja da na nadzornoj ploči vidi vaša transkodirana preuzimanja';

  @override
  String get onlyDownloadOnWifi => 'Preuzimajte samo kada ste povezani na WiFi';

  @override
  String get storage => 'Skladištenje';

  @override
  String get storageUsed => 'Korištena pohrana';

  @override
  String get manage => 'Upravljati';

  @override
  String get calculating => 'Izračunavanje...';

  @override
  String get downloadLocation => 'Lokacija preuzimanja';

  @override
  String get defaultLabel => 'Zadano';

  @override
  String get sdCard => 'SD card';

  @override
  String get downloadLocationLimitedByAndroid =>
      'Android only lets Moonfin write to the folders it owns, and this device has no removable storage. Turn on Save to Downloads folder above to keep downloads somewhere other apps can reach.';

  @override
  String get saveToDownloadsFolder => 'Spremi u mapu Preuzimanja';

  @override
  String get downloadsVisibleToOtherApps =>
      'Preuzimanja/Moonfin — vidljivo drugim aplikacijama';

  @override
  String get dangerZone => 'Opasna zona';

  @override
  String get clearAllDownloads => 'Obriši sva preuzimanja';

  @override
  String get original => 'Izvornik';

  @override
  String get changeDownloadLocation => 'Promjena lokacije preuzimanja';

  @override
  String get changeDownloadLocationDescription =>
      'Nova preuzimanja bit će spremljena u odabranu mapu. Postojeća preuzimanja ostat će na svojoj trenutnoj lokaciji i njima se može upravljati u postavkama pohrane.';

  @override
  String get confirm => 'Potvrdi';

  @override
  String get cannotWriteToFolder =>
      'Nije moguće pisati u odabranu mapu. Odaberite drugu lokaciju ili dajte dozvole za pohranu.';

  @override
  String get saveToDownloadsFolderQuestion => 'Spremiti u mapu Preuzimanja?';

  @override
  String get saveToDownloadsFolderDescription =>
      'Preuzeti mediji bit će spremljeni u Preuzimanja/Moonfin na vašem uređaju. Ove će datoteke biti vidljive drugim aplikacijama poput vaše galerije ili glazbenog playera.\n\nPostojeća preuzimanja ostat će na svojoj trenutnoj lokaciji.';

  @override
  String get transcodingTimeRemainingUnavailable =>
      'Transcoding: Time Remaining Unavailable';

  @override
  String get enable => 'Omogućiti';

  @override
  String get clearAllDownloadsWarning =>
      'Ovo će izbrisati sve preuzete medije i ne može se poništiti.';

  @override
  String get clearAll => 'Obriši sve';

  @override
  String get navigationStyle => 'Stil navigacije';

  @override
  String get topBar => 'Gornja traka';

  @override
  String get leftSidebar => 'Lijeva bočna traka';

  @override
  String get showShuffleButton => 'Prikaži gumb za nasumičnu reprodukciju';

  @override
  String get showGenresButton => 'Prikaži gumb Žanrovi';

  @override
  String get showFavoritesButton => 'Prikaži gumb Favoriti';

  @override
  String get showLiveTvButton => 'Show Live TV Button';

  @override
  String get showDownloadsButton => 'Show Downloads Button';

  @override
  String get showLibrariesInButton => 'Prikaži biblioteke na alatnoj traci';

  @override
  String get showLibrariesIndividually => 'Show Libraries Individually';

  @override
  String get showLibrariesIndividuallySubtitle =>
      'Show each library as its own button in the navigation bar instead of in the Libraries menu';

  @override
  String get navbarAlwaysExpanded =>
      'Uvijek proširi natpise navigacijske trake';

  @override
  String get showSeerrButton => 'Prikaži Seerr gumb';

  @override
  String get navbarOpacity => 'Neprozirnost navigacijske trake';

  @override
  String get navbarColor => 'Boja navigacijske trake';

  @override
  String get mediaBarOverlayColor => 'Overlay Color';

  @override
  String get mediaBarOverlayOpacity => 'Overlay Opacity';

  @override
  String get gray => 'Sivo';

  @override
  String get darkBlue => 'Tamnoplava';

  @override
  String get purple => 'Ljubičasta';

  @override
  String get teal => 'Tirkizna';

  @override
  String get navy => 'Mornarica';

  @override
  String get charcoal => 'Drveni ugljen';

  @override
  String get brown => 'Smeđa';

  @override
  String get darkRed => 'Tamno crvena';

  @override
  String get darkGreen => 'Tamno zelena';

  @override
  String get slate => 'Škriljevac';

  @override
  String get indigo => 'Indigo';

  @override
  String get libraryDisplay => 'Prikaz knjižnice';

  @override
  String get posterLabel => 'Plakat';

  @override
  String get thumbnailLabel => 'Sličica';

  @override
  String get bannerLabel => 'Banner';

  @override
  String get overridePerLibrarySettings => 'Nadjačaj postavke po knjižnici';

  @override
  String get applyImageTypeToAllLibraries =>
      'Primijeni vrstu slike na sve biblioteke';

  @override
  String get multiServerLibraries => 'Knjižnice s više poslužitelja';

  @override
  String get showLibrariesFromAllServers =>
      'Prikaži biblioteke sa svih povezanih poslužitelja';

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
  String get libraryStyleClassic => 'Klasični';

  @override
  String get libraryStyleModern => 'Moderni';

  @override
  String get libraryStyleDocked => 'Docked';

  @override
  String get bookLibraryStyle => 'Book Library Style';

  @override
  String get bookLibraryStyleDescription =>
      'Classic is the original shelves under a featured title. Reading Room leads with what you\'re reading on large cards. Bookstore browses the whole library in a grid.';

  @override
  String get bookLibraryStyleClassic => 'Klasični';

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
  String get musicLibraryStyleClassic => 'Klasični';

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
  String get groupItemsIntoCollections => 'Grupiraj stavke u kolekcije';

  @override
  String get hideCollectionAssociatedItems =>
      'Sakrij stavke biblioteke povezane s kolekcijom pri pregledavanju biblioteka';

  @override
  String get groupItemsIntoCollectionsDialogTitle =>
      'Obavijest o grupiranju biblioteke';

  @override
  String get groupItemsIntoCollectionsDialogMessage =>
      'Da biste koristili ovu postavku, provjerite jesu li postavke biblioteke „Grupiraj filmove u kolekcije” i/ili „Grupiraj serije u kolekcije” omogućene u postavkama prikaza vaše biblioteke na Jellyfin ili Emby poslužitelju.';

  @override
  String get libraryVisibility => 'Vidljivost knjižnice';

  @override
  String get libraryVisibilityDescription =>
      'Promjena vidljivosti početne stranice po knjižnici. Ponovno pokrenite Moonfin kako bi promjene stupile na snagu.';

  @override
  String get showInNavigation => 'Prikaži u navigaciji';

  @override
  String get showInLatestMedia => 'Prikaži u najnovijim medijima';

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
  String get sourceLibraries => 'Knjižnice izvora';

  @override
  String get sourceCollections => 'Zbirke izvora';

  @override
  String get excludedGenres => 'Isključeni žanrovi';

  @override
  String get selectAll => 'Odaberite sve';

  @override
  String itemsSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count odabrano',
      few: '$count odabrane',
      one: '$count odabrana',
    );
    return '$_temp0';
  }

  @override
  String get mediaBar => 'Medijska traka';

  @override
  String get mediaSources => 'Medijski izvori';

  @override
  String get behavior => 'Ponašanje';

  @override
  String get seconds => 'sekundi';

  @override
  String get mediaBarMode => 'Stil medijske trake';

  @override
  String get mediaBarModeDescription =>
      'Odaberite između različitih stilova medijske trake ili isključite medijsku traku';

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
  String get mediaBarModeOff => 'Isključeno';

  @override
  String get mediaBarModeBookshelf => 'Bookshelf';

  @override
  String get mediaBarModeGallery => 'Gallery';

  @override
  String get mediaBarModeBanner => 'Banner';

  @override
  String get mediaBarModeAya => 'Aya';

  @override
  String get enableMediaBar => 'Omogući medijsku traku';

  @override
  String get showFeaturedContentSlideshow =>
      'Prikaži slajdove istaknutog sadržaja na početnoj stranici';

  @override
  String get contentType => 'Vrsta sadržaja';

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
  String get mediaBarSortDateAddedNewest => 'Datum dodavanja (najnovije prvo)';

  @override
  String get mediaBarSortDateAddedOldest => 'Datum dodavanja (najstarije prvo)';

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
  String get moviesAndTvShows => 'Filmovi i TV emisije';

  @override
  String get moviesOnly => 'Samo filmovi';

  @override
  String get tvShowsOnly => 'Samo TV emisije';

  @override
  String get itemCount => 'Broj stavki';

  @override
  String get noneSelected => 'Ništa odabrano';

  @override
  String get noneExcluded => 'Ništa nije isključeno';

  @override
  String get autoAdvance => 'Automatski unaprijed';

  @override
  String get autoAdvanceSlides => 'Automatski prijeđi na sljedeći slajd';

  @override
  String get autoAdvanceInterval => 'Automatski interval unaprijed';

  @override
  String get trailerPreview => 'Pregled najave';

  @override
  String get autoPlayTrailers =>
      'Automatski reproduciraj najave na medijskoj traci nakon 3 sekunde';

  @override
  String get trailerAudio => 'Zvuk najava';

  @override
  String get enableTrailerAudio => 'Omogući zvuk za najave u medijskoj traci';

  @override
  String get trailerVolume => 'Trailer Volume';

  @override
  String get trailerVolumeDescription => 'How loud media bar trailers play';

  @override
  String get trailerCaptions => 'Trailer Captions';

  @override
  String get trailerCaptionsDescription => 'Show captions on YouTube trailers';

  @override
  String get episodePreview => 'Pregled epizode';

  @override
  String get mediaPreview => 'Pregled medija';

  @override
  String get episodePreviewDescription =>
      'Reproducirajte umetnuti pregled od 30 sekundi na fokusiranim karticama, karticama koje lebde ili su dugo pritisnute';

  @override
  String get mediaPreviewDescription =>
      'Reproducirajte umetnuti pregled od 30 sekundi na fokusiranim karticama, karticama koje lebde ili su dugo pritisnute';

  @override
  String get previewAudio => 'Audio pregled';

  @override
  String get enablePreviewAudio => 'Omogući zvuk za najavu i preglede epizoda';

  @override
  String get previewVolume => 'Preview Volume';

  @override
  String get previewVolumeDescription =>
      'How loud media previews on cards play';

  @override
  String get latestMedia => 'Najnoviji mediji';

  @override
  String get recentlyReleased => 'Nedavno objavljeno';

  @override
  String get recentlyReleasedSeriesType => 'Recently Released Series Sort By';

  @override
  String get recentlyReleasedSeriesTypeDescription =>
      'Sort Recently Released Series home rows by series, latest season, or latest episode air date';

  @override
  String get myMedia => 'Moji mediji';

  @override
  String get myMediaSmall => 'Moji mediji (mali)';

  @override
  String get continueWatching => 'Nastavite s gledanjem';

  @override
  String get resumeAudio => 'Nastavi zvuk';

  @override
  String get resumeBooks => 'Životopis Knjige';

  @override
  String get activeRecordings => 'Aktivne snimke';

  @override
  String get playlists => 'Popisi pjesama';

  @override
  String get liveTV => 'TV uživo';

  @override
  String get favoriteChannels => 'Favorite Channels';

  @override
  String get resetToDefaults => 'Vrati na zadane postavke';

  @override
  String get homeRowPosterSize => 'Veličina plakata u kućnom redu';

  @override
  String get configureImageTypeForEachRow =>
      'Konfigurirajte vrstu slike za svaki omogućeni početni red';

  @override
  String get mergeContinueWatchingAndNextUp =>
      'Spoji Nastavi gledati i Sljedeće';

  @override
  String get combineBothRows =>
      'Kombinirajte oba reda u jedan početni odjeljak';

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
  String get fullScreenRows => 'Prošireni redovi početnog zaslona';

  @override
  String get fullScreenRowsDescription => 'Ograniči na 1 red po zaslonu';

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
  String get homeRowsExternalLists => 'Vanjski popisi';

  @override
  String get homeRowsStreamingServices => 'Streaming Services';

  @override
  String get perRowSettings => 'Postavke po retku';

  @override
  String get autoLogin => 'Automatska prijava';

  @override
  String get lastUser => 'Zadnji korisnik';

  @override
  String get currentUser => 'Trenutni korisnik';

  @override
  String get alwaysAuthenticate => 'Uvijek provjeri autentičnost';

  @override
  String get requirePasswordWithToken =>
      'Zahtijeva lozinku čak i s pohranjenim tokenom';

  @override
  String get confirmExit => 'Potvrdite Izlaz';

  @override
  String get showConfirmationBeforeExiting => 'Prikaži potvrdu prije izlaska';

  @override
  String get blockContentWithRatings =>
      'Blokiraj sadržaj sa sljedećim ocjenama:';

  @override
  String get noContentRatingsFound =>
      'Na ovom poslužitelju još nisu pronađene ocjene sadržaja.';

  @override
  String get couldNotLoadServerRatings =>
      'Nije moguće učitati ocjene poslužitelja. Prikazuju se samo spremljene ocjene.';

  @override
  String get couldNotRefreshRatings =>
      'Nije moguće osvježiti ocjene s poslužitelja. Prikaz spremljenih ocjena.';

  @override
  String get enablePinCode => 'Omogući PIN kod';

  @override
  String get pinSynced => 'PIN synced';

  @override
  String get pinResetFailed =>
      'The PIN on the server could not be cleared. If it is still set, ask a server administrator to remove it.';

  @override
  String get requirePinToAccess => 'Zahtijevaj PIN za pristup svom računu';

  @override
  String get changePin => 'Promjena PIN-a';

  @override
  String get setNewPinCode => 'Postavite novi PIN kod';

  @override
  String get removePin => 'Ukloni PIN';

  @override
  String get removePinProtection => 'Uklonite zaštitu PIN kodom';

  @override
  String get screensaver => 'Čuvar zaslona';

  @override
  String get inAppScreensaver => 'Čuvar zaslona unutar aplikacije';

  @override
  String get enableBuiltInScreensaver => 'Omogućite ugrađeni čuvar zaslona';

  @override
  String get mode => 'Način';

  @override
  String get libraryArt => 'Knjižnica čl';

  @override
  String get logo => 'Logotip';

  @override
  String get clock => 'Sat';

  @override
  String get timeout => 'Istek vremena';

  @override
  String minutesShort(int minutes) {
    return '$minutes min';
  }

  @override
  String get dimmingLevel => 'Razina zatamnjenja';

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
  String get maxAgeRating => 'Maksimalna dobna ocjena';

  @override
  String get any => 'Bilo koje';

  @override
  String agePlusValue(int age) {
    return '$age+';
  }

  @override
  String get requireAgeRating => 'Zahtijeva dobnu ocjenu';

  @override
  String get onlyShowRatedContent => 'Prikaži samo ocijenjeni sadržaj';

  @override
  String get displayClockDuringScreensaver =>
      'Prikaz sata tijekom čuvara zaslona';

  @override
  String get clockModeStatic => 'Statični';

  @override
  String get clockModeBouncing => 'Odbijajući';

  @override
  String get screensaverGeneralSettings => 'Opće postavke';

  @override
  String get screensaverVisualComponents => 'Visual Components';

  @override
  String get screensaverLibraryContent => 'Library Content';

  @override
  String get screensaverBackdrop => 'Pozadina';

  @override
  String get screensaverBackdropBlack => 'Crna';

  @override
  String get screensaverBackdropMoonfin => 'Moonfin';

  @override
  String get screensaverBackdropCalm => 'Calm';

  @override
  String get screensaverBackdropNeonPulse => 'Neonski puls';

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
  String get rottenTomatoesCritics => 'Rotten Tomatoes (Kritičari)';

  @override
  String get rottenTomatoesAudience => 'Rotten Tomatoes (publika)';

  @override
  String get imdb => 'IMDb';

  @override
  String get tmdb => 'TMDB';

  @override
  String get metacritic => 'Metakritičan';

  @override
  String get metacriticUser => 'Metacritic (korisnik)';

  @override
  String get trakt => 'Trakt';

  @override
  String get letterboxd => 'Letterboxd';

  @override
  String get myAnimeList => 'MyAnimeList';

  @override
  String get aniList => 'AniList';

  @override
  String get communityRating => 'Ocjena zajednice';

  @override
  String get ratings => 'Ocjene';

  @override
  String get additionalRatings => 'Dodatne ocjene';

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
  String get showMdbListAndTmdbRatings => 'Prikaži MDBList i TMDB ocjene';

  @override
  String get ratingLabels => 'Oznake ocjena';

  @override
  String get showLabelsNextToIcons => 'Prikaži oznake pored ikona ocjenjivanja';

  @override
  String get ratingBadges => 'Oznake ocjena';

  @override
  String get showDecorativeBadges => 'Prikaži ukrasne značke iza ocjena';

  @override
  String get episodeRatings => 'Ocjene epizoda';

  @override
  String get showRatingsOnEpisodes => 'Prikaži ocjene pojedinačnih epizoda';

  @override
  String get ratingSources => 'Izvori ocjena';

  @override
  String get ratingSourcesDescription =>
      'Omogućite i promijenite redoslijed izvora ocjenjivanja prikazanih u cijeloj aplikaciji';

  @override
  String get pluginDetected => 'Dodatak otkriven';

  @override
  String get pluginNotDetected => 'Dodatak nije otkriven';

  @override
  String get pluginNotDetectedDescription =>
      'Dodatak poslužitelja trenutno nije otkriven. Lokalne postavke i dalje koriste svoje spremljene vrijednosti ili ugrađene zadane postavke.';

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
  String get recentRequests => 'Nedavni zahtjevi';

  @override
  String get recentlyAdded => 'Nedavno dodano';

  @override
  String get trending => 'U trendu';

  @override
  String get popularMovies => 'Popularni filmovi';

  @override
  String get movieGenres => 'Filmski žanrovi';

  @override
  String get upcomingMovies => 'Nadolazeći filmovi';

  @override
  String get studios => 'Studiji';

  @override
  String get popularSeries => 'Popularna serija';

  @override
  String get seriesGenres => 'Žanrovi serije';

  @override
  String get upcomingSeries => 'Nadolazeće serije';

  @override
  String get networks => 'mreže';

  @override
  String get tags => 'oznake';

  @override
  String get genresAndTags => 'Genres and Tags';

  @override
  String get seerrDiscoveryRows => 'Seerr redovi otkrivanja';

  @override
  String get seerrDiscoverSliders => 'Seerr Discover Sliders';

  @override
  String get yourWatchlist => 'Your Watchlist';

  @override
  String get resetRowsToDefaults => 'Vrati retke na zadane vrijednosti';

  @override
  String get enableSeerr => 'Omogući Seerr';

  @override
  String get showSeerrInNavigation =>
      'Prikaži Seerr u navigaciji (zahtijeva dodatak za poslužitelj)';

  @override
  String get seerrUnavailable =>
      'Nije dostupno jer je podrška za dodatak poslužitelja Seerr onemogućena.';

  @override
  String get nsfwFilter => 'NSFW filter';

  @override
  String get hideAdultContent => 'Sakrij sadržaj za odrasle u rezultatima';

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
  String get seerrNotificationsSection => 'Obavijesti';

  @override
  String get seerrNotifyNewRequestsTitle => 'Obavijesti o novim zahtjevima';

  @override
  String get seerrNotifyNewRequestsSubtitle =>
      'Obavijesti me kad netko pošalje zahtjev';

  @override
  String get seerrNotifyLibraryAddedTitle => 'Ažuriranja zahtjeva';

  @override
  String get seerrNotifyLibraryAddedSubtitle =>
      'Odobreno, odbijeno i dodano u vašu biblioteku';

  @override
  String get seerrNotifyIssuesTitle => 'Ažuriranja problema';

  @override
  String get seerrNotifyIssuesSubtitle => 'Novi problemi, odgovori i rješenja';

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
  String get notificationsTitle => 'Obavijesti';

  @override
  String get notificationsSettingsSubtitle =>
      'Alerts from your server, quiet hours, and history';

  @override
  String get notificationsSeerrLink =>
      'Choose which request, issue, and library alerts you get';

  @override
  String get notificationsLibrarySection => 'Biblioteka';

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
  String get notificationsRecordings => 'Snimke';

  @override
  String get notificationsRecordingsSubtitle =>
      'When a recording you scheduled finishes or fails';

  @override
  String get notificationsOtherSection => 'ostalo';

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
  String get notificationChannelGeneral => 'Općenito';

  @override
  String get notificationChannelRequests => 'New requests';

  @override
  String get notificationChannelRequestUpdates => 'Request updates';

  @override
  String get notificationChannelIssues => 'Problemi';

  @override
  String get notificationChannelNewMedia => 'New media';

  @override
  String get notificationChannelReminders => 'Reminders';

  @override
  String get notificationChannelMessages => 'Server messages';

  @override
  String get notificationChannelWatchParty => 'Watch parties';

  @override
  String get notificationChannelRecordings => 'Snimke';

  @override
  String loggedInAs(String username) {
    return 'Prijavljeni ste kao: $username';
  }

  @override
  String get discoverRows => 'Seerr stranica za otkrivanje';

  @override
  String get discoverRowsDescriptionPlugin =>
      'Omogućite retke koje želite vidjeti na Seerr početnoj stranici. Povucite za promjenu redoslijeda. Prilagođeni redoslijed sinkronizira se s dodatkom Moonbase.';

  @override
  String get discoverRowsDescription =>
      'Omogućite retke koje želite vidjeti na Seerr početnoj stranici. Povucite za promjenu redoslijeda. Prilagođeni redoslijed sinkronizira se s dodatkom Moonbase.';

  @override
  String get enabled => 'Omogućeno';

  @override
  String get hidden => 'Skriven';

  @override
  String get aboutTitle => 'Oko';

  @override
  String versionValue(String version) {
    return 'Verzija $version';
  }

  @override
  String get openSourceLicenses => 'Licence otvorenog koda';

  @override
  String get sourceCode => 'Izvorni kod';

  @override
  String get sourceCodeUrl => 'https://github.com/Moonfin-Client/Moonfin-Core';

  @override
  String get checkForUpdatesNow => 'Provjerite sada ažuriranja';

  @override
  String get checksLatestDesktopRelease =>
      'Provjerava najnovije izdanje za stolna računala za ovu platformu';

  @override
  String get youAreUpToDate => 'U toku ste.';

  @override
  String get couldNotCheckForUpdates =>
      'Trenutno ne mogu provjeriti ima li ažuriranja.';

  @override
  String get noCompatibleUpdate =>
      'Za ovu platformu nije pronađen kompatibilan paket ažuriranja.';

  @override
  String get updateChecksNotSupported =>
      'Provjere ažuriranja nisu podržane na ovoj platformi.';

  @override
  String get updateNotificationsDisabled =>
      'Obavijesti o ažuriranju su onemogućene.';

  @override
  String get pleaseWaitBeforeChecking => 'Pričekajte prije ponovne provjere.';

  @override
  String get latestUpdateAlreadyShown =>
      'Najnovije ažuriranje već je prikazano.';

  @override
  String get updateAvailable => 'Ažuriranje dostupno.';

  @override
  String updateAvailableVersion(String version) {
    return 'Dostupno ažuriranje: v$version';
  }

  @override
  String get updateNotifications => 'Obavijesti o ažuriranju';

  @override
  String get showWhenUpdatesAvailable => 'Prikaži kada su dostupna ažuriranja';

  @override
  String updateAvailableTitle(String version) {
    return 'Dostupna verzija v$version';
  }

  @override
  String get readReleaseNotes => 'Pročitajte napomene o izdanju';

  @override
  String get downloadingUpdate => 'Preuzimanje ažuriranja...';

  @override
  String get updateDownloadFailed =>
      'Preuzimanje ažuriranja nije uspjelo. Molimo pokušajte ponovo.';

  @override
  String get openReleasesPage => 'Otvori stranicu s izdanjima';

  @override
  String get navigation => 'Navigacija';

  @override
  String get watchedIndicatorsBackdrops => 'Gledani indikatori, kulise';

  @override
  String get focusColorWatchedIndicatorsBackdrops =>
      'Boja fokusa, indikatori praćenja, pozadine';

  @override
  String get navbarStyleToolbarAppearance =>
      'Stil navigacijske trake, gumbi alatne trake, izgled';

  @override
  String get featuredContentAppearance => 'Istaknuti sadržaj, izgled';

  @override
  String gbValue(String value) {
    return '$value GB';
  }

  @override
  String mbValue(int value) {
    return '$value MB';
  }

  @override
  String get imageCacheLimit => 'Ograničenje predmemorije slika';

  @override
  String get clearImageCache => 'Očisti predmemoriju slika';

  @override
  String get imageCacheCleared => 'Predmemorija slika je očišćena';

  @override
  String get clear => 'Očisti';

  @override
  String get browse => 'Pregledaj';

  @override
  String get noResults => 'Nema rezultata';

  @override
  String get seerrAvailableStatus => 'na raspolaganju';

  @override
  String get seerrRequestedStatus => 'Zatraženo';

  @override
  String get seerrDownloading => 'Preuzimanje';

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
    return 'Preuzimanje · $percent%';
  }

  @override
  String get seerrImportingStatus => 'Uvoz';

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
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count stavki',
      few: '$count stavke',
      one: '$count stavka',
    );
    return '$_temp0';
  }

  @override
  String get seerrSettings => 'Seerr postavke';

  @override
  String get requestMore => 'Zatražite više';

  @override
  String get requestMore4k => 'Request More in 4K';

  @override
  String get request => 'Zahtjev';

  @override
  String get request4k => 'Request 4K';

  @override
  String get requested4k => '4K Requested';

  @override
  String get cancelRequest => 'Otkaži zahtjev';

  @override
  String get cancelRequest4k => 'Cancel 4K Request';

  @override
  String get playInMoonfin => 'Igrajte u Moonfin';

  @override
  String get requestedByLabel => 'Requested by';

  @override
  String requestedByName(String name) {
    return 'Zatražio/la: $name';
  }

  @override
  String get manageRequests => 'Manage Requests';

  @override
  String get watchlist => 'Watchlist';

  @override
  String get onWatchlist => 'On Watchlist';

  @override
  String get approve => 'Odobriti';

  @override
  String get declineAction => 'Pad';

  @override
  String get similar => 'Sličan';

  @override
  String get recommendations => 'Preporuke';

  @override
  String cancelRequestForTitle(String title) {
    return 'Otkazati zahtjev za „$title”?';
  }

  @override
  String cancelCountRequestsForTitle(int count, String title) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Otkazati $count zahtjeva za „$title”?',
      few: 'Otkazati $count zahtjeva za „$title”?',
      one: 'Otkazati $count zahtjev za „$title”?',
    );
    return '$_temp0';
  }

  @override
  String get keep => 'Zadržati';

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
      'Stavka nije pronađena u vašoj biblioteci Moonfin';

  @override
  String get errorSearchingLibrary => 'Pogreška pri pretraživanju knjižnice';

  @override
  String budgetAmount(String amount) {
    return 'Proračun: \$$amount';
  }

  @override
  String revenueAmount(String amount) {
    return 'Prihod: \$$amount';
  }

  @override
  String seasonsCount(int count, String label) {
    return '$count $label';
  }

  @override
  String requestSeriesOrMovie(String type) {
    return 'Zatraži $type';
  }

  @override
  String requestSeriesOrMovie4k(String type) {
    return 'Request 4K $type';
  }

  @override
  String get submitRequest => 'Pošalji zahtjev';

  @override
  String get allSeasons => 'Sva godišnja doba';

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
  String get advancedOptions => 'Napredne opcije';

  @override
  String get noServiceServersConfigured =>
      'Nema konfiguriranih poslužitelja usluga';

  @override
  String get server => 'poslužitelj';

  @override
  String get qualityProfile => 'Profil kvalitete';

  @override
  String get rootFolder => 'Korijenska mapa';

  @override
  String get showMore => 'Prikaži više';

  @override
  String get appearances => 'Filmografija';

  @override
  String get crewSection => 'Posada';

  @override
  String get noRequests => 'Nema zahtjeva';

  @override
  String get pendingStatus => 'Na čekanju';

  @override
  String get declinedStatus => 'Odbijeno';

  @override
  String get partiallyAvailable => 'Djelomično dostupno';

  @override
  String get downloadingStatus => 'Preuzimanje';

  @override
  String get approvedStatus => 'Odobreno';

  @override
  String get notRequestedStatus => 'Nije traženo';

  @override
  String get blocklistedStatus => 'Na popisu blokiranih';

  @override
  String get deletedStatus => 'Izbrisano';

  @override
  String get failedStatus => 'Neuspješno';

  @override
  String get processingStatus => 'U obradi';

  @override
  String modifiedByName(String name) {
    return 'Izmijenio/la: $name';
  }

  @override
  String get completedStatus => 'Dovršeno';

  @override
  String get requestErrorDuplicate => 'Ovaj je naslov već zatražen';

  @override
  String get requestErrorQuota => 'Dosegnuto je ograničenje zahtjeva';

  @override
  String get requestErrorBlocklisted => 'Ovaj je naslov na popisu blokiranih';

  @override
  String get requestErrorNoSeasons => 'Nema više sezona koje se mogu zatražiti';

  @override
  String get requestErrorPermission =>
      'Nemate dopuštenje za slanje ovog zahtjeva';

  @override
  String get seerrRequestsTitle => 'Zahtjevi';

  @override
  String get seerrIssuesTitle => 'Problemi';

  @override
  String get sortNewest => 'Najnovije';

  @override
  String get sortLastModified => 'Zadnje izmijenjeno';

  @override
  String get noIssues => 'Nema problema';

  @override
  String movieQuotaRemaining(int remaining, int limit) {
    return 'Preostalo $remaining od $limit zahtjeva za filmove';
  }

  @override
  String seasonQuotaRemaining(int remaining, int limit) {
    return 'Preostalo $remaining od $limit zahtjeva za sezone';
  }

  @override
  String partOfCollectionName(String name) {
    return 'Dio kolekcije $name';
  }

  @override
  String get viewCollection => 'Prikaži kolekciju';

  @override
  String get requestCollection => 'Zatraži kolekciju';

  @override
  String requestMoviesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zatraži $count filmova',
      few: 'Zatraži $count filma',
      one: 'Zatraži $count film',
    );
    return '$_temp0';
  }

  @override
  String requestingProgress(int current, int total) {
    return 'Slanje zahtjeva $current od $total...';
  }

  @override
  String requestedMoviesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zatraženo $count filmova',
      few: 'Zatražena $count filma',
      one: 'Zatražen $count film',
    );
    return '$_temp0';
  }

  @override
  String requestedMoviesPartial(int ok, int total) {
    return 'Zatraženo $ok od $total filmova';
  }

  @override
  String get reportIssue => 'Prijavi problem';

  @override
  String get issueTypeVideo => 'Video';

  @override
  String get issueTypeAudio => 'Zvuk';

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
  String get whatsWrong => 'Što nije u redu?';

  @override
  String get allEpisodes => 'Sve epizode';

  @override
  String get episode => 'Epizoda';

  @override
  String get openStatus => 'Otvoreno';

  @override
  String get resolvedStatus => 'Riješeno';

  @override
  String get resolveAction => 'Riješi';

  @override
  String get reopenAction => 'Ponovno otvori';

  @override
  String reportedByName(String name) {
    return 'Prijavio/la: $name';
  }

  @override
  String commentsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count komentara',
      few: '$count komentara',
      one: '$count komentar',
    );
    return '$_temp0';
  }

  @override
  String get addComment => 'Dodajte komentar';

  @override
  String get deleteIssueConfirm => 'Izbrisati ovaj problem?';

  @override
  String get submitReport => 'Pošalji prijavu';

  @override
  String get tmdbScore => 'TMDB rezultat';

  @override
  String get releaseDateLabel => 'Datum izlaska';

  @override
  String get firstAirDateLabel => 'Prvi datum emitiranja';

  @override
  String get revenueLabel => 'Prihod';

  @override
  String get runtimeLabel => 'Trajanje';

  @override
  String get budgetLabel => 'Proračun';

  @override
  String get originalLanguageLabel => 'Izvorni jezik';

  @override
  String get seasonsLabel => 'Sezone';

  @override
  String get episodesLabel => 'Epizode';

  @override
  String get access => 'Pristup';

  @override
  String get add => 'Dodaj';

  @override
  String get address => 'Adresa';

  @override
  String get analytics => 'Analitika';

  @override
  String get catalog => 'Katalog';

  @override
  String get content => 'Sadržaj';

  @override
  String get copy => 'Kopirati';

  @override
  String get create => 'Stvoriti';

  @override
  String get disable => 'Onemogući';

  @override
  String get done => 'Gotovo';

  @override
  String get edit => 'Uredi';

  @override
  String get encoding => 'Kodiranje';

  @override
  String get error => 'Greška';

  @override
  String get forward => 'Naprijed';

  @override
  String get general => 'Općenito';

  @override
  String get go => 'Ići';

  @override
  String get install => 'Instalirati';

  @override
  String get installed => 'instalirano';

  @override
  String get interval => 'Interval';

  @override
  String get name => 'Ime';

  @override
  String get networking => 'umrežavanje';

  @override
  String get next => 'Dalje';

  @override
  String get path => 'Put';

  @override
  String get paused => 'Pauzirano';

  @override
  String get permissions => 'Dozvole';

  @override
  String get processing => 'Obrada';

  @override
  String get profile => 'Profil';

  @override
  String get provider => 'Davatelj';

  @override
  String get refresh => 'Osvježiti';

  @override
  String get remote => 'Udaljeno';

  @override
  String get rename => 'Preimenovati';

  @override
  String get revoke => 'Opozvati';

  @override
  String get role => 'Uloga';

  @override
  String get root => 'Korijen';

  @override
  String get run => 'Trčanje';

  @override
  String get search => 'Pretraži';

  @override
  String get select => 'Odaberite';

  @override
  String get send => 'Poslati';

  @override
  String get sessions => 'Sjednice';

  @override
  String get set => 'Set';

  @override
  String get status => 'Status';

  @override
  String get stop => 'Zaustavi';

  @override
  String get streaming => 'Streaming';

  @override
  String get time => 'Vrijeme';

  @override
  String get trickplay => 'Trickplay';

  @override
  String get uninstall => 'Deinstaliraj';

  @override
  String get up => 'Gore';

  @override
  String get update => 'Ažurirati';

  @override
  String get upload => 'Prijenos';

  @override
  String get unmute => 'Uključi zvuk';

  @override
  String get mute => 'Isključi zvuk';

  @override
  String get branding => 'Brendiranje';

  @override
  String get adminDrawerDashboard => 'Nadzorna ploča';

  @override
  String get adminDrawerAnalytics => 'Analitika';

  @override
  String get adminDrawerSettings => 'postavke';

  @override
  String get adminDrawerBranding => 'Brendiranje';

  @override
  String get adminDrawerUsers => 'Korisnici';

  @override
  String get adminDrawerLibraries => 'Biblioteke';

  @override
  String get adminDrawerDisplay => 'Prikaz';

  @override
  String get adminDrawerMetadata => 'Metapodaci';

  @override
  String get adminDrawerNfo => 'NFO postavke';

  @override
  String get adminDrawerTranscoding => 'Transkodiranje';

  @override
  String get adminDrawerResume => 'Nastavi';

  @override
  String get adminDrawerStreaming => 'Streaming';

  @override
  String get adminDrawerTrickplay => 'Trickplay';

  @override
  String get adminDrawerDevices => 'Uređaji';

  @override
  String get adminDrawerActivity => 'Aktivnost';

  @override
  String get adminDrawerNetworking => 'umrežavanje';

  @override
  String get adminDrawerApiKeys => 'API ključevi';

  @override
  String get adminDrawerBackups => 'Sigurnosne kopije';

  @override
  String get adminDrawerLogs => 'Dnevnici';

  @override
  String get adminDrawerScheduledTasks => 'Planirani zadaci';

  @override
  String get adminDrawerPlugins => 'Dodaci';

  @override
  String get adminDrawerRepositories => 'Spremišta';

  @override
  String get adminDrawerLiveTv => 'TV uživo';

  @override
  String get adminExitTooltip => 'Izlaz iz administratora';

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
  String get adminEmbyConnect => 'Emby Povežite se';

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
  String get adminTranscodingHwaAdvanced => 'Napredno';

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
  String get adminExternalIdTypeBook => 'Knjiga';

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
  String get adminImageTypeMenu => 'Izbornik';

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
  String get adminMetadataFieldArtists => 'Izvođači';

  @override
  String get adminMetadataFieldAlbumArtists => 'Album artists';

  @override
  String get adminMetadataFieldAlbum => 'Album';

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
  String get adminMetadataSectionRatings => 'Ocjene';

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
  String get adminLiveTvTabRecordings => 'Snimke';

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
  String get adminLogLevelNone => 'Ništa';

  @override
  String get adminActivityAllUsers => 'All users';

  @override
  String adminTaskLastRan(String time, String duration) {
    return 'Last ran $time, taking $duration.';
  }

  @override
  String get adminTaskResultFailed => 'Neuspješno';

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
  String get adminLogWatch => 'Gledaj';

  @override
  String get adminLogStopWatching => 'Stop watching';

  @override
  String get adminPluginInstallConfirmTitle => 'Confirm plugin installation';

  @override
  String get adminPluginInstallDisclaimer =>
      'Installing a third party plugin carries risks. It may contain unstable or malicious code, and it can change at any time. Only install plugins from authors you trust, and know what they can do, such as query outside services, slow down library scans or add background work.';

  @override
  String get adminGroupOverview => 'Pregled';

  @override
  String get adminGroupLibrary => 'Biblioteka';

  @override
  String get adminGroupPlayback => 'Reprodukcija';

  @override
  String get adminGroupPeople => 'Osobe';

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
      'Učitavanje nadzorne ploče nije uspjelo';

  @override
  String get adminMediaOverview => 'Pregled medija';

  @override
  String get adminMediaTotalsError =>
      'Nije moguće učitati ukupne medije poslužitelja.';

  @override
  String get adminMediaOverviewSubtitle =>
      'Brzo čitanje o tome koliko sadržaja ima na ovom poslužitelju.';

  @override
  String adminPluginUpdatesAvailable(int count) {
    return 'Dostupna ažuriranja dodataka: $count';
  }

  @override
  String adminPluginsRequiringRestart(int count) {
    return 'Dodaci koji zahtijevaju ponovno pokretanje: $count';
  }

  @override
  String adminFailedScheduledTasks(int count) {
    return 'Neuspjeli zakazani zadaci: $count';
  }

  @override
  String get analyticsMediaDistribution => 'Distribucija medija';

  @override
  String get analyticsVideoCodecs => 'Video kodeci';

  @override
  String get analyticsAudioCodecs => 'Audio kodeci';

  @override
  String get analyticsContainers => 'Kontejneri';

  @override
  String get analyticsTopGenres => 'Najbolji žanrovi';

  @override
  String get analyticsReleaseYears => 'Godine izdanja';

  @override
  String get analyticsContentRatings => 'Ocjene sadržaja';

  @override
  String get analyticsRuntimeBuckets => 'Kante za vrijeme izvođenja';

  @override
  String get analyticsFileFormats => 'Formati datoteka';

  @override
  String get analyticsNoData => 'Nema dostupnih podataka.';

  @override
  String get adminServerInfo => 'Informacije o poslužitelju';

  @override
  String get adminRestartPending => 'Ponovno pokretanje na čekanju';

  @override
  String get adminServerPaths => 'Putovi poslužitelja';

  @override
  String get adminServerActions => 'Akcije poslužitelja';

  @override
  String get adminRestartServer => 'Ponovno pokrenite poslužitelj';

  @override
  String get adminShutdownServer => 'Isključi poslužitelj';

  @override
  String get adminLibraryScanStarted => 'Počelo je skeniranje knjižnice';

  @override
  String errorGeneric(String error) {
    return 'Greška: $error';
  }

  @override
  String get adminServerRebootInProgress =>
      'Ponovno pokretanje poslužitelja u tijeku';

  @override
  String get adminServerRebootMessage =>
      'Ponovno pokretanje poslužitelja u tijeku, ponovno pokrenite Moonfin';

  @override
  String get adminActiveSessions => 'Aktivne sesije';

  @override
  String get adminSessionsLoadFailed => 'Učitavanje sesija nije uspjelo';

  @override
  String get adminNoActiveSessions => 'Nema aktivnih sesija';

  @override
  String get adminRecentActivity => 'Nedavna aktivnost';

  @override
  String get adminNoRecentActivity => 'Nema nedavnih aktivnosti';

  @override
  String adminCommandFailed(String error) {
    return 'Naredba nije uspjela: $error';
  }

  @override
  String get adminSendMessage => 'Pošalji poruku';

  @override
  String get adminMessageTextHint => 'Tekst poruke';

  @override
  String get adminSetVolume => 'Postavite glasnoću';

  @override
  String get sessionPrev => 'Pret';

  @override
  String get sessionRewind => 'Premotati';

  @override
  String get sessionForward => 'Naprijed';

  @override
  String get sessionNext => 'Sljedeće';

  @override
  String get sessionVolumeDown => 'svezak –';

  @override
  String get sessionVolumeUp => 'Gl. +';

  @override
  String get uhd4k => '4K';

  @override
  String get nowPlaying => 'Sada svira';

  @override
  String get volume => 'Glasnoća';

  @override
  String get actions => 'Radnje';

  @override
  String get videoCodec => 'Video kodek';

  @override
  String get audioCodec => 'Audio kodek';

  @override
  String get hwAccel => 'HW ubrzanje';

  @override
  String get completion => 'Završetak';

  @override
  String get adminClearDates => 'Jasni datumi';

  @override
  String get adminActivitySeverityAll => 'Sve razine ozbiljnosti';

  @override
  String get adminActivityDateRange => 'Raspon datuma';

  @override
  String adminActivityLoadFailed(String error) {
    return 'Učitavanje zapisnika aktivnosti nije uspjelo: $error';
  }

  @override
  String get adminNoActivityEntries => 'Nema unosa aktivnosti';

  @override
  String get adminEditDeviceName => 'Uredi naziv uređaja';

  @override
  String get adminCustomName => 'Prilagođeno ime';

  @override
  String get adminDeviceNameUpdated => 'Naziv uređaja ažuriran';

  @override
  String adminDeviceUpdateFailed(String error) {
    return 'Ažuriranje uređaja nije uspjelo: $error';
  }

  @override
  String get adminDeleteDevice => 'Izbriši uređaj';

  @override
  String get adminDeviceDeleted => 'Uređaj izbrisan';

  @override
  String adminDeviceDeleteFailed(String error) {
    return 'Brisanje uređaja nije uspjelo: $error';
  }

  @override
  String adminRemoveDeviceConfirm(String name) {
    return 'Ukloniti uređaj „$name”? Korisnik će se morati ponovno prijaviti na ovom uređaju.';
  }

  @override
  String get adminDeleteAllDevices => 'Izbriši sve uređaje';

  @override
  String adminDeleteAllDevicesConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Ukloniti $count uređaja? Zahvaćeni korisnici morat će se ponovno prijaviti. Vaš trenutni uređaj nije zahvaćen.',
      few:
          'Ukloniti $count uređaja? Zahvaćeni korisnici morat će se ponovno prijaviti. Vaš trenutni uređaj nije zahvaćen.',
      one:
          'Ukloniti $count uređaj? Zahvaćeni korisnici morat će se ponovno prijaviti. Vaš trenutni uređaj nije zahvaćen.',
    );
    return '$_temp0';
  }

  @override
  String get adminDevicesDeletedAll => 'Uređaji su uklonjeni';

  @override
  String adminDevicesDeletedPartial(int count) {
    return 'Neki su uređaji uklonjeni; $count nije bilo moguće ukloniti.';
  }

  @override
  String get adminDevicesLoadFailed => 'Učitavanje uređaja nije uspjelo';

  @override
  String get adminSearchDevices => 'Pretražite uređaje';

  @override
  String get adminThisDevice => 'Ovaj uređaj';

  @override
  String get adminEditName => 'Uredi ime';

  @override
  String get adminLibrariesLoadFailed => 'Učitavanje biblioteka nije uspjelo';

  @override
  String get adminNoLibraries => 'Nema konfiguriranih biblioteka';

  @override
  String get adminScanAllLibraries => 'Skeniraj sve biblioteke';

  @override
  String get adminAddLibrary => 'Dodaj biblioteku';

  @override
  String adminScanFailed(String error) {
    return 'Pokretanje skeniranja nije uspjelo: $error';
  }

  @override
  String get adminRenameLibrary => 'Preimenuj biblioteku';

  @override
  String get adminNewName => 'Novo ime';

  @override
  String adminLibraryRenamed(String name) {
    return 'Biblioteka je preimenovana u „$name”';
  }

  @override
  String adminRenameFailed(String error) {
    return 'Preimenovanje nije uspjelo: $error';
  }

  @override
  String get adminDeleteLibrary => 'Izbriši biblioteku';

  @override
  String adminLibraryDeleted(String name) {
    return 'Biblioteka „$name” je izbrisana';
  }

  @override
  String adminLibraryDeleteFailed(String error) {
    return 'Brisanje biblioteke nije uspjelo: $error';
  }

  @override
  String adminAddPathFailed(String error) {
    return 'Dodavanje putanje nije uspjelo: $error';
  }

  @override
  String get adminRemovePath => 'Ukloni put';

  @override
  String adminRemovePathConfirm(String path) {
    return 'Ukloniti „$path” iz ove biblioteke?';
  }

  @override
  String adminRemovePathFailed(String error) {
    return 'Uklanjanje putanje nije uspjelo: $error';
  }

  @override
  String get adminLibraryLoadFailed => 'Učitavanje biblioteke nije uspjelo';

  @override
  String get adminNoMediaPaths => 'Nisu konfigurirane staze medija';

  @override
  String get adminAddPath => 'Dodaj put';

  @override
  String get adminBrowseFilesystem =>
      'Pregledaj datotečni sustav poslužitelja:';

  @override
  String get adminPreferredMetadataLanguage => 'Preferirani jezik metapodataka';

  @override
  String get adminMetadataLanguageHint => 'npr. en, de, fr';

  @override
  String get adminMetadataCountryCode => 'Šifra države metapodataka';

  @override
  String get adminMetadataCountryHint => 'npr. SAD, Njemačka, Francuska';

  @override
  String get adminLibraryTabPaths => 'Putanje';

  @override
  String get adminLibraryTabOptions => 'Opcije';

  @override
  String get adminLibraryTabDownloaders => 'Preuzimatelji';

  @override
  String get adminLibMetadataSavers => 'Spremanje metapodataka';

  @override
  String get adminLibSubtitleDownloaders => 'Preuzimatelji titlova';

  @override
  String get adminLibLyricDownloaders => 'Preuzimatelji tekstova pjesama';

  @override
  String adminLibMetadataDownloadersFor(String type) {
    return 'Preuzimatelji metapodataka: $type';
  }

  @override
  String adminLibImageFetchersFor(String type) {
    return 'Dohvaćanje slika: $type';
  }

  @override
  String get adminLibNoDownloaders =>
      'Ovaj poslužitelj ne nudi preuzimatelje za ovu vrstu biblioteke.';

  @override
  String get adminLibrarySectionGeneral => 'Općenito';

  @override
  String get adminLibrarySectionMetadata => 'Metapodaci';

  @override
  String get adminLibrarySectionEmbedded => 'Ugrađeni podaci';

  @override
  String get adminLibrarySectionSubtitles => 'Titlovi';

  @override
  String get adminLibrarySectionImages => 'Slike';

  @override
  String get adminLibrarySectionSeries => 'Serije';

  @override
  String get adminLibrarySectionMusic => 'Glazba';

  @override
  String get adminLibrarySectionMovies => 'Filmovi';

  @override
  String get adminLibRealtimeMonitor => 'Omogući nadzor u stvarnom vremenu';

  @override
  String get adminLibRealtimeMonitorHint =>
      'Otkrij promjene datoteka i automatski ih obradi.';

  @override
  String get adminLibEnablePhotos => 'Prikaži fotografije';

  @override
  String get adminLibSaveLocalMetadata => 'Spremi grafiku u medijske mape';

  @override
  String get adminLibRefreshInterval => 'Automatsko osvježavanje metapodataka';

  @override
  String get adminLibRefreshNever => 'Nikad';

  @override
  String get adminLibDefault => 'Zadano';

  @override
  String get adminLibDisplayTitle => 'Prikaz';

  @override
  String get adminLibDisplaySection => 'Prikaz biblioteke';

  @override
  String get adminLibFolderView =>
      'Prikaži prikaz mapa za obične medijske mape';

  @override
  String get adminLibSpecialsInSeasons =>
      'Prikaži specijalne epizode unutar sezona u kojima su emitirane';

  @override
  String get adminLibGroupMovies => 'Grupiraj filmove u kolekcije';

  @override
  String get adminLibGroupShows => 'Grupiraj serije u kolekcije';

  @override
  String get adminLibExternalSuggestions =>
      'Prikaži vanjski sadržaj u prijedlozima';

  @override
  String get adminLibDateAddedSection => 'Ponašanje datuma dodavanja';

  @override
  String get adminLibDateAddedLabel => 'Koristi datum dodavanja iz';

  @override
  String get adminLibDateAddedImport => 'Datum skeniranja u biblioteku';

  @override
  String get adminLibDateAddedFile => 'Datum stvaranja datoteke';

  @override
  String get adminLibMetadataTitle => 'Metapodaci i slike';

  @override
  String get adminLibMetadataLangSection => 'Željeni jezik metapodataka';

  @override
  String get adminLibChaptersSection => 'Poglavlja';

  @override
  String get adminLibDummyChapterDuration =>
      'Trajanje zamjenskog poglavlja (sekunde)';

  @override
  String get adminLibDummyChapterDurationHint =>
      'Duljina poglavlja koja se generiraju za medije bez njih. Postavite na 0 za onemogućivanje.';

  @override
  String get adminLibChapterImageResolution => 'Razlučivost slike poglavlja';

  @override
  String get adminLibNfoTitle => 'NFO postavke';

  @override
  String get adminLibNfoHelp =>
      'NFO metapodaci kompatibilni su s Kodijem i sličnim klijentima. Postavke se primjenjuju na sve biblioteke koje spremaju NFO metapodatke.';

  @override
  String get adminLibKodiUser =>
      'Korisnik čiji se podaci o gledanju spremaju u NFO datoteke';

  @override
  String get adminLibSaveImagePaths => 'Spremi putanje slika u NFO datoteke';

  @override
  String get adminLibPathSubstitution =>
      'Omogući zamjenu putanja za putanje slika u NFO datotekama';

  @override
  String get adminLibExtraThumbs =>
      'Kopiraj extrafanart slike u mapu extrathumbs';

  @override
  String get adminLibNone => 'Ništa';

  @override
  String adminLibRefreshDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days dana',
      few: '$days dana',
      one: '$days dan',
    );
    return '$_temp0';
  }

  @override
  String get adminLibEmbeddedTitles => 'Koristi ugrađene naslove';

  @override
  String get adminLibEmbeddedExtrasTitles =>
      'Koristi ugrađene naslove za dodatke';

  @override
  String get adminLibEmbeddedEpisodeInfos =>
      'Koristi ugrađene podatke o epizodama';

  @override
  String get adminLibAllowEmbeddedSubtitles => 'Dopusti ugrađene titlove';

  @override
  String get adminLibEmbeddedAllowAll => 'Dopusti sve';

  @override
  String get adminLibEmbeddedAllowText => 'Samo tekst';

  @override
  String get adminLibEmbeddedAllowImage => 'Samo slika';

  @override
  String get adminLibEmbeddedAllowNone => 'Ništa';

  @override
  String get adminLibSkipIfEmbeddedSubs =>
      'Preskoči preuzimanje ako postoje ugrađeni titlovi';

  @override
  String get adminLibSkipIfAudioMatches =>
      'Preskoči preuzimanje ako se audiozapis podudara s jezikom preuzimanja';

  @override
  String get adminLibRequirePerfectMatch =>
      'Zahtijevaj savršeno podudaranje titlova';

  @override
  String get adminLibSaveSubtitlesWithMedia => 'Spremi titlove u medijske mape';

  @override
  String get adminLibChapterImageExtraction => 'Izdvoji slike poglavlja';

  @override
  String get adminLibChapterImagesDuringScan =>
      'Izdvoji slike poglavlja tijekom skeniranja biblioteke';

  @override
  String get adminLibTrickplayExtraction =>
      'Omogući izdvajanje trickplay slika';

  @override
  String get adminLibTrickplayDuringScan =>
      'Izdvoji trickplay slike tijekom skeniranja biblioteke';

  @override
  String get adminLibSaveTrickplayWithMedia =>
      'Spremi trickplay slike u medijske mape';

  @override
  String get adminLibAutomaticSeriesGrouping =>
      'Automatski spoji serije raspoređene u više mapa';

  @override
  String get adminLibSeasonZeroName => 'Prikazani naziv sezone nula';

  @override
  String get adminLibLufsScan =>
      'Omogući LUFS skeniranje za normalizaciju zvuka';

  @override
  String get adminLibPreferNonstandardArtist =>
      'Preferiraj nestandardnu oznaku izvođača';

  @override
  String get adminLibAutoAddToCollection =>
      'Automatski dodaj filmove u kolekcije';

  @override
  String get adminLibraryNameRequired => 'Potreban je naziv biblioteke';

  @override
  String adminLibraryCreateFailed(String error) {
    return 'Stvaranje biblioteke nije uspjelo: $error';
  }

  @override
  String get adminLibraryName => 'Naziv knjižnice';

  @override
  String get adminSelectedPaths => 'Odabrane staze:';

  @override
  String get adminCreateLibrary => 'Stvori biblioteku';

  @override
  String get paths => 'Putovi:';

  @override
  String get adminDisableUser => 'Onemogući korisnika';

  @override
  String get adminEnableUser => 'Omogući korisnika';

  @override
  String adminDisableUserConfirm(String name) {
    return 'Onemogućiti korisnika $name? Neće se moći prijaviti.';
  }

  @override
  String adminEnableUserConfirm(String name) {
    return 'Omogućiti korisnika $name? Moći će se ponovno prijaviti.';
  }

  @override
  String adminUserDisabled(String name) {
    return 'Korisnik „$name” je onemogućen';
  }

  @override
  String adminUserEnabled(String name) {
    return 'Korisnik „$name” je omogućen';
  }

  @override
  String adminUserPolicyUpdateFailed(String error) {
    return 'Ažuriranje pravila korisnika nije uspjelo: $error';
  }

  @override
  String get adminUsersLoadFailed => 'Učitavanje korisnika nije uspjelo';

  @override
  String get adminSearchUsers => 'Pretražite korisnike';

  @override
  String get adminEditUser => 'Uredi korisnika';

  @override
  String get adminAddUser => 'Dodaj korisnika';

  @override
  String adminUserCreateFailed(String error) {
    return 'Stvaranje korisnika nije uspjelo: $error';
  }

  @override
  String get adminCreateUser => 'Stvori korisnika';

  @override
  String get adminPasswordOptional => 'Lozinka (nije obavezno)';

  @override
  String get adminUsernameRequired => 'Korisničko ime ne može biti prazno';

  @override
  String adminSaveFailed(String error) {
    return 'Spremanje nije uspjelo: $error';
  }

  @override
  String get adminPasswordsMismatch => 'Lozinke se ne podudaraju';

  @override
  String adminFailed(String error) {
    return 'Neuspješno: $error';
  }

  @override
  String get adminUserLoadFailed => 'Učitavanje korisnika nije uspjelo';

  @override
  String get adminDeleteUser => 'Izbriši korisnika';

  @override
  String get admin => 'Administrator';

  @override
  String get adminFullAccessWarning =>
      'Administratori imaju potpuni pristup poslužitelju. Dajte s oprezom.';

  @override
  String get administrator => 'Administrator';

  @override
  String get adminHiddenUser => 'Skriveni korisnik';

  @override
  String get adminAllowMediaPlayback => 'Dopusti reprodukciju medija';

  @override
  String get adminAllowAudioTranscoding => 'Dopusti audio transkodiranje';

  @override
  String get adminAllowVideoTranscoding => 'Dopusti video transkodiranje';

  @override
  String get adminAllowRemuxing => 'Dopusti ponovno muksiranje';

  @override
  String get adminForceRemoteTranscoding =>
      'Prisilno transkodiranje udaljenog izvora';

  @override
  String get adminAllowContentDownloading => 'Dopusti preuzimanje sadržaja';

  @override
  String get adminAllowPublicSharing => 'Dopusti javno dijeljenje';

  @override
  String get adminAllowRemoteControl =>
      'Dopusti daljinsko upravljanje drugim korisnicima';

  @override
  String get adminAllowSharedDeviceControl =>
      'Dopusti dijeljenu kontrolu uređaja';

  @override
  String get adminAllowRemoteAccess => 'Dopusti daljinski pristup';

  @override
  String get adminLeaveEmptyNoLimit => 'Ostavite prazno ako nema ograničenja';

  @override
  String get adminMaxActiveSessions => 'Maks. aktivne sesije';

  @override
  String get adminAllowLiveTvAccess => 'Dopusti pristup TV-u uživo';

  @override
  String get adminAllowLiveTvManagement => 'Dopusti upravljanje TV-om uživo';

  @override
  String get adminAllowCollectionManagement => 'Dopusti upravljanje zbirkom';

  @override
  String get adminAllowSubtitleManagement => 'Dopusti upravljanje titlovima';

  @override
  String get adminAllowLyricManagement => 'Dopusti upravljanje stihovima';

  @override
  String get adminEnableAllLibraryAccess => 'Omogući pristup svim knjižnicama';

  @override
  String get adminChangePassword => 'Promjena lozinke';

  @override
  String get adminNewPassword => 'Nova lozinka';

  @override
  String get adminConfirmPassword => 'Potvrdite lozinku';

  @override
  String get adminSetPassword => 'Postavi lozinku';

  @override
  String get adminResetPassword => 'Ponovno postavljanje lozinke';

  @override
  String get adminPasswordReset => 'Ponovno postavljanje lozinke';

  @override
  String get adminPasswordUpdated => 'Lozinka ažurirana';

  @override
  String get adminUserSettings => 'Korisničke postavke';

  @override
  String get adminLibraryAccess => 'Pristup knjižnici';

  @override
  String get adminEnableAllDevices => 'Omogućite pristup svim uređajima';

  @override
  String get adminEnableAllChannels => 'Omogući pristup svim kanalima';

  @override
  String get adminParentalControl => 'Roditeljski nadzor';

  @override
  String get adminMaxParentalRating => 'Najviša dopuštena dobna ocjena';

  @override
  String get adminMaxParentalRatingHint =>
      'Sadržaj s višom ocjenom bit će skriven ovom korisniku.';

  @override
  String get adminParentalRatingNone => 'Ništa';

  @override
  String get adminBlockUnratedItems =>
      'Blokiraj stavke bez ocjene ili s neprepoznatom ocjenom';

  @override
  String get adminUnratedBook => 'Knjige';

  @override
  String get adminUnratedChannelContent => 'Kanali';

  @override
  String get adminUnratedLiveTvChannel => 'TV uživo';

  @override
  String get adminUnratedMovie => 'Filmovi';

  @override
  String get adminUnratedMusic => 'Glazba';

  @override
  String get adminUnratedTrailer => 'Najave';

  @override
  String get adminUnratedSeries => 'Serije';

  @override
  String get adminAccessSchedules => 'Rasporedi pristupa';

  @override
  String get adminAccessSchedulesHint =>
      'Dopusti pristup samo tijekom dolje navedenih termina. Ako raspored nije postavljen, pristup je dopušten cijeli dan.';

  @override
  String get adminAddSchedule => 'Dodaj raspored';

  @override
  String get adminScheduleDay => 'Dan';

  @override
  String get adminScheduleStart => 'Početak';

  @override
  String get adminScheduleEnd => 'Kraj';

  @override
  String get adminDayEveryday => 'Svaki dan';

  @override
  String get adminDayWeekday => 'Radni dan';

  @override
  String get adminDayWeekend => 'Vikend';

  @override
  String get adminDaySunday => 'Nedjelja';

  @override
  String get adminDayMonday => 'Ponedjeljak';

  @override
  String get adminDayTuesday => 'Utorak';

  @override
  String get adminDayWednesday => 'Srijeda';

  @override
  String get adminDayThursday => 'Četvrtak';

  @override
  String get adminDayFriday => 'Petak';

  @override
  String get adminDaySaturday => 'Subota';

  @override
  String get adminAllowedTags => 'Dopuštene oznake';

  @override
  String get adminAllowedTagsHint =>
      'Prikazuje se samo sadržaj s ovim oznakama. Ostavite prazno za dopuštanje svega.';

  @override
  String get adminBlockedTags => 'Blokirane oznake';

  @override
  String get adminBlockedTagsHint =>
      'Sadržaj s ovim oznakama skriven je ovom korisniku.';

  @override
  String get adminAddTag => 'Dodaj oznaku';

  @override
  String get adminAuthProvider => 'Pružatelj autentifikacije';

  @override
  String get adminPasswordResetProvider => 'Pružatelj poništavanja lozinke';

  @override
  String get adminLoginAttemptsBeforeLockout =>
      'Najveći broj neuspjelih pokušaja prijave prije zaključavanja';

  @override
  String get adminLoginAttemptsHint =>
      'Postavite na 0 za zadano ili -1 za onemogućivanje zaključavanja.';

  @override
  String get adminSyncPlayAccess => 'SyncPlay pristup';

  @override
  String get adminSyncPlayCreateAndJoin =>
      'Dopusti stvaranje grupa i pridruživanje grupama';

  @override
  String get adminSyncPlayJoin => 'Dopusti pridruživanje grupama';

  @override
  String get adminSyncPlayNone => 'Bez pristupa';

  @override
  String get adminContentDeletionFolders => 'Dopusti brisanje sadržaja iz';

  @override
  String get adminResetPasswordWarning =>
      'Ovo će ukloniti lozinku. Korisnik će se moći prijaviti bez lozinke.';

  @override
  String adminServerReturnedHttp(int status) {
    return 'Poslužitelj je vratio HTTP $status';
  }

  @override
  String adminDeleteUserConfirm(String name) {
    return 'Jeste li sigurni da želite izbrisati korisnika $name?';
  }

  @override
  String adminUserDeleted(String name) {
    return 'Korisnik „$name” je izbrisan';
  }

  @override
  String adminUserDeleteFailed(String error) {
    return 'Brisanje korisnika nije uspjelo: $error';
  }

  @override
  String get adminCreateApiKey => 'Stvorite API ključ';

  @override
  String get adminAppName => 'Naziv aplikacije';

  @override
  String get adminApiKeyCreated => 'API ključ stvoren';

  @override
  String get adminApiKeyCreatedNoToken =>
      'Ključ je uspješno kreiran. Poslužitelj nije vratio token. Provjerite API ključeve poslužitelja.';

  @override
  String get adminKeyCopied => 'Ključ je kopiran u međuspremnik';

  @override
  String adminApiKeyCreateFailed(String error) {
    return 'Stvaranje ključa nije uspjelo: $error';
  }

  @override
  String get adminKeyTokenMissing =>
      'Token ključa nedostaje u odgovoru poslužitelja';

  @override
  String get adminRevokeApiKey => 'Opozovi API ključ';

  @override
  String adminRevokeKeyConfirm(String name) {
    return 'Opozvati ključ za $name?';
  }

  @override
  String get adminApiKeyRevoked => 'API ključ opozvan';

  @override
  String adminApiKeyRevokeFailed(String error) {
    return 'Opoziv ključa nije uspio: $error';
  }

  @override
  String get adminApiKeysLoadFailed => 'Učitavanje API ključeva nije uspjelo';

  @override
  String get adminApiKeysTitle => 'API ključevi';

  @override
  String get adminCreateKey => 'Kreiraj ključ';

  @override
  String get adminNoApiKeys => 'Nema pronađenih API ključeva';

  @override
  String get adminUnknownApp => 'Nepoznata aplikacija';

  @override
  String adminApiKeyTokenCreated(String token, String created) {
    return 'Token: $token\\nStvoreno: $created';
  }

  @override
  String get adminBackupOptionsTitle => 'Stvori sigurnosnu kopiju';

  @override
  String get adminBackupDatabase => 'Baza podataka';

  @override
  String get adminBackupDatabaseAlways => 'Uvijek uključeno';

  @override
  String get adminBackupMetadata => 'Metapodaci';

  @override
  String get adminBackupSubtitles => 'Titlovi';

  @override
  String get adminBackupTrickplay => 'Trickplay slike';

  @override
  String get adminCreatingBackup => 'Izrada sigurnosne kopije...';

  @override
  String get adminBackupCreated => 'Sigurnosna kopija je uspješno stvorena';

  @override
  String adminBackupCreateFailed(String error) {
    return 'Stvaranje sigurnosne kopije nije uspjelo: $error';
  }

  @override
  String get adminBackupPathMissing =>
      'Puta rezervne kopije nedostaje u odgovoru poslužitelja';

  @override
  String adminBackupManifest(String name) {
    return 'Manifest: $name';
  }

  @override
  String adminManifestLoadFailed(String error) {
    return 'Učitavanje manifesta nije uspjelo: $error';
  }

  @override
  String get adminConfirmRestore => 'Potvrdite vraćanje';

  @override
  String get adminRestoringBackup => 'Vraćanje sigurnosne kopije...';

  @override
  String adminRestoreFailed(String error) {
    return 'Vraćanje sigurnosne kopije nije uspjelo: $error';
  }

  @override
  String get adminBackupsLoadFailed =>
      'Učitavanje sigurnosnih kopija nije uspjelo';

  @override
  String get adminCreateBackup => 'Napravi sigurnosnu kopiju';

  @override
  String get adminNoBackups => 'Nisu pronađene sigurnosne kopije';

  @override
  String get adminViewDetails => 'Prikaži pojedinosti';

  @override
  String get restore => 'Vratiti';

  @override
  String get adminLogsLoadFailed =>
      'Nije uspjelo učitavanje zapisnika poslužitelja';

  @override
  String get adminNoLogFiles => 'Nisu pronađene datoteke dnevnika';

  @override
  String get adminLogCopied => 'Dnevnik kopiran u međuspremnik';

  @override
  String get adminSaveLogFile => 'Spremi datoteku dnevnika';

  @override
  String adminSavedTo(String path) {
    return 'Spremljeno u $path';
  }

  @override
  String adminFileSaveFailed(String error) {
    return 'Spremanje datoteke nije uspjelo: $error';
  }

  @override
  String adminLogFileLoadFailed(String fileName) {
    return 'Učitavanje datoteke $fileName nije uspjelo';
  }

  @override
  String get adminSearchInLog => 'Traži u dnevniku';

  @override
  String get adminNoMatchingLines => 'Nema odgovarajućih linija';

  @override
  String adminTasksLoadFailed(String error) {
    return 'Učitavanje zadataka nije uspjelo: $error';
  }

  @override
  String get adminNoScheduledTasks => 'Nisu pronađeni zakazani zadaci';

  @override
  String get adminNoTasksMatchFilter =>
      'Nijedan zadatak ne odgovara trenutnom filtru';

  @override
  String adminTaskStartFailed(String error) {
    return 'Pokretanje zadatka nije uspjelo: $error';
  }

  @override
  String adminTaskStopFailed(String error) {
    return 'Zaustavljanje zadatka nije uspjelo: $error';
  }

  @override
  String adminTaskLoadFailed(String error) {
    return 'Učitavanje zadatka nije uspjelo: $error';
  }

  @override
  String get adminRunNow => 'Trči sada';

  @override
  String adminTriggerRemoveFailed(String error) {
    return 'Uklanjanje okidača nije uspjelo: $error';
  }

  @override
  String adminTriggerAddFailed(String error) {
    return 'Dodavanje okidača nije uspjelo: $error';
  }

  @override
  String get adminLastExecution => 'Posljednja egzekucija';

  @override
  String get adminTriggers => 'Okidači';

  @override
  String get adminAddTrigger => 'Dodaj okidač';

  @override
  String get adminNoTriggers => 'Nema konfiguriranih okidača';

  @override
  String get adminTriggerType => 'Vrsta okidača';

  @override
  String get adminNoLimit => 'Bez ograničenja';

  @override
  String adminHours(String hours) {
    return '$hours h';
  }

  @override
  String get adminDayOfWeek => 'Dan u tjednu';

  @override
  String get adminSearchPlugins => 'Pretraži dodatke...';

  @override
  String adminPluginToggleFailed(String error) {
    return 'Promjena stanja dodatka nije uspjela: $error';
  }

  @override
  String get adminUninstallPlugin => 'Deinstaliraj dodatak';

  @override
  String adminUninstallPluginConfirm(String name) {
    return 'Jeste li sigurni da želite deinstalirati „$name”?';
  }

  @override
  String adminPluginUninstallFailed(String error) {
    return 'Deinstalacija dodatka nije uspjela: $error';
  }

  @override
  String adminPackageInstallFailed(String error) {
    return 'Instalacija paketa nije uspjela: $error';
  }

  @override
  String adminPluginUpdateFailed(String error) {
    return 'Instalacija ažuriranja nije uspjela: $error';
  }

  @override
  String adminPluginsLoadFailed(String error) {
    return 'Učitavanje dodataka nije uspjelo: $error';
  }

  @override
  String get adminNoPluginsMatchSearch =>
      'Nijedan dodatak ne odgovara vašem pretraživanju';

  @override
  String get adminNoPluginsInstalled => 'Nema instaliranih dodataka';

  @override
  String adminInstallUpdate(String version) {
    return 'Instaliraj ažuriranje (v$version)';
  }

  @override
  String adminCatalogLoadFailed(String error) {
    return 'Učitavanje kataloga nije uspjelo: $error';
  }

  @override
  String get adminNoPackagesMatchSearch =>
      'Nijedan paket ne odgovara vašoj pretrazi';

  @override
  String get adminNoPackagesAvailable => 'Nema dostupnih paketa';

  @override
  String get adminExperimentalIntegration => 'Eksperimentalna integracija';

  @override
  String get adminExperimentalWarning =>
      'Integracija postavki dodataka još uvijek je eksperimentalna. Neke stranice postavki možda se neće ispravno prikazati.';

  @override
  String get continueAction => 'Nastaviti';

  @override
  String adminPluginRemoveAfterRestart(String name) {
    return '„$name” bit će uklonjen nakon ponovnog pokretanja poslužitelja';
  }

  @override
  String adminUninstallFailed(String error) {
    return 'Deinstalacija nije uspjela: $error';
  }

  @override
  String adminPluginUpdating(String name, String version) {
    return 'Ažuriranje „$name” na v$version...';
  }

  @override
  String adminPluginLoadFailed(String error) {
    return 'Učitavanje dodatka nije uspjelo: $error';
  }

  @override
  String get adminPluginNotFound => 'Dodatak nije pronađen';

  @override
  String adminPluginVersion(String version) {
    return 'Verzija $version';
  }

  @override
  String get adminEnablePlugin => 'Omogući dodatak';

  @override
  String get adminPluginSettingsPage => 'Stranica postavki dodatka';

  @override
  String get adminRevisionHistory => 'Povijest revizija';

  @override
  String get adminNoChangelog => 'Nema dostupnog dnevnika promjena.';

  @override
  String get adminRemoveRepository => 'Ukloni spremište';

  @override
  String adminRemoveRepositoryConfirm(String name) {
    return 'Jeste li sigurni da želite ukloniti „$name”?';
  }

  @override
  String adminRepositoriesSaveFailed(String error) {
    return 'Spremanje repozitorija nije uspjelo: $error';
  }

  @override
  String adminRepositoriesLoadFailed(String error) {
    return 'Učitavanje repozitorija nije uspjelo: $error';
  }

  @override
  String get adminRepositoryNameHint => 'npr. Jellyfin Stabilan';

  @override
  String get adminRepositoryUrl => 'URL spremišta';

  @override
  String get adminAddEntry => 'Dodaj unos';

  @override
  String get adminInvalidUrl => 'Nevažeći URL';

  @override
  String adminPluginSettingsLoadFailed(String error) {
    return 'Nije moguće učitati postavke dodatka: $error';
  }

  @override
  String adminCouldNotOpenUrl(String uri) {
    return 'Nije moguće otvoriti $uri';
  }

  @override
  String get adminOpenInBrowser => 'Otvori u pregledniku';

  @override
  String get adminOpenExternally => 'Otvoren izvana';

  @override
  String get adminGeneralSettings => 'Opće postavke';

  @override
  String get adminServerName => 'Naziv poslužitelja';

  @override
  String get adminPreferredMetadataCountry => 'Preferirana zemlja metapodataka';

  @override
  String get adminCachePath => 'Put predmemorije';

  @override
  String get adminMetadataPath => 'Put metapodataka';

  @override
  String get adminLibraryScanConcurrency =>
      'Konkurentnost skeniranja knjižnice';

  @override
  String get adminParallelImageEncodingLimit =>
      'Ograničenje paralelnog kodiranja slike';

  @override
  String get adminSlowResponseThreshold => 'Prag sporog odgovora (ms)';

  @override
  String get adminBrandingLoadFailed =>
      'Učitavanje postavki marke nije uspjelo';

  @override
  String get adminLoginDisclaimer => 'Odricanje od odgovornosti za prijavu';

  @override
  String get adminLoginDisclaimerHint =>
      'HTML prikazan ispod obrasca za prijavu';

  @override
  String get adminCustomCss => 'Prilagođeni CSS';

  @override
  String get adminCustomCssHint => 'Prilagođeni CSS primijenjen na web sučelje';

  @override
  String get adminEnableSplashScreen => 'Omogući početni zaslon';

  @override
  String get adminStreamingLoadFailed =>
      'Učitavanje postavki strujanja nije uspjelo';

  @override
  String get adminStreamingDescription =>
      'Postavite globalna ograničenja brzine protoka za udaljene veze.';

  @override
  String get adminRemoteBitrateLimitMbps =>
      'Ograničenje brzine prijenosa udaljenog klijenta (Mbps)';

  @override
  String get adminLeaveEmptyForUnlimited =>
      'Ostavite prazno ili 0 za neograničeno';

  @override
  String get adminPlaybackLoadFailed =>
      'Učitavanje postavki reprodukcije nije uspjelo';

  @override
  String get adminHardwareAcceleration => 'Hardversko ubrzanje';

  @override
  String get adminVaapiDevice => 'VA-API uređaj';

  @override
  String get adminEnableHardwareEncoding => 'Omogući hardversko kodiranje';

  @override
  String get adminEnableHardwareDecoding =>
      'Omogući hardversko dekodiranje za:';

  @override
  String get adminEncodingThreads => 'Kodiranje niti';

  @override
  String get adminAutomatic => '0 = automatski';

  @override
  String get adminTranscodingTempPath => 'Privremeni put transkodiranja';

  @override
  String get adminEnableFallbackFont => 'Omogući rezervni font';

  @override
  String get adminFallbackFontPath => 'Putanja zamjenskog fonta';

  @override
  String get adminAllowSegmentDeletion => 'Dopusti brisanje segmenta';

  @override
  String get adminSegmentKeepSeconds => 'Zadržavanje segmenta (sekunde)';

  @override
  String get adminThrottleBuffering => 'Prigušni međuspremnik';

  @override
  String get adminTrickplayLoadFailed =>
      'Učitavanje postavki trickplaya nije uspjelo';

  @override
  String get adminEnableHardwareAcceleration => 'Omogući hardversko ubrzanje';

  @override
  String get adminEnableKeyFrameExtraction =>
      'Omogući ekstrakciju samo ključnih okvira';

  @override
  String get adminKeyFrameSubtitle => 'Brže, ali niže točnosti';

  @override
  String get adminScanBehavior => 'Ponašanje skeniranja';

  @override
  String get adminProcessPriority => 'Prioritet procesa';

  @override
  String get adminImageSettings => 'Postavke slike';

  @override
  String get adminIntervalMs => 'Interval (ms)';

  @override
  String get adminCaptureFrameSubtitle => 'Koliko često snimati okvire';

  @override
  String get adminWidthResolutions => 'Razlučivost širine';

  @override
  String get adminTileWidth => 'Širina pločice';

  @override
  String get adminTileHeight => 'Visina pločice';

  @override
  String get adminQualitySubtitle =>
      'Niže vrijednosti = bolja kvaliteta, veće datoteke';

  @override
  String get adminProcessThreads => 'Procesne niti';

  @override
  String get adminResumeLoadFailed =>
      'Učitavanje postavki za nastavak nije uspjelo';

  @override
  String get adminResumeDescription =>
      'Konfigurirajte kada sadržaj treba biti označen kao djelomično reproduciran ili potpuno reproduciran.';

  @override
  String get adminMinResumePercentage => 'Minimalni postotak životopisa';

  @override
  String get adminMinResumeSubtitle =>
      'Sadržaj se mora reproducirati iznad ovog postotka da bi se sačuvao napredak';

  @override
  String get adminMaxResumePercentage => 'Maksimalni postotak životopisa';

  @override
  String get adminMaxResumeSubtitle =>
      'Nakon tog postotka sadržaj se smatra potpuno reproduciranim';

  @override
  String get adminMinResumeDuration => 'Minimalno trajanje nastavka (sekunde)';

  @override
  String get adminMinResumeDurationSubtitle =>
      'Stavke kraće od ovoga ne mogu se nastaviti';

  @override
  String get adminMinAudiobookResume =>
      'Minimalni postotak nastavka audioknjige';

  @override
  String get adminMaxAudiobookResume =>
      'Maksimalni postotak nastavka audioknjige';

  @override
  String get adminNetworkingLoadFailed =>
      'Učitavanje mrežnih postavki nije uspjelo';

  @override
  String get adminNetworkingWarning =>
      'Promjene mrežnih postavki mogu zahtijevati ponovno pokretanje poslužitelja.';

  @override
  String get adminEnableRemoteAccess => 'Omogući daljinski pristup';

  @override
  String get ports => 'luke';

  @override
  String get adminHttpPort => 'HTTP priključak';

  @override
  String get adminHttpsPort => 'HTTPS priključak';

  @override
  String get adminPublicHttpsPort => 'Javni HTTPS priključak';

  @override
  String get adminBaseUrl => 'Osnovni URL';

  @override
  String get adminBaseUrlHint => 'npr. /jellyfin';

  @override
  String get https => 'HTTPS';

  @override
  String get adminEnableHttps => 'Omogući HTTPS';

  @override
  String get adminLocalNetwork => 'Lokalna mreža';

  @override
  String get adminLocalNetworkAddresses => 'Adrese lokalne mreže';

  @override
  String get adminKnownProxies => 'Poznati proxyji';

  @override
  String get adminRemoteIpFilter => 'Udaljeni IP filtar';

  @override
  String get adminRemoteIpFilterEntries => 'Udaljeni IP filter';

  @override
  String get adminCertificatePath => 'Put potvrde';

  @override
  String get whitelist => 'Bijela lista';

  @override
  String get blacklist => 'Crna lista';

  @override
  String get notSet => 'Nije postavljeno';

  @override
  String adminMetadataLoadFailed(String error) {
    return 'Učitavanje metapodataka nije uspjelo: $error';
  }

  @override
  String get adminRefreshMetadata => 'Osvježi metapodatke';

  @override
  String get recursive => 'Rekurzivno';

  @override
  String get adminReplaceAllMetadata => 'Zamijeni sve metapodatke';

  @override
  String get adminMetadataRefreshRequested =>
      'Zatraženo je osvježavanje metapodataka';

  @override
  String adminMetadataRefreshFailed(String error) {
    return 'Osvježavanje metapodataka nije uspjelo: $error';
  }

  @override
  String get adminNoRemoteMatches => 'Nije pronađeno udaljeno podudaranje';

  @override
  String get adminRemoteResults => 'Rezultati na daljinu';

  @override
  String get adminRemoteMetadataApplied => 'Primijenjeni udaljeni metapodaci';

  @override
  String adminRemoteSearchFailed(String error) {
    return 'Udaljeno pretraživanje nije uspjelo: $error';
  }

  @override
  String get adminUpdateContentType => 'Ažuriraj vrstu sadržaja';

  @override
  String get adminContentType => 'Vrsta sadržaja';

  @override
  String get adminContentTypeUpdated => 'Vrsta sadržaja ažurirana';

  @override
  String adminContentTypeUpdateFailed(String error) {
    return 'Ažuriranje vrste sadržaja nije uspjelo: $error';
  }

  @override
  String get adminMetadataEditorLoadFailed =>
      'Učitavanje uređivača metapodataka nije uspjelo';

  @override
  String get adminNoPeopleEntries => 'Nema unosa ljudi';

  @override
  String get adminNoExternalIds => 'Nema dostupnih vanjskih ID-ova';

  @override
  String adminImageUpdated(String imageType) {
    return 'Slika $imageType je ažurirana';
  }

  @override
  String adminImageDownloadFailed(String error) {
    return 'Preuzimanje slike nije uspjelo: $error';
  }

  @override
  String get adminUnsupportedImageFormat => 'Nepodržani format slike';

  @override
  String get adminImageReadFailed => 'Čitanje odabrane slike nije uspjelo';

  @override
  String adminImageUploaded(String imageType) {
    return 'Slika $imageType je prenesena';
  }

  @override
  String adminImageUploadFailed(String error) {
    return 'Prijenos slike nije uspio: $error';
  }

  @override
  String adminDeleteImage(String imageType) {
    return 'Izbriši sliku $imageType';
  }

  @override
  String adminImageDeleted(String imageType) {
    return 'Slika $imageType je izbrisana';
  }

  @override
  String adminImageDeleteFailed(String error) {
    return 'Brisanje slike nije uspjelo: $error';
  }

  @override
  String get adminAllProviders => 'Svi pružatelji usluga';

  @override
  String get adminNoRemoteImages => 'Nije pronađena udaljena slika';

  @override
  String adminTunerDiscoveryFailed(String error) {
    return 'Otkrivanje tunera nije uspjelo: $error';
  }

  @override
  String get adminTunerTypeM3u => 'M3U tuner';

  @override
  String get adminTunerTypeHdHomerun => 'HDHomeRun';

  @override
  String get adminTunerFileOrUrl => 'Datoteka ili URL';

  @override
  String get adminTunerIpAddress => 'IP adresa tunera';

  @override
  String get adminTunerFriendlyName => 'Prikazani naziv';

  @override
  String get adminTunerUserAgent => 'Korisnički agent';

  @override
  String get adminTunerCount => 'Ograničenje istodobnih veza';

  @override
  String get adminTunerCountHelp =>
      'Najveći broj streamova koje tuner dopušta istodobno. Postavite na 0 za neograničeno.';

  @override
  String get adminTunerFallbackBitrate =>
      'Rezervna najveća brzina prijenosa streama';

  @override
  String get adminTunerImportFavoritesOnly => 'Uvezi samo omiljene kanale';

  @override
  String get adminTunerAllowHwTranscoding =>
      'Dopusti hardversko transkodiranje';

  @override
  String get adminTunerAllowFmp4 => 'Dopusti fMP4 kontejner za transkodiranje';

  @override
  String get adminTunerAllowStreamSharing => 'Dopusti dijeljenje streama';

  @override
  String get adminTunerEnableStreamLooping => 'Omogući ponavljanje streama';

  @override
  String get adminTunerIgnoreDts => 'Zanemari DTS';

  @override
  String get adminTunerReadAtNativeFramerate =>
      'Čitaj ulaz pri izvornoj brzini kadrova';

  @override
  String get adminProviderXmltv => 'XMLTV';

  @override
  String get adminProviderSchedulesDirect => 'Schedules Direct';

  @override
  String get adminXmltvPath => 'Datoteka ili URL';

  @override
  String get adminXmltvMoviePrefix => 'Prefiks filma';

  @override
  String get adminXmltvMovieCategories => 'Kategorije filmova';

  @override
  String get adminXmltvCategoriesHelp =>
      'Više kategorija odvojite okomitom crtom.';

  @override
  String get adminXmltvKidsCategories => 'Kategorije za djecu';

  @override
  String get adminXmltvNewsCategories => 'Kategorije vijesti';

  @override
  String get adminXmltvSportsCategories => 'Kategorije sporta';

  @override
  String get adminSdUsername => 'Korisničko ime';

  @override
  String get adminSdPassword => 'Lozinka';

  @override
  String get adminSdCountry => 'Država';

  @override
  String get adminSdCountrySelect => 'Odaberite državu';

  @override
  String get adminSdPostalCode => 'Poštanski broj';

  @override
  String get adminEnableAllTuners => 'Omogući sve tunere';

  @override
  String adminTunerRemoveFailed(String error) {
    return 'Uklanjanje tunera nije uspjelo: $error';
  }

  @override
  String adminProviderRemoveFailed(String error) {
    return 'Uklanjanje pružatelja nije uspjelo: $error';
  }

  @override
  String get adminSeriesRecordingPath => 'Put snimanja serije';

  @override
  String get adminMovieRecordingPath => 'Putanja za snimanje filmova';

  @override
  String get adminGuideDaysAuto => 'Automatski';

  @override
  String get adminRecordingPostProcessor =>
      'Putanja aplikacije za naknadnu obradu';

  @override
  String get adminRecordingPostProcessorArgs => 'Argumenti za naknadnu obradu';

  @override
  String get adminSaveRecordingNfo => 'Spremi NFO metapodatke snimke';

  @override
  String get adminSaveRecordingImages => 'Spremi slike snimke';

  @override
  String get adminLiveTvSectionPaths => 'Putanje snimanja';

  @override
  String get adminLiveTvSectionPostProcessing => 'Naknadna obrada';

  @override
  String adminSettingsSaveFailed(String error) {
    return 'Spremanje postavki nije uspjelo: $error';
  }

  @override
  String get adminLiveTvLoadFailed =>
      'Nije uspjelo učitavanje administracije TV-a uživo';

  @override
  String get adminTunerDevices => 'Tuner uređaji';

  @override
  String get adminNoTunerHosts => 'Nema konfiguriranih hostova tunera';

  @override
  String get adminGuideProviders => 'Pružatelji vodiča';

  @override
  String get adminGuideRefreshStarted =>
      'Osvježavanje podataka TV vodiča je pokrenuto';

  @override
  String get adminGuideRefreshUnavailable =>
      'Zadatak osvježavanja TV vodiča nije dostupan na ovom poslužitelju.';

  @override
  String get adminNoListingProviders => 'Nema konfiguriranih pružatelja popisa';

  @override
  String get adminSettingsSaved => 'Postavke su spremljene';

  @override
  String get adminBackupsNotAvailable =>
      'Sigurnosne kopije nisu dostupne na ovoj verziji poslužitelja.';

  @override
  String get adminRestoreWarning1 =>
      'Vraćanje će zamijeniti SVE trenutne podatke poslužitelja s podacima sigurnosne kopije.';

  @override
  String get adminRestoreWarning2 =>
      'Trenutačne postavke poslužitelja, korisnici i podaci knjižnice bit će prebrisani.';

  @override
  String get adminRestoreWarning3 =>
      'Poslužitelj će se ponovno pokrenuti nakon obnove.';

  @override
  String adminRestoreConfirmMessage(String name) {
    return 'Vratiti sigurnosnu kopiju $name sada?';
  }

  @override
  String get adminBackupsTitle => 'Sigurnosne kopije';

  @override
  String get adminUnknownDate => 'Nepoznat datum';

  @override
  String get adminUnnamedBackup => 'Neimenovana sigurnosna kopija';

  @override
  String get adminApply => 'Primijeni';

  @override
  String get adminLogsTitle => 'Dnevnici poslužitelja';

  @override
  String get adminLogsNewestFirst => 'Prvo najnovije';

  @override
  String get adminLogsOldestFirst => 'Prvo najstariji';

  @override
  String get adminLogsJustNow => 'Upravo sada';

  @override
  String adminLogsMinutesAgo(int minutes) {
    return 'prije $minutes min';
  }

  @override
  String adminLogsHoursAgo(int hours) {
    return 'prije $hours h';
  }

  @override
  String adminLogsDaysAgo(int days) {
    return 'prije $days d';
  }

  @override
  String adminLogViewerLoadFailed(String fileName) {
    return 'Učitavanje datoteke $fileName nije uspjelo';
  }

  @override
  String adminLogViewerMatches(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count podudaranja',
      few: '$count podudaranja',
      one: '$count podudaranje',
    );
    return '$_temp0';
  }

  @override
  String get adminLogViewerNoMatches => 'Nema odgovarajućih linija';

  @override
  String get adminMetadataEditorTitle => 'Uređivač metapodataka';

  @override
  String get adminMetadataIdentify => 'Identificiraj';

  @override
  String get adminMetadataType => 'Tip';

  @override
  String get adminMetadataDetails => 'pojedinosti';

  @override
  String get adminMetadataExternalIds => 'Vanjski ID-ovi';

  @override
  String get adminMetadataImages => 'Slike';

  @override
  String get adminMetadataFieldTitle => 'Naslov';

  @override
  String get adminMetadataFieldSortTitle => 'Naslov sortiranja';

  @override
  String get adminMetadataFieldOriginalTitle => 'Izvorni naslov';

  @override
  String get adminMetadataFieldPremiereDate => 'Datum premijere (GGGG-MM-DD)';

  @override
  String get adminMetadataFieldEndDate => 'Datum završetka (GGGG-MM-DD)';

  @override
  String get adminMetadataFieldProductionYear => 'Godina proizvodnje';

  @override
  String get adminMetadataFieldOfficialRating => 'Službena ocjena';

  @override
  String get adminMetadataFieldCommunityRating => 'Ocjena zajednice';

  @override
  String get adminMetadataFieldCriticRating => 'Ocjena kritičara';

  @override
  String get adminMetadataFieldCustomRating => 'Custom rating';

  @override
  String get adminMetadataFieldTagline => 'Slogan';

  @override
  String get adminMetadataFieldOverview => 'Pregled';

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
  String get adminMetadataDisplayOrderTv => 'televizor';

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
  String get adminMetadataPersonKindAuthor => 'Autor';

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
  String get adminMetadataLockFieldName => 'Ime';

  @override
  String get adminMetadataLockFieldOverview => 'Pregled';

  @override
  String get adminMetadataLockFieldGenres => 'Žanrovi';

  @override
  String get adminMetadataLockFieldOfficialRating => 'Parental rating';

  @override
  String get adminMetadataLockFieldCast => 'Osobe';

  @override
  String get adminMetadataLockFieldProductionLocations =>
      'Production locations';

  @override
  String get adminMetadataLockFieldBirthLocation => 'Birth location';

  @override
  String get adminMetadataLockFieldRuntime => 'Trajanje';

  @override
  String get adminMetadataLockFieldStudios => 'Studiji';

  @override
  String get adminMetadataLockFieldTags => 'oznake';

  @override
  String get adminMetadataGenres => 'Žanrovi';

  @override
  String get adminMetadataTags => 'oznake';

  @override
  String get adminMetadataStudios => 'Studiji';

  @override
  String get adminMetadataPeople => 'Ljudi';

  @override
  String get adminMetadataAddGenre => 'Dodajte žanr';

  @override
  String get adminMetadataAddTag => 'Dodaj oznaku';

  @override
  String get adminMetadataAddStudio => 'Dodaj studio';

  @override
  String get adminMetadataAddPerson => 'Dodaj osobu';

  @override
  String get adminMetadataEditPerson => 'Uredi osobu';

  @override
  String get adminMetadataRole => 'Uloga';

  @override
  String get adminMetadataImagePrimary => 'Primarni';

  @override
  String get adminMetadataImageBackdrop => 'Pozadina';

  @override
  String get adminMetadataImageLogo => 'Logotip';

  @override
  String get adminMetadataImageBanner => 'Banner';

  @override
  String get adminMetadataImageThumb => 'Palac';

  @override
  String get adminMetadataProvider => 'Davatelj';

  @override
  String adminMetadataImageUpdated(String imageType) {
    return 'Slika $imageType je ažurirana';
  }

  @override
  String adminMetadataImageUploaded(String imageType) {
    return 'Slika $imageType je prenesena';
  }

  @override
  String adminMetadataImageDeleted(String imageType) {
    return 'Slika $imageType je izbrisana';
  }

  @override
  String adminMetadataImageDownloadFailed(String error) {
    return 'Preuzimanje slike nije uspjelo: $error';
  }

  @override
  String get adminMetadataImageReadFailed =>
      'Čitanje odabrane slike nije uspjelo';

  @override
  String adminMetadataImageUploadFailed(String error) {
    return 'Prijenos slike nije uspio: $error';
  }

  @override
  String adminMetadataDeleteImageTitle(String imageType) {
    return 'Izbriši sliku $imageType';
  }

  @override
  String get adminMetadataDeleteImageContent =>
      'Ovo uklanja trenutnu sliku iz stavke.';

  @override
  String adminMetadataImageDeleteFailed(String error) {
    return 'Brisanje slike nije uspjelo: $error';
  }

  @override
  String adminMetadataChooseImage(String imageType) {
    return 'Odaberite sliku $imageType';
  }

  @override
  String get adminMetadataUpload => 'Prenesi';

  @override
  String get adminMetadataUpdate => 'Ažurirati';

  @override
  String get adminMetadataRemoteImage => 'Udaljena slika';

  @override
  String get adminPluginsInstalled => 'instalirano';

  @override
  String get adminPluginsCatalog => 'Katalog';

  @override
  String get adminPluginsActive => 'Aktivan';

  @override
  String get adminPluginsRestart => 'Ponovno pokretanje';

  @override
  String get adminPluginsRestartRequired => 'Restart required';

  @override
  String get adminPluginsNoSearchResults =>
      'Nijedan dodatak ne odgovara vašem pretraživanju';

  @override
  String get adminPluginsNoneInstalled => 'Nema instaliranih dodataka';

  @override
  String get adminPluginsNoneActive => 'No active plugins';

  @override
  String get adminPluginsNoneRequireRestart =>
      'No plugins require a server restart';

  @override
  String adminPluginsUpdateAvailable(String version) {
    return 'Dostupno ažuriranje: v$version';
  }

  @override
  String get adminPluginsUpdateAvailableGeneric => 'Ažuriranje dostupno';

  @override
  String get adminPluginsPendingRemoval =>
      'Čeka se uklanjanje nakon ponovnog pokretanja';

  @override
  String get adminPluginsChangesPending => 'Promjene čekaju ponovno pokretanje';

  @override
  String get adminPluginsEnable => 'Omogućiti';

  @override
  String get adminPluginsDisable => 'Onemogući';

  @override
  String get adminPluginsInstallUpdate => 'Instalirajte ažuriranje';

  @override
  String adminPluginsInstallUpdateVersioned(String version) {
    return 'Instaliraj ažuriranje (v$version)';
  }

  @override
  String get adminPluginsCatalogNoSearchResults =>
      'Nijedan paket ne odgovara vašoj pretrazi';

  @override
  String get adminPluginsCatalogEmpty => 'Nema dostupnih paketa';

  @override
  String adminPluginsInstalling(String name) {
    return '„$name” se instalira...';
  }

  @override
  String get adminPluginDetailExperimental => 'Eksperimentalna integracija';

  @override
  String get adminPluginDetailExperimentalContent =>
      'Integracija postavki dodataka još uvijek je eksperimentalna. Neka polja ili izgledi možda se još ne prikazuju ispravno.';

  @override
  String get adminPluginDetailToggle404 =>
      'Promjena dodatka nije uspjela. Poslužitelj nije mogao pronaći ovu verziju dodatka. Pokušajte osvježiti dodatke, a zatim pokušajte ponovno.';

  @override
  String get adminPluginDetailToggleDioError =>
      'Promjena dodatka nije uspjela. Za detalje provjerite zapisnike poslužitelja.';

  @override
  String adminPluginDetailSettingsTitle(String name) {
    return 'Postavke – $name';
  }

  @override
  String get adminPluginDetailDetails => 'pojedinosti';

  @override
  String get adminPluginDetailDeveloper => 'Razvojni programer';

  @override
  String get adminPluginDetailRepository => 'Spremište';

  @override
  String get adminPluginDetailBundled => 'U paketu';

  @override
  String get adminPluginDetailEnablePlugin => 'Omogući dodatak';

  @override
  String get adminPluginDetailRestartRequired =>
      'Potrebno je ponovno pokretanje poslužitelja kako bi promjene stupile na snagu.';

  @override
  String get adminPluginDetailRemovalPending =>
      'Ovaj će dodatak biti uklonjen nakon ponovnog pokretanja poslužitelja.';

  @override
  String get adminPluginDetailMalfunctioned =>
      'Ovaj dodatak je neispravan i možda neće raditi ispravno.';

  @override
  String get adminPluginDetailNotSupported =>
      'Trenutna verzija poslužitelja ne podržava ovaj dodatak.';

  @override
  String get adminPluginDetailSuperseded =>
      'Ovaj dodatak je zamijenjen novijom verzijom.';

  @override
  String adminReposLoadFailed(String error) {
    return 'Učitavanje repozitorija nije uspjelo: $error';
  }

  @override
  String get adminReposRemoveTitle => 'Ukloni spremište';

  @override
  String adminReposRemoveConfirm(String name) {
    return 'Jeste li sigurni da želite ukloniti „$name”?';
  }

  @override
  String get adminReposRemove => 'Ukloni';

  @override
  String adminReposSaveFailed(String error) {
    return 'Spremanje repozitorija nije uspjelo: $error';
  }

  @override
  String get adminReposEmpty => 'Nema konfiguriranih spremišta';

  @override
  String get adminReposEmptySubtitle =>
      'Dodajte spremište za pregledavanje dostupnih dodataka';

  @override
  String get adminReposUnnamed => '(neimenovano)';

  @override
  String get adminReposEditTitle => 'Uredi spremište';

  @override
  String get adminReposAddTitle => 'Dodaj spremište';

  @override
  String get adminReposUrl => 'URL spremišta';

  @override
  String get adminReposNameHint => 'npr. Jellyfin Stabilan';

  @override
  String get adminPluginSettingsInvalidUrl => 'Nevažeći URL';

  @override
  String get adminGeneralSettingsTitle => 'Opće postavke';

  @override
  String get adminGeneralMetadataLanguage => 'Preferirani jezik metapodataka';

  @override
  String get adminGeneralMetadataLanguageHint => 'npr. en, de, fr';

  @override
  String get adminGeneralMetadataCountry => 'Preferirana zemlja metapodataka';

  @override
  String get adminGeneralMetadataCountryHint => 'npr. SAD, Njemačka, Francuska';

  @override
  String get adminGeneralLibraryScanConcurrency =>
      'Konkurentnost skeniranja knjižnice';

  @override
  String get adminGeneralImageEncodingLimit =>
      'Ograničenje paralelnog kodiranja slike';

  @override
  String get adminUnknownError => 'Nepoznata greška';

  @override
  String get adminBrowse => 'Pregledaj';

  @override
  String get adminCloseBrowser => 'Zatvori preglednik';

  @override
  String get adminNetworkingTitle => 'umrežavanje';

  @override
  String get adminNetworkingRestartWarning =>
      'Promjene mrežnih postavki mogu zahtijevati ponovno pokretanje poslužitelja.';

  @override
  String get adminNetworkingEnableHttps => 'Omogući HTTPS';

  @override
  String get adminNetworkingAddressHint => 'npr. 192.168.1.0/24';

  @override
  String get adminNetworkingKnownProxies => 'Poznati proxyji';

  @override
  String get adminNetworkingProxyHint => 'npr. 10.0.0.1';

  @override
  String get adminNetworkingWhitelist => 'Bijela lista';

  @override
  String get adminNetworkingBlacklist => 'Crna lista';

  @override
  String get adminNetworkingAddEntry => 'Dodaj unos';

  @override
  String get adminBrandingTitle => 'Brendiranje';

  @override
  String get adminBrandingLoginDisclaimer =>
      'Odricanje od odgovornosti za prijavu';

  @override
  String get adminBrandingLoginDisclaimerHint =>
      'HTML prikazan ispod obrasca za prijavu';

  @override
  String get adminBrandingCustomCss => 'Prilagođeni CSS';

  @override
  String get adminBrandingCustomCssHint =>
      'Prilagođeni CSS primijenjen na web sučelje';

  @override
  String get adminBrandingEnableSplash => 'Omogući početni zaslon';

  @override
  String get adminBrandingSplashUpload => 'Prenesi sliku';

  @override
  String get adminBrandingSplashUploaded => 'Uvodni zaslon je ažuriran';

  @override
  String get adminBrandingSplashUploadFailed =>
      'Prijenos uvodnog zaslona nije uspio';

  @override
  String get adminBrandingSplashDeleted => 'Uvodni zaslon je uklonjen';

  @override
  String get adminBrandingNoSplash => 'Nema prilagođenog uvodnog zaslona';

  @override
  String get adminPlaybackHwAccel => 'Hardversko ubrzanje';

  @override
  String get adminPlaybackHwAccelLabel => 'Hardversko ubrzanje';

  @override
  String get adminPlaybackEnableHwEncoding => 'Omogući hardversko kodiranje';

  @override
  String get adminPlaybackQsvDevice => 'QSV uređaj';

  @override
  String get adminPlaybackEnhancedNvdec => 'Omogući poboljšani NVDEC dekoder';

  @override
  String get adminPlaybackPreferNativeDecoder =>
      'Preferiraj izvorni hardverski dekoder sustava';

  @override
  String get adminPlaybackColorDepth10Hevc => '10-bitno HEVC dekodiranje';

  @override
  String get adminPlaybackColorDepth10Vp9 => '10-bitno VP9 dekodiranje';

  @override
  String get adminPlaybackColorDepth10HevcRext =>
      'HEVC RExt 8/10-bitno dekodiranje';

  @override
  String get adminPlaybackColorDepth12HevcRext =>
      'HEVC RExt 12-bitno dekodiranje';

  @override
  String get adminPlaybackHwEncodingSection => 'Hardversko kodiranje';

  @override
  String get adminPlaybackAllowHevcEncoding => 'Dopusti HEVC kodiranje';

  @override
  String get adminPlaybackAllowAv1Encoding => 'Dopusti AV1 kodiranje';

  @override
  String get adminPlaybackIntelLowPowerH264 =>
      'Omogući Intel H.264 koder niske potrošnje';

  @override
  String get adminPlaybackIntelLowPowerHevc =>
      'Omogući Intel HEVC koder niske potrošnje';

  @override
  String get adminPlaybackToneMapping => 'Mapiranje tonova';

  @override
  String get adminPlaybackEnableTonemapping => 'Omogući mapiranje tonova';

  @override
  String get adminPlaybackEnableVppTonemapping =>
      'Omogući VPP mapiranje tonova';

  @override
  String get adminPlaybackEnableVtTonemapping =>
      'Omogući VideoToolbox mapiranje tonova';

  @override
  String get adminPlaybackTonemappingAlgorithm => 'Algoritam mapiranja tonova';

  @override
  String get adminPlaybackTonemappingMode => 'Način mapiranja tonova';

  @override
  String get adminPlaybackTonemappingRange => 'Raspon mapiranja tonova';

  @override
  String get adminPlaybackTonemappingDesat => 'Desaturacija mapiranja tonova';

  @override
  String get adminPlaybackTonemappingPeak =>
      'Vršna vrijednost mapiranja tonova';

  @override
  String get adminPlaybackTonemappingParam => 'Parametar mapiranja tonova';

  @override
  String get adminPlaybackVppTonemappingBrightness =>
      'Svjetlina VPP mapiranja tonova';

  @override
  String get adminPlaybackVppTonemappingContrast =>
      'Kontrast VPP mapiranja tonova';

  @override
  String get adminPlaybackEncoderPreset => 'Predložak kodera';

  @override
  String get adminPlaybackH264Crf => 'CRF za H.264 kodiranje';

  @override
  String get adminPlaybackH265Crf => 'CRF za H.265 (HEVC) kodiranje';

  @override
  String get adminPlaybackDeinterlaceMethod =>
      'Metoda uklanjanja isprepletenosti';

  @override
  String get adminPlaybackDeinterlaceDoubleRate =>
      'Udvostruči brzinu kadrova pri uklanjanju isprepletenosti';

  @override
  String get adminPlaybackAudioSection => 'Zvuk';

  @override
  String get adminPlaybackEnableAudioVbr => 'Omogući VBR kodiranje zvuka';

  @override
  String get adminPlaybackDownmixBoost => 'Pojačanje downmiksa zvuka';

  @override
  String get adminPlaybackDownmixAlgorithm => 'Algoritam stereo downmiksa';

  @override
  String get adminPlaybackMaxMuxingQueue => 'Najveća veličina reda za muxanje';

  @override
  String get adminPlaybackAutoOption => 'Automatski';

  @override
  String get adminPlaybackEncoding => 'Kodiranje';

  @override
  String get adminPlaybackEncodingThreads => 'Kodiranje niti';

  @override
  String get adminPlaybackFallbackFont => 'Omogući rezervni font';

  @override
  String get adminPlaybackFallbackFontPath => 'Putanja zamjenskog fonta';

  @override
  String get adminPlaybackStreaming => 'Streaming';

  @override
  String get adminResumeVideo => 'Video';

  @override
  String get adminResumeAudiobooks => 'audio knjige';

  @override
  String get adminStreamingBitrateLimit =>
      'Ograničenje brzine prijenosa udaljenog klijenta (Mbps)';

  @override
  String get adminStreamingBitrateLimitHint =>
      'Ostavite prazno ili 0 za neograničeno';

  @override
  String get adminTrickplayHwAccel => 'Omogući hardversko ubrzanje';

  @override
  String get adminTrickplayHwEncoding => 'Omogući hardversko kodiranje';

  @override
  String get adminTrickplayKeyFrameOnly =>
      'Omogući ekstrakciju samo ključnih okvira';

  @override
  String get adminTrickplayKeyFrameOnlySubtitle => 'Brže, ali niže točnosti';

  @override
  String get adminTrickplayNonBlocking => 'Neblokiranje';

  @override
  String get adminTrickplayBlocking => 'Blokiranje';

  @override
  String get adminTrickplayPriorityHigh => 'visoko';

  @override
  String get adminTrickplayPriorityAboveNormal => 'Iznad normale';

  @override
  String get adminTrickplayPriorityNormal => 'Normalan';

  @override
  String get adminTrickplayPriorityBelowNormal => 'Ispod normale';

  @override
  String get adminTrickplayPriorityIdle => 'besposlen';

  @override
  String get adminTrickplayImageSettings => 'Postavke slike';

  @override
  String get adminTrickplayInterval => 'Interval (ms)';

  @override
  String get adminTrickplayIntervalSubtitle => 'Koliko često snimati okvire';

  @override
  String get adminTrickplayWidthResolutionsHint =>
      'Širine piksela odvojene zarezima (npr. 320)';

  @override
  String get adminTrickplayQuality => 'Kvaliteta';

  @override
  String get adminTrickplayQScale => 'Ljestvica kvalitete';

  @override
  String get adminTrickplayQScaleSubtitle =>
      'Niže vrijednosti = bolja kvaliteta, veće datoteke';

  @override
  String get adminTrickplayJpegQuality => 'JPEG kvaliteta';

  @override
  String get adminTrickplayProcessing => 'Obrada';

  @override
  String get adminTasksEmpty => 'Nisu pronađeni zakazani zadaci';

  @override
  String get adminTasksNoFilterMatch =>
      'Nijedan zadatak ne odgovara trenutnom filtru';

  @override
  String get adminTaskCancelling => 'Otkazivanje...';

  @override
  String get adminTaskRunning => 'Trčanje...';

  @override
  String get adminTaskNeverRun => 'Nikad ne trči';

  @override
  String get adminTaskStop => 'Zaustavi';

  @override
  String get adminRunningTasks => 'Zadaci u tijeku';

  @override
  String get adminTaskRun => 'Trčanje';

  @override
  String get adminTaskDetailLastExecution => 'Posljednja egzekucija';

  @override
  String get adminTaskDetailStarted => 'Započelo';

  @override
  String get adminTaskDetailEnded => 'Završeno';

  @override
  String get adminTaskDetailDuration => 'Trajanje';

  @override
  String get adminTaskDetailErrorLabel => 'Greška:';

  @override
  String adminTaskTriggerDaily(String time) {
    return 'Svaki dan u $time';
  }

  @override
  String adminTaskTriggerWeekly(String day, String time) {
    return 'Svaki $day u $time';
  }

  @override
  String get adminTaskTriggerStartup => 'Prilikom pokretanja aplikacije';

  @override
  String get adminTaskTriggerTypeDaily => 'Dnevno';

  @override
  String get adminTaskTriggerTypeWeekly => 'Tjedni';

  @override
  String get adminTaskTriggerTypeInterval => 'U intervalu';

  @override
  String get adminTaskTriggerIntervalLabel => 'Interval';

  @override
  String get adminTaskTriggerEveryHour => 'Svaki sat';

  @override
  String adminTaskTriggerHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sati',
      few: '$count sata',
      one: '$count sat',
    );
    return '$_temp0';
  }

  @override
  String get adminTaskTriggerTime => 'Vrijeme';

  @override
  String get adminActivityJustNow => 'Upravo sada';

  @override
  String get adminActivityLastHour => 'Zadnji sat';

  @override
  String get adminActivityToday => 'Danas';

  @override
  String get adminActivityYesterday => 'Jučer';

  @override
  String get adminActivityOlder => 'Starije';

  @override
  String adminActivityDaysAgo(int days) {
    return 'prije $days d';
  }

  @override
  String adminActivityHoursAgo(int hours) {
    return 'prije $hours h';
  }

  @override
  String adminActivityMinutesAgo(int minutes) {
    return 'prije $minutes min';
  }

  @override
  String get adminActivityNow => 'sada';

  @override
  String adminActivityMinutesShort(int minutes) {
    return '$minutes min';
  }

  @override
  String adminActivityHoursShort(int hours) {
    return '$hours h';
  }

  @override
  String adminActivityDaysShort(int days) {
    return '$days d';
  }

  @override
  String adminActivityDateShort(int month, int day) {
    return '$day.$month.';
  }

  @override
  String get adminTrickplayDescription =>
      'Konfigurirajte generiranje trickplay slike za pretpregled sličica pretraživanja.';

  @override
  String get adminNetworkingPublicHttpsPort => 'Javni HTTPS priključak';

  @override
  String get adminNetworkingBaseUrl => 'Osnovni URL';

  @override
  String get adminNetworkingBaseUrlHint => 'npr. /jellyfin';

  @override
  String get adminNetworkingPublicHttpPort => 'Javni HTTP port';

  @override
  String get adminNetworkingRequireHttps => 'Zahtijevaj HTTPS';

  @override
  String get adminNetworkingRequireHttpsHint =>
      'Preusmjeri sve udaljene zahtjeve na HTTPS. Nema učinka ako poslužitelj nema valjani certifikat.';

  @override
  String get adminNetworkingCertPassword => 'Lozinka certifikata';

  @override
  String get adminNetworkingEnableIpv4 => 'Omogući IPv4';

  @override
  String get adminNetworkingEnableIpv6 => 'Omogući IPv6';

  @override
  String get adminNetworkingLocalSubnets => 'LAN mreže';

  @override
  String get adminNetworkingRemoteIpFilterLabel => 'Udaljeni IP filter';

  @override
  String get adminPlaybackVaapiDevice => 'VA-API uređaj';

  @override
  String get adminPlaybackAutomatic => '0 = automatski';

  @override
  String get adminPlaybackTranscodeTempPath => 'Privremeni put transkodiranja';

  @override
  String get adminPlaybackSegmentDeletion => 'Dopusti brisanje segmenta';

  @override
  String get adminPlaybackSegmentKeep => 'Zadržavanje segmenta (sekunde)';

  @override
  String get adminPlaybackThrottleBuffering => 'Prigušni međuspremnik';

  @override
  String get adminPlaybackThrottleDelay => 'Odgoda ograničavanja (sekunde)';

  @override
  String get adminPlaybackEnableSubtitleExtraction =>
      'Dopusti izdvajanje titlova u hodu';

  @override
  String get adminResumeMinPct => 'Minimalni postotak životopisa';

  @override
  String get adminResumeMinPctSubtitle =>
      'Sadržaj se mora reproducirati iznad ovog postotka da bi se sačuvao napredak';

  @override
  String get adminResumeMaxPct => 'Maksimalni postotak životopisa';

  @override
  String get adminResumeMaxPctSubtitle =>
      'Nakon tog postotka sadržaj se smatra potpuno reproduciranim';

  @override
  String get adminResumeMinDuration => 'Minimalno trajanje nastavka (sekunde)';

  @override
  String get adminResumeMinDurationSubtitle =>
      'Stavke kraće od ovoga ne mogu se nastaviti';

  @override
  String get adminTrickplayScanBehavior => 'Ponašanje skeniranja';

  @override
  String get adminTrickplayProcessPriority => 'Prioritet procesa';

  @override
  String get adminTrickplayTileWidth => 'Širina pločice';

  @override
  String get adminTrickplayTileHeight => 'Visina pločice';

  @override
  String get adminTrickplayProcessThreads => 'Procesne niti';

  @override
  String get adminTrickplayWidthResolutions => 'Razlučivost širine';

  @override
  String get adminMetadataDefault => 'Zadano';

  @override
  String get adminMetadataContentTypeUpdated => 'Vrsta sadržaja ažurirana';

  @override
  String adminMetadataContentTypeFailed(String error) {
    return 'Ažuriranje vrste sadržaja nije uspjelo: $error';
  }

  @override
  String get adminGeneralSlowResponseThreshold => 'Prag sporog odgovora (ms)';

  @override
  String get adminGeneralEnableSlowResponse =>
      'Omogući upozorenja o sporim odgovorima';

  @override
  String get adminGeneralQuickConnect => 'Omogući Quick Connect';

  @override
  String get adminGeneralSectionServer => 'Poslužitelj';

  @override
  String get adminGeneralSectionMetadata => 'Metapodaci';

  @override
  String get adminGeneralSectionPaths => 'Putanje';

  @override
  String get adminGeneralSectionPerformance => 'Performanse';

  @override
  String get adminGeneralCachePath => 'Put predmemorije';

  @override
  String get adminGeneralMetadataPath => 'Put metapodataka';

  @override
  String get adminGeneralServerName => 'Naziv poslužitelja';

  @override
  String get adminGeneralDisplayLanguage => 'Željeni jezik prikaza';

  @override
  String get adminSettingsLoadFailed => 'Učitavanje postavki nije uspjelo';

  @override
  String adminChannelMappingsUpdateFailed(String error) {
    return 'Ažuriranje mapiranja nije uspjelo: $error';
  }

  @override
  String adminTimeLimitDuration(String duration) {
    return 'Vremensko ograničenje: $duration';
  }

  @override
  String get folders => 'mape';

  @override
  String get libraries => 'Biblioteke';

  @override
  String get syncPlay => 'SyncPlay';

  @override
  String get syncPlayDisabledTitle => 'SyncPlay onemogućeno';

  @override
  String get syncPlayDisabledMessage =>
      'Omogućite SyncPlay u postavkama za korištenje sinkronizirane reprodukcije.';

  @override
  String get syncPlayServerUnsupportedTitle => 'Poslužitelj nije podržan';

  @override
  String get syncPlayServerUnsupportedMessage =>
      'SyncPlay zahtijeva Jellyfin poslužitelj. Trenutačni poslužitelj to ne podržava.';

  @override
  String get syncPlayGroupFallbackName => 'SyncPlay Grupa';

  @override
  String get syncPlayGroupTooltip => 'SyncPlay grupa';

  @override
  String syncPlayParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# sudionika',
      few: '# sudionika',
      one: '# sudionik',
    );
    return '$_temp0';
  }

  @override
  String get syncPlayIgnoreWait => 'Zanemarite čekanje';

  @override
  String get syncPlayIgnoreWaitSubtitle =>
      'Nemojte zadržavati grupu dok ovaj uređaj radi međuspremnik';

  @override
  String get syncPlayContinueLocallyNoWait =>
      'Nastavite lokalno bez čekanja sporih članova';

  @override
  String get syncPlayRepeat => 'Ponoviti';

  @override
  String get syncPlayRepeatSubtitle => 'Replay one item or the whole queue';

  @override
  String get syncPlayRepeatOne => 'Jedan';

  @override
  String get syncPlayShuffleSubtitle => 'Play the queue in order or shuffled';

  @override
  String get syncPlayShuffleModeShuffled => 'Promiješano';

  @override
  String get syncPlayShuffleModeSorted => 'Poredano';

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
      'Sinkroniziraj trenutni red čekanja za reprodukciju';

  @override
  String get syncPlaySyncCurrentQueueSubtitle =>
      'Zamijenite grupni red čekanja onim što se reproducira lokalno';

  @override
  String get syncPlayLeaveGroup => 'Napusti grupu';

  @override
  String get syncPlayGroupQueue => 'Skupni red';

  @override
  String syncPlayQueueItemFallback(int index) {
    return 'Stavka $index';
  }

  @override
  String get syncPlayPlayNow => 'Igrajte sada';

  @override
  String get syncPlayCreateNewGroup => 'Stvorite novu grupu';

  @override
  String get syncPlayCreateGroupSubtitle =>
      'Watch together with everyone who joins';

  @override
  String get syncPlayGroupName => 'Naziv grupe';

  @override
  String get syncPlayDefaultGroupName => 'Moja SyncPlay grupa';

  @override
  String get syncPlayCreateGroup => 'Stvori grupu';

  @override
  String get syncPlayAvailableGroups => 'Dostupne grupe';

  @override
  String syncPlayAvailableGroupsCount(int count) {
    return 'Available groups · $count';
  }

  @override
  String get syncPlayNoGroupsAvailable => 'Nema dostupnih grupa';

  @override
  String get syncPlayNoGroupsAvailableHint =>
      'Groups other people create on this server will show up here.';

  @override
  String get syncPlayJoinGroupQuestion => 'Pridružite se grupi SyncPlay?';

  @override
  String get syncPlayJoinGroupWarning =>
      'Pridruživanje grupi SyncPlay može zamijeniti vaš trenutni red reprodukcije. Nastaviti?';

  @override
  String get syncPlayJoinReplacesQueueNote =>
      'Joining a group may replace your current playback queue.';

  @override
  String get syncPlayJoin => 'Pridruži se';

  @override
  String get syncPlayStateIdle => 'besposlen';

  @override
  String get syncPlayStateWaiting => 'Čekanje';

  @override
  String get syncPlayStatePaused => 'Pauzirano';

  @override
  String get syncPlayStatePlaying => 'Igranje';

  @override
  String syncPlayUserJoinedGroup(String userName) {
    return '$userName se pridružio/la SyncPlay grupi';
  }

  @override
  String syncPlayUserLeftGroup(String userName) {
    return '$userName je napustio/la SyncPlay grupu';
  }

  @override
  String get syncPlayAccessDeniedTitle => 'SyncPlay pristup odbijen';

  @override
  String get syncPlayAccessDeniedMessage =>
      'Nemate pristup jednoj ili više stavki u ovoj SyncPlay grupi. Zamolite vlasnika grupe da potvrdi dopuštenja knjižnice ili odabere drugi red čekanja.';

  @override
  String syncPlaySyncingPlaybackToGroup(String groupName) {
    return 'Sinkronizacija reprodukcije s grupom $groupName';
  }

  @override
  String get voiceSearchUnavailable => 'Glasovno pretraživanje nije dostupno.';

  @override
  String get dolbyVisionDirectPlayFailedTitle =>
      'Dolby Vision Izravna igra nije uspjela';

  @override
  String get dolbyVisionDirectPlayFailedMessage =>
      'Nije uspjelo pokretanje izravne reprodukcije za ovaj stream Dolby Vision. Pokušati ponovno pomoću transkodiranja poslužitelja?';

  @override
  String get retryWithTranscode => 'Pokušajte ponovo s transkodiranjem';

  @override
  String get dolbyVisionNotSupportedTitle => 'Dolby Vision Nije podržano';

  @override
  String get dolbyVisionNotSupportedMessage =>
      'Ovaj uređaj ne može izravno dekodirati sadržaj Dolby Vision. Upotrijebite rezervni HDR10 ili zatražite transkodiranje poslužitelja.';

  @override
  String get rememberMyChoice => 'Upamti moj izbor';

  @override
  String get playHdr10Fallback => 'Igrajte HDR10 zamjenu';

  @override
  String get requestTranscode => 'Zahtjev za prekodiranje';

  @override
  String integrationRowsDiscoveredCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# redova otkriveno',
      few: '# reda otkrivena',
      one: '# red otkriven',
    );
    return '$_temp0';
  }

  @override
  String get seeAll => 'Vidi sve';

  @override
  String get noItems => 'Nema predmeta';

  @override
  String get switchUser => 'Promjena korisnika';

  @override
  String get remoteControl => 'Daljinski upravljač';

  @override
  String get mediaBarLoading => 'Učitavanje medijske trake...';

  @override
  String get mediaBarError => 'Medijska traka nije se uspjela učitati';

  @override
  String get offlineServerUnavailable =>
      'Povezan na internet, ali trenutni poslužitelj nije dostupan.';

  @override
  String get offlineNoInternet =>
      'Vi ste izvan mreže. Dostupan je samo preuzeti sadržaj.';

  @override
  String get offlineFileNotAvailable => 'Datoteka nije dostupna';

  @override
  String get offlineSwitchServer => 'Promjena poslužitelja';

  @override
  String get offlineSavedMedia => 'Spremljeni mediji';

  @override
  String get offlineBannerTitle => 'Izvan mreže ste';

  @override
  String get offlineBannerSubtitle => 'Prikazuju se vaša preuzimanja';

  @override
  String get serverUnreachableBannerTitle => 'Poslužitelj nije dostupan';

  @override
  String get serverUnreachableBannerSubtitle =>
      'Reprodukcija iz preuzimanja dok se ne vrati';

  @override
  String get castGoogleCast => 'Google Cast';

  @override
  String get castAirPlay => 'AirPlay';

  @override
  String get castDlna => 'DLNA';

  @override
  String get castRemotePlayback => 'Udaljena reprodukcija';

  @override
  String castControlFailed(String error) {
    return 'Cast kontrola nije uspjela: $error';
  }

  @override
  String castKindControls(String kind) {
    return 'Kontrole – $kind';
  }

  @override
  String get castDeviceVolume => 'Glasnoća uređaja';

  @override
  String get castVolumeUnavailable => 'Nedostupan';

  @override
  String castStopKind(String kind) {
    return 'Zaustavi $kind';
  }

  @override
  String get audioLabel => 'Audio';

  @override
  String get subtitlesLabel => 'titlovi';

  @override
  String get pinConfirmTitle => 'Potvrdite PIN';

  @override
  String get pinSetTitle => 'Postavite PIN';

  @override
  String get pinEnterTitle => 'Unesite PIN';

  @override
  String get pinReenterToConfirm => 'Ponovno unesite svoj PIN za potvrdu';

  @override
  String pinEnterNDigit(int length) {
    return 'Unesite $length-znamenkasti PIN';
  }

  @override
  String pinEnterYourNDigit(int length) {
    return 'Unesite svoj $length-znamenkasti PIN';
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
  String get pinIncorrect => 'Netočan PIN';

  @override
  String pinTryAgainIn(String wait) {
    return 'Too many attempts. Try again in $wait.';
  }

  @override
  String get pinMismatch => 'PIN-ovi se ne podudaraju';

  @override
  String get pinForgot => 'Zaboravili ste PIN?';

  @override
  String get pinClear => 'Očisti';

  @override
  String get pinBackspace => 'Brisanje';

  @override
  String get quickConnectAuthorized => 'Zahtjev za Quick Connect je odobren.';

  @override
  String get quickConnectInvalidOrExpired =>
      'Quick Connect kôd nije valjan ili je istekao.';

  @override
  String get quickConnectNotSupported =>
      'Quick Connect nije podržan na ovom poslužitelju.';

  @override
  String get quickConnectAuthorizeFailed =>
      'Autorizacija Quick Connect koda nije uspjela.';

  @override
  String get quickConnectDisabled =>
      'Quick Connect je onemogućen na ovom poslužitelju.';

  @override
  String get quickConnectForbidden =>
      'Vaš račun ne može odobriti ovaj Quick Connect zahtjev.';

  @override
  String get quickConnectNotFound =>
      'Quick Connect kôd nije pronađen. Pokušajte s novim kodom.';

  @override
  String quickConnectFailedWithMessage(String message) {
    return 'Quick Connect nije uspio: $message';
  }

  @override
  String get quickConnectEnterCode => 'Unesite šifru';

  @override
  String get quickConnectAuthorize => 'Ovlastiti';

  @override
  String remoteCommandFailed(String error) {
    return 'Naredba nije uspjela: $error';
  }

  @override
  String get remoteControlTitle => 'Daljinski upravljač';

  @override
  String get remoteFailedToLoadSessions => 'Učitavanje sesija nije uspjelo';

  @override
  String get remoteNoSessions => 'Nema kontroliranih sesija';

  @override
  String get remoteStartPlayback => 'Pokrenite reprodukciju na drugom uređaju';

  @override
  String get unknownUser => 'Nepoznato';

  @override
  String get unknownItem => 'Nepoznato';

  @override
  String get remoteNothingPlaying => 'Ništa se ne reproducira na ovoj sesiji';

  @override
  String get castingStarted => 'Emitiranje je započelo na odabranom uređaju';

  @override
  String castingFailed(String error) {
    return 'Pokretanje Casta nije uspjelo: $error';
  }

  @override
  String get noRemoteDevices =>
      'Nema dostupnih daljinskih uređaja za reprodukciju.';

  @override
  String get noRemoteDevicesIos =>
      'Nema dostupnih daljinskih uređaja za reprodukciju.\n\nNa iOS-u ciljevi AirPlay mogu biti nedostupni u simulatoru.';

  @override
  String get trackActionPlayNext => 'Igraj dalje';

  @override
  String get trackActionViewDetails => 'Prikaži pojedinosti';

  @override
  String get trackActionAddToQueue => 'Dodaj u red čekanja';

  @override
  String get trackActionAddToPlaylist => 'Dodaj na popis za reprodukciju';

  @override
  String get trackActionCancelDownload => 'Odustani od preuzimanja';

  @override
  String get trackActionDeleteFromPlaylist =>
      'Izbriši s popisa za reprodukciju';

  @override
  String get trackActionMoveUp => 'Pomakni se gore';

  @override
  String get trackActionMoveDown => 'Pomakni dolje';

  @override
  String get trackActionRemoveFromFavorites => 'Ukloni iz Favorita';

  @override
  String get trackActionAddToFavorites => 'Dodaj u favorite';

  @override
  String get trackActionGoToAlbum => 'Idite na Album';

  @override
  String get trackActionGoToArtist => 'Idite na Umjetnik';

  @override
  String trackActionDownloading(String name) {
    return 'Preuzimanje: $name...';
  }

  @override
  String get trackActionDeletedFile => 'Izbrisana preuzeta datoteka';

  @override
  String get trackActionDeleteFileFailed =>
      'Nije moguće izbrisati preuzetu datoteku';

  @override
  String get shuffleBy => 'Nasumično po';

  @override
  String get shuffleLibrary => 'Biblioteka';

  @override
  String get shuffleGenre => 'Žanr';

  @override
  String get posterDisplayTitle => 'Prikaz';

  @override
  String get posterImageType => 'Vrsta slike';

  @override
  String get imageTypePoster => 'Plakat';

  @override
  String get imageTypeThumbnail => 'Sličica';

  @override
  String get imageTypeBanner => 'Banner';

  @override
  String get playlistAddFailed =>
      'Dodavanje na popis za reprodukciju nije uspjelo';

  @override
  String get playlistCreateFailed =>
      'Izrada popisa za reprodukciju nije uspjela';

  @override
  String get playlistNew => 'Novi popis za reprodukciju';

  @override
  String get playlistCreate => 'Stvoriti';

  @override
  String get playlistCreateNew => 'Stvori novi popis za reprodukciju';

  @override
  String get playlistNoneFound => 'Nema pronađenih popisa za reprodukciju';

  @override
  String get addToPlaylist => 'Dodaj na popis za reprodukciju';

  @override
  String get removeFromPlaylist => 'Remove from Playlist';

  @override
  String removeFromPlaylistConfirm(String item, String playlist) {
    return 'Remove $item from $playlist?';
  }

  @override
  String get removeFromPlaylistFailed => 'Failed to remove from playlist';

  @override
  String get lyricsNotAvailable => 'Nema dostupnih pjesama';

  @override
  String get upNext => 'Sljedeće';

  @override
  String get playNext => 'Igraj dalje';

  @override
  String get stillWatchingContent => 'Reprodukcija je pauzirana. Još gledaš?';

  @override
  String get stillWatchingStop => 'Zaustavi';

  @override
  String get stillWatchingContinue => 'Nastaviti';

  @override
  String skipSegment(String segment) {
    return 'Preskoči $segment';
  }

  @override
  String get liveTv => 'TV uživo';

  @override
  String get continueWatchingAndNextUp => 'Nastavite s gledanjem i sljedeće';

  @override
  String downloadingBatchProgress(int current, int total, String fileName) {
    return 'Preuzimanje $current/$total — $fileName';
  }

  @override
  String downloadingFile(String fileName) {
    return 'Preuzimanje: $fileName';
  }

  @override
  String get nextEpisode => 'Sljedeća epizoda';

  @override
  String get moreFromThisSeason => 'Više iz ove sezone';

  @override
  String get playerTooltipPlaybackSpeed => 'Brzina reprodukcije';

  @override
  String get playerTooltipCastControls => 'Kontrole cast';

  @override
  String get playerTooltipPlaybackQuality => 'Brzina prijenosa';

  @override
  String get playerTooltipEnterFullscreen => 'Otvori cijeli zaslon';

  @override
  String get playerTooltipExitFullscreen => 'Izađi iz cijelog zaslona';

  @override
  String get playerTooltipFloatOnTop => 'Lebdi na vrhu';

  @override
  String get playerTooltipExitFloatOnTop => 'Onemogući plutanje na vrhu';

  @override
  String get playerTooltipPictureInPicture => 'Picture-in-picture';

  @override
  String get playerTooltipExitPictureInPicture => 'Exit picture-in-picture';

  @override
  String get playerPlayingInPictureInPicture => 'Playing in picture-in-picture';

  @override
  String get playerTooltipLockLandscape => 'Zaključaj pejzaž';

  @override
  String get playerTooltipUnlockOrientation => 'Dopusti rotaciju';

  @override
  String get playerTooltipPrevious => 'Prethodno';

  @override
  String get playerTooltipSeekBack => 'Traži natrag';

  @override
  String get playerTooltipSeekForward => 'Traži naprijed';

  @override
  String get playerTooltipMinimize => 'Minimize player';

  @override
  String get miniPlayerOpenPlayer => 'Open player';

  @override
  String get contextMenuMarkWatched => 'Označi kao gledano';

  @override
  String get contextMenuMarkUnwatched => 'Označi kao negledano';

  @override
  String get contextMenuAddToFavorites => 'Dodaj u favorite';

  @override
  String get contextMenuRemoveFromFavorites => 'Ukloni iz Favorita';

  @override
  String get contextMenuGoToSeason => 'Go to Season';

  @override
  String get contextMenuGoToSeries => 'Idite na Serije';

  @override
  String get contextMenuHideFromContinueWatching =>
      'Sakrij iz odjeljka „Nastavite s gledanjem”';

  @override
  String get contextMenuHideFromNextUp => 'Sakrij iz odjeljka „Sljedeći”';

  @override
  String get contextMenuAddToCollection => 'Dodaj u kolekciju';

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
      'Pristupite administracijskoj ploči poslužitelja';

  @override
  String get settingsDynamicContent => 'Dinamički sadržaj';

  @override
  String get settingsDynamicContentSubtitle =>
      'Medijska traka i vizualni slojevi';

  @override
  String get settingsAboutSubtitle =>
      'Verzija aplikacije, pravne informacije i krediti';

  @override
  String get settingsSortServersBy => 'Poredaj poslužitelje po';

  @override
  String get settingsLastUsed => 'Zadnje korišteno';

  @override
  String get settingsAlphabetical => 'Abecedno';

  @override
  String get settingsAllowSelfSignedCerts =>
      'Dopusti samopotpisane certifikate';

  @override
  String get settingsAllowSelfSignedCertsSubtitle =>
      'Vjeruj poslužiteljima koji koriste samopotpisane certifikate ili certifikate privatnog CA-a. Omogućite samo za poslužitelje koje kontrolirate. Ovime se onemogućuje provjera certifikata za sve veze.';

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
  String get settingsHomePage => 'Početna stranica';

  @override
  String get settingsTwentyFourHourClock => '24-satni sat';

  @override
  String get settingsTwentyFourHourClockSubtitle =>
      'Koristite 24-satno formatiranje vremena gdje god se prikazuje sat';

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
      'Prikaži gumb za nasumično odabiranje na navigacijskoj traci';

  @override
  String get settingsShowGenresButtonInNavigation =>
      'Prikaži gumb žanrova u navigacijskoj traci';

  @override
  String get settingsShowFavoritesButtonInNavigation =>
      'Prikaži gumb favorita na navigacijskoj traci';

  @override
  String get settingsShowLiveTvButtonInNavigation =>
      'Show the Live TV button in the navigation bar when the server has a Live TV library';

  @override
  String get settingsShowLibrariesButtonInNavigation =>
      'Prikaži gumb knjižnica na navigacijskoj traci';

  @override
  String get settingsShowSeerrButtonInNavigation =>
      'Prikaži Seerr gumb u navigacijskoj traci';

  @override
  String get settingsAlwaysExpandNavbarLabels =>
      'Uvijek prikaži tekstualne natpise u gornjoj navigacijskoj traci';

  @override
  String get settingsLibraryVisibilitySubtitle =>
      'Promjena vidljivosti početne stranice po knjižnici. Ponovno pokrenite Moonfin kako bi promjene stupile na snagu.';

  @override
  String get settingsMediaBarAndLocalPreviews =>
      'Medijska traka i lokalni pregledi';

  @override
  String get settingsVisualOverlays => 'Vizualni slojevi';

  @override
  String get settingsSeasonalSurprise => 'Sezonsko iznenađenje';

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
  String get emulatorCoreDownloading => 'Preuzimanje';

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
  String get settingsHigh => 'visoko';

  @override
  String get settingsLow => 'Niska';

  @override
  String get settingsCustomPath => 'Prilagođeni put';

  @override
  String get settingsEnterDownloadFolderPath =>
      'Unesite putanju mape za preuzimanje';

  @override
  String get settingsConcurrentDownloads => 'Istodobna preuzimanja';

  @override
  String get settingsConcurrentDownloadsDescription =>
      'Maksimalan broj stavki za preuzimanje odjednom.';

  @override
  String get settingsAppInfo => 'INFORMACIJE O APLIKACIJI';

  @override
  String get settingsReportAnIssue => 'Prijavite problem';

  @override
  String get settingsReportAnIssueSubtitle =>
      'Otvorite alat za praćenje problema na GitHub';

  @override
  String get settingsJoinDiscord => 'Pridružite se Discord';

  @override
  String get settingsJoinDiscordSubtitle => 'Razgovarajte sa zajednicom';

  @override
  String get settingsJoinTheDiscord => 'Pridružite se Discord';

  @override
  String get settingsSupportMoonfin => 'Podrška Moonfin';

  @override
  String get settingsSupportMoonfinSubtitle =>
      'Počastite razvojnog programera kavom';

  @override
  String get settingsLegal => 'PRAVNO';

  @override
  String get settingsLicenses => 'Licence';

  @override
  String get settingsOpenSourceLicenseNotices =>
      'Obavijesti o licenci otvorenog koda';

  @override
  String get settingsPrivacyPolicy => 'Politika privatnosti';

  @override
  String get settingsPrivacyPolicySubtitle =>
      'Kako Moonfin rukuje vašim podacima';

  @override
  String get settingsCheckForUpdates => 'Provjerite ima li ažuriranja';

  @override
  String get settingsCheckForUpdatesSubtitle =>
      'Provjerite najnovije izdanje Moonfin';

  @override
  String get settingsBoth => 'Oba';

  @override
  String get settingsShuffleContentTypeFilter =>
      'Nasumično filtar vrste sadržaja';

  @override
  String get settingsAudioPreferencesSubtitle =>
      'Audio zapisi, obrada i opcije prolaza';

  @override
  String get settingsAutomationAndQueueSubtitle =>
      'Automatizirana reprodukcija i sekvenciranje';

  @override
  String get settingsSyncplaySubtitle =>
      'Logika sinkronizacije za grupne sesije';

  @override
  String get settingsSkipIntrosAndOutros => 'Preskočiti Intros i Outros?';

  @override
  String settingsMediaSegmentTypeAction(String segment) {
    return '$segment Segments';
  }

  @override
  String get settingsMediaSegmentCountdown => 'Odbrojavanje medijskog segmenta';

  @override
  String get settingsProgressBar => 'Traka napretka';

  @override
  String get settingsTimer => 'Odbrojavanje';

  @override
  String get settingsNone => 'Ništa';

  @override
  String get settingsSkipButtonAutoHide => 'Auto Hide Skip Button';

  @override
  String get settingsSkipButtonAutoHideDescription =>
      'Automatically dismiss the skip intro and outro button after a few seconds.';

  @override
  String get settingsPromptUser => 'Brzi korisnik';

  @override
  String get settingsSkip => 'Preskočiti';

  @override
  String get settingsDoNothing => 'Ne čini ništa';

  @override
  String get settingsMaxBitrateDescription =>
      'Ograničite brzinu protoka. Sadržaj iznad ovog praga bit će transkodiran kako bi odgovarao.';

  @override
  String get settingsMaxResolutionDescription =>
      'Ograničite maksimalnu rezoluciju koju će igrač zahtijevati. Sadržaj više razlučivosti bit će transkodiran.';

  @override
  String get settingsPlayerZoomDescription =>
      'Kako bi video trebao biti skaliran da odgovara zaslonu.';

  @override
  String get settingsPlaybackEngineAndroidTv =>
      'Mehanizam za reprodukciju (Android TV)';

  @override
  String get settingsPlaybackEngineAndroidTvDescription =>
      'Odaberite zadani mehanizam za reprodukciju na Android TV uređajima. Promjene se primjenjuju na sljedeću sesiju reprodukcije.';

  @override
  String get settingsPlaybackEngineMedia3Recommended => 'Media3 (preporučeno)';

  @override
  String get settingsPlaybackEngineMpvLegacy => 'mpv (nasljeđe)';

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
  String get settingsDolbyVisionFallback => 'Dolby Vision Zamjena';

  @override
  String get settingsDolbyVisionFallbackDescription =>
      'Ponašanje za Dolby Vision naslove na uređajima bez Dolby Vision dekodiranja.';

  @override
  String get settingsAskEachTime => 'Pitajte svaki put';

  @override
  String get settingsPreferHdr10Fallback => 'Radije HDR10 rezervni';

  @override
  String get settingsPreferServerTranscode =>
      'Preferiraj transkodiranje poslužitelja';

  @override
  String get settingsDolbyVisionProfile7DirectPlay =>
      'Dolby Vision Profil 7 Izravna igra';

  @override
  String get settingsDolbyVisionProfile7DirectPlayDescription =>
      'Kontrolira hoće li Dolby Vision streamovi sloja poboljšanja profila 7 usmjeravati reprodukciju.';

  @override
  String get settingsAutoAftkrtEnabled => 'Automatski';

  @override
  String get settingsEnabledOnThisDevice => 'Omogućeno';

  @override
  String get settingsDisabledPreferTranscode => 'Isključeno';

  @override
  String get settingsResumeRewindDescription =>
      'Prilikom nastavka reprodukcije (od Nastavi gledanja ili stranice s medijskom stavkom), koliko sekundi treba premotati unatrag?';

  @override
  String get settingsUnpauseRewindDescription =>
      'Kada nastavljate reprodukciju nakon pritiska na gumb za pauzu, koliko sekundi treba premotati unatrag?';

  @override
  String get settingsSkipBackLengthDescription =>
      'Koliko sekundi za skok unatrag nakon pritiska tipke za premotavanje unatrag.';

  @override
  String get settingsOneSecond => '1 sekunda';

  @override
  String get settingsThreeSeconds => '3 sekunde';

  @override
  String get settingsFortyFiveSeconds => '45 sekundi';

  @override
  String get settingsSixtySeconds => '60 sekundi';

  @override
  String get settingsSkipForwardLengthDescription =>
      'Za koliko sekundi skočiti unaprijed nakon pritiska na gumb za brzo premotavanje.';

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
      'Bitstream AC3 na vanjski dekoder';

  @override
  String get settingsCinemaMode => 'Kino način';

  @override
  String get settingsCinemaModeSubtitle =>
      'Reproducirajte najave/prijave prije glavne značajke';

  @override
  String get settingsCinemaModeEpisodes => 'Cinema Mode for episodes';

  @override
  String get settingsCinemaModeEpisodesSubtitle =>
      'Also play prerolls before TV episodes';

  @override
  String get settingsNextUpDisplayDescription =>
      'Prošireno prikazuje punu karticu sa slikom i opisom epizode. Minimalno prikazuje kompaktni sloj odbrojavanja. Onemogućeno u potpunosti skriva upit.';

  @override
  String get settingsShort => 'Kratak';

  @override
  String get settingsLong => 'dugo';

  @override
  String get settingsVeryLong => 'Vrlo dugo';

  @override
  String get settingsVideoStartDelay => 'Odgoda početka videa';

  @override
  String settingsMillisecondsValue(int value) {
    return '$value ms';
  }

  @override
  String get settingsLiveTvDirect => 'TV uživo uživo';

  @override
  String get settingsLiveTvDirectSubtitle =>
      'Omogućite izravnu reprodukciju za TV uživo';

  @override
  String get settingsOpenGroups => 'Otvori Grupe';

  @override
  String get settingsOpenGroupsSubtitle =>
      'Stvorite, pridružite se ili upravljajte SyncPlay grupama';

  @override
  String get settingsSyncplayEnabled => 'SyncPlay Omogućeno';

  @override
  String get settingsSyncplayEnabledSubtitle =>
      'Omogući značajke grupnog gledanja';

  @override
  String get settingsSyncplayButton => 'SyncPlay Gumb';

  @override
  String get settingsSyncplayButtonSubtitle =>
      'Prikaži gumb SyncPlay na navigacijskoj traci';

  @override
  String get settingsSyncplayAdvancedCorrection => 'Napredna korekcija';

  @override
  String get settingsSyncplayAdvancedCorrectionSubtitle =>
      'Omogući preciznu logiku sinkronizacije';

  @override
  String get settingsSyncplaySyncCorrection => 'Ispravak sinkronizacije';

  @override
  String get settingsSyncplaySyncCorrectionSubtitle =>
      'Automatski prilagodi reprodukciju kako bi ostala sinkronizirana';

  @override
  String get settingsSyncplaySpeedToSync => 'Brzina sinkronizacije';

  @override
  String get settingsSyncplaySpeedToSyncSubtitle =>
      'Koristite podešavanje brzine reprodukcije za sinkronizaciju';

  @override
  String get settingsSyncplaySkipToSync => 'Preskoči na sinkronizaciju';

  @override
  String get settingsSyncplaySkipToSyncSubtitle =>
      'Koristite traženje za sinkronizaciju';

  @override
  String get settingsSyncplayMinimumSpeedDelay => 'Minimalna brzina kašnjenja';

  @override
  String get settingsSyncplayMaximumSpeedDelay => 'Odgoda maksimalne brzine';

  @override
  String get settingsSyncplaySpeedDuration => 'Brzina Trajanje';

  @override
  String get settingsSyncplayMinimumSkipDelay =>
      'Minimalno kašnjenje preskakanja';

  @override
  String get settingsSyncplayExtraOffset => 'SyncPlay Dodatni pomak';

  @override
  String get onNow => 'Sada uključeno';

  @override
  String get collections => 'Zbirke';

  @override
  String get lastPlayed => 'Zadnje igrano';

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
    return 'Nedavno objavljeno – $libraryName';
  }

  @override
  String get autoplayNextEpisode => 'Automatski pusti sljedeću epizodu';

  @override
  String get autoplayNextEpisodeSubtitle =>
      'Automatski pusti sljedeću epizodu kada je dostupna.';

  @override
  String get skipSilenceTitle => 'Preskoči tišinu';

  @override
  String get skipSilenceSubtitle =>
      'Automatski preskoči tihe dijelove zvuka kada ih stream podržava.';

  @override
  String get allowExternalAudioEffectsTitle => 'Dopusti vanjske zvučne efekte';

  @override
  String get allowExternalAudioEffectsSubtitle =>
      'Dopusti aplikacijama za ekvilizaciju i efekte (npr. Wavelet) povezivanje s Media3 sesijama reprodukcije.';

  @override
  String get disableTunnelingTitle => 'Onemogući tuneliranje';

  @override
  String get disableTunnelingSubtitle =>
      'Prisili reprodukciju bez tuneliranja. Korisno na uređajima s prekidima zvuka/videa pri tuneliranju.';

  @override
  String get enableTunnelingTitle => 'Omogući tuneliranje';

  @override
  String get enableTunnelingSubtitle =>
      'Napredno. Usmjerava zvuk i video kroz povezani hardverski put. Zadano isključeno jer na nekim uređajima uzrokuje ispadanje zvuka/videa.';

  @override
  String get mapDolbyVisionP7Title => 'Mapiraj Dolby Vision profil 7 u HEVC';

  @override
  String get mapDolbyVisionP7Subtitle =>
      'Reproduciraj Dolby Vision profil 7 streamove kao HDR10-kompatibilni HEVC na uređajima bez DV-a.';

  @override
  String get stripDolbyVisionHdr10PlusTitle =>
      'Play Dolby Vision with HDR10+ as HDR10+';

  @override
  String get stripDolbyVisionHdr10PlusSubtitle =>
      'Drop the Dolby Vision layer from videos that also have HDR10+. Turn this on if those videos play with sound but a black screen.';

  @override
  String get subtitlesUseEmbeddedStyles => 'Koristi ugrađene stilove titlova';

  @override
  String get subtitlesUseEmbeddedStylesSubtitle =>
      'Primijeni boje, fontove i položaj ugrađene u zapis titlova. Isključite kako biste umjesto toga koristili vlastite postavke stila titlova.';

  @override
  String get subtitlesUseEmbeddedFontSizes =>
      'Koristi ugrađene veličine fonta titlova';

  @override
  String get subtitlesUseEmbeddedFontSizesSubtitle =>
      'Primijeni preporuke veličine fonta ugrađene u zapis titlova. Isključite kako biste koristili veličinu titlova iz vlastitih postavki stila.';

  @override
  String get showMediaDetailsOnLibraryPage => 'Prikaži detalje medija';

  @override
  String get showMediaDetailsOnLibraryPageDescription =>
      'Prikaži detalje odabrane stavke na vrhu stranica biblioteke.';

  @override
  String get libraryCardTitles => 'Titles Under Posters';

  @override
  String get libraryCardTitlesDescription =>
      'Show each item\'s title and details below its artwork in library grids.';

  @override
  String get useDetailedSubHeadings => 'Koristi detaljne podnaslove';

  @override
  String get useDetailedSubHeadingsDescription =>
      'Prikaži detaljan ili minimalan podred na stranicama biblioteke.';

  @override
  String get savedThemesDeleteDialogTitle => 'Izbrisati spremljenu temu?';

  @override
  String savedThemesDeleteDialogMessage(String themeName) {
    return 'Ukloniti „$themeName” iz predmemorije ovog uređaja?';
  }

  @override
  String get themeStore => 'Trgovina tema';

  @override
  String get themeStoreSubtitle => 'Pregledajte i spremite teme zajednice';

  @override
  String get themeStoreDescription =>
      'Spremite temu kako biste je koristili kao i ostale spremljene teme.';

  @override
  String get themeStoreEmpty => 'Trenutno nema dostupnih tema.';

  @override
  String get themeStoreLoadFailed =>
      'Učitavanje Trgovine tema nije uspjelo. Provjerite vezu i pokušajte ponovno.';

  @override
  String get themeStoreSave => 'Spremi';

  @override
  String get themeStoreSaveAndApply => 'Spremi i primijeni';

  @override
  String get themeStoreSaved => 'Spremljeno';

  @override
  String get themeStoreInvalidMessage => 'Ovu temu nije bilo moguće učitati.';

  @override
  String get themeStoreNetworkErrorMessage =>
      'Couldn\'t download this theme. Check your connection and try again.';

  @override
  String themeStoreSavedMessage(String themeName) {
    return 'Spremljeno: „$themeName”.';
  }

  @override
  String savedThemesDeletedMessage(String themeName) {
    return '„$themeName” je izbrisana s ovog uređaja.';
  }

  @override
  String savedThemesDeleteFailedMessage(String themeName) {
    return 'Nije moguće izbrisati „$themeName”.';
  }

  @override
  String get savedThemesTitle => 'Spremljene teme';

  @override
  String get savedThemesEmpty =>
      'Za ovaj poslužitelj nisu pronađene spremljene teme.';

  @override
  String get savedThemesListDescription =>
      'Themes from your server and the ones you saved from the Theme Store. Only Theme Store themes can be deleted here.';

  @override
  String savedThemesCurrentThemeId(String themeId) {
    return '$themeId • Trenutno aktivna';
  }

  @override
  String get savedThemesDeleteTooltip => 'Izbriši spremljenu temu';

  @override
  String get savedThemesManageSubtitle =>
      'Upravljajte preuzetim temama dodatka na ovom uređaju';

  @override
  String get themePreview => 'Preview';

  @override
  String get themePreviewKeep => 'Zadržati';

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
  String get themeEditor => 'Uređivač tema';

  @override
  String get themeEditorSubtitle =>
      'Otvorite Moonfin Uređivač tema u pregledniku';

  @override
  String get homeScreen => 'Početni zaslon';

  @override
  String get bottomBar => 'Donja traka';

  @override
  String get homeRowsStyleClassic => 'Klasični';

  @override
  String get homeRowsStyleModern => 'Moderni';

  @override
  String get homeRowsStyleCarousel => 'Carousel';

  @override
  String get homeRowsSection => 'Redovi početnog zaslona';

  @override
  String get rowsType => 'Rows Type';

  @override
  String get rowsTypeDescription =>
      'Klasični zadržava vrstu slike po redu i informacijski sloj. Moderni koristi redove od portreta do pozadinske slike.';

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
  String get homeRowOptions => 'Opcije';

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
  String get displayFavoritesRows => 'Prikaži redove favorita';

  @override
  String get displayFavoritesRowsSubtitle =>
      'Prikaži omiljene filmove, serije i ostale redove favorita u odjeljcima početnog zaslona.';

  @override
  String get favoritesRowSorting => 'Sortiranje redova favorita';

  @override
  String get favoritesRowSortingDescription =>
      'Sortirajte redove favorita prema datumu dodavanja, datumu izlaska, abecedno i više.';

  @override
  String get favoritesRowSortOrderDescription =>
      'Sort Favorites rows in ascending or descending order.';

  @override
  String get displayCollectionsRows => 'Prikaži redove kolekcija';

  @override
  String get displayCollectionsRowsSubtitle =>
      'Prikaži redove kolekcija u odjeljcima početnog zaslona.';

  @override
  String get collectionsRowSorting => 'Sortiranje redova kolekcija';

  @override
  String get collectionsRowSortingDescription =>
      'Sortirajte redove kolekcija prema datumu dodavanja, datumu izlaska, abecedno i više.';

  @override
  String get collectionsRowSortOrderDescription =>
      'Sort Collections rows in ascending or descending order.';

  @override
  String get collectionsRowShowEpisodes => 'Show Individual Episodes';

  @override
  String get collectionsRowShowEpisodesSubtitle =>
      'Expand TV shows to display each episode separately.';

  @override
  String get displayGenresRows => 'Prikaži redove žanrova';

  @override
  String get displayGenresRowsSubtitle =>
      'Prikaži redove žanrova u odjeljcima početnog zaslona.';

  @override
  String get genresRowSorting => 'Sortiranje redova žanrova';

  @override
  String get genresRowSortingDescription =>
      'Sortirajte redove žanrova prema datumu dodavanja, datumu izlaska, abecedno i više.';

  @override
  String get genresRowSortOrderDescription =>
      'Sort Genres rows in ascending or descending order.';

  @override
  String get genresRowItems => 'Stavke redova žanrova';

  @override
  String get genresRowItemsDescription =>
      'Prikaži filmove, serije ili oboje u redovima žanrova.';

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
  String get sinceYouWatchedSourceOnline => 'TMDb sličnost';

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
  String get selectAllStudios => 'Odaberite sve';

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
  String get filtersHeader => 'Filteri';

  @override
  String get showHeader => 'Show';

  @override
  String get displayPlaylistsRows => 'Prikaži redove popisa za reprodukciju';

  @override
  String get displayPlaylistsRowsSubtitle =>
      'Prikaži redove popisa za reprodukciju u odjeljcima početnog zaslona.';

  @override
  String get playlistsRowSorting => 'Sortiranje redova popisa za reprodukciju';

  @override
  String get playlistsRowSortingDescription =>
      'Sortirajte redove popisa za reprodukciju prema datumu dodavanja, datumu izlaska, abecedno i više.';

  @override
  String get playlistsRowSortOrderDescription =>
      'Sort Playlist rows in ascending or descending order.';

  @override
  String get playlistsRowShowEpisodes => 'Show Individual Episodes';

  @override
  String get playlistsRowShowEpisodesSubtitle =>
      'Expand TV shows to display each episode separately.';

  @override
  String get displayAudioRows => 'Prikaži audioredove';

  @override
  String get displayAudioRowsSubtitle =>
      'Prikaži audioredove u odjeljcima početnog zaslona.';

  @override
  String get audioRowsSorting => 'Sortiranje audioredova';

  @override
  String get audioRowsSortingDescription =>
      'Sortirajte audioredove prema datumu dodavanja, datumu izlaska, abecedno i više.';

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
  String get externalRowSortName => 'Ime';

  @override
  String get externalRowSortReleaseDate => 'Datum izlaska';

  @override
  String get externalRowSortRating => 'Rating';

  @override
  String get externalRowSortPopularity => 'Popularity';

  @override
  String get externalRowSortShuffle => 'Nasumično';

  @override
  String get audioPlaylists => 'Audiopopisi za reprodukciju';

  @override
  String get appearance => 'Izgled';

  @override
  String get layout => 'Raspored';

  @override
  String get theme => 'Tema';

  @override
  String get keyboard => 'Tipkovnica';

  @override
  String get navButtons => 'Gumbi';

  @override
  String get rendering => 'Prikazivanje';

  @override
  String get mpvConfiguration => 'MPV konfiguracija';

  @override
  String get cardSize => 'Card Size';

  @override
  String get externalPlayerApp => 'Vanjska aplikacija za reprodukciju';

  @override
  String get externalPlayerAppDescription =>
      'Postavite vanjski reproduktor za omogućavanje opcije reprodukcije dugim pritiskom';

  @override
  String get externalPlayerAskEachTimeSubtitle =>
      'Prikaži odabir aplikacije pri pokretanju reprodukcije.';

  @override
  String get loadingInstalledPlayers =>
      'Učitavanje instaliranih reproduktora...';

  @override
  String get connection => 'Veza';

  @override
  String get locallyDecodedCodecs => 'Locally Decoded Codecs';

  @override
  String get transcodeTargetCodecs => 'Transcode Target Codecs';

  @override
  String get passthrough => 'Passthrough';

  @override
  String get supportedOnThisDevice => 'Podržano na ovom uređaju';

  @override
  String get notSupportedOnThisDevice => 'Nije podržano na ovom uređaju';

  @override
  String get mediaPlayerBehavior => 'Ponašanje medijskog reproduktora';

  @override
  String get playbackEnhancements => 'Poboljšanja reprodukcije';

  @override
  String get alwaysOn => 'Uvijek uključeno.';

  @override
  String get replaceSkipOutroWithNextUpDisplay =>
      'Zamijeni preskakanje odjavne špice prikazom „Sljedeći”';

  @override
  String get replaceSkipOutroWithNextUpDisplaySubtitle =>
      'Prikaži sloj „Sljedeći” umjesto gumba za preskakanje odjavne špice.';

  @override
  String get playerRouting => 'Usmjeravanje reproduktora';

  @override
  String get preferSoftwareDecoders => 'Preferiraj softverske dekodere';

  @override
  String get preferSoftwareDecodersSubtitle =>
      'Koristi FFmpeg (zvuk) i libgav1 (AV1) prije hardverskih dekodera. Isključite ako HDMI audio passthrough prestane raditi.';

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
      'Otvori reprodukciju videa u odabranoj vanjskoj aplikaciji na Android TV-u.';

  @override
  String get externalPlayerLiveTvOnly => 'Live TV Only';

  @override
  String get externalPlayerLiveTvOnlySubtitle =>
      'Use the external player for Live TV and keep everything else in the built-in player.';

  @override
  String get automaticQueuing => 'Automatsko dodavanje u red';

  @override
  String get preferSdhSubtitles => 'Preferiraj SDH titlove';

  @override
  String get preferSdhSubtitlesSubtitle =>
      'Daj prednost SDH/CC zapisima titlova pri automatskom odabiru.';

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
  String get webDiagnostics => 'Web dijagnostika';

  @override
  String get webDiagnosticsTitle => 'Moonfin web dijagnostika';

  @override
  String get webDiagnosticsIntro =>
      'Koristite ovu stranicu za dijagnostiku problema s povezivanjem preglednika (CORS, miješani sadržaj i postavke otkrivanja).';

  @override
  String get webDiagnosticsDetectedMixedContentFailure =>
      'Otkriven kvar zbog miješanog sadržaja';

  @override
  String get webDiagnosticsDetectedCorsPreflightFailure =>
      'Otkriven kvar CORS-a/preflight zahtjeva';

  @override
  String get webDiagnosticsMixedContentFailureBody =>
      'Moonfin je otkrio da HTTPS stranica pokušava pozvati HTTP URL poslužitelja. Preglednici blokiraju taj zahtjev prije nego što dođe do vašeg poslužitelja.';

  @override
  String get webDiagnosticsCorsFailureBody =>
      'Moonfin je otkrio kvar zahtjeva na razini preglednika koji obično uzrokuju nedostajuća CORS ili preflight zaglavlja na medijskom poslužitelju.';

  @override
  String webDiagnosticsTargetUrl(String url) {
    return 'Ciljni URL: $url';
  }

  @override
  String webDiagnosticsDetail(String detail) {
    return 'Detalji: $detail';
  }

  @override
  String get webDiagnosticsCurrentRuntimeContext =>
      'Trenutni kontekst izvođenja';

  @override
  String get webDiagnosticsOrigin => 'Izvor';

  @override
  String get webDiagnosticsScheme => 'Shema';

  @override
  String get webDiagnosticsPluginMode => 'Način dodatka';

  @override
  String get webDiagnosticsWebRtcScan => 'WebRTC skeniranje';

  @override
  String get webDiagnosticsForcedServerUrl => 'Prisilni URL poslužitelja';

  @override
  String get webDiagnosticsDefaultServerUrl => 'Zadani URL poslužitelja';

  @override
  String get webDiagnosticsDiscoveryProxyUrl => 'URL proxyja za otkrivanje';

  @override
  String get notConfigured => 'nije konfigurirano';

  @override
  String get webDiagnosticsMixedContent => 'Miješani sadržaj';

  @override
  String get webDiagnosticsMixedContentDetected =>
      'Ova se stranica učitava putem HTTPS-a, ali je jedan ili više konfiguriranih URL-ova HTTP. Preglednici blokiraju HTTPS stranicama pozivanje HTTP API-ja.';

  @override
  String get webDiagnosticsMixedContentFix =>
      'Rješenje: poslužite svoj medijski poslužitelj ili proxy krajnju točku putem HTTPS-a ili učitajte Moonfin putem HTTP-a samo na pouzdanim lokalnim mrežama.';

  @override
  String get webDiagnosticsNoMixedContentDetected =>
      'Iz trenutnih postavki izvođenja nije otkrivena očita konfiguracija miješanog sadržaja.';

  @override
  String get webDiagnosticsCorsChecklist => 'CORS kontrolni popis';

  @override
  String get webDiagnosticsCorsChecklistItem1 =>
      '• Dopustite izvor preglednika u Access-Control-Allow-Origin.';

  @override
  String get webDiagnosticsCorsChecklistItem2 =>
      '• Uključite Authorization, X-Emby-Authorization i X-Emby-Token u Access-Control-Allow-Headers.';

  @override
  String get webDiagnosticsCorsChecklistItem3 =>
      '• Izložite Content-Range i Accept-Ranges za streaming i premotavanje.';

  @override
  String get webDiagnosticsCorsChecklistItem4 =>
      '• Vratite 204 na OPTIONS preflight zahtjeve.';

  @override
  String get webDiagnosticsHeaderSnippetTitle =>
      'Primjer isječka zaglavlja (nginx stil)';

  @override
  String get note => 'Napomena';

  @override
  String get webDiagnosticsNonWebNote =>
      'Ova je dijagnostička ruta namijenjena web verzijama. Ako ovo vidite na drugoj platformi, ove se provjere možda ne primjenjuju.';

  @override
  String get backToServerSelect => 'Natrag na odabir poslužitelja';

  @override
  String get signOutAllUsers => 'Odjavi sve korisnike';

  @override
  String get voiceSearchPermissionPermanentlyDenied =>
      'Dopuštenje za mikrofon trajno je odbijeno. Omogućite ga u postavkama sustava.';

  @override
  String get voiceSearchPermissionRequired =>
      'Za glasovno pretraživanje potrebno je dopuštenje za mikrofon.';

  @override
  String get voiceSearchNoMatch => 'Nismo to uhvatili. Pokušajte ponovno.';

  @override
  String get voiceSearchNoSpeechDetected => 'Govor nije otkriven.';

  @override
  String get voiceSearchMicrophoneError => 'Greška mikrofona.';

  @override
  String get voiceSearchNeedsInternet =>
      'Glasovno pretraživanje zahtijeva internet.';

  @override
  String get voiceSearchServiceBusy =>
      'Glasovna usluga je zauzeta. Pokušajte ponovno.';

  @override
  String get microphonePermissionPermanentlyDenied =>
      'Dopuštenje za mikrofon trajno je odbijeno.';

  @override
  String get microphonePermissionDenied =>
      'Dopuštenje za mikrofon je odbijeno.';

  @override
  String get speechRecognitionUnavailable =>
      'Prepoznavanje govora nije dostupno na ovom uređaju.';

  @override
  String get openIosRoutePicker => 'Otvori iOS odabir izlaza';

  @override
  String get airPlayRoutePickerUnavailable =>
      'AirPlay odabir izlaza nije dostupan na ovom uređaju.';

  @override
  String get videos => 'Videozapisi';

  @override
  String get programs => 'Emisije';

  @override
  String get songs => 'Pjesme';

  @override
  String get photoAlbums => 'Foto albumi';

  @override
  String get photos => 'Fotografije';

  @override
  String get people => 'Osobe';

  @override
  String get recentlyReleasedEpisodes => 'Nedavno objavljene epizode';

  @override
  String get watchAgain => 'Pogledajte ponovno';

  @override
  String get guestAppearances => 'Gostujuće uloge';

  @override
  String get appearancesSeerr => 'Pojavljivanja (Seerr)';

  @override
  String get crewContributionsSeerr => 'Doprinosi ekipe (Seerr)';

  @override
  String get personWebsite => 'Official website';

  @override
  String get watchWithGroup => 'Gledaj s grupom';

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
  String get watchPartyType => 'Tip';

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
  String get disk => 'Disk';

  @override
  String get openInBrowser => 'Otvori u pregledniku';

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
    return '+$count više';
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
  String get achievementsDailyQuests => 'Dnevno';

  @override
  String get achievementsWeeklyQuests => 'Tjedni';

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
  String get achievementsAppearance => 'Izgled';

  @override
  String get achievementsAppearanceSubtitle =>
      'The avatar and title on your profile';

  @override
  String get achievementsAvatars => 'Avatars';

  @override
  String get achievementsTitles => 'Naslovi';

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
  String get achievementsStatsWatched => 'Gledano';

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
  String get achievementsStatUsers => 'Korisnici';

  @override
  String get achievementsStatBadgesUnlocked => 'Badges unlocked';

  @override
  String get achievementsStatScoreEarned => 'Score earned';

  @override
  String get achievementsStatCommonBadge => 'Most common badge';

  @override
  String get achievementsActivity => 'Aktivnost';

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
  String get friendsDecline => 'Pad';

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
  String get chatGroupName => 'Naziv grupe';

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
  String get chatAdmin => 'Administrator';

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
  String get chatLeave => 'Napusti grupu';

  @override
  String get chatLeaveBody =>
      'Leave this group? Someone will have to add you back to rejoin.';

  @override
  String get chatCreate => 'Stvori grupu';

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
      'Ugrađeni preglednik nije dostupan na ovoj platformi.';

  @override
  String get adminRestartServerConfirmation =>
      'Jeste li sigurni da želite ponovno pokrenuti poslužitelj?';

  @override
  String get adminShutdownServerConfirmation =>
      'Jeste li sigurni da želite isključiti poslužitelj? Morat ćete ga ručno ponovno pokrenuti.';

  @override
  String get internal => 'Interno';

  @override
  String get idle => 'Neaktivno';

  @override
  String get os => 'OS';

  @override
  String get adminNoUsersFound => 'Nema pronađenih korisnika';

  @override
  String get adminNoUsersMatchSearch =>
      'Nijedan korisnik ne odgovara pretraživanju';

  @override
  String get adminNoDevicesFound => 'Nema pronađenih uređaja';

  @override
  String get adminNoDevicesMatchCurrentFilters =>
      'Nijedan uređaj ne odgovara trenutnim filtrima';

  @override
  String get remoteAccess => 'Udaljeni pristup';

  @override
  String get localOnly => 'Samo lokalno';

  @override
  String get adminMediaAnalyticsLoadFailed =>
      'Učitavanje medijske analitike nije uspjelo';

  @override
  String get analyticsCombinedAcrossLibraries =>
      'Objedinjena analitika svih medijskih biblioteka.';

  @override
  String get analyticsTopArtists => 'Najbolji izvođači';

  @override
  String get analyticsTopAuthors => 'Najbolji autori';

  @override
  String get analyticsTopContributors => 'Najveći doprinositelji';

  @override
  String analyticsLibrariesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count biblioteka',
      few: '$count biblioteke',
      one: '$count biblioteka',
    );
    return '$_temp0';
  }

  @override
  String get analyticsNoIndexedMediaTotals =>
      'Za ovaj odabir još nisu dostupni ukupni iznosi indeksiranih medija.';

  @override
  String get analyticsLibraryDetails => 'Detalji biblioteke';

  @override
  String get analyticsLibraryBreakdown => 'Raščlamba biblioteke';

  @override
  String get analyticsNoLibrariesAvailable => 'Nema dostupnih biblioteka.';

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
  String get adminServerAdministrationTitle => 'Administracija poslužitelja';

  @override
  String get adminServerPathData => 'Podaci';

  @override
  String get adminServerPathImageCache => 'Predmemorija slika';

  @override
  String get adminServerPathCache => 'Predmemorija';

  @override
  String get adminServerPathLogs => 'Zapisnici';

  @override
  String get adminServerPathMetadata => 'Metapodaci';

  @override
  String get adminServerPathTranscode => 'Transkodiranje';

  @override
  String get adminServerPathWeb => 'Web';

  @override
  String get adminNoServerPathsReturned =>
      'Ovaj poslužitelj nije vratio nijednu putanju.';

  @override
  String adminPercentUsed(int percent) {
    return '$percent% iskorišteno';
  }

  @override
  String get userActivity => 'Aktivnost korisnika';

  @override
  String get systemEvents => 'Događaji sustava';

  @override
  String get needsAttention => 'Zahtijeva pozornost';

  @override
  String get homeVideos => 'Kućni videozapisi';

  @override
  String get mixedContent => 'Miješani sadržaj';

  @override
  String get homeVideosAndPhotos => 'Kućni videozapisi i fotografije';

  @override
  String get mixedMoviesAndShows => 'Miješani filmovi i serije';

  @override
  String get dolbyVision => 'Dolby Vision';

  @override
  String get noRecordingsFound => 'Nema pronađenih snimki';

  @override
  String noImagePagesFoundInArchive(String extension) {
    return 'U .$extension arhivi nisu pronađene stranice sa slikama.';
  }

  @override
  String embeddedRendererFailed(int code, String description) {
    return 'Ugrađeni prikazivač nije uspio ($code): $description';
  }

  @override
  String epubRendererFailed(int code, String description) {
    return 'EPUB prikazivač nije uspio ($code): $description';
  }

  @override
  String missingLocalFileForReader(String uri) {
    return 'Nedostaje lokalna datoteka za čitač: $uri';
  }

  @override
  String httpStatusWhileOpeningBookData(int status, String uri) {
    return 'HTTP $status pri otvaranju podataka knjige s $uri';
  }

  @override
  String get noReadableBookEndpointAvailable =>
      'Nema dostupne krajnje točke za čitanje knjige';

  @override
  String unsupportedComicArchiveFormat(String extension) {
    return 'Nepodržani format arhive stripa: .$extension';
  }

  @override
  String get cbrExtractionPluginUnavailable =>
      'Dodatak za izdvajanje CBR-a nije dostupan na ovoj platformi.';

  @override
  String get failedToExtractCbrArchive =>
      'Izdvajanje .cbr arhive nije uspjelo.';

  @override
  String get cb7ExtractionUnavailable =>
      'Izdvajanje CB7-a nije dostupno na ovoj platformi.';

  @override
  String get cb7ExtractionPluginUnavailable =>
      'Dodatak za izdvajanje CB7-a nije dostupan na ovoj platformi.';

  @override
  String get autoHdrSwitching => 'Automatsko prebacivanje na HDR';

  @override
  String get autoHdrSwitchingDescription =>
      'Automatski omogući HDR za reprodukciju HDR videa i vrati način prikaza pri izlasku.';

  @override
  String get whenFullscreen => 'U cijelom zaslonu';

  @override
  String get changeArtwork => 'Promijeni grafiku';

  @override
  String get missing => 'Nedostaje';

  @override
  String get clearAllArtworkButton => 'Očistiti svu grafiku?';

  @override
  String get clearAllArtworkWarning =>
      'Jeste li sigurni da želite očistiti svu preuzetu grafiku?';

  @override
  String get confirmClear => 'Potvrdi čišćenje';

  @override
  String confirmClearMessage(String itemType) {
    return 'Jeste li sigurni da želite očistiti ovo: $itemType?';
  }

  @override
  String get uploadButton => 'Prenijeti?';

  @override
  String get resolutionLabel => 'Razlučivost: ';

  @override
  String get onlyShowInterfaceLanguage =>
      'Prikaži samo grafiku na jeziku sučelja';

  @override
  String get confirmClearAll => 'Potvrdi čišćenje svega';

  @override
  String get imageUploadSuccess => 'Slika je uspješno prenesena!';

  @override
  String imageUploadFailed(String error) {
    return 'Prijenos slike nije uspio: $error';
  }

  @override
  String imageDownloadFailed(String error) {
    return 'Postavljanje slike nije uspjelo: $error';
  }

  @override
  String imageDeleteFailed(String error) {
    return 'Brisanje slike nije uspjelo: $error';
  }

  @override
  String clearAllArtworkFailed(String error) {
    return 'Čišćenje sve grafike nije uspjelo: $error';
  }

  @override
  String get yes => 'Da';

  @override
  String get posterCategory => 'Plakat';

  @override
  String get backdropsCategory => 'Pozadinske slike';

  @override
  String get bannerCategory => 'Banner';

  @override
  String get logoCategory => 'Logotip';

  @override
  String get thumbnailCategory => 'Minijatura';

  @override
  String get artCategory => 'Grafika';

  @override
  String get discArtCategory => 'Grafika diska';

  @override
  String get screenshotCategory => 'Snimka zaslona';

  @override
  String get boxCoverCategory => 'Prednja strana kutije';

  @override
  String get boxRearCoverCategory => 'Stražnja strana kutije';

  @override
  String get menuArtCategory => 'Grafika izbornika';

  @override
  String get confirmItemPoster => 'plakat';

  @override
  String get confirmItemBackdrop => 'pozadinska slika';

  @override
  String get confirmItemBanner => 'banner';

  @override
  String get confirmItemLogo => 'logotip';

  @override
  String get confirmItemThumbnail => 'minijatura';

  @override
  String get confirmItemArt => 'grafika';

  @override
  String get confirmItemDiscArt => 'grafika diska';

  @override
  String get confirmItemScreenshot => 'snimka zaslona';

  @override
  String get confirmItemBoxCover => 'prednja strana kutije';

  @override
  String get confirmItemBoxRearCover => 'stražnja strana kutije';

  @override
  String get confirmItemMenuArt => 'grafika izbornika';

  @override
  String get resolutionAll => 'Sve';

  @override
  String get resolutionHigh => 'Visoka (1080p+)';

  @override
  String get resolutionMedium => 'Srednja (720p)';

  @override
  String get resolutionLow => 'Niska (<720p)';

  @override
  String get sources => 'Izvori';

  @override
  String get audiobookChapters => 'Poglavlja';

  @override
  String get audiobookBookmarks => 'Oznake';

  @override
  String get audiobookNotes => 'Bilješke';

  @override
  String get audiobookQueue => 'Red';

  @override
  String get audiobookTimeline => 'Vremenska crta';

  @override
  String get audiobookTimelineEmpty => 'Vremenska crta je prazna';

  @override
  String get audiobookFocusedTimeline => 'Fokusirana vremenska crta';

  @override
  String get audiobookFullTimeline => 'Full Timeline';

  @override
  String get audiobookExportBookmarks => 'Izvezi oznake';

  @override
  String get audiobookExportNotes => 'Izvezi bilješke';

  @override
  String get audiobookExportAll => 'Izvezi sve';

  @override
  String audiobookExportSuccess(String path) {
    return 'Izvezeno u $path';
  }

  @override
  String audiobookExportFailed(String error) {
    return 'Izvoz nije uspio: $error';
  }

  @override
  String get audiobookLyrics => 'Tekst';

  @override
  String get audiobookAddBookmark => 'Dodaj oznaku';

  @override
  String get audiobookAddNote => 'Dodaj bilješku';

  @override
  String get audiobookEditNote => 'Uredi bilješku';

  @override
  String get audiobookNoteHint => 'Napišite bilješku za ovaj trenutak';

  @override
  String get audiobookSleepTimer => 'Mjerač vremena za spavanje';

  @override
  String get audiobookSleepOff => 'Isključeno';

  @override
  String get audiobookSleepEndOfChapter => 'Kraj poglavlja';

  @override
  String get audiobookSleepCustom => 'Prilagođeno';

  @override
  String audiobookSleepRemaining(String remaining) {
    return 'još $remaining';
  }

  @override
  String audiobookSleepMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count min',
      one: '1 min',
    );
    return '$_temp0';
  }

  @override
  String get audiobookPlaybackSpeed => 'Brzina reprodukcije';

  @override
  String get audiobookRemainingTime => 'Preostalo';

  @override
  String get audiobookElapsedTime => 'Proteklo';

  @override
  String audiobookSkipBackSeconds(int seconds) {
    return 'Natrag $seconds s';
  }

  @override
  String audiobookSkipForwardSeconds(int seconds) {
    return 'Naprijed $seconds s';
  }

  @override
  String get audiobookPreviousChapter => 'Prethodno poglavlje';

  @override
  String get audiobookNextChapter => 'Sljedeće poglavlje';

  @override
  String audiobookChapterIndicator(int current, int total) {
    return 'Poglavlje $current od $total';
  }

  @override
  String get audiobookNoChapters => 'Nema poglavlja';

  @override
  String get audiobookNoBookmarks => 'Još nema oznaka';

  @override
  String get audiobookNoNotes => 'Još nema bilježaka';

  @override
  String audiobookBookmarkAdded(String position) {
    return 'Oznaka dodana na $position';
  }

  @override
  String get audiobookSpeedReset => 'Vrati na 1.0x';

  @override
  String audiobookSpeedCustomLabel(String value) {
    return '${value}x';
  }

  @override
  String get audiobookSave => 'Spremi';

  @override
  String get audiobookCancel => 'Odustani';

  @override
  String get audiobookDelete => 'Izbriši';

  @override
  String get subtitlePreferencesDescription =>
      'Promijenite načine titlova, zadane jezike, izgled i opcije prikaza.';

  @override
  String get subtitleRendering => 'Prikaz titlova';

  @override
  String get displayOptions => 'Opcije prikaza';

  @override
  String get releaseDateAscending => 'Datum izlaska (uzlazno)';

  @override
  String get releaseDateDescending => 'Datum izlaska (silazno)';

  @override
  String get groupContributions => 'Grupiranje doprinosa';

  @override
  String get groupMultipleRoles => 'Grupiraj više uloga';

  @override
  String get libraryWriteAccessWarningTitle =>
      'Upozorenje o pristupu za pisanje u biblioteku';

  @override
  String get libraryWriteAccessHowToFix => 'Kako to riješiti:';

  @override
  String get libraryWriteAccessFixSteps =>
      '1. Dodijelite dopuštenja za pisanje korisniku Jellyfin usluge (npr. jellyfin ili Docker PUID/PGID) za mape vaše medijske biblioteke na poslužitelju.\n\n2. Ili idite na Jellyfin nadzornu ploču -> Biblioteke, uredite ovu biblioteku i onemogućite „Spremi grafiku u medijske mape” kako bi se grafika pohranila u Jellyfinovu internu bazu podataka.';

  @override
  String get dismiss => 'Odbaci';

  @override
  String libraryWriteAccessProactiveBody(
    String libraryName,
    String failedPath,
  ) {
    return 'Vaša biblioteka „$libraryName” konfigurirana je za spremanje grafike izravno u medijske mape (uključena je opcija „Spremi grafiku u medijske mape”). Međutim, Jellyfin je testirao pristup za pisanje i nema dopuštenje za pisanje datoteka u ovaj direktorij:\n\n$failedPath';
  }

  @override
  String get libraryWriteAccessReactiveBody =>
      'Čini se da Jellyfin nije uspio ažurirati grafiku. Vaša je biblioteka konfigurirana za spremanje grafike izravno u medijske mape (uključena je opcija „Spremi grafiku u medijske mape”). Ova se greška obično javlja kada proces Jellyfin poslužitelja nema dopuštenje za pisanje datoteka u vaše medijske direktorije.';

  @override
  String get replay => 'Ponovi';

  @override
  String get fileInformation => 'Podaci o datoteci';

  @override
  String fileSizeFormat(Object size, Object format) {
    return 'Veličina: $size  •  Format: $format';
  }

  @override
  String dateCreatedFormat(Object date) {
    return 'Date Added: $date';
  }

  @override
  String showAllAudioTracks(int count) {
    return 'Prikaži sve audiozapise ($count)';
  }

  @override
  String showAllSubtitleTracks(int count) {
    return 'Prikaži sve titlove ($count)';
  }

  @override
  String get checkingDirectPlay =>
      'Provjera mogućnosti izravne reprodukcije...';

  @override
  String get directPlayCapabilityLabel => 'Mogućnost izravne reprodukcije: ';

  @override
  String get forced => 'Prisilni';

  @override
  String get transcodeContainerNotSupported =>
      'Reproduktor ne podržava format kontejnera.';

  @override
  String get transcodeVideoCodecNotSupported => 'Video kodek nije podržan.';

  @override
  String get transcodeAudioCodecNotSupported => 'Audiokodek nije podržan.';

  @override
  String get transcodeSubtitleCodecNotSupported =>
      'Format titlova nije podržan (zahtijeva utiskivanje).';

  @override
  String get transcodeAudioProfileNotSupported => 'Audioprofil nije podržan.';

  @override
  String get transcodeVideoProfileNotSupported => 'Videoprofil nije podržan.';

  @override
  String get transcodeVideoLevelNotSupported => 'Video razina nije podržana.';

  @override
  String get transcodeVideoResolutionNotSupported =>
      'Ovaj uređaj ne podržava razlučivost videa.';

  @override
  String get transcodeVideoBitDepthNotSupported =>
      'Dubina boje videa nije podržana.';

  @override
  String get transcodeVideoFramerateNotSupported =>
      'Brzina kadrova videa nije podržana.';

  @override
  String get transcodeContainerBitrateExceedsLimit =>
      'Brzina prijenosa datoteke premašuje ograničenje streaminga reproduktora.';

  @override
  String get transcodeVideoBitrateExceedsLimit =>
      'Brzina prijenosa videa premašuje ograničenje streaminga.';

  @override
  String get transcodeAudioBitrateExceedsLimit =>
      'Brzina prijenosa zvuka premašuje ograničenje streaminga.';

  @override
  String get transcodeAudioChannelsNotSupported =>
      'Broj audiokanala nije podržan.';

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
  String get sortAlphabetical => 'Abecedno';

  @override
  String get sortReleaseAscending => 'Redoslijed izlaska (uzlazno)';

  @override
  String get sortReleaseDescending => 'Redoslijed izlaska (silazno)';

  @override
  String get sortCustomDragDrop => 'Prilagođeno (povuci i ispusti)';

  @override
  String sortCurrent(String option) {
    return 'Sort: $option';
  }

  @override
  String get playlistSortOptions => 'Opcije sortiranja popisa za reprodukciju';

  @override
  String playlistSortPill(String sort) {
    return 'Sort: $sort';
  }

  @override
  String playlistFilterPill(String filter) {
    return 'Filter: $filter';
  }

  @override
  String get resetSort => 'Poništi sortiranje';

  @override
  String rewatchSeasonEpisode(int season, int episode) {
    return 'Ponovno pogledaj S$season:E$episode';
  }

  @override
  String get rewatchPlaylist => 'Ponovno pogledaj popis za reprodukciju';

  @override
  String get noSubtitlesFound => 'Nisu pronađeni titlovi.';

  @override
  String get adminControls => 'Administratorske kontrole';

  @override
  String get impellerRendering => 'Mehanizam prikaza (Impeller)';

  @override
  String get impellerRenderingSubtitle =>
      'Impeller je Flutterov moderni GPU prikazivač za glađe animacije i manje zastajkivanja. Na nekim TV uređajima i starijim GPU-ovima može uzrokovati smetnje ili crni video; isključite ga ako to primijetite. Automatski odabire najbolju postavku za vaš uređaj. Ponovno pokrenite Moonfin za primjenu.';

  @override
  String get impellerAuto => 'Automatski';

  @override
  String get impellerOn => 'Uključeno';

  @override
  String get impellerOff => 'Isključeno';

  @override
  String get impellerRestartTitle => 'Potrebno je ponovno pokretanje';

  @override
  String get impellerRestartMessage =>
      'Moonfin se mora ponovno pokrenuti za promjenu mehanizma prikaza. Zatvorite aplikaciju sada, a zatim je ponovno otvorite za primjenu.';

  @override
  String get impellerCloseNow => 'Zatvori aplikaciju sada';

  @override
  String get adminRefreshLibrary => 'Osvježi biblioteku';

  @override
  String get adminRefreshAllLibraries => 'Osvježi sve biblioteke';

  @override
  String get adminRepoSortDateOldest => 'Datum dodavanja (najstarije prvo)';

  @override
  String get adminRepoSortDateNewest => 'Datum dodavanja (najnovije prvo)';

  @override
  String get adminRepoSortNameAsc => 'Abecedno (A – Ž)';

  @override
  String get adminRepoSortNameDesc => 'Abecedno (Ž – A)';

  @override
  String adminAnalyticsLoadingProgress(int percentage) {
    return 'Učitavanje analitike poslužitelja... $percentage%';
  }

  @override
  String get adminLibChapterImageResolutionMatchSource => 'Kao izvor';

  @override
  String get imdbTop250Movies => 'IMDb Top 250 filmova';

  @override
  String get imdbTop250TvShows => 'IMDb Top 250 TV serija';

  @override
  String get imdbMostPopularMovies => 'IMDb najpopularniji filmovi';

  @override
  String get imdbMostPopularTvShows => 'IMDb najpopularnije TV serije';

  @override
  String get imdbLowestRatedMovies => 'IMDb najlošije ocijenjeni filmovi';

  @override
  String get imdbTopEnglishMovies =>
      'IMDb najbolje ocijenjeni engleski filmovi';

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
  String get playlistTypeVideo => 'Video';

  @override
  String get playlistTypeMusicVideo => 'Music Video';

  @override
  String get playlistTypeAudio => 'Audio (Music)';

  @override
  String get playlistTypeAudiobook => 'Audioknjiga';

  @override
  String get playlistTypeBook => 'Knjiga';

  @override
  String get playlistTypePhoto => 'Photo';

  @override
  String get playlistTypeMixed => 'Mixed';

  @override
  String get videoPlaylistsSection => 'Video Playlists';

  @override
  String get musicVideoPlaylistsSection => 'Music Video Playlists';

  @override
  String get audioPlaylistsSection => 'Audiopopisi za reprodukciju';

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
  String get filterTrailers => 'Najave';

  @override
  String get filterExtras => 'Dodaci';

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
  String get seerrOriginalLanguage => 'Izvorni jezik';

  @override
  String get seerrRuntime => 'Trajanje';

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
  String get setupStyleClassic => 'Klasični';

  @override
  String get setupStyleModern => 'Moderni';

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
  String get setupStylePremiere => 'Premijera';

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
  String get autoDownloadKeepAll => 'Sve';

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
  String get autoDownloadDeleteNever => 'Nikada';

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
  String get downloadNotificationRunning => 'Preuzimanje';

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
  String get animationSpeedMedium => 'srednje';

  @override
  String get animationSpeedFast => 'Fast';

  @override
  String get animationSpeedOff => 'Isključeno';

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
  String get bottomNavbarTabsAutomatic => 'Automatski';

  @override
  String get bottomNavbarTabsPinned => 'Pinned';

  @override
  String get bottomNavbarTabsAvailable => 'na raspolaganju';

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
  String get integrations => 'Integracije';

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
  String get settingsAdvancedSection => 'Napredno';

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
  String get playlistSortReleaseDate => 'Datum izlaska';

  @override
  String get playlistSortCriticRating => 'Critic Rating';

  @override
  String get playlistSortRuntime => 'Trajanje';

  @override
  String get playlistSortLastPlayed => 'Zadnje igrano';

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
  String get librarySortAlbum => 'Album';

  @override
  String get librarySortArtist => 'Artist';

  @override
  String get librarySortTrackNumber => 'Track Number';

  @override
  String get librarySortGenre => 'Žanr';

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
  String get detailsBackdropFit => 'Fit';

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
  String get recordPromptNow => 'Sada';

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
  String get siloApproveSignInApprove => 'Odobriti';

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
  String get calendarSettingsView => 'Pogled';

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
  String get calendarSettingsSpecials => 'Posebne ponude';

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
  String get calendarSettingsColorByType => 'Tip';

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
  String get calendarSettingsActions => 'Radnje';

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
  String get afterHoursPlay => 'Reproduciraj';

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
  String get afterHoursStart => 'Početak';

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
  String get afterHoursCastStatic => 'Statični';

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
  String get topNavbarStyleClassic => 'Klasični';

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
  String get sidebarStyleClassic => 'Klasični';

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
  String get sharedKeep => 'Zadržati';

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
  String get originalTitleModeOff => 'Isključeno';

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
  String get readerThemeOriginal => 'Izvornik';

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
  String get readerFontMono => 'Mono';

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
  String get readerFontBook => 'Knjiga';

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
