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
  String get animeMarkerMixed => 'Mješovito';

  @override
  String get animeMarkerAnimeCanon => 'Anime kanon';

  @override
  String get animeMarkerMangaCanon => 'Manga kanon';

  @override
  String get animeMarkerSubbed => 'Titlovano';

  @override
  String get animeMarkerDubbed => 'Sinkronizirano';

  @override
  String get animeMarkerSubbedAndDubbed => 'Titlovano/sinkronizirano';

  @override
  String get animeMarkerSubbedShort => 'Titl';

  @override
  String get animeMarkerDubbedShort => 'Sink';

  @override
  String get animeMarkerSubbedAndDubbedShort => 'Titl/Sink';

  @override
  String get animeMarkerPending => 'Na čekanju';

  @override
  String get animeMarkerRecap => 'Sažetak';

  @override
  String get interfaceLanguage => 'Jezik sučelja';

  @override
  String get systemLanguageDefault => 'Zadano sustavom';

  @override
  String get signIn => 'Prijavite se';

  @override
  String get signingIn => 'Prijava u tijeku...';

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
      'Ili skenirajte ovaj kôd telefonom prijavljenim na vaš poslužitelj';

  @override
  String get quickConnectTapOrScanHint =>
      'Dodirnite za odobrenje u pregledniku ili ga skenirajte drugim uređajem';

  @override
  String get timesUpTitle => 'Vrijeme je isteklo';

  @override
  String get timesUpMessage => 'Ovaj račun trenutačno nije dostupan.';

  @override
  String timesUpMessageNamed(String name) {
    return 'Račun korisnika $name trenutačno nije dostupan.';
  }

  @override
  String timesUpBackIn(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Povratak za $minutes minuta',
      few: 'Povratak za $minutes minute',
      one: 'Povratak za $minutes minutu',
    );
    return '$_temp0';
  }

  @override
  String timesUpResumesToday(String time) {
    return 'Ponovno ga možete upotrebljavati danas u $time.';
  }

  @override
  String timesUpResumesTomorrow(String time) {
    return 'Ponovno ga možete upotrebljavati sutra u $time.';
  }

  @override
  String timesUpResumesOn(String day, String time) {
    return 'Ponovno ga možete upotrebljavati $day u $time.';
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
      'Prijava ovim računom trenutačno nije moguća. Račun je možda izvan dopuštenog vremena pristupa, zaključan ili onemogućen. Pokušajte ponovno kasnije ili se obratite administratoru.';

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
  String get signedInOnThisDevice => 'Prijavljeno na ovom uređaju';

  @override
  String get pinRequired => 'Potreban PIN';

  @override
  String get passwordRequired => 'Potrebna lozinka';

  @override
  String continueAsUser(String name) {
    return 'Nastavite kao $name';
  }

  @override
  String switchToUser(String name) {
    return 'Prebacite se na profil $name';
  }

  @override
  String signedInAsOnServer(String user, String server) {
    return 'Prijavljeni ste kao $user na poslužitelju $server';
  }

  @override
  String get accountActive => 'Aktivan';

  @override
  String get profilePictureChange => 'Promijenite sliku';

  @override
  String get profilePictureRemove => 'Uklonite sliku';

  @override
  String get profilePictureEditHint => 'Promijenite sliku profila';

  @override
  String profilePictureUnsupported(String server) {
    return 'Ovu sliku nije moguće upotrijebiti kao sliku profila na poslužitelju $server';
  }

  @override
  String get profilePictureFailed => 'Nije moguće ažurirati profilnu sliku';

  @override
  String get avatarPickerTitle => 'Odaberite avatar';

  @override
  String get avatarPickerSubtitle =>
      'Ovo će postati vaša slika profila na ovom poslužitelju.';

  @override
  String get avatarPickerPeople => 'Osobe';

  @override
  String get avatarPickerAnimals => 'Životinje';

  @override
  String get avatarPickerUse => 'Upotrijebite ovaj avatar';

  @override
  String get avatarPickerUpdated => 'Profilna slika je ažurirana';

  @override
  String get avatarPickerUploadPhoto => 'Prenesite fotografiju';

  @override
  String get avatarPickerNow => 'Sada';

  @override
  String get avatarPickerNew => 'Novo';

  @override
  String get avatarPickerYourPicture => 'Vaša trenutačna slika';

  @override
  String get avatarPickerKeepCurrent => 'Zadržite trenutačnu sliku';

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
    return 'Upotrebljava se za glazbu, knjige i popise za reprodukciju dok je uključen raspored teme $themeName';
  }

  @override
  String get detailScreenStyleMoonfin => 'Klasični';

  @override
  String get detailScreenStyleModern => 'Moderni';

  @override
  String get detailScreenStyleSpotlight => 'Spotlight';

  @override
  String get spotlightMoreActions => 'Više radnji';

  @override
  String get spotlightCastCrewStudios => 'Glumačka postava, ekipa i studiji';

  @override
  String get spotlightChaptersExtras => 'Poglavlja i dodaci';

  @override
  String get spotlightFileDetails => 'Detalji datoteke';

  @override
  String get spotlightSimilarRecommendations => 'Slično i preporuke';

  @override
  String get spotlightSeasonsEpisodes => 'Sezone i epizode';

  @override
  String get spotlightMoreEpisodes => 'Više epizoda';

  @override
  String get spotlightFilmography => 'Filmografija';

  @override
  String get spotlightCollectionsCard => 'Zbirke';

  @override
  String get spotlightPlaylistOrder => 'Redoslijed popisa za reprodukciju';

  @override
  String get spotlightMoviesAndShows => 'Filmovi i serije';

  @override
  String get spotlightSimilarSeerr => 'Slično (Seerr)';

  @override
  String get spotlightRecommendationsSeerr => 'Preporuke (Seerr)';

  @override
  String spotlightPeopleCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count osoba',
      few: '$count osobe',
      one: '$count osoba',
    );
    return '$_temp0';
  }

  @override
  String spotlightFactsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count činjenica',
      few: '$count činjenice',
      one: '$count činjenica',
    );
    return '$_temp0';
  }

  @override
  String spotlightTagsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count oznaka',
      few: '$count oznake',
      one: '$count oznaka',
    );
    return '$_temp0';
  }

  @override
  String spotlightStudiosCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count studija',
      few: '$count studija',
      one: '$count studio',
    );
    return '$_temp0';
  }

  @override
  String spotlightChaptersCount(int count) {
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
  String spotlightExtrasCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dodataka',
      few: '$count dodatka',
      one: '$count dodatak',
    );
    return '$_temp0';
  }

  @override
  String spotlightSeasonsCount(int count) {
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
  String spotlightEpisodesCount(int count) {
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
  String spotlightMoviesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count filmova',
      few: '$count filma',
      one: '$count film',
    );
    return '$_temp0';
  }

  @override
  String spotlightShowsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count serija',
      few: '$count serije',
      one: '$count serija',
    );
    return '$_temp0';
  }

  @override
  String spotlightTracksCount(int count) {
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
  String spotlightItemsCount(int count) {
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
  String spotlightAlbumsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count albuma',
      few: '$count albuma',
      one: '$count album',
    );
    return '$_temp0';
  }

  @override
  String spotlightCollectionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count zbirki',
      few: '$count zbirke',
      one: '$count zbirka',
    );
    return '$_temp0';
  }

  @override
  String spotlightTitlesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count naslova',
      few: '$count naslova',
      one: '$count naslov',
    );
    return '$_temp0';
  }

  @override
  String get detailScreenStyleNouveau => 'Nouveau';

  @override
  String get detailScreenStyleMinimalist => 'Minimalistički';

  @override
  String get detailScreenStyleStage => 'Pozornica';

  @override
  String get detailScreenStylePremiere => 'Premijera';

  @override
  String get detailScreenStyleQuickLook => 'Brzi pregled';

  @override
  String get detailScreenStyleFrost => 'Mraz';

  @override
  String get detailScreenStyleMarquee => 'Marquee';

  @override
  String get quickLookOpenFullPage => 'Otvorite cijelu stranicu';

  @override
  String get quickLookBackToClose => 'Natrag za zatvaranje';

  @override
  String quickLookSeasonPlayed(int played, int total) {
    return '$played od $total';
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
  String get detailShowFullDate => 'Prikaz punog datuma';

  @override
  String get detailShowFullDateSubtitle =>
      'Prikazuje puni datum izlaska ili emitiranja umjesto samo godine na stranicama s pojedinostima';

  @override
  String get recommendationSystem => 'Sustav preporuka';

  @override
  String get recommendationSystemSubtitle =>
      'Koristite algoritam lokalne biblioteke Moonfin Recommends ili mrežne TMDb metrike sličnosti. Napomena: mrežne preporuke zahtijevaju Seerr integraciju.';

  @override
  String get recommendationSystemMoonfin => 'Moonfin Recommends';

  @override
  String get recommendationSystemJellyfin => 'Preporuke poslužitelja';

  @override
  String get recommendationSystemTmdb => 'TMDb sličnost';

  @override
  String get recommendationSystemHybrid => 'Hibridno';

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
  String get appIcon => 'Ikona aplikacije';

  @override
  String get appIconClassic => 'Klasični';

  @override
  String get appIconDeepSea => 'Duboko more';

  @override
  String get appIconPearl => 'Biser';

  @override
  String get appIconAurora => 'Aurora';

  @override
  String get appIconDusk => 'Sumrak';

  @override
  String get appIconEmber => 'Žeravica';

  @override
  String get appIconLagoon => 'Laguna';

  @override
  String get appIconGilded => 'Pozlata';

  @override
  String get appIconNeon => 'Neon';

  @override
  String get appIconGraphite => 'Grafit';

  @override
  String get appIconBlossom => 'Cvijet';

  @override
  String get appIconStarlight => 'Zvjezdana svjetlost';

  @override
  String get appIconAndroidCloses =>
      'Moonfin će se zatvoriti radi promjene ikone. Ponovno ga otvorite s nove ikone.';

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
      'Nadjačajte otkriveni raspored ako je uređaj pogrešno prepoznat. Ponovno pokrenite Moonfin kako bi promjene stupile na snagu.';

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
  String get oledMode => 'OLED način';

  @override
  String get oledModeSubtitle =>
      'Produbljuje crne tonove i obogaćuje vizualni prikaz. Najbolje na OLED zaslonima.';

  @override
  String get oledModeSubtle => 'Suptilno';

  @override
  String get oledModeVivid => 'Živopisno';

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
      'Način Automatski procjenjuje ovaj uređaj i smanjuje opterećenje na uređajima s manje memorije, čime se u memoriji čuva manje slika, a najave ostaju statične slike. U potpunosti stupa na snagu pri sljedećem pokretanju.';

  @override
  String get performanceModeAuto => 'Automatski';

  @override
  String get performanceModeStandard => 'Standardno';

  @override
  String get performanceModeReduced => 'Smanjena';

  @override
  String get rendererMode => 'Renderer';

  @override
  String get rendererModeSubtitle =>
      'Način Automatski upotrebljava renderer Impeller na uređajima čija ga grafika glatko pokreće, a Skia na svim ostalima. Odaberite opciju Skia ako animacije ili videozapis ne izgledaju ispravno. Stupa na snagu pri sljedećem pokretanju.';

  @override
  String get rendererModeAuto => 'Automatski';

  @override
  String get rendererModeSkia => 'Skia';

  @override
  String get trailerPreviewHeldBack =>
      'Isključeno jer su performanse na ovom uređaju postavljene na Smanjeno';

  @override
  String get settingsAppearanceThemeSubtitle =>
      'Prebacite se između Moonfin i Neon Pulse bez ponovnog pokretanja aplikacije';

  @override
  String get customThemeTitle => 'Prilagođena tema';

  @override
  String get customThemeSubtitle =>
      'Prilagođene teme mijenjaju vizualne elemente u cijelom Moonfinu. Odaberite jednu od ovih opcija koja odgovara vašem stilu.';

  @override
  String get keyboardStyle => 'Stil tipkovnice';

  @override
  String get keyboardStyleDescription =>
      'Izvorna koristi tipkovnicu vašeg TV-a. Klasična je prvobitna tipkovnica aplikacije Moonfin. Staklena je matirana ploča s većim tipkama. Usidrena ispunjava donji dio zaslona i prikazuje ono što upisujete iznad tipki.';

  @override
  String get keyboardStyleNative => 'Izvorna';

  @override
  String get keyboardStyleClassic => 'Klasični';

  @override
  String get keyboardStyleGlass => 'Staklo';

  @override
  String get keyboardStyleDocked => 'Usidrena';

  @override
  String get keyboardSpace => 'razmak';

  @override
  String get keyboardHoldForAccents => 'držite za dodatna slova';

  @override
  String get keyboardClose => 'zatvorite';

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
  String get signInWithPlex => 'Prijavite se uz Plex';

  @override
  String get plexLinkInstructions =>
      'Posjetite plex.tv/link na bilo kojem uređaju i unesite ovaj kôd';

  @override
  String get plexOpenLink => 'Otvorite plex.tv/link';

  @override
  String get plexWaitingForApproval => 'Čeka se da odobrite kôd...';

  @override
  String get plexSignInWithPassword => 'Prijavite se lozinkom';

  @override
  String get plexVerificationCode => 'Kôd za potvrdu';

  @override
  String get plexNoServers => 'Na ovom računu nisu pronađeni Plex poslužitelji';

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
  String get gameOrientation => 'Orijentacija igre';

  @override
  String get gameOrientationSubtitle =>
      'Orijentacija zaslona tijekom igranja igara';

  @override
  String get landscape => 'Vodoravno';

  @override
  String get portrait => 'Okomito';

  @override
  String get gameEmulatorSettings => 'Postavke emulatora';

  @override
  String get gameNoCoreOptions => 'Ova jezgra nema podesivih opcija.';

  @override
  String get gameHoldToOpenMenu => 'Držite za otvaranje izbornika';

  @override
  String get gameKeepPlaying => 'Nastavite igrati';

  @override
  String get gameSaveAndExit => 'Spremite i izađite';

  @override
  String get gameExitGame => 'Izađite iz igre';

  @override
  String get gameSavingBeforeExit => 'Spremanje…';

  @override
  String get gameSaveFailedStillPlaying =>
      'Spremanje stanja nije uspjelo. Igra se nastavlja.';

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
  String get seriesStatusUnreleased => 'Neobjavljeno';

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
  String get uiScaleGrandparents => 'Za bake i djedove';

  @override
  String get uiScaleGreatGrandparents => 'Pradjedovi i prabake';

  @override
  String get scrollDirection => 'Smjer pomicanja';

  @override
  String get scrollDirectionVertical => 'Okomito';

  @override
  String get scrollDirectionHorizontal => 'Vodoravno';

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
  String get scrollToTop => 'Pomaknite se na vrh';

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
  String get latestComics => 'Najnoviji stripovi';

  @override
  String get comics => 'Stripovi';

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
  String get bookFormatComic => 'Strip';

  @override
  String get noBooksFound => 'Nema pronađenih knjiga za ovog autora.';

  @override
  String get noBooksFoundDescription =>
      'Ova medijateka još ne sadrži knjige, audioknjige ni stripove.';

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
  String get additionalParts => 'Dodatni dijelovi';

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
  String get queuedDownload => 'U redu čekanja';

  @override
  String queuedMoreCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Još $count stavki na čekanju',
      few: 'Još $count stavke na čekanju',
      one: 'Još $count stavka na čekanju',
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
  String get goToAlbumOrArtist => 'Otvorite album ili izvođača';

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
    return 'Brisanje nije uspjelo uz sljedeću pogrešku: $error';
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
  String get noOtherAudioTracks => 'Nema drugih zvučnih zapisa';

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
  String get fetchingSubtitles => 'Dohvaćanje titlova';

  @override
  String get downloadingSubtitle => 'Preuzimanje titla…';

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
  String get downloadQualityHigh => 'visoko';

  @override
  String get downloadQualityMedium => 'srednje';

  @override
  String get downloadQualityLow => 'Niska';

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
  String get downloadScopeTitle => 'Što preuzeti';

  @override
  String get downloadAllEpisodes => 'Sve epizode';

  @override
  String get downloadUnwatchedEpisodes => 'Sve nepogledane epizode';

  @override
  String get downloadAllMovies => 'Svi filmovi';

  @override
  String get downloadUnwatchedMovies => 'Svi nepogledani filmovi';

  @override
  String get downloadAllItems => 'Sve stavke';

  @override
  String get downloadUnwatchedItems => 'Sve nepogledane stavke';

  @override
  String get downloadScopeLoading => 'Učitavanje stavki...';

  @override
  String get downloadScopeLoadFailed =>
      'Nije moguće učitati stavke za preuzimanje';

  @override
  String downloadEstimateTotal(String size) {
    return 'Ukupno ~$size';
  }

  @override
  String downloadBytesOfTotal(String received, String total) {
    return '$received od $total';
  }

  @override
  String downloadSpeed(String speed) {
    return '$speed/s';
  }

  @override
  String downloadSizeTotal(String size) {
    return 'Ukupno $size';
  }

  @override
  String downloadEstimateUnknownCount(int count) {
    return 'nepoznato: $count';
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
  String get starring => 'GLUME';

  @override
  String get directors => 'REDATELJI';

  @override
  String get writer => 'SCENARIST';

  @override
  String get writers => 'SCENARISTI';

  @override
  String get episodeDirector => 'Redatelj epizode';

  @override
  String episodeDirectorWithRole(String role) {
    return '$role (redatelj epizode)';
  }

  @override
  String get episodeWriter => 'Scenarist epizode';

  @override
  String episodeWriterWithRole(String role) {
    return '$role (scenarist epizode)';
  }

  @override
  String get guestStar => 'Gostujuća uloga';

  @override
  String guestStarWithRole(String role) {
    return '$role (gostujuća uloga)';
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
  String get shuffleAll => 'Nasumično sve';

  @override
  String get shuffleAllMusic => 'Nasumično pusti svu glazbu';

  @override
  String get carSignInPrompt => 'Prijavite se u Moonfin na telefonu';

  @override
  String get carServerUnreachable => 'Poslužitelj nije dostupan';

  @override
  String get carListenNow => 'Slušajte odmah';

  @override
  String get carRecentlyPlayed => 'Nedavno reproducirano';

  @override
  String get carInstantMix => 'Brzi miks';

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
  String get aiTranslated => 'AI prijevod';

  @override
  String get machineTranslated => 'Strojno prevedeno';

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
  String get playerQueue => 'Red za reprodukciju';

  @override
  String get playerPreviousQueueItem =>
      'Prethodna stavka u redu za reprodukciju';

  @override
  String get playerNextQueueItem => 'Sljedeća stavka u redu za reprodukciju';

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
  String get unknownSize => 'Nepoznata veličina';

  @override
  String get unknownCodec => 'Nepoznat kodek';

  @override
  String get playbackInformation => 'Informacije o reprodukciji';

  @override
  String get showMpvStats => 'Prikažite statistiku za mpv (Shift+I)';

  @override
  String get hideMpvStats => 'Sakrijte statistiku za mpv (Shift+I)';

  @override
  String get showPlaybackStats => 'Prikažite statistiku reprodukcije';

  @override
  String get hidePlaybackStats => 'Sakrijte statistiku reprodukcije';

  @override
  String get playbackStatsNetworkActivity => 'Mrežna aktivnost';

  @override
  String get playbackStatsBufferHealth => 'Stanje međuspremnika';

  @override
  String get playbackStatsBufferMemory => 'Memorija međuspremnika';

  @override
  String get playbackStatsRebuffers => 'Ponovna učitavanja';

  @override
  String get keyboardShortcutsTitle => 'Tipkovni prečaci';

  @override
  String get keyboardShortcutsSubtitle =>
      'Tipke za aplikaciju, reproduktor videozapisa i čitač';

  @override
  String get keyboardShortcutsPlayerHint =>
      'Pritisnite ? ili F1 tijekom reprodukcije videozapisa kako biste vidjeli ovaj popis bez napuštanja reproduktora.';

  @override
  String get keyboardShortcutsSectionApp => 'Svugdje';

  @override
  String get keyboardShortcutsSectionAppScope => 'Na bilo kojem zaslonu';

  @override
  String get keyboardShortcutsSectionPlayer => 'Reproduktor videozapisa';

  @override
  String get keyboardShortcutsSectionPlayerScope =>
      'Dok je videozapis otvoren, bilo da se reproducira ili je pauziran';

  @override
  String get keyboardShortcutsSectionReader => 'Čitač knjiga i stripova';

  @override
  String get keyboardShortcutsSectionReaderScope =>
      'Tijekom čitanja knjige ili stripa';

  @override
  String get keyNameArrowKeys => 'Tipke sa strelicama';

  @override
  String get keyNameSpace => 'Razmaknica';

  @override
  String get keyNameEnter => 'Enter';

  @override
  String get keyNameEsc => 'Esc';

  @override
  String get keyNameBackspace => 'Brisanje';

  @override
  String get keyNameDelete => 'Izbriši';

  @override
  String get keyNamePageUp => 'Page Up';

  @override
  String get keyNamePageDown => 'Page Down';

  @override
  String get keyNameHome => 'Početna';

  @override
  String get keyNameEnd => 'Kraj';

  @override
  String get keyNameShift => 'Shift';

  @override
  String get keyNameCtrl => 'Ctrl';

  @override
  String get keyNameAlt => 'Alt';

  @override
  String get keyNameScrollWheel => 'Kotačić miša';

  @override
  String get shortcutMoveFocus => 'Kretanje između stavki';

  @override
  String get shortcutActivate => 'Otvaranje odabrane stavke';

  @override
  String get shortcutGoBack => 'Povratak';

  @override
  String get shortcutToggleFullscreen =>
      'Uključivanje ili isključivanje cijelog zaslona';

  @override
  String get shortcutQuit => 'Izlaz iz aplikacije Moonfin';

  @override
  String get shortcutPlayPause => 'Reprodukcija ili pauza';

  @override
  String get shortcutShowControlsOrPlayPause =>
      'Prikaz kontrola ili reprodukcija/pauza ako su prikazane';

  @override
  String get shortcutSeekBack =>
      'Premotavanje unatrag (držite za veće skokove)';

  @override
  String get shortcutSeekForward =>
      'Premotavanje unaprijed (držite za veće skokove)';

  @override
  String get shortcutVolumeUp => 'Pojačavanje glasnoće';

  @override
  String get shortcutVolumeDown => 'Smanjivanje glasnoće';

  @override
  String get shortcutMute => 'Isključivanje ili uključivanje zvuka';

  @override
  String get shortcutToggleSubtitles =>
      'Uključivanje ili isključivanje titlova';

  @override
  String get shortcutSlower => 'Usporavanje';

  @override
  String get shortcutFaster => 'Ubrzavanje';

  @override
  String get shortcutPlaybackInfo => 'Prikaz informacija o reprodukciji';

  @override
  String get shortcutMpvStats =>
      'Uključivanje ili isključivanje statistike za mpv';

  @override
  String get shortcutRecropBlackBars => 'Ponovno izrežite crne rubove';

  @override
  String get shortcutLeaveFullscreenOrStop =>
      'Izađite iz cijelog zaslona ili zaustavite ako nije u cijelom zaslonu';

  @override
  String get shortcutHideControls => 'Sakrijte kontrole';

  @override
  String get shortcutStopPlayback => 'Zaustavite reprodukciju';

  @override
  String get shortcutNextItem => 'Sljedeća stavka';

  @override
  String get shortcutPreviousItem => 'Prethodna stavka';

  @override
  String get shortcutSkipSegment =>
      'Preskočite uvod ili odjavnu špicu kad se prikaže';

  @override
  String get shortcutShowShortcuts => 'Prikažite ovaj popis';

  @override
  String get shortcutNextPage => 'Sljedeća stranica';

  @override
  String get shortcutPreviousPage => 'Prethodna stranica';

  @override
  String get shortcutScrollPage => 'Pomičite stranicu (e-knjige)';

  @override
  String get shortcutFirstPage => 'Prva stranica ili početak poglavlja';

  @override
  String get shortcutLastPage => 'Posljednja stranica ili kraj poglavlja';

  @override
  String get shortcutZoom => 'Uvećajte ili umanjite prikaz (stripovi)';

  @override
  String get shortcutResetZoom => 'Vratite zadano uvećanje (stripovi)';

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
  String get videoRenderer => 'Prikazivač videa';

  @override
  String get videoRendererDescription =>
      'Izvorni prozor pruža najglađi prikaz pokreta i šalje neizmijenjeni HDR signal na zaslon. Isprobajte drugu opciju ako se video ne prikazuje ispravno.';

  @override
  String get videoRendererNativeWindow => 'Izvorni prozor (preporučeno)';

  @override
  String get videoRendererNativeHdrOnly => 'Izvorni prozor samo za HDR';

  @override
  String get videoRendererInApp => 'U aplikaciji (stariji način)';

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
  String get bookReadingUnavailableTitle =>
      'Knjige se ne mogu čitati na uređaju Apple TV';

  @override
  String get bookReadingUnavailableMessage =>
      'Otvorite sadržaj u aplikaciji Moonfin na telefonu, tabletu ili računalu kako biste ga pročitali. Audioknjige se i dalje reproduciraju ovdje.';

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
  String get noProgramData => 'Nema podataka o programu';

  @override
  String get liveBadge => 'ŽIVJETI';

  @override
  String get liveTvJumpToLive => 'Prijeđite na prijenos uživo';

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
    return 'Sljedeće snimanje serije: $dateTime';
  }

  @override
  String get noUpcomingSeriesRecording =>
      'Snimanje serije je zakazano, ali u programskom vodiču nema nadolazećih epizoda';

  @override
  String get seriesRecordingSkipsShowing =>
      'Snimanje serije preskočit će ovo emitiranje';

  @override
  String get seriesRecordingEpisodesQuestion => 'Koje epizode treba snimati?';

  @override
  String get seriesRecordingAllEpisodes => 'Sve epizode';

  @override
  String get seriesRecordingAllEpisodesDescription =>
      'Svako emitiranje, uključujući reprize';

  @override
  String get seriesRecordingNotRecordedEpisodes =>
      'Epizode koje još nisu snimljene';

  @override
  String get seriesRecordingNotRecordedEpisodesDescription =>
      'Preskače epizode koje su već u vašoj medijateci i snima svaku epizodu jednom';

  @override
  String get seriesRecordingNewEpisodesOnly => 'Samo nove epizode';

  @override
  String get seriesRecordingNewEpisodesOnlyDescription =>
      'Samo premijerna emitiranja, bez repriza';

  @override
  String get seriesRecordingSettings => 'Postavke snimanja serije';

  @override
  String get seriesRecordingUpdated => 'Snimanje serije je ažurirano';

  @override
  String get failedToUpdateSeriesRecording =>
      'Nije moguće ažurirati snimanje serije';

  @override
  String get recordCurrentEpisode => 'Snimite ovu epizodu';

  @override
  String get recordCurrentProgram => 'Snimite ovu emisiju';

  @override
  String get cancelCurrentRecording => 'Otkažite ovo snimanje';

  @override
  String get cancelRecordingAction => 'Otkaži snimanje';

  @override
  String get programSetToRecord => 'Emisija je zakazana za snimanje';

  @override
  String get recordingCancelled => 'Snimanje je otkazano';

  @override
  String get unableToCreateRecording => 'Nije moguće stvoriti snimku';

  @override
  String get recordSeries => 'Snimite seriju';

  @override
  String get seriesSetToRecord => 'Snimanje serije je zakazano';

  @override
  String get seriesRecordingCancelled => 'Snimanje serije je otkazano';

  @override
  String get unableToCreateSeriesRecording =>
      'Nije moguće zakazati snimanje serije';

  @override
  String get watch => 'Gledaj';

  @override
  String get watchChannelLive => 'Gledajte kanal uživo';

  @override
  String get liveTvWatchFromStart => 'Gledajte od početka';

  @override
  String get liveTvRecordingFromStartPrompt =>
      'Ovaj se program trenutačno snima pa ga možete gledati od početka.';

  @override
  String get close => 'Zatvori';

  @override
  String failedToPlayChannel(String name) {
    return 'Reprodukcija kanala $name nije uspjela';
  }

  @override
  String get playbackStreamLost =>
      'Reprodukcija je zaustavljena i nije ju bilo moguće ponovno uspostaviti.';

  @override
  String get playbackVideoUnsupported =>
      'Ovaj uređaj ne može reproducirati format ovog videa. Isprobajte vanjski reproduktor.';

  @override
  String liveReconnecting(int attempt, int total) {
    return 'Ponovno povezivanje… ($attempt od $total)';
  }

  @override
  String playerMatchingDisplayRate(String fps) {
    return 'Usklađivanje zaslona na $fps fps…';
  }

  @override
  String get playerLoadingStream => 'Učitavanje prijenosa...';

  @override
  String get playerStoppingPrevious =>
      'Zaustavljanje prethodne reprodukcije...';

  @override
  String get playerRestoringPosition => 'Vraćanje na prethodnu poziciju...';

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
    return 'Još se pretražuje: $sources';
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
    return 'Epizode $first-$last';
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
  String get activeDownloads => 'Aktivna preuzimanja';

  @override
  String savedMediaCount(int count) {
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
  String savedMediaOfLimit(String used, String limit) {
    return '$used od $limit';
  }

  @override
  String get savedMediaSelectItems => 'Odaberite stavke';

  @override
  String get savedMediaNoDownloads => 'Još ništa nije spremljeno';

  @override
  String get savedMediaNoDownloadsDetail =>
      'Preuzimanja koja pokrenete prikazuju se ovdje i mogu se reproducirati bez internetske veze.';

  @override
  String get savedMediaNoActiveDownloads => 'Trenutačno se ništa ne preuzima';

  @override
  String get savedMediaNoResults =>
      'Nema preuzimanja koja odgovaraju tom pretraživanju';

  @override
  String get savedMediaPlayFromStart => 'Reproducirajte od početka';

  @override
  String get savedMediaGoToDetails => 'Otvorite pojedinosti';

  @override
  String get savedMediaDeleteDownload => 'Obrišite preuzimanje';

  @override
  String savedMediaDeleteSeason(String season) {
    return 'Obrišite: $season';
  }

  @override
  String savedMediaDeleteEpisodes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Obrišite $count epizoda',
      few: 'Obrišite $count epizode',
      one: 'Obrišite $count epizodu',
    );
    return '$_temp0';
  }

  @override
  String get savedMediaOpenShow => 'Otvorite seriju';

  @override
  String get savedMediaPlayNextUnwatched =>
      'Reproducirajte sljedeću nepogledanu epizodu';

  @override
  String get savedMediaRead => 'čitati';

  @override
  String get savedMediaCancelDownload => 'Otkažite preuzimanje';

  @override
  String get sortBySize => 'Veličina';

  @override
  String get sortByName => 'Ime';

  @override
  String get sortByDateAdded => 'Datum dodavanja';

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
  String get settingsSearchHint => 'Pretražite postavke';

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
  String get focusColorThemeDefault => 'Zadano za temu';

  @override
  String get watchedIndicators => 'Gledani indikatori';

  @override
  String get showPosterLabels => 'Oznake na plakatima';

  @override
  String get showPosterLabelsSubtitle =>
      'Prikazujte oznake na plakatima, kao što su 4K ili HDR.';

  @override
  String get always => 'Uvijek';

  @override
  String get mixedRowsOnly => 'Samo mješoviti redovi';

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
  String get loadingAnimation => 'Animacija učitavanja';

  @override
  String get loadingAnimationDescription =>
      'Prilagodite animacije učitavanja koje se koriste u aplikaciji Moonfin';

  @override
  String get loadingAnimationConfiguration =>
      'Konfiguracija animacije učitavanja';

  @override
  String get loadingAnimationImage => 'Slika';

  @override
  String get loadingAnimationImageMoonfinLogo => 'Logotip Moonfin';

  @override
  String get loadingAnimationImageSpinner => 'Kružni indikator';

  @override
  String get loadingAnimationImageRunner => 'Trkač';

  @override
  String get loadingAnimationImageMoonPhases => 'Mjesečeve mijene';

  @override
  String get loadingAnimationImageMoonfinPhases => 'Moonfin mijene';

  @override
  String get loadingAnimationImageNeonfinPhases => 'Neonfin Phases';

  @override
  String get loadingAnimationSize => 'Veličina animacije';

  @override
  String get loadingAnimationSizeThumbnail => 'Sličica';

  @override
  String get loadingAnimationSizeSmall => 'Mali';

  @override
  String get loadingAnimationSizeMedium => 'srednje';

  @override
  String get loadingAnimationSizeLarge => 'velika';

  @override
  String get loadingAnimationPosition => 'Položaj animacije';

  @override
  String get loadingAnimationPositionTopLeft => 'Gore lijevo';

  @override
  String get loadingAnimationPositionTopCenter => 'Gore u sredini';

  @override
  String get loadingAnimationPositionTopRight => 'Gore desno';

  @override
  String get loadingAnimationPositionMiddleLeft => 'Sredina lijevo';

  @override
  String get loadingAnimationPositionMiddle => 'Sredina';

  @override
  String get loadingAnimationPositionMiddleRight => 'Sredina desno';

  @override
  String get loadingAnimationPositionBottomLeft => 'Dolje lijevo';

  @override
  String get loadingAnimationPositionBottomCenter => 'Dolje u sredini';

  @override
  String get loadingAnimationPositionBottomRight => 'Dolje desno';

  @override
  String get loadingAnimationPositionBouncing => 'Odbijajući';

  @override
  String get loadingAnimationSpeed => 'Brzina animacije';

  @override
  String get loadingAnimationSpeedSlow => 'Sporo';

  @override
  String get loadingAnimationSpeedModerate => 'Umjereno';

  @override
  String get loadingAnimationSpeedFast => 'Brzo';

  @override
  String get loadingAnimationSpeedUltra => 'Ultra';

  @override
  String get showLoadingAnimationText => 'Prikažite tekst';

  @override
  String get loadingAnimationPreview => 'Pretpregled';

  @override
  String get snow => 'Snijeg';

  @override
  String get fireworks => 'Vatromet';

  @override
  String get confetti => 'Konfete';

  @override
  String get fallingLeaves => 'Padajuće lišće';

  @override
  String get seasonalChristmas => 'Božić';

  @override
  String get seasonalPetals => 'Proljetne latice';

  @override
  String get seasonalFireflies => 'Krijesnice';

  @override
  String get seasonalHalloween => 'Noć vještica';

  @override
  String get seasonalDensity => 'Gustoća';

  @override
  String get seasonalDensityLight => 'Lagano';

  @override
  String get seasonalDensityNormal => 'Normalan';

  @override
  String get seasonalDensityHeavy => 'Gusto';

  @override
  String get seasonalFollower => 'Pratitelj fokusa';

  @override
  String get seasonalFollowerDescription =>
      'Blagdanski ukras, poput planšete za Noć vještica, prati ono što odaberete na početnoj';

  @override
  String get seasonalFollowerPointerDescription =>
      'Blagdanski motiv, poput planšete za Noć vještica, zamjenjuje pokazivač miša na Početnoj';

  @override
  String get seasonalRow => 'Sezonski redak';

  @override
  String get seasonalRowDescription =>
      'Prikažite redak blagdanskih filmova iz vaše medijateke, uz prijedloge sa servisa Seerr kada su dostupni.';

  @override
  String get seasonalRowSubtitle => 'Sezonski';

  @override
  String get seasonalRowCountry => 'Država';

  @override
  String get seasonalRowCountryAuto => 'Automatski';

  @override
  String get countryUnitedStates => 'Sjedinjene Američke Države';

  @override
  String get countryCanada => 'Kanada';

  @override
  String get seasonalRowCountryOther => 'ostalo';

  @override
  String get seasonalRowHolidays => 'Blagdani';

  @override
  String get seasonalRowHolidaysHint =>
      'Odznačite blagdan kako biste sakrili njegov red.';

  @override
  String get seasonalRowAllYear => 'Prikaz tijekom cijele godine';

  @override
  String get seasonalRowAllYearDescription =>
      'Prikažite blagdanski red i izvan datuma blagdana, svaki dan drugi označeni blagdan.';

  @override
  String get holidayNewYear => 'Nova godina';

  @override
  String get holidayValentines => 'Valentinovo';

  @override
  String get holidayEaster => 'Uskrs';

  @override
  String get holidayPride => 'Pride';

  @override
  String get holidayHalloween => 'Noć vještica';

  @override
  String get holidayThanksgiving => 'Dan zahvalnosti';

  @override
  String get holidayChristmas => 'Božićni filmovi';

  @override
  String get holidayLunarNewYear => 'Lunarna Nova godina';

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
  String get detailsBackgroundOpacity => 'Neprozirnost pozadine';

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
  String get cropBlackBars => 'Izrezivanje crnih rubova';

  @override
  String get settingsCropBlackBarsDescription =>
      'Prepoznaje ugrađene crne rubove nakon početka reprodukcije, izrezuje ih i ispunjava zaslon. Ponovno ih izrežite gumbom za uvećanje u reproduktoru.';

  @override
  String get cropBlackBarsRecropInterval => 'Interval ponovnog izrezivanja';

  @override
  String get cropBlackBarsOnce => 'Jednom na početku';

  @override
  String get cropBlackBarsEverySecond => 'Svake sekunde';

  @override
  String get settingsCropBlackBarsIntervalDescription =>
      'Prati promjene omjera slike tijekom reprodukcije.';

  @override
  String get playerRecroppingBlackBars => 'Ponovno izrezivanje crnih rubova';

  @override
  String get playerBlackBarsCropped => 'Crni rubovi izrezani';

  @override
  String get playerNoBlackBarsFound => 'Crni rubovi nisu pronađeni';

  @override
  String get playerBlackBarsNotDetected =>
      'Nije moguće prepoznati crne rubove. Pokušajte ponovno u svjetlijoj sceni';

  @override
  String get stretch => 'Istegnite se';

  @override
  String get refreshRateSwitching => 'Promjena brzine osvježavanja';

  @override
  String get disabled => 'Onemogućeno';

  @override
  String get manual => 'Ručno';

  @override
  String get autoDetect => 'Automatsko otkrivanje';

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
  String get trickplayDisplayStyleSingle => 'Jedna sličica';

  @override
  String get trickplayDisplayStyleStrip => 'Filmska traka';

  @override
  String get trickplayModeFull => 'Cijeli zaslon';

  @override
  String get trickplaySettingsPreviewHint =>
      'Povucite klizač za pretpregled premotavanja';

  @override
  String get trickplayPreviewScale => 'Veličina pretpregleda';

  @override
  String get trickplayVerticalOffset => 'Udaljenost od trake napretka';

  @override
  String get trickplayFollowScrubPosition => 'Praćenje položaja premotavanja';

  @override
  String get trickplayFollowScrubPositionSubtitle =>
      'Pretpregled klizi uz traku napretka dok premotavate umjesto da ostaje u sredini';

  @override
  String get trickplayPauseWhileScrubbing => 'Pauziranje tijekom premotavanja';

  @override
  String get trickplayPauseWhileScrubbingSubtitle =>
      'Reprodukcija se pauzira dok premotavate i nastavlja kad pritisnete gumb za reprodukciju. Isključite ovu opciju za neprekidnu reprodukciju i izravan prijelaz na novo mjesto';

  @override
  String get showDescriptionOnPause => 'Prikaži opis na pauzi';

  @override
  String get dimVideoShowOverview =>
      'Zatamnite video i prikažite tekst pregleda dok je pauziran';

  @override
  String get showChapterMarkers => 'Oznake poglavlja';

  @override
  String get showChapterMarkersDescription =>
      'Označava početak svakog poglavlja na traci za premotavanje';

  @override
  String get osdLockButton => 'Gumb za zaključavanje OSD-a';

  @override
  String get osdLockButtonDescription =>
      'Prikaži gumb za zaključavanje koji blokira unos dodirom dok se ne pritisne dugo';

  @override
  String get playerSwipeGestures => 'Potezi za glasnoću i svjetlinu';

  @override
  String get playerSwipeGesturesDescription =>
      'Kliznite gore ili dolje po reproduktoru za promjenu svjetline na lijevoj i glasnoće na desnoj strani';

  @override
  String get playerSwipeSeek => 'Potez za premotavanje';

  @override
  String get playerSwipeSeekDescription =>
      'Kliznite ulijevo ili udesno po reproduktoru za premotavanje unatrag ili unaprijed dok su kontrole skrivene';

  @override
  String get invertGestureIndicators => 'Obrnuti pokazatelji gesta';

  @override
  String get invertGestureIndicatorsDescription =>
      'Postavlja vizualne pokazatelje svjetline i glasnoće na istu ili suprotnu stranu zaslona od poteza';

  @override
  String get gestureIndicatorSame => 'Isto';

  @override
  String get gestureIndicatorInverted => 'Obrnuto';

  @override
  String get osdButtons => 'Gumbi reproduktora';

  @override
  String get osdButtonsDescription =>
      'Odaberite koji se gumbi prikazuju u reproduktoru';

  @override
  String get osdButtonsSectionDescription =>
      'Kontrole reprodukcije uvijek se prikazuju. Sve u nastavku možete prilagoditi, a svaka vrsta uređaja ima vlastiti popis.';

  @override
  String get detailButtons => 'Akcijski gumbi';

  @override
  String get detailButtonsDescription =>
      'Odaberite koji se gumbi prikazuju na zaslonu s detaljima';

  @override
  String get detailButtonsSectionDescription =>
      'Gumb za reprodukciju uvijek je prvi, a zaključani gumbi uvijek se prikazuju. Sve ostalo možete prilagoditi, a svaka vrsta uređaja ima vlastiti popis.';

  @override
  String get actionButtonsOnScreen => 'Akcijski gumbi na zaslonu';

  @override
  String get actionButtonsOnScreenDescription =>
      'Prilagodite koliko se tipki za radnje prikazuje prije sažimanja u izbornik Više radnji.';

  @override
  String get actionButtonsOnScreenCappedDescription =>
      'Stil Stage prikazuje najviše 5 gumba, Quick Look 6, a Frost 5 ili 6, ovisno o zaslonu. Ostali su pod opcijom Više.';

  @override
  String get actionButtonsOnScreenAuto => 'Automatski (zadano za temu)';

  @override
  String get actionButtonsOnScreenPlayOnly => '1 (samo reprodukcija)';

  @override
  String get actionButtonsOnScreenAll => 'Sve (vodoravno pomicanje)';

  @override
  String get detailMetadata => 'Redak metapodataka';

  @override
  String get detailMetadataDescription =>
      'Odaberite i promijenite redoslijed metapodataka na zaslonu s detaljima';

  @override
  String get detailMetadataSectionDescription =>
      'Uključite ili isključite stavke metapodataka te rasporedite njihov redoslijed na zaslonu s pojedinostima. Svaka vrsta uređaja ima vlastiti popis.';

  @override
  String get detailMetadataYear => 'Godina izdanja';

  @override
  String get detailMetadataParentalRating => 'Dobna oznaka';

  @override
  String get detailMetadataRuntimeAndSeasons => 'Trajanje i sezone';

  @override
  String get detailMetadataStatus => 'Status serije';

  @override
  String get detailMetadataStatusSubtitle =>
      'Prikazuje je li serija u tijeku, završena ili se vraća';

  @override
  String get detailMetadataGenres => 'Žanrovi';

  @override
  String get detailMetadataSeerrAvailability => 'Dostupnost (Seerr)';

  @override
  String get detailMetadataSeerrAvailabilitySubtitle =>
      'Prikazuje status zahtjeva i dostupnosti sadržaja sa servisa Seerr';

  @override
  String get detailMetadataUpcomingEpisodeDate => 'Nadolazeće epizode';

  @override
  String get detailMetadataUpcomingEpisodeDateSubtitle =>
      'Koristi Sonarr i TMDB za prikaz nadolazećih datuma izlaska';

  @override
  String get detailSections => 'Odjeljci';

  @override
  String get detailSectionsDescription =>
      'Odaberite koji se dijelovi zaslona s detaljima prikazuju';

  @override
  String get detailSectionsScreenDescription =>
      'Navedeni su samo odjeljci koje trenutni stil zaslona s detaljima može prikazati. Ako sakrijete neki odjeljak, bit će skriven u svakom stilu koji ga sadrži.';

  @override
  String get detailSectionGroupHeader => 'Zaglavlje';

  @override
  String get detailSectionGroupSections => 'Odjeljci';

  @override
  String get detailSectionGroupPerson => 'Stranice osoba';

  @override
  String get detailSectionGroupCollection => 'Stranice zbirke';

  @override
  String get detailSectionGroupOther => 'ostalo';

  @override
  String get detailSectionLogo => 'Logotip';

  @override
  String get detailSectionLogoSubtitle =>
      'Prikazuje naslov kao tekst kad je isključeno';

  @override
  String get detailSectionTagline => 'Slogan';

  @override
  String get detailSectionPoster => 'Plakat';

  @override
  String get detailSectionVersionBadge => 'Oznaka verzije';

  @override
  String get detailSectionUpNext => 'Sljedeći';

  @override
  String get detailSectionLyrics => 'Tekst';

  @override
  String get detailSectionCast => 'Prenesi';

  @override
  String get detailSectionCastSubtitle => 'Također na stranicama zbirki';

  @override
  String get detailSectionCrew => 'Redatelji i scenaristi';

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
      'Također slični albumi i izvođači';

  @override
  String get detailSectionMoreEpisodes => 'Ostale epizode';

  @override
  String get detailSectionMoreEpisodesSubtitle => 'Na stranicama epizoda';

  @override
  String get detailSectionMediaInfo => 'Podaci o sadržaju';

  @override
  String get detailSectionMediaInfoSubtitle =>
      'Datoteka, tokovi i provjera izravne reprodukcije';

  @override
  String get detailSectionSeerrGenresTags => 'Žanrovi i oznake';

  @override
  String get detailSectionSeerrStats => 'Statistika';

  @override
  String get detailSectionSeerrStreaming => 'Usluge streaminga';

  @override
  String get seerrStreamingOn => 'Dostupno na';

  @override
  String get detailSectionSeerrRecommendations => 'Preporuke';

  @override
  String get detailSectionSeerrSimilar => 'Slični naslovi';

  @override
  String get detailSectionSeerrCollection => 'Baner zbirke';

  @override
  String get detailSectionSeerrPersonAppearances => 'Filmografija';

  @override
  String get detailSectionSeerrPersonCrew => 'Zasluge u ekipi';

  @override
  String get detailSectionPersonPagesSubtitle => 'Na stranicama osoba';

  @override
  String get detailSectionBiography => 'Biografija';

  @override
  String get detailSectionBirthplace => 'Mjesto rođenja';

  @override
  String get detailSectionPersonLinks => 'Poveznice';

  @override
  String get detailSectionPersonLinksSubtitle => 'IMDb, TMDB i društvene mreže';

  @override
  String get detailSectionMinimalistFallbackSubtitle =>
      'Prikazuje se na stranicama koje stil Minimalist prepušta stilu Spotlight';

  @override
  String get detailSectionGuestAppearances => 'Gostovanja';

  @override
  String get detailSectionMusicVideos => 'Glazbeni spotovi';

  @override
  String get detailSectionPlaylistOrder => 'Redoslijed popisa za reprodukciju';

  @override
  String get detailSectionBookGenres => 'Žanrovi knjige';

  @override
  String get detailSectionPhotoExif => 'Pojedinosti fotografije';

  @override
  String upcomingEpisodeNext(String date, int season, int episode) {
    return 'Slijedi: $date (S$season:E$episode)';
  }

  @override
  String get upcomingEpisodeToday => 'Danas';

  @override
  String get upcomingEpisodeTomorrow => 'Sutra';

  @override
  String get radarrCalendarRow => 'Nadolazeći filmovi (Radarr)';

  @override
  String get sonarrCalendarRow => 'Nadolazeće serije (Sonarr)';

  @override
  String get mergedCalendarRow => 'Nadolazeća izdanja';

  @override
  String get arrCalendarsRowSubtitle => 'Kalendari (Radarr i Sonarr)';

  @override
  String get radarrCalendarRowSubtitle => 'Kalendar (Radarr)';

  @override
  String get sonarrCalendarRowSubtitle => 'Kalendar usluge Sonarr';

  @override
  String calendarReleaseIn(int days, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Za $days dana',
      few: 'Za $days dana',
      one: 'Za $days dan',
      zero: 'Danas',
    );
    return '$_temp0 ($date)';
  }

  @override
  String get calendarReleaseCinema => 'Kino';

  @override
  String get calendarReleaseDigital => 'Digitalno';

  @override
  String get calendarReleasePhysical => 'Fizičko izdanje';

  @override
  String get upcomingCalendars => 'Kalendari nadolazećih izdanja';

  @override
  String get upcomingCalendarsDescription =>
      'Odaberite što prikazuju redovi za Radarr i Sonarr.';

  @override
  String get radarrCalendarShowCinema =>
      'Prikažite nadolazeća izdanja u kinima';

  @override
  String get radarrCalendarShowDigital =>
      'Prikažite nadolazeća digitalna izdanja';

  @override
  String get radarrCalendarShowPhysical =>
      'Prikaz nadolazećih fizičkih izdanja';

  @override
  String get calendarShowReleaseDate =>
      'Prikaz datuma izlaska na početnom zaslonu';

  @override
  String get radarrCalendarHideDownloaded =>
      'Sakrijte filmove koji su već na poslužitelju';

  @override
  String get sonarrCalendarShowEpisodeInfo => 'Prikaz podataka o epizodi';

  @override
  String get sonarrCalendarHideDownloaded =>
      'Sakrijte epizode koje su već na poslužitelju';

  @override
  String get mergeRadarrSonarrCalendars => 'Spajanje kalendara Sonarr i Radarr';

  @override
  String get moveUp => 'Pomakni se gore';

  @override
  String get moveDown => 'Pomakni dolje';

  @override
  String get buttonOrderHint =>
      'Upotrijebite strelice za promjenu redoslijeda. Na daljinskom upravljaču tipke lijevo i desno pomiču označeni gumb. Kada isključite neki gumb, premješta se ispod ostalih.';

  @override
  String get buttonShownInSyncPlayGroup =>
      'Prikazuje se samo dok ste u grupnoj reprodukciji';

  @override
  String get orientationLock => 'Zaključavanje orijentacije';

  @override
  String get fullscreen => 'Cijeli zaslon';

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
      'Odabire zapis koji je u datoteci označen kao zadani prije usporedbe jezika.';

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
  String get transcodeAudioCodecs => 'Audiokodeci za transkodiranje';

  @override
  String get transcodeAudioCodecsDescription =>
      'Poslužitelj pretvara zvuk u ovim formatima umjesto da ga šalje bez izmjena.';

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
      'Način na koji komprimirani prostorni zvuk dolazi do vašeg TV-a ili prijamnika.';

  @override
  String get settingsAudioDelayDecoded => 'Kašnjenje zvuka (dekodirano)';

  @override
  String get settingsAudioDelayDecodedDescription =>
      'Primjenjuje se na svaki video kada ovaj uređaj dekodira zvuk. Negativna vrijednost reproducira zvuk ranije.';

  @override
  String get settingsAudioDelayPassthrough =>
      'Kašnjenje zvuka (izravni prolaz)';

  @override
  String get settingsAudioDelayPassthroughDescription =>
      'Primjenjuje se na svaki video kada se zvuk prosljeđuje izravno na TV ili prijamnik. Negativna vrijednost reproducira zvuk ranije.';

  @override
  String get settingsAudioPassthroughModeDisabled =>
      'Onemogućeno (uvijek se dekodira na ovom uređaju)';

  @override
  String get settingsAudioPassthroughModeAuto =>
      'Automatski (prema otkrivenoj podršci uređaja)';

  @override
  String get settingsAudioPassthroughModeManual =>
      'Ručno (odaberite formate u nastavku)';

  @override
  String get settingsAudioPassthroughSystemNote =>
      'Vaš Apple uređaj samostalno odlučuje koji zvuk dolazi do prijamnika neizmijenjen. DTS i TrueHD uvijek se najprije dekodiraju na uređaju.';

  @override
  String get settingsAudioPassthroughOutput => 'Izlaz izravnog prolaza';

  @override
  String get settingsAudioPassthroughOutputDescription =>
      'Određuje pakiranje bitovnog toka za HDMI vezu. Isprobajte pakiranje aplikacije ako izravni prolaz ne daje zvuk ili zapinje na ovom uređaju.';

  @override
  String get settingsAudioPassthroughOutputPlatform =>
      'Automatski, pakiranje sustava (AudioTrack RAW)';

  @override
  String get settingsAudioPassthroughOutputIec =>
      'Pakiranje aplikacije (AudioTrack IEC)';

  @override
  String get settingsAudioPassthroughOutputIecLabel => 'Aplikacija (IEC)';

  @override
  String get settingsAudioPassthroughOutputIecTrueHd =>
      'Pakiranje aplikacije samo za TrueHD';

  @override
  String get settingsAudioPassthroughOutputIecTrueHdLabel =>
      'Aplikacija (samo TrueHD)';

  @override
  String get settingsAudioPassthroughOutputPlatformHint =>
      'Radi s većinom televizora i prijamnika. Počnite ovdje.';

  @override
  String get settingsAudioPassthroughOutputIecHint =>
      'Isprobajte ovo ako izravni prolaz ne daje zvuk ili zapinje s opcijom Automatski.';

  @override
  String get settingsAudioPassthroughOutputIecTrueHdHint =>
      'Isprobajte ovo ako se TrueHD reproducira bez podrške za Atmos uz opciju Automatski, ali se ostali formati ne pokreću uz pakiranje aplikacije.';

  @override
  String get settingsAudioPassthroughFallback =>
      'Dekodiranje tihog izravnog prolaza';

  @override
  String get settingsAudioPassthroughFallbackDescription =>
      'Ako izlaz ne može reproducirati zapis s izravnim prolazom i ostane bez zvuka, umjesto toga dekodira se na ovom uređaju.';

  @override
  String get settingsDownmixToStereoDescription =>
      'Svedite sav dekodirani zvuk na dva kanala.';

  @override
  String get settingsAudioEac3IncludesAtmos =>
      'Izravni prolaz za E-AC-3, uključujući Dolby Atmos (JOC).';

  @override
  String get settingsAudioDtsHdIncludesDtsX =>
      'Izravni prolaz za DTS-HD, uključujući DTS:X.';

  @override
  String get settingsAudioTrueHdIncludesAtmos =>
      'Izravni prolaz za TrueHD, uključujući Dolby Atmos.';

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
  String get subtitleDownloadLanguages => 'Jezici za preuzimanje titlova';

  @override
  String get subtitleDownloadLanguagesDescription =>
      'Jezici za pretraživanje pri preuzimanju titlova, najviše 5. Opcija Automatski pretražuje jedan jezik odabran prema vašem zadanom jeziku titlova ili jeziku videa.';

  @override
  String get preferredSecondarySubtitleLanguage =>
      'Željeni sekundarni jezik titlova';

  @override
  String get secondarySubtitlesEnabledSubtitle =>
      'Istodobno prikažite drugi zapis titlova. Izbornik titlova tada najprije traži da odaberete primarni ili sekundarni zapis';

  @override
  String get defaultToNoSubtitles => 'Zadano je Bez titlova';

  @override
  String get turnOffSubtitlesByDefault =>
      'Isključite titlove prema zadanim postavkama';

  @override
  String get subtitleSize => 'Veličina podnaslova';

  @override
  String get primarySubtitleSlot => 'Primarni zapis';

  @override
  String get secondarySubtitleSlot => 'Sekundarni zapis';

  @override
  String get secondarySubtitleTrack => 'Sekundarni titlovi';

  @override
  String get secondaryDelayAdjustment =>
      'Prilagodba kašnjenja sekundarnih titlova';

  @override
  String decreaseValue(String setting) {
    return 'Smanjite: $setting';
  }

  @override
  String increaseValue(String setting) {
    return 'Povećajte: $setting';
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
  String get semiTransparentWhite => 'Poluprozirna bijela';

  @override
  String get lightGray => 'Svijetlosiva';

  @override
  String get darkGray => 'Tamnosiva';

  @override
  String get blue => 'Plava';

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
    return 'Poništiti profil $profile?';
  }

  @override
  String resetProfileDescription(String profile) {
    return 'Time će se profil $profile obrisati s poslužitelja, a sve sinkronizirane postavke na ovom uređaju vratit će se na zadane vrijednosti.';
  }

  @override
  String get resetGlobalProfileDescription =>
      'Time će se svi spremljeni profili obrisati s poslužitelja, a sve sinkronizirane postavke na ovom uređaju vratit će se na zadane vrijednosti.';

  @override
  String profileReset(String profile) {
    return 'Profil $profile vraćen je na zadane postavke.';
  }

  @override
  String get resetRatingsTitle => 'Vratiti ocjene na zadane postavke?';

  @override
  String get resetRatingsDescription =>
      'Ovim se sve postavke ocjena vraćaju na zadane vrijednosti, uključujući izvore koji se prikazuju i njihov redoslijed.';

  @override
  String get ratingsReset =>
      'Postavke ocjena vraćene su na zadane vrijednosti.';

  @override
  String failedToResetProfile(String profile) {
    return 'Vraćanje profila $profile na zadane postavke nije uspjelo.';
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
  String get tvOfflineDownloads => 'Omogućite izvanmrežna preuzimanja';

  @override
  String get tvOfflineDownloadsSubtitle =>
      'Prikaz radnji preuzimanja na stranicama stavki';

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
  String get sdCard => 'SD kartica';

  @override
  String get downloadLocationLimitedByAndroid =>
      'Android dopušta aplikaciji Moonfin pisanje samo u vlastite mape, a ovaj uređaj nema uklonjivu pohranu. Uključite opciju „Spremanje u mapu Preuzimanja” iznad kako biste preuzimanja spremali na mjesto dostupno drugim aplikacijama.';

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
      'Transkodiranje: preostalo vrijeme nije dostupno';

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
  String get showLiveTvButton => 'Prikažite gumb TV uživo';

  @override
  String get showDownloadsButton => 'Prikažite gumb za preuzimanja';

  @override
  String get showLibrariesInButton => 'Prikaži biblioteke na alatnoj traci';

  @override
  String get showLibrariesIndividually => 'Prikažite medijateke zasebno';

  @override
  String get showLibrariesIndividuallySubtitle =>
      'Prikažite svaku medijateku kao zaseban gumb na navigacijskoj traci umjesto u izborniku Medijateke';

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
  String get mediaBarOverlayColor => 'Boja preklapanja';

  @override
  String get mediaBarOverlayOpacity => 'Neprozirnost preklapanja';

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
  String get mergeLibrariesByType => 'Spajanje medijateka filmova i serija';

  @override
  String get mergeLibrariesByTypeDescription =>
      'Kada su uključene medijateke s više poslužitelja, prikazuju se jedna medijateka Filmovi i jedna medijateka Serije za sve poslužitelje. Naslov koji postoji na više poslužitelja navodi se jednom.';

  @override
  String mergedServerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Na $count poslužitelja',
      few: 'Na $count poslužitelja',
      one: 'Na $count poslužitelju',
    );
    return '$_temp0';
  }

  @override
  String mergedCopiesNotChanged(String servers) {
    return 'Nije promijenjeno na: $servers';
  }

  @override
  String get recentlyAddedAndReleased => 'Nedavno dodano i objavljeno';

  @override
  String get hideWatchedInRecentRows => 'Sakrijte pogledano';

  @override
  String get hideWatchedInRecentRowsDescription =>
      'Sakrijte pogledani sadržaj iz redaka Nedavno dodano i Nedavno objavljeno na Početnoj.';

  @override
  String get mergeRecentRowsByType => 'Spajanje nedavnih redaka prema vrsti';

  @override
  String get mergeRecentRowsByTypeDescription =>
      'Objedinite zasebne medijateke iste vrste za početne redove Nedavno dodano i Nedavno objavljeno.';

  @override
  String get libraryView => 'Prikaz medijateke';

  @override
  String get libraryStyle => 'Stil videomedijateke';

  @override
  String get libraryStyleDescription =>
      'Klasični stil ima izvorno zaglavlje s gumbima u obliku ikona. Moderni u jednu traku objedinjuje pretraživanje te označene gumbe za sortiranje, grupiranje i filtriranje. Usidreni premješta kontrole i slova u bočnu ploču.';

  @override
  String get libraryStyleDescriptionPhone =>
      'Klasični stil ima izvorno zaglavlje s gumbima u obliku ikona. Moderni ispod pretraživanja dodaje označene gumbe za sortiranje, grupiranje i filtriranje. Usidreni drži kontrole u traci na dnu zaslona.';

  @override
  String get libraryStyleClassic => 'Klasični';

  @override
  String get libraryStyleModern => 'Moderni';

  @override
  String get libraryStyleDocked => 'Usidrena';

  @override
  String get bookLibraryStyle => 'Stil medijateke knjiga';

  @override
  String get bookLibraryStyleDescription =>
      'Klasični prikazuje izvorne police ispod istaknutog naslova. Čitaonica u prvi plan stavlja ono što trenutačno čitate na velikim karticama. Knjižara omogućuje pregled cijele medijateke u mreži.';

  @override
  String get bookLibraryStyleClassic => 'Klasični';

  @override
  String get bookLibraryStyleReadingRoom => 'Čitaonica';

  @override
  String get bookLibraryStyleBookstore => 'Knjižara';

  @override
  String get musicLibraryStyle => 'Stil glazbene medijateke';

  @override
  String get musicLibraryStyleDescription =>
      'Klasični prikazuje izvorne redove ispod kartice Nastavite gdje ste stali. Brzi pristup započinje mrežom vaših nedavnih albuma i popisa za reprodukciju. Imerzivni u prvi plan stavlja album koji trenutačno slušate.';

  @override
  String get musicLibraryStyleClassic => 'Klasični';

  @override
  String get musicLibraryStyleQuickAccess => 'Brzi pristup';

  @override
  String get musicLibraryStyleImmersive => 'Prožimajući';

  @override
  String get jumpBackIn => 'Nastavite slušati';

  @override
  String get yourPlaylists => 'Vaši popisi za reprodukciju';

  @override
  String get fromThisAlbum => 'S ovog albuma';

  @override
  String get searchMusic => 'Pretražite glazbu';

  @override
  String bookSeriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count serijala',
      few: '$count serijala',
      one: '$count serijal',
    );
    return '$_temp0';
  }

  @override
  String bookInProgressCount(int count) {
    return '$count u tijeku';
  }

  @override
  String bookBrowseAllTitles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Pregledajte svih $count naslova',
      few: 'Pregledajte sva $count naslova',
      one: 'Pregledajte sve naslove ($count)',
    );
    return '$_temp0';
  }

  @override
  String get searchBooks => 'Pretražite knjige';

  @override
  String get libraryShowLabel => 'Prikaz';

  @override
  String get libraryAToZ => 'A do Ž';

  @override
  String get libraryJumpToLetter => 'Prijeđite na slovo';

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
  String get libraryOrder => 'Redoslijed medijateka';

  @override
  String get libraryOrderSubtitle => 'Odaberite redoslijed svojih medijateka';

  @override
  String get libraryOrderDescription =>
      'Vaše se medijateke prikazuju ovim redoslijedom u odjeljku Moji mediji, redovima nedavno dodanog sadržaja i navigacijskoj traci. Redoslijed se sprema na vaš račun na poslužitelju, pa ga upotrebljavaju i druge aplikacije u koje se prijavite.';

  @override
  String get libraryOrderTvHint =>
      'Pritisnite lijevo ili desno za pomicanje označene medijateke.';

  @override
  String get libraryOrderSaveFailed =>
      'Nije moguće spremiti redoslijed medijateka';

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
  String get peekHomeRows => 'Djelomičan prikaz redova Početne';

  @override
  String get peekHomeRowsDescription =>
      'Prikažite gornju polovicu prvog retka uz donji rub medijske trake';

  @override
  String get mediaBarModeMoonfin => 'Moonfin';

  @override
  String get mediaBarModeMakd => 'MakD';

  @override
  String get mediaBarModeOff => 'Isključeno';

  @override
  String get mediaBarModeBookshelf => 'Polica za knjige';

  @override
  String get mediaBarModeGallery => 'Galerija';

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
  String get mediaBarSourceType => 'Izvor';

  @override
  String get mediaBarSourceRandom => 'Nasumično';

  @override
  String get mediaBarSortOrder => 'Redoslijed sortiranja';

  @override
  String get mediaBarSortOrderDescription =>
      'Redoslijed prikaza odabranih slajdova medijske trake';

  @override
  String get mediaBarSortDefault => 'Zadano prema izvoru';

  @override
  String get mediaBarSortRandom => 'Nasumično';

  @override
  String get mediaBarSortDateAddedNewest => 'Datum dodavanja (najnovije prvo)';

  @override
  String get mediaBarSortDateAddedOldest => 'Datum dodavanja (najstarije prvo)';

  @override
  String get mediaBarSortReleaseDateNewest => 'Datum objave (od najnovijeg)';

  @override
  String get mediaBarSortReleaseDateOldest => 'Datum objave (od najstarijeg)';

  @override
  String get mediaBarNewReleaseBanner => 'Baner za nova izdanja';

  @override
  String get mediaBarNewReleaseDaysDescription =>
      'Koliko se dugo nakon emitiranja epizoda smatra novom.';

  @override
  String get mediaBarNewSeries => 'Nova serija';

  @override
  String get mediaBarNewSeason => 'Nova sezona';

  @override
  String get mediaBarNewEpisode => 'Nova epizoda';

  @override
  String get mediaBarNewEpisodes => 'Nove epizode';

  @override
  String get mediaBarNewMovie => 'Novi film';

  @override
  String get mediaBarNewReleasesSection => 'Nova izdanja';

  @override
  String get mediaBarSourceNewReleasesAll => 'Nova izdanja';

  @override
  String get mediaBarNewReleaseBannerAllDescription =>
      'Označava nove serije, sezone, epizode i filmove.';

  @override
  String get mediaBarNewReleaseKinds => 'Oznake';

  @override
  String get mediaBarNewEpisodeDays => 'Razdoblje za novu epizodu';

  @override
  String get mediaBarNewMovieDays => 'Razdoblje za novi film';

  @override
  String get mediaBarNewMovieDaysDescription =>
      'Koliko dugo film ostaje označen kao nov nakon izlaska. Filmovi iz kina često stižu na poslužitelje neko vrijeme nakon premijere, pa postavite dulje razdoblje nego za epizode.';

  @override
  String get mediaBarNewMovieDetail => 'Prikažite slogan';

  @override
  String get mediaBarNewMovieDetailDescription =>
      'Ispod oznake „Novi film” prikazuje se slogan filma. Ako ga nema, prikazuje se samo oznaka.';

  @override
  String get mediaBarFollowedFirst => 'Prvo praćene serije';

  @override
  String get mediaBarFollowedFirstDescription =>
      'Serije koje ste započeli ili označili kao omiljene prikazuju se prve.';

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
  String get trailerVolume => 'Glasnoća najava';

  @override
  String get trailerVolumeDescription =>
      'Glasnoća reprodukcije najava u medijskoj traci';

  @override
  String get trailerCaptions => 'Titlovi za najave';

  @override
  String get trailerCaptionsDescription =>
      'Prikažite titlove na najavama s platforme YouTube';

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
  String get previewVolume => 'Glasnoća pretpregleda';

  @override
  String get previewVolumeDescription =>
      'Glasnoća reprodukcije pretpregleda medijskih sadržaja na karticama';

  @override
  String get latestMedia => 'Najnoviji mediji';

  @override
  String get recentlyReleased => 'Nedavno objavljeno';

  @override
  String get recentlyReleasedSeriesType =>
      'Sortiranje nedavno objavljenih serija';

  @override
  String get recentlyReleasedSeriesTypeDescription =>
      'Sortirajte retke Nedavno objavljene serije na Početnoj prema datumu emitiranja serije, najnovije sezone ili najnovije epizode';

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
  String get favoriteChannels => 'Omiljeni kanali';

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
  String get continueWatchingDefaultAction => 'Zadana radnja';

  @override
  String get continueWatchingDefaultActionDescription =>
      'Što se događa pri odabiru stavke iz reda „Nastavite gledati” ili „Slijedi”';

  @override
  String get goToDetailsScreen => 'Otvorite pojedinosti';

  @override
  String get playImmediately => 'Reproducirajte odmah';

  @override
  String get nextUpMaxDays => 'Najviše dana u retku Slijedi';

  @override
  String get nextUpMaxDaysDescription =>
      'Koliko dugo serija ostaje u odjeljku Slijedi nakon posljednjeg gledanja';

  @override
  String daysValue(int days) {
    return '$days dana';
  }

  @override
  String get fullScreenRows => 'Prošireni redovi početnog zaslona';

  @override
  String get fullScreenRowsDescription => 'Ograniči na 1 red po zaslonu';

  @override
  String get homeRowsPadding => 'Razmak redaka';

  @override
  String get homeRowsPaddingDescription =>
      'Prilagodite razmak između redova na početnom zaslonu';

  @override
  String get homeRowsPaddingClassic => 'Razmak klasičnih redaka';

  @override
  String get homeRowsPaddingModern => 'Razmak modernih redaka';

  @override
  String get homeRowsGenresAndStudios => 'Žanrovi i studiji';

  @override
  String get homeRowsExternalLists => 'Vanjski popisi';

  @override
  String get homeRowsStreamingServices => 'Usluge streaminga';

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
  String get pinSynced => 'PIN je sinkroniziran';

  @override
  String get pinResetFailed =>
      'PIN na poslužitelju nije bilo moguće poništiti. Ako je i dalje postavljen, zamolite administratora poslužitelja da ga ukloni.';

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
  String get screensaverDuringAudio => 'Prikažite tijekom glazbe i audioknjiga';

  @override
  String get screensaverDuringAudioDescription =>
      'Dopustite pokretanje čuvara zaslona dok se reproducira zvuk kako naslovnice ne bi satima stajale na zaslonu.';

  @override
  String get sleepAfterIdle => 'Dopustite mirovanje televizora nakon';

  @override
  String get sleepAfterIdleDescriptionAndroid =>
      'Zatvorite Moonfin nakon ovoliko vremena bez pritiska tipke kako bi vlastiti čuvar zaslona i mjerač vremena za isključivanje vašeg televizora preuzeli nadzor. Sve pauzirano prvo se zaustavlja kako bi se sačuvala točka nastavka.';

  @override
  String get sleepAfterIdleDescriptionAppleTv =>
      'Nakon toliko vremena bez pritiska tipke, zaslon se prepušta čuvaru zaslona i postavkama mirovanja vašeg Apple TV-a. Moonfin ostaje otvoren pa nastavljate točno tamo gdje ste stali.';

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
  String get screensaverVisualComponents => 'Vizualne komponente';

  @override
  String get screensaverLibraryContent => 'Sadržaj medijateke';

  @override
  String get screensaverBackdrop => 'Pozadina';

  @override
  String get screensaverBackdropBlack => 'Crna';

  @override
  String get screensaverBackdropMoonfin => 'Moonfin';

  @override
  String get screensaverBackdropCalm => 'Mirno';

  @override
  String get screensaverBackdropNeonPulse => 'Neonski puls';

  @override
  String get screensaverBackdropAurora => 'Aurora';

  @override
  String get screensaverAdditionalComponent => 'Dodatna komponenta';

  @override
  String get screensaverComponentMoonfinLogo => 'Logotip Moonfin';

  @override
  String get screensaverComponentRunner => 'Trkač';

  @override
  String get screensaverComponentMovement => 'Pomicanje komponente';

  @override
  String get screensaverComponentPosition => 'Položaj komponente';

  @override
  String get screensaverComponentSize => 'Veličina komponente';

  @override
  String get screensaverSourceLibrariesDefault => 'Sve (zadano)';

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
  String get mdblistWatchingNow => 'Gleda se na servisu MDBList';

  @override
  String watchingNowWatchersCount(int count) {
    return 'Gleda: $count';
  }

  @override
  String watchingNowLiveSummary(String users, String movies, String shows) {
    return '$users trenutačno gleda · $movies filmova · $shows serija';
  }

  @override
  String watchingNowLiveSummaryToday(
    String users,
    String movies,
    String shows,
  ) {
    return '$users gledalo danas · $movies filmova · $shows serija';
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
  String get moonbaseAddress => 'Adresa usluge Moonbase';

  @override
  String get pluginConnected => 'Povezano';

  @override
  String pluginConnectedVersion(String version) {
    return 'Povezano, inačica $version';
  }

  @override
  String get pluginSyncOn => 'Sinkronizacija uključena';

  @override
  String get pluginSyncOff => 'Sinkronizacija isključena';

  @override
  String get syncProfileDescription =>
      'Ovaj se uređaj sinkronizira s profilom koji odaberete dok ne odaberete drugi.';

  @override
  String get profileAppliesEverywhere => 'Primjenjuje se posvuda';

  @override
  String get profileOverridesGlobal => 'Nadjačava opće postavke';

  @override
  String get profileThisDevice => 'Ovaj uređaj';

  @override
  String get profileLoad => 'Učitajte';

  @override
  String get profileLoadSubtitle => 'S poslužitelja na ovaj uređaj';

  @override
  String get profileSaveSubtitle => 'S ovog uređaja na poslužitelj';

  @override
  String resetNamedProfile(String profile) {
    return 'Resetirajte profil $profile';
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
  String get genresAndTags => 'Žanrovi i oznake';

  @override
  String get seerrDiscoveryRows => 'Seerr redovi otkrivanja';

  @override
  String get seerrDiscoverSliders => 'Klizači za otkrivanje (Seerr)';

  @override
  String get yourWatchlist => 'Vaš popis za gledanje';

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
  String get showMissingCollectionItems =>
      'Prikažite stavke koje nedostaju u zbirci';

  @override
  String get showMissingCollectionItemsDesc =>
      'Uključivanje stavki koje nedostaju na stranicama zbirki';

  @override
  String get showSeerrAvailabilityBadges =>
      'Prikažite značke dostupnosti usluge Seerr';

  @override
  String get showSeerrAvailabilityBadgesDescription =>
      'Prikažite status usluge Seerr na plakatima i sezonama u cijeloj aplikaciji';

  @override
  String get seerrBadgeStyle => 'Stil značke';

  @override
  String get seerrBadgeStyleDescription =>
      'Značka postavlja točku servisa Seerr u kut. Baner prikazuje status cijelom širinom vrha plakata.';

  @override
  String get seerrBadgeStyleBadge => 'Značka';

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
  String get seerrNotifyNewMediaTitle => 'Novi dodani sadržaji';

  @override
  String get seerrNotifyNewMediaSubtitle =>
      'Sve novo dodano u medijateku poslužitelja';

  @override
  String get seerrTestNotification => 'Pošaljite probnu obavijest';

  @override
  String get seerrTestNotificationDesc =>
      'Provjera isporuke push obavijesti u aplikaciji i u pozadini';

  @override
  String seerrTestNotificationSentBody(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString uređaja',
      few: '$countString uređaja',
      one: '$countString uređaj',
    );
    return 'Poslano na $_temp0.';
  }

  @override
  String get seerrTestNotificationPushDisabled =>
      'Poslana je obavijest u aplikaciji. Push obavijesti na poslužitelju nisu omogućene.';

  @override
  String get seerrTestNotificationFailed =>
      'Slanje probne obavijesti nije uspjelo';

  @override
  String get seerrPushServerStatus => 'Push obavijesti poslužitelja';

  @override
  String get seerrPushDeviceStatus => 'Push obavijesti uređaja';

  @override
  String get seerrPushDeviceRegistered => 'Registrirano';

  @override
  String get seerrPushDeviceNotRegistered => 'Nije registrirano';

  @override
  String get notificationsTitle => 'Obavijesti';

  @override
  String get notificationsSettingsSubtitle =>
      'Upozorenja s vašeg poslužitelja, tihi sati i povijest';

  @override
  String get notificationsSeerrLink =>
      'Odaberite koja upozorenja o zahtjevima, problemima i medijateci želite primati';

  @override
  String get notificationsLibrarySection => 'Biblioteka';

  @override
  String get notificationsNewEpisodes => 'Nove epizode';

  @override
  String get notificationsNewEpisodesDescription =>
      'Za filmove uvijek stižu obavijesti. Serije koje gledate one su koje ste označili kao omiljeno ili započeli.';

  @override
  String get notificationsNewEpisodesAll => 'Sve serije';

  @override
  String get notificationsNewEpisodesWatching => 'Samo serije koje gledam';

  @override
  String get notificationsRecordings => 'Snimke';

  @override
  String get notificationsRecordingsSubtitle =>
      'Kad zakazano snimanje završi ili ne uspije';

  @override
  String get notificationsOtherSection => 'ostalo';

  @override
  String get quietHours => 'Tihi sati';

  @override
  String get quietHoursSubtitle =>
      'Zadržava obavijesti na telefonu i šalje jedan sažetak kad tihi sati završe';

  @override
  String get quietHoursStart => 'Počinje';

  @override
  String get quietHoursEnd => 'Završava';

  @override
  String get notificationHistory => 'Povijest obavijesti';

  @override
  String notificationHistoryUnread(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString nepročitanih',
      few: '$countString nepročitane',
      one: '$countString nepročitana',
      zero: 'Nema nepročitanih',
    );
    return '$_temp0';
  }

  @override
  String get notificationHistoryEmpty => 'Još nema obavijesti';

  @override
  String testNotificationSent(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString uređaja',
      few: '$countString uređaja',
      one: '$countString uređaj',
    );
    return 'Poslano na $_temp0.';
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
      other: '$countString uređaja više nije registrirano i uklonjeno je.',
      few: '$countString uređaja više nisu registrirana i uklonjena su.',
      one: '$countString uređaj više nije registriran i uklonjen je.',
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
      other: 'Nije bilo moguće kontaktirati $countString uređaja.',
      few: 'Nije bilo moguće kontaktirati $countString uređaja.',
      one: 'Nije bilo moguće kontaktirati $countString uređaj.',
    );
    return '$_temp0';
  }

  @override
  String get testNotificationNoDevices =>
      'Poslana je obavijest u aplikaciji. Nema uređaja registriranih za push obavijesti.';

  @override
  String get notificationChannelGeneral => 'Općenito';

  @override
  String get notificationChannelRequests => 'Novi zahtjevi';

  @override
  String get notificationChannelRequestUpdates => 'Ažuriranja zahtjeva';

  @override
  String get notificationChannelIssues => 'Problemi';

  @override
  String get notificationChannelNewMedia => 'Novi sadržaji';

  @override
  String get notificationChannelReminders => 'Podsjetnici';

  @override
  String get notificationChannelMessages => 'Poruke poslužitelja';

  @override
  String get notificationChannelWatchParty => 'Zajedničko gledanje';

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
    return 'Preuzimanje · $done / $total';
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
  String get seerrWaitingForImport => 'Preuzeto, čeka se uvoz';

  @override
  String get seerrDownloadStalled => 'Zastalo';

  @override
  String get seerrDownloadFailed => 'Preuzimanje nije uspjelo';

  @override
  String get seerrImportBlocked => 'Uvoz blokiran';

  @override
  String get seerrNotFoundYet => 'Još nije pronađeno';

  @override
  String get seerrSearchingIndexers => 'Pretraživanje indeksatora';

  @override
  String seerrNotFoundYetSearched(String when) {
    return 'Još nije pronađeno · pretraženo $when';
  }

  @override
  String get seerrNotAvailableYet => 'Još nije dostupno';

  @override
  String seerrAvailableOn(String date) {
    return 'Dostupno $date';
  }

  @override
  String seerrNextEpisodeOn(String date) {
    return 'Sljedeća epizoda $date';
  }

  @override
  String get seerrGetDifferentRelease => 'Potražite drugo izdanje';

  @override
  String seerrGetDifferentReleaseConfirm(String service, String release) {
    return '$service će ukloniti izdanje $release iz klijenta za preuzimanje, blokirati ga da se ponovno ne preuzme te potražiti drugo izdanje.';
  }

  @override
  String seerrGetDifferentReleaseDone(String service) {
    return 'Uklonjeno. $service traži drugo izdanje.';
  }

  @override
  String get seerrGetDifferentReleaseFailed =>
      'Nije moguće ukloniti preuzimanje';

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
  String get requestMore4k => 'Zatražite još u 4K';

  @override
  String get request => 'Zahtjev';

  @override
  String get request4k => 'Zatražite 4K';

  @override
  String get requested4k => '4K zatraženo';

  @override
  String get cancelRequest => 'Otkaži zahtjev';

  @override
  String get cancelRequest4k => 'Otkažite zahtjev za 4K';

  @override
  String get playInMoonfin => 'Igrajte u Moonfin';

  @override
  String get requestedByLabel => 'Zatražio/la';

  @override
  String requestedByName(String name) {
    return 'Zatražio/la: $name';
  }

  @override
  String get manageRequests => 'Upravljajte zahtjevima';

  @override
  String get watchlist => 'Popis za gledanje';

  @override
  String get onWatchlist => 'Na popisu za gledanje';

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
  String get removeRequest => 'Uklonite zahtjev';

  @override
  String removeFailedRequestForTitle(String title) {
    return 'Vaš neuspjeli zahtjev za naslov „$title” bit će obrisan. Možete ga ponovno zatražiti kasnije.';
  }

  @override
  String get removeFailedRequestRefused =>
      'Zahtjev nije uklonjen. Ponovno je pokrenut ili je njegov dio već pristigao.';

  @override
  String removeOthersFailedRequestForTitle(String title, String name) {
    return 'Neuspjeli zahtjev korisnika $name za naslov „$title” bit će obrisan. Moći će ga ponovno zatražiti kasnije.';
  }

  @override
  String get removeFailedRequestError =>
      'Nije moguće ukloniti zahtjev. Pokušajte ponovno.';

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
    return 'Zatražite 4K: $type';
  }

  @override
  String get submitRequest => 'Pošalji zahtjev';

  @override
  String get allSeasons => 'Sva godišnja doba';

  @override
  String get seerrSeriesContinuing =>
      'Serija je u tijeku · Buduće sezone mogu se zatražiti';

  @override
  String get seerrSeriesMatchDescription =>
      'Nismo uspjeli automatski povezati ovu seriju. Odaberite odgovarajuću u nastavku.';

  @override
  String get seerrSeriesNoMatch =>
      'Nismo uspjeli pronaći podudaranje za ovu seriju pa je nije moguće zatražiti.';

  @override
  String get seerrSeriesMatchFailed =>
      'Sonarr nije mogao pronaći podudaranje za ovu seriju ili nije dostupan. Pokušajte ponovno ili provjerite seriju na usluzi Seerr.';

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
  String get issueTypeMetadata => 'Pojedinosti ili slike';

  @override
  String get issueTypeVersion => 'Pogrešna verzija ili izdanje';

  @override
  String get issueDetailsOptional => 'Pojedinosti (neobavezno)';

  @override
  String get issueDetailsRequiredHint =>
      'Opišite problem kako biste ga prijavili pod „Ostalo”.';

  @override
  String issueDetailsTooLong(int max) {
    return 'Unesite najviše $max znakova.';
  }

  @override
  String get issueReportPrivate =>
      'Samo vi i administratori možete vidjeti vašu prijavu.';

  @override
  String get issueReportSharedWithTracker =>
      'Samo vi i administratori možete vidjeti vašu prijavu u sustavu Silo. Prijava se, zajedno s vašim imenom, šalje i u sustav za praćenje problema koji administratori koriste.';

  @override
  String get issueReported => 'Problem je prijavljen';

  @override
  String get issueStatusDismissed => 'Odbačeno';

  @override
  String issueReportCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count prijava',
      few: '$count prijave',
      one: '$count prijava',
    );
    return '$_temp0';
  }

  @override
  String reportedByNameAndOthers(String name, int count) {
    return 'Prijavili: $name i još $count';
  }

  @override
  String get issueCommentSharedWithTracker =>
      'Komentari se također šalju u sustav za praćenje problema koji koriste administratori vašeg poslužitelja.';

  @override
  String get withdrawIssueAction => 'Povucite prijavu';

  @override
  String get withdrawIssueConfirm =>
      'Povući ovaj problem? Vaša prijava i komentari bit će obrisani.';

  @override
  String get deleteSiloIssueConfirm =>
      'Obrisati ovaj problem? Njegove prijave i vremenska crta bit će obrisane. Eventualna kopija u sustavu za praćenje problema ostaje.';

  @override
  String get issueReportDisabled =>
      'Prijave problema isključene su na ovom poslužitelju.';

  @override
  String get issueReportUnavailable => 'Ovaj naslov vam više nije dostupan.';

  @override
  String get issueReportQuota =>
      'Imate previše otvorenih prijava. Moći ćete prijaviti nove kad se neke riješe.';

  @override
  String get issueReportLater =>
      'Trenutačno ne možete prijaviti više problema. Pokušajte ponovno kasnije.';

  @override
  String get issueReportFailed =>
      'Nije moguće prijaviti ovaj problem. Pokušajte ponovno.';

  @override
  String get issueActionFailed =>
      'Nije moguće ažurirati ovaj problem. Pokušajte ponovno.';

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
      'TV uživo zahtijeva Emby Premiere. Bez njega poslužitelj ne uvozi kanale niti išta snima.';

  @override
  String get adminPremiereNoteBackups =>
      'Backup & Restore zahtijeva Emby Premiere nakon isteka probnog razdoblja.';

  @override
  String get adminGeneralRunAtStartup =>
      'Pokretanje poslužitelja pri podizanju sustava';

  @override
  String get adminGeneralLaunchWebApp =>
      'Otvaranje web-aplikacije u pregledniku pri pokretanju poslužitelja';

  @override
  String get adminGeneralBannerText => 'Tekst banera na početnom zaslonu';

  @override
  String get adminGeneralBannerTextHelp =>
      'Prikazuje se svim korisnicima na početnom zaslonu';

  @override
  String get adminGeneralSectionMaintenance => 'Način održavanja';

  @override
  String get adminGeneralMaintenanceMode =>
      'Prebacuje poslužitelj u način održavanja';

  @override
  String get adminGeneralMaintenanceModeHelp =>
      'Korisnici vide samo poruku o održavanju.';

  @override
  String get adminGeneralMaintenanceMessage => 'Poruka o održavanju';

  @override
  String get adminGeneralMaintenanceMessageHelp =>
      'Ostavite prazno za opću poruku na jeziku svakog korisnika.';

  @override
  String get adminGeneralSectionUpdates => 'Automatska ažuriranja';

  @override
  String get adminGeneralAutoUpdate => 'Automatski ažurira poslužitelj';

  @override
  String get adminGeneralAutoRestart =>
      'Automatski ponovno pokreće poslužitelj za primjenu ažuriranja';

  @override
  String get adminGeneralAutoRestartHelp =>
      'Poslužitelj se ponovno pokreće samo dok nema aktivnih korisnika.';

  @override
  String adminTaskTriggerSystemEvent(String event) {
    return 'Nakon događaja sustava ($event)';
  }

  @override
  String get adminPluginNeedsPremiere =>
      'Zahtijeva Emby Premiere nakon 14-dnevnog besplatnog probnog razdoblja';

  @override
  String get adminEmbyBackupsHelp =>
      'Emby izrađuje sigurnosne kopije putem svog dodatka Backup & Restore.';

  @override
  String get adminEmbyBackupsNoPlugin =>
      'Dodatak Backup & Restore nije instaliran. Instalirajte ga iz kataloga dodataka kako biste izradili sigurnosnu kopiju ovog poslužitelja.';

  @override
  String get adminEmbyBackupNow => 'Izradite sigurnosnu kopiju sada';

  @override
  String get adminEmbyFullBackup => 'Potpuna sigurnosna kopija';

  @override
  String get adminEmbyLightBackups => 'Sigurnosne kopije baze podataka';

  @override
  String adminEmbyBackupServerVersion(String version) {
    return 'Emby $version';
  }

  @override
  String adminEmbyRestoreConfirm(String name) {
    return 'Vratiti sigurnosnu kopiju $name? Time se zamjenjuju medijateke, postavke, korisnici i lozinke ovog poslužitelja, a po završetku se poslužitelj isključuje. Možda ćete ga morati sami ponovno pokrenuti.';
  }

  @override
  String get adminEmbyRestoreServerId => 'Vraćanje ID-a poslužitelja';

  @override
  String get adminEmbyRestoreServerIdHelp =>
      'Isključite ovo kada vraćate istu sigurnosnu kopiju na više poslužitelja.';

  @override
  String get adminEmbyRestoreShuttingDown =>
      'Vraćanje je završeno i poslužitelj se isključuje. Pokrenite ga ponovno ako se sam ne pokrene.';

  @override
  String get adminHiddenRemotely =>
      'Sakrijte sa zaslona za prijavu pri udaljenom povezivanju';

  @override
  String get adminHiddenFromUnusedDevices =>
      'Sakrijte sa zaslona za prijavu na uređajima na kojima se korisnik nikad nije prijavio';

  @override
  String get adminSimultaneousStreamLimitHelp =>
      'Ograničava broj videozapisa koje ovaj korisnik može istodobno reproducirati.';

  @override
  String get adminUnlimited => 'Neograničeno';

  @override
  String get adminAutoRemoteQuality => 'Automatska udaljena kvaliteta (Mbps)';

  @override
  String get adminAutoRemoteQualityHelp =>
      'Koristi se pri udaljenom povezivanju kada je reproduktor postavljen na automatsku kvalitetu. Ostavite prazno za automatsko prepoznavanje.';

  @override
  String get adminAllowCameraUpload => 'Dopustite učitavanje s kamere';

  @override
  String get adminAllowSubtitleDownloading => 'Dopustite preuzimanje titlova';

  @override
  String get adminAllowMediaConversion =>
      'Dopustite pretvaranje medijskih datoteka';

  @override
  String get adminAllowSyncTranscoding =>
      'Dopustite preuzimanja koja zahtijevaju transkodiranje';

  @override
  String get adminAllowSharingPersonalItems =>
      'Dopustite dijeljenje popisa za reprodukciju s drugim korisnicima';

  @override
  String get adminAllowPreferenceAccess =>
      'Dopustite promjenu vlastite lozinke i slike profila';

  @override
  String get adminTagMode => 'Način rada s oznakama';

  @override
  String get adminEmbyConnect => 'Emby Povežite se';

  @override
  String get adminEmbyConnectUser =>
      'Korisničko ime ili e-pošta za Emby Connect';

  @override
  String get adminEmbyConnectHelp =>
      'Omogućuje ovom korisniku da se prijavi iz bilo koje aplikacije Emby bez poznavanja adrese poslužitelja.';

  @override
  String get adminEmbyConnectLink => 'Povežite';

  @override
  String get adminEmbyConnectUnlink => 'Prekinite vezu';

  @override
  String get adminEmbyConnectLinked => 'Povezano s uslugom Emby Connect';

  @override
  String get adminEmbyConnectPending =>
      'Pozivnica je poslana. Povezivanje će se uspostaviti čim je korisnik prihvati.';

  @override
  String get adminEmbyConnectUnlinked =>
      'Veza s uslugom Emby Connect uklonjena';

  @override
  String get adminEmbyConnectNotFound =>
      'Ne postoji račun za Emby Connect s tim korisničkim imenom ili adresom e-pošte.';

  @override
  String get adminLibImportPlaylists => 'Uvoz datoteka popisa za reprodukciju';

  @override
  String get adminLibExcludeFromSearch =>
      'Izuzimanje iz globalnog pretraživanja';

  @override
  String get adminLibForcedSubtitlesOnly =>
      'Preuzimanje samo prisilnih titlova';

  @override
  String get adminLibImportCollections =>
      'Uvoz zbirki iz izvora za preuzimanje metapodataka';

  @override
  String get adminLibThumbnailInterval => 'Interval sličica za pretpregled';

  @override
  String adminLibThumbnailEverySeconds(int count) {
    return 'Svakih $count sekundi';
  }

  @override
  String get adminLibThumbnailAtChapters => 'Na oznakama poglavlja';

  @override
  String get adminLibSaveThumbnailsWithMedia =>
      'Spremite sličice pretpregleda u medijske mape';

  @override
  String get adminLibrarySectionMarkers => 'Oznake uvoda';

  @override
  String get adminLibIntroDetection => 'Otkrivanje uvoda';

  @override
  String get adminLibIntroDetectionDuringScan =>
      'Otkrivanje uvoda tijekom skeniranja medijateke';

  @override
  String get adminProviderEmbyGuide => 'Podaci programskog vodiča Emby';

  @override
  String get adminLiveTvEmbyGuideSelectLineup =>
      'Odaberite ponudu kanala. Ako nijedna nije na popisu, provjerite poštanski broj. Za ponude je potreban Emby Premiere.';

  @override
  String get adminLiveTvWakeServer => 'Probudite poslužitelj za snimanja';

  @override
  String get adminDrawerLiveTvChannels => 'Kanali za TV uživo';

  @override
  String get adminPageDescLiveTvChannels =>
      'Uključite i isključite kanale te postavite njihov redoslijed';

  @override
  String get adminLiveTvChannelsEmpty =>
      'Još nema kanala. Prikazat će se ovdje nakon što se postavi tuner i poslužitelj uveze njegove kanale.';

  @override
  String get adminTranscodingHwaAdvanced => 'Napredno';

  @override
  String get adminTranscodingHwaHelp =>
      'Napredni način omogućuje vam odabir i određivanje redoslijeda hardverskih kodeka.';

  @override
  String get adminTranscodingHwDecoders => 'Preferirani hardverski dekoderi';

  @override
  String get adminTranscodingHwEncoders => 'Preferirani hardverski koderi';

  @override
  String get adminTranscodingTempPathHelp =>
      'Mjesto gdje transkoder čuva radne datoteke. Ostavite prazno kako bi se koristila podatkovna mapa poslužitelja.';

  @override
  String get adminTranscodingThrottleHelp =>
      'Usporava transkodiranje kad se dovoljno podataka međuspremi kako bi se smanjilo opterećenje CPU-a.';

  @override
  String get adminTranscodingDownmixHelp =>
      'Povećava glasnoću pri miksanju zvuka na manje kanala. Vrijednost 1 zadržava izvornu glasnoću.';

  @override
  String get adminTranscodingFontExtraction =>
      'Dopustite izdvajanje fontova u hodu';

  @override
  String get adminTranscodingMaxResolution =>
      'Maksimalna razlučivost transkodiranja';

  @override
  String get adminTranscodingMaxResolutionHelp =>
      'Ograničenje za svako transkodiranje, bez obzira na kvalitetu koju aplikacija zatraži.';

  @override
  String get adminTranscodingToneMapSoftware =>
      'Mapiranje tonova pri softverskom transkodiranju';

  @override
  String get adminTranscodingToneMapHardware =>
      'Mapiranje tonova pri hardverskom transkodiranju';

  @override
  String get adminTranscodingToneMapHelp =>
      'Sprječava da HDR videozapis pri transkodiranju izgleda tamno i isprano.';

  @override
  String get adminNetworkingLocalAddress => 'Lokalna IP adresa';

  @override
  String get adminNetworkingLocalAddressHelp =>
      'Lokalna adresa koju poslužitelj šalje aplikacijama. Ostavite prazno za automatsko otkrivanje.';

  @override
  String get adminNetworkingBehindProxy => 'HTTPS-om upravlja obrnuti proxy';

  @override
  String get adminNetworkingExternalDomain => 'Vanjska domena';

  @override
  String get adminNetworkingExternalDomainHelp =>
      'Domena ili dinamički DNS naziv za udaljene veze, bez protokola ili porta. Potrebno je za prilagođeni certifikat.';

  @override
  String get adminNetworkingUpnp => 'Omogućite automatsko mapiranje portova';

  @override
  String get adminNetworkingUpnpHelp =>
      'Pokušava mapirati javni port na lokalni port pomoću UPnP-a. Neki usmjerivači to ne podržavaju.';

  @override
  String get adminNetworkingProxyHeaders =>
      'Čitajte zaglavlja proxyja za adrese klijenata';

  @override
  String get adminNetworkingProxyHeadersHelp =>
      'Koristi zaglavlja poput X-Forwarded-For za pronalaženje adrese svakog klijenta. Uključite ovu opciju samo iza obrnutog proxyja.';

  @override
  String get adminNetworkingProxyHeadersRemote =>
      'Samo kad sadrže udaljene adrese';

  @override
  String get adminNetworkingIpv4Only => 'Koristite IPv4 za odlazne zahtjeve';

  @override
  String get adminNetworkingIpv4OnlyHelp =>
      'Za slučajeve kad pružatelji metapodataka i druge usluge nisu dostupni putem protokola IPv6.';

  @override
  String get adminOnePerLine => 'Jedan unos po retku';

  @override
  String get adminStreamingStreamLimit =>
      'Maksimalan broj istodobnih videoprijenosa';

  @override
  String get adminStreamingStreamLimitHelp =>
      'Koliko se videozapisa može reproducirati istodobno na poslužitelju. 0 znači bez ograničenja.';

  @override
  String get adminSyncJobsConversions => 'Zadaci pretvaranja';

  @override
  String get adminSyncJobsDownloads => 'Zadaci preuzimanja';

  @override
  String get adminSyncJobsEmpty => 'Nema zadataka';

  @override
  String get adminSyncJobCancel => 'Otkažite zadatak';

  @override
  String adminSyncJobCancelConfirm(String name) {
    return 'Želite li otkazati zadatak $name i ukloniti ga s popisa?';
  }

  @override
  String get adminSyncJobConverting => 'Pretvaranje u tijeku';

  @override
  String get adminSyncJobReady => 'Spremno za prijenos';

  @override
  String get adminSyncJobTransferring => 'Prijenos u tijeku';

  @override
  String get adminSyncJobCompletedWithError => 'Dovršeno s pogreškama';

  @override
  String adminSyncJobItemCount(int count) {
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
  String get adminDrawerDatabase => 'Baza podataka';

  @override
  String get adminPageDescDatabase => 'Veličina predmemorije i održavanje';

  @override
  String get adminDatabaseWarning =>
      'Ovo su napredne postavke. Ostavite ih na zadanim vrijednostima ako nemate razloga mijenjati ih.';

  @override
  String get adminDatabaseCacheSize =>
      'Veličina predmemorije baze podataka (MB)';

  @override
  String get adminDatabaseCacheSizeHelp =>
      'Koliki dio svake datoteke baze podataka poslužitelj drži u memoriji. Veća vrijednost može ubrzati poslužitelj. Stupa na snagu nakon ponovnog pokretanja.';

  @override
  String get adminDatabaseOptimize =>
      'Optimizirajte bazu podataka pri isključivanju poslužitelja';

  @override
  String get adminDatabaseOptimizeHelp =>
      'Obično ne čini ništa, ali povremeno pokreće analizu koja poboljšava upite poslužitelja. Isključivanje može potrajati dulje.';

  @override
  String get adminDatabaseAnalysisLimit =>
      'Ograničenje broja redaka za analizu';

  @override
  String get adminDatabaseAnalysisLimitHelp =>
      'Koliko otprilike redaka svakog indeksa čita korak optimizacije. Više redaka daje bolje rezultate, ali može usporiti isključivanje.';

  @override
  String get adminDatabaseVacuum =>
      'Sažmite bazu podataka pri sljedećem pokretanju';

  @override
  String get adminDatabaseVacuumHelp =>
      'Ponovno izrađuje datoteku baze podataka kako bi zauzimala najmanje prostora, što može poboljšati performanse. Poslužitelj se ne može koristiti dok se to izvršava i ne prikazuje napredak, pa ga nemojte prisilno zatvarati. Opcija se sama isključuje nakon tog pokretanja.';

  @override
  String get adminDrawerCinemaIntros => 'Kino uvodi';

  @override
  String get adminPageDescCinemaIntros => 'Najave i uvodi prije reprodukcije';

  @override
  String get adminCinemaIntrosPlayBefore => 'Reproducirajte uvode prije';

  @override
  String get adminCinemaIntrosUpcoming =>
      'Uključite najave novih i nadolazećih filmova';

  @override
  String get adminCinemaIntrosOlder => 'Uključite najave starijih filmova';

  @override
  String get adminCinemaIntrosLibrary =>
      'Uključite najave filmova iz mojih medijateka';

  @override
  String get adminCinemaIntrosLibraryHelp =>
      'Zahtijeva postavljene lokalne najave.';

  @override
  String get adminCinemaIntrosCount => 'Broj najava za reprodukciju';

  @override
  String get adminCinemaIntrosParental => 'Pametni roditeljski nadzor';

  @override
  String get adminCinemaIntrosParentalHelp =>
      'Odabire samo najave s istom ili nižom dobnom oznakom od sadržaja koji se gleda.';

  @override
  String get adminCinemaIntrosUnwatchedOnly =>
      'Reproducirajte uvode samo prije nepogledanog sadržaja';

  @override
  String get adminCinemaIntrosSimilarOnly =>
      'Reproducirajte samo najave slične sadržaju koji se gleda';

  @override
  String get adminCinemaIntrosSimilarOnlyHelp =>
      'Na temelju zajedničkih žanrova, oznaka, studija i slično.';

  @override
  String get adminCinemaIntrosCustom => 'Prilagođeni uvodi';

  @override
  String get adminCinemaIntrosCustomPath => 'Mapa prilagođenih uvoda';

  @override
  String get adminCinemaIntrosCustomPathHelp =>
      'Mapa s videozapisima. Jedan se odabire nasumično i reproducira nakon najava.';

  @override
  String get adminCinemaIntrosCodecPath => 'Mapa uvoda za kodeke';

  @override
  String get adminCinemaIntrosCodecPathHelp =>
      'Mapa s videozapisima. Prije glavnog filma reproducira se videozapis čiji se naziv datoteke podudara s videokodekom, kodekom zvuka, profilom zvuka ili oznakom.';

  @override
  String get adminDrawerDlna => 'DLNA';

  @override
  String get adminPageDescDlna => 'Play To i DLNA poslužitelj';

  @override
  String get adminDlnaPlayTo => 'Omogućite DLNA Play To';

  @override
  String get adminDlnaPlayToHelp =>
      'Emby može pronaći uređaje na vašoj mreži i upravljati njima na daljinu.';

  @override
  String get adminDlnaServer => 'Omogućite DLNA poslužitelj';

  @override
  String get adminDlnaServerHelp =>
      'Omogućuje poslužitelju strujanje medija na DLNA uređaje.';

  @override
  String get adminDlnaDefaultUser => 'Zadani korisnik';

  @override
  String get adminDlnaDefaultUserHelp =>
      'Čije medijateke vide povezani uređaji. Profil uređaja može nadjačati ovu postavku.';

  @override
  String get adminDlnaDebugLog =>
      'Omogućite DLNA zapisivanje za otklanjanje pogrešaka';

  @override
  String get adminDlnaDebugLogHelp =>
      'Stvara velike datoteke zapisnika. Uključite ovu opciju samo tijekom otklanjanja pogrešaka.';

  @override
  String get adminDrawerCameraUpload => 'Prijenos s kamere';

  @override
  String get adminPageDescCameraUpload =>
      'Mjesto spremanja fotografija s telefona';

  @override
  String get adminCameraUploadPath => 'Mapa za prijenos s kamere';

  @override
  String get adminCameraUploadPathHelp =>
      'Ostavite prazno za upotrebu zadane mape. Prilagođenu mapu također treba dodati kao medijateku.';

  @override
  String get adminCameraUploadSubfolders => 'Stvorite podmapu za svaki uređaj';

  @override
  String get adminDrawerConversions => 'Pretvaranja';

  @override
  String get adminPageDescConversions => 'Pretvoreni mediji i preuzimanja';

  @override
  String get adminConversionsTempPath => 'Mapa privremenih datoteka';

  @override
  String get adminConversionsTempPathHelp =>
      'Mjesto na kojem se mediji čuvaju tijekom pretvaranja.';

  @override
  String get adminConversionsFullSpeed => 'Pretvarajte punom brzinom';

  @override
  String get adminConversionsFullSpeedHelp =>
      'Pretvaranja se prema zadanim postavkama izvode sporo radi manjeg opterećenja.';

  @override
  String get adminDrawerPremiere => 'Emby Premiere';

  @override
  String get adminPageDescPremiere => 'Status licence i ključ';

  @override
  String get adminPremiereActive => 'Premiere je aktivan na ovom poslužitelju.';

  @override
  String get adminPremiereInactive =>
      'Ovaj poslužitelj nema ključ za Premiere.';

  @override
  String get adminPremiereKeyInvalid =>
      'Ključ je postavljen, ali nije aktivan. Možda je pogrešno upisan ili je istekao.';

  @override
  String get adminPremiereCurrentKey => 'Trenutačni ključ';

  @override
  String get adminPremiereNewKey => 'Novi ključ';

  @override
  String get adminPremiereNewKeyHint =>
      'Zalijepite ključ iz poruke e-pošte za Emby Premiere.';

  @override
  String get adminPremiereSaveKey => 'Spremite ključ';

  @override
  String get adminPremiereRemoveKey => 'Uklonite ključ';

  @override
  String get adminPremiereKeyRejected =>
      'Emby je spremio ključ, ali ga nije prihvatio.';

  @override
  String get adminPremiereLoadFailed =>
      'Nije moguće učitati status pretplate Premiere';

  @override
  String get embyPremiereRequiredTitle => 'Potreban je Emby Premiere';

  @override
  String get embyPremiereRequiredBody =>
      'Za ovo je na poslužitelju potrebna aktivna pretplata na Emby Premiere.';

  @override
  String get embyPremiereRequiredSaveBody =>
      'Za ovo je potrebna aktivna pretplata na Emby Premiere. Emby će zadržati postavku, ali je neće koristiti dok Premiere ne bude aktivan.';

  @override
  String get embyPremiereLearnMore => 'Saznajte više';

  @override
  String get embyPremiereSaveAnyway => 'Svejedno spremite';

  @override
  String get embyPremiereEnterKey => 'Unesite ključ';

  @override
  String get adminPremiereNote =>
      'Zahtijeva Emby Premiere. Poslužitelj će zadržati ovu postavku, ali je neće koristiti dok Premiere ne bude aktivan.';

  @override
  String adminExternalIdLabel(String name) {
    return 'ID za $name';
  }

  @override
  String get adminExternalIdTypePerson => 'Osoba';

  @override
  String get adminExternalIdTypeArtist => 'Izvođač';

  @override
  String get adminExternalIdTypeAlbumArtist => 'Izvođač albuma';

  @override
  String get adminExternalIdTypeOtherArtist => 'Drugi izvođač';

  @override
  String get adminExternalIdTypeReleaseGroup => 'Grupa izdanja';

  @override
  String get adminExternalIdTypeBook => 'Knjiga';

  @override
  String get adminPlaybackHwAccelWarning =>
      'Hardversko ubrzanje može biti nestabilno na nekim sustavima. Održavajte operacijski sustav i upravljačke programe za grafiku ažurnima te vratite ovu postavku na „Ništa” ako se videozapis prestane reproducirati.';

  @override
  String get adminLibMetadataChangeHelp =>
      'Promjene postavki metapodataka odnose se na novi sadržaj. Za ažuriranje postojećeg sadržaja osvježite ga sa stranice s detaljima ili osvježite medijateku.';

  @override
  String get adminLibFetcherSettings => 'Postavke dohvaćanja';

  @override
  String adminLibImageOptionsTitle(String type) {
    return 'Mogućnosti slika za $type';
  }

  @override
  String get adminLibFetchImages => 'Dohvaćanje slika';

  @override
  String get adminLibMaxBackdrops => 'Najveći broj pozadinskih slika po stavci';

  @override
  String get adminLibMinBackdropWidth =>
      'Najmanja širina pozadinske slike za preuzimanje';

  @override
  String get adminImageTypeArt => 'Clearart';

  @override
  String get adminImageTypeBox => 'Omot';

  @override
  String get adminImageTypeBoxRear => 'Omot (poleđina)';

  @override
  String get adminImageTypeDisc => 'Disk';

  @override
  String get adminImageTypeMenu => 'Izbornik';

  @override
  String get adminActivityMediaDetails => 'Pojedinosti o mediju';

  @override
  String get adminNetworkingOtherPublishedUriHint =>
      'npr. 192.168.1.0/24=http://192.168.1.5:8096';

  @override
  String get adminMetadataFieldOriginalLanguage => 'Izvorni jezik';

  @override
  String get adminMetadataFieldDateAdded => 'Datum dodavanja';

  @override
  String get adminMetadataFieldArtists => 'Izvođači';

  @override
  String get adminMetadataFieldAlbumArtists => 'Izvođači albuma';

  @override
  String get adminMetadataFieldAlbum => 'Album';

  @override
  String get adminMetadataFieldSeriesName => 'Naziv serije';

  @override
  String get adminMetadataFieldEpisodeNumber => 'Broj epizode';

  @override
  String get adminMetadataFieldSeasonNumber => 'Broj sezone';

  @override
  String get adminMetadataFieldTrackNumber => 'Broj zapisa';

  @override
  String get adminMetadataFieldDiscNumber => 'Broj diska';

  @override
  String get adminMetadataFieldAirTime => 'Vrijeme emitiranja';

  @override
  String get adminMetadataFieldRuntime => 'Trajanje u minutama';

  @override
  String get adminMetadataFieldPlaceOfBirth => 'Mjesto rođenja';

  @override
  String get adminMetadataFieldBirthDate => 'Datum rođenja';

  @override
  String get adminMetadataFieldBirthYear => 'Godina rođenja';

  @override
  String get adminMetadataFieldDeathDate => 'Datum smrti';

  @override
  String get adminMetadataFieldAspectRatio => 'Izvorni omjer slike';

  @override
  String get adminMetadataFieldAirsBeforeSeason => 'Emitira se prije sezone';

  @override
  String get adminMetadataFieldAirsAfterSeason => 'Emitira se nakon sezone';

  @override
  String get adminMetadataFieldAirsBeforeEpisode => 'Emitira se prije epizode';

  @override
  String get adminMetadataNamesHelp =>
      'Više naziva odvojite točkom sa zarezom.';

  @override
  String get adminMetadataSectionRatings => 'Ocjene';

  @override
  String get adminMetadataItemLocked =>
      'Metapodaci ove stavke su zaključani. Otključajte ih prije identifikacije.';

  @override
  String get adminMetadataNameOrIdRequired => 'Unesite naziv ili vanjski ID.';

  @override
  String get adminLibMetadataReaders => 'Čitači metapodataka';

  @override
  String adminLibSimilarProvidersFor(String type) {
    return 'Pružatelji sličnih stavki: $type';
  }

  @override
  String get adminLibMediaSegmentProviders => 'Pružatelji medijskih segmenata';

  @override
  String get adminLibEnableLibrary => 'Omogućite medijateku';

  @override
  String get adminLibEnableLibraryHelp =>
      'Ako onemogućite medijateku, bit će skrivena u svim korisničkim prikazima.';

  @override
  String get adminLibSaveLyricsWithMedia =>
      'Spremanje tekstova pjesama u mape medija';

  @override
  String get adminLibUseCustomTagDelimiters =>
      'Koristite prilagođeni razdjelnik oznaka';

  @override
  String get adminLibCustomTagDelimiters => 'Prilagođeni razdjelnik oznaka';

  @override
  String get adminLibCustomTagDelimitersHelp =>
      'Znakovi koji se koriste kao razdjelnici oznaka.';

  @override
  String get adminLibDelimiterWhitelist => 'Popis dopuštenih razdjelnika';

  @override
  String get adminLibDelimiterWhitelistHelp =>
      'Stavke koje se izuzimaju iz razdvajanja oznaka, po jedna u retku.';

  @override
  String get adminLibDownloadLanguages => 'Jezici za preuzimanje';

  @override
  String get adminLibraryFolderRequired =>
      'Dodajte barem jednu mapu u ovu medijateku.';

  @override
  String get adminRenameLibraryWarning =>
      'Preimenovanjem medijateke gube se svi njezini metapodaci. Nastavite oprezno.';

  @override
  String adminDeleteLibraryConfirm(String name) {
    return 'Želite li ukloniti medijateku „$name”? Datoteke na disku neće biti obrisane.';
  }

  @override
  String get adminDeleteLibraryLocations =>
      'Ove lokacije medija bit će uklonjene iz medijateke:';

  @override
  String get adminRefreshMode => 'Način osvježavanja';

  @override
  String get adminRefreshModeScan => 'Skeniranje novih i ažuriranih datoteka';

  @override
  String get adminRefreshModeMissing => 'Traženje nedostajućih metapodataka';

  @override
  String get adminReplaceTrickplayImages =>
      'Zamjena postojećih trickplay slika';

  @override
  String get adminRefreshDialogHelp =>
      'Metapodaci se osvježavaju prema postavkama i internetskim uslugama omogućenima na nadzornoj ploči.';

  @override
  String adminActivityCount(String shown, String total) {
    return '$shown od $total';
  }

  @override
  String get adminLiveTvTabSources => 'Tuneri i programski vodič';

  @override
  String get adminLiveTvTabRecordings => 'Snimke';

  @override
  String get adminLiveTvAddTuner => 'Dodajte tuner';

  @override
  String get adminLiveTvEditTuner => 'Uredite tuner';

  @override
  String get adminLiveTvTunerType => 'Vrsta tunera';

  @override
  String get adminLiveTvDetectDevices => 'Pronađite moje uređaje';

  @override
  String get adminLiveTvNoNewDevices => 'Nisu pronađeni novi uređaji';

  @override
  String get adminLiveTvDrmNote => 'Kanali zaštićeni DRM-om neće biti uvezeni.';

  @override
  String get adminLiveTvTunerSaved => 'Tuner je spremljen';

  @override
  String get adminLiveTvDeleteTuner => 'Obrišite tuner';

  @override
  String get adminLiveTvDeleteTunerConfirm =>
      'Jeste li sigurni da želite obrisati ovaj tuner?';

  @override
  String get adminLiveTvDeleteProvider =>
      'Obrišite pružatelja programskog vodiča';

  @override
  String get adminLiveTvDeleteProviderConfirm =>
      'Jeste li sigurni da želite obrisati ovog pružatelja programskog vodiča?';

  @override
  String get adminLiveTvProviderSaved =>
      'Pružatelj programskog vodiča je spremljen';

  @override
  String get adminLiveTvAddProvider => 'Dodajte pružatelja';

  @override
  String get adminLiveTvRefreshGuide => 'Osvježite podatke programskog vodiča';

  @override
  String get adminLiveTvMapChannels => 'Mapirajte kanale';

  @override
  String get adminLiveTvNoTunerChannels => 'Nisu pronađeni kanali tunera';

  @override
  String get adminLiveTvXmltvPathHelp =>
      'Putanja ili URL do XMLTV datoteke. Poslužitelj je čita i provjerava ima li ažuriranja. Odgovorni ste za izradu i ažuriranje datoteke.';

  @override
  String adminLiveTvSdCreateAccount(String url) {
    return 'Izradite račun na adresi $url';
  }

  @override
  String get adminLiveTvSdSignIn => 'Prijavite se';

  @override
  String get adminLiveTvSdLineup => 'Popis kanala';

  @override
  String get adminLiveTvSdSelectLineup =>
      'Odaberite popis kanala. Ako nijedan nije naveden, provjerite korisničko ime, lozinku i poštanski broj.';

  @override
  String get adminLiveTvGuideDays =>
      'Broj dana za preuzimanje podataka programskog vodiča';

  @override
  String get adminLiveTvGuideDaysHelp =>
      'Više dana omogućuje vam planiranje unaprijed i pregled većeg broja emisija, ali preuzimanje traje dulje. Automatski odabir određuje vrijednost na temelju broja kanala.';

  @override
  String get adminLiveTvRecordingPath => 'Zadana putanja za snimke';

  @override
  String get adminLiveTvRecordingPathHelp =>
      'Mjesto spremanja snimaka. Ako je polje prazno, koristi se mapa programskih podataka poslužitelja.';

  @override
  String get adminLiveTvStartWhenPossible => 'Započnite kad je moguće';

  @override
  String get adminLiveTvStopWhenPossible => 'Zaustavite kad je moguće';

  @override
  String get adminLiveTvMinutesBefore => 'minuta prije';

  @override
  String get adminLiveTvMinutesAfter => 'minuta poslije';

  @override
  String get adminLiveTvSectionGuide => 'Podaci programskog vodiča';

  @override
  String get adminLiveTvSectionDefaultRecording => 'Zadane postavke snimanja';

  @override
  String get adminLiveTvSectionMetadata => 'Metapodaci snimanja';

  @override
  String adminUserLastActivity(String time) {
    return 'Posljednja aktivnost $time';
  }

  @override
  String get adminCurrentPassword => 'Trenutačna lozinka';

  @override
  String get adminChannelAccess => 'Pristup kanalima';

  @override
  String get adminDeviceAccess => 'Pristup uređajima';

  @override
  String get adminDeleteFromAllLibraries => 'Sve medijateke';

  @override
  String get adminUserDisabledBanner =>
      'Ovaj je korisnik onemogućen. Isključite postavku „Onemogućeno” u odjeljku Dopuštenja kako biste mu omogućili ponovnu prijavu.';

  @override
  String get adminNewPasswordEmpty => 'Nova lozinka ne može biti prazna';

  @override
  String get adminScheduleStartBeforeEnd =>
      'Vrijeme početka mora biti prije vremena završetka';

  @override
  String get adminDashboardAlerts => 'Upozorenja';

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
  String get adminLogLevelDebug => 'Otklanjanje pogrešaka';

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
  String get adminActivityAllUsers => 'Svi korisnici';

  @override
  String adminTaskLastRan(String time, String duration) {
    return 'Posljednji put pokrenuto $time, trajanje: $duration.';
  }

  @override
  String get adminTaskResultFailed => 'Neuspješno';

  @override
  String get adminTaskResultCancelled => 'Otkazano';

  @override
  String get adminTaskResultAborted => 'Prekinuto zbog gašenja poslužitelja';

  @override
  String adminDurationSecondsShort(String seconds) {
    return '$seconds s';
  }

  @override
  String get adminDeleteTaskTrigger => 'Obrišite okidač zadatka';

  @override
  String get adminDeleteTaskTriggerConfirm =>
      'Jeste li sigurni da želite obrisati ovaj okidač zadatka?';

  @override
  String adminTaskTriggerEveryMinutes(String minutes) {
    return 'Svakih $minutes minuta';
  }

  @override
  String adminTaskTriggerEveryHours(String hours) {
    return 'Svakih $hours sati';
  }

  @override
  String adminTaskMinutesValue(String minutes) {
    return '$minutes minuta';
  }

  @override
  String adminTaskHoursValue(String hours) {
    return '$hours sati';
  }

  @override
  String get adminTimeLimitHours => 'Vremensko ograničenje (sati)';

  @override
  String get adminTranscodingDecodingFor =>
      'Omogućite hardversko dekodiranje za';

  @override
  String get adminTranscodingThreadCountHelp =>
      'Najveći broj niti koje transkodiranje može koristiti. Manji broj niti smanjuje opterećenje procesora, ali može biti prespor za glatku reprodukciju.';

  @override
  String get adminTranscodingThreadMax => 'Maksimalno';

  @override
  String get adminTranscodingFfmpegPath => 'Putanja do FFmpeg-a';

  @override
  String get adminTranscodingFfmpegPathHelp =>
      'Program FFmpeg koji poslužitelj pokreće. Postavlja se na poslužitelju, a ne ovdje.';

  @override
  String get adminTranscodingAudioSeek => 'Strategija premotavanja zvuka';

  @override
  String get adminTranscodingAudioSeekHelp =>
      'Način na koji poslužitelj obrađuje zvuk pri premotavanju HLS prijenosa.';

  @override
  String get adminTranscodingTrimCopiedAudio => 'Obrezivanje kopiranog zvuka';

  @override
  String get adminTranscodingTranscodeAudio => 'Transkodiranje zvuka';

  @override
  String get adminResumeMinAudiobookMinutes =>
      'Najmanje vrijeme za nastavak audioknjige (minute)';

  @override
  String get adminResumeMinAudiobookHelp =>
      'Audioknjige zaustavljene prije tog vremena smatraju se nepreslušanima.';

  @override
  String get adminResumeAudiobookRemaining =>
      'Preostale minute za nastavak audioknjige';

  @override
  String get adminResumeAudiobookRemainingHelp =>
      'Audioknjige zaustavljene kada preostane manje od ovog broja minuta smatraju se preslušanima.';

  @override
  String get adminBrandingSplashSection => 'Uvodni zaslon';

  @override
  String get adminBrandingSectionWebClient => 'Web-klijent';

  @override
  String get adminBrandingSplashSizeHint =>
      'Prilagođene slike trebaju imati omjer 16x9 i minimalnu veličinu 1920x1080.';

  @override
  String get adminNetworkingSectionServerAddress =>
      'Postavke adrese poslužitelja';

  @override
  String get adminNetworkingSectionHttps => 'Postavke HTTPS-a';

  @override
  String get adminNetworkingSectionRemoteAccess =>
      'Postavke udaljenog pristupa';

  @override
  String get adminNetworkingSectionIpProtocols => 'IP protokoli';

  @override
  String get adminNetworkingSectionDiscovery => 'Otkrivanje na mreži';

  @override
  String get adminNetworkingSectionFirewall => 'Postavke vatrozida i proxyja';

  @override
  String get adminNetworkingLocalHttpPort => 'Broj lokalnog HTTP priključka';

  @override
  String get adminNetworkingLocalHttpPortHelp =>
      'Broj TCP priključka za HTTP poslužitelj.';

  @override
  String get adminNetworkingEnableHttpsHelp =>
      'Osluškivanje HTTPS priključka. Da bi to stupilo na snagu, mora biti postavljen i valjan certifikat.';

  @override
  String get adminNetworkingLocalHttpsPort => 'Broj lokalnog HTTPS priključka';

  @override
  String get adminNetworkingLocalHttpsPortHelp =>
      'Broj TCP priključka za HTTPS poslužitelj.';

  @override
  String get adminNetworkingBaseUrlHelp =>
      'Dodaje podmapu u URL poslužitelja, na primjer https://example.com/jellyfin.';

  @override
  String get adminNetworkingBindAddress =>
      'Povezivanje s lokalnom mrežnom adresom';

  @override
  String get adminNetworkingBindAddressHelp =>
      'Zamjenjuje lokalnu IP adresu HTTP poslužitelja. Ostavite prazno za povezivanje sa svim adresama. Promjena zahtijeva ponovno pokretanje.';

  @override
  String get adminNetworkingLanNetworksHelp =>
      'IP adrese ili unosi oblika IP/mrežna maska mreža koje se smatraju lokalnima za ograničenja propusnosti i udaljenog pristupa. Ostavite prazno kako bi se sve adrese RFC1918 smatrale lokalnima.';

  @override
  String get adminNetworkingKnownProxiesHelp =>
      'IP adrese ili nazivi glavnih računala proxyja ispred ovog poslužitelja. Potrebno za čitanje zaglavlja X-Forwarded-For. Promjena zahtijeva ponovno pokretanje.';

  @override
  String get adminNetworkingCustomCertPath =>
      'Putanja do prilagođenog SSL certifikata';

  @override
  String get adminNetworkingCertPathHelp =>
      'Putanja do datoteke PKCS #12 s certifikatom i privatnim ključem za TLS na prilagođenoj domeni.';

  @override
  String get adminNetworkingCertPasswordHelp =>
      'Unesite lozinku ako je vašem certifikatu potrebna.';

  @override
  String get adminNetworkingAllowRemote =>
      'Dopustite udaljene veze s ovim poslužiteljem';

  @override
  String get adminNetworkingAllowRemoteHelp =>
      'Kada je isključeno, sve su udaljene veze blokirane.';

  @override
  String get adminNetworkingRemoteIpFilterHelp =>
      'IP adrese ili unosi oblika IP/mrežna maska udaljenih mreža. Ostavite prazno kako biste dopustili svaku udaljenu adresu.';

  @override
  String get adminNetworkingRemoteIpFilterMode =>
      'Način filtriranja udaljenih IP adresa';

  @override
  String get adminNetworkingPublicHttpPortHelp =>
      'Javni priključak mapiran na lokalni HTTP priključak.';

  @override
  String get adminNetworkingPublicHttpsPortHelp =>
      'Javni priključak mapiran na lokalni HTTPS priključak.';

  @override
  String get adminNetworkingAutoDiscoveryLabel =>
      'Omogućite automatsko otkrivanje';

  @override
  String get adminNetworkingAutoDiscoveryHelp =>
      'Omogućuje aplikacijama da pronađu ovaj poslužitelj na UDP priključku 7359.';

  @override
  String get adminNetworkingSamePublishedUri =>
      'Koristite isti objavljeni URI poslužitelja za unutarnji i vanjski pristup';

  @override
  String get adminNetworkingPublishedUri => 'Objavljeni URI poslužitelja';

  @override
  String get adminNetworkingPublishedUriHelp =>
      'Zamjenjuje URI koji poslužitelj objavljuje na temelju sučelja ili IP adrese klijenta.';

  @override
  String get adminNetworkingInternalUri => 'Unutarnji URI';

  @override
  String get adminNetworkingInternalUriHelp =>
      'Objavljeni URI poslužitelja za unutarnji pristup.';

  @override
  String get adminNetworkingExternalUri => 'Vanjski URI';

  @override
  String get adminNetworkingExternalUriHelp =>
      'Objavljeni URI poslužitelja za vanjski pristup.';

  @override
  String get adminNetworkingOtherPublishedUris => 'Ostali objavljeni URI-ji';

  @override
  String get adminNetworkingOtherPublishedUrisHelp =>
      'URI-ji za jednu podmrežu ili sučelje, zapisani u obliku podmreža=URI.';

  @override
  String get adminBackupsHelp =>
      'Izradite i vratite snimke stanja svojeg poslužitelja. Mogu uključivati bazu podataka, metapodatke, titlove i trickplay slike.';

  @override
  String get adminBackupDisclaimer =>
      'Ovisno o veličini vaše medijateke, izrada sigurnosne kopije može potrajati.';

  @override
  String get adminBackupTasksWarningTitle => 'Izvršavaju se zakazani zadaci';

  @override
  String get adminBackupTasksWarning =>
      'Zaustavite ove zadatke ili pričekajte da završe prije nego što izradite sigurnosnu kopiju.';

  @override
  String get adminBackupArchiveNotFound =>
      'Poslužitelj nije mogao pronaći ovu arhivu sigurnosne kopije.';

  @override
  String get adminRestoreInProgress => 'Vraćanje u tijeku';

  @override
  String get adminRestoreWaitingForServer =>
      'Čeka se da poslužitelj ponovno postane dostupan.';

  @override
  String get adminRestoreSucceeded => 'Vraćanje dovršeno';

  @override
  String get adminLogWatch => 'Gledaj';

  @override
  String get adminLogStopWatching => 'Prestanite gledati';

  @override
  String get adminPluginInstallConfirmTitle => 'Potvrdite instalaciju dodatka';

  @override
  String get adminPluginInstallDisclaimer =>
      'Instaliranje dodatka treće strane nosi rizike. Može sadržavati nestabilan ili zlonamjeran kôd i može se promijeniti u bilo kojem trenutku. Instalirajte samo dodatke autora kojima vjerujete i provjerite što mogu učiniti, primjerice slati upite vanjskim uslugama, usporiti skeniranje medijateke ili dodati pozadinski rad.';

  @override
  String get adminGroupOverview => 'Pregled';

  @override
  String get adminGroupLibrary => 'Biblioteka';

  @override
  String get adminGroupPlayback => 'Reprodukcija';

  @override
  String get adminGroupPeople => 'Osobe';

  @override
  String get adminGroupSystem => 'Sustav';

  @override
  String get adminAreasLabel => 'Administratorska područja';

  @override
  String get adminPagesLabel => 'Stranice';

  @override
  String get adminPageDescDashboard =>
      'Stanje poslužitelja, sesije i nedavna aktivnost';

  @override
  String get adminPageDescAnalytics => 'Veličine medijateka, kodeci i formati';

  @override
  String get adminPageDescActivity => 'Sve što se dogodilo na poslužitelju';

  @override
  String get adminPageDescTasks => 'Skeniranja, čišćenja i njihovi okidači';

  @override
  String get adminPageDescLibraries =>
      'Mape, skeneri i alati za dohvat metapodataka';

  @override
  String get adminPageDescDisplay => 'Kako se medijateke prikazuju korisnicima';

  @override
  String get adminPageDescMetadata => 'Zadani jezik, država i slike';

  @override
  String get adminPageDescNfo => 'Čitanje i spremanje Kodi NFO datoteka';

  @override
  String get adminPageDescLiveTv =>
      'Prijamnici, podaci programskog vodiča i snimke';

  @override
  String get adminPageDescTranscoding =>
      'Hardversko ubrzanje, koderi, mapiranje tonova';

  @override
  String get adminPageDescResume =>
      'Kada se stavke smatraju započetima ili pogledanima';

  @override
  String get adminPageDescStreaming =>
      'Ograničenje brzine prijenosa za udaljeni pristup';

  @override
  String get adminPageDescTrickplay => 'Sličice pregleda pri premotavanju';

  @override
  String get adminPageDescUsers => 'Računi, pristup i roditeljski nadzor';

  @override
  String get adminPageDescDevices => 'Prijavljeni uređaji i njihovi nazivi';

  @override
  String get adminPageDescApiKeys => 'Ključevi za aplikacije i skripte';

  @override
  String get adminPageDescSettings =>
      'Naziv poslužitelja, jezik, putanje, performanse';

  @override
  String get adminPageDescBranding =>
      'Poruka za prijavu, prilagođeni CSS, uvodni zaslon';

  @override
  String get adminPageDescNetworking =>
      'Priključci, HTTPS, LAN i udaljeni pristup';

  @override
  String get adminPageDescPlugins => 'Instalirani dodaci i katalog';

  @override
  String get adminPageDescRepositories => 'Odakle dolaze dodaci';

  @override
  String get adminPageDescBackups =>
      'Izrada i vraćanje sigurnosnih kopija poslužitelja';

  @override
  String get adminPageDescLogs => 'Datoteke zapisnika poslužitelja';

  @override
  String adminSearchSettingsHint(int count) {
    return 'Pretražite $count postavki';
  }

  @override
  String get adminSearchNoResults => 'Nema odgovarajućih postavki';

  @override
  String get adminSearchClear => 'Očistite pretraživanje';

  @override
  String get adminUnsavedChanges => 'Nespremljene promjene';

  @override
  String get adminDiscard => 'Odbacite';

  @override
  String get adminLeaveTitle => 'Odbaciti nespremljene promjene?';

  @override
  String get adminLeaveMessage =>
      'Promjene na ovoj stranici još nisu spremljene.';

  @override
  String get adminKeepEditing => 'Nastavite uređivati';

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
  String get adminMetadataFieldCustomRating => 'Prilagođena ocjena';

  @override
  String get adminMetadataFieldTagline => 'Slogan';

  @override
  String get adminMetadataFieldOverview => 'Pregled';

  @override
  String get adminMetadataFieldDisplayOrder => 'Redoslijed prikaza';

  @override
  String get adminMetadataDisplayOrderAired => 'Po emitiranju';

  @override
  String get adminMetadataDisplayOrderOriginalAirDate =>
      'Izvorni datum emitiranja';

  @override
  String get adminMetadataDisplayOrderAbsolute => 'Apsolutno';

  @override
  String get adminMetadataDisplayOrderDvd => 'DVD';

  @override
  String get adminMetadataDisplayOrderDigital => 'Digitalno';

  @override
  String get adminMetadataDisplayOrderStoryArc => 'Slijed radnje';

  @override
  String get adminMetadataDisplayOrderProduction => 'Produkcijski';

  @override
  String get adminMetadataDisplayOrderTv => 'televizor';

  @override
  String get adminMetadataDisplayOrderAlternate => 'Alternativni';

  @override
  String get adminMetadataDisplayOrderRegional => 'Regionalni';

  @override
  String get adminMetadataDisplayOrderAlternateDvd => 'Alternativni DVD';

  @override
  String get adminMetadataDisplayOrderDateModified => 'Datum izmjene';

  @override
  String get adminMetadataDisplayOrderSortName => 'Naziv za sortiranje';

  @override
  String get adminMetadataDisplayOrderReleaseDate => 'Datum izlaska';

  @override
  String get adminMetadataSettings => 'Postavke metapodataka';

  @override
  String get adminMetadataDownloadLanguage => 'Željeni jezik preuzimanja';

  @override
  String get adminMetadataCountryRegion => 'Država/regija';

  @override
  String get adminMetadataInheritHelp =>
      'Ostavite ovo na Zadano kako bi se postavka naslijedila od nadređene stavke ili od zadane postavke poslužitelja.';

  @override
  String get adminMetadataField3DFormat => '3D format';

  @override
  String get adminMetadataPersonKindActor => 'Glumac';

  @override
  String get adminMetadataPersonKindDirector => 'Redatelj';

  @override
  String get adminMetadataPersonKindComposer => 'Skladatelj';

  @override
  String get adminMetadataPersonKindWriter => 'Scenarist';

  @override
  String get adminMetadataPersonKindGuestStar => 'Gostujuća zvijezda';

  @override
  String get adminMetadataPersonKindProducer => 'Producent';

  @override
  String get adminMetadataPersonKindConductor => 'Dirigent';

  @override
  String get adminMetadataPersonKindLyricist => 'Tekstopisac';

  @override
  String get adminMetadataPersonKindArranger => 'Aranžer';

  @override
  String get adminMetadataPersonKindEngineer => 'Inženjer zvuka';

  @override
  String get adminMetadataPersonKindMixer => 'Mikser zvuka';

  @override
  String get adminMetadataPersonKindRemixer => 'Remikser';

  @override
  String get adminMetadataPersonKindCreator => 'Tvorac';

  @override
  String get adminMetadataPersonKindArtist => 'Izvođač';

  @override
  String get adminMetadataPersonKindAlbumArtist => 'Izvođač albuma';

  @override
  String get adminMetadataPersonKindAuthor => 'Autor';

  @override
  String get adminMetadataPersonKindIllustrator => 'Ilustrator';

  @override
  String get adminMetadataPersonKindPenciller => 'Crtač';

  @override
  String get adminMetadataPersonKindInker => 'Tušer';

  @override
  String get adminMetadataPersonKindColorist => 'Kolorist';

  @override
  String get adminMetadataPersonKindLetterer => 'Slovopisac';

  @override
  String get adminMetadataPersonKindCoverArtist => 'Autor naslovnice';

  @override
  String get adminMetadataPersonKindEditor => 'Urednik';

  @override
  String get adminMetadataPersonKindTranslator => 'Prevoditelj';

  @override
  String get adminMetadataPersonKindNarrator => 'Pripovjedač';

  @override
  String get adminMetadataAirDays => 'Dani emitiranja';

  @override
  String get adminMetadataLockItem =>
      'Zaključajte ovu stavku kako biste spriječili buduće promjene metapodataka';

  @override
  String get adminMetadataEnabledFields => 'Omogućena polja';

  @override
  String get adminMetadataEnabledFieldsHelp =>
      'Poništite odabir polja kako biste ga zaključali i spriječili promjenu njegovih podataka.';

  @override
  String get adminMetadataLockFieldName => 'Ime';

  @override
  String get adminMetadataLockFieldOverview => 'Pregled';

  @override
  String get adminMetadataLockFieldGenres => 'Žanrovi';

  @override
  String get adminMetadataLockFieldOfficialRating => 'Dobna oznaka';

  @override
  String get adminMetadataLockFieldCast => 'Osobe';

  @override
  String get adminMetadataLockFieldProductionLocations => 'Mjesta produkcije';

  @override
  String get adminMetadataLockFieldBirthLocation => 'Mjesto rođenja';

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
  String get adminPluginsRestartRequired => 'Potrebno je ponovno pokretanje';

  @override
  String get adminPluginsNoSearchResults =>
      'Nijedan dodatak ne odgovara vašem pretraživanju';

  @override
  String get adminPluginsNoneInstalled => 'Nema instaliranih dodataka';

  @override
  String get adminPluginsNoneActive => 'Nema aktivnih dodataka';

  @override
  String get adminPluginsNoneRequireRestart =>
      'Nema dodataka koji zahtijevaju ponovno pokretanje poslužitelja';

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
  String get syncPlayRepeatSubtitle =>
      'Ponavljajte jednu stavku ili cijeli red za reprodukciju';

  @override
  String get syncPlayRepeatOne => 'Jedan';

  @override
  String get syncPlayShuffleSubtitle =>
      'Reproducirajte red za reprodukciju zadanim redoslijedom ili nasumično';

  @override
  String get syncPlayShuffleModeShuffled => 'Promiješano';

  @override
  String get syncPlayShuffleModeSorted => 'Poredano';

  @override
  String get syncPlayParticipantYou => 'Vi';

  @override
  String syncPlayGroupSubtitle(String participants, String detail) {
    return '$participants · $detail';
  }

  @override
  String get syncPlayNothingQueued => 'još ništa nije u redu čekanja';

  @override
  String get syncPlayOthersCanJoinHint =>
      'Drugi se mogu pridružiti sa svojeg zaslona SyncPlay dok ova grupa postoji.';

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
      'Gledajte zajedno sa svima koji se pridruže';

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
    return 'Dostupne grupe · $count';
  }

  @override
  String get syncPlayNoGroupsAvailable => 'Nema dostupnih grupa';

  @override
  String get syncPlayNoGroupsAvailableHint =>
      'Ovdje će se prikazati grupe koje drugi stvore na ovom poslužitelju.';

  @override
  String get syncPlayJoinGroupQuestion => 'Pridružite se grupi SyncPlay?';

  @override
  String get syncPlayJoinGroupWarning =>
      'Pridruživanje grupi SyncPlay može zamijeniti vaš trenutni red reprodukcije. Nastaviti?';

  @override
  String get syncPlayJoinReplacesQueueNote =>
      'Pridruživanje grupi može zamijeniti vaš trenutačni red za reprodukciju.';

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
  String get kidsMode => 'Dječji način';

  @override
  String get kidsModeSubtitle =>
      'Pojednostavite aplikaciju i zaključajte izlaz PIN-om';

  @override
  String get kidsModeExit => 'Izlaz iz dječjeg načina rada';

  @override
  String get kidsModeExitSubtitle =>
      'Unesite svoj PIN za povratak na punu aplikaciju';

  @override
  String get kidsModeNoPin =>
      'Na ovom uređaju nema PIN-a za dječji način, pa dječji način ostaje uključen. Brisanjem podataka aplikacije možete ga isključiti.';

  @override
  String get kidsShowsTitle => 'Moje serije';

  @override
  String get kidsShowsSayIt => 'Reci';

  @override
  String get kidsShowsSpellIt => 'Slovkaj';

  @override
  String get kidsShowsEmpty => 'Ovdje još nema serija';

  @override
  String get kidsSpellPickLetter => 'Odaberi slovo';

  @override
  String kidsSpellNoMatch(String letters) {
    return 'Ništa se ne zove „$letters”';
  }

  @override
  String get kidsSpellTryAnother =>
      'Pokušaj s drugim slovom ili odaberi nešto od ovog';

  @override
  String get kidsMoviesTitle => 'Moji filmovi';

  @override
  String get kidsMoviesEmpty => 'Ovdje još nema filmova';

  @override
  String get kidsGamesTitle => 'Moje igre';

  @override
  String get kidsGamesEmpty => 'Ovdje još nema igara';

  @override
  String kidsHomeGreeting(String name) {
    return 'Bok, $name!';
  }

  @override
  String kidsModeAsk(String names) {
    return 'Pitaj: $names';
  }

  @override
  String get kidsModeAskSubtitle => 'Šalje poruku da se isključi dječji način';

  @override
  String kidsModeAskOr(String first, String last) {
    return '$first ili $last';
  }

  @override
  String kidsModeAskWaiting(String names) {
    return 'Čekamo odgovor: $names';
  }

  @override
  String kidsModeAskYes(String title) {
    return '$title kaže da može';
  }

  @override
  String kidsModeAskNo(String title) {
    return '$title kaže da ne može sad';
  }

  @override
  String get kidsModeAskEnded =>
      'Nitko nije odgovorio. Možeš pitati ponovno kasnije.';

  @override
  String get kidsModeAskFailed => 'Poruka nije poslana. Pokušaj ponovno.';

  @override
  String kidsAskTitle(String name) {
    return '$name želi izaći iz dječjeg načina rada';
  }

  @override
  String kidsAskBody(String name) {
    return 'Odobravanjem se isključuje dječji način rada na uređaju koji koristi $name.';
  }

  @override
  String kidsAskApproved(String name) {
    return 'Dječji način rada isključuje se za profil $name';
  }

  @override
  String kidsAskDenied(String name) {
    return 'Dječji način rada ostaje uključen za profil $name';
  }

  @override
  String kidsAskAlreadyAnswered(String title) {
    return 'Već je odgovoreno ($title)';
  }

  @override
  String get kidsAskGone => 'Ovaj je zahtjev završen';

  @override
  String get kidsAskInKidsMode =>
      'Ovaj je uređaj u dječjem načinu rada pa odrasla osoba mora odgovoriti na vlastitom uređaju.';

  @override
  String kidsModePinToSwitchUser(String name) {
    return 'Unesite PIN za dječji način rada kako biste se prebacili na profil $name';
  }

  @override
  String get kidsPlayerWords => 'Riječi na zaslonu';

  @override
  String get kidsPlayerAlmostDone => 'Skoro gotovo!';

  @override
  String get pinIncorrect => 'Netočan PIN';

  @override
  String pinTryAgainIn(String wait) {
    return 'Previše pokušaja. Pokušajte ponovno za $wait.';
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
  String get removeFromPlaylist => 'Uklonite s popisa za reprodukciju';

  @override
  String removeFromPlaylistConfirm(String item, String playlist) {
    return 'Želite li ukloniti stavku $item s popisa $playlist?';
  }

  @override
  String get removeFromPlaylistFailed =>
      'Uklanjanje s popisa za reprodukciju nije uspjelo';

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
  String get playerTooltipPictureInPicture => 'Slika u slici';

  @override
  String get playerTooltipExitPictureInPicture =>
      'Izađite iz prikaza slika u slici';

  @override
  String get playerPlayingInPictureInPicture =>
      'Reproducira se u prikazu slika u slici';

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
  String get playerTooltipMinimize => 'Smanjite reproduktor';

  @override
  String get miniPlayerOpenPlayer => 'Otvorite reproduktor';

  @override
  String get contextMenuMarkWatched => 'Označi kao gledano';

  @override
  String get contextMenuMarkUnwatched => 'Označi kao negledano';

  @override
  String get contextMenuAddToFavorites => 'Dodaj u favorite';

  @override
  String get contextMenuRemoveFromFavorites => 'Ukloni iz Favorita';

  @override
  String get contextMenuGoToSeason => 'Idite na sezonu';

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
  String get contextMenuRemoveFromCollection => 'Uklonite iz zbirke';

  @override
  String removeFromCollectionConfirm(String item, String collection) {
    return 'Želite li ukloniti stavku $item iz zbirke $collection? Stavka ostaje u vašoj medijateci.';
  }

  @override
  String get removeFromCollectionFailed => 'Uklanjanje iz zbirke nije uspjelo';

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
      'Certifikat ovog poslužitelja nije pouzdan. Ako je to vaš poslužitelj i upotrebljava samopotpisani ili privatni certifikat, možete ga dopustiti ovdje.';

  @override
  String get clientCertTitle => 'Klijentski certifikat';

  @override
  String clientCertHost(String host) {
    return 'Certifikat za poslužitelj $host';
  }

  @override
  String get clientCertChooseFile => 'Odaberite datoteku';

  @override
  String get clientCertPassword => 'Lozinka certifikata';

  @override
  String get clientCertStartUpload => 'Pošaljite s telefona';

  @override
  String get clientCertUploadHint =>
      'Skenirajte ovaj kôd telefonom ili otvorite adresu u pregledniku, zatim odaberite datoteku i unesite njezinu lozinku.';

  @override
  String get clientCertStopUpload => 'Prekinite čekanje';

  @override
  String get clientCertNoFileData =>
      'Nije moguće pročitati datoteku. Pokušajte ponovno.';

  @override
  String get clientCertPickFailed => 'Nije moguće otvoriti birač datoteka.';

  @override
  String get clientCertUploadFailed =>
      'Nije moguće pokrenuti stranicu za prijenos. Pokušajte ponovno.';

  @override
  String get clientCertNoSecureStorage =>
      'Ovaj uređaj nema sigurnu pohranu pa se certifikat ne može spremiti. Na Linuxu instalirajte libsecret i pokušajte ponovno.';

  @override
  String get clientCertDecodeFailed =>
      'Nije moguće pročitati tu datoteku kao certifikat. Provjerite je li u formatu .p12 ili .pfx.';

  @override
  String get clientCertWrongPassword =>
      'Ta lozinka ne otključava ovaj certifikat.';

  @override
  String get clientCertRequired =>
      'Ovaj poslužitelj zahtijeva klijentski certifikat (mTLS). Dodajte ga za ovu adresu kako biste nastavili.';

  @override
  String clientCertExpired(String date) {
    return 'Certifikat za ovaj poslužitelj istekao je dana $date. Zamijenite ga kako biste nastavili.';
  }

  @override
  String get clientCertAddButton => 'Dodajte klijentski certifikat';

  @override
  String get settingsClientCertificates => 'Klijentski certifikati';

  @override
  String get settingsClientCertificatesSubtitle =>
      'Certifikati koje ova aplikacija predočuje poslužiteljima koji to zahtijevaju (mTLS)';

  @override
  String get clientCertSubject => 'Subjekt';

  @override
  String clientCertExpires(String date) {
    return 'Istječe $date';
  }

  @override
  String get clientCertReplace => 'Zamijenite';

  @override
  String get clientCertAdd => 'Dodajte certifikat';

  @override
  String get clientCertAddHostPrompt =>
      'Koji poslužitelj zahtijeva certifikat?';

  @override
  String get itemBlockedByParentalControls => 'Ovo nije dostupno';

  @override
  String get blockedRatingsCeilingHint =>
      'Blokiranje dobne oznake blokira i sve strože oznake.';

  @override
  String get blockedRatingsUnrankedSection => 'Blokira samo sebe';

  @override
  String get settingsHomePage => 'Početna stranica';

  @override
  String get settingsTwentyFourHourClock => '24-satni sat';

  @override
  String get settingsTwentyFourHourClockSubtitle =>
      'Koristite 24-satno formatiranje vremena gdje god se prikazuje sat';

  @override
  String get settingsDateFormat => 'Format datuma';

  @override
  String get settingsDateFormatDescription =>
      'Odaberite redoslijed mjesec–dan, dan–mjesec ili zadani regionalni format za kalendar i datume izlaska';

  @override
  String get dateFormatSystem => 'Zadani regionalni format';

  @override
  String get dateFormatMonthDay => 'Mjesec / dan (stu 10)';

  @override
  String get dateFormatDayMonth => 'Dan / mjesec (10. stu)';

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
      'Prikažite gumb TV uživo na navigacijskoj traci kada poslužitelj ima medijateku TV uživo';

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
  String get useNativeEmulator => 'Izvorna emulacija';

  @override
  String get useNativeEmulatorSubtitle =>
      'Igrajte igre izvornim jezgrama umjesto u web-reproduktoru EmulatorJS';

  @override
  String get emulatorCores => 'Jezgre emulatora';

  @override
  String get emulatorCoresSubtitle =>
      'Preuzmite sustave za izvorno igranje igara';

  @override
  String get emulatorCoresDescription =>
      'Odaberite sustave koje želite instalirati. Projekt libretro osigurava jezgre koje omogućuju izvorno pokretanje igara umjesto u prikazu preglednika.';

  @override
  String get emulatorCoreDownloading => 'Preuzimanje';

  @override
  String get emulatorCoreUnavailable => 'Nije dostupno za ovaj uređaj';

  @override
  String get emulatorCoreDownloadFailed =>
      'Nije moguće preuzeti jezgru. Provjerite vezu i pokušajte ponovno.';

  @override
  String emulatorCoreResetSettings(String system) {
    return 'Vratite postavke sustava $system na zadane vrijednosti';
  }

  @override
  String get emulatorCoreSettingsReset =>
      'Postavke su vraćene na zadane vrijednosti.';

  @override
  String get emulatorCoreResetSettingsFailed =>
      'Nije moguće vratiti postavke. Provjerite vezu i pokušajte ponovno.';

  @override
  String get downloadedGames => 'Preuzete igre';

  @override
  String get downloadedGamesSubtitle =>
      'Oslobodite prostor koji zauzimaju datoteke igara';

  @override
  String get downloadedGamesDescription =>
      'Igre se kopiraju na ovaj uređaj prije pokretanja. Uklonite one koje ste završili kako biste oslobodili prostor. Spremljene pozicije čuvaju se na poslužitelju i ne brišu se.';

  @override
  String get downloadedGamesEmpty =>
      'Na ovaj uređaj još nije preuzeta nijedna igra.';

  @override
  String downloadedGamesTotal(int count, String size) {
    return 'Broj igara: $count, $size';
  }

  @override
  String get removeAllDownloadedGames => 'Uklonite sve';

  @override
  String removeDownloadedGameConfirm(String title) {
    return 'Želite li ukloniti igru $title s ovog uređaja? Ponovno će se preuzeti pri sljedećem pokretanju.';
  }

  @override
  String get removeAllDownloadedGamesConfirm =>
      'Želite li ukloniti sve preuzete igre s ovog uređaja? Ponovno će se preuzeti pri sljedećem pokretanju.';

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
    return 'Segmenti ($segment)';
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
  String get settingsSkipButtonAutoHide =>
      'Automatsko skrivanje gumba za preskakanje';

  @override
  String get settingsSkipButtonAutoHideDescription =>
      'Automatski skriva gumb za preskakanje uvoda i odjavne špice nakon nekoliko sekundi.';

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
  String get settingsRedetectDisplay => 'Ponovno otkrijte zaslon';

  @override
  String get settingsRedetectDisplayDescription =>
      'Ponovno provjerite koje HDR formate podržava TV. Upotrijebite ovu opciju ako se naslovi u formatu Dolby Vision ili HDR10 transkodiraju nakon što se TV ili prijemnik uključi kasnije.';

  @override
  String get settingsDisplayIsSdr => 'Moj TV ne podržava HDR';

  @override
  String get settingsDisplayIsSdrDescription =>
      'Prestanite prijavljivati podršku za HDR za ovaj zaslon. Upotrijebite ovu opciju samo ako otkrivanje i dalje prepoznaje HDR koji vaš TV zapravo ne može prikazati.';

  @override
  String settingsDisplayRedetected(String formats) {
    return 'Zaslon je ponovno otkriven: $formats';
  }

  @override
  String get settingsDisplayNoHdrDetected => 'Nije otkriven nijedan HDR format';

  @override
  String get settingsDisplayMarkedSdr => 'Zaslon je spremljen kao SDR';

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
  String get settingsHideControlsAfter => 'Sakrijte kontrole nakon';

  @override
  String get settingsHideControlsAfterDescription =>
      'Koliko dugo kontrole reproduktora ostaju na zaslonu nakon posljednjeg pritiska tipke, dodira ili pomicanja miša.';

  @override
  String get settingsHdrControlsDimming => 'Zatamnite kontrole u HDR načinu';

  @override
  String get settingsHdrControlsDimmingDescription =>
      'Bijela boja izgleda mnogo svjetlije uz HDR video, pa se kontrole reproduktora zatamne za ovoliko dok se reproducira.';

  @override
  String get settingsBitstreamAc3ToExternalDecoder =>
      'Bitstream AC3 na vanjski dekoder';

  @override
  String get settingsCinemaMode => 'Kino način';

  @override
  String get settingsCinemaModeSubtitle =>
      'Reproducirajte najave/prijave prije glavne značajke';

  @override
  String get settingsCinemaModeEpisodes => 'Cinema Mode za epizode';

  @override
  String get settingsCinemaModeEpisodesSubtitle =>
      'Reproducirajte i uvodne najave prije TV epizoda';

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
      'Reproducirajte Dolby Vision s HDR10+ kao HDR10+';

  @override
  String get stripDolbyVisionHdr10PlusSubtitle =>
      'Uklonite sloj Dolby Vision iz videozapisa koji imaju i HDR10+. Uključite ovu opciju ako se takvi videozapisi reproduciraju sa zvukom, ali s crnim zaslonom.';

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
  String get libraryCardTitles => 'Naslovi ispod plakata';

  @override
  String get libraryCardTitlesDescription =>
      'Prikažite naslov i detalje svake stavke ispod njezine slike u mrežnim prikazima medijateke.';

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
      'Preuzimanje ove teme nije uspjelo. Provjerite vezu i pokušajte ponovno.';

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
      'Teme s vašeg poslužitelja i one koje ste spremili iz Trgovine tema. Ovdje je moguće obrisati samo teme iz Trgovine tema.';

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
  String get themePreview => 'Pretpregled';

  @override
  String get themePreviewKeep => 'Zadržati';

  @override
  String get themePreviewRevert => 'Vratite';

  @override
  String themeLayoutPromptTitle(String themeName) {
    return 'Tema $themeName ima vlastiti raspored';
  }

  @override
  String themeLayoutPromptMessage(String settings) {
    return 'Želite li primijeniti njezin raspored i na ovom uređaju? Promijenit će se: $settings.';
  }

  @override
  String get themeLayoutUse => 'Upotrijebite njezin raspored';

  @override
  String get themeLayoutKeepMine => 'Zadržite svoje';

  @override
  String get themeLayoutRestore => 'Vratite moj prethodni raspored';

  @override
  String get themeLayoutScreens => 'Raspored stranice s detaljima';

  @override
  String get themeLayoutMediaBar => 'Raspored medijske trake';

  @override
  String get themeScreenLayouts => 'Upotrijebite raspored teme';

  @override
  String themeMediaBarLayoutSubtitle(String themeName) {
    return 'Tema $themeName uređuje medijsku traku na vlastiti način umjesto gornjeg načina prikaza';
  }

  @override
  String themeScreenLayoutsSubtitle(String themeName) {
    return 'Tema $themeName uređuje ovu stranicu na vlastiti način umjesto gornjeg stila';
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
  String get homeRowsStyleCarousel => 'Vrtuljak';

  @override
  String get homeRowsSection => 'Redovi početnog zaslona';

  @override
  String get rowsType => 'Rows Type';

  @override
  String get rowsTypeDescription =>
      'Klasični zadržava vrstu slike po redu i informacijski sloj. Moderni koristi redove od portreta do pozadinske slike.';

  @override
  String get modernCardsOnMyMediaRow => 'Moderne kartice u retku Moji mediji';

  @override
  String get modernCardsOnMyMediaRowDescription =>
      'Prikazujte prilagodljive plakate koji se povećavaju kada su u fokusu. Onemogućite kako bi se uvijek prikazivala vodoravna sličica.';

  @override
  String get homeRowsAllRows => 'Svi redovi';

  @override
  String get homeRowsAllRowsTypeDescription =>
      'Redovi postavljeni na „Slijedi sve redove” koriste ovu postavku';

  @override
  String get homeRowsAllRowsImageTypeDescription =>
      'Slika kartice za redove postavljene na „Slijedi sve redove”';

  @override
  String get homeRowTypeCarouselDescription =>
      'Ploča s pojedinostima ispod reda';

  @override
  String get homeRowTypeModernDescription =>
      'Kratak redak informacija ispod kartice';

  @override
  String get homeRowTypeClassicDescription =>
      'Odaberite vrstu slike, pojedinosti na vrhu Početne';

  @override
  String get homeRowTypeClassicPlainDescription =>
      'Kartice zadržavaju svoj oblik, bez pojedinosti';

  @override
  String get homeRowFollowAllRows => 'Prema postavci „Svi redovi”';

  @override
  String homeRowFollowAllRowsNow(String type) {
    return 'Trenutačno: $type';
  }

  @override
  String homeRowFollowAllRowsLine(String type) {
    return 'Prema postavci „Svi redovi” ($type)';
  }

  @override
  String get homeRowDetailsOn => 'Pojedinosti uključene';

  @override
  String get homeRowDetailsOff => 'Pojedinosti isključene';

  @override
  String get homeRowDetailsCarouselDescription =>
      'Prikaz pojedinosti označene stavke na ploči ispod reda';

  @override
  String get homeRowDetailsModernDescription =>
      'Prikaz ocjena i sažetka označene stavke ispod njezine kartice';

  @override
  String get homeRowDetailsClassicDescription =>
      'Prikaz pojedinosti označene stavke na vrhu Početne';

  @override
  String get homeRowImageTypeDescription => 'Slika kartice za ovaj red';

  @override
  String get homeRowOptions => 'Opcije';

  @override
  String get homeRowShowOnHome => 'Prikaz na Početnoj';

  @override
  String get homeRowMusicNote =>
      'Glazbeni redovi zadržavaju kvadratne omote i nikad ne prikazuju pojedinosti, pa opcije Vrtuljak, Vrsta slike i Pojedinosti ovdje nisu dostupne.';

  @override
  String get homeRowMyMediaNote =>
      'Moji mediji zadržavaju pločice medijateke i nikad ne prikazuju pojedinosti, pa opcije Vrtuljak, Vrsta slike i Pojedinosti ovdje nisu dostupne.';

  @override
  String get homeRowMergedNextUpNote =>
      'Spojeno s redom „Nastavite gledati”, koji određuje izgled ovog reda.';

  @override
  String get sortOrder => 'Redoslijed sortiranja';

  @override
  String get ascending => 'Uzlazno';

  @override
  String get descending => 'Silazno';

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
      'Sortirajte redove „Omiljeno” uzlaznim ili silaznim redoslijedom.';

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
      'Sortirajte redove „Zbirke” uzlaznim ili silaznim redoslijedom.';

  @override
  String get collectionsRowShowEpisodes => 'Prikažite pojedinačne epizode';

  @override
  String get collectionsRowShowEpisodesSubtitle =>
      'Proširite serije kako bi se svaka epizoda prikazala zasebno.';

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
      'Sortirajte redove „Žanrovi” uzlaznim ili silaznim redoslijedom.';

  @override
  String get genresRowItems => 'Stavke redova žanrova';

  @override
  String get genresRowItemsDescription =>
      'Prikaži filmove, serije ili oboje u redovima žanrova.';

  @override
  String get displayStudiosRows => 'Prikaz reda studija';

  @override
  String get displayStudiosRowsSubtitle =>
      'Prikažite redak Studio u odjeljcima na Početnoj.';

  @override
  String get sinceYouWatched => 'Budući da ste gledali';

  @override
  String get sinceYouWatchedRowTitle => 'Jer ste gledali';

  @override
  String sinceYouWatchedItemRowTitle(String title) {
    return 'Budući da ste gledali „$title”';
  }

  @override
  String sinceYouWatchedRowNumber(int number) {
    return 'Redak „Budući da ste gledali” $number';
  }

  @override
  String get displaySinceYouWatchedRows =>
      'Prikažite retke „Budući da ste gledali”';

  @override
  String get displaySinceYouWatchedRowsSubtitle =>
      'Prikažite i prilagodite retke „Budući da ste gledali” u odjeljcima početnog zaslona.';

  @override
  String get sinceYouWatchedSource => 'Izvor preporuka';

  @override
  String get sinceYouWatchedSourceDescription =>
      'Odaberite izvor preporuka (prilagođeni lokalni algoritam „Moonfin preporučuje”, „Preporuke poslužitelja” s vašeg medijskog poslužitelja ili metriku sličnosti servisa TMDb. Napomena: mrežne preporuke zahtijevaju integraciju servisa Seerr).';

  @override
  String get sinceYouWatchedSourceLocal => 'Moonfin Recommends';

  @override
  String get sinceYouWatchedSourceServer => 'Preporuke poslužitelja';

  @override
  String get sinceYouWatchedSourceOnline => 'TMDb sličnost';

  @override
  String get sinceYouWatchedSourceType => 'Vrsta izvora';

  @override
  String get sinceYouWatchedSourceTypeDescription =>
      'Odaberite vrstu stavki za preporuku';

  @override
  String get sinceYouWatchedSourceItem => 'Izvorna stavka';

  @override
  String get sinceYouWatchedSourceItemDescription =>
      'Odaberite izvornu stavku na temelju koje se daju preporuke';

  @override
  String get sinceYouWatchedRecentlyWatched => 'Nedavno pogledano';

  @override
  String get sinceYouWatchedNumRows => 'Broj redaka za dodavanje';

  @override
  String get sinceYouWatchedNumRowsDescription =>
      'Odaberite koliko redaka „Budući da ste gledali” želite prikazati (1-5)';

  @override
  String get sinceYouWatchedIncludeWatched =>
      'Uključivanje prethodno pogledanog';

  @override
  String get sinceYouWatchedIncludeWatchedSubtitle =>
      'Uključivanje pogledanih stavki u preporuke';

  @override
  String get studiosRowSorting => 'Sortiranje retka Studio';

  @override
  String get studiosRowSortingDescription =>
      'Redak studija prema nazivu, nedavno dodanom sadržaju i drugim kriterijima.';

  @override
  String get studiosRowSortOrderDescription =>
      'Odaberite uzlazni ili silazni redoslijed sortiranja.';

  @override
  String get selectStudiosToInclude =>
      'Odaberite studije koje želite uključiti';

  @override
  String get selectStudiosToIncludeDescription =>
      'Odaberite koji će studiji biti uključeni u redak na početnom zaslonu.';

  @override
  String get selectAllStudios => 'Odaberite sve';

  @override
  String get deselectAllStudios => 'Poništite odabir svega';

  @override
  String get tvStudiosFilter => 'TV studiji';

  @override
  String get movieStudiosFilter => 'Filmski studiji';

  @override
  String get selectedStudiosFilter => 'Odabrani studiji';

  @override
  String get unselectedStudiosFilter => 'Neodabrani studiji';

  @override
  String get filtersHeader => 'Filteri';

  @override
  String get showHeader => 'Prikaz';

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
      'Sortirajte redove „Popisi za reprodukciju” uzlaznim ili silaznim redoslijedom.';

  @override
  String get playlistsRowShowEpisodes => 'Prikažite pojedinačne epizode';

  @override
  String get playlistsRowShowEpisodesSubtitle =>
      'Proširite serije kako bi se svaka epizoda prikazala zasebno.';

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
      'Sortirajte redove „Zvuk” uzlaznim ili silaznim redoslijedom.';

  @override
  String get sorting => 'Sortiranje';

  @override
  String get imdbRowsSorting => 'Sortiranje redova (IMDb)';

  @override
  String get imdbRowsSortingDescription =>
      'Sortirajte redove servisa IMDb prema nazivu, datumu izlaska, ocjeni i drugome.';

  @override
  String get imdbRowsSortOrderDescription =>
      'Sortirajte redove servisa IMDb uzlaznim ili silaznim redoslijedom.';

  @override
  String get tmdbRowsSorting => 'Sortiranje redova (TMDB)';

  @override
  String get tmdbRowsSortingDescription =>
      'Sortirajte redove servisa TMDB prema nazivu, datumu izlaska, ocjeni i drugome.';

  @override
  String get tmdbRowsSortOrderDescription =>
      'Sortirajte redove servisa TMDB uzlaznim ili silaznim redoslijedom.';

  @override
  String get seerrRowsSorting => 'Sortiranje redova (Seerr)';

  @override
  String get seerrRowsSortingDescription =>
      'Sortirajte redove servisa Seerr prema nazivu, datumu izlaska, ocjeni i drugome.';

  @override
  String get seerrRowsSortOrderDescription =>
      'Sortirajte redove servisa Seerr uzlaznim ili silaznim redoslijedom.';

  @override
  String get externalRowSortDefault => 'Zadano (redoslijed popisa)';

  @override
  String get externalRowSortName => 'Ime';

  @override
  String get externalRowSortReleaseDate => 'Datum izlaska';

  @override
  String get externalRowSortRating => 'Ocjena';

  @override
  String get externalRowSortPopularity => 'Popularnost';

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
  String get locallyDecodedCodecs => 'Lokalno dekodirani kodeci';

  @override
  String get transcodeTargetCodecs => 'Ciljni kodeci za transkodiranje';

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
  String get hevcSoftwareDirectPlay =>
      'Izravna reprodukcija za HEVC (softversko dekodiranje)';

  @override
  String get hevcSoftwareDirectPlaySubtitle =>
      'Reproducirajte HEVC do 1080p iz izvorne datoteke umjesto da poslužitelj transkodira sadržaj. Ovaj Apple TV dekodira ga softverski pa zahtjevne 10-bitne datoteke ili datoteke velike brzine prijenosa mogu zastajkivati.';

  @override
  String get av1SoftwareUhdDirectPlay =>
      'Izravna reprodukcija za 4K AV1 (softversko dekodiranje)';

  @override
  String get av1SoftwareUhdDirectPlaySubtitle =>
      'Reproducirajte AV1 iznad 1080p, uključujući HDR10, iz izvorne datoteke umjesto da poslužitelj transkodira sadržaj. Ovaj uređaj dekodira AV1 softverski pa zahtjevne 4K datoteke ili datoteke velike brzine prijenosa mogu zastajkivati.';

  @override
  String get cadenceSlowdown => 'Glatka reprodukcija 24 fps na TV-u od 60 Hz';

  @override
  String get cadenceSlowdownSubtitle =>
      'Kada je isključeno usklađivanje broja sličica u sekundi, reproducirajte videozapis od 24 fps za 0,1 % sporije kako bi odgovarao TV-u bez ispuštenih sličica. Ne upotrebljava se pri izravnom prolazu zvuka na prijemnik.';

  @override
  String get upscaleLowResolutionVideo =>
      'Povećajte razlučivost videozapisa ispod 1080p';

  @override
  String get upscaleLowResolutionVideoSubtitle =>
      'Izoštrava videozapis razlučivosti SD i 720p kako bi odgovarao vašem zaslonu. Zahtijeva iOS, tvOS ili macOS 26 i troši više energije. HDR i Dolby Vision reproduciraju se kao i obično.';

  @override
  String get upscaleFullHdVideo => 'Povećajte razlučivost videozapisa od 1080p';

  @override
  String get upscaleFullHdVideoSubtitle =>
      'Izoštrava videozapis od 1080p na zaslonima razlučivosti veće od 1080p, poput 4K TV-a. Zahtijeva iOS, tvOS ili macOS 26 i troši više energije. Na uređaju Apple TV Dolby Atmos u formatu Dolby Digital Plus reproducira se kao obični prostorni zvuk.';

  @override
  String get upscaleAnimationLineArt =>
      'Povećajte razlučivost animea (linijski crtež)';

  @override
  String get upscaleAnimationLineArtSubtitle =>
      'Primjenjuje skaliranje prilagođeno crtanoj animaciji na animirane serije i sve sadržaje žanra Anime, do 1080p. Zahtijeva iOS, tvOS ili macOS 26 i troši više energije.';

  @override
  String get hdrToneMapping => 'Mapiranje tonova za HDR';

  @override
  String get hdrToneMappingDescription =>
      'Postavite na vršnu svjetlinu zaslona pa će Moonfin, umjesto samog zaslona, mapirati tonove HDR10 naslova masteriranih na većoj svjetlini. Zahtijeva tvOS ili macOS 26. Dolby Vision i HDR10+ reproduciraju se uobičajeno. Na uređaju Apple TV Dolby Atmos u formatu Dolby Digital Plus reproducira se kao običan prostorni zvuk.';

  @override
  String get binauralHeadphones => 'Binauralni zvuk za slušalice';

  @override
  String get binauralHeadphonesSubtitle =>
      'Reproducira 5.1 i 7.1 zvuk kao 3D stereo, pa prostorni zvuk dopire iz svih smjerova oko vas. Koristi se samo dok su slušalice spojene.';

  @override
  String get atmosSpeakerLayout => 'Raspored zvučnika za Atmos';

  @override
  String get atmosSpeakerLayoutDescription =>
      'Zadržava Dolby Atmos na videozapisima koje Apple TV sam dekodira, kao što je AV1. Odaberite raspored zvučnika svog prijamnika ili soundbara, odnosno ostavite isključeno ako ne podržava Atmos.';

  @override
  String get loudnessTarget => 'Ciljana glasnoća';

  @override
  String get loudnessTargetDescription =>
      'Pojačava tiho miksane filmove i serije na ujednačenu glasnoću. Nikada ništa ne stišava. Dok je uključeno, Atmos se reproducira kao običan prostorni zvuk, a izravni prolaz je isključen.';

  @override
  String get loudnessTargetStandard => 'Standardno (-24 LUFS)';

  @override
  String get loudnessTargetLoud => 'Glasno (-16 LUFS)';

  @override
  String get bufferAhead => 'Učitavanje unaprijed';

  @override
  String get bufferAheadDescription =>
      'Koliko se unaprijed videozapis učitava tijekom reprodukcije. Veća vrijednost pomaže kod slabe veze, ali zauzima više prostora za pohranu. Ne utječe na TV uživo i transkodirane videozapise.';

  @override
  String get bufferAheadWholeVideo => 'Cijeli videozapis';

  @override
  String get cadenceTipTitle => 'Uključite prilagodbu brzine kadrova';

  @override
  String get cadenceTipMessage =>
      'Ovaj se videozapis ne može glatko reproducirati pri trenutačnoj frekvenciji osvježavanja vašeg televizora. Na uređaju Apple TV otvorite Postavke > Video i zvuk > Prilagodi sadržaj i uključite Prilagodi brzinu kadrova.';

  @override
  String get cadenceTipSlowdownHint =>
      'Ili uključite opciju Glatkih 24 fps na televizoru od 60 Hz u aplikaciji Moonfin pod Reprodukcija > Kvaliteta i dekodiranje.';

  @override
  String get useExternalPlayer => 'Use external player';

  @override
  String get useExternalPlayerSubtitle =>
      'Otvori reprodukciju videa u odabranoj vanjskoj aplikaciji na Android TV-u.';

  @override
  String get externalPlayerLiveTvOnly => 'Samo TV uživo';

  @override
  String get externalPlayerLiveTvOnlySubtitle =>
      'Koristite vanjski reproduktor za TV uživo, a sve ostalo zadržite u ugrađenom reproduktoru.';

  @override
  String get automaticQueuing => 'Automatsko dodavanje u red';

  @override
  String get preferSdhSubtitles => 'Preferiraj SDH titlove';

  @override
  String get preferSdhSubtitlesSubtitle =>
      'Daj prednost SDH/CC zapisima titlova pri automatskom odabiru.';

  @override
  String get preferTextSubtitles => 'Prednost tekstualnim titlovima';

  @override
  String get preferTextSubtitlesSubtitle =>
      'Dajte prednost tekstualnim titlovima (SRT, VTT) nad slikovnim formatima (PGS, VobSub).';

  @override
  String get preferExternalSubtitles => 'Prednost vanjskim titlovima';

  @override
  String get preferExternalSubtitlesSubtitle =>
      'Dajte prednost vanjskim datotekama titlova nad ugrađenim zapisima.';

  @override
  String get rewindSubtitles => 'Titlovi pri kratkom premotavanju unatrag';

  @override
  String get rewindSubtitlesDescription =>
      'Kad su titlovi isključeni, ako premotate unatrag za 30 sekundi ili manje, prikazivat će se dok reprodukcija ne stigne do mjesta na kojem je bila.';

  @override
  String get quickSubtitleToggle => 'Brzo prebacivanje titlova';

  @override
  String get quickSubtitleToggleDescriptionTv =>
      'Pritisnite tipku Gore dok su kontrole skrivene ili kratko pritisnite tipku CC na daljinskom upravljaču za uključivanje i isključivanje titlova. Dugo pritisnite tipku CC za odabir zapisa.';

  @override
  String get quickSubtitleToggleDescriptionMobile =>
      'Dodirnite gumb za titlove za uključivanje i isključivanje titlova. Dugo ga pritisnite za odabir zapisa.';

  @override
  String get quickSubtitleToggleDescriptionDesktop =>
      'Pritisnite tipku C ili kliknite gumb za titlove za uključivanje i isključivanje titlova. Dugo pritisnite gumb za odabir zapisa.';

  @override
  String get quickSubtitleToggleToast => 'Obavijest pri prebacivanju titlova';

  @override
  String get quickSubtitleToggleToastDescription =>
      'Prikazuje kratku obavijest pri brzom prebacivanju titlova.';

  @override
  String get playerSubtitlesOff => 'Titlovi: isključeni';

  @override
  String playerSubtitlesOn(String track) {
    return 'Titlovi: $track';
  }

  @override
  String get playerNoSubtitlesAvailable => 'Nema dostupnih titlova';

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
  String get personWebsite => 'Službena web-stranica';

  @override
  String get watchWithGroup => 'Gledaj s grupom';

  @override
  String get watchPartyGroupSubtitles => 'Titlovi za sve';

  @override
  String get watchPartyOwnSubtitles => 'Svatko bira za sebe';

  @override
  String get watchPartyLobby => 'U predvorju';

  @override
  String get watchPartyUpNextLabel => 'Slijedi';

  @override
  String get watchPartyRoomSettings => 'Postavke sobe';

  @override
  String get watchPartyCodeOrLink => 'Kod sobe ili poveznica za poziv';

  @override
  String get watchPartyCopyInvite => 'Kopirajte poveznicu za poziv';

  @override
  String get watchPartyInviteCopied => 'Poveznica za poziv kopirana';

  @override
  String get watchPartyLetEveryoneVote =>
      'Omogućite svima glasovanje o filmovima';

  @override
  String get watchPartyVoteHelp =>
      'Dodajte filmove za koje će svi glasovati, a zatim reproducirajte onaj koji želite. TV epizode i dalje birate vi.';

  @override
  String get watchPartyGuestVoteHelp =>
      'Glasujte za ono što želite gledati. Domaćin će reproducirati jedan naslov.';

  @override
  String get watchPartySearchMovies => 'Pretražite filmove';

  @override
  String get watchPartyNoSuggestions => 'Još nema filmova za glasovanje.';

  @override
  String get watchPartySuggested =>
      'Dodano u glasovanje za zajedničko gledanje';

  @override
  String watchPartyVoteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count glasova',
      few: '$count glasa',
      one: '$count glas',
    );
    return '$_temp0';
  }

  @override
  String get watchParty => 'Zajedničko gledanje';

  @override
  String get watchPartyUnavailable =>
      'Ovaj poslužitelj ne nudi zajedničko gledanje.';

  @override
  String get watchPartyRoomCode => 'Kôd sobe';

  @override
  String get watchPartyStart => 'Započnite zajedničko gledanje';

  @override
  String get watchPartyPickTitle =>
      'Otvorite naslov i odaberite „Gledajte s grupom” kako biste izabrali što će svi gledati.';

  @override
  String get watchPartyWaitingForHost => 'Čeka se da domaćin nešto odabere.';

  @override
  String get watchPartyShareCode =>
      'Drugi se pridružuju ovim kodom sa svog zaslona za zajedničko gledanje.';

  @override
  String get watchPartyReconnecting => 'Ponovno povezivanje...';

  @override
  String get watchPartyOffline => 'izvan mreže';

  @override
  String get watchPartyStartForEveryone => 'Pokrenite za sve';

  @override
  String watchPartyResumeAt(String time) {
    return 'Nastavite od $time';
  }

  @override
  String get watchPartyStartFromBeginning => 'Počnite od početka';

  @override
  String watchPartyResumeWhere(String name) {
    return 'Mjesto na kojem je korisnik $name stao, najranije do kojeg je itko ovdje stigao.';
  }

  @override
  String get watchPartyResumeEarliest =>
      'Najranija točka do koje je itko ovdje stigao.';

  @override
  String get watchPartyResumeYours =>
      'Ondje gdje ste stali. Svi počinju odatle.';

  @override
  String watchPartyResumeNotStarted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count osoba još nije počelo gledati.',
      few: '$count osobe još nisu počele gledati.',
      one: '$count osoba još nije počela gledati.',
    );
    return '$_temp0';
  }

  @override
  String get watchPartyBackToLobby => 'Natrag u predvorje';

  @override
  String get watchPartyGuestsCanPause => 'Gosti mogu reproducirati i pauzirati';

  @override
  String get watchPartyEnd => 'Završite za sve';

  @override
  String get watchPartyEnded => 'Zajedničko gledanje je završeno.';

  @override
  String get watchPartyStaged => 'Odabrano za zajedničko gledanje';

  @override
  String watchPartyUpNext(String title) {
    return 'Slijedi: $title';
  }

  @override
  String get watchParties => 'SyncPlay Omogućeno';

  @override
  String get watchPartyStartWith => 'Zajedničko gledanje uz';

  @override
  String get watchPartyServiceMoonbaseHint =>
      'Razgovor, reakcije i glasovanje. Pokreće ga Moonbase.';

  @override
  String get watchPartyServiceSyncPlayHint =>
      'Ugrađeno u Jellyfin. Mogu se pridružiti i prijatelji u drugim aplikacijama za Jellyfin.';

  @override
  String get watchPartyServiceNote =>
      'Možete se pridružiti objema vrstama soba. Ovim birate samo vrstu koju vi pokrećete.';

  @override
  String get watchPartyDuringParty => 'Tijekom zajedničkog gledanja';

  @override
  String get watchPartyChatOverlay => 'Prikažite razgovor preko videozapisa';

  @override
  String get watchPartyChatOverlaySubtitle =>
      'Nove poruke prikazuju se nekoliko sekundi';

  @override
  String get watchPartyAlerts => 'Obavijesti o zajedničkom gledanju';

  @override
  String get watchPartyAlertsSubtitle =>
      'Obavijest kad netko na ovom poslužitelju pokrene zajedničko gledanje';

  @override
  String get watchPartyJoinWithCode => 'Pridružite se kôdom';

  @override
  String get watchPartyOnThisServer => 'Na ovom poslužitelju';

  @override
  String watchPartyCountOnServer(int count) {
    return '$count na ovom poslužitelju';
  }

  @override
  String get watchPartyRoomsHint =>
      'Za pridruživanje vam je potreban pristup sadržaju. Soba se zatvara kada je napusti posljednja osoba.';

  @override
  String get watchPartyRoomsEmpty =>
      'Ovdje se prikazuju zajednička gledanja kojima se možete pridružiti. Imate li kôd od nekoga? Odaberite „Pridružite se pomoću koda”.';

  @override
  String get watchPartyPasteHint =>
      'Ovdje možete zalijepiti i poveznicu za poziv. Na telefonu poveznica otvara Moonfin izravno u zajedničkom gledanju.';

  @override
  String watchPartyWatchingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count osoba gleda',
      few: '$count osobe gledaju',
      one: '$count osoba gleda',
    );
    return '$_temp0';
  }

  @override
  String watchPartyHostsParty(String name) {
    return 'Zajedničko gledanje: $name';
  }

  @override
  String get watchPartyEveryoneControlsShort => 'Svi upravljaju';

  @override
  String get watchPartyVotingNow => 'Glasovanje o tome što gledati';

  @override
  String get watchPartyNeedsMoonbase =>
      'Grupno gledanje zahtijeva Moonbase na ovom poslužitelju';

  @override
  String get watchPartyNeedsMoonbaseHint =>
      'Zamolite osobu koja upravlja poslužiteljem da instalira dodatak Moonbase. Na poslužitelju Jellyfin značajka SyncPlay i dalje radi bez tog dodatka.';

  @override
  String get watchPartyWrongPin => 'Taj PIN nije ispravan. Pokušajte ponovno.';

  @override
  String get watchPartyTooManyTries => 'Previše pokušaja. Pričekajte minutu.';

  @override
  String get watchPartyFull => 'Ovo je zajedničko gledanje popunjeno.';

  @override
  String get watchPartyNoSuchCode => 'Nijedna soba nema taj kôd.';

  @override
  String get watchPartyNoAccess => 'Nemate pristup onome što gledaju.';

  @override
  String get watchPartyRemoved =>
      'Domaćin vas je uklonio sa zajedničkog gledanja.';

  @override
  String get watchPartyYours => 'Vaše grupno gledanje';

  @override
  String get watchPartyInviteHint =>
      'Zalijepite je u bilo koji razgovor. Otvara stranicu na ovom poslužitelju s gumbom „Otvorite u aplikaciji Moonfin”.';

  @override
  String get watchPartySendInvite => 'Pošaljite pozivnicu';

  @override
  String get watchPartyScanInvite =>
      'Skenirajte mobitelom kako biste dobili poveznicu za pozivnicu, a zatim je pošaljite odande. Ili jednostavno podijelite kôd.';

  @override
  String get watchPartyStartsTogether =>
      'Reprodukcija čeka svačiji reproduktor, najviše 10 sekundi, zatim odbrojava 3, 2, 1.';

  @override
  String get watchPartyStatusInSync => 'Sinkronizirano';

  @override
  String get watchPartyStatusCatchingUp => 'Sustizanje';

  @override
  String get watchPartyStatusBuffering => 'Učitavanje';

  @override
  String get watchPartyStatusNotWatching => 'Ne gleda';

  @override
  String get watchPartyStatusReady => 'Spreman';

  @override
  String get watchPartyStatusJoining => 'Pridruživanje';

  @override
  String get watchPartyHost => 'Domaćin';

  @override
  String watchPartyWaitingFor(String name) {
    return 'Čeka se reproduktor člana $name';
  }

  @override
  String watchPartyWaitingForCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Čeka se $count reproduktora',
      few: 'Čekaju se $count reproduktora',
      one: 'Čeka se $count reproduktor',
    );
    return '$_temp0';
  }

  @override
  String watchPartyStartingAnyway(int seconds) {
    return 'Počinje svejedno za $seconds s';
  }

  @override
  String get watchPartyStartingTogether => 'Počinjemo zajedno';

  @override
  String watchPartyToastPaused(String name) {
    return 'Korisnik $name je pauzirao';
  }

  @override
  String watchPartyToastResumed(String name) {
    return 'Korisnik $name je nastavio';
  }

  @override
  String watchPartyToastSkipped(String name, String time) {
    return 'Korisnik $name je prešao na $time';
  }

  @override
  String watchPartyToastJoined(String name) {
    return 'Korisnik $name se pridružio';
  }

  @override
  String watchPartyToastLeft(String name) {
    return 'Korisnik $name je otišao';
  }

  @override
  String watchPartyToastSwitched(String name, String title) {
    return 'Korisnik $name se prebacio na naslov $title';
  }

  @override
  String get watchPartyToastYouAreHost => 'Sada ste vi domaćin';

  @override
  String watchPartyToastNewHost(String name) {
    return 'Domaćin je sada $name';
  }

  @override
  String get watchPartyToastEveryoneControls =>
      'Svi sada mogu upravljati reprodukcijom';

  @override
  String get watchPartyToastHostControls =>
      'Sada samo domaćin upravlja reprodukcijom';

  @override
  String get watchPartyOnlyHostControls =>
      'Samo domaćin može upravljati reprodukcijom.';

  @override
  String get watchPartyToastReconnecting =>
      'Ponovno povezivanje sa zajedničkim gledanjem...';

  @override
  String get watchPartyToastReconnected => 'Ponovno ste u sobi';

  @override
  String watchPartyToastEnded(String name) {
    return 'Domaćin $name završio je zajedničko gledanje';
  }

  @override
  String get watchPartyChat => 'Razgovor';

  @override
  String get watchPartySendToParty => 'Pošaljite u grupu za gledanje';

  @override
  String get watchPartyBackToClose => 'Natrag za zatvaranje';

  @override
  String get watchPartyType => 'Tip';

  @override
  String get watchPartyReplyHaha => 'Haha';

  @override
  String get watchPartyReplyNoWay => 'Nema šanse';

  @override
  String get watchPartyReplyPausePlease => 'Pauza, molim';

  @override
  String get watchPartyReplyBrb => 'Odmah se vraćam';

  @override
  String get watchPartyReplyAgain => 'Još jednom!';

  @override
  String get watchPartyReactionLove => 'Ljubav';

  @override
  String get watchPartyReactionHaha => 'Haha';

  @override
  String get watchPartyReactionWow => 'Vau';

  @override
  String get watchPartyReactionSad => 'Tužno';

  @override
  String get watchPartyReactionFire => 'Vatra';

  @override
  String get watchPartyReactionPopcorn => 'Kokice';

  @override
  String get watchPartyMakeHost => 'Postavite za domaćina';

  @override
  String get watchPartyEveryoneControls => 'Svi mogu upravljati reprodukcijom';

  @override
  String get watchPartyEveryoneControlsHint =>
      'Svi mogu reproducirati, pauzirati i preskakati';

  @override
  String get watchPartyRoomPin => 'PIN sobe';

  @override
  String get watchPartyRoomPinHint => 'Zatražite PIN prije pridruživanja';

  @override
  String get watchPartyPinDigits => '4 do 8 znamenki';

  @override
  String get watchPartyLeave => 'Napustite';

  @override
  String watchPartyLeaveHandsOver(String name) {
    return 'Napustite · preuzima $name';
  }

  @override
  String watchPartyStartedBy(String name) {
    return 'Korisnik $name je pokrenuo grupno gledanje';
  }

  @override
  String watchPartyInLobbyCount(String title, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$title · $count osoba u predvorju',
      few: '$title · $count osobe u predvorju',
      one: '$title · $count osoba u predvorju',
    );
    return '$_temp0';
  }

  @override
  String get watchPartyFirstOnHome =>
      'Na prvom je mjestu u odjeljku Zajednička gledanja na kartici Početna';

  @override
  String watchPartyAddServerQuestion(String address) {
    return 'Ova je pozivnica za poslužitelj koji još niste dodali: $address. Dodajte ga i prijavite se kako biste se pridružili.';
  }

  @override
  String get disk => 'Disk';

  @override
  String get openInBrowser => 'Otvori u pregledniku';

  @override
  String get achievementBadges => 'Značke za postignuća';

  @override
  String get achievementBadgesSubtitle =>
      'Značke, rangovi i zadaci osvojeni gledanjem';

  @override
  String get achievementsBadges => 'Značke';

  @override
  String achievementsBadgeCount(int unlocked, int total) {
    return '$unlocked od $total znački';
  }

  @override
  String get achievementsUnlockToasts => 'Obavijesti o otključavanju';

  @override
  String get achievementsUnlockToastsSubtitle =>
      'Prikažite obavijest kada otključate značku';

  @override
  String get achievementsUnlockedNotification => 'Postignuće otključano';

  @override
  String achievementsUnlockedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count otključanih postignuća',
      few: '$count otključana postignuća',
      one: '$count otključano postignuće',
    );
    return '$_temp0';
  }

  @override
  String achievementsUnlockedMore(int count) {
    return '+$count više';
  }

  @override
  String get achievementsQuests => 'Zadaci';

  @override
  String achievementsQuestCount(int count) {
    return '$count dovršeno';
  }

  @override
  String get achievementsLeaderboard => 'Ljestvica poretka';

  @override
  String get achievementsLeaderboardSubtitle =>
      'Usporedba s drugim korisnicima na ovom poslužitelju';

  @override
  String get achievementsRecap => 'Sažetak';

  @override
  String get achievementsRecapSubtitle => 'Što ste nedavno gledali';

  @override
  String get achievementsLibraryCompletion => 'Dovršenost medijateke';

  @override
  String achievementsLibraryCount(int count) {
    return '$count medijateka';
  }

  @override
  String achievementsScore(int score) {
    return 'Bodovi: $score';
  }

  @override
  String get achievementsScoreLabel => 'Bodovi';

  @override
  String get achievementsTopRank => 'Dosegnut najviši rang';

  @override
  String achievementsPointsToNextRank(int points, String tier) {
    return '$points bodova do ranga $tier';
  }

  @override
  String achievementsCurrentStreak(int days) {
    return 'Niz dana: $days';
  }

  @override
  String achievementsBestStreak(int days) {
    return 'Najbolji: $days dana';
  }

  @override
  String get achievementsShowcase => 'Istaknute značke';

  @override
  String get achievementsUnlocked => 'Otključano';

  @override
  String get achievementsLocked => 'Zaključano';

  @override
  String get achievementsNothingHere => 'Ovdje još nema ničega.';

  @override
  String get achievementsHiddenBadge => 'Skriveno postignuće';

  @override
  String achievementsUnlockedOn(String date) {
    return 'Otključano $date';
  }

  @override
  String achievementsPoints(int points) {
    return '$points bodova';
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
  String get achievementsRerollDaily => 'Zamijenite dnevne zadatke';

  @override
  String get achievementsRerollWeekly => 'Zamijenite tjedne zadatke';

  @override
  String get achievementsRerollOffer => 'Zamijenite ovaj skup drugim';

  @override
  String get achievementsRerollSpentDaily =>
      'Iskorišteno danas, ponovno dostupno u ponoć (UTC)';

  @override
  String get achievementsRerollSpentWeekly =>
      'Iskorišteno ovaj tjedan, ponovno dostupno u ponedjeljak (UTC)';

  @override
  String get achievementsRerollConfirm => 'Zamijeniti ove zadatke?';

  @override
  String get achievementsRerollConfirmBody =>
      'Dobivate jedno dnevno i jedno tjedno ponovno izvlačenje, a ovim ćete ga iskoristiti.';

  @override
  String get achievementsRerollFailed => 'Nije moguće zamijeniti te zadatke.';

  @override
  String get achievementsSuggested => 'Predloženi naslovi za gledanje';

  @override
  String get achievementsNoSuggestions => 'Nema prijedloga za ovu značku.';

  @override
  String get achievementsProgressLabel => 'Napredak';

  @override
  String get achievementsLoadout => 'Oprema';

  @override
  String get achievementsLoadoutSubtitle =>
      'Bodovi za trošenje i vaša pojačanja';

  @override
  String get achievementsAppearance => 'Izgled';

  @override
  String get achievementsAppearanceSubtitle =>
      'Avatar i titula na vašem profilu';

  @override
  String get achievementsAvatars => 'Avatari';

  @override
  String get achievementsTitles => 'Naslovi';

  @override
  String get achievementsEquipped => 'U uporabi';

  @override
  String get achievementsOwned => 'U vlasništvu';

  @override
  String achievementsEarnedAt(int score) {
    return 'Osvaja se s ukupno $score bodova';
  }

  @override
  String get achievementsAppearanceEmpty =>
      'Ovaj poslužitelj nema avatara ni titula za postavljanje.';

  @override
  String get achievementsAppearanceFailed =>
      'Nije moguće promijeniti izgled profila.';

  @override
  String get achievementsPowerUps => 'Pojačanja';

  @override
  String get achievementsStats => 'Statistika';

  @override
  String get achievementsStatsSubtitle => 'Vaši rekordi i stanje poslužitelja';

  @override
  String get achievementsStatsWatched => 'Gledano';

  @override
  String get achievementsStatsBests => 'Rekordi';

  @override
  String get achievementsStatsHabits => 'Navike';

  @override
  String get achievementsStatsVariety => 'Raznolikost';

  @override
  String get achievementsStatsServer => 'Ovaj poslužitelj';

  @override
  String get achievementsStatsClock => 'Kada gledate';

  @override
  String get achievementsStatItems => 'Pogledane stavke';

  @override
  String get achievementsStatMovies => 'Pogledani filmovi';

  @override
  String get achievementsStatSeries => 'Završene serije';

  @override
  String get achievementsStatHours => 'Sati gledanja';

  @override
  String get achievementsStatDays => 'Dani gledanja';

  @override
  String get achievementsStatRewatches => 'Ponovna gledanja';

  @override
  String get achievementsStatBestWatchStreak => 'Najbolji niz gledanja';

  @override
  String get achievementsStatBestLoginStreak => 'Najbolji niz prijava';

  @override
  String get achievementsStatMostEpisodes => 'Najviše epizoda u danu';

  @override
  String get achievementsStatMostMovies => 'Najviše filmova u danu';

  @override
  String get achievementsStatLongestItem => 'Najdulja pojedinačna stavka';

  @override
  String get achievementsStatBestCombo => 'Najbolja kombinacija';

  @override
  String get achievementsStatLateNight => 'Kasnonoćne sesije';

  @override
  String get achievementsStatEarlyMorning => 'Rane jutarnje sesije';

  @override
  String get achievementsStatWeekend => 'Sesije vikendom';

  @override
  String get achievementsStatDaysSignedIn => 'Dani prijave';

  @override
  String get achievementsStatLibraries => 'Posjećene medijateke';

  @override
  String get achievementsStatGenres => 'Pogledani žanrovi';

  @override
  String get achievementsStatDecades => 'Pogledana desetljeća';

  @override
  String get achievementsStatCountries => 'Zemlje gledanog sadržaja';

  @override
  String get achievementsStatLanguages => 'Jezici gledanog sadržaja';

  @override
  String get achievementsStatUsers => 'Korisnici';

  @override
  String get achievementsStatBadgesUnlocked => 'Otključane značke';

  @override
  String get achievementsStatScoreEarned => 'Osvojeni bodovi';

  @override
  String get achievementsStatCommonBadge => 'Najčešća značka';

  @override
  String get achievementsActivity => 'Aktivnost';

  @override
  String get achievementsActivitySubtitle =>
      'Što je poslužitelj nedavno otključao';

  @override
  String achievementsActivityUnlocked(String user, String badge) {
    return 'Korisnik $user otključao je značku $badge';
  }

  @override
  String get achievementsShop => 'Trgovina';

  @override
  String get achievementsShopSubtitle =>
      'Potrošite bodove na dodatna pojačanja';

  @override
  String achievementsShopPack(String name, int count) {
    return '$name ×$count';
  }

  @override
  String get achievementsShopEmpty => 'Trenutačno nema ništa na prodaju.';

  @override
  String get achievementsBuyConfirm => 'Želite li kupiti ovo?';

  @override
  String get achievementsBuyConfirmBody =>
      'Oduzima se izravno iz vaše banke bodova.';

  @override
  String get achievementsBuyFailed => 'Kupnja nije uspjela.';

  @override
  String get achievementsScoreBank => 'Raspoloživi bodovi';

  @override
  String get achievementsBoost => 'Pojačanje za XP';

  @override
  String get achievementsBoostBody =>
      'Udvostručuje bodove na sat vremena. Ponovnom uporabom sat kreće ispočetka.';

  @override
  String get achievementsDoubleCredit => 'Dvostruko računanje';

  @override
  String get achievementsDoubleCreditBody =>
      'Sljedeće što dovršite vrijedi dvostruko za značke.';

  @override
  String get achievementsStreakFreeze => 'Zamrzavanje niza';

  @override
  String get achievementsStreakFreezeBody =>
      'Pokriva jedan propušteni dan. U pričuvi ne možete imati više od jednog.';

  @override
  String achievementsPowerUpHeld(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count u posjedu',
      few: '$count u posjedu',
      one: '$count u posjedu',
      zero: 'Nemate u posjedu',
    );
    return '$_temp0';
  }

  @override
  String get achievementsPowerUpActive => 'Trenutačno aktivno';

  @override
  String get achievementsUsePowerUp => 'Iskoristiti ovo pojačanje?';

  @override
  String get achievementsUsePowerUpBody => 'Troši se čim potvrdite.';

  @override
  String get achievementsPowerUpFailed =>
      'Nije moguće upotrijebiti to pojačanje.';

  @override
  String get achievementsHours => 'Sati';

  @override
  String get achievementsStreak => 'Niz';

  @override
  String get achievementsPeriodWeek => 'Tjedan';

  @override
  String get achievementsPeriodMonth => 'Mjesec';

  @override
  String get achievementsPeriodYear => 'Godina';

  @override
  String achievementsDaysWatched(int count) {
    return '$count dana gledanja';
  }

  @override
  String achievementsBadgesEarned(int count) {
    return '$count osvojenih znački';
  }

  @override
  String get achievementsTopDirectors => 'Najgledaniji redatelji';

  @override
  String get achievementsTopActors => 'Najgledaniji glumci';

  @override
  String get achievementsLoadFailed => 'Nije moguće učitati vaša postignuća.';

  @override
  String get friends => 'Prijatelji';

  @override
  String get friendsSubtitle =>
      'Pogledajte tko je na mreži i dopisujte se s osobama na ovom poslužitelju';

  @override
  String get friendsShowButton => 'Prikažite gumb za prijatelje';

  @override
  String get friendsShowButtonSubtitle =>
      'Prijatelji i razgovor iz dodatka Achievement Badges';

  @override
  String get friendsMessages => 'Poruke';

  @override
  String friendsUnreadCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nepročitanih poruka',
      few: '$count nepročitane poruke',
      one: '$count nepročitana poruka',
      zero: 'Nema nepročitanih poruka',
    );
    return '$_temp0';
  }

  @override
  String get friendsRequests => 'Zahtjevi za prijateljstvo';

  @override
  String friendsRequestCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count zahtjeva vas čeka',
      few: '$count zahtjeva vas čekaju',
      one: '$count zahtjev vas čeka',
      zero: 'Nema zahtjeva na čekanju',
    );
    return '$_temp0';
  }

  @override
  String get friendsAdd => 'Dodajte prijatelje';

  @override
  String get friendsAddSubtitle => 'Pronađite osobe na ovom poslužitelju';

  @override
  String get friendsPrivacy => 'Privatnost';

  @override
  String get friendsPrivacySubtitle => 'Što vaši prijatelji mogu vidjeti';

  @override
  String get friendsOnline => 'Na mreži';

  @override
  String get friendsOffline => 'Izvan mreže';

  @override
  String get friendsNone =>
      'Još nema prijatelja. Dodajte osobe s ovog poslužitelja kako biste ih vidjeli ovdje.';

  @override
  String friendsWatching(String title) {
    return 'Gleda naslov $title';
  }

  @override
  String friendsLastWatched(String title) {
    return 'Zadnje pogledano: $title';
  }

  @override
  String friendsLastSeen(String time) {
    return 'Zadnji put na mreži: $time';
  }

  @override
  String get friendsLoadFailed =>
      'Učitavanje nije uspjelo. Provjerite vezu i pokušajte ponovno.';

  @override
  String get friendsActionFailed =>
      'To nije uspjelo. Pokušajte ponovno za trenutak.';

  @override
  String get friendsIncoming => 'Čekaju vas';

  @override
  String get friendsOutgoing => 'Poslali ste';

  @override
  String get friendsNoRequests => 'Nema zahtjeva za prijateljstvo.';

  @override
  String get friendsAccept => 'Prihvatite';

  @override
  String get friendsDecline => 'Pad';

  @override
  String get friendsCancelRequest => 'Otkažite zahtjev';

  @override
  String friendsRequestFrom(String name) {
    return 'Korisnik $name želi se sprijateljiti s vama';
  }

  @override
  String friendsCancelRequestBody(String name) {
    return 'Želite li povući zahtjev koji ste poslali korisniku $name?';
  }

  @override
  String get friendsSearchHint => 'Pretražite osobe';

  @override
  String get friendsNoMatches => 'Nitko ne odgovara tom imenu.';

  @override
  String friendsRequestSent(String name) {
    return 'Zahtjev je poslan korisniku $name';
  }

  @override
  String get friendsSendRequest => 'Dodajte za prijatelja';

  @override
  String get friendsSendMessage => 'Pošaljite poruku';

  @override
  String friendsOpenItem(String title) {
    return 'Otvorite naslov $title';
  }

  @override
  String get friendsRemove => 'Uklonite prijatelja';

  @override
  String friendsRemoveBody(String name) {
    return 'Želite li ukloniti korisnika $name s popisa prijatelja? Možete ga kasnije ponovno dodati.';
  }

  @override
  String get friendsBlock => 'Blokirajte';

  @override
  String get friendsUnblock => 'Deblokirajte';

  @override
  String friendsBlockBody(String name) {
    return 'Želite li blokirati korisnika $name? Nećete si moći međusobno slati izravne poruke. Zajednički grupni razgovori ostat će otvoreni.';
  }

  @override
  String friendsUnblockBody(String name) {
    return 'Želite li deblokirati korisnika $name?';
  }

  @override
  String get friendsBlocked => 'Blokirani korisnici';

  @override
  String friendsProfileHidden(String name) {
    return 'Korisnik $name ima privatan profil.';
  }

  @override
  String get friendsAppearOffline => 'Prikažite status izvan mreže';

  @override
  String get friendsAppearOfflineSubtitle =>
      'Prijatelji vas uvijek vide kao izvan mreže';

  @override
  String get friendsHideNowPlaying => 'Sakrijte što gledate';

  @override
  String get friendsHideNowPlayingSubtitle =>
      'Prijatelji vas i dalje vide na mreži, ali ne i što se reproducira';

  @override
  String get friendsHideLastWatched => 'Sakrijte posljednje pogledano';

  @override
  String get friendsHideLastWatchedSubtitle =>
      'Prijatelji neće vidjeti što ste zadnje gledali dok ste izvan mreže';

  @override
  String get friendsMessageNotifications => 'Obavijesti o porukama';

  @override
  String get friendsMessageNotificationsSubtitle =>
      'Prikažite traku obavijesti kada vam prijatelj pošalje poruku';

  @override
  String get friendsMuteDuringPlayback => 'Utišajte tijekom reprodukcije';

  @override
  String get friendsMuteDuringPlaybackSubtitle =>
      'Bez obavijesnih traka s porukama dok traje reprodukcija videa ili igre';

  @override
  String get friendsSaveFailed => 'Nije moguće spremiti vaše postavke.';

  @override
  String get chatNew => 'Nova poruka';

  @override
  String get chatNewSubtitle => 'Započnite razgovor s prijateljem';

  @override
  String get chatNewGroup => 'Nova grupa';

  @override
  String get chatNewGroupSubtitle => 'Razgovarajte s više prijatelja istodobno';

  @override
  String get chatNone => 'Još nema poruka.';

  @override
  String get chatYou => 'Vi';

  @override
  String chatYouSaid(String text) {
    return 'Vi: $text';
  }

  @override
  String get chatPhoto => 'Fotografija';

  @override
  String get chatEmoji => 'Emoji';

  @override
  String get chatEmojiSearch => 'Pretražite emojije';

  @override
  String get chatNoRecentEmoji => 'Nema nedavnih emojija';

  @override
  String get chatViewPhoto => 'Prikažite fotografiju';

  @override
  String get chatHint => 'Napišite poruku';

  @override
  String get chatAttach => 'Pošaljite fotografiju';

  @override
  String get chatEdited => 'uređeno';

  @override
  String get chatSeen => 'Pročitano';

  @override
  String get chatSent => 'Poslano';

  @override
  String get chatEditing => 'Uređivanje poruke';

  @override
  String get chatMessageOptions => 'Opcije poruke';

  @override
  String get chatDeleteBody => 'Obrisati ovu poruku za sve?';

  @override
  String get chatClear => 'Očistite razgovor';

  @override
  String get chatClearBody =>
      'Obrisati sve poruke u ovom razgovoru za sve sudionike?';

  @override
  String get chatGroupInfo => 'Podaci o grupi';

  @override
  String get chatGroupName => 'Naziv grupe';

  @override
  String chatMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count članova',
      few: '$count člana',
      one: '$count član',
    );
    return '$_temp0';
  }

  @override
  String get chatOwner => 'Vlasnik';

  @override
  String get chatAdmin => 'Administrator';

  @override
  String get chatMakeAdmin => 'Postavite za administratora';

  @override
  String get chatRemoveAdmin => 'Uklonite status administratora';

  @override
  String get chatRemoveMember => 'Uklonite iz grupe';

  @override
  String get chatAddMember => 'Dodajte osobe';

  @override
  String get chatNobodyToAdd => 'Nema više nikoga za dodavanje.';

  @override
  String get chatLeave => 'Napusti grupu';

  @override
  String get chatLeaveBody =>
      'Želite li napustiti ovu grupu? Netko će vas morati ponovno dodati da biste se vratili.';

  @override
  String get chatCreate => 'Stvori grupu';

  @override
  String get chatPickMembers => 'Odaberite barem dva prijatelja';

  @override
  String chatNewMessageFrom(String name) {
    return 'Nova poruka od korisnika $name';
  }

  @override
  String get chatImageTooLarge => 'Ta je slika veća od 8 MB.';

  @override
  String get chatImageUnsupported =>
      'Moguće je slati samo slike u formatima PNG, JPEG, GIF i WebP.';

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
  String get analyticsLibraryShare => 'Udio stavki po medijateci';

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
  String get audiobookFullTimeline => 'Cijela vremenska crta';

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
    return 'Datum dodavanja: $date';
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
    return 'Zvučni kodek ($codec) nije izravno podržan.';
  }

  @override
  String transcodeAudioCodecHintPassthrough(String codec) {
    return 'Savjet: Ako vaš audio prijamnik ili soundbar podržava format $codec, uključite „Izravni prolaz zvuka” u postavkama zvuka.';
  }

  @override
  String transcodeAudioChannelsExceeded(int channels) {
    return 'Broj zvučnih kanala (${channels}ch) premašuje ograničenje reproduktora.';
  }

  @override
  String get transcodeAudioChannelsHint =>
      'Savjet: Prilagodite opciju „Maks. zvučni kanali” ili višekanalno svođenje kanala u postavkama zvuka.';

  @override
  String get transcodeSubtitleBurnInAssDisabled =>
      'Titlovi ASS/SSA zahtijevaju transkodiranje jer je izravna reprodukcija isključena.';

  @override
  String get transcodeSubtitleBurnInAssHint =>
      'Savjet: Uključite opciju „Izravna reprodukcija ASS/SSA” u postavkama reprodukcije za izravnu reprodukciju bez transkodiranja.';

  @override
  String get transcodeSubtitleBurnInPgsDisabled =>
      'PGS titlovi zahtijevaju transkodiranje jer je izravna reprodukcija isključena.';

  @override
  String get transcodeSubtitleBurnInPgsHint =>
      'Savjet: Uključite opciju „Izravna reprodukcija PGS” u postavkama reprodukcije za izravnu reprodukciju bez transkodiranja.';

  @override
  String transcodeSubtitleNotSupportedWithCodec(String codec) {
    return 'Format titlova ($codec) nije izravno podržan i mora se ugraditi u sliku.';
  }

  @override
  String transcodeBitrateExceededWithValues(
    String fileBitrate,
    String maxBitrate,
  ) {
    return 'Brzina prijenosa datoteke ($fileBitrate) premašuje postavljeno ograničenje strujanja ($maxBitrate).';
  }

  @override
  String transcodeServerBitrateExceededWithValues(
    String fileBitrate,
    String maxBitrate,
  ) {
    return 'Brzina prijenosa datoteke ($fileBitrate) premašuje ograničenje strujanja postavljeno na poslužitelju ($maxBitrate).';
  }

  @override
  String get transcodeBitrateHint =>
      'Savjet: Povećajte opciju „Maks. brzina prijenosa strujanja” u postavkama reprodukcije kako biste omogućili izravno strujanje.';

  @override
  String get transcodeResolutionHint =>
      'Savjet: Povećajte opciju „Najveća razlučivost” u postavkama reprodukcije kako biste omogućili izravno strujanje.';

  @override
  String get transcodeVideoRangeNotSupported =>
      'Ovaj zaslon ne podržava dinamički raspon videa (npr. Dolby Vision / HDR).';

  @override
  String get transcodeDolbyVisionProfile7ElDisabled =>
      'Izravna reprodukcija sloja poboljšanja za Dolby Vision Profile 7 je onemogućena.';

  @override
  String get transcodeDolbyVisionProfile7ElHint =>
      'Savjet: Uključite opciju „Izravna reprodukcija za Dolby Vision Profile 7” u postavkama reprodukcije ako to vaš zaslon podržava.';

  @override
  String get transcodeDolbyVisionFallbackPreferenceTranscode =>
      'Prema korisničkim postavkama za rezervni način formata Dolby Vision daje se prednost transkodiranju.';

  @override
  String get transcodeDolbyVisionFallbackHint =>
      'Savjet: Postavite opciju „Rezervni način za Dolby Vision” na „Reprodukcija kao HDR10” u postavkama reprodukcije kako biste izbjegli transkodiranje.';

  @override
  String get transcodeDisplayReportsNoHdr =>
      'Spojeni zaslon ne javlja podršku za HDR ni Dolby Vision.';

  @override
  String get transcodeDisplayLacksHdr10ForFallback =>
      'Spojeni zaslon nema podršku za HDR10 potrebnu za rezervni način formata Dolby Vision.';

  @override
  String get transcodeAudioSampleRateNotSupported =>
      'Frekvencija uzorkovanja zvuka nije podržana.';

  @override
  String get transcodeAudioBitDepthNotSupported =>
      'Bitna dubina zvuka nije podržana.';

  @override
  String get transcodeRefFramesNotSupported =>
      'Referentni kadrovi videa premašuju ograničenja reproduktora.';

  @override
  String get transcodeAnamorphicVideoNotSupported =>
      'Anamorfni video nije podržan.';

  @override
  String get transcodeInterlacedVideoNotSupported =>
      'Isprepleteni videozapis nije podržan.';

  @override
  String get transcodeSecondaryAudioNotSupported =>
      'Sekundarni zvučni zapis zahtijeva transkodiranje.';

  @override
  String get transcodeDirectPlayError =>
      'Izravna reprodukcija nije podržana za ovaj medijski format.';

  @override
  String get sortServerOrder => 'Redoslijed na poslužitelju';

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
    return 'Sortiranje: $option';
  }

  @override
  String get playlistSortOptions => 'Opcije sortiranja popisa za reprodukciju';

  @override
  String playlistSortPill(String sort) {
    return 'Sortiranje: $sort';
  }

  @override
  String playlistFilterPill(String filter) {
    return 'Filtar: $filter';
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
  String get addToWatchlist => 'Dodajte na popis za gledanje';

  @override
  String get removeFromWatchlist => 'Uklonite s popisa za gledanje';

  @override
  String get watchlistUpdateFailed => 'Nije moguće ažurirati popis za gledanje';

  @override
  String get adminSearchParameters => 'Parametri pretraživanja';

  @override
  String get adminCurrentMetadata => 'Trenutačni metapodaci';

  @override
  String get adminLabelYear => 'Godina';

  @override
  String get adminReplaceImages => 'Zamijenite postojeće slike';

  @override
  String get adminBackToSearch => 'Natrag na kriterije pretraživanja';

  @override
  String get grouping => 'Grupiranje';

  @override
  String get groupByType => 'Grupiranje prema vrsti';

  @override
  String get playlistTypes => 'Vrste popisa za reprodukciju';

  @override
  String get playlistTypeVideo => 'Video';

  @override
  String get playlistTypeMusicVideo => 'Glazbeni video';

  @override
  String get playlistTypeAudio => 'Zvuk (glazba)';

  @override
  String get playlistTypeAudiobook => 'Audioknjiga';

  @override
  String get playlistTypeBook => 'Knjiga';

  @override
  String get playlistTypePhoto => 'Fotografija';

  @override
  String get playlistTypeMixed => 'Mješovito';

  @override
  String get videoPlaylistsSection => 'Popisi za reprodukciju videozapisa';

  @override
  String get musicVideoPlaylistsSection =>
      'Popisi za reprodukciju glazbenih spotova';

  @override
  String get audioPlaylistsSection => 'Audiopopisi za reprodukciju';

  @override
  String get audiobookPlaylistsSection => 'Popisi za reprodukciju audioknjiga';

  @override
  String get bookPlaylistsSection => 'Popisi za reprodukciju knjiga';

  @override
  String get photoPlaylistsSection => 'Popisi fotografija';

  @override
  String get mixedPlaylistsSection => 'Mješoviti popisi za reprodukciju';

  @override
  String get currentTime => 'Trenutačno vrijeme';

  @override
  String get playbackTimeDisplay => 'Vrijeme na traci napretka';

  @override
  String get settingsPlaybackTimeDisplayDescription =>
      'Odaberite koje se oznake vremena prikazuju uz traku napretka reprodukcije.';

  @override
  String get playbackTimeTotal => 'Ukupno trajanje';

  @override
  String get playbackTimeRemaining => 'Preostalo vrijeme';

  @override
  String get playbackTimeEndsAt => 'Završava u';

  @override
  String get playbackTimeElapsed => 'Proteklo vrijeme';

  @override
  String get playbackTimeVideoSection => 'Videoreproduktor';

  @override
  String get playbackTimeMusicSection => 'Glazbeni reproduktor';

  @override
  String get playbackTimeSlotDescription =>
      'Odaberite što će se ovdje prikazivati ili to sakrijte.';

  @override
  String get playbackTimeAboveBarLeft => 'Iznad trake, lijevo';

  @override
  String get playbackTimeAboveBarCenter => 'Iznad trake, sredina';

  @override
  String get playbackTimeAboveBarRight => 'Iznad trake, desno';

  @override
  String get playbackTimeBelowBarLeft => 'Ispod trake, lijevo';

  @override
  String get playbackTimeBelowBarCenter => 'Ispod trake, sredina';

  @override
  String get playbackTimeBelowBarRight => 'Ispod trake, desno';

  @override
  String get settingsMusicPlaybackTimeDescription =>
      'Odaberite što će se prikazivati na desnoj strani trake napretka glazbe.';

  @override
  String get groupByTitle => 'Grupiranje prema';

  @override
  String get groupByDecade => 'Desetljeće (godina)';

  @override
  String get groupByParentalRating => 'Dobna oznaka';

  @override
  String get groupByStudio => 'Studio';

  @override
  String get showAlphabeticalFilters => 'Prikažite abecedu';

  @override
  String get libraryFolderView => 'Prikaz po mapama';

  @override
  String get personalRatingStyle => 'Stil osobne ocjene';

  @override
  String get personalRatingThumbs => 'Sviđa mi se / ne sviđa mi se';

  @override
  String get personalRatingStars => '5 zvjezdica';

  @override
  String get personalRatingNumeric => 'Brojčana ocjena do 10';

  @override
  String get personalRatingIntervals => 'Koraci ocjenjivanja';

  @override
  String get personalRatingIntervalWhole => 'Cijeli (1)';

  @override
  String get personalRatingIntervalHalf => 'Pola (0,5)';

  @override
  String get personalRatingIntervalQuarter => 'Četvrtina (0,25)';

  @override
  String get rate => 'Ocijenite';

  @override
  String get like => 'Sviđa mi se';

  @override
  String get dislike => 'Ne sviđa mi se';

  @override
  String get personalRatingClear => 'Uklonite ocjenu';

  @override
  String get personalRatingRated => 'Ocijenjeno';

  @override
  String get personalRatingMine => 'Moja ocjena';

  @override
  String get personalRatingSaveFailed => 'Spremanje ocjene nije uspjelo';

  @override
  String get increase => 'Povećajte';

  @override
  String get decrease => 'Smanjite';

  @override
  String personalRatingOutOfTen(String rating) {
    return '$rating / 10';
  }

  @override
  String personalRatingOutOfFive(String rating) {
    return '$rating / 5';
  }

  @override
  String get filterInProgress => 'U tijeku';

  @override
  String get filterUnreleased => 'Neobjavljeno';

  @override
  String get filterTrailers => 'Najave';

  @override
  String get filterExtras => 'Dodaci';

  @override
  String get filterThemeSongs => 'Tematske pjesme';

  @override
  String get filterThemeVideos => 'Tematski videozapisi';

  @override
  String get source => 'Izvor';

  @override
  String get years => 'Godine';

  @override
  String get audioLanguage => 'Jezik zvuka';

  @override
  String get subtitleLanguage => 'Jezik titlova';

  @override
  String get clearFilters => 'Očistite filtre';

  @override
  String get seerrShortcutsRow => 'Pregled usluge Seerr';

  @override
  String get seerrReleased => 'Objavljeno';

  @override
  String get seerrMinRating => 'Najniža ocjena';

  @override
  String get seerrMinVotes => 'Najmanji broj glasova';

  @override
  String get seerrOriginalLanguage => 'Izvorni jezik';

  @override
  String get seerrRuntime => 'Trajanje';

  @override
  String get seerrStatusReturning => 'Vraća se';

  @override
  String get seerrStatusPlanned => 'Planirano';

  @override
  String get seerrStatusInProduction => 'U produkciji';

  @override
  String get seerrStatusCanceled => 'Otkazano';

  @override
  String get seerrStatusPilot => 'Pilot';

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
  String get subtitleHdrSeparate => 'Zaseban stil za HDR';

  @override
  String get subtitleHdrSeparateSubtitle =>
      'Bijela je u HDR-u znatno svjetlija nego u SDR-u, pa tamniji stil ovdje sprječava bliještanje';

  @override
  String get subtitleBold => 'Podebljani tekst';

  @override
  String get subtitleStrokeWidth => 'Debljina obruba teksta';

  @override
  String get subtitleFont => 'Font';

  @override
  String get subtitleFontDescription =>
      'Fontovi se preuzimaju s usluge Google Fonts pri prvom odabiru';

  @override
  String subtitleFontDownloadFailed(String font) {
    return 'Nije moguće preuzeti font $font';
  }

  @override
  String get subtitleShadow => 'Sjena teksta';

  @override
  String get subtitleShadowIntensity => 'Intenzitet sjene';

  @override
  String get subtitleShadowOffset => 'Pomak sjene';

  @override
  String get subtitleShadowBlur => 'Zamućenje sjene';

  @override
  String get scrollSensitivity => 'Osjetljivost pomicanja';

  @override
  String get scrollSensitivitySubtitle =>
      'Koliko se sadržaj pomakne jednim okretajem kotačića miša';

  @override
  String get mediaDetailsAndSpoilers => 'Pojedinosti o medijima i spojleri';

  @override
  String get openTrailersExternally => 'Otvaranje najava u vanjskoj aplikaciji';

  @override
  String get openTrailersExternallySubtitle =>
      'Najave se otvaraju u aplikaciji YouTube ili pregledniku umjesto u ugrađenom reproduktoru';

  @override
  String get hideDetailsMediaDescription => 'Sakrijte opis sadržaja';

  @override
  String get hideDetailsMediaDescriptionSubtitle =>
      'Sakrijte opisni tekst filma ili epizode.';

  @override
  String get toggleMediaDescriptionVisibility => 'Vidljivost opisa sadržaja';

  @override
  String get toggleMediaDescriptionVisibilityDescription =>
      'Skriva opise sadržaja na različitim stranicama s pojedinostima.';

  @override
  String get mediaDescriptionVisibilityTitle => 'Vidljivost opisa sadržaja';

  @override
  String get hideMediaDescriptionMovie => 'Stranice filmova';

  @override
  String get hideMediaDescriptionMovieSubtitle =>
      'Skriva opise na stranicama s pojedinostima o filmovima';

  @override
  String get hideMediaDescriptionShow => 'Stranice serija';

  @override
  String get hideMediaDescriptionShowSubtitle =>
      'Skriva opise na stranicama s pojedinostima o TV serijama';

  @override
  String get hideMediaDescriptionSeason => 'Stranice sezona';

  @override
  String get hideMediaDescriptionSeasonSubtitle =>
      'Skriva opise na stranicama s pojedinostima o sezonama';

  @override
  String get hideMediaDescriptionEpisode => 'Stranice epizoda';

  @override
  String get hideMediaDescriptionEpisodeSubtitle =>
      'Skriva opise na stranicama s pojedinostima o epizodama, popisima epizoda sezone i u ladici reproduktora';

  @override
  String get hideMediaDescriptionBoxSet => 'Stranice zbirki';

  @override
  String get hideMediaDescriptionBoxSetSubtitle =>
      'Skriva opise na stranicama zbirki i kompleta';

  @override
  String get detailUseSeriesThumbnails => 'Upotrijebite sličice serije';

  @override
  String get detailUseSeriesThumbnailsSubtitle =>
      'Zamijenite sve sličice sličicom serije na stranici s detaljima Classic';

  @override
  String get minimalistEpisodeDetails =>
      'Pojedinosti epizode u minimalističkom stilu';

  @override
  String get minimalistEpisodeDetailsSubtitle =>
      'Prikažite opis, trajanje i napredak svake epizode na karticama epizoda u minimalističkom stilu.';

  @override
  String get hideHomeMediaDescription => 'Sakrijte opis sadržaja';

  @override
  String get hideHomeMediaDescriptionSubtitle =>
      'Sakrijte opisni tekst filma ili epizode.';

  @override
  String get hideHomeWatchProgress => 'Sakrijte napredak gledanja';

  @override
  String get hideHomeWatchProgressSubtitle =>
      'Sakrijte traku napretka na plakatima naslova koje ste počeli gledati.';

  @override
  String get hideHomeUnwatchedCount => 'Skrivanje broja nepogledanih';

  @override
  String get hideHomeUnwatchedCountSubtitle =>
      'Sakrijte značku koja prikazuje koliko je epizoda preostalo za gledanje.';

  @override
  String get continueWatchingAndNextUpHeader =>
      '„Nastavite gledati” i „Slijedi”';

  @override
  String get setupSkip => 'Preskočite postavljanje';

  @override
  String get setupNavbarQuestion => 'Gdje postaviti navigaciju?';

  @override
  String get setupMediaBarQuestion =>
      'Kako bi gornji dio početnog zaslona trebao izgledati?';

  @override
  String get setupHomeRowsQuestion => 'Kako bi vaši redci trebali izgledati?';

  @override
  String get setupDetailQuestion =>
      'Kako bi film ili serija trebali izgledati kada ih otvorite?';

  @override
  String get setupTourQuestion => 'Sve je spremno. Evo što vas još očekuje.';

  @override
  String get setupPlaybackLanguages => 'Jezici reprodukcije';

  @override
  String get setupOptional => 'Neobvezno';

  @override
  String get setupStyleClassic => 'Klasični';

  @override
  String get setupStyleModern => 'Moderni';

  @override
  String get setupRowsClassicHint =>
      'Kompaktno. Više redova na zaslonu odjednom.';

  @override
  String get setupRowsModernHint => 'Veće kartice s naslovima ispod.';

  @override
  String get setupRowsCarouselHint =>
      'Plakati s velikom pločom s detaljima ispod.';

  @override
  String get setupDetailClassicHint => 'Sve je centrirano u jednom stupcu.';

  @override
  String get setupDetailModernHint =>
      'Filmski stil s karticama za glumačku postavu i dodatke.';

  @override
  String get setupStyleSpotlight => 'Spotlight';

  @override
  String get setupDetailSpotlightHint =>
      'Istaknuti prikaz u prvom planu, sa skočnim karticama za glumačku postavu i dodatke.';

  @override
  String get setupStyleNouveau => 'Nouveau';

  @override
  String get setupDetailNouveauHint =>
      'Prikaz preko cijelog zaslona s odjeljcima složenima jedan ispod drugoga umjesto kartica.';

  @override
  String get setupStyleMinimalist => 'Minimalistički';

  @override
  String get setupDetailMinimalistHint =>
      'Naslovna slika, jedan gumb za reprodukciju i epizode.';

  @override
  String get setupStyleStage => 'Pozornica';

  @override
  String get setupDetailStageHint =>
      'Plakat u prvom planu, s gumbom za reprodukciju ispod njega i pojedinostima pokraj njega.';

  @override
  String get setupStylePremiere => 'Premijera';

  @override
  String get setupDetailPremiereHint =>
      'Naslov na sredini pozadinske slike preko cijelog zaslona, sa svim ostalim niže na stranici.';

  @override
  String get setupStyleQuickLook => 'Brzi pregled';

  @override
  String get setupDetailQuickLookHint =>
      'Ploča preko zaslona na kojem ste bili, s reprodukcijom i osnovnim detaljima, a od cijele stranice dijeli vas jedan pritisak.';

  @override
  String get setupStyleFrost => 'Mraz';

  @override
  String get setupDetailFrostHint =>
      'Naslov u staklenom prozoru preko zamućene slike, s karticama ispod gumba.';

  @override
  String get setupStyleMarquee => 'Marquee';

  @override
  String get setupDetailMarqueeHint =>
      'Osvijetljene kartice iznad naslova, gumb za reprodukciju u obliku ulaznice i svaki dio stranice na vlastitoj kartici.';

  @override
  String get marqueeNowShowing => 'Upravo se prikazuje';

  @override
  String get marqueeDirectorsWriters => 'Redatelji i scenaristi';

  @override
  String get marqueePartOf => 'U zbirkama';

  @override
  String marqueeEpisodeNumber(int episode) {
    return 'E$episode';
  }

  @override
  String marqueeEpisodeRange(int first, int last) {
    return 'E$first-$last';
  }

  @override
  String get marqueeDirectPlayYes => 'Izravna reprodukcija na ovom uređaju';

  @override
  String get marqueeEpisodeDetails => 'Pojedinosti epizode';

  @override
  String get marqueeOpenSeason => 'Otvorite sezonu';

  @override
  String get marqueeNowReading => 'Upravo se čita';

  @override
  String marqueeSeriesBook(String series, int number) {
    return '$series, knjiga $number';
  }

  @override
  String marqueeChapterOf(int number, int count) {
    return 'Poglavlje $number od $count';
  }

  @override
  String get marqueePerson => 'Osoba';

  @override
  String marqueeInTitles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'U $count naslova',
      few: 'U $count naslova',
      one: 'U $count naslovu',
    );
    return '$_temp0';
  }

  @override
  String get marqueeComingSoon => 'Uskoro';

  @override
  String get marqueeNotInLibrary => 'Nije u vašoj medijateci';

  @override
  String marqueeRequestedOn(String date) {
    return 'Zatraženo: $date';
  }

  @override
  String get marqueeArtist => 'Izvođač';

  @override
  String marqueeItemCount(int count) {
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
  String marqueeFilmCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count filmova',
      few: '$count filma',
      one: '$count film',
    );
    return '$_temp0';
  }

  @override
  String marqueeFilmOf(int position, int count) {
    return '$position od $count';
  }

  @override
  String marqueeInLibrary(int count) {
    return '$count u vašoj medijateci';
  }

  @override
  String get marqueeDirectPlayNo => 'Transkodira se na ovom uređaju';

  @override
  String get setupNavbarStyleQuestion => 'Kako treba izgledati donja traka?';

  @override
  String get setupTopNavbarStyleQuestion =>
      'Kako bi gornja traka trebala izgledati?';

  @override
  String get setupSidebarStyleQuestion =>
      'Kako bi bočna traka trebala izgledati?';

  @override
  String get setupNavbarStyleDockHint =>
      'Lebdeća kapsula s oznakama ispod svake kartice.';

  @override
  String get setupNavbarStyleSplitHint =>
      'Pretraživanje ima vlastiti gumb, a traka se smanjuje dok pomičete sadržaj.';

  @override
  String get setupNavbarStyleStripHint => 'Traka pune širine uz donji rub.';

  @override
  String get setupPickALook => 'Odaberite izgled';

  @override
  String get setupTourMoreHeader => 'U postavkama vas čeka još toga';

  @override
  String get setupTourBulletRequests => 'Zahtjevi putem usluge Seerr';

  @override
  String get setupTourBulletThemes => 'Prilagođene teme';

  @override
  String get setupTourBulletDownloads => 'Izvanmrežna preuzimanja';

  @override
  String get setupTourBulletMore => 'I još mnogo toga';

  @override
  String setupStepOf(int current, int total) {
    return 'Korak $current od $total';
  }

  @override
  String get setupCurrent => 'Trenutačno';

  @override
  String get setupMoonbaseTitle => 'Dodajte Moonbase na svoj poslužitelj';

  @override
  String get setupMoonbaseHint =>
      'Besplatni dodatak za poslužitelj koji otključava više značajki aplikacije Moonfin';

  @override
  String get setupMoonbaseIntro =>
      'Moonbase je besplatan i radi na vašem poslužitelju. Uz njega Moonfin dobiva:';

  @override
  String get setupMoonbaseAskAdmin =>
      'Samo administrator poslužitelja može to instalirati. Pošaljite mu ovu poveznicu.';

  @override
  String get setupMoonbaseManualSteps =>
      'Za instalaciju je potrebno nekoliko koraka na vašem poslužitelju. Svi se nalaze na ovoj poveznici.';

  @override
  String get setupMoonbaseInstalling => 'Instaliranje dodatka Moonbase...';

  @override
  String get setupMoonbaseInstalled =>
      'Dodatak Moonbase je instaliran. Aktivirat će se nakon ponovnog pokretanja poslužitelja, što će zaustaviti sve što se trenutačno reproducira.';

  @override
  String get setupMoonbaseRestarting =>
      'Poslužitelj se ponovno pokreće. Moonbase će se uključiti čim opet bude dostupan.';

  @override
  String get moonbaseFeatureSync =>
      'Postavke sinkronizirane na svim vašim uređajima';

  @override
  String get moonbaseFeatureRatings =>
      'Dodatne ocjene i recenzije sa servisa TMDB';

  @override
  String get moonbaseFeatureRows =>
      'Prilagođeni redovi s vaših omiljenih popisa';

  @override
  String get moonbaseFeatureGames =>
      'Retro igre sa sinkroniziranim spremljenim pozicijama';

  @override
  String get moonbaseFeatureCalendar => 'Kalendar nadolazećih naslova';

  @override
  String get moonbaseFeatureCollections =>
      'Vlastiti redoslijed za svaku zbirku';

  @override
  String get moonbaseFeatureMessages =>
      'Poruke administratora vašeg poslužitelja';

  @override
  String setupMoonbaseInstallFailed(String error) {
    return 'Dodatak Moonbase nije moguće instalirati. $error';
  }

  @override
  String get setupTvHint =>
      'Gore i dolje za pregled · OK za odabir · Natrag dvaput za preskakanje';

  @override
  String get setupNavbarTopHint => 'Kartice na vrhu zaslona.';

  @override
  String get setupNavbarLeftHint => 'Tanka traka s ikonama uz lijevu stranu.';

  @override
  String get setupNavbarBottomHint => 'Kartice uz donji rub, nadohvat palca.';

  @override
  String get setupMediaBarMoonfinHint =>
      'Veliki vizual s naslovom, pojedinostima i opisom preko njega.';

  @override
  String get setupMediaBarMakdHint =>
      'Veliki vizual s istaknutim logotipom naslova.';

  @override
  String get setupMediaBarBookshelfHint =>
      'Naslovi poslagani kao hrptovi knjiga, s istaknutim naslovom okrenutim prema naprijed.';

  @override
  String get setupMediaBarGalleryHint =>
      'Istaknuti naslov otvoren je u punoj veličini, a sljedećih nekoliko poredano je uz njega.';

  @override
  String get setupMediaBarBannerHint =>
      'Kraći baner iznad vaših redaka, kako bi ih više stalo na zaslon.';

  @override
  String get setupMediaBarAyaHint =>
      'Naslovna slika u prvom planu unutar uokvirene ploče, s vašim retcima odmah ispod.';

  @override
  String get setupMediaBarOffHint =>
      'Bez istaknutog područja. Početna izravno prikazuje vaše redove.';

  @override
  String get runSetupAgain => 'Ponovno pokrenite postavljanje';

  @override
  String get serverMessages => 'Poruke';

  @override
  String get serverMessagesEmpty => 'Još nema poruka s vašeg poslužitelja';

  @override
  String get serverMessagesMarkAllRead => 'Označite sve kao pročitano';

  @override
  String get serverMessagesShowButton => 'Prikažite gumb za poruke';

  @override
  String get serverMessagesShowButtonSubtitle =>
      'Dodaje gumb u izbornik za poruke koje šalje administrator vašeg poslužitelja';

  @override
  String get showBookDiscoverTab => 'Prikažite otkrivanje u medijateci knjiga';

  @override
  String get showBookDiscoverTabDescription =>
      'Pregledavajte naslove sa servisa Open Library i LibriVox u svojim medijatekama knjiga i audioknjiga';

  @override
  String get bookFoldersAsSeries => 'Mape knjiga smatrajte serijama';

  @override
  String get bookFoldersAsSeriesDescription =>
      'Tretirajte mape s knjigama kao serije umjesto da se oslanjate na metapodatke pojedinačnih knjiga';

  @override
  String get autoDownloadNewEpisodes => 'Automatski preuzimajte nove epizode';

  @override
  String get autoDownloadStop => 'Zaustavite automatsko preuzimanje';

  @override
  String autoDownloadKeepUnwatchedSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Preuzima nove epizode, najviše $count nepogledanih istodobno',
      few: 'Preuzima nove epizode, najviše $count nepogledane istodobno',
      one: 'Preuzima nove epizode, najviše $count nepogledanu istodobno',
      zero: 'Preuzima svaku novu epizodu',
    );
    return '$_temp0';
  }

  @override
  String autoDownloadStopSubtitle(String quality) {
    return 'Uključeno • $quality';
  }

  @override
  String get autoDownloadTranscodedForegroundNote =>
      'Transkodirane kvalitete preuzimaju se samo dok je Moonfin otvoren. Izvorna kvaliteta preuzima se i u pozadini.';

  @override
  String get autoDownloadTranscodedRunningNote =>
      'Transkodirana preuzimanja ne mogu se nastaviti nakon prekida i počinju ispočetka. Izvorna kvaliteta može se nastaviti.';

  @override
  String get autoDownloadForegroundOnly =>
      'Preuzima se samo dok je Moonfin otvoren';

  @override
  String get autoDownloadQualityTitle => 'Kvaliteta automatskog preuzimanja';

  @override
  String autoDownloadEnabledFor(String title) {
    return 'Automatsko preuzimanje uključeno za naslov $title';
  }

  @override
  String autoDownloadStoppedFor(String title) {
    return 'Automatsko preuzimanje zaustavljeno za naslov $title';
  }

  @override
  String get smartDownloadsSection => 'Pametna preuzimanja';

  @override
  String get smartDownloadsEnable => 'Preuzimanje sljedećih epizoda';

  @override
  String get smartDownloadsEnableDescription =>
      'Kada dovršite epizodu na bilo kojem uređaju, Moonfin preuzima sljedeće. Tako preuzete epizode brišu se nakon što ih pogledate.';

  @override
  String get smartDownloadsKeepReady => 'Broj epizoda koje ostaju preuzete';

  @override
  String smartDownloadsKeepReadySubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Sljedećih $count epizoda ostaje preuzeto',
      few: 'Sljedeće $count epizode ostaju preuzete',
      one: 'Sljedeća $count epizoda ostaje preuzeta',
    );
    return '$_temp0';
  }

  @override
  String get smartDownloadsKeepReadyLowered =>
      'Već preuzete epizode ostaju na vašem uređaju. Novi broj primjenjuje se na buduća preuzimanja.';

  @override
  String get autoDownloadSection => 'Automatska preuzimanja';

  @override
  String get autoDownloadEnable => 'Omogućite automatska preuzimanja';

  @override
  String get autoDownloadEnableSubtitle =>
      'Preuzima nove epizode serija koje pratite. Postojeće epizode i dalje možete preuzeti ručno.';

  @override
  String get autoDownloadKeepUnwatched => 'Broj nepogledanih epizoda';

  @override
  String get autoDownloadKeepAll => 'Sve';

  @override
  String get autoDownloadDelete => 'Brisanje preuzetih epizoda';

  @override
  String get autoDownloadDeleteFollowedSubtitle =>
      'Kada ukloniti preuzete epizode serija koje pratite nakon što ih pogledate';

  @override
  String get removeWatchedDownloads => 'Uklanjanje pogledanih preuzimanja';

  @override
  String get removeWatchedDownloadsSubtitle =>
      'Kada ukloniti epizode i filmove koje ste sami preuzeli. Uklanjaju se samo oni koje pogledate nakon što uključite ovu postavku';

  @override
  String get removeWatchedAsk => 'Pitajte me';

  @override
  String get deleteFinishedDownloadTitle =>
      'Želite li obrisati ovo preuzimanje?';

  @override
  String deleteFinishedDownloadMessage(String title) {
    return 'Pogledali ste naslov $title. Obrišite preuzimanje kako biste oslobodili prostor ili ga zadržite da vas više ne pitamo.';
  }

  @override
  String get notNow => 'Ne sada';

  @override
  String get keepDownloaded => 'Zadržite preuzeto';

  @override
  String get keepDownloadedSubtitle =>
      'Nikada se ne uklanja automatski nakon gledanja';

  @override
  String get autoDownloadDeleteNever => 'Nikada';

  @override
  String get autoDownloadDeleteImmediately => 'Odmah nakon gledanja';

  @override
  String get autoDownloadDeleteAfterDay => '1 dan nakon gledanja';

  @override
  String get autoDownloadDeleteAfterWeek => '1 tjedan nakon gledanja';

  @override
  String get autoDownloadBackgroundRefresh => 'Provjera u pozadini';

  @override
  String get autoDownloadBackgroundRefreshSubtitle =>
      'Dopustite sustavu da povremeno provjerava nove epizode dok je Moonfin zatvoren';

  @override
  String get autoDownloadBackgroundRefreshDenied =>
      'Osvježavanje aplikacija u pozadini onemogućeno je za Moonfin. Omogućite ga u postavkama sustava iOS.';

  @override
  String get autoDownloadBackgroundRestrictedAndroid =>
      'Upotreba u pozadini ograničena je za Moonfin u postavkama sustava Android.';

  @override
  String get autoDownloadCheckNow => 'Provjerite sada';

  @override
  String get autoDownloadChecking => 'Provjera...';

  @override
  String get autoDownloadNeverChecked => 'Još nije provjereno';

  @override
  String autoDownloadLastCheck(String when, int queued) {
    String _temp0 = intl.Intl.pluralLogic(
      queued,
      locale: localeName,
      other: '$queued epizoda na čekanju',
      few: '$queued epizode na čekanju',
      one: '$queued epizoda na čekanju',
      zero: 'nema novosti',
    );
    return 'Posljednja provjera $when: $_temp0';
  }

  @override
  String autoDownloadLastCheckFailed(String when, String error) {
    return 'Posljednja provjera ($when) nije uspjela: $error';
  }

  @override
  String get autoDownloadFollowedSeries => 'Serije koje pratite';

  @override
  String get autoDownloadNoSubscriptions =>
      'Otvorite seriju i odaberite „Automatsko preuzimanje novih epizoda” u izborniku preuzimanja';

  @override
  String get autoDownloadRemove => 'Prestanite pratiti';

  @override
  String get autoDownloadStorageFull => 'Nedovoljno prostora za pohranu';

  @override
  String get autoDownloadWaitingForWifi => 'Čeka se Wi-Fi';

  @override
  String get downloadNotificationRunning => 'Preuzimanje';

  @override
  String downloadNotificationRunningBatch(int done, int total) {
    return 'Preuzimanje ($done/$total)';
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
      other: 'Preuzimanja dovršena',
      few: 'Preuzimanja dovršena',
      one: 'Preuzimanja dovršena',
    );
    return '$_temp0';
  }

  @override
  String downloadNotificationSaved(String name) {
    return '$name — spremljeno za izvanmrežno gledanje';
  }

  @override
  String downloadNotificationSavedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count stavki spremljeno za izvanmrežno korištenje',
      few: '$count stavke spremljene za izvanmrežno korištenje',
      one: '$count stavka spremljena za izvanmrežno korištenje',
    );
    return '$_temp0';
  }

  @override
  String downloadNotificationSeriesEpisodes(String series, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count epizoda',
      few: '$count epizode',
      one: '$count epizoda',
    );
    return '$series: $_temp0';
  }

  @override
  String get downloadNotificationFailedTitle => 'Preuzimanje nije uspjelo';

  @override
  String downloadNotificationFailedBody(String name, String error) {
    return '$name: $error';
  }

  @override
  String get serverMessagesNotificationTitle => 'Udaljena poruka';

  @override
  String get serverMessagesNotificationReceived => 'Primljena poruka';

  @override
  String get downloadStorageLimitReached =>
      'Dosegnuto je ograničenje prostora za pohranu. Oslobodite prostor ili povećajte ograničenje.';

  @override
  String downloadNotEnoughStorage(String needed, String free) {
    return 'Nedovoljno prostora za pohranu: potrebno $needed, slobodno $free';
  }

  @override
  String get autoDownloadStorageFullTitle =>
      'Nedovoljno prostora za pohranu novih epizoda';

  @override
  String autoDownloadStorageFullBody(int count, String name, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count epizoda čeka prostor.',
      few: '$count epizode čekaju prostor.',
      one: '$count epizoda čeka prostor.',
    );
    return '$_temp0 Oslobodite prostor ili povećajte ograničenje preuzimanja.';
  }

  @override
  String get pageTransitions => 'Prijelazi između stranica';

  @override
  String get pageTransitionsSubtitle =>
      'Prilagođava trajanje postupnog prijelaza pri kretanju između stranica';

  @override
  String get navigationSpeed => 'Brzina navigacije';

  @override
  String get navigationSpeedSubtitle =>
      'Prilagođava koliko se brzo indikator fokusa pomiče između stavki i redaka';

  @override
  String get modernCardsTransitionSpeed => 'Brzina prijelaza modernih kartica';

  @override
  String get modernCardsTransitionSpeedSubtitle =>
      'Prilagođava brzinu animacije pri proširivanju modernih kartica u fokusu';

  @override
  String get animationSpeedExtraSlow => 'Izuzetno sporo';

  @override
  String get animationSpeedSlow => 'Sporo';

  @override
  String get animationSpeedMedium => 'srednje';

  @override
  String get animationSpeedFast => 'Brzo';

  @override
  String get animationSpeedOff => 'Isključeno';

  @override
  String get pageTransitionFadeNone => 'Bez prijelaza';

  @override
  String get pageTransitionFadeShort => 'Kratki prijelaz';

  @override
  String get pageTransitionFadeMedium => 'Srednji prijelaz';

  @override
  String get pageTransitionFadeLong => 'Dugi prijelaz';

  @override
  String get siriRemoteSwipeSensitivity =>
      'Osjetljivost klizanja po dodirnoj površini';

  @override
  String get siriRemoteSwipeSensitivityDescription =>
      'Koliko se daleko fokus pomiče pri svakom klizanju po dodirnoj površini daljinskog upravljača Siri Remote';

  @override
  String get appleTvHomeScreen => 'Početni zaslon uređaja Apple TV';

  @override
  String get topShelf => 'Top Shelf';

  @override
  String get topShelfDescription =>
      'Što početni zaslon uređaja Apple TV prikazuje iznad ikone aplikacije Moonfin kada je odabrana. Ova postavka ostaje na ovom uređaju.';

  @override
  String get topShelfLatestMedia => 'Najnoviji sadržaji';

  @override
  String get topShelfAppBanner => 'Baner Moonfin';

  @override
  String get keepVideoClearOfDynamicIsland =>
      'Prikaz videa izvan područja Dynamic Island';

  @override
  String get keepVideoClearOfDynamicIslandDescription =>
      'U vodoravnom položaju kućište kamere prekriva jedan rub zaslona. Ova postavka odmiče sliku od njega, što utječe samo na video dovoljno širok da dosegne do tog ruba.';

  @override
  String get bottomNavbarStyle => 'Stil donje trake';

  @override
  String get bottomNavbarStyleDock => 'Dock';

  @override
  String get bottomNavbarStyleSplit => 'Podijeljeno';

  @override
  String get bottomNavbarStyleStrip => 'Traka';

  @override
  String get bottomNavbarTabs => 'Kartice donje trake';

  @override
  String get bottomNavbarTabsDescription =>
      'Prikvačite do 3 kartice između kartica Početna i Vi. Sve ostalo nalazi se u izborniku donje navigacijske trake.';

  @override
  String get bottomNavbarTabsAutomatic => 'Automatski';

  @override
  String get bottomNavbarTabsPinned => 'Prikvačeno';

  @override
  String get bottomNavbarTabsAvailable => 'na raspolaganju';

  @override
  String get bottomNavbarTabsReset => 'Vratite na automatski odabir';

  @override
  String get bottomNavbarTabsLimit =>
      'Možete prikvačiti do 3 kartice. Uklonite jednu da biste prikvačili drugu.';

  @override
  String get bottomNavbarTabTurnedOff => 'Isključeno u odjeljku Gumbi';

  @override
  String get bottomNavbarSplitSearchNote =>
      'U stilu Podijeljeno stavka Pretraživanje uvijek ima vlastiti gumb.';

  @override
  String get bottomNavbarButtonsNote =>
      'Ove postavke određuju što se prikazuje u izborniku donje navigacijske trake i koje kartice možete prikvačiti na donju traku. Kartice koje su već na traci nisu ovdje navedene.';

  @override
  String get navYou => 'Vi';

  @override
  String get cinemaSkipPrerolls => 'Gumb za preskakanje u načinu Cinema Mode';

  @override
  String get cinemaSkipPrerollsDescription =>
      'Prikažite gumb „Preskočite” tijekom najava, reklama i drugih uvodnih sadržaja u načinu rada Kino.';

  @override
  String get detailsPage => 'Stranica s detaljima';

  @override
  String get storageAndDownloads => 'Pohrana i preuzimanja';

  @override
  String get integrations => 'Integracije';

  @override
  String get settingsSync => 'Sinkronizacija postavki';

  @override
  String get settingsSyncSubtitle =>
      'Sinkronizacija dodatka Moonbase i profili prilagodbe';

  @override
  String get navigationBar => 'Navigacijska traka';

  @override
  String get homeRows => 'Retci';

  @override
  String get arrangeRows => 'Raspoređivanje redaka';

  @override
  String get arrangeRowsSubtitle =>
      'Uključite ili isključite retke te ih pomičite tipkama Lijevo i Desno';

  @override
  String get homeRowsSubtitle =>
      'Uključite ili isključite retke te promijenite njihov redoslijed';

  @override
  String get rowOptions => 'Opcije redaka';

  @override
  String get rowOptionsSubtitle => 'Sortiranje i sadržaj za svaki red';

  @override
  String get imageTypePerRow => 'Vrsta slike po retku';

  @override
  String get externalSources => 'Vanjski izvori';

  @override
  String get qualityAndDecoding => 'Kvaliteta i dekodiranje';

  @override
  String get qualityAndDecodingSubtitle =>
      'Brzina prijenosa, razlučivost, dekodiranje, HDR i Dolby Vision';

  @override
  String get skippingAndAutoplay => 'Preskakanje i automatska reprodukcija';

  @override
  String get advancedPlayback => 'Napredna reprodukcija';

  @override
  String get advancedPlaybackSubtitle =>
      'Usmjeravanje reproduktora, vanjski reproduktori i mpv';

  @override
  String get advancedPlaybackOpenInExternalPlayer =>
      'Otvorite u vanjskom reproduktoru';

  @override
  String get advancedPlaybackTranscodeHigh =>
      'Transkodirani prijenos: visoka kvaliteta (1080p)';

  @override
  String get advancedPlaybackTranscodeMedium =>
      'Transkodirani prijenos: srednja kvaliteta (720p)';

  @override
  String get advancedPlaybackTranscodeLow =>
      'Transkodirani prijenos: niska kvaliteta (480p)';

  @override
  String get settingsAccountSubtitle =>
      'Prijava, PIN kod, dječji način, roditeljski nadzor i sinkronizacija postavki';

  @override
  String get settingsGeneralSubtitle => 'Jezik, sat, unos i performanse';

  @override
  String get settingsAppearanceSubtitle =>
      'Navigacija, početni zaslon, medijateke, stranica s detaljima i teme';

  @override
  String get settingsHomeScreenSubtitle =>
      'Retci, medijska traka, izgled i vanjski izvori';

  @override
  String get settingsLibrariesEntrySubtitle =>
      'Vidljivost medijateka, redoslijed i stranice medijateka';

  @override
  String get settingsDetailsPageSubtitle =>
      'Raspored, gumbi, odjeljci, ocjene i tematska glazba';

  @override
  String get settingsPlaybackSubtitle =>
      'Reproduktor, kvaliteta, zvuk, titlovi, preskakanje i zajedničko gledanje';

  @override
  String get settingsStorageSubtitle =>
      'Preuzimanja, mjesto pohrane i predmemorija slika';

  @override
  String get settingsServicesSubtitle => 'Seerr i značke postignuća';

  @override
  String get settingsSignInSection => 'Prijava';

  @override
  String get settingsFamilySection => 'Obitelj';

  @override
  String get settingsServersSection => 'Poslužitelji';

  @override
  String get settingsLanguageSection => 'Jezik';

  @override
  String get settingsInputSection => 'Unos';

  @override
  String get settingsMotionSection => 'Kretanje';

  @override
  String get settingsContentsSection => 'Sadržaj';

  @override
  String get settingsLooksSection => 'Izgled';

  @override
  String get settingsAudioAndSubtitlesSection => 'Zvuk i titlovi';

  @override
  String get settingsSkippingAndQueueSection => 'Preskakanje i red čekanja';

  @override
  String get settingsWatchTogetherSection => 'SyncPlay Omogućeno';

  @override
  String get settingsAdvancedSection => 'Napredno';

  @override
  String get settingsDecodingAndRenderingSection => 'Dekodiranje i iscrtavanje';

  @override
  String get settingsAudioStreamSection => 'Zvučni zapis';

  @override
  String get settingsAudioOutputSection => 'Izlaz zvuka';

  @override
  String get settingsPassthroughSettingsSection =>
      'Postavke izravnog prolaza zvuka';

  @override
  String get settingsSeerrHomePageRowsSection =>
      'Retci početne stranice za Seerr';

  @override
  String get settingsSavedCustomHomeRowsSection =>
      'Spremljeni prilagođeni retci početnog zaslona';

  @override
  String get settingsRewatchSection => 'Ponovno gledanje';

  @override
  String get favoritesSwitchViewSection => 'Promjena prikaza';

  @override
  String get playerSettingsSubtitle =>
      'Kontrole, premotavanje, tipke reproduktora i brzi pregled';

  @override
  String get siloPasswordChangeTitle => 'Odaberite novu lozinku';

  @override
  String get siloPasswordChangeMessage =>
      'Ovaj račun ima privremenu lozinku. Odaberite novu kako biste dovršili prijavu.';

  @override
  String get siloPasswordChangeNew => 'Nova lozinka';

  @override
  String get siloPasswordChangeConfirm => 'Potvrda nove lozinke';

  @override
  String get siloPasswordChangeSubmit => 'Promijenite lozinku';

  @override
  String siloPasswordChangeTooShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Upotrijebite najmanje $count znakova',
      few: 'Upotrijebite najmanje $count znaka',
      one: 'Upotrijebite najmanje $count znak',
    );
    return '$_temp0';
  }

  @override
  String get siloPasswordChangeTooLong => 'Ta je lozinka preduga';

  @override
  String get siloPasswordChangeMismatch => 'Lozinke se ne podudaraju';

  @override
  String get siloPasswordChangeSameAsTemporary =>
      'Odaberite lozinku različitu od privremene';

  @override
  String get siloPasswordChangeFailed =>
      'Promjena lozinke nije uspjela. Pokušajte ponovno.';

  @override
  String get siloPasswordChangeUnavailable =>
      'Ovaj račun ima privremenu lozinku, a ovaj poslužitelj ne dopušta njezinu promjenu ovdje. Promijenite je u web-aplikaciji Silo, a zatim se ponovno prijavite.';

  @override
  String get siloPasswordChangedSignInAgain =>
      'Lozinka je promijenjena. Prijavite se novom lozinkom.';

  @override
  String get siloServerRowSubtitle => 'S vašeg poslužitelja';

  @override
  String get playlistSortReleaseDate => 'Datum izlaska';

  @override
  String get playlistSortCriticRating => 'Ocjena kritike';

  @override
  String get playlistSortRuntime => 'Trajanje';

  @override
  String get playlistSortLastPlayed => 'Zadnje igrano';

  @override
  String get playlistSortPlayCount => 'Broj reprodukcija';

  @override
  String get playlistSortRandom => 'Nasumično';

  @override
  String playlistFilterActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aktivnih',
      few: '$count aktivna',
      one: '$count aktivan',
    );
    return '$_temp0';
  }

  @override
  String get playlistNoMatchingTracks =>
      'Nijedan zapis ne odgovara aktivnim filtrima';

  @override
  String get librarySortPlaylistOrder => 'Redoslijed popisa za reprodukciju';

  @override
  String get librarySortDateAdded => 'Datum dodavanja';

  @override
  String get librarySortDateEpisodeAdded => 'Datum dodavanja epizode';

  @override
  String get librarySortParentalRating => 'Dobna oznaka';

  @override
  String get librarySortMyRating => 'Moja ocjena';

  @override
  String get librarySortAlbumArtist => 'Izvođač albuma';

  @override
  String get librarySortAlbum => 'Album';

  @override
  String get librarySortArtist => 'Izvođač';

  @override
  String get librarySortTrackNumber => 'Broj zapisa';

  @override
  String get librarySortGenre => 'Žanr';

  @override
  String get librarySortFoldersFirst => 'Prvo mape';

  @override
  String get librarySortLength => 'Trajanje';

  @override
  String get homeScreenBackdrop => 'Pozadinska slika početnog zaslona';

  @override
  String get homeScreenBackdropFullScreen => 'Cijeli zaslon';

  @override
  String get homeScreenBackdropCorner => 'Kut';

  @override
  String get homeScreenBackdropTop => 'Vrh';

  @override
  String get detailsScreenBackdrop => 'Pozadinska slika zaslona detalja';

  @override
  String get shuffleBackdrops => 'Nasumične pozadinske slike';

  @override
  String get shuffleBackdropsDescription =>
      'Prikaz pozadinskih slika redoslijedom s poslužitelja ili nasumično';

  @override
  String get backdropDuration => 'Trajanje pozadinske slike';

  @override
  String get detailsBackdropSize => 'Veličina pozadinske slike';

  @override
  String get detailsBackdropFullScreen => 'Cijeli zaslon';

  @override
  String get detailsBackdropFit => 'Fit';

  @override
  String get libraryBackdrops => 'Pozadinske slike medijateke';

  @override
  String get playbackInfoChannel => 'Kanal';

  @override
  String get playbackInfoProgram => 'Emisija';

  @override
  String get playbackInfoWhy => 'Zašto';

  @override
  String get playbackInfoServerCompatibilityCheck =>
      'Provjera kompatibilnosti poslužitelja';

  @override
  String get playbackInfoBitrateUnavailable => 'Brzina prijenosa nije dostupna';

  @override
  String get playbackInfoQualityLimit => 'Ograničenje kvalitete';

  @override
  String get playbackInfoFrameRate => 'Brzina sličica';

  @override
  String get playbackInfoDelivery => 'Isporuka';

  @override
  String get playbackInfoFile => 'Datoteka';

  @override
  String get playbackInfoTechnical => 'Tehnički podaci';

  @override
  String get playbackInfoDevice => 'Uređaj';

  @override
  String get playbackInfoAudioRoute => 'Izlaz zvuka';

  @override
  String get playbackInfoSurround51 => '5.1 prostorni zvuk';

  @override
  String get playbackInfoSurround71 => '7.1 prostorni zvuk';

  @override
  String playbackInfoChannelCount(int count) {
    return '$count kanala';
  }

  @override
  String get playbackInfoBurnedIn => 'Upečeno na poslužitelju';

  @override
  String playbackInfoOriginal(String value, String original) {
    return '$value (izvorno $original)';
  }

  @override
  String playbackInfoConvertedFrom(String value, String source) {
    return '$value (pretvoreno iz $source)';
  }

  @override
  String playbackInfoResolutionConverted(
    String name,
    String size,
    String source,
  ) {
    return '$name ($size, pretvoreno iz $source)';
  }

  @override
  String get playbackInfoNoteDirectPlay =>
      'Reproducira se izvorna datoteka bez izmjena.';

  @override
  String get playbackInfoNoteDirectStream =>
      'Poslužitelj prepakirava datoteku bez pretvaranja.';

  @override
  String get playbackInfoNoteLiveRelay =>
      'Poslužitelj prosljeđuje kanal bez pretvorbe.';

  @override
  String playbackInfoFrameRateFrom(String rate, String source) {
    return '$rate fps ($source)';
  }

  @override
  String get playbackInfoRateSourceHeader => 'zaglavlje toka';

  @override
  String get playbackInfoRateSourceMeasured => 'izmjereno';

  @override
  String get playbackInfoRateSourceServer => 'poslužitelj';

  @override
  String get playbackInfoServerFrameRate =>
      'Broj sličica u sekundi (poslužitelj)';

  @override
  String get playbackInfoScan => 'Skeniranje';

  @override
  String get playbackInfoProgressive => 'Progresivno';

  @override
  String get playbackInfoInterlaced => 'Isprepleteno';

  @override
  String get playbackInfoRepeatedFields => 'Telecine (ponovljene poluslike)';

  @override
  String get playbackInfoHdmiOutput => 'HDMI izlaz';

  @override
  String playbackInfoDisplayMode(String width, String height, String rate) {
    return '$width×$height @ $rate Hz';
  }

  @override
  String get playbackInfoRateCorrections => 'Ispravci brzine osvježavanja';

  @override
  String get playbackInfoAudioOutput => 'Izlaz';

  @override
  String playbackInfoPassthroughOf(String codec) {
    return 'Izravni prolaz zvuka ($codec)';
  }

  @override
  String playbackInfoDecodedTo(String channels) {
    return 'Dekodirano ($channels)';
  }

  @override
  String get playbackInfoNoteTranscodeVideo =>
      'Poslužitelj pretvara videozapis kako bi ga ovaj uređaj mogao reproducirati.';

  @override
  String get playbackInfoNoteTranscodeAudio =>
      'Poslužitelj pretvara zvuk kako bi ga ovaj uređaj mogao reproducirati.';

  @override
  String get playbackInfoNoteTranscodeBoth =>
      'Poslužitelj pretvara videozapis i zvuk kako bi ih ovaj uređaj mogao reproducirati.';

  @override
  String get playbackInfoNoteTranscodeUnknown =>
      'Poslužitelj pretvara ovu datoteku kako bi je ovaj uređaj mogao reproducirati.';

  @override
  String get playbackInfoNoteTranscodeVideoBitrate =>
      'Poslužitelj pretvara videozapis kako bi prijenos ostao unutar ograničenja strujanja.';

  @override
  String get playbackInfoNoteTranscodeAudioBitrate =>
      'Poslužitelj pretvara zvuk kako bi prijenos ostao unutar ograničenja strujanja.';

  @override
  String get playbackInfoNoteTranscodeBothBitrate =>
      'Poslužitelj pretvara videozapis i zvuk kako bi prijenos ostao unutar ograničenja strujanja.';

  @override
  String get playbackInfoNoteTranscodeUnknownBitrate =>
      'Poslužitelj pretvara ovu datoteku kako bi prijenos ostao unutar ograničenja strujanja.';

  @override
  String get playbackInfoNoteOffline => 'Reproducira se preuzeta kopija.';

  @override
  String get playbackInfoWhyForced =>
      'Transkodiranje je prisilno uključeno u postavkama';

  @override
  String get playbackInfoWhyBitrate =>
      'Brzina prijenosa premašuje ograničenje strujanja';

  @override
  String get playbackInfoWhyContainer =>
      'Ovaj uređaj ne može reproducirati ovu vrstu datoteke';

  @override
  String get playbackInfoWhyVideo =>
      'Ovaj uređaj ne može reproducirati ovaj format videozapisa';

  @override
  String get playbackInfoWhyHdr =>
      'Ovaj uređaj ne može prikazati ovaj HDR format';

  @override
  String get playbackInfoWhyAudio =>
      'Ovaj uređaj ne može reproducirati ovaj format zvuka';

  @override
  String get playbackInfoWhySubtitles => 'Titlovi se ugrađuju u videozapis';

  @override
  String get playbackInfoWhyOther =>
      'Datoteku nije bilo moguće reproducirati izravno';

  @override
  String playbackInfoWhyBitrateLimit(String bitrate, String limit) {
    return '$bitrate premašuje ograničenje strujanja od $limit';
  }

  @override
  String playbackInfoWhyContainerName(String container) {
    return 'Ovaj uređaj ne može otvoriti datoteke formata $container';
  }

  @override
  String playbackInfoWhyVideoCodec(String codec) {
    return 'Ovaj uređaj ne može reproducirati videozapis kodeka $codec';
  }

  @override
  String playbackInfoWhyVideoProfileUnknown(String codec) {
    return 'Poslužitelj nije mogao provjeriti profil $codec ovog toka.';
  }

  @override
  String playbackInfoWhyVideoProfile(String codec, String profile) {
    return 'Ovaj uređaj ne može reproducirati videozapis kodeka $codec profila $profile';
  }

  @override
  String playbackInfoWhyVideoLevel(String codec, String level) {
    return 'Ovaj uređaj ne može reproducirati videozapis kodeka $codec razine $level';
  }

  @override
  String playbackInfoWhyVideoBitDepth(int bits) {
    return 'Ovaj uređaj ne može reproducirati $bits-bitni videozapis';
  }

  @override
  String playbackInfoWhyVideoResolution(String resolution) {
    return 'Ovaj uređaj ne može reproducirati video razlučivosti $resolution';
  }

  @override
  String playbackInfoWhyVideoFrameRate(String fps) {
    return 'Ovaj uređaj ne može reproducirati videozapis pri $fps fps';
  }

  @override
  String get playbackInfoWhyInterlaced =>
      'Ovaj uređaj ne može reproducirati isprepleteni videozapis';

  @override
  String get playbackInfoWhyAnamorphic =>
      'Ovaj uređaj ne može reproducirati anamorfni videozapis';

  @override
  String playbackInfoWhyHdrName(String range) {
    return 'Ovaj uređaj ne može prikazati format $range';
  }

  @override
  String playbackInfoWhyAudioCodec(String format) {
    return 'Ovaj uređaj ne može reproducirati zvuk formata $format';
  }

  @override
  String playbackInfoWhyAudioProfile(String fullFormat) {
    return 'Ovaj uređaj ne može reproducirati format $fullFormat';
  }

  @override
  String playbackInfoWhyAudioChannels(String channels) {
    return 'Ovaj uređaj ne može reproducirati zvuk ($channels)';
  }

  @override
  String playbackInfoWhyAudioSampleRate(String rate) {
    return 'Ovaj uređaj ne može reproducirati zvuk od $rate kHz';
  }

  @override
  String playbackInfoWhyAudioBitDepth(int bits) {
    return 'Ovaj uređaj ne može reproducirati $bits-bitni zvuk';
  }

  @override
  String get playbackInfoWhyAudioExternal =>
      'Zvučni zapis nalazi se u zasebnoj datoteci';

  @override
  String get playbackInfoWhySecondaryAudio =>
      'Ovaj uređaj može reproducirati samo prvi zvučni zapis';

  @override
  String playbackInfoWhySubtitleFormat(String format) {
    return 'Titlovi formata $format utiskuju se u videozapis';
  }

  @override
  String get playbackInfoDroppedFrames => 'Ispuštene sličice';

  @override
  String get playFromServer => 'Reproducirajte s poslužitelja';

  @override
  String get settingsApplePlayerUi => 'Reproduktor videozapisa';

  @override
  String get settingsApplePlayerUiStandard => 'Standardno';

  @override
  String get settingsApplePlayerUiNative => 'Izvorni Appleov stil';

  @override
  String get playerTransportPosition => 'Gumbi za reprodukciju';

  @override
  String get playerTransportPositionDescription =>
      'Prikazuje gumbe za reprodukciju, preskakanje i premotavanje na sredini videa ili pričvršćene u donjoj traci';

  @override
  String get playerTransportOnScreen => 'Na zaslonu';

  @override
  String get playerTransportDocked => 'Usidrena';

  @override
  String get incompleteRecording => 'Nepotpuno';

  @override
  String incompleteRecordingMinutes(int recorded, int expected) {
    return '$recorded od $expected min';
  }

  @override
  String completeShowingScheduled(String dateTime) {
    return 'Cjelovito emitiranje zakazano $dateTime';
  }

  @override
  String completeCopyRecorded(String dateTime) {
    return 'Cjelovita kopija snimljena $dateTime';
  }

  @override
  String get noCompleteShowingFound => 'Nije pronađeno potpuno emitiranje';

  @override
  String get keepAsComplete => 'Zadržite kao potpuno';

  @override
  String get keptAsComplete => 'Označeno kao dovršeno';

  @override
  String get unableToKeepAsComplete => 'Nije moguće označiti kao dovršeno';

  @override
  String recordPromptTitle(String name) {
    return 'Snimite program $name';
  }

  @override
  String recordPromptStarted(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other:
          'Ovo je emitiranje počelo prije $minutes minuta pa početak neće biti snimljen.',
      few:
          'Ovo je emitiranje počelo prije $minutes minute pa početak neće biti snimljen.',
      one:
          'Ovo je emitiranje počelo prije $minutes minute pa početak neće biti snimljen.',
    );
    return '$_temp0';
  }

  @override
  String get recordPromptAlsoRecordLater =>
      'Želite li snimiti i buduće emitiranje, kako biste dobili cjelovitu snimku?';

  @override
  String get recordPromptSearchLater =>
      'Želite li automatski snimiti i buduće emitiranje čim se pronađe, kako biste dobili cjelovitu snimku?';

  @override
  String get recordPromptNow => 'Sada';

  @override
  String get recordPromptLater => 'Buduće prikazivanje';

  @override
  String recordPromptAired(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Već je emitirano $minutes min',
      few: 'Već su emitirane $minutes min',
      one: 'Već je emitirana $minutes min',
    );
    return '$_temp0';
  }

  @override
  String get recordPromptUncertainMatch =>
      'Usklađeno samo prema naslovu i opisu. Provjerite je li riječ o istom programu.';

  @override
  String get recordPromptDescriptionsDiffer =>
      'Opisi se razlikuju pa je možda riječ o drugom programu.';

  @override
  String recordPromptSameEpisode(int season, int episode) {
    return 'Ista epizoda (S$season:E$episode)';
  }

  @override
  String get recordPromptAlreadyScheduled => 'Već zakazano za snimanje';

  @override
  String get recordPromptTomorrow => 'Sutra';

  @override
  String get recordNowOnly => 'Snimite samo sada';

  @override
  String recordNowAnd(String when) {
    return 'Snimite sada i $when';
  }

  @override
  String get recordNowAndLater => 'Snimite sada i buduće emitiranje';

  @override
  String recordOnlyLater(String when) {
    return 'Snimite samo $when';
  }

  @override
  String get recordLaterShowingOnly => 'Snimite samo buduće emitiranje';

  @override
  String get laterShowingOnlyRequested =>
      'Buduće prikazivanje bit će snimljeno.';

  @override
  String get unableToRequestLaterShowingOnly =>
      'Nije moguće zatražiti buduće emitiranje, pa se ništa neće snimati.';

  @override
  String get laterShowingRequested =>
      'Snimanje je započelo. Snimit će se i buduće emitiranje.';

  @override
  String get unableToRequestLaterShowing =>
      'Snimanje je započelo, ali nije bilo moguće zatražiti buduće emitiranje.';

  @override
  String get siloCodeSignIn => 'Prijavite se pomoću koda';

  @override
  String siloCodeSignInInstruction(String address) {
    return 'Skenirajte QR kod telefonom ili otvorite $address na bilo kojem uređaju na kojem ste prijavljeni i unesite ovaj kod:';
  }

  @override
  String get siloCodeSignInInstructionNoLink =>
      'Unesite ovaj kod u aplikaciji Silo na uređaju na kojem ste prijavljeni:';

  @override
  String get siloCodeSignInOpened =>
      'Kod je pronađen. Odobrite prijavu na drugom uređaju.';

  @override
  String get siloCodeSignInDenied => 'Ova je prijava odbijena.';

  @override
  String get siloCodeSignInNewCode => 'Zatražite novi kod';

  @override
  String get siloCodeSignInOff =>
      'Prijava pomoću koda isključena je na ovom poslužitelju.';

  @override
  String get siloCodeSignInPasswordChangeRequired =>
      'Ovaj račun ima privremenu lozinku. Prijavite se jednom pomoću lozinke kako biste je zamijenili.';

  @override
  String get siloApproveSignIn => 'Odobrite prijavu';

  @override
  String get siloApproveSignInHint => 'Kod prikazan na drugom uređaju';

  @override
  String get siloApproveSignInApprove => 'Odobriti';

  @override
  String get siloApproveSignInDone => 'Odobreno. Drugi se uređaj prijavljuje.';

  @override
  String get siloApproveSignInNoRequest =>
      'Nema prijave na čekanju za taj kod. Provjerite ga ili zatražite novi kod na drugom uređaju.';

  @override
  String get siloNativeOfferTitle =>
      'Povezati se izravno s poslužiteljem Silo?';

  @override
  String siloNativeOfferMessage(String serverName, String address) {
    return 'Ova je adresa usluga poslužitelja $serverName kompatibilna sa sustavom Jellyfin. Moonfin se može izravno povezati s poslužiteljem Silo na adresi $address, uz vlastite značajke poslužitelja Silo.';
  }

  @override
  String get siloNativeOfferUse => 'Koristite Silo';

  @override
  String get siloNativeOfferKeep => 'Zadržite Jellyfin';

  @override
  String get siloAppUpdateRequired =>
      'Ovaj poslužitelj Silo zahtijeva noviju verziju aplikacije Moonfin. Ažurirajte Moonfin kako biste ga koristili.';

  @override
  String get siloServerUpdateRequired =>
      'Ovaj poslužitelj Silo prestar je za ovu verziju aplikacije Moonfin. Ažurirajte Silo kako biste ga koristili.';

  @override
  String get siloTooManyAttempts =>
      'Previše pokušaja. Pokušajte ponovno kasnije.';

  @override
  String siloTooManyAttemptsWait(String wait) {
    return 'Previše pokušaja. Pokušajte ponovno za $wait.';
  }

  @override
  String get siloServerBusy =>
      'Poslužitelj je zauzet ili se još pokreće. Pokušajte ponovno kasnije.';

  @override
  String siloServerBusyWait(String wait) {
    return 'Poslužitelj je zauzet ili se još pokreće. Pokušajte ponovno za $wait.';
  }

  @override
  String siloWaitSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sekundi',
      few: '$count sekunde',
      one: '$count sekundu',
    );
    return '$_temp0';
  }

  @override
  String siloWaitMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minuta',
      few: '$count minute',
      one: '$count minutu',
    );
    return '$_temp0';
  }

  @override
  String get siloPlaybackUnavailable =>
      'Reprodukcija nije dostupna na ovom poslužitelju Silo.';

  @override
  String get siloPlaybackUpdateRequired =>
      'Za reprodukciju na ovom poslužitelju Silo potrebna je novija verzija aplikacije Moonfin.';

  @override
  String get siloPlaybackEndedOnServer =>
      'Reprodukcija je prekinuta na poslužitelju Silo.';

  @override
  String get siloPlaybackStoppedOnServer =>
      'Reprodukcija je zaustavljena na poslužitelju Silo.';

  @override
  String siloPinTitle(String name) {
    return 'PIN za profil $name';
  }

  @override
  String get siloPinHint => 'PIN';

  @override
  String get siloPinUnlock => 'Otključajte';

  @override
  String get siloPinRemember => 'Zapamtite PIN na ovom uređaju';

  @override
  String get siloPinWrong => 'Taj PIN nije točan.';

  @override
  String get siloPinLocked =>
      'Previše pogrešnih PIN-ova. Pokušajte ponovno kasnije.';

  @override
  String siloPinLockedWait(String wait) {
    return 'Previše pogrešnih PIN-ova. Pokušajte ponovno za $wait.';
  }

  @override
  String get siloPinFailed => 'PIN nije moguće provjeriti. Pokušajte ponovno.';

  @override
  String trailerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count najava',
      few: '$count najave',
      one: '$count najava',
    );
    return '$_temp0';
  }

  @override
  String trailerNumber(int number) {
    return 'Najava $number';
  }

  @override
  String get subtitled => 'S titlovima';

  @override
  String get rommAccount => 'RomM račun';

  @override
  String get rommAccountIntro =>
      'Povežite svoj RomM račun kako biste igrali igre iz vlastite RomM medijateke i čuvali spremljene pozicije u sustavu RomM.';

  @override
  String get rommLinkAccount => 'Povežite RomM račun';

  @override
  String get rommLinkInstructions =>
      'Prijavite se u RomM i unesite ovaj kod kako biste povezali svoj račun.';

  @override
  String rommLinkScanOrVisit(String url) {
    return 'Skenirajte QR kod telefonom ili otvorite $url';
  }

  @override
  String get rommOpen => 'Otvorite RomM';

  @override
  String get rommWaitingForApproval =>
      'Čeka se odobrenje koda u sustavu RomM...';

  @override
  String rommLinkedAs(String username) {
    return 'Povezano kao $username';
  }

  @override
  String get rommLinked => 'Vaš je RomM račun povezan.';

  @override
  String get rommUnlinkNote =>
      'Prekidanjem veze Moonfin prestaje koristiti vaš RomM ključ. Ključ ostaje u sustavu RomM dok ga ondje ne uklonite iz svojih API tokena.';

  @override
  String get rommUnlink => 'Prekinite vezu';

  @override
  String get rommLinkExpired =>
      'Kod je istekao prije odobrenja. Ponovno povežite račun kako biste dobili novi kod.';

  @override
  String get rommLinkDenied => 'Povezivanje je odbijeno u aplikaciji RomM.';

  @override
  String get rommUnreachable =>
      'Moonfin se nije uspio povezati sa sustavom RomM. Pokušajte ponovno za trenutak.';

  @override
  String get rommNotAvailable => 'Ovaj poslužitelj nema RomM medijateku.';

  @override
  String get rommAccountLoadFailed => 'Nije moguće učitati vaš RomM račun.';

  @override
  String get reviews => 'Recenzije';

  @override
  String get detailSectionReviews => 'Recenzije';

  @override
  String spotlightReviewsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count recenzija',
      few: '$count recenzije',
      one: '$count recenzija',
    );
    return '$_temp0';
  }

  @override
  String get readOnTmdb => 'Pročitajte na stranici TMDB';

  @override
  String get addServerButtonSubtitle =>
      'Putem adrese ili s računom za Plex ili Emby Connect';

  @override
  String get addServerChooseHow => 'Odaberite kako se želite povezati.';

  @override
  String get addServerAddressChoice =>
      'Jellyfin, Emby ili Silo na vašoj mreži ili na internetu';

  @override
  String get addServerPlexChoice =>
      'Upotrijebite svoj račun za Plex kako biste pronašli njegove poslužitelje';

  @override
  String get addServerAddressHelp =>
      'Ista adresa koju biste otvorili u pregledniku, uključujući port.';

  @override
  String get addServerDetectNote =>
      'Radi s poslužiteljima Jellyfin, Emby i Silo. Adresa za Plex otvara prijavu na Plex.';

  @override
  String addServerChecking(String address) {
    return 'Provjera adrese $address';
  }

  @override
  String get addServerUnreachableDetail =>
      'Provjerite adresu i port te je li poslužitelj pokrenut.';

  @override
  String get addServerFound => 'Poslužitelj je pronađen';

  @override
  String get addServerFoundNote =>
      'Nastavite kako biste odabrali tko se prijavljuje.';

  @override
  String get addServerUseDifferentAddress => 'Upotrijebite drugu adresu';

  @override
  String musicArtistCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count izvođača',
      few: '$count izvođača',
      one: '$count izvođač',
    );
    return '$_temp0';
  }

  @override
  String musicSongCount(int count) {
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
  String musicPlaylistCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count popisa za reprodukciju',
      few: '$count popisa za reprodukciju',
      one: '$count popis za reprodukciju',
    );
    return '$_temp0';
  }

  @override
  String musicPlayCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count reprodukcija',
      few: '$count reprodukcije',
      one: '$count reprodukcija',
    );
    return '$_temp0';
  }

  @override
  String get allArtists => 'Svi izvođači';

  @override
  String get libraryZToA => 'Z do A';

  @override
  String get musicSortYear => 'Godina';

  @override
  String get musicFilter => 'Filtrirajte';

  @override
  String get musicGenreFilterTitle => 'Filtrirajte prema žanru';

  @override
  String get openAlbum => 'Otvorite album';

  @override
  String get openPlaylist => 'Otvorite popis za reprodukciju';

  @override
  String get allSongsAToZ => 'Sve pjesme od A do Ž';

  @override
  String get musicMix => 'Miks';

  @override
  String get musicMixEverything => 'Sve';

  @override
  String get musicMixEverythingSubtitle => '300 nasumičnih pjesama';

  @override
  String get mostPlayed => 'Najčešće reproducirano';

  @override
  String get musicMixMostPlayedSubtitle => 'Vaših top 100';

  @override
  String get musicMixFreshArrivals => 'Noviteti';

  @override
  String get musicMixFreshArrivalsSubtitle => '100 najnovijih pjesama';

  @override
  String get musicMixRediscover => 'Ponovno otkrijte';

  @override
  String get musicMixRediscoverSubtitle =>
      'Omiljeni naslovi koje dugo niste reproducirali';

  @override
  String get musicSortMostAlbums => 'Najviše albuma';

  @override
  String bookSeriesPosition(int index, int total) {
    return 'Knjiga $index od $total';
  }

  @override
  String bookFavoriteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count omiljenih naslova',
      few: '$count omiljena naslova',
      one: '$count omiljeni naslov',
    );
    return '$_temp0';
  }

  @override
  String get bookSortZToA => 'Z do A';

  @override
  String get bookSortMostTitles => 'Najviše naslova';

  @override
  String get bookSurpriseMe => 'Iznenadite me';

  @override
  String get bookShuffleAudiobooks => 'Nasumična audioknjiga';

  @override
  String get bookStartReading => 'Počnite čitati';

  @override
  String get bookOtherBooks => 'Ostale knjige';

  @override
  String get bookDiscoverSearchBooks => 'Pretražite Open Library';

  @override
  String get bookDiscoverSearchAudiobooks => 'Pretražite LibriVox';

  @override
  String get bookDiscoverFeatured => 'Istaknuto';

  @override
  String get bookReaderControlsAutoHide => 'Kontrole se automatski skrivaju';

  @override
  String get bookReaderControlsStayVisible => 'Kontrole ostaju vidljive';

  @override
  String get settingsLivePreview => 'Pregled uživo';

  @override
  String get settingsHide => 'Hide settings';

  @override
  String get settingsShow => 'Show settings';

  @override
  String settingsPreviewShowsOn(String screen) {
    return 'Prikazuje se u pregledu zaslona $screen';
  }

  @override
  String get settingsPreviewNotShown => 'Ne prikazuje se u pregledu';

  @override
  String settingsPreviewAudioRowsOffInHomeRows(String group, String disabled) {
    return 'Redovi „Albumi”, „Izvođači” i „Popisi za reprodukciju zvuka” isključeni su. Da biste prikazali neki od njih, idite na „Redovi”, otvorite $group u odjeljku $disabled i uključite ga.';
  }

  @override
  String settingsPreviewAudioRowsOffInHomeRowsSwitchOff(
    String setting,
    String group,
    String disabled,
  ) {
    return 'Da biste na zaslonu Početna vidjeli redove „Albumi”, „Izvođači” ili „Popisi za reprodukciju zvuka”, najprije uključite postavku $setting. Zatim idite na „Redovi”, otvorite $group u odjeljku $disabled i uključite neki od njih.';
  }

  @override
  String settingsPreviewCollectionsOffInHomeRows(
    String group,
    String disabled,
  ) {
    return 'Red „Zbirke” je isključen. Da biste ga prikazali, idite u odjeljak „Redovi”, otvorite „$group” pod „$disabled” i uključite ga.';
  }

  @override
  String settingsPreviewCollectionsOffInHomeRowsSwitchOff(
    String setting,
    String group,
    String disabled,
  ) {
    return 'Da biste na zaslonu „Početna” vidjeli red „Zbirke”, prvo uključite postavku „$setting”. Zatim idite u odjeljak „Redovi”, otvorite „$group” pod „$disabled” i uključite ga.';
  }

  @override
  String get settingsPreviewRowsOffInKidsMode =>
      'Dječji način ne prikazuje ove retke na kartici Početna, pa ove postavke ne utječu na nju.';

  @override
  String settingsPreviewNeedsRowInRows(String disabled) {
    return 'Uključite red u odjeljku „Redovi”, pod „$disabled”';
  }

  @override
  String settingsPreviewNeedsSwitchAndRow(String setting) {
    return 'Uključite postavku „$setting”, a zatim uključite red u odjeljku „Redovi”';
  }

  @override
  String get settingsPreviewKeptOffByKidsMode =>
      'Dječji način skriva ovo s kartice Početna';

  @override
  String get settingsPreviewAudioRowsEmpty =>
      'Nema glazbe za prikaz pa „Početna” izostavlja ove redove.';

  @override
  String get settingsPreviewRowsEmpty =>
      'U ovim redovima nema sadržaja za prikaz pa ih zaslon Početna izostavlja.';

  @override
  String get settingsPreviewCollectionsEmpty =>
      'Nema zbirki za prikaz pa „Početna” izostavlja ovaj red.';

  @override
  String get settingsPreviewShowEpisodesNote =>
      'Ovo mijenja samo redove za pojedinačnu zbirku dodanu u odjeljku „Redovi”. Red „Zbirke” ostaje isti.';

  @override
  String get settingsPreviewSaved => 'Spremljeno';

  @override
  String get smartSearch => 'Pametno pretraživanje';

  @override
  String smartSearchOnSeerr(String seerr) {
    return 'Pametno pretraživanje na servisu $seerr';
  }

  @override
  String get calendar => 'Kalendar';

  @override
  String get showCalendarButton => 'Prikažite gumb za kalendar';

  @override
  String get showCalendarButtonSubtitle =>
      'Prikažite kalendar nadolazećih epizoda i filmova u navigacijskoj traci';

  @override
  String get calendarFullCalendar => 'Cijeli kalendar';

  @override
  String get calendarUpcoming => 'Nadolazeće';

  @override
  String get calendarRecentlyAired => 'Nedavno emitirano';

  @override
  String get calendarRemindMe => 'Podsjetite me';

  @override
  String get calendarReminderSet => 'Podsjetnik postavljen';

  @override
  String get calendarReminderFailed => 'Nije moguće spremiti podsjetnik';

  @override
  String get calendarReadyToWatch => 'Spremno za gledanje';

  @override
  String get calendarComingUpThisWeek => 'Slijedi ovaj tjedan';

  @override
  String get calendarNothingUpcoming => 'Nema nadolazećeg sadržaja';

  @override
  String get calendarNothingRecent => 'Nedavno se ništa nije emitiralo';

  @override
  String get calendarEmptyDay => 'Nema sadržaja na ovaj dan';

  @override
  String get calendarStartsIn => 'Počinje za';

  @override
  String get calendarUnitDays => 'dana';

  @override
  String get calendarUnitHours => 'h';

  @override
  String get calendarUnitMinutes => 'min';

  @override
  String calendarDayAtTime(String day, String time) {
    return '$day u $time';
  }

  @override
  String get calendarAllDay => 'Cijeli dan';

  @override
  String get calendarBadgeSeriesPremiere => 'Premijera serije';

  @override
  String get calendarBadgeSeasonPremiere => 'Nova sezona';

  @override
  String get calendarBadgeSeasonFinale => 'Finale';

  @override
  String get calendarBadgeMidseasonFinale => 'Finale polusezone';

  @override
  String get calendarBadgeSeriesFinale => 'Finale serije';

  @override
  String get calendarBadgeNew => 'NOVO';

  @override
  String get calendarStatusInLibrary => 'U medijateci';

  @override
  String get calendarNotMonitored => 'Ne prati se';

  @override
  String get calendarMovieDetails => 'Pojedinosti o filmu';

  @override
  String get calendarProblemAdminsOnly =>
      'Kalendar na ovom poslužitelju dostupan je samo administratorima.';

  @override
  String get calendarProblemNeedsSeerr =>
      'Administrator se mora prijaviti na Seerr u aplikaciji Moonfin prije nego što se kalendar može učitati.';

  @override
  String get calendarProblemNotConfigured =>
      'Još nije povezan nijedan Sonarr ili Radarr poslužitelj.';

  @override
  String get calendarProblemFailed => 'Nije moguće učitati kalendar.';

  @override
  String get calendarSettingsSubtitle => 'Stil, filtri i radnje za kalendar';

  @override
  String get calendarSettingsView => 'Pogled';

  @override
  String get calendarSettingsStyle => 'Stil kalendara';

  @override
  String get calendarSettingsStyleDescription =>
      'Što otvara gumb Kalendar. Prikaz cijelog mjeseca u oba je slučaja dostupan jednim pritiskom.';

  @override
  String get calendarSettingsStyleAgenda => 'Raspored';

  @override
  String get calendarSettingsStyleCountdown => 'Odbrojavanje';

  @override
  String get calendarSettingsWeekStart => 'Prvi dan u tjednu';

  @override
  String get calendarSettingsWhatShows => 'Što se prikazuje';

  @override
  String get calendarSettingsScope => 'Prikaz';

  @override
  String get calendarSettingsScopeDescription =>
      'Moje serije zadržava serije koje ste dodali u omiljeno ili počeli gledati';

  @override
  String get calendarSettingsScopeEverything => 'Sve';

  @override
  String get calendarSettingsScopeMyShows => 'Moje serije';

  @override
  String get calendarSettingsUnmonitored => 'Uključite nenadzirane';

  @override
  String get calendarSettingsUnmonitoredSubtitle =>
      'Prikazuje i epizode i filmove za koje u alatima Sonarr i Radarr nije postavljeno preuzimanje';

  @override
  String get calendarSettingsSpecials => 'Posebne ponude';

  @override
  String get calendarSettingsSpecialsSubtitle =>
      'Epizode 0. sezone, poput dodataka i blagdanskih specijala';

  @override
  String get calendarSettingsBadges => 'Oznake premijera i finala';

  @override
  String get calendarSettingsBadgesSubtitle =>
      'Označite premijere, finala i nove sezone';

  @override
  String get calendarSettingsColorBy => 'Bojenje prema';

  @override
  String get calendarSettingsColorByDescription =>
      'Vrsta razlikuje epizode od filmova. Status prikazuje što je u vašoj medijateci, što slijedi ili što nedostaje.';

  @override
  String get calendarSettingsColorByType => 'Tip';

  @override
  String get calendarSettingsImageType => 'Slika kartice';

  @override
  String get calendarSettingsImageTypeDescription =>
      'Slika na redovima s odbrojavanjem';

  @override
  String get calendarSettingsSpoilerSafe => 'Bez spojlera';

  @override
  String get calendarSettingsSpoilerSafeSubtitle =>
      'Sakrijte naslove i kadrove epizoda za serije s kojima niste u toku';

  @override
  String get calendarSettingsActions => 'Radnje';

  @override
  String get calendarSettingsSelectAction => 'Odabir stavke';

  @override
  String get calendarSettingsSelectActionDescription =>
      'Što se događa kad pritisnete OK ili dodirnete stavku koja je već u vašoj medijateci';

  @override
  String get calendarSettingsSelectDetails => 'Otvaranje detalja';

  @override
  String get calendarSettingsSelectPlay => 'Reprodukcija kada je u medijateci';

  @override
  String get calendarSettingsRequestButton => 'Gumb za zahtjev';

  @override
  String get calendarSettingsRequestButtonSubtitle =>
      'Prikazuje gumb za slanje zahtjeva na servisu Seerr za nedostajuće filmove i sezone';

  @override
  String get calendarSettingsReminders => 'Podsjetnici';

  @override
  String get calendarSettingsRemindersSubtitle =>
      'Prikazuje opciju „Podsjetite me” koja šalje obavijest kada naslov stigne u vašu medijateku';

  @override
  String get calendarRowSeeAll => 'Kartica „Prikažite sve”';

  @override
  String get calendarRowSeeAllSubtitle =>
      'Završite redove nadolazećih naslova karticom koja otvara kalendar';

  @override
  String get showNextAirDate => 'Datum sljedećeg emitiranja na kraju';

  @override
  String get showNextAirDateSubtitle =>
      'Kad sljedeća epizoda još nije u vašoj medijateci, kartica na kraju epizode prikazuje kad se emitira';

  @override
  String get afterHoursTitle => 'After Hours';

  @override
  String get afterHoursUnlocked => 'After Hours je otključan';

  @override
  String afterHoursPressesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Još $count pritisaka',
      few: 'Još $count pritiska',
      one: 'Još $count pritisak',
    );
    return '$_temp0';
  }

  @override
  String afterHoursTapsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Još $count dodira',
      few: 'Još $count dodira',
      one: 'Još $count dodir',
    );
    return '$_temp0';
  }

  @override
  String get afterHoursPlay => 'Reproduciraj';

  @override
  String get afterHoursLeaderboards => 'Ljestvice poretka';

  @override
  String get afterHoursTop3 => 'Top 3';

  @override
  String afterHoursScoresFrom(String server) {
    return 'Rezultati s poslužitelja $server';
  }

  @override
  String get afterHoursScoresOnDevice => 'Rezultati na ovom uređaju';

  @override
  String get afterHoursGameOver => 'Kraj igre';

  @override
  String afterHoursNewRank(int rank) {
    return 'Novo mjesto na ljestvici: #$rank';
  }

  @override
  String get afterHoursPlayAgain => 'Igrajte ponovno';

  @override
  String get afterHoursBackToArcade => 'Natrag u arkadu';

  @override
  String get afterHoursArcade => 'Arkade';

  @override
  String get afterHoursLandscapeNote =>
      'Okreće se u vodoravni položaj tijekom igranja';

  @override
  String get afterHoursTouch => 'Dodir';

  @override
  String get afterHoursNewTag => 'NOVO';

  @override
  String get afterHoursNoScores => 'Još nema rezultata';

  @override
  String get afterHoursPerfect => 'SAVRŠENO';

  @override
  String get afterHoursBoxSet => 'KOMPLET';

  @override
  String get afterHoursBufferRun => 'Buffer Run';

  @override
  String get afterHoursBufferRunGenre =>
      'Beskonačni trkač s obrtanjem gravitacije';

  @override
  String get afterHoursBufferRunPitch =>
      'Trkač sa zaslona za učitavanje napokon ima kamo trčati. Dvostruki skok i gravitacija preokreću ga na strop.';

  @override
  String get afterHoursBufferRunRemote =>
      'OK skače, opet u zraku mijenja stranu. Dolje kliže. Na stropu se Gore i Dolje zamjenjuju.';

  @override
  String get afterHoursBufferRunTouch =>
      'Dodirnite za skok pa opet u zraku za preokret. Povucite prema svojoj strani za klizanje.';

  @override
  String get afterHoursFastForward => 'Fast Forward';

  @override
  String get afterHoursFastForwardGenre => 'Trkač u tri trake';

  @override
  String get afterHoursFastForwardPitch =>
      'Sprint kroz tri prolaza u predvorju kina. Preskačite niske prepreke i zapamtite da se kolica s kokicama ne miču nikome.';

  @override
  String get afterHoursFastForwardRemote =>
      'Tipkama gore i dolje mijenjate trake. Tipkom OK skačete.';

  @override
  String get afterHoursFastForwardTouch =>
      'Povucite gore ili dolje za promjenu trake. Dodirnite za skok.';

  @override
  String get afterHoursCableCrawl => 'Cable Crawl';

  @override
  String get afterHoursCableCrawlGenre => 'Puzanje po mreži';

  @override
  String get afterHoursCableCrawlPitch =>
      'Navodite HDMI kabel iza TV ormarića i spojite ga na signal. Svaka ga crtica signala produžuje.';

  @override
  String get afterHoursCableCrawlRemote =>
      'Strelice mijenjaju smjer. Kabel nikad ne staje.';

  @override
  String get afterHoursCableCrawlTouch => 'Povucite za skretanje.';

  @override
  String get afterHoursCaseStack => 'Case Stack';

  @override
  String get afterHoursCaseStackGenre => 'Slaganje jednom tipkom';

  @override
  String get afterHoursCaseStackPitch =>
      'Sagradite toranj od Blu-ray kutija visok poput police, od kojih svaka nosi naslov iz vaše medijateke. Sve što strši preko ruba bit će odrezano pa ih spuštajte točno jednu na drugu.';

  @override
  String get afterHoursCaseStackRemote => 'OK spušta kutiju.';

  @override
  String get afterHoursCaseStackTouch => 'Dodirnite bilo gdje za ispuštanje.';

  @override
  String get afterHoursPixelPurge => 'Pixel Purge';

  @override
  String get afterHoursPixelPurgeGenre => 'Razbijanje blokova reketom';

  @override
  String get afterHoursPixelPurgePitch =>
      'Loše kodiranje ostavilo je sliku punu kockastih artefakata koji svake sekunde klize sve niže. Odbijajte gumb za reprodukciju od klizača za premotavanje i uklonite ih prije nego što ga dosegnu.';

  @override
  String get afterHoursPixelPurgeRemote =>
      'Tipke lijevo i desno pomiču klizač. Loptica kreće sama.';

  @override
  String get afterHoursPixelPurgeTouch => 'Povucite za pomicanje klizača.';

  @override
  String get afterHoursHowToPlay => 'Kako igrati';

  @override
  String get afterHoursStart => 'Početak';

  @override
  String get afterHoursBackToGame => 'Natrag u igru';

  @override
  String get afterHoursEnemies => 'Neprijatelji';

  @override
  String get afterHoursObstacles => 'Prepreke';

  @override
  String get afterHoursPowerups => 'Pojačanja';

  @override
  String get afterHoursCastShieldLine => 'Štit koji izdrži jedan udarac.';

  @override
  String get afterHoursCastPointsLine => '25 bodova po komadu.';

  @override
  String get afterHoursCastLagBat => 'Šišmiš kašnjenja';

  @override
  String get afterHoursCastLagBatLine =>
      'Obrušava se u visini glave. Skliznite ispod.';

  @override
  String get afterHoursCastGremlin => 'Gremlin smetnji';

  @override
  String get afterHoursCastGremlinLine =>
      'Skakuće po podu ili stropu prema vama. Preskočite ga.';

  @override
  String get afterHoursCastCable => 'Namotani kabel';

  @override
  String get afterHoursCastCableLine =>
      'Nisko na podu ili stropu. Preskočite ga.';

  @override
  String get afterHoursCastBanner => 'Baner učitavanja';

  @override
  String get afterHoursCastBannerLine =>
      'Prokližite ispod znaka. Stup mu je zid s druge strane.';

  @override
  String get afterHoursCastSkipIntro => 'Preskočite uvod';

  @override
  String get afterHoursCastSkipIntroLine =>
      'Tri sekunde zaleta koji ruši sve pred sobom.';

  @override
  String get afterHoursCastPopcorn => 'Kokice';

  @override
  String get afterHoursCastRollingReel => 'Odbjegla rola';

  @override
  String get afterHoursCastRollingReelLine =>
      'Kotrlja se vašom trakom brže od vas. Preskočite je.';

  @override
  String get afterHoursCastUsher => 'Razvodnik';

  @override
  String get afterHoursCastUsherLine =>
      'Hoda prema vama i jednom mijenja traku.';

  @override
  String get afterHoursCastVelvetRope => 'Baršunasto uže';

  @override
  String get afterHoursCastVelvetRopeLine =>
      'Nisko. Preskočite ga ili promijenite traku.';

  @override
  String get afterHoursCastPopcornCart => 'Kolica za kokice';

  @override
  String get afterHoursCastPopcornCartLine =>
      'Previsoka su za preskakanje. Promijenite traku.';

  @override
  String get afterHoursCastFrontRowPass => 'Propusnica za 1. red';

  @override
  String get afterHoursCastMagnet => 'Magnet';

  @override
  String get afterHoursCastMagnetLine =>
      'Privlači ulaznice iz svih traka osam sekundi.';

  @override
  String get afterHoursCastTicket => 'Ulaznica';

  @override
  String get afterHoursCastBug => 'Buba smetnji';

  @override
  String get afterHoursCastBugLine => 'Nasumično luta.';

  @override
  String get afterHoursCastTangle => 'Klupko';

  @override
  String get afterHoursCastTangleLine => 'Polako progoni vaš utikač.';

  @override
  String get afterHoursCastStatic => 'Statični';

  @override
  String get afterHoursCastStaticLine =>
      'Mrtvo polje. Pojavljuje se na svaki treći signal.';

  @override
  String get afterHoursCastBrick => 'Blok napajanja';

  @override
  String get afterHoursCastBrickLine => 'Blok 2×2 na svaki peti signal.';

  @override
  String get afterHoursCastGhost => 'Duh';

  @override
  String get afterHoursCastGhostLine =>
      'Pet sekundi prolazite kroz sve osim ruba.';

  @override
  String get afterHoursCastSnip => 'Rez';

  @override
  String get afterHoursCastSnipLine => 'Prepolovljuje kabel za dodatne bodove.';

  @override
  String get afterHoursCastSignal => 'Signal';

  @override
  String get afterHoursCastSignalLine => 'Bodovi i još dva segmenta.';

  @override
  String get afterHoursCastShelfCat => 'Mačka s police';

  @override
  String get afterHoursCastShelfCatLine =>
      'Odgurne kutiju u dolasku pa ona klizi brže.';

  @override
  String get afterHoursCastBluCase => 'Blu-ray kutija';

  @override
  String get afterHoursCastBluCaseLine =>
      'Naslov iz vaše medijateke. Dio koji strši odreže se.';

  @override
  String get afterHoursCastSteelbook => 'Steelbook';

  @override
  String get afterHoursCastSteelbookLine =>
      'Svaka deseta kutija. Klizi mnogo brže.';

  @override
  String get afterHoursCastPerfect => 'Savršeno spuštanje';

  @override
  String get afterHoursCastPerfectLine =>
      'Spustite točno i hrpa postaje malo šira.';

  @override
  String get afterHoursCastBoxSet => 'Komplet';

  @override
  String get afterHoursCastBoxSetLine =>
      'Tri savršena spuštanja zaredom jako je prošire.';

  @override
  String get afterHoursCastDeadPixel => 'Mrtvi piksel';

  @override
  String get afterHoursCastDeadPixelLine =>
      'Pada iz uništenih blokova. Ako ga uhvatite, sužava klizač.';

  @override
  String get afterHoursCastMacroblock => 'Makroblok';

  @override
  String get afterHoursCastMacroblockLine => 'Uklanja ga jedan pogodak.';

  @override
  String get afterHoursCastKeyframe => 'Ključni kadar';

  @override
  String get afterHoursCastKeyframeLine =>
      'Traži tri pogotka i ispušta pojačanje.';

  @override
  String get afterHoursCastHdrLine => 'Dvostruko širi klizač na osam sekundi.';

  @override
  String get afterHoursCastBufferNet => 'Međuspremnik';

  @override
  String get afterHoursCastBufferNetLine =>
      'Mreža ispod klizača koja spašava jedan promašaj.';

  @override
  String get afterHoursBufferRunCardTouch =>
      'Dodirnite za skok, opet u zraku za preokret. Povucite prema svojoj strani za klizanje.';

  @override
  String get afterHoursPixelPurgeCardRemote => 'Lijevo i Desno pomiču klizač.';

  @override
  String get remoteMediaNotificationTitle =>
      'Obavijest o udaljenoj reprodukciji';

  @override
  String get remoteMediaNotificationSubtitle =>
      'Prikazuje medijske kontrole sustava dok gledate na drugom uređaju';

  @override
  String get remoteActivityWatching => 'Gledate u aplikaciji Moonfin';

  @override
  String get remoteActivityListening => 'Slušate u aplikaciji Moonfin';

  @override
  String get clickpadSeeking => 'Dopustite premotavanje Clickpadom';

  @override
  String get clickpadSeekingDescription =>
      'Određuje kada tipke lijevo i desno te povlačenje po dodirnoj pločici mogu premotavati. U suprotnom prvi pritisak ili dodir prikazuje kontrole.';

  @override
  String get clickpadSeekingControlsVisible => 'Dok su kontrole prikazane';

  @override
  String get clickpadSeekingPausedOnly => 'Samo dok je pauzirano';

  @override
  String get topNavbarStyle => 'Stil gornje trake';

  @override
  String get topNavbarStyleClassic => 'Klasični';

  @override
  String get topNavbarStyleTabline => 'Podcrtane kartice';

  @override
  String get topNavbarStyleAtlas => 'Atlas';

  @override
  String get topNavbarStyleClassicHint => 'Standardna traka';

  @override
  String get topNavbarStyleTablineHint =>
      'Tekstualne kartice s crtom ispod, bez pozadine';

  @override
  String get topNavbarStyleAtlasHint =>
      'Kartice otvaraju ploču s prečacima i slikama';

  @override
  String get sidebarStyle => 'Stil bočne trake';

  @override
  String get sidebarStyleClassic => 'Klasični';

  @override
  String get sidebarStyleReel => 'Kolut';

  @override
  String get sidebarStyleMosaic => 'Mozaik';

  @override
  String get sidebarStyleClassicHint => 'Standardna bočna traka';

  @override
  String get sidebarStyleReelHint => 'Kotač koji se okreće kroz odredišta';

  @override
  String get sidebarStyleMosaicHint => 'Mreža pločica sa slikama medijateka';

  @override
  String navContinueIn(String section) {
    return 'Nastavite u medijateci $section';
  }

  @override
  String navFeatured(String title) {
    return 'Istaknuto: $title';
  }

  @override
  String get navOpenMenu => 'Otvorite izbornik';

  @override
  String get navReelSwipeHint =>
      'Povucite za okretanje, dodirnite sredinu za odabir';

  @override
  String siloSectionBecauseYouEnjoy(String genres) {
    return 'Zato što volite: $genres';
  }

  @override
  String get siloSectionBecauseYouWatched => 'Zato što ste gledali';

  @override
  String siloSectionBecauseYouWatchedTitle(String title) {
    return 'Zato što ste gledali: $title';
  }

  @override
  String get siloSectionForYou => 'Za vas';

  @override
  String get siloSectionHiddenGems => 'Skriveni dragulji';

  @override
  String get siloSectionHighlyRatedInLibrary =>
      'Visoko ocijenjeno u vašoj medijateci';

  @override
  String get siloSectionNextInYourSeries => 'Sljedeće u vašim serijama';

  @override
  String get siloSectionPickedFromYourHistory => 'Odabrano iz vaše povijesti';

  @override
  String get siloSectionPopularOnServer => 'Popularno na ovom poslužitelju';

  @override
  String get siloSectionProfilesLikeYouEnjoyed =>
      'Svidjelo se sličnim profilima';

  @override
  String get siloSectionRandomPicks => 'Nasumični odabir';

  @override
  String get siloSectionRecentlyAddedAudiobooks => 'Nedavno dodane audioknjige';

  @override
  String get siloSectionRecentlyAddedEbooks => 'Nedavno dodane e-knjige';

  @override
  String siloSectionRecentlyAddedIn(String library) {
    return 'Nedavno dodano u medijateci $library';
  }

  @override
  String get siloSectionRecentlyAddedManga => 'Nedavno dodane mange';

  @override
  String get siloSectionRecentlyAddedMovies => 'Nedavno dodani filmovi';

  @override
  String get siloSectionRecentlyAddedTv => 'Nedavno dodane serije';

  @override
  String get siloSectionRecentlyReleasedAudiobooks =>
      'Nedavno objavljene audioknjige';

  @override
  String get siloSectionRecentlyReleasedEbooks => 'Nedavno objavljene e-knjige';

  @override
  String siloSectionRecentlyReleasedEpisodesIn(String library) {
    return 'Nedavno objavljene epizode u medijateci $library';
  }

  @override
  String siloSectionRecentlyReleasedIn(String library) {
    return 'Nedavno objavljeno u medijateci $library';
  }

  @override
  String get siloSectionRecentlyReleasedManga => 'Nedavno objavljene mange';

  @override
  String get siloSectionRecentlyReleasedMovies => 'Nedavno objavljeni filmovi';

  @override
  String get siloSectionRecommendedForYou => 'Preporučeno za vas';

  @override
  String get siloSectionReturningShows => 'Serije koje se vraćaju';

  @override
  String get siloSectionSeasonalChristmasClassics => 'Božićni klasici';

  @override
  String get siloSectionSeasonalChristmasComedies => 'Božićne komedije';

  @override
  String get siloSectionSeasonalChristmasFamily => 'Obiteljski Božić';

  @override
  String get siloSectionSeasonalChristmasFavorites =>
      'Omiljeni božićni naslovi';

  @override
  String get siloSectionSeasonalChristmasHallmark =>
      'Hallmarkovi božićni filmovi';

  @override
  String get siloSectionSeasonalChristmasRomcoms =>
      'Božićne romantične komedije';

  @override
  String get siloSectionSeasonalEasterFaith => 'Uskrsne priče';

  @override
  String get siloSectionSeasonalEasterFamily => 'Uskrsni filmovi';

  @override
  String get siloSectionSeasonalFamilyMovieNightFavorites =>
      'Omiljeni obiteljski naslovi';

  @override
  String get siloSectionSeasonalFamilyMovieNight => 'Obiteljska filmska večer';

  @override
  String get siloSectionSeasonalHalloweenAnimated => 'Animirana Noć vještica';

  @override
  String get siloSectionSeasonalHalloweenFamily => 'Obiteljska Noć vještica';

  @override
  String get siloSectionSeasonalHalloweenFavorites =>
      'Omiljeni naslovi za Noć vještica';

  @override
  String get siloSectionSeasonalHalloweenHorror => 'Horori za Noć vještica';

  @override
  String get siloSectionSeasonalHalloweenTv => 'TV serije za Noć vještica';

  @override
  String get siloSectionSeasonalNewYearFavorites => 'Novogodišnji filmovi';

  @override
  String get siloSectionSeasonalSaturdayMorningCartoons =>
      'Crtići subotom ujutro';

  @override
  String get siloSectionSeasonalSaturdayMorningModern =>
      'Omiljeno subotom ujutro';

  @override
  String get siloSectionSeasonalSaturdayMorningNineties =>
      'Subotnja jutra 90-ih';

  @override
  String get siloSectionSeasonalStPatricksIrishFilm => 'Irski film';

  @override
  String get siloSectionSeasonalStPatricksIrishTv => 'Irski TV sadržaj';

  @override
  String get siloSectionSeasonalSummerBlockbusters => 'Ljetni hitovi';

  @override
  String get siloSectionSeasonalSummerClassicSummer =>
      'Klasični ljetni filmovi';

  @override
  String get siloSectionSeasonalSummerNostalgia => 'Ljetna nostalgija';

  @override
  String get siloSectionSeasonalThanksgivingFavorites =>
      'Filmovi za Dan zahvalnosti';

  @override
  String get siloSectionSeasonalThanksgivingFeelGood =>
      'Omiljeni naslovi za dobro raspoloženje';

  @override
  String get siloSectionSeasonalValentinesFavorites =>
      'Omiljeno za Valentinovo';

  @override
  String get siloSectionSeasonalValentinesLoveStories =>
      'Klasične ljubavne priče';

  @override
  String get siloSectionSeasonalValentinesRomanticDramas => 'Romantične drame';

  @override
  String get siloSectionSeasonalValentinesRomcoms =>
      'Romantične komedije za Valentinovo';

  @override
  String get siloSectionSeasonalPicks => 'Sezonski odabir';

  @override
  String siloSectionTopGenre(String genre) {
    return 'Najbolje: $genre';
  }

  @override
  String get siloSectionTopPicksToday => 'Današnje preporuke';

  @override
  String get siloSectionTopRated => 'Najbolje ocijenjeno';

  @override
  String get siloSectionTopRatedMovies => 'Najbolje ocijenjeni filmovi';

  @override
  String get siloSectionTopRatedTv => 'Najbolje ocijenjene TV serije';

  @override
  String get siloSectionTrendingOnServer => 'Popularno na poslužitelju';

  @override
  String get siloSectionTrendingThisWeek => 'Popularno ovog tjedna';

  @override
  String get recordingsScopeMine => 'Moje';

  @override
  String get recordingsScopeEveryone => 'Svi';

  @override
  String get myRecordings => 'Moje snimke';

  @override
  String get myRecordingsEmpty =>
      'Ovdje će se prikazivati snimke koje zakažete.';

  @override
  String get addToMyRecordings => 'Dodajte u Moje snimke';

  @override
  String get addedToMyRecordings => 'Dodano u Moje snimke';

  @override
  String get addSeriesToMyRecordings => 'Dodajte seriju u Moje snimke';

  @override
  String ownerRecordingOne(String name) {
    return '$name ovo snima';
  }

  @override
  String ownerRecordingTwo(String first, String second) {
    return '$first i $second ovo snimaju';
  }

  @override
  String ownerRecordingMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count drugih korisnika snima ovo',
      few: '$count druga korisnika snimaju ovo',
      one: '$count drugi korisnik snima ovo',
    );
    return '$_temp0';
  }

  @override
  String ownerWaitingOne(String name) {
    return '$name također čeka ovu snimku';
  }

  @override
  String ownerWaitingTwo(String first, String second) {
    return '$first i $second također čekaju ovu snimku';
  }

  @override
  String ownerWaitingMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count drugih korisnika također čeka ovo',
      few: '$count druga korisnika također čekaju ovo',
      one: '$count drugi korisnik također čeka ovo',
    );
    return '$_temp0';
  }

  @override
  String sharedCancelOne(String name) {
    return '$name također ima ovo u odjeljku Moje snimke. Otkazivanjem se snimanje prekida za sve.';
  }

  @override
  String sharedCancelTwo(String first, String second) {
    return '$first i $second također imaju ovo u odjeljku Moje snimke. Otkazivanjem se snimanje prekida za sve.';
  }

  @override
  String sharedCancelMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count drugih korisnika također ima ovo u Mojim snimkama. Otkazivanje zaustavlja snimanje za sve.',
      few:
          '$count druga korisnika također imaju ovo u Mojim snimkama. Otkazivanje zaustavlja snimanje za sve.',
      one:
          '$count drugi korisnik također ima ovo u Mojim snimkama. Otkazivanje zaustavlja snimanje za sve.',
    );
    return '$_temp0';
  }

  @override
  String sharedDeleteOne(String name) {
    return '$name također ima ovo u Mojim snimkama. Brisanjem se uklanja za sve.';
  }

  @override
  String sharedDeleteTwo(String first, String second) {
    return '$first i $second također imaju ovo u Mojim snimkama. Brisanjem se uklanja za sve.';
  }

  @override
  String sharedDeleteMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count drugih korisnika također ima ovo u Mojim snimkama. Brisanje uklanja snimku za sve.',
      few:
          '$count druga korisnika također imaju ovo u Mojim snimkama. Brisanje uklanja snimku za sve.',
      one:
          '$count drugi korisnik također ima ovo u Mojim snimkama. Brisanje uklanja snimku za sve.',
    );
    return '$_temp0';
  }

  @override
  String get sharedKeep => 'Zadržati';

  @override
  String get sharedCancelForEveryone => 'Otkažite za sve';

  @override
  String get sharedDeleteForEveryone => 'Obrišite za sve';

  @override
  String get sharedSeriesChange =>
      'I drugi korisnici snimaju ovu seriju. Promjene vrijede za sve.';

  @override
  String get sharedKeepAsIs => 'Zadržite kako jest';

  @override
  String get sharedChangeForEveryone => 'Promijenite za sve';

  @override
  String get showOriginalTitle => 'Prikaz izvornog naslova';

  @override
  String get showOriginalTitleDetailsDescription =>
      'Prikazuje izvorni naslov na stranicama s pojedinostima ako se razlikuje od lokaliziranog naslova';

  @override
  String get showOriginalTitleLibraryDescription =>
      'Prikazuje izvorni naslov za stavke u medijateci ako se razlikuje od lokaliziranog naslova';

  @override
  String get originalTitleModeOff => 'Isključeno';

  @override
  String get originalTitleModeReplace => 'Prikaz izvornog naslova';

  @override
  String get originalTitleModeSubtitle => 'Prikaz kao podnaslov';

  @override
  String get originalTitleModeParentheses => 'Prikaz u zagradama';

  @override
  String get readerLayoutSingle => 'Jedna stranica';

  @override
  String get readerLayoutTwoPage => 'Dvije stranice';

  @override
  String get readerLayoutVertical => 'Okomito';

  @override
  String get readerRightToLeft => 'Zdesna nalijevo (manga)';

  @override
  String get readerLeftToRight => 'Slijeva nadesno';

  @override
  String get readerThumbnails => 'Sličice';

  @override
  String get readerHighlight => 'Istaknite';

  @override
  String get readerHighlightSaved => 'Istaknuti dio spremljen';

  @override
  String get readerTextSelected => 'Tekst je odabran';

  @override
  String get readerSearchInDocument => 'Pretražite dokument';

  @override
  String get readerContents => 'Sadržaj';

  @override
  String get readerHighlights => 'Istaknuto';

  @override
  String get readerNoHighlights => 'Još nema istaknutih dijelova';

  @override
  String get readerSettings => 'Postavke čitanja';

  @override
  String get readerThemeOriginal => 'Izvornik';

  @override
  String get readerThemePaper => 'Papir';

  @override
  String get readerThemeQuiet => 'Mirno';

  @override
  String get readerThemeCalm => 'Mirno';

  @override
  String get readerThemeNight => 'Noć';

  @override
  String get readerFontSystem => 'Sustav';

  @override
  String get readerFontSerif => 'Serifni';

  @override
  String get readerFontSans => 'Bezserifni';

  @override
  String get readerFontMono => 'Mono';

  @override
  String get readerJustify => 'Obostrano poravnanje';

  @override
  String get readerBold => 'Podebljano';

  @override
  String get readerScroll => 'Pomicanje';

  @override
  String get readerInvertColors => 'Obrnite boje';

  @override
  String get readerMarkRead => 'Označite kao pročitano';

  @override
  String get readerReload => 'Ponovno učitajte';

  @override
  String get readerFontBook => 'Knjiga';

  @override
  String get readerLinkFailed => 'Nije moguće otvoriti ovu poveznicu';

  @override
  String get readerFitPage => 'Prilagodite stranici';

  @override
  String get readerFitWidth => 'Prilagodite širini';

  @override
  String get readerFitHeight => 'Prilagodite visini';

  @override
  String get readerZoom => 'Povećanje';

  @override
  String get readerReadNextIssue => 'Pročitajte sljedeći broj';

  @override
  String get readerPdfWrongPassword => 'Ta lozinka ne otvara ovaj PDF';

  @override
  String get shufflePickBadge => 'POMOZITE MI ODABRATI';

  @override
  String shufflePickProgress(int current, int total) {
    return 'Pitanje $current od $total';
  }

  @override
  String shufflePickProgressShort(int current, int total) {
    return '$current od $total';
  }

  @override
  String get shufflePickYourAnswers => 'VAŠI ODGOVORI';

  @override
  String get shufflePickChange => 'Promijenite';

  @override
  String shufflePickQuestionCaption(int number) {
    return 'PITANJE $number';
  }

  @override
  String get shufflePickTypeTitle => 'Film ili serija?';

  @override
  String get shufflePickTypeSub => 'Odaberite jedno ili ostavite obje opcije.';

  @override
  String get shufflePickMovie => 'Film';

  @override
  String get shufflePickShow => 'Serija';

  @override
  String get shufflePickEither => 'Svejedno';

  @override
  String get shufflePickAnythingGoes => 'Sve dolazi u obzir';

  @override
  String get shufflePickMovieOrShow => 'Film ili serija';

  @override
  String shufflePickMovieCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString filmova',
      few: '$countString filma',
      one: '$countString film',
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
      other: '$countString serija',
      few: '$countString serije',
      one: '$countString serija',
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
      other: '$countString naslova',
      few: '$countString naslova',
      one: '$countString naslov',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickLibraryTitle => 'Koja medijateka?';

  @override
  String get shufflePickLibrarySubMovies =>
      'Prikazane su samo medijateke s filmovima.';

  @override
  String get shufflePickLibrarySubShows =>
      'Prikazane su samo medijateke sa serijama.';

  @override
  String get shufflePickLibrarySubBoth =>
      'Prikazane su samo medijateke s filmovima ili serijama.';

  @override
  String get shufflePickAllLibraries => 'Sve medijateke';

  @override
  String get shufflePickGenreTitle => 'Imate li žanr na umu?';

  @override
  String get shufflePickGenreSub => 'Odaberite jedan ili ostavite otvoreno.';

  @override
  String get shufflePickAnyGenre => 'Bilo koji žanr';

  @override
  String get shufflePickTimeTitle => 'Koliko vremena imate?';

  @override
  String get shufflePickTimeSub =>
      'Odabrat ćemo samo filmove koji se uklapaju.';

  @override
  String get shufflePickTimeShort => 'Manje od 90 minuta';

  @override
  String get shufflePickTimeShortHint => 'Nešto kratko';

  @override
  String get shufflePickTimeNormal => 'Oko 2 sata';

  @override
  String get shufflePickTimeNormalHint => 'Uobičajena filmska večer';

  @override
  String get shufflePickTimeLong => 'Epski film';

  @override
  String get shufflePickTimeLongHint => 'Dugi su dobrodošli';

  @override
  String get shufflePickDoesntMatter => 'Nije važno';

  @override
  String get shufflePickAnyLength => 'Bilo koje trajanje';

  @override
  String get shufflePickSeenTitle => 'Jeste li to već gledali?';

  @override
  String get shufflePickSeenSub =>
      'Ostanite pri novim naslovima ili se vratite starom favoritu.';

  @override
  String get shufflePickSomethingNew => 'Nešto novo';

  @override
  String get shufflePickSomethingNewHint => 'Još niste gledali';

  @override
  String get shufflePickRewatch => 'Ponovno gledanje';

  @override
  String get shufflePickRewatchHint => 'Stari favorit';

  @override
  String get shufflePickSeenOrNot => 'Pogledano ili ne';

  @override
  String get shufflePickProgressTitle => 'Nešto novo ili nastavljate gledati?';

  @override
  String get shufflePickProgressSub =>
      'Započnite novu seriju ili nastavite započetu.';

  @override
  String get shufflePickStartNew => 'Započnite nešto novo';

  @override
  String get shufflePickStartNewHint => 'Serije koje još niste započeli';

  @override
  String get shufflePickKeepWatching => 'Nastavite gledati';

  @override
  String get shufflePickKeepWatchingHint => 'Nastavite gdje ste stali';

  @override
  String get shufflePickNewOrStarted => 'Novo ili započeto';

  @override
  String get shufflePickSurprise => 'Iznenadite me';

  @override
  String get shufflePickPicked => 'ODABRANO ZA VAS';

  @override
  String get shufflePickClosest => 'NAJBLIŽI PRIJEDLOG';

  @override
  String shufflePickRelaxed(int count, String answers) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Ništa nije odgovaralo svim odgovorima pa ovaj odabir zanemaruje vaše odgovore ($answers).',
      few:
          'Ništa nije odgovaralo svim odgovorima pa ovaj odabir zanemaruje vaše odgovore ($answers).',
      one:
          'Ništa nije odgovaralo svim odgovorima pa ovaj odabir zanemaruje vaše odgovore ($answers).',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickRelaxSeen => 'status gledanja';

  @override
  String get shufflePickRelaxProgress => 'novo ili započeto';

  @override
  String get shufflePickRelaxTime => 'trajanje';

  @override
  String get shufflePickRelaxGenre => 'žanr';

  @override
  String get shufflePickRelaxLibrary => 'medijateka';

  @override
  String shufflePickAnd(String first, String second) {
    return '$first i $second';
  }

  @override
  String get shufflePickMoreInfo => 'Više informacija';

  @override
  String get shufflePickNotThisOne => 'Ne ovo';

  @override
  String get shufflePickShuffleAgain => 'Novi nasumični odabir';

  @override
  String get shufflePickStartOver => 'Počnite ispočetka';

  @override
  String shufflePickCount(int current, int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: 'Odabir $current od $totalString podudaranja',
      few: 'Odabir $current od $totalString podudaranja',
      one: 'Odabir $current od $totalString podudaranja',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickAlsoFits => 'TAKOĐER ODGOVARAJU';

  @override
  String get shufflePickInProgress => 'U tijeku';

  @override
  String get shufflePickNothing => 'Nema naslova za odabir';

  @override
  String get shufflePickLoadFailed => 'Nije moguće učitati s poslužitelja.';

  @override
  String get subtitleSyncTitle => 'Sinkronizacija sa zvukom';

  @override
  String get subtitleSyncAction => 'Sinkronizirajte';

  @override
  String get subtitleSyncReset => 'Ponovno postavite usklađenost';

  @override
  String get subtitleSyncOriginalTiming => 'Izvorna usklađenost';

  @override
  String get subtitleSyncHint =>
      'Poslužitelj analizira zvuk i pomiče titlove kako bi se uskladili. Kod dugog videozapisa to može potrajati nekoliko minuta.';

  @override
  String get subtitleSyncQueued => 'Čeka se poslužitelj';

  @override
  String get subtitleSyncAnalyzing => 'Slušanje zvuka';

  @override
  String get subtitleSyncMatching => 'Usklađivanje titlova';

  @override
  String get subtitleSyncAlreadySynced => 'Titlovi su već usklađeni sa zvukom.';

  @override
  String get subtitleSyncNoMatch =>
      'Ovi titlovi ne odgovaraju zvuku. Vjerojatno su za drugo izdanje.';

  @override
  String get subtitleSyncNoAudio =>
      'Poslužitelj ne može očitati zvuk ovog videozapisa.';

  @override
  String get subtitleSyncUnavailable =>
      'Poslužitelj trenutačno ne može sinkronizirati titlove. Pokušajte ponovno kasnije.';

  @override
  String get subtitleSyncChanged =>
      'Titlovi su se promijenili tijekom sinkronizacije. Pokušajte ponovno.';

  @override
  String get subtitleSyncFailed => 'Titlove nije bilo moguće sinkronizirati.';

  @override
  String get subtitleSyncResetDone => 'Vraćena je izvorna usklađenost.';

  @override
  String get subtitleSyncError =>
      'Nije moguće pristupiti sinkronizaciji titlova na poslužitelju.';

  @override
  String get subtitleSyncForbidden =>
      'Ovaj račun ne može sinkronizirati titlove.';

  @override
  String subtitleSyncSynced(String offset) {
    return 'Sinkronizirano ($offset)';
  }

  @override
  String get subtitleSyncStillRunning =>
      'Poslužitelj još sinkronizira. Nova vremenska usklađenost prikazat će se pri sljedećem učitavanju titlova.';

  @override
  String get favoriteMoviesRow => 'Omiljeni filmovi';

  @override
  String get favoriteSeriesRow => 'Omiljene serije';

  @override
  String get favoriteEpisodesRow => 'Omiljene epizode';

  @override
  String get favoritePeopleRow => 'Omiljene osobe';

  @override
  String get favoriteArtistsRow => 'Omiljeni izvođači';

  @override
  String get favoriteMusicVideosRow => 'Omiljeni glazbeni spotovi';

  @override
  String get favoriteAlbumsRow => 'Omiljeni albumi';

  @override
  String get favoriteSongsRow => 'Omiljene pjesme';

  @override
  String get imdbListsTitle => 'IMDb popisi';

  @override
  String get imdbListsSubtitle => 'Sortirajte retke ljestvica usluge IMDb.';

  @override
  String get tmdbListsTitle => 'TMDB popisi';

  @override
  String get tmdbListsSubtitle => 'Sortirajte retke ljestvica usluge TMDB.';

  @override
  String get tmdbListsNeedsKey =>
      'Da biste koristili ovu značajku, u postavkama dodatka Moonbase mora biti postavljen TMDB API ključ.';

  @override
  String get seerrRowsTitle => 'Redovi servisa Seerr';

  @override
  String get seerrRowsSubtitle => 'Podesite redove za otkrivanje usluge Seerr.';

  @override
  String get customRowsTitle => 'Prilagođeni redovi';

  @override
  String get customRowsSubtitle =>
      'NAPREDNO: Konfigurirajte prilagođene redove na početnom zaslonu iz različitih izvora.';

  @override
  String get mediaTypeBadgesTitle => 'Oznake vrste medija';

  @override
  String get mediaTypeBadgesSubtitle =>
      'Prikazuje oznake FILM / SERIJA na karticama vanjskih redaka na Početnoj';

  @override
  String get refreshCustomRowsTitle => 'Osvježite prilagođene redove';

  @override
  String get refreshCustomRowsSubtitle =>
      'Prisilno potpuno ažuriranje predmemorija prilagođenih redova.';

  @override
  String get refreshCustomRowsProgressTitle =>
      'Osvježavanje prilagođenih redova';

  @override
  String get refreshCustomRowsProgressBody =>
      'Osvježavanje prilagođenih redova i ažuriranje njihovih predmemorija...';

  @override
  String get refreshCustomRowsDone => 'Vaši su prilagođeni redovi osvježeni.';

  @override
  String refreshCustomRowsFailed(String detail) {
    return 'Osvježavanje prilagođenih redova nije uspjelo: $detail';
  }

  @override
  String get rewatchRowTitle => 'Ponovno gledanje';

  @override
  String get displayRewatchRow => 'Prikaz reda za ponovno gledanje';

  @override
  String get displayRewatchRowSubtitle =>
      'Prikažite redak Ponovno gledanje u odjeljcima na Početnoj.';

  @override
  String get rewatchSortDescription =>
      'Odaberite način sortiranja dovršenih stavki';

  @override
  String get rewatchSortRecentlyWatched => 'Nedavno pogledano';

  @override
  String get rewatchSortRandom => 'Nasumično';

  @override
  String get rewatchIncludeMovies => 'Uključivanje filmova';

  @override
  String get rewatchIncludeMoviesSubtitle =>
      'Prikažite pogledane filmove u retku za ponovno gledanje';

  @override
  String get rewatchIncludeShows => 'Uključivanje serija';

  @override
  String get rewatchIncludeShowsSubtitle =>
      'Prikažite pogledane serije u retku za ponovno gledanje';

  @override
  String get rewatchIncludeCollections => 'Uključivanje zbirki';

  @override
  String get rewatchIncludeCollectionsSubtitle =>
      'Prikažite pogledane zbirke u retku za ponovno gledanje';

  @override
  String get homeRowKindCollections => 'Red zbirki';

  @override
  String homeRowKindCollectionsFrom(String server) {
    return 'Red zbirki s poslužitelja $server';
  }

  @override
  String get homeRowKindGenres => 'Red žanrova';

  @override
  String get homeRowKindPlaylists => 'Redak s popisima za reprodukciju';

  @override
  String get homeRowKindAudio => 'Red sa zvučnim sadržajem';

  @override
  String get stillWatchingPromptDescription =>
      'Upit „Nastavite gledati” nakon X uzastopnih epizoda.';

  @override
  String get audioRedetectTitle =>
      'Ponovno otkrijte i primijenite preporučene postavke';

  @override
  String get audioRedetectSubtitle =>
      'Ponovno pokrenite otkrivanje zvuka i vratite preporučene postavke.';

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
