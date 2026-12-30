// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Slovenian (`sl`).
class AppLocalizationsSl extends AppLocalizations {
  AppLocalizationsSl([String locale = 'sl']) : super(locale);

  @override
  String get appTitle => 'Moonfin';

  @override
  String get animeMarkerFiller => 'Polnilo';

  @override
  String get animeMarkerMixed => 'Mešano';

  @override
  String get animeMarkerAnimeCanon => 'Kanon animeja';

  @override
  String get animeMarkerMangaCanon => 'Kanon mange';

  @override
  String get animeMarkerSubbed => 'S podnapisi';

  @override
  String get animeMarkerDubbed => 'Sinhronizirano';

  @override
  String get animeMarkerSubbedAndDubbed => 'S podnapisi/sinhronizirano';

  @override
  String get animeMarkerSubbedShort => 'Podn';

  @override
  String get animeMarkerDubbedShort => 'Sinh';

  @override
  String get animeMarkerSubbedAndDubbedShort => 'Podn/Sinh';

  @override
  String get animeMarkerPending => 'V teku';

  @override
  String get animeMarkerRecap => 'Povzetek';

  @override
  String get interfaceLanguage => 'Jezik vmesnika';

  @override
  String get systemLanguageDefault => 'Privzeto sistemsko';

  @override
  String get signIn => 'Prijavite se';

  @override
  String get signingIn => 'Prijavljanje ...';

  @override
  String get empty => 'Prazno';

  @override
  String connectingToServer(String serverName) {
    return 'Povezovanje s strežnikom $serverName';
  }

  @override
  String get quickConnect => 'Quick Connect';

  @override
  String get password => 'Geslo';

  @override
  String get username => 'Uporabniško ime';

  @override
  String get email => 'E-pošta';

  @override
  String get quickConnectInstruction =>
      'Vnesite to kodo na spletno nadzorno ploščo vašega strežnika:';

  @override
  String get quickConnectScanHint =>
      'Ali pa to skenirajte s telefonom, prijavljenim v vaš strežnik';

  @override
  String get quickConnectTapOrScanHint =>
      'Tapnite za potrditev v brskalniku ali kodo skenirajte z drugo napravo';

  @override
  String get timesUpTitle => 'Čas je potekel';

  @override
  String get timesUpMessage => 'Ta račun trenutno ni na voljo.';

  @override
  String timesUpMessageNamed(String name) {
    return 'Račun uporabnika $name trenutno ni na voljo.';
  }

  @override
  String timesUpBackIn(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Spet na voljo čez $minutes minut',
      few: 'Spet na voljo čez $minutes minute',
      two: 'Spet na voljo čez $minutes minuti',
      one: 'Spet na voljo čez $minutes minuto',
    );
    return '$_temp0';
  }

  @override
  String timesUpResumesToday(String time) {
    return 'Ponovno ga lahko uporabljate danes ob $time.';
  }

  @override
  String timesUpResumesTomorrow(String time) {
    return 'Ponovno ga lahko uporabljate jutri ob $time.';
  }

  @override
  String timesUpResumesOn(String day, String time) {
    return 'Ponovno ga lahko uporabljate: $day ob $time.';
  }

  @override
  String get waitingForAuthorization => 'Čakanje na avtorizacijo ...';

  @override
  String get back => 'Nazaj';

  @override
  String get serverUnavailable => 'Strežnik ni na voljo';

  @override
  String get loginFailed => 'Prijava ni uspela';

  @override
  String get loginForbidden =>
      'S tem računom se trenutno ni mogoče prijaviti. Morda je zunaj dovoljenega časa dostopa, zaklenjen ali onemogočen. Poskusite znova pozneje ali se obrnite na skrbnika.';

  @override
  String quickConnectUnavailable(String detail) {
    return 'QuickConnect ni na voljo: $detail';
  }

  @override
  String quickConnectUnavailableWithStatus(String status, String detail) {
    return 'QuickConnect ni na voljo ($status): $detail';
  }

  @override
  String get whosWatching => 'Kdo gleda?';

  @override
  String get signedInOnThisDevice => 'Prijavljeni na tej napravi';

  @override
  String get pinRequired => 'Zahtevan PIN';

  @override
  String get passwordRequired => 'Zahtevano geslo';

  @override
  String continueAsUser(String name) {
    return 'Nadaljujte kot $name';
  }

  @override
  String switchToUser(String name) {
    return 'Preklopite na profil $name';
  }

  @override
  String signedInAsOnServer(String user, String server) {
    return 'Prijavljeni ste kot $user na strežniku $server';
  }

  @override
  String get accountActive => 'Aktiven';

  @override
  String get profilePictureChange => 'Spremeni sliko';

  @override
  String get profilePictureRemove => 'Odstrani sliko';

  @override
  String get profilePictureEditHint => 'Spremeni sliko profila';

  @override
  String profilePictureUnsupported(String server) {
    return 'Te slike ni mogoče uporabiti kot sliko profila na strežniku $server';
  }

  @override
  String get profilePictureFailed => 'Profilne slike ni bilo mogoče posodobiti';

  @override
  String get avatarPickerTitle => 'Izberite avatar';

  @override
  String get avatarPickerSubtitle =>
      'To bo vaša slika profila na tem strežniku.';

  @override
  String get avatarPickerPeople => 'Osebe';

  @override
  String get avatarPickerAnimals => 'Živali';

  @override
  String get avatarPickerUse => 'Uporabite ta avatar';

  @override
  String get avatarPickerUpdated => 'Profilna slika je posodobljena';

  @override
  String get avatarPickerUploadPhoto => 'Naloži fotografijo';

  @override
  String get avatarPickerNow => 'zdaj';

  @override
  String get avatarPickerNew => 'Nova';

  @override
  String get avatarPickerYourPicture => 'Vaša trenutna slika';

  @override
  String get avatarPickerKeepCurrent => 'Obdržite trenutno sliko';

  @override
  String get addUser => 'Dodaj uporabnika';

  @override
  String get selectServer => 'Izberite Strežnik';

  @override
  String appVersionFooter(String version) {
    return 'Moonfin različica $version';
  }

  @override
  String get savedServers => 'Shranjeni strežniki';

  @override
  String get discoveredServers => 'Odkriti strežniki';

  @override
  String get noneFound => 'Noben najden';

  @override
  String get unableToConnectToServer =>
      'Ni mogoče vzpostaviti povezave s strežnikom';

  @override
  String get addServer => 'Dodaj strežnik';

  @override
  String get embyConnect => 'Emby Povežite se';

  @override
  String get removeServer => 'Odstrani strežnik';

  @override
  String removeServerConfirmation(String serverName) {
    return 'Ali želite odstraniti »$serverName« s seznama strežnikov?';
  }

  @override
  String get cancel => 'Prekliči';

  @override
  String get remove => 'Odstrani';

  @override
  String get connectToServer => 'Povežite se s strežnikom';

  @override
  String get serverAddress => 'Naslov strežnika';

  @override
  String get serverAddressHint => 'https://your-server.example.com';

  @override
  String get connect => 'Povežite se';

  @override
  String get secureStorageUnavailable => 'Varna shramba ni na voljo';

  @override
  String get secureStorageUnavailableMessage =>
      'Moonfin ni mogel dostopati do vašega sistemskega obeska za ključe. Prijava se lahko nadaljuje, vendar varno shranjevanje žetonov morda ne bo na voljo, dokler se obesek za ključe ne odklene.';

  @override
  String get ok => 'OK';

  @override
  String get settingsAppearanceTheme => 'Tema aplikacije';

  @override
  String get detailScreenStyle => 'Slog zaslona s podrobnostmi';

  @override
  String get detailScreenStyleSubtitle =>
      'Klasični je izvirna sredinska postavitev Moonfin. Sodobni je odzivna filmska postavitev.';

  @override
  String detailScreenStyleTreeDescription(String themeName) {
    return 'Uporablja se za glasbo, knjige in sezname predvajanja, ko je vklopljena postavitev teme $themeName';
  }

  @override
  String get detailScreenStyleMoonfin => 'Klasični';

  @override
  String get detailScreenStyleModern => 'Sodobni';

  @override
  String get detailScreenStyleSpotlight => 'Žaromet';

  @override
  String get spotlightMoreActions => 'Več dejanj';

  @override
  String get spotlightCastCrewStudios => 'Zasedba, ekipa in studii';

  @override
  String get spotlightChaptersExtras => 'Poglavja in dodatki';

  @override
  String get spotlightFileDetails => 'Podrobnosti datoteke';

  @override
  String get spotlightSimilarRecommendations => 'Podobno in priporočila';

  @override
  String get spotlightSeasonsEpisodes => 'Sezone in epizode';

  @override
  String get spotlightMoreEpisodes => 'Več epizod';

  @override
  String get spotlightFilmography => 'Filmografija';

  @override
  String get spotlightCollectionsCard => 'Zbirke';

  @override
  String get spotlightPlaylistOrder => 'Vrstni red seznama predvajanja';

  @override
  String get spotlightMoviesAndShows => 'Filmi in serije';

  @override
  String get spotlightSimilarSeerr => 'Podobno (Seerr)';

  @override
  String get spotlightRecommendationsSeerr => 'Priporočila (Seerr)';

  @override
  String spotlightPeopleCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count oseb',
      few: '$count osebe',
      two: '$count osebi',
      one: '$count oseba',
    );
    return '$_temp0';
  }

  @override
  String spotlightFactsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count podatkov',
      few: '$count podatki',
      two: '$count podatka',
      one: '$count podatek',
    );
    return '$_temp0';
  }

  @override
  String spotlightTagsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count oznak',
      few: '$count oznake',
      two: '$count oznaki',
      one: '$count oznaka',
    );
    return '$_temp0';
  }

  @override
  String spotlightStudiosCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count studiev',
      few: '$count studii',
      two: '$count studia',
      one: '$count studio',
    );
    return '$_temp0';
  }

  @override
  String spotlightChaptersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count poglavij',
      few: '$count poglavja',
      two: '$count poglavji',
      one: '$count poglavje',
    );
    return '$_temp0';
  }

  @override
  String spotlightExtrasCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dodatkov',
      few: '$count dodatki',
      two: '$count dodatka',
      one: '$count dodatek',
    );
    return '$_temp0';
  }

  @override
  String spotlightSeasonsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sezon',
      few: '$count sezone',
      two: '$count sezoni',
      one: '$count sezona',
    );
    return '$_temp0';
  }

  @override
  String spotlightEpisodesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count epizod',
      few: '$count epizode',
      two: '$count epizodi',
      one: '$count epizoda',
    );
    return '$_temp0';
  }

  @override
  String spotlightMoviesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count filmov',
      few: '$count filmi',
      two: '$count filma',
      one: '$count film',
    );
    return '$_temp0';
  }

  @override
  String spotlightShowsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count serij',
      few: '$count serije',
      two: '$count seriji',
      one: '$count serija',
    );
    return '$_temp0';
  }

  @override
  String spotlightTracksCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count skladb',
      few: '$count skladbe',
      two: '$count skladbi',
      one: '$count skladba',
    );
    return '$_temp0';
  }

  @override
  String spotlightItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementov',
      few: '$count elementi',
      two: '$count elementa',
      one: '$count element',
    );
    return '$_temp0';
  }

  @override
  String spotlightAlbumsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count albumov',
      few: '$count albumi',
      two: '$count albuma',
      one: '$count album',
    );
    return '$_temp0';
  }

  @override
  String spotlightCollectionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count zbirk',
      few: '$count zbirke',
      two: '$count zbirki',
      one: '$count zbirka',
    );
    return '$_temp0';
  }

  @override
  String spotlightTitlesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count naslovov',
      few: '$count naslovi',
      two: '$count naslova',
      one: '$count naslov',
    );
    return '$_temp0';
  }

  @override
  String get detailScreenStyleNouveau => 'Nouveau';

  @override
  String get detailScreenStyleMinimalist => 'Minimalističen';

  @override
  String get detailScreenStyleStage => 'Oder';

  @override
  String get detailScreenStylePremiere => 'Premiera';

  @override
  String get detailScreenStyleQuickLook => 'Hitri pregled';

  @override
  String get detailScreenStyleFrost => 'Zmrzal';

  @override
  String get detailScreenStyleMarquee => 'Marquee';

  @override
  String get quickLookOpenFullPage => 'Odpri celotno stran';

  @override
  String get quickLookBackToClose => 'Nazaj za zaprtje';

  @override
  String quickLookSeasonPlayed(int played, int total) {
    return '$played od $total';
  }

  @override
  String get expandedTabs => 'Razširjeni zavihki';

  @override
  String get expandedTabsSubtitle =>
      'Samodejno prikaži vsebino zavihka med brskanjem po zavihkih. Izklopite, če želite zavihke odpirati in zapirati ročno.';

  @override
  String get showTechnicalDetails => 'Prikaz tehničnih podrobnosti?';

  @override
  String get showTechnicalDetailsSubtitle =>
      'Prikaži kodek, ločljivost in podatke o pretoku v povzetku pasice';

  @override
  String get detailShowFullDate => 'Prikaži celoten datum';

  @override
  String get detailShowFullDateSubtitle =>
      'Na straneh s podrobnostmi prikažite celoten datum izida ali predvajanja namesto samo leta';

  @override
  String get recommendationSystem => 'Sistem priporočil';

  @override
  String get recommendationSystemSubtitle =>
      'Uporabite algoritem Moonfin priporoča za lokalno knjižnico ali spletne metrike podobnosti TMDb. Opomba: spletna priporočila zahtevajo integracijo Seerr.';

  @override
  String get recommendationSystemMoonfin => 'Moonfin priporoča';

  @override
  String get recommendationSystemJellyfin => 'Priporočila strežnika';

  @override
  String get recommendationSystemTmdb => 'Podobnost TMDb';

  @override
  String get recommendationSystemHybrid => 'Hibridno';

  @override
  String get recommendationsApplyParentalRatingCap =>
      'Uporaba omejitve starševske ocene?';

  @override
  String get recommendationsApplyParentalRatingCapSubtitle =>
      'Omeji predloge funkcije Moonfin priporoča glede na starševsko oceno ciljne vsebine';

  @override
  String get interfaceStyle => 'Slog vmesnika';

  @override
  String get interfaceStyleSubtitle =>
      'Samodejni se prilagodi vaši napravi. Izberite Apple ali Material, če želite vsiliti videz.';

  @override
  String get appIcon => 'Ikona aplikacije';

  @override
  String get appIconClassic => 'Klasični';

  @override
  String get appIconDeepSea => 'Globoko morje';

  @override
  String get appIconPearl => 'Biser';

  @override
  String get appIconAurora => 'Aurora';

  @override
  String get appIconDusk => 'Somrak';

  @override
  String get appIconEmber => 'Žerjavica';

  @override
  String get appIconLagoon => 'Laguna';

  @override
  String get appIconGilded => 'Pozlačena';

  @override
  String get appIconNeon => 'Neon';

  @override
  String get appIconGraphite => 'Grafit';

  @override
  String get appIconBlossom => 'Cvet';

  @override
  String get appIconStarlight => 'Zvezdni sij';

  @override
  String get appIconAndroidCloses =>
      'Aplikacija Moonfin se bo zaprla, da spremeni ikono. Znova jo odprite prek nove ikone.';

  @override
  String get interfaceStyleAutomatic => 'Samodejni';

  @override
  String get interfaceStyleApple => 'Apple';

  @override
  String get interfaceStyleMaterial => 'Material';

  @override
  String get interfaceLayout => 'Postavitev vmesnika';

  @override
  String get interfaceLayoutSubtitle =>
      'Ročno nastavite postavitev, če je ta naprava napačno prepoznana. Za uveljavitev sprememb znova zaženite aplikacijo Moonfin.';

  @override
  String get interfaceLayoutAutomatic => 'Samodejni';

  @override
  String get interfaceLayoutTv => 'TV';

  @override
  String get interfaceLayoutDesktop => 'Namizje';

  @override
  String get interfaceLayoutPhone => 'Telefon';

  @override
  String get glassQuality => 'Kakovost stekla';

  @override
  String get oledMode => 'Način OLED';

  @override
  String get oledModeSubtitle =>
      'Poglobi črnino in obogati slikovno gradivo. Najbolje na zaslonih OLED.';

  @override
  String get oledModeSubtle => 'Nežno';

  @override
  String get oledModeVivid => 'Živahno';

  @override
  String get glassQualitySubtitle =>
      'Samodejna izbere najboljši učinek stekla za to napravo. Polna vsili pravo zabrisanost, Zmanjšana uporabi lahko steklo, ki varčuje z močjo GPU.';

  @override
  String get glassQualityAuto => 'Samodejna';

  @override
  String get glassQualityFull => 'Polna';

  @override
  String get glassQualityReduced => 'Zmanjšana';

  @override
  String get performanceMode => 'Zmogljivost';

  @override
  String get performanceModeSubtitle =>
      'Možnost „Samodejno“ oceni to napravo in omeji obremenitev na napravah z manj pomnilnika – v pomnilniku hrani manj slik, napovedniki pa ostanejo statične slike. V celoti začne veljati ob naslednjem zagonu.';

  @override
  String get performanceModeAuto => 'Samodejna';

  @override
  String get performanceModeStandard => 'Standardno';

  @override
  String get performanceModeReduced => 'Zmanjšana';

  @override
  String get rendererMode => 'Izrisovalnik';

  @override
  String get rendererModeSubtitle =>
      'Možnost „Samodejno“ uporablja Impeller na napravah, katerih grafika ga izvaja tekoče, povsod drugod pa Skia. Če animacije ali video niso prikazani pravilno, izberite Skia. Začne veljati ob naslednjem zagonu.';

  @override
  String get rendererModeAuto => 'Samodejna';

  @override
  String get rendererModeSkia => 'Skia';

  @override
  String get trailerPreviewHeldBack =>
      'Izklopljeno, ker je zmogljivost za to napravo nastavljena na „Zmanjšano“';

  @override
  String get settingsAppearanceThemeSubtitle =>
      'Preklapljajte med Moonfin in Neon Pulse brez ponovnega zagona aplikacije';

  @override
  String get customThemeTitle => 'Tema po meri';

  @override
  String get customThemeSubtitle =>
      'Teme po meri spremenijo vizualne elemente po celotnem Moonfinu. Izberite možnost, ki ustreza vašemu slogu.';

  @override
  String get keyboardStyle => 'Slog tipkovnice';

  @override
  String get keyboardStyleDescription =>
      'Sistemska uporablja tipkovnico vašega televizorja. Klasična je izvirna tipkovnica Moonfin. Steklena je motna plošča z večjimi tipkami. Zasidrana zapolni spodnji del zaslona in nad tipkami prikazuje, kar vnašate.';

  @override
  String get keyboardStyleNative => 'Sistemska';

  @override
  String get keyboardStyleClassic => 'Klasični';

  @override
  String get keyboardStyleGlass => 'Steklo';

  @override
  String get keyboardStyleDocked => 'Zasidrana';

  @override
  String get keyboardSpace => 'presledek';

  @override
  String get keyboardHoldForAccents => 'pridrži za naglase';

  @override
  String get keyboardClose => 'zapri';

  @override
  String get controller => 'Krmilnik';

  @override
  String get gamepadNavigation => 'Krmarjenje s krmilnikom';

  @override
  String get gamepadNavigationDescription =>
      'Omogoča, da povezan igralni krmilnik premika fokus in izbira elemente';

  @override
  String get themeMoonfin => 'Moonfin';

  @override
  String get themeMoonfinSubtitle =>
      'Trenutni videz Moonfin, ki ste ga vsi vzljubili';

  @override
  String get themeNeonPulse => 'Neonski utrip';

  @override
  String get themeNeonPulseSubtitle =>
      'Oblikovanje Synthwave z magenta sijajem, cian besedilom in močnejšim kromiranim kontrastom';

  @override
  String get themeGlass => 'Steklo';

  @override
  String get themeGlassSubtitle =>
      'Slog tekočega stekla z drsečim gradientnim ozadjem, motnimi površinami in modrim poudarkom Apple';

  @override
  String get theme8BitHero => '8-bitni junak';

  @override
  String get theme8BitHeroSubtitle =>
      'Retro slog pikselske grafike z izrazito paleto, oglatimi robovi, ostrimi sencami in pikselsko pisavo';

  @override
  String get embyConnectSignInSubtitle =>
      'Prijavite se s svojim računom Emby Connect';

  @override
  String get emailOrUsername => 'E-pošta ali uporabniško ime';

  @override
  String get selectAServer => 'Izberite strežnik';

  @override
  String get tryAgain => 'Poskusi znova';

  @override
  String get noLinkedServers =>
      'S tem računom Emby Connect ni povezan noben strežnik';

  @override
  String get invalidEmbyConnectCredentials =>
      'Neveljavne poverilnice Emby Connect';

  @override
  String get invalidEmbyConnectLogin =>
      'Neveljavno uporabniško ime ali geslo Emby Connect';

  @override
  String get embyConnectExchangeNotSupported =>
      'Strežnik ne podpira izmenjave Emby Connect';

  @override
  String get embyConnectNetworkError =>
      'Omrežna napaka med vzpostavljanjem stika z Emby Connect ali izbranim strežnikom';

  @override
  String get signInWithPlex => 'Prijavite se z računom Plex';

  @override
  String get plexLinkInstructions =>
      'Na kateri koli napravi obiščite plex.tv/link in vnesite to kodo';

  @override
  String get plexOpenLink => 'Odpri plex.tv/link';

  @override
  String get plexWaitingForApproval => 'Čakanje na vašo potrditev kode ...';

  @override
  String get plexSignInWithPassword => 'Prijavite se z geslom';

  @override
  String get plexVerificationCode => 'Potrditvena koda';

  @override
  String get plexNoServers => 'Na tem računu ni bilo najdenih strežnikov Plex';

  @override
  String get loadingLinkedServers => 'Nalaganje povezanih strežnikov ...';

  @override
  String get connectingToServerEllipsis => 'Povezovanje s strežnikom ...';

  @override
  String get noReachableAddress => 'Ni dosegljivega naslova';

  @override
  String get invalidServerExchangeResponse =>
      'Neveljaven odgovor končne točke izmenjave strežnika';

  @override
  String unableToConnectTo(String target) {
    return 'Povezava z $target ni mogoča';
  }

  @override
  String get exitApp => 'Želite zapustiti Moonfin?';

  @override
  String get exitAppConfirmation => 'Ste prepričani, da želite zapustiti?';

  @override
  String get exit => 'Izhod';

  @override
  String get gameMenu => 'Meni';

  @override
  String get gamePaused => 'Zaustavljeno';

  @override
  String get gameSaveState => 'Shrani stanje';

  @override
  String get games => 'Igre';

  @override
  String get gameLoadState => 'Naloži stanje';

  @override
  String get gameFastForward => 'Hitro naprej';

  @override
  String get gameOrientation => 'Usmerjenost med igranjem';

  @override
  String get gameOrientationSubtitle => 'Usmerjenost zaslona med igranjem iger';

  @override
  String get landscape => 'Ležeče';

  @override
  String get portrait => 'Pokončno';

  @override
  String get gameEmulatorSettings => 'Nastavitve emulatorja';

  @override
  String get gameNoCoreOptions => 'To jedro nima nastavljivih možnosti.';

  @override
  String get gameHoldToOpenMenu => 'Pridržite za odpiranje menija';

  @override
  String get gameKeepPlaying => 'Nadaljuj z igranjem';

  @override
  String get gameSaveAndExit => 'Shrani in zapusti';

  @override
  String get gameExitGame => 'Zapusti igro';

  @override
  String get gameSavingBeforeExit => 'Shranjevanje…';

  @override
  String get gameSaveFailedStillPlaying =>
      'Stanja ni bilo mogoče shraniti. Igra se nadaljuje.';

  @override
  String get gamePlaybackUnsupported =>
      'Igranje iger na tej napravi še ni podprto.';

  @override
  String get noHomeRowsLoaded =>
      'Nobene domače vrstice ni bilo mogoče naložiti';

  @override
  String get noHomeRowsHint =>
      'Poskusite osvežiti ali zmanjšati aktivne domače razdelke.';

  @override
  String get retryHomeRows => 'Poskusite znova domače vrstice';

  @override
  String get guide => 'Vodnik';

  @override
  String get recordings => 'Posnetki';

  @override
  String get schedule => 'Urnik';

  @override
  String get series => 'Serije';

  @override
  String get noItemsFound => 'Ni elementov';

  @override
  String get home => 'Domov';

  @override
  String get browseAll => 'Prebrskaj vse';

  @override
  String get genres => 'Žanri';

  @override
  String get collectionPlaceholder => 'Tukaj bodo prikazani elementi zbirke';

  @override
  String get browseByLetter => 'Prebrskaj po črki';

  @override
  String get alphabeticalBrowsePlaceholder =>
      'Tukaj se prikaže abecedno brskanje';

  @override
  String get suggestions => 'Predlogi';

  @override
  String get suggestionsPlaceholder =>
      'Predlagani elementi bodo prikazani tukaj';

  @override
  String get failedToLoadLibraries => 'Nalaganje knjižnic ni uspelo';

  @override
  String get noLibrariesFound => 'Ni knjižnic';

  @override
  String get library => 'Knjižnica';

  @override
  String get displaySettings => 'Nastavitve zaslona';

  @override
  String get allGenres => 'Vsi žanri';

  @override
  String get noGenresFound => 'Ni najdenih žanrov';

  @override
  String failedToLoadFolderError(String error) {
    return 'Mape ni bilo mogoče naložiti: $error';
  }

  @override
  String get thisFolderIsEmpty => 'Ta mapa je prazna';

  @override
  String itemCountLabel(int count) {
    return '$count elementov';
  }

  @override
  String get failedToLoadFavorites => 'Nalaganje priljubljenih ni uspelo';

  @override
  String get retry => 'Poskusite znova';

  @override
  String get noFavoritesYet => 'Ni še priljubljenih';

  @override
  String get favorites => 'Priljubljene';

  @override
  String totalCountItems(int count) {
    return '$count elementov';
  }

  @override
  String get continuing => 'Nadaljevanje';

  @override
  String get ended => 'Končano';

  @override
  String get seriesStatusUnreleased => 'Neizdano';

  @override
  String get sortAndFilter => 'Razvrsti in filtriraj';

  @override
  String get type => 'Vrsta';

  @override
  String get sortBy => 'Razvrsti po';

  @override
  String get display => 'Zaslon';

  @override
  String get imageType => 'Vrsta slike';

  @override
  String get posterSize => 'Velikost plakata';

  @override
  String get small => 'majhna';

  @override
  String get medium => 'Srednje';

  @override
  String get large => 'Velik';

  @override
  String get extraLarge => 'Zelo velik';

  @override
  String get uiScaleGrandparents => 'Stari starši';

  @override
  String get uiScaleGreatGrandparents => 'Prastarši';

  @override
  String get scrollDirection => 'Smer drsenja';

  @override
  String get scrollDirectionVertical => 'Navpično';

  @override
  String get scrollDirectionHorizontal => 'Vodoravno';

  @override
  String libraryGenresTitle(String name) {
    return '$name — Žanri';
  }

  @override
  String get views => 'Pogledi';

  @override
  String get albums => 'Albumi';

  @override
  String get albumArtists => 'Izvajalci albuma';

  @override
  String get artists => 'Izvajalci';

  @override
  String get bookmarks => 'Zaznamki';

  @override
  String get noSavedBookmarks => 'Za ta naslov še ni shranjenih zaznamkov.';

  @override
  String get openBook => 'Odpri knjigo';

  @override
  String get chapter => 'poglavje';

  @override
  String get page => 'Stran';

  @override
  String get bookmark => 'Zaznamek';

  @override
  String get justNow => 'Pravkar';

  @override
  String minutesAgo(int count) {
    return 'pred $count min';
  }

  @override
  String hoursAgo(int count) {
    return 'pred $count h';
  }

  @override
  String daysAgo(int count) {
    return 'pred $count d';
  }

  @override
  String get discoverySubjects => 'Predmeti odkrivanja';

  @override
  String get apply => 'Uporabi';

  @override
  String get openLink => 'Odprite povezavo';

  @override
  String get scanWithYourPhone => 'Skenirajte s telefonom';

  @override
  String get audiobookGenres => 'Zvrsti zvočnih knjig';

  @override
  String get scrollLeft => 'Pomaknite se levo';

  @override
  String get scrollRight => 'Pomaknite se desno';

  @override
  String get scrollToTop => 'Pomakni na vrh';

  @override
  String get couldNotLoadGenre => 'Te zvrsti trenutno ni bilo mogoče naložiti.';

  @override
  String get continueReading => 'Nadaljujte z branjem';

  @override
  String get savedHighlights => 'Shranjeni poudarki';

  @override
  String get continueListening => 'Nadaljujte s poslušanjem';

  @override
  String get listen => 'poslušaj';

  @override
  String get resume => 'Nadaljuj';

  @override
  String get failedToLoadLibrary => 'Nalaganje knjižnice ni uspelo';

  @override
  String get popularNow => 'Priljubljeno zdaj';

  @override
  String get savedForLater => 'Shranjeno za pozneje';

  @override
  String get topListens => 'Najboljše poslušanje';

  @override
  String get unreadDiscoveries => 'Neprebrana odkritja';

  @override
  String get pickUpAgain => 'Poberi znova';

  @override
  String get bookHighlightsDescription =>
      'Vaše knjige z vrhunci, priljubljenimi ali napredkom pri branju.';

  @override
  String get handPickedFromLibrary => 'Ročno izbrano iz vaše knjižnice.';

  @override
  String get handPickedFromListeningQueue =>
      'Ročno izbrano iz vaše čakalne vrste za poslušanje.';

  @override
  String get booksWithHighlights =>
      'Knjige z vrhunci, priljubljenimi ali napredkom pri branju.';

  @override
  String get jumpBackNarration =>
      'Skočite nazaj v pripoved, ne da bi iskali svoje mesto.';

  @override
  String get unreadBooksReady =>
      'Neprebrane knjige pripravljene za naslednjo tiho uro.';

  @override
  String get quickAccessFavorites =>
      'Hiter dostop do knjig, h katerim se vedno znova vračate.';

  @override
  String get searchAudiobooks => 'Iskanje zvočnih knjig';

  @override
  String get searchYourLibrary => 'Poiščite svojo knjižnico';

  @override
  String get pickUpStory => 'Nadaljujte zgodbo tam, kjer ste jo končali';

  @override
  String get savedPlacesChapters =>
      'Vaša shranjena mesta in nedokončana poglavja';

  @override
  String authorsCount(int count) {
    return '$count avtorjev';
  }

  @override
  String genresCount(int count) {
    return '$count žanrov';
  }

  @override
  String percentCompleted(int percent) {
    return '$percent % dokončano';
  }

  @override
  String get readyWhenYouAre => 'Pripravljeni, ko ste';

  @override
  String get details => 'Podrobnosti';

  @override
  String get listeningRoom => 'Soba za poslušanje';

  @override
  String get bookmarksAndProgress => 'Zaznamki in napredek';

  @override
  String titlesArrangedForBrowsing(int count) {
    return '$count naslovov, urejenih za brskanje s poudarkom na branju.';
  }

  @override
  String get titles => 'Naslovi';

  @override
  String get allTitles => 'Vsi naslovi';

  @override
  String get authors => 'Avtorji';

  @override
  String get browseByAuthor => 'Brskaj po avtorju';

  @override
  String get browseByGenre => 'Brskanje po zvrsti';

  @override
  String get discover => 'Odkrij';

  @override
  String get noBookmarkedItems => 'Zaznamkov še ni';

  @override
  String get nothingMatchesSection =>
      'Nič se še ne ujema s tem razdelkom. Poskusite z drugim zavihkom ali se vrnite, ko se sinhronizacija knjižnice konča.';

  @override
  String get audiobooks => 'Zvočne knjige';

  @override
  String noLabelFound(String label) {
    return 'Ni rezultatov: $label';
  }

  @override
  String get folder => 'Mapa';

  @override
  String get filters => 'Filtri';

  @override
  String get readingStatus => 'Stanje branja';

  @override
  String get playedStatus => 'Igrano stanje';

  @override
  String get readStatus => 'Preberi';

  @override
  String get watched => 'Ogledano';

  @override
  String get unread => 'Neprebrano';

  @override
  String get unwatched => 'Neogledano';

  @override
  String get seriesStatus => 'Stanje serije';

  @override
  String get allLibraries => 'Vse knjižnice';

  @override
  String get books => 'knjige';

  @override
  String get latestBooks => 'Najnovejše knjige';

  @override
  String get latestAudiobooks => 'Najnovejše zvočne knjige';

  @override
  String get latestComics => 'Najnovejši stripi';

  @override
  String get comics => 'Stripi';

  @override
  String bookSeriesItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count knjig',
      few: '$count knjige',
      two: '$count knjigi',
      one: '1 knjiga',
    );
    return '$_temp0';
  }

  @override
  String get bookFormatBook => 'Knjiga';

  @override
  String get bookFormatAudiobook => 'Zvočna knjiga';

  @override
  String get bookFormatComic => 'Strip';

  @override
  String get noBooksFound => 'Za tega avtorja ni bilo najdenih knjig.';

  @override
  String get noBooksFoundDescription =>
      'Ta knjižnica še ne vsebuje knjig, zvočnih knjig ali stripov.';

  @override
  String bookPercentRead(int percent) {
    return '$percent % prebrano';
  }

  @override
  String bookTimeLeft(String time) {
    return 'še $time';
  }

  @override
  String get bookHeroRead => 'Beri';

  @override
  String get bookHeroListen => 'Poslušaj';

  @override
  String get author => 'Avtor';

  @override
  String get unknownAuthor => 'Neznani avtor';

  @override
  String get uncategorized => 'Nekategorizirano';

  @override
  String get overview => 'Pregled';

  @override
  String get noLibrivoxDescription =>
      'LibriVox še ni zagotovil opisa za ta naslov.';

  @override
  String get readers => 'Bralci';

  @override
  String get openLinks => 'Odprite povezave';

  @override
  String get librivoxPage => 'Stran LibriVox';

  @override
  String get internetArchive => 'Internetni arhiv';

  @override
  String get rssFeed => 'Vir RSS';

  @override
  String get downloadZip => 'Prenesite Zip';

  @override
  String sectionCountLabel(int count) {
    return '$count razdelkov';
  }

  @override
  String firstPublished(int year) {
    return 'Prva izdaja $year';
  }

  @override
  String get noOpenLibraryOverview =>
      'Za ta naslov v Open Library še ni na voljo pregleda.';

  @override
  String get subjects => 'Predmeti';

  @override
  String get all => 'Vse';

  @override
  String booksCount(int count) {
    return '$count knjig';
  }

  @override
  String get couldNotLoadSubject => 'Te teme trenutno ni bilo mogoče naložiti.';

  @override
  String get audiobookDetails => 'Podrobnosti zvočne knjige';

  @override
  String authorsCountTitle(int count) {
    return '$count avtorjev';
  }

  @override
  String audiobookCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count zvočnih knjig',
      few: '$count zvočne knjige',
      two: '$count zvočni knjigi',
      one: '1 zvočna knjiga',
    );
    return '$_temp0';
  }

  @override
  String get trackList => 'Seznam skladb';

  @override
  String get itemListPlaceholder => 'Tukaj se prikaže seznam predmetov';

  @override
  String get failedToLoad => 'Nalaganje ni uspelo';

  @override
  String get delete => 'Izbriši';

  @override
  String get save => 'Shrani';

  @override
  String get moreLikeThis => 'Več podobnih';

  @override
  String get castAndCrew => 'Igralci in ekipa';

  @override
  String get collection => 'Zbirka';

  @override
  String get episodes => 'Epizode';

  @override
  String get nextUp => 'Naprej';

  @override
  String get seasons => 'Sezone';

  @override
  String get chapters => 'Poglavja';

  @override
  String get features => 'Lastnosti';

  @override
  String get movies => 'Filmi';

  @override
  String get musicVideos => 'Glasbeni videi';

  @override
  String get other => 'drugo';

  @override
  String get discography => 'Diskografija';

  @override
  String get similarArtists => 'Podobni izvajalci';

  @override
  String get tableOfContents => 'Kazalo';

  @override
  String get tracklist => 'Seznam skladb';

  @override
  String discNumber(int number) {
    return 'Disk $number';
  }

  @override
  String get biography => 'Biografija';

  @override
  String get authorDetails => 'Podrobnosti avtorja';

  @override
  String get noOverviewAvailable => 'Za ta naslov še ni na voljo pregleda.';

  @override
  String get noBiographyAvailable => 'Za tega avtorja ni na voljo biografije.';

  @override
  String get unableToLoadAuthorDetails =>
      'Podatkov o avtorju trenutno ni mogoče naložiti.';

  @override
  String published(int year) {
    return 'Izdano $year';
  }

  @override
  String get publicationDateUnknown => 'Datum objave neznan';

  @override
  String seasonCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sezon',
      few: '$count sezone',
      two: '$count sezoni',
      one: '1 sezona',
    );
    return '$_temp0';
  }

  @override
  String endsAt(String time) {
    return 'Konec ob $time';
  }

  @override
  String get items => 'Elementi';

  @override
  String get extras => 'Dodatki';

  @override
  String get additionalParts => 'Dodatni deli';

  @override
  String get behindTheScenes => 'Izza kulis';

  @override
  String get deletedScenes => 'Izbrisani prizori';

  @override
  String get featurettes => 'Kratki dokumentarci';

  @override
  String get interviews => 'Intervjuji';

  @override
  String get scenes => 'Prizori';

  @override
  String get shorts => 'Kratki filmi';

  @override
  String get trailers => 'Napovedniki';

  @override
  String timeRemaining(String time) {
    return 'še $time';
  }

  @override
  String endsIn(String time) {
    return 'Konec čez $time';
  }

  @override
  String get view => 'Pogled';

  @override
  String get resumeReading => 'Nadaljujte z branjem';

  @override
  String get read => 'Preberi';

  @override
  String resumeFrom(String position) {
    return 'Nadaljuj od $position';
  }

  @override
  String get play => 'Predvajaj';

  @override
  String get startOver => 'Začni znova';

  @override
  String get restart => 'Znova zaženite';

  @override
  String get readOffline => 'Preberite brez povezave';

  @override
  String get playOffline => 'Igrajte brez povezave';

  @override
  String get audio => 'Avdio';

  @override
  String get subtitles => 'Podnapisi';

  @override
  String get version => 'Različica';

  @override
  String get cast => 'Predvajaj v napravi';

  @override
  String get castMembers => 'Predvajaj v napravi';

  @override
  String get trailer => 'Napovednik';

  @override
  String get finished => 'Končano';

  @override
  String get favorited => 'Med priljubljene';

  @override
  String get favorite => 'Najljubša';

  @override
  String get playlist => 'Seznam predvajanja';

  @override
  String get downloaded => 'Preneseno';

  @override
  String get finalizingDownload => 'Dokončevanje…';

  @override
  String get queuedDownload => 'V čakalni vrsti';

  @override
  String queuedMoreCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Še $count v čakalni vrsti',
      few: 'Še $count v čakalni vrsti',
      two: 'Še $count v čakalni vrsti',
      one: 'Še $count v čakalni vrsti',
    );
    return '$_temp0';
  }

  @override
  String get downloadAll => 'Prenesi vse';

  @override
  String get download => 'Prenos';

  @override
  String get deleteDownloaded => 'Izbriši preneseno';

  @override
  String get goToSeries => 'Pojdite na Serije';

  @override
  String get goToAlbum => 'Pojdite na Album';

  @override
  String get goToArtist => 'Pojdite na Umetnik';

  @override
  String get goToAlbumOrArtist => 'Pojdi na album ali izvajalca';

  @override
  String get editMetadata => 'Uredi metapodatke';

  @override
  String get less => 'Manj';

  @override
  String get more => 'več';

  @override
  String get deleteItem => 'Izbriši predmet';

  @override
  String get deletePlaylist => 'Izbriši seznam predvajanja';

  @override
  String get deletePlaylistMessage =>
      'Želite ta seznam predvajanja izbrisati iz strežnika?';

  @override
  String get deleteItemMessage => 'Želite izbrisati ta element iz strežnika?';

  @override
  String get failedToDeletePlaylist =>
      'Seznama predvajanja ni bilo mogoče izbrisati';

  @override
  String get failedToDeleteItem => 'Elementa ni bilo mogoče izbrisati';

  @override
  String failedToDeleteItemWithError(String error) {
    return 'Brisanje ni uspelo zaradi naslednje napake: $error';
  }

  @override
  String get renamePlaylist => 'Preimenuj seznam predvajanja';

  @override
  String get playlistName => 'Ime seznama predvajanja';

  @override
  String get deleteDownloadedAlbum => 'Izbriši preneseni album';

  @override
  String deleteDownloadedTracksMessage(String title) {
    return 'Ali želite izbrisati prenesene skladbe za »$title«?';
  }

  @override
  String get downloadedTracksDeleted => 'Prenesene skladbe izbrisane';

  @override
  String get downloadedTracksDeleteFailed =>
      'Nekaterih prenesenih skladb ni bilo mogoče izbrisati';

  @override
  String get noTracksLoaded => 'Ni naloženih skladb';

  @override
  String noItemsLoaded(String itemLabel) {
    return 'Ni naloženih elementov: $itemLabel';
  }

  @override
  String downloadingTitle(String title, int count) {
    return 'Prenašanje $title ($count elementov)...';
  }

  @override
  String deleteConfirmMessage(String name) {
    return 'Ali ste prepričani, da želite izbrisati »$name« s strežnika? Tega dejanja ni mogoče razveljaviti.';
  }

  @override
  String get itemDeleted => 'Element izbrisan';

  @override
  String get noPlayableTrailerFound => 'Najden ni bil predvajan napovednik.';

  @override
  String unsupportedBookFormat(String extension) {
    return 'Nepodprta oblika knjige: .$extension';
  }

  @override
  String get audioTrack => 'Zvočni posnetek';

  @override
  String get noOtherAudioTracks => 'Ni drugih zvočnih zapisov';

  @override
  String get subtitleTrack => 'Skladba s podnapisi';

  @override
  String get none => 'Brez';

  @override
  String get downloadSubtitlesLabel => 'Prenesi podnapise ...';

  @override
  String get searchOpenSubtitlesPlugin => 'Iščite z vtičnikom OpenSubtitles';

  @override
  String get downloadSubtitles => 'Prenesi podnapise';

  @override
  String get searchingSubtitles => 'Iskanje podnapisov…';

  @override
  String get fetchingSubtitles => 'Pridobivanje podnapisov';

  @override
  String get downloadingSubtitle => 'Prenašanje podnapisa …';

  @override
  String get selectedSubtitleInvalid => 'Izbrani podnaslov je neveljaven.';

  @override
  String subtitleDownloadedSelected(String name) {
    return 'Podnapisi preneseni in izbrani: $name';
  }

  @override
  String get subtitleDownloadedPending =>
      'Podnaslov prenesen. Morda bo trajalo nekaj trenutkov, da se prikaže, medtem ko Jellyfin osveži element.';

  @override
  String noRemoteSubtitlesFound(String language) {
    return 'Za jezik $language ni najdenih oddaljenih podnapisov.';
  }

  @override
  String get selectVersion => 'Izberite različico';

  @override
  String versionNumber(int number) {
    return 'Različica $number';
  }

  @override
  String get downloadAllQuality => 'Prenesite vse — kakovost';

  @override
  String get downloadQuality => 'Kakovost prenosa';

  @override
  String get downloadQualityHigh => 'visoko';

  @override
  String get downloadQualityMedium => 'Srednje';

  @override
  String get downloadQualityLow => 'Nizka';

  @override
  String get downloadQualityMobile => 'Mobilni';

  @override
  String get originalFileNoReencoding =>
      'Izvirna datoteka, brez ponovnega kodiranja';

  @override
  String get originalFilesNoReencoding =>
      'Izvirne datoteke, brez ponovnega kodiranja';

  @override
  String get noEpisodesLoaded => 'Ni naloženih epizod';

  @override
  String get downloadScopeTitle => 'Kaj želite prenesti';

  @override
  String get downloadAllEpisodes => 'Vse epizode';

  @override
  String get downloadUnwatchedEpisodes => 'Vse neogledane epizode';

  @override
  String get downloadAllMovies => 'Vsi filmi';

  @override
  String get downloadUnwatchedMovies => 'Vsi neogledani filmi';

  @override
  String get downloadAllItems => 'Vsi elementi';

  @override
  String get downloadUnwatchedItems => 'Vsi neogledani elementi';

  @override
  String get downloadScopeLoading => 'Nalaganje elementov ...';

  @override
  String get downloadScopeLoadFailed =>
      'Elementov za prenos ni bilo mogoče naložiti';

  @override
  String downloadEstimateTotal(String size) {
    return 'Skupaj ~$size';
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
    return 'Skupaj $size';
  }

  @override
  String downloadEstimateUnknownCount(int count) {
    return 'neznano: $count';
  }

  @override
  String downloadingItem(String name, String quality) {
    return 'Prenašanje $name ($quality)...';
  }

  @override
  String get deleteDownloadedFiles => 'Izbriši prenesene datoteke';

  @override
  String deleteLocalFilesMessage(String typeLabel) {
    return 'Ali želite izbrisati lokalne datoteke za $typeLabel?\n\nS tem boste sprostili prostor v shrambi. Pozneje jih lahko znova prenesete.';
  }

  @override
  String get downloadedFilesDeleted => 'Prenesene datoteke izbrisane';

  @override
  String get failedToDeleteFiles => 'Brisanje datotek ni uspelo';

  @override
  String get deleteFiles => 'Izbriši datoteke';

  @override
  String get director => 'DIREKTOR';

  @override
  String get starring => 'V GLAVNIH VLOGAH';

  @override
  String get directors => 'REŽISERJI';

  @override
  String get writer => 'SCENARIST';

  @override
  String get writers => 'SCENARISTI';

  @override
  String get episodeDirector => 'Režiser epizode';

  @override
  String episodeDirectorWithRole(String role) {
    return '$role (režiser epizode)';
  }

  @override
  String get episodeWriter => 'Scenarist epizode';

  @override
  String episodeWriterWithRole(String role) {
    return '$role (scenarist epizode)';
  }

  @override
  String get guestStar => 'Gostujoča zvezda';

  @override
  String guestStarWithRole(String role) {
    return '$role (gostujoča zvezda)';
  }

  @override
  String get studio => 'GARSONJERA';

  @override
  String studioMoreCount(int count) {
    return '+$count več';
  }

  @override
  String totalEpisodes(int count) {
    return '$count epizod';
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
    return 'Poglavje $number';
  }

  @override
  String trackCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count skladb',
      few: '$count skladbe',
      two: '$count skladbi',
      one: '1 skladba',
    );
    return '$_temp0';
  }

  @override
  String chapterCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count poglavij',
      few: '$count poglavja',
      two: '$count poglavji',
      one: '1 poglavje',
    );
    return '$_temp0';
  }

  @override
  String born(String date) {
    return 'Rojstvo $date';
  }

  @override
  String died(String date) {
    return 'Smrt $date';
  }

  @override
  String age(int age) {
    return 'Starost $age';
  }

  @override
  String get showLess => 'Pokaži manj';

  @override
  String get readMore => 'Preberi več';

  @override
  String get shuffle => 'Naključno';

  @override
  String get shuffleAll => 'Premešaj vse';

  @override
  String get shuffleAllMusic => 'Naključno predvajaj vso glasbo';

  @override
  String get carSignInPrompt => 'Prijavite se v Moonfin na telefonu';

  @override
  String get carServerUnreachable => 'Strežnik ni dosegljiv';

  @override
  String get carListenNow => 'Poslušaj zdaj';

  @override
  String get carRecentlyPlayed => 'Nedavno predvajano';

  @override
  String get carInstantMix => 'Takojšnji miks';

  @override
  String downloadsCount(int count) {
    return '$count prenosov';
  }

  @override
  String get perfectMatch => 'Popolno ujemanje';

  @override
  String get aiTranslated => 'Prevedeno z umetno inteligenco';

  @override
  String get machineTranslated => 'Strojni prevod';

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
    return 'Dejanje oddaljenih podnapisov ($action) za tega uporabnika zahteva dovoljenje Jellyfin za upravljanje podnapisov.';
  }

  @override
  String remoteSubtitleNotFoundError(String action) {
    return 'Tega elementa ni bilo mogoče najti na strežniku za dejanje oddaljenih podnapisov ($action).';
  }

  @override
  String remoteSubtitleDetailError(String action, String detail) {
    return 'Dejanje oddaljenih podnapisov ($action) ni uspelo: $detail';
  }

  @override
  String remoteSubtitleHttpError(String action, int status) {
    return 'Dejanje oddaljenih podnapisov ($action) ni uspelo (HTTP $status).';
  }

  @override
  String remoteSubtitleGenericError(String action) {
    return 'Dejanja $action za oddaljene podnapise ni bilo mogoče izvesti.';
  }

  @override
  String deleteSeriesFiles(String name) {
    return 'vse prenesene epizode za »$name«';
  }

  @override
  String get deleteSeasonFiles => 'vse prenesene epizode v tej sezoni';

  @override
  String get stillWatching => 'Še gledate?';

  @override
  String get unableToLoadTrailerStream =>
      'Ni mogoče naložiti toka napovednika.';

  @override
  String get trailerTimedOut =>
      'Časovna omejitev napovednika med nalaganjem je potekla.';

  @override
  String get playbackFailedForTrailer =>
      'Predvajanje tega napovednika ni uspelo.';

  @override
  String photoCountOf(int current, int total) {
    return '$current / $total';
  }

  @override
  String get castingUnavailableOffline =>
      'Predvajanje med predvajanjem brez povezave ni na voljo.';

  @override
  String castActionFailed(String label, String error) {
    return 'Dejanje $label ni uspelo: $error';
  }

  @override
  String failedToSetCastVolume(String error) {
    return 'Glasnosti predvajanja na napravi ni bilo mogoče nastaviti: $error';
  }

  @override
  String castControlsTitle(String label) {
    return 'Upravljanje $label';
  }

  @override
  String get deviceVolume => 'Glasnost naprave';

  @override
  String get unavailable => 'Ni na voljo';

  @override
  String get pause => 'Premor';

  @override
  String get syncPosition => 'Položaj sinhronizacije';

  @override
  String stopCast(String label) {
    return 'Ustavi $label';
  }

  @override
  String get playerQueue => 'Čakalna vrsta predvajanja';

  @override
  String get playerPreviousQueueItem => 'Prejšnji element v vrsti';

  @override
  String get playerNextQueueItem => 'Naslednji element v vrsti';

  @override
  String get queueIsEmpty => 'Čakalna vrsta je prazna';

  @override
  String trackNumber(int number) {
    return 'Skladba $number';
  }

  @override
  String get remotePlayback => 'Oddaljeno predvajanje';

  @override
  String get castingToGoogleCast => 'Predvajanje v Google Cast';

  @override
  String get castingViaAirPlay => 'Predvajanje prek AirPlay';

  @override
  String get castingViaDlna => 'Predvajanje prek DLNA';

  @override
  String secondsCount(int seconds) {
    return '$seconds sekund';
  }

  @override
  String get longPressToUnlock => 'Dolgo pritisnite za odklepanje';

  @override
  String get off => 'Izklopljeno';

  @override
  String streamTypeFallback(String streamType, int number) {
    return '$streamType $number';
  }

  @override
  String get auto => 'Avto';

  @override
  String bitrateValueMbps(int mbps) {
    return '$mbps Mb/s';
  }

  @override
  String bitrateValueKbps(int kbps) {
    return '$kbps kbps';
  }

  @override
  String get audioDelay => 'Zakasnitev zvoka';

  @override
  String delayMinusMs(int value) {
    return '-$value ms';
  }

  @override
  String delayPlusMs(int value) {
    return '+$value ms';
  }

  @override
  String get subtitleDelay => 'Zakasnitev podnapisov';

  @override
  String get reset => 'Ponastavi';

  @override
  String get unknown => 'Neznano';

  @override
  String get unknownSize => 'Neznana velikost';

  @override
  String get unknownCodec => 'Neznan kodek';

  @override
  String get playbackInformation => 'Informacije o predvajanju';

  @override
  String get showMpvStats => 'Prikaži statistiko mpv (Shift+I)';

  @override
  String get hideMpvStats => 'Skrij statistiko mpv (Shift+I)';

  @override
  String get showPlaybackStats => 'Prikaži statistiko predvajanja';

  @override
  String get hidePlaybackStats => 'Skrij statistiko predvajanja';

  @override
  String get playbackStatsNetworkActivity => 'Dejavnost omrežja';

  @override
  String get playbackStatsBufferHealth => 'Stanje medpomnilnika';

  @override
  String get playbackStatsBufferMemory => 'Poraba medpomnilnika';

  @override
  String get playbackStatsRebuffers => 'Ponovna medpomnjenja';

  @override
  String get keyboardShortcutsTitle => 'Bližnjice na tipkovnici';

  @override
  String get keyboardShortcutsSubtitle =>
      'Tipke za aplikacijo, videopredvajalnik in bralnik';

  @override
  String get keyboardShortcutsPlayerHint =>
      'Med predvajanjem videa pritisnite ? ali F1, da si ta seznam ogledate, ne da bi zapustili predvajalnik.';

  @override
  String get keyboardShortcutsSectionApp => 'Povsod';

  @override
  String get keyboardShortcutsSectionAppScope => 'Na katerem koli zaslonu';

  @override
  String get keyboardShortcutsSectionPlayer => 'Videopredvajalnik';

  @override
  String get keyboardShortcutsSectionPlayerScope =>
      'Ko je video odprt, se predvaja ali je začasno ustavljen';

  @override
  String get keyboardShortcutsSectionReader => 'Bralnik knjig in stripov';

  @override
  String get keyboardShortcutsSectionReaderScope =>
      'Med branjem knjige ali stripa';

  @override
  String get keyNameArrowKeys => 'Puščične tipke';

  @override
  String get keyNameSpace => 'Preslednica';

  @override
  String get keyNameEnter => 'Enter';

  @override
  String get keyNameEsc => 'Esc';

  @override
  String get keyNameBackspace => 'vračalka';

  @override
  String get keyNameDelete => 'Izbriši';

  @override
  String get keyNamePageUp => 'Page Up';

  @override
  String get keyNamePageDown => 'Page Down';

  @override
  String get keyNameHome => 'Domov';

  @override
  String get keyNameEnd => 'Konec';

  @override
  String get keyNameShift => 'Shift';

  @override
  String get keyNameCtrl => 'Ctrl';

  @override
  String get keyNameAlt => 'Alt';

  @override
  String get keyNameScrollWheel => 'Kolesce miške';

  @override
  String get shortcutMoveFocus => 'Premikanje med elementi';

  @override
  String get shortcutActivate => 'Odpiranje izbranega elementa';

  @override
  String get shortcutGoBack => 'Nazaj';

  @override
  String get shortcutToggleFullscreen =>
      'Vklop ali izklop celozaslonskega načina';

  @override
  String get shortcutQuit => 'Izhod iz aplikacije Moonfin';

  @override
  String get shortcutPlayPause => 'Predvajanje ali premor';

  @override
  String get shortcutShowControlsOrPlayPause =>
      'Prikaz kontrolnikov ali predvajanje/premor, če so prikazani';

  @override
  String get shortcutSeekBack => 'Previjanje nazaj (pridržite za večje skoke)';

  @override
  String get shortcutSeekForward =>
      'Previjanje naprej (pridržite za večje skoke)';

  @override
  String get shortcutVolumeUp => 'Povečanje glasnosti';

  @override
  String get shortcutVolumeDown => 'Zmanjšanje glasnosti';

  @override
  String get shortcutMute => 'Utišanje ali vklop zvoka';

  @override
  String get shortcutToggleSubtitles => 'Vklop ali izklop podnapisov';

  @override
  String get shortcutSlower => 'Upočasnitev';

  @override
  String get shortcutFaster => 'Pospešitev';

  @override
  String get shortcutPlaybackInfo => 'Prikaz podatkov o predvajanju';

  @override
  String get shortcutMpvStats => 'Vklop ali izklop statistike mpv';

  @override
  String get shortcutRecropBlackBars => 'Ponovno obrezovanje črnih robov';

  @override
  String get shortcutLeaveFullscreenOrStop =>
      'Izhod iz celozaslonskega načina oziroma ustavitev, če ni vklopljen';

  @override
  String get shortcutHideControls => 'Skrivanje kontrolnikov';

  @override
  String get shortcutStopPlayback => 'Ustavitev predvajanja';

  @override
  String get shortcutNextItem => 'Naslednji element';

  @override
  String get shortcutPreviousItem => 'Prejšnji element';

  @override
  String get shortcutSkipSegment =>
      'Preskok uvoda ali odjavne špice, ko je na voljo';

  @override
  String get shortcutShowShortcuts => 'Prikaz tega seznama';

  @override
  String get shortcutNextPage => 'Naslednja stran';

  @override
  String get shortcutPreviousPage => 'Prejšnja stran';

  @override
  String get shortcutScrollPage => 'Pomikanje po strani (e-knjige)';

  @override
  String get shortcutFirstPage => 'Prva stran ali začetek poglavja';

  @override
  String get shortcutLastPage => 'Zadnja stran ali konec poglavja';

  @override
  String get shortcutZoom => 'Povečava ali pomanjšava (stripi)';

  @override
  String get shortcutResetZoom => 'Ponastavitev povečave (stripi)';

  @override
  String get playback => 'Predvajanje';

  @override
  String get playMethod => 'Igralna metoda';

  @override
  String get directPlay => 'Neposredno predvajanje';

  @override
  String get directStream => 'Neposredni tok';

  @override
  String get transcoding => 'Prekodiranje';

  @override
  String get transcodeReasons => 'Razlogi za prekodiranje';

  @override
  String get player => 'Predvajalnik';

  @override
  String get container => 'Posoda';

  @override
  String get bitrate => 'Bitna hitrost';

  @override
  String get video => 'Video';

  @override
  String get resolution => 'Resolucija';

  @override
  String get hdr => 'HDR';

  @override
  String get videoRenderer => 'Izrisovalnik videa';

  @override
  String get videoRendererDescription =>
      'Izvorno okno zagotavlja najbolj gladko gibanje in na zaslon pošilja nespremenjen signal HDR. Če video ne deluje pravilno, poskusite drugo možnost.';

  @override
  String get videoRendererNativeWindow => 'Izvorno okno (priporočeno)';

  @override
  String get videoRendererNativeHdrOnly => 'Izvorno okno samo za HDR';

  @override
  String get videoRendererInApp => 'V aplikaciji (starejši način)';

  @override
  String get track => 'Skladba';

  @override
  String get channels => 'Kanali';

  @override
  String get format => 'Oblika';

  @override
  String get external => 'Zunanji';

  @override
  String get embedded => 'Vdelano';

  @override
  String castSessionError(String protocol) {
    return 'Napaka seje $protocol';
  }

  @override
  String failedToLoadBookDetails(String error) {
    return 'Podrobnosti knjige ni bilo mogoče naložiti: $error';
  }

  @override
  String get epubUnavailableOnPlatform =>
      'Upodabljanje EPUB v aplikaciji še ni na voljo na tej platformi.';

  @override
  String get bookReadingUnavailableTitle =>
      'Knjig ni mogoče brati na napravi Apple TV';

  @override
  String get bookReadingUnavailableMessage =>
      'Za branje odprite vsebino v aplikaciji Moonfin na telefonu, tablici ali računalniku. Zvočne knjige se tukaj še naprej predvajajo.';

  @override
  String formatCannotRenderInApp(String extension) {
    return 'Te oblike (.$extension) še ni mogoče prikazati v aplikaciji.';
  }

  @override
  String get embeddedRenderingUnavailable =>
      'Vdelano upodabljanje dokumentov na tej platformi ni na voljo.';

  @override
  String get couldNotOpenExternalViewer =>
      'Zunanjega pregledovalnika ni bilo mogoče odpreti.';

  @override
  String failedToOpenInAppReader(String error) {
    return 'Bralnika v aplikaciji ni bilo mogoče odpreti: $error';
  }

  @override
  String bookmarkAlreadySaved(String label) {
    return 'Zaznamek je na mestu $label že shranjen.';
  }

  @override
  String bookmarkAdded(String label) {
    return 'Zaznamek dodan: $label';
  }

  @override
  String get noBookmarksYet =>
      'Zaznamkov še ni.\nMed branjem tapnite ikono zaznamka, da shranite svoj položaj.';

  @override
  String get noTableOfContentsAvailable => 'Kazalo ni na voljo';

  @override
  String pageLabel(int number) {
    return 'Stran $number';
  }

  @override
  String get position => 'Položaj';

  @override
  String get bookReader => 'Bralec knjig';

  @override
  String formatExtension(String extension) {
    return 'Oblika: .$extension';
  }

  @override
  String percentRead(String percent) {
    return '$percent % prebrano';
  }

  @override
  String get updating => 'Posodabljanje ...';

  @override
  String get markUnread => 'Označi neprebrano';

  @override
  String get markAsRead => 'Označi kot prebrano';

  @override
  String get reloadReader => 'Ponovno naloži bralnik';

  @override
  String get noPagesFound => 'Ni najdenih strani.';

  @override
  String get failedToDecodePageImage => 'Dekodiranje slike strani ni uspelo.';

  @override
  String resetZoom(String zoom) {
    return 'Ponastavi povečavo (${zoom}x)';
  }

  @override
  String get singlePage => 'Ena stran';

  @override
  String get twoPageSpread => 'Dvostranski razpon';

  @override
  String get addBookmark => 'Dodaj zaznamek';

  @override
  String get bookmarksEllipsis => 'Zaznamki ...';

  @override
  String get markedAsRead => 'Označeno kot prebrano';

  @override
  String get markedAsUnread => 'Označeno kot neprebrano';

  @override
  String failedToUpdateReadState(String error) {
    return 'Stanja branja ni bilo mogoče posodobiti: $error';
  }

  @override
  String get themeSystem => 'Tema: Sistem';

  @override
  String get themeLight => 'Tema: Svetloba';

  @override
  String get themeDark => 'Tema: temno';

  @override
  String get themeSepia => 'Tema: Sepia';

  @override
  String get invertColorsFixedLayout => 'Obrni barve (fiksna postavitev)';

  @override
  String get invertColorsPdf => 'Obrni barve (PDF)';

  @override
  String get preparingInAppReader => 'Priprava bralnika v aplikaciji ...';

  @override
  String get pdfDataNotAvailable => 'Podatki PDF niso na voljo.';

  @override
  String get readerFallbackModeActive => 'Nadomestni način bralnika je aktiven';

  @override
  String platformCannotHostDocumentEngine(String extension) {
    return 'Ta platforma ne podpira vgrajenega pogona za dokumente za datoteke $extension.';
  }

  @override
  String get reloadReaderPlatformHint =>
      'Uporabite Reload Reader po preklopu na podprto ciljno platformo (Android, iOS, macOS).';

  @override
  String get openExternally => 'Odprto navzven';

  @override
  String get noEpubChaptersFound => 'Ni poglavij EPUB.';

  @override
  String get readerNotReady => 'Bralec ni pripravljen.';

  @override
  String get seriesRecordings => 'Posnetki serije';

  @override
  String get now => 'zdaj';

  @override
  String get sports => 'Šport';

  @override
  String get news => 'Novice';

  @override
  String get kids => 'Otroci';

  @override
  String get premiere => 'Premiera';

  @override
  String get guideRepeatBadge => 'ponovi';

  @override
  String get guideTimeline => 'Vodnik Časovnica';

  @override
  String failedToLoadGuide(String error) {
    return 'Sporeda ni bilo mogoče naložiti: $error';
  }

  @override
  String get noChannelsFound => 'Ni kanalov';

  @override
  String get noProgramData => 'Ni podatkov o programu';

  @override
  String get liveBadge => 'V ŽIVO';

  @override
  String get liveTvJumpToLive => 'Skoči v živo';

  @override
  String guideNextProgram(String time, String title) {
    return 'Sledi: $time  $title';
  }

  @override
  String guideMinutesLeft(int minutes) {
    return 'še $minutes min';
  }

  @override
  String guideHoursLeft(int hours) {
    return 'še $hours h';
  }

  @override
  String guideHoursMinutesLeft(int hours, int minutes) {
    return 'še $hours h $minutes min';
  }

  @override
  String get movie => 'Film';

  @override
  String get removedFromFavoriteChannels =>
      'Odstranjeno iz priljubljenih kanalov';

  @override
  String get addedToFavoriteChannels => 'Dodano med priljubljene kanale';

  @override
  String get failedToUpdateFavoriteChannel =>
      'Priljubljenega kanala ni bilo mogoče posodobiti';

  @override
  String get unfavoriteChannel => 'Nepriljubljeni kanal';

  @override
  String get favoriteChannel => 'Najljubši kanal';

  @override
  String get record => 'Snemaj';

  @override
  String nextSeriesRecording(String dateTime) {
    return 'Naslednje snemanje serije: $dateTime';
  }

  @override
  String get noUpcomingSeriesRecording =>
      'Snemanje serije je načrtovano, vendar v programskem vodniku ni prihajajočih epizod';

  @override
  String get seriesRecordingSkipsShowing =>
      'Snemanje serije bo preskočilo to predvajanje';

  @override
  String get seriesRecordingEpisodesQuestion =>
      'Katere epizode naj se posnamejo?';

  @override
  String get seriesRecordingAllEpisodes => 'Vse epizode';

  @override
  String get seriesRecordingAllEpisodesDescription =>
      'Vsako predvajanje, vključno s ponovitvami';

  @override
  String get seriesRecordingNotRecordedEpisodes =>
      'Epizode, ki še niso posnete';

  @override
  String get seriesRecordingNotRecordedEpisodesDescription =>
      'Preskoči epizode, ki so že v vaši knjižnici, in vsako epizodo posname le enkrat';

  @override
  String get seriesRecordingNewEpisodesOnly => 'Samo nove epizode';

  @override
  String get seriesRecordingNewEpisodesOnlyDescription =>
      'Samo prva predvajanja, brez ponovitev';

  @override
  String get seriesRecordingSettings => 'Nastavitve snemanja serije';

  @override
  String get seriesRecordingUpdated => 'Snemanje serije posodobljeno';

  @override
  String get failedToUpdateSeriesRecording =>
      'Snemanja serije ni mogoče posodobiti';

  @override
  String get recordCurrentEpisode => 'Snemaj to epizodo';

  @override
  String get recordCurrentProgram => 'Snemaj to oddajo';

  @override
  String get cancelCurrentRecording => 'Prekliči to snemanje';

  @override
  String get cancelRecordingAction => 'Prekliči snemanje';

  @override
  String get programSetToRecord => 'Snemanje oddaje je načrtovano';

  @override
  String get recordingCancelled => 'Snemanje preklicano';

  @override
  String get unableToCreateRecording => 'Posnetka ni mogoče ustvariti';

  @override
  String get recordSeries => 'Snemaj serijo';

  @override
  String get seriesSetToRecord => 'Snemanje serije nastavljeno';

  @override
  String get seriesRecordingCancelled => 'Snemanje serije preklicano';

  @override
  String get unableToCreateSeriesRecording =>
      'Snemanja serije ni mogoče ustvariti';

  @override
  String get watch => 'Glej';

  @override
  String get watchChannelLive => 'Glej kanal v živo';

  @override
  String get liveTvWatchFromStart => 'Glej od začetka';

  @override
  String get liveTvRecordingFromStartPrompt =>
      'Ta oddaja se snema, zato jo lahko gledate od začetka.';

  @override
  String get close => 'Zapri';

  @override
  String failedToPlayChannel(String name) {
    return 'Predvajanje $name ni uspelo';
  }

  @override
  String get playbackStreamLost =>
      'Predvajanje se je ustavilo in ga ni bilo mogoče obnoviti.';

  @override
  String get playbackVideoUnsupported =>
      'Ta naprava ne more predvajati formata tega videa. Poskusite z zunanjim predvajalnikom.';

  @override
  String liveReconnecting(int attempt, int total) {
    return 'Ponovno povezovanje … ($attempt od $total)';
  }

  @override
  String playerMatchingDisplayRate(String fps) {
    return 'Prilagajanje zaslona na $fps fps…';
  }

  @override
  String get playerLoadingStream => 'Nalaganje toka ...';

  @override
  String get playerStoppingPrevious => 'Ustavljanje prejšnjega predvajanja ...';

  @override
  String get playerRestoringPosition => 'Obnavljanje položaja ...';

  @override
  String get failedToLoadRecordings => 'Nalaganje posnetkov ni uspelo';

  @override
  String get scheduledInNext24Hours => 'Načrtovano v naslednjih 24 urah';

  @override
  String get recentRecordings => 'Nedavni posnetki';

  @override
  String get tvSeries => 'TV serija';

  @override
  String get failedToLoadSchedule => 'Razporeda ni bilo mogoče naložiti';

  @override
  String get noScheduledRecordings => 'Ni predvidenih snemanj';

  @override
  String get cancelRecording => 'Preklic snemanja?';

  @override
  String cancelScheduledRecordingOf(String name) {
    return 'Ali želite preklicati načrtovano snemanje »$name«?';
  }

  @override
  String get no => 'Ne';

  @override
  String get yesCancel => 'Da, Prekliči';

  @override
  String get failedToCancelRecording => 'Snemanja ni bilo mogoče preklicati';

  @override
  String get failedToLoadSeriesRecordings =>
      'Posnetkov serije ni bilo mogoče naložiti';

  @override
  String get noSeriesRecordings => 'Ni posnetkov serije';

  @override
  String get cancelSeriesRecording => 'Prekliči snemanje serije';

  @override
  String get cancelSeriesRecordingQuestion =>
      'Želite preklicati snemanje serije?';

  @override
  String stopRecordingName(String name) {
    return 'Ali želite ustaviti snemanje »$name«?';
  }

  @override
  String get failedToCancelSeriesRecording =>
      'Snemanja serije ni bilo mogoče preklicati';

  @override
  String get searchThisLibrary => 'Išči v tej knjižnici ...';

  @override
  String get searchEllipsis => 'Iskanje ...';

  @override
  String noResultsForQuery(String query) {
    return 'Ni rezultatov za »$query«';
  }

  @override
  String searchFailedError(String error) {
    return 'Iskanje ni uspelo: $error';
  }

  @override
  String searchStillSearching(String sources) {
    return 'Iskanje še poteka: $sources';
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
  String get savedMedia => 'Shranjeni mediji';

  @override
  String get tvShows => 'TV oddaje';

  @override
  String get music => 'Glasba';

  @override
  String get musicAlbums => 'Glasbeni albumi';

  @override
  String get noMediaInFilter => 'V tem filtru ni medijev';

  @override
  String get noDownloadedMediaYet => 'Prenesenih medijev še ni';

  @override
  String get browseLibrary => 'Brskanje po knjižnici';

  @override
  String get deleteDownload => 'Izbriši prenos';

  @override
  String removeItemAndFiles(String name) {
    return 'Ali želite odstraniti »$name« in pripadajoče datoteke?';
  }

  @override
  String tracksCount(int count) {
    return '$count skladb';
  }

  @override
  String get album => 'Album';

  @override
  String get playAlbum => 'Predvajaj album';

  @override
  String failedToLoadAlbum(String error) {
    return 'Albuma ni bilo mogoče naložiti: $error';
  }

  @override
  String noDownloadedTracksForAlbum(String name) {
    return 'Za album $name ni najdenih prenesenih skladb.';
  }

  @override
  String get season => 'Sezona';

  @override
  String get errorLoadingEpisodes => 'Napaka pri nalaganju epizod';

  @override
  String get noDownloadedEpisodes => 'Ni prenesenih epizod';

  @override
  String get deleteEpisode => 'Izbriši epizodo';

  @override
  String removeName(String name) {
    return 'Ali želite odstraniti »$name«?';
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
    return 'Epizoda $first-$last';
  }

  @override
  String get seriesNotFound => 'Serije ni mogoče najti';

  @override
  String get errorLoadingSeries => 'Napaka pri nalaganju serije';

  @override
  String get downloadedEpisodes => 'Prenesene epizode';

  @override
  String seasonNumber(int number) {
    return 'Sezona $number';
  }

  @override
  String seasonChip(int number) {
    return 'S$number';
  }

  @override
  String get specials => 'Posebne ponudbe';

  @override
  String get deleteSeason => 'Izbriši sezono';

  @override
  String deleteAllEpisodesInSeason(String season) {
    return 'Ali želite izbrisati vse prenesene epizode v $season?';
  }

  @override
  String episodeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count epizod',
      few: '$count epizode',
      two: '$count epizodi',
      one: '1 epizoda',
    );
    return '$_temp0';
  }

  @override
  String get storageManagement => 'Upravljanje shranjevanja';

  @override
  String get storageBreakdown => 'Razčlenitev shranjevanja';

  @override
  String get downloadedItems => 'Preneseni predmeti';

  @override
  String get activeDownloads => 'Aktivni prenosi';

  @override
  String savedMediaCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementov',
      few: '$count elementi',
      two: '$count elementa',
      one: '$count element',
    );
    return '$_temp0';
  }

  @override
  String savedMediaOfLimit(String used, String limit) {
    return '$used od $limit';
  }

  @override
  String get savedMediaSelectItems => 'Izberi elemente';

  @override
  String get savedMediaNoDownloads => 'Še nič ni shranjeno';

  @override
  String get savedMediaNoDownloadsDetail =>
      'Prenosi, ki jih začnete, se prikažejo tukaj in jih lahko predvajate brez povezave.';

  @override
  String get savedMediaNoActiveDownloads => 'Trenutno se nič ne prenaša';

  @override
  String get savedMediaNoResults => 'Noben prenos ne ustreza temu iskanju';

  @override
  String get savedMediaPlayFromStart => 'Predvajaj od začetka';

  @override
  String get savedMediaGoToDetails => 'Odpri podrobnosti';

  @override
  String get savedMediaDeleteDownload => 'Izbriši prenos';

  @override
  String savedMediaDeleteSeason(String season) {
    return 'Izbriši: $season';
  }

  @override
  String savedMediaDeleteEpisodes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Izbriši $count epizod',
      few: 'Izbriši $count epizode',
      two: 'Izbriši $count epizodi',
      one: 'Izbriši $count epizodo',
    );
    return '$_temp0';
  }

  @override
  String get savedMediaOpenShow => 'Odpri serijo';

  @override
  String get savedMediaPlayNextUnwatched =>
      'Predvajaj naslednjo neogledano epizodo';

  @override
  String get savedMediaRead => 'Preberi';

  @override
  String get savedMediaCancelDownload => 'Prekliči prenos';

  @override
  String get sortBySize => 'Velikost';

  @override
  String get sortByName => 'Ime';

  @override
  String get sortByDateAdded => 'Datum dodajanja';

  @override
  String get storageLimit => 'Omejitev shranjevanja';

  @override
  String get noLimit => 'Brez omejitev';

  @override
  String get deleteAllDownloads => 'Izbriši vse prenose';

  @override
  String get deleteAllDownloadsWarning =>
      'S tem boste odstranili vse prenesene medijske datoteke in tega ni mogoče razveljaviti.';

  @override
  String get deleteAll => 'Izbriši vse';

  @override
  String get deleteSelected => 'Izbriši izbrano';

  @override
  String deleteSelectedCount(int count) {
    return 'Ali želite izbrisati $count prenesenih elementov?';
  }

  @override
  String get musicAndAudiobooks => 'Glasba in zvočne knjige';

  @override
  String get images => 'Slike';

  @override
  String get database => 'Baza podatkov';

  @override
  String ofStorageLimit(String limit) {
    return 'od omejitve $limit';
  }

  @override
  String get settings => 'nastavitve';

  @override
  String get settingsSearchHint => 'Išči po nastavitvah';

  @override
  String get authentication => 'Preverjanje pristnosti';

  @override
  String get autoLoginServerManagement =>
      'Samodejna prijava, upravljanje strežnika';

  @override
  String get pinCode => 'koda PIN';

  @override
  String get setUpPinCodeProtection => 'Nastavite zaščito s PIN kodo';

  @override
  String get parentalControls => 'Starševski nadzor';

  @override
  String get contentRatingRestrictions => 'Omejitve ocenjevanja vsebine';

  @override
  String get bitRateResolutionBehavior =>
      'Bitna hitrost, ločljivost, obnašanje';

  @override
  String get languageSizeAppearance => 'Jezik, velikost, videz';

  @override
  String get qualityStorage => 'Kakovost, skladiščenje';

  @override
  String get mediaRequestIntegration => 'Integracija medijske zahteve';

  @override
  String get switchServer => 'Zamenjaj strežnik';

  @override
  String get signOut => 'Odjava';

  @override
  String get versionLicenses => 'Različica, licence';

  @override
  String get account => 'Račun';

  @override
  String get signInAndSecurity => 'Prijava in varnost';

  @override
  String get administration => 'Administracija';

  @override
  String get serverSettingsUsersLibraries =>
      'Nastavitve strežnika, uporabniki, knjižnice';

  @override
  String get customization => 'Prilagajanje';

  @override
  String get themeAndLayout => 'Tema in postavitev';

  @override
  String get videoAndSubtitles => 'Video in podnapisi';

  @override
  String get pluginAndRequests => 'Vtičnik in zahteve';

  @override
  String get customizeAccountPlaybackInterface =>
      'Prilagodite račun, predvajanje in vedenje vmesnika';

  @override
  String optionsCount(int count) {
    return '$count možnosti';
  }

  @override
  String get themeAndAppearance => 'Tema in videz';

  @override
  String get focusBorderColor => 'Barva obrobe fokusa';

  @override
  String get focusColorThemeDefault => 'Privzeto po temi';

  @override
  String get watchedIndicators => 'Gledani kazalniki';

  @override
  String get showPosterLabels => 'Oznake na plakatih';

  @override
  String get showPosterLabelsSubtitle =>
      'Prikaži oznake na plakatih, na primer 4K ali HDR.';

  @override
  String get always => 'Vedno';

  @override
  String get mixedRowsOnly => 'Samo mešane vrstice';

  @override
  String get hideUnwatched => 'Skrij neogledano';

  @override
  String get episodesOnly => 'Samo epizode';

  @override
  String get never => 'Nikoli';

  @override
  String get focusExpansionAnimation => 'Animacija za razširitev fokusa';

  @override
  String get desktopUiScale => 'Lestvica uporabniškega vmesnika namizja';

  @override
  String get scaleFocusedCards =>
      'Prilagodite fokusirane ali lebdeče kartice in ploščice';

  @override
  String get seriesThumbnails => 'Sličice serije';

  @override
  String get seriesThumbnailsDescription =>
      'Samo epizode: uporabite sliko serije, ki se ujema z vsako vrsto slike vrstice';

  @override
  String get homeRowInfoOverlay => 'Prekrivanje informacij domače vrstice';

  @override
  String get showTitleMetadataOnHomeRows =>
      'Pokaži naslov in metapodatke med brskanjem po domačih vrsticah';

  @override
  String get clockDisplay => 'Zaslon ure';

  @override
  String get inMenus => 'V menijih';

  @override
  String get inVideo => 'V videu';

  @override
  String get seasonalEffects => 'Sezonski učinki';

  @override
  String get seasonalEffectsDescription =>
      'Vizualni učinki in sezonski okraski';

  @override
  String get loadingAnimation => 'Animacija nalaganja';

  @override
  String get loadingAnimationDescription =>
      'Prilagodite animacije nalaganja v celotni aplikaciji Moonfin';

  @override
  String get loadingAnimationConfiguration => 'Nastavitve animacije nalaganja';

  @override
  String get loadingAnimationImage => 'Slika';

  @override
  String get loadingAnimationImageMoonfinLogo => 'Logotip Moonfin';

  @override
  String get loadingAnimationImageSpinner => 'Vrtavka';

  @override
  String get loadingAnimationImageRunner => 'Tekač';

  @override
  String get loadingAnimationImageMoonPhases => 'Lunine mene';

  @override
  String get loadingAnimationImageMoonfinPhases => 'Faze Moonfin';

  @override
  String get loadingAnimationImageNeonfinPhases => 'Faze Neonfin';

  @override
  String get loadingAnimationSize => 'Velikost animacije';

  @override
  String get loadingAnimationSizeThumbnail => 'Sličica';

  @override
  String get loadingAnimationSizeSmall => 'majhna';

  @override
  String get loadingAnimationSizeMedium => 'Srednje';

  @override
  String get loadingAnimationSizeLarge => 'Velik';

  @override
  String get loadingAnimationPosition => 'Položaj animacije';

  @override
  String get loadingAnimationPositionTopLeft => 'Zgoraj levo';

  @override
  String get loadingAnimationPositionTopCenter => 'Zgoraj na sredini';

  @override
  String get loadingAnimationPositionTopRight => 'Zgoraj desno';

  @override
  String get loadingAnimationPositionMiddleLeft => 'Sredina levo';

  @override
  String get loadingAnimationPositionMiddle => 'Sredina';

  @override
  String get loadingAnimationPositionMiddleRight => 'Sredina desno';

  @override
  String get loadingAnimationPositionBottomLeft => 'Spodaj levo';

  @override
  String get loadingAnimationPositionBottomCenter => 'Spodaj na sredini';

  @override
  String get loadingAnimationPositionBottomRight => 'Spodaj desno';

  @override
  String get loadingAnimationPositionBouncing => 'Odbijajoča se';

  @override
  String get loadingAnimationSpeed => 'Hitrost animacije';

  @override
  String get loadingAnimationSpeedSlow => 'Počasno';

  @override
  String get loadingAnimationSpeedModerate => 'Zmerno';

  @override
  String get loadingAnimationSpeedFast => 'Hitro';

  @override
  String get loadingAnimationSpeedUltra => 'Ultra hitro';

  @override
  String get showLoadingAnimationText => 'Prikaži besedilo';

  @override
  String get loadingAnimationPreview => 'Predogled';

  @override
  String get snow => 'sneg';

  @override
  String get fireworks => 'Ognjemet';

  @override
  String get confetti => 'Konfeti';

  @override
  String get fallingLeaves => 'Padajoče listje';

  @override
  String get seasonalChristmas => 'Božič';

  @override
  String get seasonalPetals => 'Spomladanski cvetni lističi';

  @override
  String get seasonalFireflies => 'Kresničke';

  @override
  String get seasonalHalloween => 'Noč čarovnic';

  @override
  String get seasonalDensity => 'Gostota';

  @override
  String get seasonalDensityLight => 'Rahlo';

  @override
  String get seasonalDensityNormal => 'normalno';

  @override
  String get seasonalDensityHeavy => 'Gosto';

  @override
  String get seasonalFollower => 'Sledilnik izbire';

  @override
  String get seasonalFollowerDescription =>
      'Praznični okrasek, na primer planšeta za noč čarovnic, sledi vaši izbiri na zaslonu Domov';

  @override
  String get seasonalFollowerPointerDescription =>
      'Praznični motiv, na primer planšeta za noč čarovnic, nadomesti kazalec miške v razdelku „Domov“';

  @override
  String get seasonalRow => 'Sezonska vrstica';

  @override
  String get seasonalRowDescription =>
      'Prikaže vrstico prazničnih filmov iz vaše knjižnice ter predloge iz storitve Seerr, ko so na voljo.';

  @override
  String get seasonalRowSubtitle => 'Sezonsko';

  @override
  String get seasonalRowCountry => 'Država';

  @override
  String get seasonalRowCountryAuto => 'Samodejni';

  @override
  String get countryUnitedStates => 'Združene države';

  @override
  String get countryCanada => 'Kanada';

  @override
  String get seasonalRowCountryOther => 'drugo';

  @override
  String get seasonalRowHolidays => 'Prazniki';

  @override
  String get seasonalRowHolidaysHint =>
      'Odznačite praznik, da skrijete njegovo vrstico.';

  @override
  String get seasonalRowAllYear => 'Prikaži vse leto';

  @override
  String get seasonalRowAllYearDescription =>
      'Prikaže praznično vrstico tudi zunaj prazničnih dni, vsak dan za drug označen praznik.';

  @override
  String get holidayNewYear => 'Novo leto';

  @override
  String get holidayValentines => 'Valentinovo';

  @override
  String get holidayEaster => 'Velika noč';

  @override
  String get holidayPride => 'Mesec ponosa';

  @override
  String get holidayHalloween => 'Noč čarovnic';

  @override
  String get holidayThanksgiving => 'Zahvalni dan';

  @override
  String get holidayChristmas => 'Božični filmi';

  @override
  String get holidayLunarNewYear => 'Lunarno novo leto';

  @override
  String get holidayDiwali => 'Divali';

  @override
  String get themeMusic => 'Tematska glasba';

  @override
  String get playThemeMusicOnDetailPages =>
      'Predvajajte tematsko glasbo na straneh s podrobnostmi';

  @override
  String get themeMusicVolume => 'Glasnost tematske glasbe';

  @override
  String percentValue(int value) {
    return '$value %';
  }

  @override
  String get themeMusicOnHomeRows => 'Tematska glasba na Home Rows';

  @override
  String get playWhenBrowsingHomeScreen =>
      'Igrajte med brskanjem po začetnem zaslonu';

  @override
  String get loopThemeMusic => 'Ponavljaj tematsko glasbo';

  @override
  String get loopThemeMusicSubtitle =>
      'Skladbo predvajaj v zanki namesto enkrat';

  @override
  String get detailsBackgroundBlur => 'Zameglitev ozadja podrobnosti';

  @override
  String get detailsBackgroundOpacity => 'Neprosojnost ozadja';

  @override
  String pixelValue(int value) {
    return '$value px';
  }

  @override
  String get browsingBackgroundBlur => 'Brskanje po zameglitvi ozadja';

  @override
  String get maxStreamingBitrate => 'Največja bitna hitrost pretakanja';

  @override
  String get maxResolution => 'Največja ločljivost';

  @override
  String get playerZoomMode => 'Način povečave predvajalnika';

  @override
  String get settingsScrollWheelAction => 'Kolesce miške';

  @override
  String get settingsScrollWheelActionDescription =>
      'Izberite, kaj se zgodi ob drsenju s kolescem miške nad videom med predvajanjem.';

  @override
  String get scrollWheelActionOff => 'Izklopljeno';

  @override
  String get scrollWheelActionSeek => 'Iskanje (naprej/nazaj)';

  @override
  String get scrollWheelActionVolume => 'Glasnost';

  @override
  String get playerTooltipVolume => 'Glasnost';

  @override
  String get fit => 'Fit';

  @override
  String get autoCrop => 'Samodejno obrezovanje';

  @override
  String get cropBlackBars => 'Obreži črne robove';

  @override
  String get settingsCropBlackBarsDescription =>
      'Po začetku predvajanja zazna vdelane črne robove, jih obreže in zapolni zaslon. Ponovno obrežite prek gumba za povečavo v predvajalniku.';

  @override
  String get cropBlackBarsRecropInterval => 'Interval ponovnega obrezovanja';

  @override
  String get cropBlackBarsOnce => 'Enkrat na začetku';

  @override
  String get cropBlackBarsEverySecond => 'Vsako sekundo';

  @override
  String get settingsCropBlackBarsIntervalDescription =>
      'Sledi spremembam razmerja stranic med predvajanjem.';

  @override
  String get playerRecroppingBlackBars => 'Ponovno obrezovanje črnih robov';

  @override
  String get playerBlackBarsCropped => 'Črni robovi so obrezani';

  @override
  String get playerNoBlackBarsFound => 'Črni robovi niso zaznani';

  @override
  String get playerBlackBarsNotDetected =>
      'Črnih robov ni bilo mogoče zaznati. Poskusite znova v svetlejšem prizoru';

  @override
  String get stretch => 'Raztegni';

  @override
  String get refreshRateSwitching => 'Preklop hitrosti osveževanja';

  @override
  String get disabled => 'Onemogočeno';

  @override
  String get manual => 'Ročno';

  @override
  String get autoDetect => 'Samodejno zaznavanje';

  @override
  String get scaleOnTv => 'Lestvica na TV';

  @override
  String get scaleOnDevice => 'Merilo na napravi';

  @override
  String get trickPlay => 'Igra trikov';

  @override
  String get showPreviewThumbnailsWhenSeeking =>
      'Pri iskanju prikaži predogled sličic';

  @override
  String get trickplayDisplayStyleSingle => 'Ena sličica';

  @override
  String get trickplayDisplayStyleStrip => 'Filmski trak';

  @override
  String get trickplayModeFull => 'Celoten zaslon';

  @override
  String get trickplaySettingsPreviewHint =>
      'Povlecite drsnik za predogled previjanja';

  @override
  String get trickplayPreviewScale => 'Velikost predogleda';

  @override
  String get trickplayVerticalOffset => 'Razdalja od vrstice napredka';

  @override
  String get trickplayFollowScrubPosition => 'Sledenje položaju previjanja';

  @override
  String get trickplayFollowScrubPositionSubtitle =>
      'Predogled drsi vzdolž vrstice napredka med previjanjem, namesto da bi ostal na sredini';

  @override
  String get trickplayPauseWhileScrubbing => 'Premor med previjanjem';

  @override
  String get trickplayPauseWhileScrubbingSubtitle =>
      'Med previjanjem se predvajanje začasno ustavi in nadaljuje, ko pritisnete gumb za predvajanje. Izklopite to možnost, da teče naprej in takoj skoči na novo mesto';

  @override
  String get showDescriptionOnPause => 'Prikaži opis ob premoru';

  @override
  String get dimVideoShowOverview =>
      'Zatemni videoposnetek in prikaži besedilo pregleda med začasno ustavitvijo';

  @override
  String get showChapterMarkers => 'Oznake poglavij';

  @override
  String get showChapterMarkersDescription =>
      'Označi začetek vsakega poglavja na časovni vrstici';

  @override
  String get osdLockButton => 'Gumb za zaklepanje OSD';

  @override
  String get osdLockButtonDescription =>
      'Prikaži gumb za zaklepanje, ki blokira vnos na dotik, dokler ga ne pritisnete dolgo';

  @override
  String get playerSwipeGestures => 'Poteze za glasnost in svetlost';

  @override
  String get playerSwipeGesturesDescription =>
      'Podrsajte navzgor ali navzdol po predvajalniku, da spremenite svetlost na levi in glasnost na desni';

  @override
  String get playerSwipeSeek => 'Previjanje s podrsavanjem';

  @override
  String get playerSwipeSeekDescription =>
      'Podrsajte levo ali desno po predvajalniku za premik nazaj ali naprej, ko so kontrolniki skriti';

  @override
  String get invertGestureIndicators => 'Obrni kazalnike potez';

  @override
  String get invertGestureIndicatorsDescription =>
      'Prikaže vizualne kazalnike svetlosti in glasnosti na isti ali nasprotni strani zaslona glede na potezo';

  @override
  String get gestureIndicatorSame => 'Enako';

  @override
  String get gestureIndicatorInverted => 'Obrnjeno';

  @override
  String get osdButtons => 'Gumbi predvajalnika';

  @override
  String get osdButtonsDescription =>
      'Izberite gumbe, ki jih prikazuje predvajalnik';

  @override
  String get osdButtonsSectionDescription =>
      'Kontrolniki predvajanja so vedno prikazani. Vse spodaj je po vaši izbiri, pri čemer ima vsaka vrsta naprave svoj seznam.';

  @override
  String get detailButtons => 'Gumbi za dejanja';

  @override
  String get detailButtonsDescription =>
      'Izberite gumbe, ki jih prikazuje zaslon s podrobnostmi';

  @override
  String get detailButtonsSectionDescription =>
      'Gumb za predvajanje je vedno prvi in zaklenjeni gumbi so vedno prikazani. Vse drugo je po vaši izbiri, pri čemer ima vsaka vrsta naprave svoj seznam.';

  @override
  String get actionButtonsOnScreen => 'Gumbi za dejanja na zaslonu';

  @override
  String get actionButtonsOnScreenDescription =>
      'Prilagodite, koliko gumbov z dejanji je prikazanih, preden se strnejo v meni „Več dejanj“.';

  @override
  String get actionButtonsOnScreenCappedDescription =>
      'Stage prikaže največ 5 gumbov, Quick Look 6, Frost pa 5 ali 6, odvisno od zaslona. Preostali so pod „Več“.';

  @override
  String get actionButtonsOnScreenAuto => 'Samodejno (privzeto za temo)';

  @override
  String get actionButtonsOnScreenPlayOnly => '1 (samo predvajanje)';

  @override
  String get actionButtonsOnScreenAll => 'Vsi (vodoravni pomik)';

  @override
  String get detailMetadata => 'Vrstica metapodatkov';

  @override
  String get detailMetadataDescription =>
      'Izberite in prerazporedite metapodatke, ki jih prikazuje zaslon s podrobnostmi';

  @override
  String get detailMetadataSectionDescription =>
      'Vklopite ali izklopite elemente metapodatkov ter uredite vrstni red, v katerem se prikažejo na zaslonu s podrobnostmi. Vsaka vrsta naprave ima svoj seznam.';

  @override
  String get detailMetadataYear => 'Leto izida';

  @override
  String get detailMetadataParentalRating => 'Starostna oznaka';

  @override
  String get detailMetadataRuntimeAndSeasons => 'Trajanje in sezone';

  @override
  String get detailMetadataStatus => 'Stanje serije';

  @override
  String get detailMetadataStatusSubtitle =>
      'Prikaže, ali se serija nadaljuje, je končana ali se vrača';

  @override
  String get detailMetadataGenres => 'Žanri';

  @override
  String get detailMetadataSeerrAvailability => 'Razpoložljivost (Seerr)';

  @override
  String get detailMetadataSeerrAvailabilitySubtitle =>
      'Prikaže stanje zahtevkov in razpoložljivosti vsebine iz storitve Seerr';

  @override
  String get detailMetadataUpcomingEpisodeDate => 'Prihajajoče epizode';

  @override
  String get detailMetadataUpcomingEpisodeDateSubtitle =>
      'Uporablja Sonarr in TMDB za prikaz datumov prihajajočih izidov';

  @override
  String get detailSections => 'Razdelki';

  @override
  String get detailSectionsDescription =>
      'Izberite, katere dele zaslona s podrobnostmi želite prikazati';

  @override
  String get detailSectionsScreenDescription =>
      'Navedeni so samo razdelki, ki jih lahko prikaže trenutni slog zaslona s podrobnostmi. Če katerega skrijete, bo skrit v vseh slogih, ki ga imajo.';

  @override
  String get detailSectionGroupHeader => 'Glava';

  @override
  String get detailSectionGroupSections => 'Razdelki';

  @override
  String get detailSectionGroupPerson => 'Strani oseb';

  @override
  String get detailSectionGroupCollection => 'Strani zbirk';

  @override
  String get detailSectionGroupOther => 'drugo';

  @override
  String get detailSectionLogo => 'Logotip';

  @override
  String get detailSectionLogoSubtitle =>
      'Ko je izklopljeno, prikaže naslov kot besedilo';

  @override
  String get detailSectionTagline => 'Slogan';

  @override
  String get detailSectionPoster => 'Plakat';

  @override
  String get detailSectionVersionBadge => 'Oznaka različice';

  @override
  String get detailSectionUpNext => 'Naprej';

  @override
  String get detailSectionLyrics => 'Besedilo';

  @override
  String get detailSectionCast => 'Predvajaj v napravi';

  @override
  String get detailSectionCastSubtitle => 'Tudi na straneh zbirk';

  @override
  String get detailSectionCrew => 'Režiserji in scenaristi';

  @override
  String get detailSectionStudios => 'Garsonjere';

  @override
  String get detailSectionChapters => 'Poglavja';

  @override
  String get detailSectionExtras => 'Dodatki';

  @override
  String get detailSectionCollections => 'Zbirke';

  @override
  String get detailSectionMoreLikeThis => 'Več podobnih';

  @override
  String get detailSectionMoreLikeThisSubtitle =>
      'Tudi podobni albumi in izvajalci';

  @override
  String get detailSectionMoreEpisodes => 'Več epizod';

  @override
  String get detailSectionMoreEpisodesSubtitle => 'Na straneh epizod';

  @override
  String get detailSectionMediaInfo => 'Podatki o mediju';

  @override
  String get detailSectionMediaInfoSubtitle =>
      'Datoteka, tokovi in preverjanje neposrednega predvajanja';

  @override
  String get detailSectionSeerrGenresTags => 'Žanri in oznake';

  @override
  String get detailSectionSeerrStats => 'Statistika';

  @override
  String get detailSectionSeerrStreaming => 'Storitve pretakanja';

  @override
  String get seerrStreamingOn => 'Pretakanje na';

  @override
  String get detailSectionSeerrRecommendations => 'Priporočila';

  @override
  String get detailSectionSeerrSimilar => 'Podobni naslovi';

  @override
  String get detailSectionSeerrCollection => 'Pasica zbirke';

  @override
  String get detailSectionSeerrPersonAppearances => 'Nastopi';

  @override
  String get detailSectionSeerrPersonCrew => 'Sodelovanje v ekipi';

  @override
  String get detailSectionPersonPagesSubtitle => 'Na straneh oseb';

  @override
  String get detailSectionBiography => 'Biografija';

  @override
  String get detailSectionBirthplace => 'Kraj rojstva';

  @override
  String get detailSectionPersonLinks => 'Povezave';

  @override
  String get detailSectionPersonLinksSubtitle =>
      'IMDb, TMDB in družbena omrežja';

  @override
  String get detailSectionMinimalistFallbackSubtitle =>
      'Prikazano na straneh, ki jih slog Minimalist prepusti slogu Spotlight';

  @override
  String get detailSectionGuestAppearances => 'Gostovanja';

  @override
  String get detailSectionMusicVideos => 'Glasbeni videospoti';

  @override
  String get detailSectionPlaylistOrder => 'Vrstni red seznama predvajanja';

  @override
  String get detailSectionBookGenres => 'Žanri knjig';

  @override
  String get detailSectionPhotoExif => 'Podrobnosti fotografije';

  @override
  String upcomingEpisodeNext(String date, int season, int episode) {
    return 'Naslednja: $date (S$season:E$episode)';
  }

  @override
  String get upcomingEpisodeToday => 'Danes';

  @override
  String get upcomingEpisodeTomorrow => 'Jutri';

  @override
  String get radarrCalendarRow => 'Prihajajoči filmi (Radarr)';

  @override
  String get sonarrCalendarRow => 'Prihajajoče serije (Sonarr)';

  @override
  String get mergedCalendarRow => 'Prihajajoči izidi';

  @override
  String get arrCalendarsRowSubtitle => 'Koledarja Radarr in Sonarr';

  @override
  String get radarrCalendarRowSubtitle => 'Koledar Radarr';

  @override
  String get sonarrCalendarRowSubtitle => 'Koledar Sonarr';

  @override
  String calendarReleaseIn(int days, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Čez $days dni',
      few: 'Čez $days dni',
      two: 'Čez $days dni',
      one: 'Čez $days dan',
      zero: 'Danes',
    );
    return '$_temp0 ($date)';
  }

  @override
  String get calendarReleaseCinema => 'Kino';

  @override
  String get calendarReleaseDigital => 'Digitalno';

  @override
  String get calendarReleasePhysical => 'Fizična izdaja';

  @override
  String get upcomingCalendars => 'Koledarji prihajajočih izidov';

  @override
  String get upcomingCalendarsDescription =>
      'Izberite, kaj prikazujeta vrstici Radarr in Sonarr.';

  @override
  String get radarrCalendarShowCinema => 'Prikaži prihajajoče premiere v kinih';

  @override
  String get radarrCalendarShowDigital =>
      'Prikaži prihajajoče digitalne izdaje';

  @override
  String get radarrCalendarShowPhysical => 'Prikaži prihajajoče fizične izdaje';

  @override
  String get calendarShowReleaseDate =>
      'Prikaži datum izida na začetnem zaslonu';

  @override
  String get radarrCalendarHideDownloaded =>
      'Skrij filme, ki so že na strežniku';

  @override
  String get sonarrCalendarShowEpisodeInfo => 'Prikaži podatke o epizodi';

  @override
  String get sonarrCalendarHideDownloaded =>
      'Skrij epizode, ki so že na strežniku';

  @override
  String get mergeRadarrSonarrCalendars => 'Združi koledarja Sonarr in Radarr';

  @override
  String get moveUp => 'Premakni gor';

  @override
  String get moveDown => 'Premakni navzdol';

  @override
  String get buttonOrderHint =>
      'S puščicami spremenite vrstni red. Na daljinskem upravljalniku tipki levo in desno premikata označeni gumb. Če gumb izklopite, se premakne pod preostale.';

  @override
  String get buttonShownInSyncPlayGroup =>
      'Prikaže se le, ko ste v skupinskem ogledu';

  @override
  String get orientationLock => 'Zaklep usmerjenosti';

  @override
  String get fullscreen => 'Celozaslonski način';

  @override
  String get audioBehavior => 'Zvočno vedenje';

  @override
  String get downmixToStereo => 'Pretvori v stereo';

  @override
  String get defaultAudioLanguage => 'Privzeti jezik zvoka';

  @override
  String get fallbackAudioLanguage => 'Nadomestni jezik zvoka';

  @override
  String get preferDefaultAudioTrack =>
      'Prednostno uporabi privzeto zvočno sled';

  @override
  String get preferFileDefaultAudioTrackDescription =>
      'Pred ujemanjem jezikov izbere zvočni zapis, ki ga datoteka označuje kot privzetega.';

  @override
  String get preferAudioDescription =>
      'Prednostno uporabi sledi z zvočnim opisom';

  @override
  String get preferAudioDescriptionDescription =>
      'Prednostno uporabi sledi z zvočnim opisom namesto običajnih sledi.';

  @override
  String get autoServerDefault => 'Samodejno (privzeto za strežnik)';

  @override
  String get english => 'angleščina';

  @override
  String get spanish => 'španščina';

  @override
  String get french => 'francosko';

  @override
  String get german => 'nemški';

  @override
  String get italian => 'italijanščina';

  @override
  String get portuguese => 'portugalščina';

  @override
  String get japanese => 'japonska';

  @override
  String get korean => 'korejščina';

  @override
  String get chinese => 'kitajski';

  @override
  String get russian => 'ruski';

  @override
  String get arabic => 'arabščina';

  @override
  String get hindi => 'Hindijščina';

  @override
  String get dutch => 'nizozemščina';

  @override
  String get swedish => 'švedščina';

  @override
  String get norwegian => 'norveški';

  @override
  String get danish => 'danščina';

  @override
  String get finnish => 'finščina';

  @override
  String get polish => 'poljski';

  @override
  String get ac3Passthrough => 'Prehod AC3';

  @override
  String get dtsPassthrough => 'Prehod DTS';

  @override
  String get trueHdSupport => 'Podpora za TrueHD';

  @override
  String get enableDtsPassthrough =>
      'Bitstream DTS zvok samo v AVR; zahteva podporo za sprejemnik in izvorno sled DTS';

  @override
  String get settingsAudioFallbackCodec => 'Nadomestni zvočni kodek';

  @override
  String get settingsAudioFallbackCodecDescription =>
      'Izberite ciljno obliko za prekodiranje večkanalnega zvoka, kadar izvornega pretoka ni mogoče predvajati neposredno ali posredovati naprej.';

  @override
  String get transcodeAudioCodecs => 'Zvočni kodeki za prekodiranje';

  @override
  String get transcodeAudioCodecsDescription =>
      'Strežnik pretvori zvok v teh formatih, namesto da bi ga poslal nespremenjenega.';

  @override
  String get settingsAudioFallbackCodecAuto =>
      'Samodejno zaznaj\n(priporočeno)';

  @override
  String get settingsAudioFallbackCodecAac => 'AAC\n(privzeto)';

  @override
  String get settingsAudioFallbackCodecAc3 => 'AC3\n(Dolby Digital)';

  @override
  String get settingsAudioFallbackCodecEac3 => 'EAC3\n(Dolby Digital Plus)';

  @override
  String get settingsAudioFallbackCodecMp3 => 'MP3\n(samo stereo)';

  @override
  String get settingsAudioFallbackCodecOpus => 'Opus\n(učinkovit)';

  @override
  String get settingsAudioFallbackCodecFlac => 'FLAC\n(brez izgub)';

  @override
  String get settingsMaxAudioChannels => 'Največje število zvočnih kanalov';

  @override
  String get settingsMaxAudioChannelsDescription =>
      'Nastavite največje število kanalov vaše zvočne postavitve. Večkanalni pretoki, ki presegajo to omejitev, bodo zmiksani ali prekodirani.';

  @override
  String get settingsMaxAudioChannelsAuto =>
      'Samodejno zaznaj\n(privzeto za strojno opremo)';

  @override
  String get settingsMaxAudioChannelsMono => '1.0 Mono';

  @override
  String get settingsMaxAudioChannelsStereo => '2.0 Stereo';

  @override
  String get settingsMaxAudioChannels3_0 => '3.0 / 2.1 Surround';

  @override
  String get settingsMaxAudioChannels4_0 => '4.0 / 3.1 Kvadrofonija';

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
  String get settingsAudioCodecPassthrough => 'Passthrough kodekov';

  @override
  String get settingsAudioCodecPassthroughDescription =>
      'Omogočite samo oblike, ki jih podpira vaš AVR ali naprava HDMI.';

  @override
  String get settingsAudioEac3Passthrough => 'Passthrough EAC3';

  @override
  String get settingsAudioDtsCorePassthrough => 'Passthrough DTS Core';

  @override
  String get settingsAudioDtsHdPassthrough => 'Passthrough DTS-HD MA';

  @override
  String get settingsAudioPassthroughMode => 'Passthrough';

  @override
  String get settingsAudioPassthroughModeDescription =>
      'Kako stisnjen prostorski zvok pride do vašega televizorja ali sprejemnika.';

  @override
  String get settingsAudioDelayDecoded => 'Zamik zvoka (dekodiranje)';

  @override
  String get settingsAudioDelayDecodedDescription =>
      'Velja za vsak video, kadar ta naprava dekodira zvok. Negativna vrednost predvaja zvok prej.';

  @override
  String get settingsAudioDelayPassthrough => 'Zamik zvoka (neposredni prehod)';

  @override
  String get settingsAudioDelayPassthroughDescription =>
      'Velja za vsak video, kadar se zvok prek neposrednega prehoda pošilja v vaš TV ali sprejemnik. Negativna vrednost predvaja zvok prej.';

  @override
  String get settingsAudioPassthroughModeDisabled =>
      'Onemogočeno (vedno se dekodira na tej napravi)';

  @override
  String get settingsAudioPassthroughModeAuto =>
      'Samodejno (glede na zaznano podporo naprave)';

  @override
  String get settingsAudioPassthroughModeManual =>
      'Ročno (izberite formate spodaj)';

  @override
  String get settingsAudioPassthroughSystemNote =>
      'Vaša naprava Apple sama določi, kateri zvok doseže vaš sprejemnik nespremenjen. DTS in TrueHD se vedno najprej dekodirata v napravi.';

  @override
  String get settingsAudioPassthroughOutput => 'Izhod za neposredni prehod';

  @override
  String get settingsAudioPassthroughOutputDescription =>
      'Določa, kaj pakira bitne tokove za povezavo HDMI. Če je neposredni prehod na tej napravi brez zvoka ali se zatika, poskusite s pakirnikom aplikacije.';

  @override
  String get settingsAudioPassthroughOutputPlatform =>
      'Samodejno, sistemski pakirnik (AudioTrack RAW)';

  @override
  String get settingsAudioPassthroughOutputIec =>
      'Pakirnik aplikacije (AudioTrack IEC)';

  @override
  String get settingsAudioPassthroughOutputIecLabel => 'Aplikacija (IEC)';

  @override
  String get settingsAudioPassthroughOutputIecTrueHd =>
      'Pakirnik aplikacije samo za TrueHD';

  @override
  String get settingsAudioPassthroughOutputIecTrueHdLabel =>
      'Aplikacija (samo TrueHD)';

  @override
  String get settingsAudioPassthroughOutputPlatformHint =>
      'Deluje z večino televizorjev in sprejemnikov. Začnite tukaj.';

  @override
  String get settingsAudioPassthroughOutputIecHint =>
      'Poskusite to možnost, če je neposredni prehod pri nastavitvi „Samodejno“ brez zvoka ali se zatika.';

  @override
  String get settingsAudioPassthroughOutputIecTrueHdHint =>
      'Poskusite to možnost, če se TrueHD pri nastavitvi „Samodejno“ predvaja brez zvoka Atmos, drugi formati pa se s pakirnikom aplikacije ne zaženejo.';

  @override
  String get settingsAudioPassthroughFallback =>
      'Dekodiraj neposredni prehod brez zvoka';

  @override
  String get settingsAudioPassthroughFallbackDescription =>
      'Če izhod ne more predvajati zapisa z neposrednim prehodom in ostane brez zvoka, naj se namesto tega dekodira na tej napravi.';

  @override
  String get settingsDownmixToStereoDescription =>
      'Združi ves dekodirani zvok v dva kanala.';

  @override
  String get settingsAudioEac3IncludesAtmos =>
      'Bitni tok E-AC-3, vključno z Dolby Atmos (JOC).';

  @override
  String get settingsAudioDtsHdIncludesDtsX =>
      'Bitni tok DTS-HD, vključno z DTS:X.';

  @override
  String get settingsAudioTrueHdIncludesAtmos =>
      'Bitni tok TrueHD, vključno z Dolby Atmos.';

  @override
  String get settingsAudioTrueHdPassthrough => 'Passthrough TrueHD';

  @override
  String get settingsDetectedAudioCapabilities => 'Zaznane zvočne zmožnosti';

  @override
  String get settingsDetectedAudioCapabilitiesUnavailable =>
      'Posnetek zmožnosti med izvajanjem še ni na voljo.';

  @override
  String get settingsAudioRouteLabel => 'Pot';

  @override
  String get settingsAudioDecodeLabel => 'Dekodiranje';

  @override
  String get settingsAudioPassthroughLabel => 'Passthrough';

  @override
  String get settingsAudioHdRoute => 'Pot za zvok HD';

  @override
  String get settingsAudioRouteHdmi => 'HDMI';

  @override
  String get settingsAudioRouteArc => 'ARC';

  @override
  String get settingsAudioRouteEarc => 'eARC';

  @override
  String get settingsAudioRouteBluetooth => 'Bluetooth';

  @override
  String get settingsAudioRouteSpeaker => 'Zvočnik';

  @override
  String get settingsAudioRouteHeadphones => 'Slušalke';

  @override
  String settingsAudioPcmChannels(int count) {
    return '$count kan. PCM';
  }

  @override
  String get nightMode => 'Nočni način';

  @override
  String get compressDynamicRange => 'Stisnite dinamični razpon';

  @override
  String get advancedMpv => 'Napredni mpv';

  @override
  String get enableCustomMpvConf => 'Omogoči Custom mpv.conf';

  @override
  String get applyMpvConfBeforePlayback =>
      'Uporabite uporabniško določen mpv.conf pred začetkom predvajanja';

  @override
  String get unsafeAdvancedMpvOptions => 'Nevarne napredne mpv možnosti';

  @override
  String get unsafeMpvOptionsDescription =>
      'Dovolite širši nabor možnosti mpv. Lahko prekine vedenje predvajanja.';

  @override
  String get hardwareDecoding => 'Strojno dekodiranje';

  @override
  String get hardwareDecodingSubtitle =>
      'Lahko izboljša delovanje, vendar lahko povzroči težave pri predvajanju v nekaterih napravah.';

  @override
  String get nextUpAndQueuing => 'Naprej in čakalna vrsta';

  @override
  String get nextUpDisplay => 'Naslednji zaslon';

  @override
  String get extended => 'Razširjeno';

  @override
  String get minimal => 'Minimalno';

  @override
  String get nextUpTimeout => 'Časovna omejitev Next Up';

  @override
  String secondsValue(int value) {
    return '$value s';
  }

  @override
  String get mediaQueuing => 'Medijska čakalna vrsta';

  @override
  String get autoQueueNextEpisodes =>
      'Samodejno postavi v čakalno vrsto naslednje epizode';

  @override
  String get stillWatchingPrompt => 'Še vedno gledam poziv';

  @override
  String afterEpisodesAndHours(int episodes, double hours) {
    return 'Po $episodes epizodah / $hours h';
  }

  @override
  String get resumeAndSkip => 'Nadaljuj in preskoči';

  @override
  String get resumeRewind => 'Nadaljuj Previjanje nazaj';

  @override
  String get unpauseRewind => 'Prekliči previjanje nazaj';

  @override
  String get fiveSeconds => '5 sekund';

  @override
  String get tenSeconds => '10 sekund';

  @override
  String get fifteenSeconds => '15 sekund';

  @override
  String get thirtySeconds => '30 sekund';

  @override
  String get skipBackLength => 'Preskoči nazaj dolžino';

  @override
  String get skipForwardLength => 'Preskoči dolžino naprej';

  @override
  String get customMpvConfPath => 'Pot po meri mpv.conf';

  @override
  String get notSetMpvConf =>
      'Ni nastavljeno. Moonfin bo poskusil privzeti mpv.conf v mapah app/data.';

  @override
  String get selectMpvConf => 'Izberite mpv.conf';

  @override
  String get pathToMpvConf => '/pot/do/mpv.conf';

  @override
  String get subtitleStyleDescription =>
      'Nastavitve sloga (velikost, barva, odmik) veljajo za besedilne podnapise (SRT, VTT, TTML). Podnapisi ASS/SSA uporabljajo lasten vdelan slog, razen če je \"ASS/SSA Direct Play\" izklopljen. Bitnih podnapisov (PGS, DVB, VobSub) ni mogoče spremeniti.';

  @override
  String get defaultSubtitleLanguage => 'Privzeti jezik podnapisov';

  @override
  String get subtitleDownloadLanguages => 'Jeziki za prenos podnapisov';

  @override
  String get subtitleDownloadLanguagesDescription =>
      'Jeziki za iskanje pri prenosu podnapisov (največ 5). Možnost „Samodejno“ išče en jezik, izbran na podlagi vašega privzetega jezika podnapisov ali jezika videoposnetka.';

  @override
  String get preferredSecondarySubtitleLanguage =>
      'Prednostni sekundarni jezik podnapisov';

  @override
  String get secondarySubtitlesEnabledSubtitle =>
      'Hkrati prikaže drugi zapis podnapisov. V meniju podnapisov nato najprej izberete primarni ali sekundarni zapis';

  @override
  String get defaultToNoSubtitles => 'Privzeto je Brez podnapisov';

  @override
  String get turnOffSubtitlesByDefault => 'Privzeto izklopite podnapise';

  @override
  String get subtitleSize => 'Velikost podnapisov';

  @override
  String get primarySubtitleSlot => 'Primarni zapis';

  @override
  String get secondarySubtitleSlot => 'Sekundarni zapis';

  @override
  String get secondarySubtitleTrack => 'Sekundarni podnapisi';

  @override
  String get secondaryDelayAdjustment => 'Prilagoditev sekundarnega zamika';

  @override
  String decreaseValue(String setting) {
    return 'Zmanjšaj nastavitev $setting';
  }

  @override
  String increaseValue(String setting) {
    return 'Povečaj nastavitev $setting';
  }

  @override
  String get textFillColor => 'Barva polnila besedila';

  @override
  String get backgroundColor => 'Barva ozadja';

  @override
  String get textStrokeColor => 'Barva črte besedila';

  @override
  String get subtitleCustomization => 'Prilagajanje podnapisov';

  @override
  String get subtitleCustomizationDescription => 'Prilagodite videz podnapisov';

  @override
  String get subtitleMode => 'Način podnapisov';

  @override
  String get subtitleModeFlagged => 'Označeni';

  @override
  String get subtitleModeAlways => 'Vedno';

  @override
  String get subtitleModeForeign => 'Tujejezični';

  @override
  String get subtitleModeForced => 'Vsiljeni';

  @override
  String get subtitleModeFlaggedDescription =>
      'Predvaja sledi, ki so v metapodatkih predstavnostne datoteke interno označene kot »default« ali »forced«.';

  @override
  String get subtitleModeAlwaysDescription =>
      'Samodejno naloži in prikaže podnapise ob vsakem zagonu videa.';

  @override
  String get subtitleModeForeignDescription =>
      'Samodejno vklopi podnapise, če je privzeta zvočna sled v tujem jeziku.';

  @override
  String get subtitleModeForcedDescription =>
      'Naloži samo podnapise, ki so izrecno označeni z zastavico »forced«.';

  @override
  String get subtitleModeNoneDescription =>
      'Popolnoma onemogoči samodejno nalaganje podnapisov.';

  @override
  String get fallbackSubtitleLanguage => 'Nadomestni jezik podnapisov';

  @override
  String get subtitleStream => 'Pretok podnapisov';

  @override
  String get subtitlePreviewText => 'Hitra rjava lisica skoči čez lenega psa';

  @override
  String get verticalOffset => 'Navpični odmik';

  @override
  String get pgsDirectPlay => 'Neposredna igra PGS';

  @override
  String get directPlayPgsSubtitles => 'Neposredno predvajanje podnapisov PGS';

  @override
  String get assSsaDirectPlay => 'Neposredna igra ASS/SSA';

  @override
  String get directPlayAssSsaSubtitles =>
      'Neposredno predvajanje podnapisov ASS/SSA';

  @override
  String get white => 'Bela';

  @override
  String get black => 'Črna';

  @override
  String get yellow => 'Rumena';

  @override
  String get green => 'zelena';

  @override
  String get cyan => 'Cian';

  @override
  String get red => 'Rdeča';

  @override
  String get transparent => 'Transparentna';

  @override
  String get semiTransparentBlack => 'Polprozorna črna';

  @override
  String get semiTransparentWhite => 'Polprosojna bela';

  @override
  String get lightGray => 'Svetlo siva';

  @override
  String get darkGray => 'Temno siva';

  @override
  String get blue => 'Modra';

  @override
  String get magenta => 'Magenta';

  @override
  String get global => 'Globalno';

  @override
  String get desktop => 'Namizje';

  @override
  String get mobile => 'Mobilni';

  @override
  String get tv => 'TV';

  @override
  String loadedProfileSettings(String profile) {
    return 'Nastavitve profila $profile so naložene.';
  }

  @override
  String failedToLoadProfileSettings(String profile) {
    return 'Nastavitev profila $profile ni bilo mogoče naložiti.';
  }

  @override
  String syncedSettingsToProfile(String profile) {
    return 'Lokalne nastavitve so sinhronizirane s profilom $profile.';
  }

  @override
  String get syncing => 'Sinhronizacija ...';

  @override
  String resetProfileTitle(String profile) {
    return 'Želite ponastaviti profil $profile?';
  }

  @override
  String resetProfileDescription(String profile) {
    return 'S tem izbrišete profil $profile s strežnika in ponastavite vse sinhronizirane nastavitve na tej napravi na privzete vrednosti.';
  }

  @override
  String get resetGlobalProfileDescription =>
      'S tem izbrišete vse shranjene profile s strežnika in ponastavite vse sinhronizirane nastavitve na tej napravi na privzete vrednosti.';

  @override
  String profileReset(String profile) {
    return 'Profil $profile je ponastavljen na privzete vrednosti.';
  }

  @override
  String get resetRatingsTitle => 'Želite ponastaviti ocene?';

  @override
  String get resetRatingsDescription =>
      'S tem ponastavite vse nastavitve ocen na privzete vrednosti, vključno s prikazanimi viri in njihovim vrstnim redom.';

  @override
  String get ratingsReset =>
      'Nastavitve ocen so ponastavljene na privzete vrednosti.';

  @override
  String failedToResetProfile(String profile) {
    return 'Profila $profile ni bilo mogoče ponastaviti.';
  }

  @override
  String get profileSyncHidden => 'Sinhronizacija profila je skrita';

  @override
  String get enablePluginSyncDescription =>
      'Omogočite strežniško sinhronizacijo vtičnika v nastavitvah vtičnika, da tukaj prikažete kontrolnike profila.';

  @override
  String get quality => 'Kakovost';

  @override
  String get defaultDownloadQuality => 'Privzeta kakovost prenosa';

  @override
  String get network => 'Omrežje';

  @override
  String get wifiOnlyDownloads => 'Prenosi samo za WiFi';

  @override
  String get tvOfflineDownloads => 'Omogoči prenose brez povezave';

  @override
  String get tvOfflineDownloadsSubtitle =>
      'Prikaži možnosti prenosa na straneh z vsebino';

  @override
  String get reportDownloadsActivity => 'Prikaži prenose na strežniku';

  @override
  String get reportDownloadsActivitySubtitle =>
      'Skrbniku strežnika omogoči, da v nadzorni plošči vidi vaše prekodirane prenose';

  @override
  String get onlyDownloadOnWifi => 'Prenesite samo, ko ste povezani z WiFi';

  @override
  String get storage => 'Shranjevanje';

  @override
  String get storageUsed => 'Uporabljen prostor za shranjevanje';

  @override
  String get manage => 'Upravljaj';

  @override
  String get calculating => 'Izračun ...';

  @override
  String get downloadLocation => 'Lokacija prenosa';

  @override
  String get defaultLabel => 'Privzeto';

  @override
  String get sdCard => 'Kartica SD';

  @override
  String get downloadLocationLimitedByAndroid =>
      'Android aplikaciji Moonfin dovoljuje pisanje samo v njene mape, ta naprava pa nima odstranljivega pomnilnika. Če želite prenose shranjevati na mesto, do katerega lahko dostopajo druge aplikacije, zgoraj vklopite možnost „Shrani v mapo Prenosi“.';

  @override
  String get saveToDownloadsFolder => 'Shrani v mapo Prenosi';

  @override
  String get downloadsVisibleToOtherApps =>
      'Prenosi/Moonfin — vidno drugim aplikacijam';

  @override
  String get dangerZone => 'Nevarno območje';

  @override
  String get clearAllDownloads => 'Počisti vse prenose';

  @override
  String get original => 'Izvirna';

  @override
  String get changeDownloadLocation => 'Spremenite lokacijo prenosa';

  @override
  String get changeDownloadLocationDescription =>
      'Novi prenosi bodo shranjeni v izbrano mapo. Obstoječi prenosi bodo ostali na trenutni lokaciji in jih je mogoče upravljati v nastavitvah za shranjevanje.';

  @override
  String get confirm => 'Potrdi';

  @override
  String get cannotWriteToFolder =>
      'V izbrano mapo ni mogoče pisati. Izberite drugo lokacijo ali podelite dovoljenja za shranjevanje.';

  @override
  String get saveToDownloadsFolderQuestion => 'Shrani v mapo Prenosi?';

  @override
  String get saveToDownloadsFolderDescription =>
      'Prenesena predstavnost bo shranjena v Prenosi/Moonfin v vaši napravi. Te datoteke bodo vidne drugim aplikacijam, kot je vaša galerija ali predvajalnik glasbe.\n\nObstoječi prenosi bodo ostali na trenutni lokaciji.';

  @override
  String get transcodingTimeRemainingUnavailable =>
      'Prekodiranje: preostali čas ni na voljo';

  @override
  String get enable => 'Omogoči';

  @override
  String get clearAllDownloadsWarning =>
      'S tem boste izbrisali vse prenesene medije in tega ni mogoče razveljaviti.';

  @override
  String get clearAll => 'Počisti vse';

  @override
  String get navigationStyle => 'Slog krmarjenja';

  @override
  String get topBar => 'Zgornja vrstica';

  @override
  String get leftSidebar => 'Leva stranska vrstica';

  @override
  String get showShuffleButton => 'Pokaži gumb za naključno predvajanje';

  @override
  String get showGenresButton => 'Pokaži gumb zvrsti';

  @override
  String get showFavoritesButton => 'Prikaži gumb za priljubljene';

  @override
  String get showLiveTvButton => 'Prikaži gumb TV v živo';

  @override
  String get showDownloadsButton => 'Prikaži gumb za prenose';

  @override
  String get showLibrariesInButton => 'Prikaži knjižnice v orodni vrstici';

  @override
  String get showLibrariesIndividually => 'Prikaži knjižnice posamično';

  @override
  String get showLibrariesIndividuallySubtitle =>
      'Prikaže vsako knjižnico kot svoj gumb v navigacijski vrstici namesto v meniju Knjižnice';

  @override
  String get navbarAlwaysExpanded =>
      'Vedno prikaži oznake v navigacijski vrstici';

  @override
  String get showSeerrButton => 'Prikaži gumb Seerr';

  @override
  String get navbarOpacity => 'Neprosojnost krmarne vrstice';

  @override
  String get navbarColor => 'Barva navigacijske vrstice';

  @override
  String get mediaBarOverlayColor => 'Barva prekrivnega sloja';

  @override
  String get mediaBarOverlayOpacity => 'Motnost prekrivnega sloja';

  @override
  String get gray => 'siva';

  @override
  String get darkBlue => 'Temno modra';

  @override
  String get purple => 'Vijolična';

  @override
  String get teal => 'Modrozelena';

  @override
  String get navy => 'Mornarica';

  @override
  String get charcoal => 'Oglje';

  @override
  String get brown => 'Rjava';

  @override
  String get darkRed => 'Temno rdeča';

  @override
  String get darkGreen => 'Temno zelena';

  @override
  String get slate => 'Skrilavec';

  @override
  String get indigo => 'Indigo';

  @override
  String get libraryDisplay => 'Prikaz knjižnice';

  @override
  String get posterLabel => 'Plakat';

  @override
  String get thumbnailLabel => 'Sličica';

  @override
  String get bannerLabel => 'Pasica';

  @override
  String get overridePerLibrarySettings =>
      'Preglasi nastavitve posamezne knjižnice';

  @override
  String get applyImageTypeToAllLibraries =>
      'Uporabi vrsto slike za vse knjižnice';

  @override
  String get multiServerLibraries => 'Večstrežniške knjižnice';

  @override
  String get showLibrariesFromAllServers =>
      'Prikaži knjižnice iz vseh povezanih strežnikov';

  @override
  String get mergeLibrariesByType => 'Združi knjižnice filmov in serij';

  @override
  String get mergeLibrariesByTypeDescription =>
      'Ko so knjižnice več strežnikov vklopljene, se za vse strežnike prikažeta ena knjižnica „Filmi“ in ena knjižnica „Serije“. Naslov, ki je na voljo na več strežnikih, je naveden enkrat.';

  @override
  String mergedServerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Na $count strežnikih',
      few: 'Na $count strežnikih',
      two: 'Na $count strežnikih',
      one: 'Na $count strežniku',
    );
    return '$_temp0';
  }

  @override
  String mergedCopiesNotChanged(String servers) {
    return 'Ni spremenjeno na strežnikih: $servers';
  }

  @override
  String get recentlyAddedAndReleased => 'Nedavno dodano in izdano';

  @override
  String get hideWatchedInRecentRows => 'Skrij ogledano';

  @override
  String get hideWatchedInRecentRowsDescription =>
      'Skrijte ogledano vsebino iz vrstic „Nedavno dodano“ in „Nedavno izdano“ na domačem zaslonu.';

  @override
  String get mergeRecentRowsByType => 'Združi nedavne vrstice po vrsti';

  @override
  String get mergeRecentRowsByTypeDescription =>
      'Združite ločene knjižnice iste vrste za vrstici „Nedavno dodano“ in „Nedavno izdano“ na zaslonu Domov.';

  @override
  String get libraryView => 'Prikaz knjižnice';

  @override
  String get libraryStyle => 'Slog videoknjižnice';

  @override
  String get libraryStyleDescription =>
      'Klasični slog je prvotna glava z gumbi z ikonami. Sodobni slog združi iskanje ter označene gumbe za razvrščanje, združevanje in filtriranje v eno vrstico. Zasidrani slog premakne kontrolnike in črke v stransko ploščo.';

  @override
  String get libraryStyleDescriptionPhone =>
      'Klasični slog je prvotna glava z gumbi z ikonami. Sodobni slog pod iskanjem doda označene gumbe za razvrščanje, združevanje in filtriranje. Zasidrani slog ima kontrolnike v vrstici na dnu zaslona.';

  @override
  String get libraryStyleClassic => 'Klasični';

  @override
  String get libraryStyleModern => 'Sodobni';

  @override
  String get libraryStyleDocked => 'Zasidrana';

  @override
  String get bookLibraryStyle => 'Slog knjižnice knjig';

  @override
  String get bookLibraryStyleDescription =>
      'Klasični prinaša izvirne police pod izpostavljenim naslovom. Čitalnica na velikih karticah v ospredje postavi to, kar berete. Knjigarna omogoča brskanje po celotni knjižnici v mreži.';

  @override
  String get bookLibraryStyleClassic => 'Klasični';

  @override
  String get bookLibraryStyleReadingRoom => 'Čitalnica';

  @override
  String get bookLibraryStyleBookstore => 'Knjigarna';

  @override
  String get musicLibraryStyle => 'Slog glasbene knjižnice';

  @override
  String get musicLibraryStyleDescription =>
      'Klasični prinaša izvirne vrstice pod kartico „Nadaljuj s poslušanjem“. Hitri dostop začne z mrežo vaših nedavnih albumov in seznamov predvajanja. Poglobljeni postavi v ospredje album, ki ga poslušate.';

  @override
  String get musicLibraryStyleClassic => 'Klasični';

  @override
  String get musicLibraryStyleQuickAccess => 'Hitri dostop';

  @override
  String get musicLibraryStyleImmersive => 'Poglobljen';

  @override
  String get jumpBackIn => 'Nadaljujte s poslušanjem';

  @override
  String get yourPlaylists => 'Vaši seznami predvajanja';

  @override
  String get fromThisAlbum => 'S tega albuma';

  @override
  String get searchMusic => 'Išči glasbo';

  @override
  String bookSeriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count serij',
      few: '$count serije',
      two: '$count seriji',
      one: '$count serija',
    );
    return '$_temp0';
  }

  @override
  String bookInProgressCount(int count) {
    return 'V teku: $count';
  }

  @override
  String bookBrowseAllTitles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Prebrskaj vse naslove ($count)',
      few: 'Prebrskaj vse naslove ($count)',
      two: 'Prebrskaj vse naslove ($count)',
      one: 'Prebrskaj vse naslove ($count)',
    );
    return '$_temp0';
  }

  @override
  String get searchBooks => 'Išči knjige';

  @override
  String get libraryShowLabel => 'Prikaži';

  @override
  String get libraryAToZ => 'A do Ž';

  @override
  String get libraryJumpToLetter => 'Skoči na črko';

  @override
  String get groupItemsIntoCollections => 'Združi elemente v zbirke';

  @override
  String get hideCollectionAssociatedItems =>
      'Med brskanjem po knjižnicah skrij elemente, ki pripadajo zbirki';

  @override
  String get groupItemsIntoCollectionsDialogTitle =>
      'Obvestilo o združevanju knjižnice';

  @override
  String get groupItemsIntoCollectionsDialogMessage =>
      'Za uporabo te nastavitve poskrbite, da sta v nastavitvah prikaza vaše knjižnice na strežniku Jellyfin ali Emby omogočeni možnosti »Group movies into collections« in/ali »Group shows into collections«.';

  @override
  String get libraryVisibility => 'Vidnost knjižnice';

  @override
  String get libraryVisibilityDescription =>
      'Preklopi vidnost domače strani na knjižnico. Znova zaženite Moonfin, da spremembe začnejo veljati.';

  @override
  String get showInNavigation => 'Prikaži v navigaciji';

  @override
  String get showInLatestMedia => 'Prikaži v najnovejših medijih';

  @override
  String get libraryOrder => 'Vrstni red knjižnic';

  @override
  String get libraryOrderSubtitle => 'Izberite vrstni red svojih knjižnic';

  @override
  String get libraryOrderDescription =>
      'Vaše knjižnice se v tem vrstnem redu prikazujejo v razdelku Moji mediji, v vrsticah Nedavno dodano in v navigacijski vrstici. Vrstni red se shrani v vaš račun na strežniku, zato ga uporabljajo tudi druge aplikacije, v katere se prijavite.';

  @override
  String get libraryOrderTvHint =>
      'Pritisnite levo ali desno, da premaknete označeno knjižnico.';

  @override
  String get libraryOrderSaveFailed =>
      'Vrstnega reda knjižnic ni bilo mogoče shraniti';

  @override
  String get sourceLibraries => 'Izvorne knjižnice';

  @override
  String get sourceCollections => 'Izvorne zbirke';

  @override
  String get excludedGenres => 'Izključeni žanri';

  @override
  String get selectAll => 'Izberite Vse';

  @override
  String itemsSelected(int count) {
    return '$count izbranih';
  }

  @override
  String get mediaBar => 'Medijska vrstica';

  @override
  String get mediaSources => 'Medijski viri';

  @override
  String get behavior => 'Vedenje';

  @override
  String get seconds => 'sekund';

  @override
  String get mediaBarMode => 'Slog medijske vrstice';

  @override
  String get mediaBarModeDescription =>
      'Izbirajte med različnimi slogi medijske vrstice ali pa medijsko vrstico izklopite';

  @override
  String get peekHomeRows => 'Delni prikaz vrstic zaslona Domov';

  @override
  String get peekHomeRowsDescription =>
      'Prikaže zgornjo polovico prve vrstice ob spodnjem robu medijske vrstice';

  @override
  String get mediaBarModeMoonfin => 'Moonfin';

  @override
  String get mediaBarModeMakd => 'MakD';

  @override
  String get mediaBarModeOff => 'Izklopljeno';

  @override
  String get mediaBarModeBookshelf => 'Knjižna polica';

  @override
  String get mediaBarModeGallery => 'Galerija';

  @override
  String get mediaBarModeBanner => 'Pasica';

  @override
  String get mediaBarModeAya => 'Aya';

  @override
  String get enableMediaBar => 'Omogoči vrstico z mediji';

  @override
  String get showFeaturedContentSlideshow =>
      'Prikaži diaprojekcijo predstavljene vsebine na domači strani';

  @override
  String get contentType => 'Vrsta vsebine';

  @override
  String get mediaBarSourceType => 'Vir';

  @override
  String get mediaBarSourceRandom => 'Naključno';

  @override
  String get mediaBarSortOrder => 'Vrstni red razvrščanja';

  @override
  String get mediaBarSortOrderDescription =>
      'Vrstni red prikaza izbranih diapozitivov medijske vrstice';

  @override
  String get mediaBarSortDefault => 'Privzeto po viru';

  @override
  String get mediaBarSortRandom => 'Naključno';

  @override
  String get mediaBarSortDateAddedNewest =>
      'Datum dodajanja (najprej najnovejši)';

  @override
  String get mediaBarSortDateAddedOldest =>
      'Datum dodajanja (najprej najstarejši)';

  @override
  String get mediaBarSortReleaseDateNewest =>
      'Datum izdaje (najprej najnovejši)';

  @override
  String get mediaBarSortReleaseDateOldest =>
      'Datum izdaje (najprej najstarejši)';

  @override
  String get mediaBarNewReleaseBanner => 'Pasica za nove izdaje';

  @override
  String get mediaBarNewReleaseDaysDescription =>
      'Kako dolgo po predvajanju epizoda še velja za novo.';

  @override
  String get mediaBarNewSeries => 'Nova serija';

  @override
  String get mediaBarNewSeason => 'Nova sezona';

  @override
  String get mediaBarNewEpisode => 'Nova epizoda';

  @override
  String get mediaBarNewEpisodes => 'Nove epizode';

  @override
  String get mediaBarNewMovie => 'Nov film';

  @override
  String get mediaBarNewReleasesSection => 'Nove izdaje';

  @override
  String get mediaBarSourceNewReleasesAll => 'Nove izdaje';

  @override
  String get mediaBarNewReleaseBannerAllDescription =>
      'Označi nove serije, sezone, epizode in filme.';

  @override
  String get mediaBarNewReleaseKinds => 'Oznake';

  @override
  String get mediaBarNewEpisodeDays => 'Obdobje za nove epizode';

  @override
  String get mediaBarNewMovieDays => 'Obdobje za nove filme';

  @override
  String get mediaBarNewMovieDaysDescription =>
      'Kako dolgo film po izidu ostane označen kot nov. Kinematografski filmi pogosto pridejo na strežnike šele nekaj časa po izidu, zato nastavite daljše obdobje kot za epizode.';

  @override
  String get mediaBarNewMovieDetail => 'Prikaži slogan';

  @override
  String get mediaBarNewMovieDetailDescription =>
      'Pod oznako „Nov film“ se prikaže slogan filma. Če ga ni, ostane samo oznaka.';

  @override
  String get mediaBarFollowedFirst => 'Najprej spremljane serije';

  @override
  String get mediaBarFollowedFirstDescription =>
      'Serije, ki ste jih začeli gledati ali označili kot priljubljene, so prikazane prve.';

  @override
  String get moviesAndTvShows => 'Filmi in TV-oddaje';

  @override
  String get moviesOnly => 'Samo filmi';

  @override
  String get tvShowsOnly => 'Samo TV oddaje';

  @override
  String get itemCount => 'Število predmetov';

  @override
  String get noneSelected => 'Noben izbran';

  @override
  String get noneExcluded => 'Nobena ni izključena';

  @override
  String get autoAdvance => 'Samodejni napredek';

  @override
  String get autoAdvanceSlides =>
      'Samodejno napredovanje na naslednji diapozitiv';

  @override
  String get autoAdvanceInterval => 'Interval samodejnega napredovanja';

  @override
  String get trailerPreview => 'Predogled napovednika';

  @override
  String get autoPlayTrailers =>
      'Samodejno predvajanje napovednikov v medijski vrstici po 3 sekundah';

  @override
  String get trailerAudio => 'Zvok napovednikov';

  @override
  String get enableTrailerAudio =>
      'Omogoči zvok napovednikov v predstavnostni vrstici';

  @override
  String get trailerVolume => 'Glasnost napovednikov';

  @override
  String get trailerVolumeDescription =>
      'Glasnost predvajanja napovednikov v medijski vrstici';

  @override
  String get trailerCaptions => 'Podnapisi za napovednike';

  @override
  String get trailerCaptionsDescription =>
      'Prikaže podnapise v napovednikih na YouTubu';

  @override
  String get episodePreview => 'Predogled epizode';

  @override
  String get mediaPreview => 'Predogled medijev';

  @override
  String get episodePreviewDescription =>
      'Predvajanje 30-sekundnega vgrajenega predogleda na karticah, ki so v fokusu, na katerih lebdi lebdeč ali dolgo pritisnete';

  @override
  String get mediaPreviewDescription =>
      'Predvajanje 30-sekundnega vgrajenega predogleda na karticah, ki so v fokusu, na katerih lebdi lebdeč ali dolgo pritisnete';

  @override
  String get previewAudio => 'Predogled zvoka';

  @override
  String get enablePreviewAudio =>
      'Omogoči zvok za napovednike in predoglede epizod';

  @override
  String get previewVolume => 'Glasnost predogleda';

  @override
  String get previewVolumeDescription =>
      'Kako glasno se predvajajo predogledi vsebin na karticah';

  @override
  String get latestMedia => 'Najnovejši mediji';

  @override
  String get recentlyReleased => 'Pred kratkim izdano';

  @override
  String get recentlyReleasedSeriesType => 'Razvrščanje nedavno izdanih serij';

  @override
  String get recentlyReleasedSeriesTypeDescription =>
      'Razvrščanje vrstic „Nedavno izšle serije“ na začetnem zaslonu po datumu predvajanja serije, najnovejše sezone ali najnovejše epizode';

  @override
  String get myMedia => 'Moji mediji';

  @override
  String get myMediaSmall => 'Moji mediji (majhen)';

  @override
  String get continueWatching => 'Nadaljujte z gledanjem';

  @override
  String get resumeAudio => 'Nadaljevanje zvoka';

  @override
  String get resumeBooks => 'Življenjepis knjig';

  @override
  String get activeRecordings => 'Aktivni posnetki';

  @override
  String get playlists => 'Seznami predvajanja';

  @override
  String get liveTV => 'TV v živo';

  @override
  String get favoriteChannels => 'Priljubljeni kanali';

  @override
  String get resetToDefaults => 'Ponastavi na privzete nastavitve';

  @override
  String get homeRowPosterSize => 'Velikost plakata domače vrste';

  @override
  String get configureImageTypeForEachRow =>
      'Konfigurirajte vrsto slike za vsako omogočeno domačo vrstico';

  @override
  String get mergeContinueWatchingAndNextUp =>
      'Združi Nadaljuj z gledanjem in Naprej';

  @override
  String get combineBothRows => 'Združite obe vrstici v en sam domači del';

  @override
  String get continueWatchingDefaultAction => 'Privzeto dejanje';

  @override
  String get continueWatchingDefaultActionDescription =>
      'Kaj se zgodi ob izbiri elementa v vrstici „Nadaljuj z gledanjem“ ali „Naslednje na vrsti“';

  @override
  String get goToDetailsScreen => 'Odpri podrobnosti';

  @override
  String get playImmediately => 'Predvajaj takoj';

  @override
  String get nextUpMaxDays => 'Največ dni v vrstici Naslednje na vrsti';

  @override
  String get nextUpMaxDaysDescription =>
      'Kako dolgo serija ostane v razdelku Naslednje na vrsti po zadnjem ogledu';

  @override
  String daysValue(int days) {
    return '$days dni';
  }

  @override
  String get fullScreenRows => 'Razširjene vrstice na domači strani';

  @override
  String get fullScreenRowsDescription =>
      'Omeji domačo stran na 1 vrstico naenkrat';

  @override
  String get homeRowsPadding => 'Odmik vrstic';

  @override
  String get homeRowsPaddingDescription =>
      'Prilagodite razmik med vrsticami na zaslonu Domov';

  @override
  String get homeRowsPaddingClassic => 'Odmik klasičnih vrstic';

  @override
  String get homeRowsPaddingModern => 'Odmik sodobnih vrstic';

  @override
  String get homeRowsGenresAndStudios => 'Žanri in studii';

  @override
  String get homeRowsExternalLists => 'Zunanji seznami';

  @override
  String get homeRowsStreamingServices => 'Storitve pretakanja';

  @override
  String get perRowSettings => 'Nastavitve po vrsticah';

  @override
  String get autoLogin => 'Samodejna prijava';

  @override
  String get lastUser => 'Zadnji uporabnik';

  @override
  String get currentUser => 'Trenutni uporabnik';

  @override
  String get alwaysAuthenticate => 'Vedno preveri pristnost';

  @override
  String get requirePasswordWithToken =>
      'Zahtevaj geslo tudi s shranjenim žetonom';

  @override
  String get confirmExit => 'Potrdite izhod';

  @override
  String get showConfirmationBeforeExiting => 'Prikaži potrditev pred izhodom';

  @override
  String get blockContentWithRatings =>
      'Blokiraj vsebino z naslednjimi ocenami:';

  @override
  String get noContentRatingsFound =>
      'Na tem strežniku še ni bilo najdenih ocen vsebine.';

  @override
  String get couldNotLoadServerRatings =>
      'Ni bilo mogoče naložiti ocen strežnika. Prikazane so samo shranjene ocene.';

  @override
  String get couldNotRefreshRatings =>
      'Ni bilo mogoče osvežiti ocen s strežnika. Prikaz shranjenih ocen.';

  @override
  String get enablePinCode => 'Omogoči kodo PIN';

  @override
  String get pinSynced => 'PIN je sinhroniziran';

  @override
  String get pinResetFailed =>
      'Kode PIN na strežniku ni bilo mogoče počistiti. Če je še vedno nastavljena, prosite skrbnika strežnika, da jo odstrani.';

  @override
  String get requirePinToAccess => 'Za dostop do računa zahtevajte PIN';

  @override
  String get changePin => 'Spremeni PIN';

  @override
  String get setNewPinCode => 'Nastavite novo kodo PIN';

  @override
  String get removePin => 'Odstrani PIN';

  @override
  String get removePinProtection => 'Odstranite zaščito s PIN kodo';

  @override
  String get screensaver => 'Ohranjevalnik zaslona';

  @override
  String get inAppScreensaver => 'Ohranjevalnik zaslona v aplikaciji';

  @override
  String get enableBuiltInScreensaver =>
      'Omogoči vgrajeni ohranjevalnik zaslona';

  @override
  String get mode => 'Način';

  @override
  String get libraryArt => 'Knjižnična umetnost';

  @override
  String get logo => 'Logotip';

  @override
  String get clock => 'Ura';

  @override
  String get timeout => 'Časovna omejitev';

  @override
  String minutesShort(int minutes) {
    return '$minutes min';
  }

  @override
  String get dimmingLevel => 'Stopnja zatemnitve';

  @override
  String get screensaverDuringAudio => 'Prikaz med glasbo in zvočnimi knjigami';

  @override
  String get screensaverDuringAudioDescription =>
      'Omogoči zagon ohranjevalnika zaslona med predvajanjem zvoka, da naslovnica ne ostane ure in ure na zaslonu.';

  @override
  String get sleepAfterIdle => 'Prehod TV-ja v spanje po';

  @override
  String get sleepAfterIdleDescriptionAndroid =>
      'Zapre Moonfin po tem času brez pritiska gumba, da lahko ohranjevalnik zaslona in časovnik spanja vašega TV-ja prevzameta nadzor. Vse, kar je začasno zaustavljeno, se najprej ustavi, da se ohrani točka nadaljevanja.';

  @override
  String get sleepAfterIdleDescriptionAppleTv =>
      'Po tem času brez pritiska gumba se zaslon prepusti ohranjevalniku zaslona in nastavitvi spanja vašega Apple TV. Moonfin ostane odprt, tako da nadaljujete točno tam, kjer ste končali.';

  @override
  String get maxAgeRating => 'Največja starostna ocena';

  @override
  String get any => 'katera koli';

  @override
  String agePlusValue(int age) {
    return '$age+';
  }

  @override
  String get requireAgeRating => 'Zahtevaj starostno oceno';

  @override
  String get onlyShowRatedContent => 'Pokaži samo ocenjeno vsebino';

  @override
  String get displayClockDuringScreensaver =>
      'Prikaz ure med ohranjevalnikom zaslona';

  @override
  String get clockModeStatic => 'Statična';

  @override
  String get clockModeBouncing => 'Odbijajoča se';

  @override
  String get screensaverGeneralSettings => 'Splošne nastavitve';

  @override
  String get screensaverVisualComponents => 'Vizualni elementi';

  @override
  String get screensaverLibraryContent => 'Vsebina knjižnice';

  @override
  String get screensaverBackdrop => 'Ozadje';

  @override
  String get screensaverBackdropBlack => 'Črna';

  @override
  String get screensaverBackdropMoonfin => 'Moonfin';

  @override
  String get screensaverBackdropCalm => 'Mirno';

  @override
  String get screensaverBackdropNeonPulse => 'Neonski utrip';

  @override
  String get screensaverBackdropAurora => 'Aurora';

  @override
  String get screensaverAdditionalComponent => 'Dodatna komponenta';

  @override
  String get screensaverComponentMoonfinLogo => 'Logotip Moonfin';

  @override
  String get screensaverComponentRunner => 'Tekač';

  @override
  String get screensaverComponentMovement => 'Premikanje elementa';

  @override
  String get screensaverComponentPosition => 'Položaj elementa';

  @override
  String get screensaverComponentSize => 'Velikost elementa';

  @override
  String get screensaverSourceLibrariesDefault => 'Vse (privzeto)';

  @override
  String get rottenTomatoesCritics => 'Rotten Tomatoes (Kritiki)';

  @override
  String get rottenTomatoesAudience => 'Rotten Tomatoes (Občinstvo)';

  @override
  String get imdb => 'IMDb';

  @override
  String get tmdb => 'TMDB';

  @override
  String get metacritic => 'Metakritično';

  @override
  String get metacriticUser => 'Metacritic (uporabnik)';

  @override
  String get trakt => 'Trakt';

  @override
  String get letterboxd => 'Letterboxd';

  @override
  String get myAnimeList => 'MyAnimeList';

  @override
  String get aniList => 'AniList';

  @override
  String get communityRating => 'Ocena skupnosti';

  @override
  String get ratings => 'Ocene';

  @override
  String get additionalRatings => 'Dodatne ocene';

  @override
  String get mdblistWatchingNow => 'Gledajo na MDBList';

  @override
  String watchingNowWatchersCount(int count) {
    return 'Gleda: $count';
  }

  @override
  String watchingNowLiveSummary(String users, String movies, String shows) {
    return 'Gledalci zdaj: $users · Filmi: $movies · Serije: $shows';
  }

  @override
  String watchingNowLiveSummaryToday(
    String users,
    String movies,
    String shows,
  ) {
    return 'Gledalci danes: $users · Filmi: $movies · Serije: $shows';
  }

  @override
  String get showMdbListAndTmdbRatings => 'Prikaži ocene MDBList in TMDB';

  @override
  String get ratingLabels => 'Ocenjevalne oznake';

  @override
  String get showLabelsNextToIcons => 'Pokaži oznake poleg ikon za ocenjevanje';

  @override
  String get ratingBadges => 'Ocenjevalne značke';

  @override
  String get showDecorativeBadges => 'Pokaži okrasne značke za ocenami';

  @override
  String get episodeRatings => 'Ocene epizod';

  @override
  String get showRatingsOnEpisodes => 'Prikaži ocene posameznih epizod';

  @override
  String get ratingSources => 'Viri ocen';

  @override
  String get ratingSourcesDescription =>
      'Omogočite in preuredite vire ocen, prikazane v celotni aplikaciji';

  @override
  String get pluginDetected => 'Vtičnik zaznan';

  @override
  String get pluginNotDetected => 'Vtičnik ni zaznan';

  @override
  String get pluginNotDetectedDescription =>
      'Strežniški vtičnik trenutno ni zaznan. Lokalne nastavitve še vedno uporabljajo svoje shranjene vrednosti ali vgrajene privzete nastavitve.';

  @override
  String get moonbaseAddress => 'Naslov storitve Moonbase';

  @override
  String get pluginConnected => 'Povezano';

  @override
  String pluginConnectedVersion(String version) {
    return 'Povezano, različica $version';
  }

  @override
  String get pluginSyncOn => 'Sinhronizacija vklopljena';

  @override
  String get pluginSyncOff => 'Sinhronizacija izklopljena';

  @override
  String get syncProfileDescription =>
      'Ta naprava se sinhronizira z izbranim profilom, dokler ne izberete drugega.';

  @override
  String get profileAppliesEverywhere => 'Velja povsod';

  @override
  String get profileOverridesGlobal => 'Preglasi splošne nastavitve';

  @override
  String get profileThisDevice => 'Ta naprava';

  @override
  String get profileLoad => 'Naloži';

  @override
  String get profileLoadSubtitle => 'S strežnika na to napravo';

  @override
  String get profileSaveSubtitle => 'S te naprave na strežnik';

  @override
  String resetNamedProfile(String profile) {
    return 'Ponastavi profil $profile';
  }

  @override
  String get recentRequests => 'Nedavne zahteve';

  @override
  String get recentlyAdded => 'Nedavno dodano';

  @override
  String get trending => 'V trendu';

  @override
  String get popularMovies => 'Priljubljeni filmi';

  @override
  String get movieGenres => 'Filmski žanri';

  @override
  String get upcomingMovies => 'Prihajajoči filmi';

  @override
  String get studios => 'Garsonjere';

  @override
  String get popularSeries => 'Priljubljene serije';

  @override
  String get seriesGenres => 'Zvrsti serij';

  @override
  String get upcomingSeries => 'Prihajajoče serije';

  @override
  String get networks => 'Omrežja';

  @override
  String get tags => 'Oznake';

  @override
  String get genresAndTags => 'Žanri in oznake';

  @override
  String get seerrDiscoveryRows => 'Vrstice za odkrivanje Seerr';

  @override
  String get seerrDiscoverSliders => 'Drsniki razdelka Odkrij (Seerr)';

  @override
  String get yourWatchlist => 'Vaš seznam za ogled';

  @override
  String get resetRowsToDefaults => 'Ponastavi vrstice na privzete';

  @override
  String get enableSeerr => 'Omogoči Seerr';

  @override
  String get showSeerrInNavigation =>
      'Prikaži Seerr v navigaciji (zahteva strežniški vtičnik)';

  @override
  String get seerrUnavailable =>
      'Ni na voljo, ker je podpora za strežniški vtičnik Seerr onemogočena.';

  @override
  String get nsfwFilter => 'Filter NSFW';

  @override
  String get hideAdultContent => 'Skrij vsebino za odrasle v rezultatih';

  @override
  String get showMissingCollectionItems =>
      'Prikaži manjkajoče elemente v zbirki';

  @override
  String get showMissingCollectionItemsDesc =>
      'Vključi manjkajoče elemente na straneh zbirk';

  @override
  String get showSeerrAvailabilityBadges =>
      'Prikaži oznake razpoložljivosti (Seerr)';

  @override
  String get showSeerrAvailabilityBadgesDescription =>
      'Prikaže stanje v storitvi Seerr na plakatih in sezonah po vsej aplikaciji';

  @override
  String get seerrBadgeStyle => 'Slog značke';

  @override
  String get seerrBadgeStyleDescription =>
      'Značka postavi piko storitve Seerr v kot. Pasica prikaže stanje vzdolž zgornjega roba plakata.';

  @override
  String get seerrBadgeStyleBadge => 'Značka';

  @override
  String get seerrNotificationsSection => 'Obvestila';

  @override
  String get seerrNotifyNewRequestsTitle => 'Obvestila o novih zahtevah';

  @override
  String get seerrNotifyNewRequestsSubtitle =>
      'Obvesti me, ko nekdo odda zahtevo';

  @override
  String get seerrNotifyLibraryAddedTitle => 'Posodobitve zahtev';

  @override
  String get seerrNotifyLibraryAddedSubtitle =>
      'Odobreno, zavrnjeno in dodano v vašo knjižnico';

  @override
  String get seerrNotifyIssuesTitle => 'Posodobitve težav';

  @override
  String get seerrNotifyIssuesSubtitle => 'Nove težave, odgovori in rešitve';

  @override
  String get seerrNotifyNewMediaTitle => 'Nova dodana vsebina';

  @override
  String get seerrNotifyNewMediaSubtitle =>
      'Vsaka nova vsebina, dodana v knjižnico strežnika';

  @override
  String get seerrTestNotification => 'Pošlji testno obvestilo';

  @override
  String get seerrTestNotificationDesc =>
      'Preverite dostavo potisnih obvestil v aplikaciji in v ozadju';

  @override
  String seerrTestNotificationSentBody(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString naprav',
      few: '$countString naprave',
      two: '$countString napravi',
      one: '$countString napravo',
    );
    return 'Odposlano na $_temp0.';
  }

  @override
  String get seerrTestNotificationPushDisabled =>
      'Obvestilo v aplikaciji je poslano. Potisna obvestila na strežniku niso omogočena.';

  @override
  String get seerrTestNotificationFailed =>
      'Testnega obvestila ni bilo mogoče poslati';

  @override
  String get seerrPushServerStatus => 'Potisna obvestila strežnika';

  @override
  String get seerrPushDeviceStatus => 'Potisna obvestila naprave';

  @override
  String get seerrPushDeviceRegistered => 'Registrirano';

  @override
  String get seerrPushDeviceNotRegistered => 'Ni registrirano';

  @override
  String get notificationsTitle => 'Obvestila';

  @override
  String get notificationsSettingsSubtitle =>
      'Obvestila strežnika, tihi čas in zgodovina';

  @override
  String get notificationsSeerrLink =>
      'Izberite, katera obvestila o zahtevkih, težavah in knjižnici želite prejemati';

  @override
  String get notificationsLibrarySection => 'Knjižnica';

  @override
  String get notificationsNewEpisodes => 'Nove epizode';

  @override
  String get notificationsNewEpisodesDescription =>
      'Za filme vedno prejmete obvestilo. Serije, ki jih gledate, so tiste, ki ste jih dodali med priljubljene ali začeli gledati.';

  @override
  String get notificationsNewEpisodesAll => 'Vse serije';

  @override
  String get notificationsNewEpisodesWatching => 'Samo serije, ki jih gledam';

  @override
  String get notificationsRecordings => 'Posnetki';

  @override
  String get notificationsRecordingsSubtitle =>
      'Ko se načrtovano snemanje konča ali spodleti';

  @override
  String get notificationsOtherSection => 'drugo';

  @override
  String get quietHours => 'Tihi čas';

  @override
  String get quietHoursSubtitle =>
      'Zadrži obvestila na telefonu in ob koncu pošlje en povzetek';

  @override
  String get quietHoursStart => 'Začetek';

  @override
  String get quietHoursEnd => 'Konec';

  @override
  String get notificationHistory => 'Zgodovina obvestil';

  @override
  String notificationHistoryUnread(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString neprebranih',
      few: '$countString neprebrana',
      two: '$countString neprebrani',
      one: '$countString neprebrano',
      zero: 'Ni neprebranih',
    );
    return '$_temp0';
  }

  @override
  String get notificationHistoryEmpty => 'Še ni obvestil';

  @override
  String testNotificationSent(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString naprav',
      few: '$countString naprave',
      two: '$countString napravi',
      one: '$countString napravo',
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
      other:
          '$countString naprav ni več registriranih in je bilo odstranjenih.',
      few: '$countString naprave niso več registrirane in so bile odstranjene.',
      two:
          '$countString napravi nista več registrirani in sta bili odstranjeni.',
      one: '$countString naprava ni več registrirana in je bila odstranjena.',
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
      other: '$countString naprav ni bilo dosegljivih.',
      few: '$countString naprave niso bile dosegljive.',
      two: '$countString napravi nista bili dosegljivi.',
      one: '$countString naprava ni bila dosegljiva.',
    );
    return '$_temp0';
  }

  @override
  String get testNotificationNoDevices =>
      'Obvestilo v aplikaciji je poslano. Nobena naprava ni registrirana za potisna obvestila.';

  @override
  String get notificationChannelGeneral => 'Splošno';

  @override
  String get notificationChannelRequests => 'Novi zahtevki';

  @override
  String get notificationChannelRequestUpdates => 'Posodobitve zahtevkov';

  @override
  String get notificationChannelIssues => 'Težave';

  @override
  String get notificationChannelNewMedia => 'Nova vsebina';

  @override
  String get notificationChannelReminders => 'Opomniki';

  @override
  String get notificationChannelMessages => 'Sporočila strežnika';

  @override
  String get notificationChannelWatchParty => 'Skupinski ogledi';

  @override
  String get notificationChannelRecordings => 'Posnetki';

  @override
  String loggedInAs(String username) {
    return 'Prijavljeni kot: $username';
  }

  @override
  String get discoverRows => 'Stran za odkrivanje Seerr';

  @override
  String get discoverRowsDescriptionPlugin =>
      'Omogočite vrstice, ki jih želite videti na glavni strani Seerr. Povlecite za prerazporeditev. Prilagojeni vrstni red se sinhronizira z vtičnikom Moonbase.';

  @override
  String get discoverRowsDescription =>
      'Omogočite vrstice, ki jih želite videti na glavni strani Seerr. Povlecite za prerazporeditev. Prilagojeni vrstni red se sinhronizira z vtičnikom Moonbase.';

  @override
  String get enabled => 'Omogočeno';

  @override
  String get hidden => 'Skrito';

  @override
  String get aboutTitle => 'O tem';

  @override
  String versionValue(String version) {
    return 'Različica $version';
  }

  @override
  String get openSourceLicenses => 'Odprtokodne licence';

  @override
  String get sourceCode => 'Izvorna koda';

  @override
  String get sourceCodeUrl => 'https://github.com/Moonfin-Client/Moonfin-Core';

  @override
  String get checkForUpdatesNow => 'Preverite posodobitve zdaj';

  @override
  String get checksLatestDesktopRelease =>
      'Preveri najnovejšo izdajo namizja za to platformo';

  @override
  String get youAreUpToDate => 'Ste na tekočem.';

  @override
  String get couldNotCheckForUpdates =>
      'Trenutno ni bilo mogoče preveriti posodobitev.';

  @override
  String get noCompatibleUpdate =>
      'Za to platformo ni bil najden združljiv paket posodobitev.';

  @override
  String get updateChecksNotSupported =>
      'Preverjanja posodobitev na tej platformi niso podprta.';

  @override
  String get updateNotificationsDisabled =>
      'Obvestila o posodobitvah so onemogočena.';

  @override
  String get pleaseWaitBeforeChecking =>
      'Pred ponovnim preverjanjem počakajte.';

  @override
  String get latestUpdateAlreadyShown =>
      'Zadnja posodobitev je bila že prikazana.';

  @override
  String get updateAvailable => 'Na voljo je posodobitev.';

  @override
  String updateAvailableVersion(String version) {
    return 'Na voljo je posodobitev: v$version';
  }

  @override
  String get updateNotifications => 'Posodobite obvestila';

  @override
  String get showWhenUpdatesAvailable =>
      'Prikaži, kdaj so na voljo posodobitve';

  @override
  String updateAvailableTitle(String version) {
    return 'Različica v$version je na voljo';
  }

  @override
  String get readReleaseNotes => 'Preberite opombe ob izdaji';

  @override
  String get downloadingUpdate => 'Prenos posodobitve ...';

  @override
  String get updateDownloadFailed =>
      'Prenos posodobitve ni uspel. prosim poskusite znova';

  @override
  String get openReleasesPage => 'Odpri stran z izdajami';

  @override
  String get navigation => 'Navigacija';

  @override
  String get watchedIndicatorsBackdrops => 'Gledani indikatorji, kulise';

  @override
  String get focusColorWatchedIndicatorsBackdrops =>
      'Barva izostritve, opazovani indikatorji, ozadja';

  @override
  String get navbarStyleToolbarAppearance =>
      'Slog vrstice za krmarjenje, gumbi orodne vrstice, videz';

  @override
  String get featuredContentAppearance => 'Predstavljena vsebina, videz';

  @override
  String gbValue(String value) {
    return '$value GB';
  }

  @override
  String mbValue(int value) {
    return '$value MB';
  }

  @override
  String get imageCacheLimit => 'Omejitev predpomnilnika slik';

  @override
  String get clearImageCache => 'Počisti predpomnilnik slik';

  @override
  String get imageCacheCleared => 'Predpomnilnik slik je počiščen';

  @override
  String get clear => 'Počisti';

  @override
  String get browse => 'Prebrskaj';

  @override
  String get noResults => 'Brez rezultatov';

  @override
  String get seerrAvailableStatus => 'Na voljo';

  @override
  String get seerrRequestedStatus => 'Zahtevano';

  @override
  String get seerrDownloading => 'Prenašanje';

  @override
  String seerrDownloadingSize(String done, String total) {
    return 'Prenašanje · $done / $total';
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
    return 'Prenašanje · $percent %';
  }

  @override
  String get seerrImportingStatus => 'Uvažanje';

  @override
  String get seerrWaitingForImport => 'Preneseno, čaka na uvoz';

  @override
  String get seerrDownloadStalled => 'Zastalo';

  @override
  String get seerrDownloadFailed => 'Prenos ni uspel';

  @override
  String get seerrImportBlocked => 'Uvoz blokiran';

  @override
  String get seerrNotFoundYet => 'Še ni najdeno';

  @override
  String get seerrSearchingIndexers => 'Iskanje po indeksatorjih';

  @override
  String seerrNotFoundYetSearched(String when) {
    return 'Še ni najdeno · iskano $when';
  }

  @override
  String get seerrNotAvailableYet => 'Še ni na voljo';

  @override
  String seerrAvailableOn(String date) {
    return 'Na voljo $date';
  }

  @override
  String seerrNextEpisodeOn(String date) {
    return 'Naslednja epizoda $date';
  }

  @override
  String get seerrGetDifferentRelease => 'Poiščite drugo izdajo';

  @override
  String seerrGetDifferentReleaseConfirm(String service, String release) {
    return 'Storitev $service bo odstranila izdajo $release iz odjemalca za prenose, jo blokirala, da je ne bo znova prenesla, in poiskala drugo izdajo.';
  }

  @override
  String seerrGetDifferentReleaseDone(String service) {
    return 'Odstranjeno. Storitev $service išče drugo izdajo.';
  }

  @override
  String get seerrGetDifferentReleaseFailed =>
      'Prenosa ni bilo mogoče odstraniti';

  @override
  String itemsCount(int count) {
    return '$count elementov';
  }

  @override
  String get seerrSettings => 'Nastavitve Seerr';

  @override
  String get requestMore => 'Zahtevaj več';

  @override
  String get requestMore4k => 'Zahtevaj več v 4K';

  @override
  String get request => 'Zahteva';

  @override
  String get request4k => 'Zahtevaj 4K';

  @override
  String get requested4k => 'Zahtevano v 4K';

  @override
  String get cancelRequest => 'Prekliči zahtevo';

  @override
  String get cancelRequest4k => 'Prekliči zahtevek za 4K';

  @override
  String get playInMoonfin => 'Igrajte v Moonfin';

  @override
  String get requestedByLabel => 'Avtor zahtevka';

  @override
  String requestedByName(String name) {
    return 'Zahteval $name';
  }

  @override
  String get manageRequests => 'Upravljaj zahtevke';

  @override
  String get watchlist => 'Seznam za ogled';

  @override
  String get onWatchlist => 'Na seznamu za ogled';

  @override
  String get approve => 'odobri';

  @override
  String get declineAction => 'Zavrni';

  @override
  String get similar => 'Podobno';

  @override
  String get recommendations => 'Priporočila';

  @override
  String cancelRequestForTitle(String title) {
    return 'Ali želite preklicati zahtevo za »$title«?';
  }

  @override
  String cancelCountRequestsForTitle(int count, String title) {
    return 'Ali želite preklicati $count zahtev za »$title«?';
  }

  @override
  String get keep => 'obdrži';

  @override
  String get removeRequest => 'Odstrani zahtevek';

  @override
  String removeFailedRequestForTitle(String title) {
    return 'Vaš neuspeli zahtevek za „$title“ bo izbrisan. Pozneje ga lahko znova zahtevate.';
  }

  @override
  String get removeFailedRequestRefused =>
      'Zahtevek ni bil odstranjen. Ponovno je bil poslan ali pa je del vsebine že prispel.';

  @override
  String removeOthersFailedRequestForTitle(String title, String name) {
    return 'Neuspeli zahtevek za „$title“ uporabnika $name bo izbrisan. Pozneje ga lahko znova zahteva.';
  }

  @override
  String get removeFailedRequestError =>
      'Zahtevka ni bilo mogoče odstraniti. Poskusite znova.';

  @override
  String get itemNotFoundInLibrary =>
      'Predmeta ni bilo mogoče najti v vaši knjižnici Moonfin';

  @override
  String get errorSearchingLibrary => 'Napaka pri iskanju knjižnice';

  @override
  String budgetAmount(String amount) {
    return 'Proračun: $amount \$';
  }

  @override
  String revenueAmount(String amount) {
    return 'Prihodek: $amount \$';
  }

  @override
  String seasonsCount(int count, String label) {
    return '$count $label';
  }

  @override
  String requestSeriesOrMovie(String type) {
    return 'Zahtevaj $type';
  }

  @override
  String requestSeriesOrMovie4k(String type) {
    return 'Zahtevaj različico 4K ($type)';
  }

  @override
  String get submitRequest => 'Oddaj zahtevo';

  @override
  String get allSeasons => 'Vsi letni časi';

  @override
  String get seerrSeriesContinuing =>
      'Serija se nadaljuje · Prihodnje sezone lahko zahtevate';

  @override
  String get seerrSeriesMatchDescription =>
      'Za to serijo nismo mogli samodejno najti ujemanja. Spodaj izberite pravo.';

  @override
  String get seerrSeriesNoMatch =>
      'Za to serijo nismo našli ujemanja, zato je ni mogoče zahtevati.';

  @override
  String get seerrSeriesMatchFailed =>
      'Sonarr ni našel ujemanja za to serijo ali pa ni dosegljiv. Poskusite znova ali preverite serijo v storitvi Seerr.';

  @override
  String get advancedOptions => 'Napredne možnosti';

  @override
  String get noServiceServersConfigured =>
      'Konfiguriran ni noben servisni strežnik';

  @override
  String get server => 'Strežnik';

  @override
  String get qualityProfile => 'Profil kakovosti';

  @override
  String get rootFolder => 'Korenska mapa';

  @override
  String get showMore => 'Pokaži več';

  @override
  String get appearances => 'Nastopi';

  @override
  String get crewSection => 'Posadka';

  @override
  String get noRequests => 'Brez zahtev';

  @override
  String get pendingStatus => 'V teku';

  @override
  String get declinedStatus => 'Zavrnjeno';

  @override
  String get partiallyAvailable => 'Delno na voljo';

  @override
  String get downloadingStatus => 'Prenašanje';

  @override
  String get approvedStatus => 'Odobreno';

  @override
  String get notRequestedStatus => 'Ni zahtevano';

  @override
  String get blocklistedStatus => 'Na seznamu blokiranih';

  @override
  String get deletedStatus => 'Izbrisano';

  @override
  String get failedStatus => 'Neuspešno';

  @override
  String get processingStatus => 'V obdelavi';

  @override
  String modifiedByName(String name) {
    return 'Spremenil $name';
  }

  @override
  String get completedStatus => 'Zaključeno';

  @override
  String get requestErrorDuplicate => 'Ta naslov je bil že zahtevan';

  @override
  String get requestErrorQuota => 'Dosežena je omejitev zahtev';

  @override
  String get requestErrorBlocklisted => 'Ta naslov je na seznamu blokiranih';

  @override
  String get requestErrorNoSeasons => 'Ni več sezon, ki bi jih lahko zahtevali';

  @override
  String get requestErrorPermission => 'Nimate dovoljenja za to zahtevo';

  @override
  String get seerrRequestsTitle => 'Zahteve';

  @override
  String get seerrIssuesTitle => 'Težave';

  @override
  String get sortNewest => 'Najnovejše';

  @override
  String get sortLastModified => 'Nazadnje spremenjeno';

  @override
  String get noIssues => 'Ni težav';

  @override
  String movieQuotaRemaining(int remaining, int limit) {
    return 'Na voljo je še $remaining od $limit zahtev za filme';
  }

  @override
  String seasonQuotaRemaining(int remaining, int limit) {
    return 'Na voljo je še $remaining od $limit zahtev za sezone';
  }

  @override
  String partOfCollectionName(String name) {
    return 'Del zbirke $name';
  }

  @override
  String get viewCollection => 'Prikaži zbirko';

  @override
  String get requestCollection => 'Zahtevaj zbirko';

  @override
  String requestMoviesCount(int count) {
    return 'Zahtevaj $count filmov';
  }

  @override
  String requestingProgress(int current, int total) {
    return 'Pošiljanje zahteve $current od $total...';
  }

  @override
  String requestedMoviesCount(int count) {
    return 'Zahtevanih $count filmov';
  }

  @override
  String requestedMoviesPartial(int ok, int total) {
    return 'Zahtevanih $ok od $total filmov';
  }

  @override
  String get reportIssue => 'Prijavi težavo';

  @override
  String get issueTypeVideo => 'Video';

  @override
  String get issueTypeAudio => 'Zvok';

  @override
  String get issueTypeMetadata => 'Podrobnosti ali slikovno gradivo';

  @override
  String get issueTypeVersion => 'Napačna različica ali izdaja';

  @override
  String get issueDetailsOptional => 'Podrobnosti (izbirno)';

  @override
  String get issueDetailsRequiredHint =>
      'Opišite težavo, če jo želite prijaviti pod „Drugo“.';

  @override
  String issueDetailsTooLong(int max) {
    return 'Uporabite največ $max znakov.';
  }

  @override
  String get issueReportPrivate =>
      'Vašo prijavo lahko vidite samo vi in skrbniki.';

  @override
  String get issueReportSharedWithTracker =>
      'Vašo prijavo na strežniku Silo lahko vidite samo vi in skrbniki. Skupaj z vašim imenom se pošlje tudi v sledilnik težav, ki ga uporabljajo skrbniki.';

  @override
  String get issueReported => 'Težava je bila prijavljena';

  @override
  String get issueStatusDismissed => 'Zavrnjeno';

  @override
  String issueReportCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count prijav',
      few: '$count prijave',
      two: '$count prijavi',
      one: '$count prijava',
    );
    return '$_temp0';
  }

  @override
  String reportedByNameAndOthers(String name, int count) {
    return 'Prijava: $name in še $count';
  }

  @override
  String get issueCommentSharedWithTracker =>
      'Komentarji se pošljejo tudi v sledilnik težav, ki ga uporabljajo skrbniki vašega strežnika.';

  @override
  String get withdrawIssueAction => 'Umakni težavo';

  @override
  String get withdrawIssueConfirm =>
      'Želite umakniti to težavo? Vaša prijava in komentarji bodo izbrisani.';

  @override
  String get deleteSiloIssueConfirm =>
      'Želite izbrisati to težavo? Njene prijave in časovnica bodo izbrisane. Morebitna kopija v sledilniku težav ostane.';

  @override
  String get issueReportDisabled =>
      'Poročanje o težavah je na tem strežniku izklopljeno.';

  @override
  String get issueReportUnavailable => 'Ta naslov vam ni več na voljo.';

  @override
  String get issueReportQuota =>
      'Imate preveč odprtih težav. Več jih lahko prijavite, ko bodo nekatere rešene.';

  @override
  String get issueReportLater =>
      'Trenutno ne morete prijaviti več težav. Poskusite znova pozneje.';

  @override
  String get issueReportFailed =>
      'Te težave ni bilo mogoče prijaviti. Poskusite znova.';

  @override
  String get issueActionFailed =>
      'Te težave ni bilo mogoče posodobiti. Poskusite znova.';

  @override
  String get whatsWrong => 'V čem je težava?';

  @override
  String get allEpisodes => 'Vse epizode';

  @override
  String get episode => 'Epizoda';

  @override
  String get openStatus => 'Odprto';

  @override
  String get resolvedStatus => 'Rešeno';

  @override
  String get resolveAction => 'Reši';

  @override
  String get reopenAction => 'Znova odpri';

  @override
  String reportedByName(String name) {
    return 'Prijavil $name';
  }

  @override
  String commentsCount(int count) {
    return '$count komentarjev';
  }

  @override
  String get addComment => 'Dodaj komentar';

  @override
  String get deleteIssueConfirm => 'Ali želite izbrisati to težavo?';

  @override
  String get submitReport => 'Pošlji prijavo';

  @override
  String get tmdbScore => 'Rezultat TMDB';

  @override
  String get releaseDateLabel => 'Datum izdaje';

  @override
  String get firstAirDateLabel => 'Datum prvega predvajanja';

  @override
  String get revenueLabel => 'Prihodki';

  @override
  String get runtimeLabel => 'Trajanje';

  @override
  String get budgetLabel => 'Proračun';

  @override
  String get originalLanguageLabel => 'Izvirni jezik';

  @override
  String get seasonsLabel => 'Sezone';

  @override
  String get episodesLabel => 'Epizode';

  @override
  String get access => 'Dostop';

  @override
  String get add => 'Dodaj';

  @override
  String get address => 'Naslov';

  @override
  String get analytics => 'analitika';

  @override
  String get catalog => 'Katalog';

  @override
  String get content => 'Vsebina';

  @override
  String get copy => 'Kopiraj';

  @override
  String get create => 'Ustvari';

  @override
  String get disable => 'Onemogoči';

  @override
  String get done => 'Končano';

  @override
  String get edit => 'Uredi';

  @override
  String get encoding => 'Kodiranje';

  @override
  String get error => 'Napaka';

  @override
  String get forward => 'Naprej';

  @override
  String get general => 'Splošno';

  @override
  String get go => 'pojdi';

  @override
  String get install => 'Namestite';

  @override
  String get installed => 'Nameščeno';

  @override
  String get interval => 'Interval';

  @override
  String get name => 'Ime';

  @override
  String get networking => 'Mreženje';

  @override
  String get next => 'Naslednji';

  @override
  String get path => 'Pot';

  @override
  String get paused => 'Zaustavljeno';

  @override
  String get permissions => 'Dovoljenja';

  @override
  String get processing => 'Obdelava';

  @override
  String get profile => 'Profil';

  @override
  String get provider => 'Ponudnik';

  @override
  String get refresh => 'Osveži';

  @override
  String get remote => 'Daljinski upravljalnik';

  @override
  String get rename => 'Preimenuj';

  @override
  String get revoke => 'Prekliči';

  @override
  String get role => 'Vloga';

  @override
  String get root => 'Koren';

  @override
  String get run => 'Teči';

  @override
  String get search => 'Išči';

  @override
  String get select => 'Izberite';

  @override
  String get send => 'Pošlji';

  @override
  String get sessions => 'Seje';

  @override
  String get set => 'Set';

  @override
  String get status => 'Stanje';

  @override
  String get stop => 'Ustavi';

  @override
  String get streaming => 'Pretakanje';

  @override
  String get time => 'Čas';

  @override
  String get trickplay => 'Trickplay';

  @override
  String get uninstall => 'Odstrani';

  @override
  String get up => 'Gor';

  @override
  String get update => 'posodobitev';

  @override
  String get upload => 'Naloži';

  @override
  String get unmute => 'Vklop zvoka';

  @override
  String get mute => 'Izklopi zvok';

  @override
  String get branding => 'Znamčenje';

  @override
  String get adminDrawerDashboard => 'Nadzorna plošča';

  @override
  String get adminDrawerAnalytics => 'analitika';

  @override
  String get adminDrawerSettings => 'nastavitve';

  @override
  String get adminDrawerBranding => 'Znamčenje';

  @override
  String get adminDrawerUsers => 'Uporabniki';

  @override
  String get adminDrawerLibraries => 'Knjižnice';

  @override
  String get adminDrawerDisplay => 'Prikaz';

  @override
  String get adminDrawerMetadata => 'Metapodatki';

  @override
  String get adminDrawerNfo => 'Nastavitve NFO';

  @override
  String get adminDrawerTranscoding => 'Prekodiranje';

  @override
  String get adminDrawerResume => 'Nadaljuj';

  @override
  String get adminDrawerStreaming => 'Pretakanje';

  @override
  String get adminDrawerTrickplay => 'Trickplay';

  @override
  String get adminDrawerDevices => 'Naprave';

  @override
  String get adminDrawerActivity => 'dejavnost';

  @override
  String get adminDrawerNetworking => 'Mreženje';

  @override
  String get adminDrawerApiKeys => 'API ključi';

  @override
  String get adminDrawerBackups => 'Varnostne kopije';

  @override
  String get adminDrawerLogs => 'Dnevniki';

  @override
  String get adminDrawerScheduledTasks => 'Načrtovana opravila';

  @override
  String get adminDrawerPlugins => 'Vtičniki';

  @override
  String get adminDrawerRepositories => 'Repozitoriji';

  @override
  String get adminDrawerLiveTv => 'TV v živo';

  @override
  String get adminExitTooltip => 'Izhod iz skrbnika';

  @override
  String get adminPremiereNoteLiveTv =>
      'TV v živo zahteva Emby Premiere. Brez njega strežnik ne uvaža kanalov in ničesar ne snema.';

  @override
  String get adminPremiereNoteBackups =>
      'Backup & Restore po koncu preizkusnega obdobja zahteva Emby Premiere.';

  @override
  String get adminGeneralRunAtStartup => 'Zaženi strežnik ob zagonu';

  @override
  String get adminGeneralLaunchWebApp =>
      'Ob zagonu strežnika odpri spletno aplikacijo v brskalniku';

  @override
  String get adminGeneralBannerText => 'Besedilo pasice na začetnem zaslonu';

  @override
  String get adminGeneralBannerTextHelp =>
      'Prikazano vsem uporabnikom na začetnem zaslonu';

  @override
  String get adminGeneralSectionMaintenance => 'Način vzdrževanja';

  @override
  String get adminGeneralMaintenanceMode =>
      'Preklopi strežnik v način vzdrževanja';

  @override
  String get adminGeneralMaintenanceModeHelp =>
      'Uporabniki vidijo samo sporočilo o vzdrževanju.';

  @override
  String get adminGeneralMaintenanceMessage => 'Sporočilo o vzdrževanju';

  @override
  String get adminGeneralMaintenanceMessageHelp =>
      'Pustite prazno za splošno sporočilo v jeziku posameznega uporabnika.';

  @override
  String get adminGeneralSectionUpdates => 'Samodejne posodobitve';

  @override
  String get adminGeneralAutoUpdate => 'Samodejno posodobi strežnik';

  @override
  String get adminGeneralAutoRestart =>
      'Samodejno znova zaženi za uveljavitev posodobitev';

  @override
  String get adminGeneralAutoRestartHelp =>
      'Strežnik se znova zažene le, ko ni aktivnih uporabnikov.';

  @override
  String adminTaskTriggerSystemEvent(String event) {
    return 'Po sistemskem dogodku ($event)';
  }

  @override
  String get adminPluginNeedsPremiere =>
      'Po 14-dnevnem brezplačnem preizkusu zahteva Emby Premiere';

  @override
  String get adminEmbyBackupsHelp =>
      'Emby ustvarja varnostne kopije prek vtičnika Backup & Restore.';

  @override
  String get adminEmbyBackupsNoPlugin =>
      'Vtičnik Backup & Restore ni nameščen. Če želite ustvariti varnostno kopijo tega strežnika, ga namestite iz kataloga vtičnikov.';

  @override
  String get adminEmbyBackupNow => 'Ustvari varnostno kopijo zdaj';

  @override
  String get adminEmbyFullBackup => 'Celotna varnostna kopija';

  @override
  String get adminEmbyLightBackups => 'Varnostne kopije podatkovne baze';

  @override
  String adminEmbyBackupServerVersion(String version) {
    return 'Emby $version';
  }

  @override
  String adminEmbyRestoreConfirm(String name) {
    return 'Želite obnoviti varnostno kopijo $name? To zamenja knjižnice, nastavitve, uporabnike in gesla tega strežnika, po koncu pa se strežnik zaustavi. Morda ga boste morali znova zagnati sami.';
  }

  @override
  String get adminEmbyRestoreServerId => 'Obnovi ID strežnika';

  @override
  String get adminEmbyRestoreServerIdHelp =>
      'Izklopite to možnost, ko isto varnostno kopijo obnavljate na več kot enem strežniku.';

  @override
  String get adminEmbyRestoreShuttingDown =>
      'Obnovitev je končana in strežnik se zaustavlja. Če se ne zažene sam, ga znova zaženite.';

  @override
  String get adminHiddenRemotely =>
      'Ob oddaljeni povezavi skrij na prijavnih zaslonih';

  @override
  String get adminHiddenFromUnusedDevices =>
      'Skrij na prijavnih zaslonih naprav, na katerih se uporabnik še ni prijavil';

  @override
  String get adminSimultaneousStreamLimitHelp =>
      'Omeji število videoposnetkov, ki jih lahko ta uporabnik predvaja hkrati.';

  @override
  String get adminUnlimited => 'Neomejeno';

  @override
  String get adminAutoRemoteQuality => 'Samodejna oddaljena kakovost (Mbps)';

  @override
  String get adminAutoRemoteQualityHelp =>
      'Uporablja se pri oddaljenem predvajanju, ko ima predvajalnik nastavljeno samodejno kakovost. Pustite prazno za samodejno zaznavanje.';

  @override
  String get adminAllowCameraUpload => 'Dovoli nalaganje s kamere';

  @override
  String get adminAllowSubtitleDownloading => 'Dovoli prenos podnapisov';

  @override
  String get adminAllowMediaConversion => 'Dovoli pretvorbo predstavnosti';

  @override
  String get adminAllowSyncTranscoding =>
      'Dovoli prenose, ki zahtevajo prekodiranje';

  @override
  String get adminAllowSharingPersonalItems =>
      'Dovoli deljenje seznamov predvajanja z drugimi uporabniki';

  @override
  String get adminAllowPreferenceAccess =>
      'Dovoli spreminjanje lastnega gesla in slike profila';

  @override
  String get adminTagMode => 'Način oznak';

  @override
  String get adminEmbyConnect => 'Emby Povežite se';

  @override
  String get adminEmbyConnectUser =>
      'Uporabniško ime ali e-poštni naslov za Emby Connect';

  @override
  String get adminEmbyConnectHelp =>
      'Temu uporabniku omogoča prijavo iz katere koli aplikacije Emby brez poznavanja naslova strežnika.';

  @override
  String get adminEmbyConnectLink => 'Poveži';

  @override
  String get adminEmbyConnectUnlink => 'Prekini povezavo';

  @override
  String get adminEmbyConnectLinked => 'Povezano s storitvijo Emby Connect';

  @override
  String get adminEmbyConnectPending =>
      'Povabilo je poslano. Povezava bo vzpostavljena po sprejetju povabila.';

  @override
  String get adminEmbyConnectUnlinked =>
      'Povezava s storitvijo Emby Connect je odstranjena';

  @override
  String get adminEmbyConnectNotFound =>
      'Noben račun Emby Connect nima tega uporabniškega imena ali e-poštnega naslova.';

  @override
  String get adminLibImportPlaylists => 'Uvozi datoteke seznamov predvajanja';

  @override
  String get adminLibExcludeFromSearch => 'Izključi iz splošnega iskanja';

  @override
  String get adminLibForcedSubtitlesOnly => 'Prenesi samo prisilne podnapise';

  @override
  String get adminLibImportCollections =>
      'Uvozi zbirke iz orodij za prenos metapodatkov';

  @override
  String get adminLibThumbnailInterval => 'Interval predoglednih sličic';

  @override
  String adminLibThumbnailEverySeconds(int count) {
    return 'Vsakih $count sekund';
  }

  @override
  String get adminLibThumbnailAtChapters => 'Ob oznakah poglavij';

  @override
  String get adminLibSaveThumbnailsWithMedia =>
      'Shrani predogledne sličice v mape s predstavnostjo';

  @override
  String get adminLibrarySectionMarkers => 'Oznake uvodov';

  @override
  String get adminLibIntroDetection => 'Zaznaj uvode';

  @override
  String get adminLibIntroDetectionDuringScan =>
      'Zaznaj uvode med pregledovanjem knjižnice';

  @override
  String get adminProviderEmbyGuide => 'Podatki programskega vodnika Emby';

  @override
  String get adminLiveTvEmbyGuideSelectLineup =>
      'Izberite programsko shemo. Če ni navedena nobena, preverite poštno številko. Programske sheme zahtevajo Emby Premiere.';

  @override
  String get adminLiveTvWakeServer => 'Zbudi strežnik za snemanje';

  @override
  String get adminDrawerLiveTvChannels => 'Kanali TV v živo';

  @override
  String get adminPageDescLiveTvChannels =>
      'Vklopite in izklopite kanale ter določite njihov vrstni red';

  @override
  String get adminLiveTvChannelsEmpty =>
      'Kanalov še ni. Tukaj se bodo prikazali, ko bo sprejemnik nastavljen in bo strežnik uvozil njegove kanale.';

  @override
  String get adminTranscodingHwaAdvanced => 'Napredno';

  @override
  String get adminTranscodingHwaHelp =>
      'Možnost „Napredno“ vam omogoča izbiro in razvrščanje strojnih kodekov.';

  @override
  String get adminTranscodingHwDecoders => 'Prednostni strojni dekodirniki';

  @override
  String get adminTranscodingHwEncoders => 'Prednostni strojni kodirniki';

  @override
  String get adminTranscodingTempPathHelp =>
      'Kje prekodirnik shranjuje delovne datoteke. Pustite prazno za uporabo podatkovne mape strežnika.';

  @override
  String get adminTranscodingThrottleHelp =>
      'Upočasni prekodiranje, ko je v medpomnilniku dovolj vsebine, da zmanjša obremenitev procesorja.';

  @override
  String get adminTranscodingDownmixHelp =>
      'Zviša glasnost pri združevanju zvočnih kanalov. Vrednost 1 ohrani prvotno glasnost.';

  @override
  String get adminTranscodingFontExtraction =>
      'Dovoli sprotno pridobivanje pisav';

  @override
  String get adminTranscodingMaxResolution =>
      'Največja ločljivost prekodiranja';

  @override
  String get adminTranscodingMaxResolutionHelp =>
      'Omejitev za vsako prekodiranje, ne glede na kakovost, ki jo zahteva aplikacija.';

  @override
  String get adminTranscodingToneMapSoftware =>
      'Preslikava tonov pri programskem prekodiranju';

  @override
  String get adminTranscodingToneMapHardware =>
      'Preslikava tonov pri strojnem prekodiranju';

  @override
  String get adminTranscodingToneMapHelp =>
      'Prepreči, da bi bil videoposnetek HDR pri prekodiranju videti temen in izpran.';

  @override
  String get adminNetworkingLocalAddress => 'Lokalni naslov IP';

  @override
  String get adminNetworkingLocalAddressHelp =>
      'Lokalni naslov, ki ga strežnik posreduje aplikacijam. Pustite prazno za samodejno zaznavanje.';

  @override
  String get adminNetworkingBehindProxy =>
      'Za HTTPS skrbi povratni posredniški strežnik';

  @override
  String get adminNetworkingExternalDomain => 'Zunanja domena';

  @override
  String get adminNetworkingExternalDomainHelp =>
      'Domena ali dinamično ime DNS za oddaljene povezave brez protokola ali vrat. To zahteva potrdilo po meri.';

  @override
  String get adminNetworkingUpnp => 'Omogoči samodejno preslikavo vrat';

  @override
  String get adminNetworkingUpnpHelp =>
      'Poskusi preslikati javna vrata na lokalna vrata s protokolom UPnP. Nekateri usmerjevalniki tega ne podpirajo.';

  @override
  String get adminNetworkingProxyHeaders =>
      'Preberi glave posredniškega strežnika za naslove odjemalcev';

  @override
  String get adminNetworkingProxyHeadersHelp =>
      'Uporablja glave, kot je X-Forwarded-For, za določanje naslova posameznega odjemalca. To možnost vklopite samo za povratnim posredniškim strežnikom.';

  @override
  String get adminNetworkingProxyHeadersRemote =>
      'Samo kadar vsebujejo oddaljene naslove';

  @override
  String get adminNetworkingIpv4Only => 'Uporabi IPv4 za odhodne zahteve';

  @override
  String get adminNetworkingIpv4OnlyHelp =>
      'Kadar ponudniki metapodatkov in druge storitve niso dosegljivi prek protokola IPv6.';

  @override
  String get adminOnePerLine => 'Po en vnos na vrstico';

  @override
  String get adminStreamingStreamLimit =>
      'Največje število sočasnih videotokov';

  @override
  String get adminStreamingStreamLimitHelp =>
      'Koliko videoposnetkov se lahko hkrati predvaja na strežniku. Vrednost 0 pomeni brez omejitve.';

  @override
  String get adminSyncJobsConversions => 'Opravila pretvorbe';

  @override
  String get adminSyncJobsDownloads => 'Opravila prenosa';

  @override
  String get adminSyncJobsEmpty => 'Ni opravil';

  @override
  String get adminSyncJobCancel => 'Prekliči opravilo';

  @override
  String adminSyncJobCancelConfirm(String name) {
    return 'Želite preklicati opravilo $name in ga odstraniti s seznama?';
  }

  @override
  String get adminSyncJobConverting => 'Pretvarjanje';

  @override
  String get adminSyncJobReady => 'Pripravljeno za prenos';

  @override
  String get adminSyncJobTransferring => 'Prenašanje';

  @override
  String get adminSyncJobCompletedWithError => 'Dokončano z napakami';

  @override
  String adminSyncJobItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementov',
      few: '$count elementi',
      two: '$count elementa',
      one: '$count element',
    );
    return '$_temp0';
  }

  @override
  String get adminDrawerDatabase => 'Baza podatkov';

  @override
  String get adminPageDescDatabase => 'Velikost in vzdrževanje predpomnilnika';

  @override
  String get adminDatabaseWarning =>
      'To so napredne možnosti. Pustite jih pri privzetih vrednostih, razen če imate razlog za spremembo.';

  @override
  String get adminDatabaseCacheSize =>
      'Velikost predpomnilnika podatkovne zbirke (MB)';

  @override
  String get adminDatabaseCacheSizeHelp =>
      'Kolikšen del posamezne datoteke podatkovne zbirke strežnik hrani v pomnilniku. Večja vrednost lahko pospeši delovanje strežnika. Sprememba začne veljati po ponovnem zagonu.';

  @override
  String get adminDatabaseOptimize =>
      'Optimiziraj podatkovno zbirko ob zaustavitvi strežnika';

  @override
  String get adminDatabaseOptimizeHelp =>
      'Ta možnost običajno nima učinka, občasno pa izvede analizo, ki izboljša poizvedbe strežnika. Zaustavitev lahko traja dlje.';

  @override
  String get adminDatabaseAnalysisLimit => 'Omejitev števila vrstic za analizo';

  @override
  String get adminDatabaseAnalysisLimitHelp =>
      'Približno koliko vrstic posameznega indeksa prebere korak optimizacije. Več vrstic daje boljše rezultate, vendar lahko upočasni zaustavitev.';

  @override
  String get adminDatabaseVacuum =>
      'Strni podatkovno zbirko ob naslednjem zagonu';

  @override
  String get adminDatabaseVacuumHelp =>
      'Znova ustvari datoteko podatkovne zbirke, da zavzame čim manj prostora, kar lahko izboljša delovanje. Med postopkom strežnika ni mogoče uporabljati, napredek pa se ne prikazuje, zato ga ne zapirajte prisilno. Po tem zagonu se možnost samodejno izklopi.';

  @override
  String get adminDrawerCinemaIntros => 'Kinematografski uvodi';

  @override
  String get adminPageDescCinemaIntros =>
      'Napovedniki in uvodi pred predvajanjem';

  @override
  String get adminCinemaIntrosPlayBefore => 'Predvajaj uvode pred';

  @override
  String get adminCinemaIntrosUpcoming =>
      'Vključi napovednike novih in prihajajočih filmov';

  @override
  String get adminCinemaIntrosOlder => 'Vključi napovednike starejših filmov';

  @override
  String get adminCinemaIntrosLibrary =>
      'Vključi napovednike filmov v mojih knjižnicah';

  @override
  String get adminCinemaIntrosLibraryHelp =>
      'Zahteva nastavljene lokalne napovednike.';

  @override
  String get adminCinemaIntrosCount => 'Število napovednikov za predvajanje';

  @override
  String get adminCinemaIntrosParental => 'Pametni starševski nadzor';

  @override
  String get adminCinemaIntrosParentalHelp =>
      'Izbere samo napovednike z enako ali nižjo starostno oznako, kot jo ima vsebina, ki jo gledate.';

  @override
  String get adminCinemaIntrosUnwatchedOnly =>
      'Predvajaj uvode samo pred neogledano vsebino';

  @override
  String get adminCinemaIntrosSimilarOnly =>
      'Predvajaj samo napovednike, podobne vsebini, ki jo gledate';

  @override
  String get adminCinemaIntrosSimilarOnlyHelp =>
      'Na podlagi skupnih žanrov, oznak, studiev in podobnega.';

  @override
  String get adminCinemaIntrosCustom => 'Uvodi po meri';

  @override
  String get adminCinemaIntrosCustomPath => 'Mapa za uvode po meri';

  @override
  String get adminCinemaIntrosCustomPathHelp =>
      'Mapa z videoposnetki. Eden se izbere naključno in se predvaja po napovednikih.';

  @override
  String get adminCinemaIntrosCodecPath => 'Mapa za uvode po kodekih';

  @override
  String get adminCinemaIntrosCodecPathHelp =>
      'Mapa z videoposnetki. Tisti, katerega ime datoteke se ujema z videokodekom, zvočnim kodekom, zvočnim profilom ali oznako, se predvaja pred glavno vsebino.';

  @override
  String get adminDrawerDlna => 'DLNA';

  @override
  String get adminPageDescDlna => '„Predvajaj na“ in strežnik DLNA';

  @override
  String get adminDlnaPlayTo => 'Omogoči funkcijo DLNA „Predvajaj na“';

  @override
  String get adminDlnaPlayToHelp =>
      'Emby lahko najde naprave v vašem omrežju in jih upravlja na daljavo.';

  @override
  String get adminDlnaServer => 'Omogoči strežnik DLNA';

  @override
  String get adminDlnaServerHelp =>
      'Strežniku omogoča pretakanje predstavnosti na naprave DLNA.';

  @override
  String get adminDlnaDefaultUser => 'Privzeti uporabnik';

  @override
  String get adminDlnaDefaultUserHelp =>
      'Čigave knjižnice vidijo povezane naprave. Profil naprave lahko to nastavitev preglasi.';

  @override
  String get adminDlnaDebugLog => 'Omogoči razhroščevalno beleženje DLNA';

  @override
  String get adminDlnaDebugLogHelp =>
      'Ustvarja velike dnevniške datoteke. Vklopite samo med odpravljanjem težav.';

  @override
  String get adminDrawerCameraUpload => 'Nalaganje s kamere';

  @override
  String get adminPageDescCameraUpload =>
      'Kje se shranjujejo fotografije s telefonov';

  @override
  String get adminCameraUploadPath => 'Mapa za nalaganje s kamere';

  @override
  String get adminCameraUploadPathHelp =>
      'Pustite prazno za uporabo privzete mape. Mapo po meri je treba dodati tudi kot knjižnico.';

  @override
  String get adminCameraUploadSubfolders => 'Ustvari podmapo za vsako napravo';

  @override
  String get adminDrawerConversions => 'Pretvorbe';

  @override
  String get adminPageDescConversions => 'Pretvorjena predstavnost in prenosi';

  @override
  String get adminConversionsTempPath => 'Mapa za začasne datoteke';

  @override
  String get adminConversionsTempPathHelp =>
      'Kje se hrani predstavnost med pretvorbo.';

  @override
  String get adminConversionsFullSpeed => 'Pretvarjaj s polno hitrostjo';

  @override
  String get adminConversionsFullSpeedHelp =>
      'Pretvorbe privzeto potekajo počasi, da ostane obremenitev nizka.';

  @override
  String get adminDrawerPremiere => 'Emby Premiere';

  @override
  String get adminPageDescPremiere => 'Stanje licence in ključ';

  @override
  String get adminPremiereActive => 'Premiere je na tem strežniku aktiven.';

  @override
  String get adminPremiereInactive => 'Ta strežnik nima ključa Premiere.';

  @override
  String get adminPremiereKeyInvalid =>
      'Ključ je nastavljen, vendar ni aktiven. Morda je napačno vnesen ali je potekel.';

  @override
  String get adminPremiereCurrentKey => 'Trenutni ključ';

  @override
  String get adminPremiereNewKey => 'Nov ključ';

  @override
  String get adminPremiereNewKeyHint =>
      'Prilepite ključ iz e-poštnega sporočila Emby Premiere.';

  @override
  String get adminPremiereSaveKey => 'Shrani ključ';

  @override
  String get adminPremiereRemoveKey => 'Odstrani ključ';

  @override
  String get adminPremiereKeyRejected =>
      'Emby je shranil ključ, vendar ga ni sprejel.';

  @override
  String get adminPremiereLoadFailed =>
      'Stanja naročnine Premiere ni bilo mogoče naložiti';

  @override
  String get embyPremiereRequiredTitle => 'Zahtevana naročnina Emby Premiere';

  @override
  String get embyPremiereRequiredBody =>
      'To zahteva aktivno naročnino Emby Premiere na strežniku.';

  @override
  String get embyPremiereRequiredSaveBody =>
      'To zahteva aktivno naročnino Emby Premiere. Emby ohrani nastavitev, vendar je ne bo uporabil, dokler naročnina Premiere ni aktivna.';

  @override
  String get embyPremiereLearnMore => 'Več o tem';

  @override
  String get embyPremiereSaveAnyway => 'Vseeno shrani';

  @override
  String get embyPremiereEnterKey => 'Vnesi ključ';

  @override
  String get adminPremiereNote =>
      'Zahteva Emby Premiere. Strežnik ohrani to nastavitev, vendar je ne bo uporabil, dokler naročnina Premiere ni aktivna.';

  @override
  String adminExternalIdLabel(String name) {
    return 'ID za $name';
  }

  @override
  String get adminExternalIdTypePerson => 'Oseba';

  @override
  String get adminExternalIdTypeArtist => 'Izvajalec';

  @override
  String get adminExternalIdTypeAlbumArtist => 'Izvajalec albuma';

  @override
  String get adminExternalIdTypeOtherArtist => 'Drug izvajalec';

  @override
  String get adminExternalIdTypeReleaseGroup => 'Skupina izdaje';

  @override
  String get adminExternalIdTypeBook => 'Knjiga';

  @override
  String get adminPlaybackHwAccelWarning =>
      'Strojno pospeševanje je lahko v nekaterih sistemih nestabilno. Redno posodabljajte operacijski sistem in grafične gonilnike, če pa se predvajanje videa ustavi, vrnite to nastavitev na „Brez“.';

  @override
  String get adminLibMetadataChangeHelp =>
      'Spremembe nastavitev metapodatkov veljajo za novo vsebino. Če želite posodobiti obstoječo vsebino, jo osvežite na strani s podrobnostmi ali osvežite knjižnico.';

  @override
  String get adminLibFetcherSettings => 'Nastavitve pridobivanja';

  @override
  String adminLibImageOptionsTitle(String type) {
    return 'Možnosti slik za $type';
  }

  @override
  String get adminLibFetchImages => 'Pridobi slike';

  @override
  String get adminLibMaxBackdrops => 'Največje število slik ozadja na element';

  @override
  String get adminLibMinBackdropWidth =>
      'Najmanjša širina slike ozadja za prenos';

  @override
  String get adminImageTypeArt => 'Clearart';

  @override
  String get adminImageTypeBox => 'Škatla';

  @override
  String get adminImageTypeBoxRear => 'Škatla (zadaj)';

  @override
  String get adminImageTypeDisc => 'Plošča';

  @override
  String get adminImageTypeMenu => 'Meni';

  @override
  String get adminActivityMediaDetails => 'Podrobnosti medija';

  @override
  String get adminNetworkingOtherPublishedUriHint =>
      'npr. 192.168.1.0/24=http://192.168.1.5:8096';

  @override
  String get adminMetadataFieldOriginalLanguage => 'Izvirni jezik';

  @override
  String get adminMetadataFieldDateAdded => 'Datum dodajanja';

  @override
  String get adminMetadataFieldArtists => 'Izvajalci';

  @override
  String get adminMetadataFieldAlbumArtists => 'Izvajalci albuma';

  @override
  String get adminMetadataFieldAlbum => 'Album';

  @override
  String get adminMetadataFieldSeriesName => 'Naslov serije';

  @override
  String get adminMetadataFieldEpisodeNumber => 'Številka epizode';

  @override
  String get adminMetadataFieldSeasonNumber => 'Številka sezone';

  @override
  String get adminMetadataFieldTrackNumber => 'Številka skladbe';

  @override
  String get adminMetadataFieldDiscNumber => 'Številka plošče';

  @override
  String get adminMetadataFieldAirTime => 'Čas predvajanja';

  @override
  String get adminMetadataFieldRuntime => 'Trajanje v minutah';

  @override
  String get adminMetadataFieldPlaceOfBirth => 'Kraj rojstva';

  @override
  String get adminMetadataFieldBirthDate => 'Datum rojstva';

  @override
  String get adminMetadataFieldBirthYear => 'Leto rojstva';

  @override
  String get adminMetadataFieldDeathDate => 'Datum smrti';

  @override
  String get adminMetadataFieldAspectRatio => 'Izvirno razmerje stranic';

  @override
  String get adminMetadataFieldAirsBeforeSeason => 'Predvaja se pred sezono';

  @override
  String get adminMetadataFieldAirsAfterSeason => 'Predvaja se po sezoni';

  @override
  String get adminMetadataFieldAirsBeforeEpisode => 'Predvaja se pred epizodo';

  @override
  String get adminMetadataNamesHelp => 'Več imen ločite s podpičjem.';

  @override
  String get adminMetadataSectionRatings => 'Ocene';

  @override
  String get adminMetadataItemLocked =>
      'Metapodatki tega elementa so zaklenjeni. Preden ga prepoznate, jih odklenite.';

  @override
  String get adminMetadataNameOrIdRequired => 'Vnesite ime ali zunanji ID.';

  @override
  String get adminLibMetadataReaders => 'Bralniki metapodatkov';

  @override
  String adminLibSimilarProvidersFor(String type) {
    return 'Ponudniki podobnih elementov: $type';
  }

  @override
  String get adminLibMediaSegmentProviders => 'Ponudniki medijskih segmentov';

  @override
  String get adminLibEnableLibrary => 'Omogoči knjižnico';

  @override
  String get adminLibEnableLibraryHelp =>
      'Če knjižnico onemogočite, bo skrita v vseh uporabniških pogledih.';

  @override
  String get adminLibSaveLyricsWithMedia => 'Shrani besedila v medijske mape';

  @override
  String get adminLibUseCustomTagDelimiters => 'Uporabi ločilo oznak po meri';

  @override
  String get adminLibCustomTagDelimiters => 'Ločilo oznak po meri';

  @override
  String get adminLibCustomTagDelimitersHelp =>
      'Znaki, ki se obravnavajo kot ločila med oznakami.';

  @override
  String get adminLibDelimiterWhitelist => 'Seznam izjem za ločila';

  @override
  String get adminLibDelimiterWhitelistHelp =>
      'Elementi, izvzeti iz deljenja oznak, po eden v vrstici.';

  @override
  String get adminLibDownloadLanguages => 'Jeziki za prenos';

  @override
  String get adminLibraryFolderRequired =>
      'V to knjižnico dodajte vsaj eno mapo.';

  @override
  String get adminRenameLibraryWarning =>
      'Če knjižnico preimenujete, se izgubijo vsi njeni metapodatki. Nadaljujte previdno.';

  @override
  String adminDeleteLibraryConfirm(String name) {
    return 'Ali želite odstraniti knjižnico „$name“? Datoteke na disku ne bodo izbrisane.';
  }

  @override
  String get adminDeleteLibraryLocations =>
      'Te medijske lokacije bodo odstranjene iz knjižnice:';

  @override
  String get adminRefreshMode => 'Način osveževanja';

  @override
  String get adminRefreshModeScan => 'Preišči nove in posodobljene datoteke';

  @override
  String get adminRefreshModeMissing => 'Poišči manjkajoče metapodatke';

  @override
  String get adminReplaceTrickplayImages =>
      'Zamenjaj obstoječe slike predogleda previjanja';

  @override
  String get adminRefreshDialogHelp =>
      'Metapodatki se osvežujejo na podlagi nastavitev in spletnih storitev, omogočenih na nadzorni plošči.';

  @override
  String adminActivityCount(String shown, String total) {
    return '$shown od $total';
  }

  @override
  String get adminLiveTvTabSources => 'Sprejemniki in programski vodnik';

  @override
  String get adminLiveTvTabRecordings => 'Posnetki';

  @override
  String get adminLiveTvAddTuner => 'Dodaj sprejemnik';

  @override
  String get adminLiveTvEditTuner => 'Uredi sprejemnik';

  @override
  String get adminLiveTvTunerType => 'Vrsta sprejemnika';

  @override
  String get adminLiveTvDetectDevices => 'Zaznaj moje naprave';

  @override
  String get adminLiveTvNoNewDevices => 'Ni najdenih novih naprav';

  @override
  String get adminLiveTvDrmNote => 'Kanali z zaščito DRM ne bodo uvoženi.';

  @override
  String get adminLiveTvTunerSaved => 'Sprejemnik je shranjen';

  @override
  String get adminLiveTvDeleteTuner => 'Izbriši sprejemnik';

  @override
  String get adminLiveTvDeleteTunerConfirm =>
      'Ali ste prepričani, da želite izbrisati ta sprejemnik?';

  @override
  String get adminLiveTvDeleteProvider =>
      'Izbriši ponudnika programskega vodnika';

  @override
  String get adminLiveTvDeleteProviderConfirm =>
      'Ali ste prepričani, da želite izbrisati tega ponudnika programskega vodnika?';

  @override
  String get adminLiveTvProviderSaved =>
      'Ponudnik programskega vodnika je shranjen';

  @override
  String get adminLiveTvAddProvider => 'Dodaj ponudnika';

  @override
  String get adminLiveTvRefreshGuide => 'Osveži podatke programskega vodnika';

  @override
  String get adminLiveTvMapChannels => 'Poveži kanale';

  @override
  String get adminLiveTvNoTunerChannels => 'Ni najdenih kanalov sprejemnika';

  @override
  String get adminLiveTvXmltvPathHelp =>
      'Pot ali URL do datoteke XMLTV. Strežnik jo prebere in preverja, ali so na voljo posodobitve. Za ustvarjanje in posodabljanje datoteke ste odgovorni sami.';

  @override
  String adminLiveTvSdCreateAccount(String url) {
    return 'Ustvarite račun na naslovu $url';
  }

  @override
  String get adminLiveTvSdSignIn => 'Prijavite se';

  @override
  String get adminLiveTvSdLineup => 'Shema kanalov';

  @override
  String get adminLiveTvSdSelectLineup =>
      'Izberite shemo kanalov. Če na seznamu ni nobene, preverite uporabniško ime, geslo in poštno številko.';

  @override
  String get adminLiveTvGuideDays =>
      'Število dni za prenos podatkov programskega vodnika';

  @override
  String get adminLiveTvGuideDaysHelp =>
      'Več dni vam omogoča načrtovanje dlje vnaprej in ogled več oddaj v sporedu, vendar prenos traja dlje. Možnost „Samodejno“ izbere vrednost glede na število kanalov.';

  @override
  String get adminLiveTvRecordingPath => 'Privzeta pot za posnetke';

  @override
  String get adminLiveTvRecordingPathHelp =>
      'Mapa, kamor se shranjujejo posnetki. Če je polje prazno, se uporabi mapa s podatki programa na strežniku.';

  @override
  String get adminLiveTvStartWhenPossible => 'Začni, ko je mogoče';

  @override
  String get adminLiveTvStopWhenPossible => 'Ustavi, ko je mogoče';

  @override
  String get adminLiveTvMinutesBefore => 'minut prej';

  @override
  String get adminLiveTvMinutesAfter => 'minut pozneje';

  @override
  String get adminLiveTvSectionGuide => 'Podatki programskega vodnika';

  @override
  String get adminLiveTvSectionDefaultRecording =>
      'Privzete nastavitve snemanja';

  @override
  String get adminLiveTvSectionMetadata => 'Metapodatki posnetkov';

  @override
  String adminUserLastActivity(String time) {
    return 'Zadnja dejavnost: $time';
  }

  @override
  String get adminCurrentPassword => 'Trenutno geslo';

  @override
  String get adminChannelAccess => 'Dostop do kanalov';

  @override
  String get adminDeviceAccess => 'Dostop do naprav';

  @override
  String get adminDeleteFromAllLibraries => 'Vse knjižnice';

  @override
  String get adminUserDisabledBanner =>
      'Ta uporabnik je onemogočen. Če želite, da se lahko znova prijavi, izklopite možnost „Onemogočeno“ v razdelku „Dovoljenja“.';

  @override
  String get adminNewPasswordEmpty => 'Novo geslo ne sme biti prazno';

  @override
  String get adminScheduleStartBeforeEnd =>
      'Začetni čas mora biti pred končnim časom';

  @override
  String get adminDashboardAlerts => 'Opozorila';

  @override
  String get adminSessionGoHome => 'Pojdi na začetni zaslon';

  @override
  String get adminPlayMethodRemux => 'Pretvorba vsebnika';

  @override
  String get adminPlayMethodDirectStream => 'Neposredni tok';

  @override
  String get adminPlayMethodDirectPlay => 'Neposredno predvajanje';

  @override
  String get adminLogLevelTrace => 'Sledenje';

  @override
  String get adminLogLevelDebug => 'Razhroščevanje';

  @override
  String get adminLogLevelInformation => 'Informacije';

  @override
  String get adminLogLevelWarning => 'Opozorilo';

  @override
  String get adminLogLevelError => 'Napaka';

  @override
  String get adminLogLevelCritical => 'Kritično';

  @override
  String get adminLogLevelNone => 'Brez';

  @override
  String get adminActivityAllUsers => 'Vsi uporabniki';

  @override
  String adminTaskLastRan(String time, String duration) {
    return 'Nazadnje zagnano $time, trajanje: $duration.';
  }

  @override
  String get adminTaskResultFailed => 'Neuspešno';

  @override
  String get adminTaskResultCancelled => 'Preklicano';

  @override
  String get adminTaskResultAborted =>
      'Prekinjeno zaradi zaustavitve strežnika';

  @override
  String adminDurationSecondsShort(String seconds) {
    return '$seconds s';
  }

  @override
  String get adminDeleteTaskTrigger => 'Izbriši sprožilec opravila';

  @override
  String get adminDeleteTaskTriggerConfirm =>
      'Ali ste prepričani, da želite izbrisati ta sprožilec opravila?';

  @override
  String adminTaskTriggerEveryMinutes(String minutes) {
    return 'Vsakih $minutes min';
  }

  @override
  String adminTaskTriggerEveryHours(String hours) {
    return 'Vsakih $hours h';
  }

  @override
  String adminTaskMinutesValue(String minutes) {
    return '$minutes min';
  }

  @override
  String adminTaskHoursValue(String hours) {
    return '$hours h';
  }

  @override
  String get adminTimeLimitHours => 'Časovna omejitev (ure)';

  @override
  String get adminTranscodingDecodingFor => 'Omogoči strojno dekodiranje za';

  @override
  String get adminTranscodingThreadCountHelp =>
      'Največje število niti, ki jih lahko uporabi prekodiranje. Manj niti zmanjša obremenitev procesorja, vendar je lahko prepočasno za tekoče predvajanje.';

  @override
  String get adminTranscodingThreadMax => 'Največ';

  @override
  String get adminTranscodingFfmpegPath => 'Pot do FFmpeg';

  @override
  String get adminTranscodingFfmpegPathHelp =>
      'Različica FFmpeg, ki jo uporablja strežnik. Nastavi se na strežniku, ne tukaj.';

  @override
  String get adminTranscodingAudioSeek => 'Strategija previjanja zvoka';

  @override
  String get adminTranscodingAudioSeekHelp =>
      'Kako strežnik obravnava zvok, ko previjate tok HLS.';

  @override
  String get adminTranscodingTrimCopiedAudio => 'Obreži kopirani zvok';

  @override
  String get adminTranscodingTranscodeAudio => 'Prekodiraj zvok';

  @override
  String get adminResumeMinAudiobookMinutes =>
      'Najmanjši čas za nadaljevanje zvočne knjige (min)';

  @override
  String get adminResumeMinAudiobookHelp =>
      'Zvočne knjige, ustavljene pred tem časom, štejejo kot nepredvajane.';

  @override
  String get adminResumeAudiobookRemaining =>
      'Preostale minute za nadaljevanje zvočne knjige';

  @override
  String get adminResumeAudiobookRemainingHelp =>
      'Zvočne knjige, ustavljene z manj kot nastavljenim številom preostalih minut, štejejo kot predvajane.';

  @override
  String get adminBrandingSplashSection => 'Uvodni zaslon';

  @override
  String get adminBrandingSectionWebClient => 'Spletni odjemalec';

  @override
  String get adminBrandingSplashSizeHint =>
      'Slike po meri naj bodo v razmerju stranic 16:9 in velikosti vsaj 1920 × 1080.';

  @override
  String get adminNetworkingSectionServerAddress =>
      'Nastavitve naslova strežnika';

  @override
  String get adminNetworkingSectionHttps => 'Nastavitve HTTPS';

  @override
  String get adminNetworkingSectionRemoteAccess =>
      'Nastavitve oddaljenega dostopa';

  @override
  String get adminNetworkingSectionIpProtocols => 'Protokoli IP';

  @override
  String get adminNetworkingSectionDiscovery => 'Omrežno odkrivanje';

  @override
  String get adminNetworkingSectionFirewall =>
      'Nastavitve požarnega zidu in posredniškega strežnika';

  @override
  String get adminNetworkingLocalHttpPort => 'Številka lokalnih vrat HTTP';

  @override
  String get adminNetworkingLocalHttpPortHelp =>
      'Številka vrat TCP za strežnik HTTP.';

  @override
  String get adminNetworkingEnableHttpsHelp =>
      'Poslušanje na vratih HTTPS. Za delovanje mora biti nastavljeno tudi veljavno potrdilo.';

  @override
  String get adminNetworkingLocalHttpsPort => 'Številka lokalnih vrat HTTPS';

  @override
  String get adminNetworkingLocalHttpsPortHelp =>
      'Številka vrat TCP za strežnik HTTPS.';

  @override
  String get adminNetworkingBaseUrlHelp =>
      'Doda podmapo v naslov URL strežnika, na primer https://example.com/jellyfin.';

  @override
  String get adminNetworkingBindAddress => 'Veži na lokalni omrežni naslov';

  @override
  String get adminNetworkingBindAddressHelp =>
      'Preglasi lokalni naslov IP strežnika HTTP. Pustite prazno, da se veže na vse naslove. Sprememba zahteva ponovni zagon.';

  @override
  String get adminNetworkingLanNetworksHelp =>
      'Naslovi IP ali vnosi IP/omrežna maska omrežij, ki se za omejitve pasovne širine in oddaljenega dostopa obravnavajo kot lokalna. Pustite prazno, da se vsi naslovi RFC1918 obravnavajo kot lokalni.';

  @override
  String get adminNetworkingKnownProxiesHelp =>
      'Naslovi IP ali imena gostiteljev posredniških strežnikov pred tem strežnikom. Potrebno za branje glav X-Forwarded-For. Sprememba zahteva ponovni zagon.';

  @override
  String get adminNetworkingCustomCertPath => 'Pot do potrdila SSL po meri';

  @override
  String get adminNetworkingCertPathHelp =>
      'Pot do datoteke PKCS #12 s potrdilom in zasebnim ključem za TLS na domeni po meri.';

  @override
  String get adminNetworkingCertPasswordHelp =>
      'Vnesite geslo, če ga vaše potrdilo zahteva.';

  @override
  String get adminNetworkingAllowRemote =>
      'Dovoli oddaljene povezave s tem strežnikom';

  @override
  String get adminNetworkingAllowRemoteHelp =>
      'Ko je izklopljeno, so vse oddaljene povezave blokirane.';

  @override
  String get adminNetworkingRemoteIpFilterHelp =>
      'Naslovi IP ali vnosi IP/omrežna maska oddaljenih omrežij. Pustite prazno, da dovolite vse oddaljene naslove.';

  @override
  String get adminNetworkingRemoteIpFilterMode =>
      'Način filtra oddaljenih naslovov IP';

  @override
  String get adminNetworkingPublicHttpPortHelp =>
      'Javna vrata, preslikana na lokalna vrata HTTP.';

  @override
  String get adminNetworkingPublicHttpsPortHelp =>
      'Javna vrata, preslikana na lokalna vrata HTTPS.';

  @override
  String get adminNetworkingAutoDiscoveryLabel =>
      'Omogoči samodejno odkrivanje';

  @override
  String get adminNetworkingAutoDiscoveryHelp =>
      'Aplikacijam omogoča, da najdejo ta strežnik na vratih UDP 7359.';

  @override
  String get adminNetworkingSamePublishedUri =>
      'Uporabi isti objavljeni URI strežnika za notranji in zunanji dostop';

  @override
  String get adminNetworkingPublishedUri => 'Objavljeni URI strežnika';

  @override
  String get adminNetworkingPublishedUriHelp =>
      'Preglasi URI, ki ga strežnik posreduje glede na vmesnik ali naslov IP odjemalca.';

  @override
  String get adminNetworkingInternalUri => 'Notranji URI';

  @override
  String get adminNetworkingInternalUriHelp =>
      'Objavljeni URI strežnika za notranji dostop.';

  @override
  String get adminNetworkingExternalUri => 'Zunanji URI';

  @override
  String get adminNetworkingExternalUriHelp =>
      'Objavljeni URI strežnika za zunanji dostop.';

  @override
  String get adminNetworkingOtherPublishedUris =>
      'Drugi objavljeni naslovi URI';

  @override
  String get adminNetworkingOtherPublishedUrisHelp =>
      'Naslovi URI za eno podomrežje ali vmesnik, zapisani kot podomrežje=URI.';

  @override
  String get adminBackupsHelp =>
      'Ustvarite in obnovite posnetke stanja svojega strežnika. Vključujejo lahko podatkovno bazo, metapodatke, podnapise in slike predogleda pri previjanju.';

  @override
  String get adminBackupDisclaimer =>
      'Glede na velikost vaše knjižnice lahko varnostno kopiranje traja nekaj časa.';

  @override
  String get adminBackupTasksWarningTitle => 'Načrtovana opravila se izvajajo';

  @override
  String get adminBackupTasksWarning =>
      'Ustavite ta opravila ali počakajte, da se končajo, preden ustvarite varnostno kopijo.';

  @override
  String get adminBackupArchiveNotFound =>
      'Strežnik ni našel tega arhiva varnostne kopije.';

  @override
  String get adminRestoreInProgress => 'Obnovitev poteka';

  @override
  String get adminRestoreWaitingForServer =>
      'Čakanje na ponovni zagon strežnika.';

  @override
  String get adminRestoreSucceeded => 'Obnovitev končana';

  @override
  String get adminLogWatch => 'Glej';

  @override
  String get adminLogStopWatching => 'Prenehaj z gledanjem';

  @override
  String get adminPluginInstallConfirmTitle => 'Potrdite namestitev vtičnika';

  @override
  String get adminPluginInstallDisclaimer =>
      'Nameščanje vtičnika tretje osebe prinaša tveganja. Vsebuje lahko nestabilno ali zlonamerno kodo in se lahko kadar koli spremeni. Nameščajte samo vtičnike avtorjev, ki jim zaupate, in se zavedajte, kaj lahko počnejo, na primer poizvedujejo pri zunanjih storitvah, upočasnijo pregledovanje knjižnice ali dodajo opravila v ozadju.';

  @override
  String get adminGroupOverview => 'Pregled';

  @override
  String get adminGroupLibrary => 'Knjižnica';

  @override
  String get adminGroupPlayback => 'Predvajanje';

  @override
  String get adminGroupPeople => 'Osebe';

  @override
  String get adminGroupSystem => 'Sistemsko';

  @override
  String get adminAreasLabel => 'Skrbniška področja';

  @override
  String get adminPagesLabel => 'Strani';

  @override
  String get adminPageDescDashboard =>
      'Stanje strežnika, seje in nedavna dejavnost';

  @override
  String get adminPageDescAnalytics => 'Velikosti knjižnic, kodeki in formati';

  @override
  String get adminPageDescActivity => 'Vse, kar se je zgodilo na strežniku';

  @override
  String get adminPageDescTasks => 'Pregledi, čiščenja in njihovi sprožilci';

  @override
  String get adminPageDescLibraries =>
      'Mape, pregledovalniki in pridobivalniki metapodatkov';

  @override
  String get adminPageDescDisplay => 'Kako so knjižnice prikazane uporabnikom';

  @override
  String get adminPageDescMetadata => 'Privzeti jezik, država in slike';

  @override
  String get adminPageDescNfo => 'Branje in shranjevanje datotek Kodi NFO';

  @override
  String get adminPageDescLiveTv =>
      'Sprejemniki, podatki programskega vodnika in posnetki';

  @override
  String get adminPageDescTranscoding =>
      'Strojno pospeševanje, kodirniki, preslikava tonov';

  @override
  String get adminPageDescResume =>
      'Kdaj elementi štejejo kot začeti ali predvajani';

  @override
  String get adminPageDescStreaming => 'Omejitev oddaljene bitne hitrosti';

  @override
  String get adminPageDescTrickplay => 'Sličice predogleda pri previjanju';

  @override
  String get adminPageDescUsers => 'Računi, dostop in starševski nadzor';

  @override
  String get adminPageDescDevices => 'Prijavljene naprave in njihova imena';

  @override
  String get adminPageDescApiKeys => 'Ključi za aplikacije in skripte';

  @override
  String get adminPageDescSettings => 'Ime strežnika, jezik, poti, zmogljivost';

  @override
  String get adminPageDescBranding =>
      'Sporočilo ob prijavi, CSS po meri, uvodni zaslon';

  @override
  String get adminPageDescNetworking => 'Vrata, HTTPS, LAN in oddaljeni dostop';

  @override
  String get adminPageDescPlugins => 'Nameščeni vtičniki in katalog';

  @override
  String get adminPageDescRepositories => 'Od kod prihajajo vtičniki';

  @override
  String get adminPageDescBackups =>
      'Ustvarjanje in obnovitev varnostnih kopij strežnika';

  @override
  String get adminPageDescLogs => 'Dnevniške datoteke strežnika';

  @override
  String adminSearchSettingsHint(int count) {
    return 'Išči med nastavitvami ($count)';
  }

  @override
  String get adminSearchNoResults => 'Nobena nastavitev se ne ujema';

  @override
  String get adminSearchClear => 'Počisti iskanje';

  @override
  String get adminUnsavedChanges => 'Neshranjene spremembe';

  @override
  String get adminDiscard => 'Zavrzi';

  @override
  String get adminLeaveTitle => 'Želite zavreči neshranjene spremembe?';

  @override
  String get adminLeaveMessage => 'Spremembe na tej strani še niso shranjene.';

  @override
  String get adminKeepEditing => 'Nadaljuj z urejanjem';

  @override
  String get adminDashboardLoadFailed =>
      'Nadzorne plošče ni bilo mogoče naložiti';

  @override
  String get adminMediaOverview => 'Pregled medijev';

  @override
  String get adminMediaTotalsError =>
      'Skupnih vrednosti predstavnosti strežnika ni bilo mogoče naložiti.';

  @override
  String get adminMediaOverviewSubtitle =>
      'Hitro branje o tem, koliko vsebine je na tem strežniku.';

  @override
  String adminPluginUpdatesAvailable(int count) {
    return 'Na voljo posodobitve vtičnikov: $count';
  }

  @override
  String adminPluginsRequiringRestart(int count) {
    return 'Vtičniki, ki zahtevajo ponovni zagon: $count';
  }

  @override
  String adminFailedScheduledTasks(int count) {
    return 'Neuspešna načrtovana opravila: $count';
  }

  @override
  String get analyticsMediaDistribution => 'Distribucija medijev';

  @override
  String get analyticsVideoCodecs => 'Video kodeki';

  @override
  String get analyticsAudioCodecs => 'Avdio kodeki';

  @override
  String get analyticsContainers => 'Zabojniki';

  @override
  String get analyticsTopGenres => 'Najboljši žanri';

  @override
  String get analyticsReleaseYears => 'Leta izdaje';

  @override
  String get analyticsContentRatings => 'Ocene vsebine';

  @override
  String get analyticsRuntimeBuckets => 'Vedra izvajalnega časa';

  @override
  String get analyticsFileFormats => 'Formati datotek';

  @override
  String get analyticsNoData => 'Podatki niso na voljo.';

  @override
  String get adminServerInfo => 'Informacije o strežniku';

  @override
  String get adminRestartPending => 'Ponovni zagon čaka';

  @override
  String get adminServerPaths => 'Poti strežnika';

  @override
  String get adminServerActions => 'Dejanja strežnika';

  @override
  String get adminRestartServer => 'Ponovno zaženite strežnik';

  @override
  String get adminShutdownServer => 'Zaustavitev strežnika';

  @override
  String get adminLibraryScanStarted => 'Skeniranje knjižnice se je začelo';

  @override
  String errorGeneric(String error) {
    return 'Napaka: $error';
  }

  @override
  String get adminServerRebootInProgress => 'Poteka ponovni zagon strežnika';

  @override
  String get adminServerRebootMessage =>
      'Poteka ponovni zagon strežnika, znova zaženite Moonfin';

  @override
  String get adminActiveSessions => 'Aktivne seje';

  @override
  String get adminSessionsLoadFailed => 'Nalaganje sej ni uspelo';

  @override
  String get adminNoActiveSessions => 'Ni aktivnih sej';

  @override
  String get adminRecentActivity => 'Nedavna dejavnost';

  @override
  String get adminNoRecentActivity => 'Ni nedavne dejavnosti';

  @override
  String adminCommandFailed(String error) {
    return 'Ukaz ni uspel: $error';
  }

  @override
  String get adminSendMessage => 'Pošlji sporočilo';

  @override
  String get adminMessageTextHint => 'Besedilo sporočila';

  @override
  String get adminSetVolume => 'Nastavite glasnost';

  @override
  String get sessionPrev => 'Prejšnji';

  @override
  String get sessionRewind => 'Previjanje nazaj';

  @override
  String get sessionForward => 'Naprej';

  @override
  String get sessionNext => 'Naslednji';

  @override
  String get sessionVolumeDown => 'Glas. –';

  @override
  String get sessionVolumeUp => 'Glas. +';

  @override
  String get uhd4k => '4K';

  @override
  String get nowPlaying => 'Zdaj se predvaja';

  @override
  String get volume => 'Glasnost';

  @override
  String get actions => 'Dejanja';

  @override
  String get videoCodec => 'Video kodek';

  @override
  String get audioCodec => 'Avdio kodek';

  @override
  String get hwAccel => 'Strojno pospeševanje';

  @override
  String get completion => 'Dokončanje';

  @override
  String get adminClearDates => 'Jasni datumi';

  @override
  String get adminActivitySeverityAll => 'Vse stopnje resnosti';

  @override
  String get adminActivityDateRange => 'Časovno obdobje';

  @override
  String adminActivityLoadFailed(String error) {
    return 'Dnevnika dejavnosti ni bilo mogoče naložiti: $error';
  }

  @override
  String get adminNoActivityEntries => 'Ni vnosov dejavnosti';

  @override
  String get adminEditDeviceName => 'Uredi ime naprave';

  @override
  String get adminCustomName => 'Ime po meri';

  @override
  String get adminDeviceNameUpdated => 'Ime naprave posodobljeno';

  @override
  String adminDeviceUpdateFailed(String error) {
    return 'Naprave ni bilo mogoče posodobiti: $error';
  }

  @override
  String get adminDeleteDevice => 'Izbriši napravo';

  @override
  String get adminDeviceDeleted => 'Naprava izbrisana';

  @override
  String adminDeviceDeleteFailed(String error) {
    return 'Naprave ni bilo mogoče izbrisati: $error';
  }

  @override
  String adminRemoveDeviceConfirm(String name) {
    return 'Ali želite odstraniti napravo »$name«? Uporabnik se bo moral na tej napravi znova prijaviti.';
  }

  @override
  String get adminDeleteAllDevices => 'Izbriši vse naprave';

  @override
  String adminDeleteAllDevicesConfirm(int count) {
    return 'Ali želite odstraniti $count naprav? Prizadeti uporabniki se bodo morali znova prijaviti. To ne vpliva na vašo trenutno napravo.';
  }

  @override
  String get adminDevicesDeletedAll => 'Naprave odstranjene';

  @override
  String adminDevicesDeletedPartial(int count) {
    return 'Nekatere naprave so odstranjene, $count jih ni bilo mogoče odstraniti.';
  }

  @override
  String get adminDevicesLoadFailed => 'Nalaganje naprav ni uspelo';

  @override
  String get adminSearchDevices => 'Iskanje naprav';

  @override
  String get adminThisDevice => 'Ta naprava';

  @override
  String get adminEditName => 'Uredi ime';

  @override
  String get adminLibrariesLoadFailed => 'Nalaganje knjižnic ni uspelo';

  @override
  String get adminNoLibraries => 'Nobena knjižnica ni konfigurirana';

  @override
  String get adminScanAllLibraries => 'Preglej vse knjižnice';

  @override
  String get adminAddLibrary => 'Dodaj knjižnico';

  @override
  String adminScanFailed(String error) {
    return 'Pregleda ni bilo mogoče zagnati: $error';
  }

  @override
  String get adminRenameLibrary => 'Preimenuj knjižnico';

  @override
  String get adminNewName => 'Novo ime';

  @override
  String adminLibraryRenamed(String name) {
    return 'Knjižnica je preimenovana v »$name«';
  }

  @override
  String adminRenameFailed(String error) {
    return 'Preimenovanje ni uspelo: $error';
  }

  @override
  String get adminDeleteLibrary => 'Izbriši knjižnico';

  @override
  String adminLibraryDeleted(String name) {
    return 'Knjižnica »$name« je izbrisana';
  }

  @override
  String adminLibraryDeleteFailed(String error) {
    return 'Knjižnice ni bilo mogoče izbrisati: $error';
  }

  @override
  String adminAddPathFailed(String error) {
    return 'Poti ni bilo mogoče dodati: $error';
  }

  @override
  String get adminRemovePath => 'Odstrani pot';

  @override
  String adminRemovePathConfirm(String path) {
    return 'Ali želite odstraniti »$path« iz te knjižnice?';
  }

  @override
  String adminRemovePathFailed(String error) {
    return 'Poti ni bilo mogoče odstraniti: $error';
  }

  @override
  String get adminLibraryLoadFailed => 'Nalaganje knjižnice ni uspelo';

  @override
  String get adminNoMediaPaths => 'Nobena konfigurirana pot medija';

  @override
  String get adminAddPath => 'Dodaj pot';

  @override
  String get adminBrowseFilesystem =>
      'Brskanje po datotečnem sistemu strežnika:';

  @override
  String get adminPreferredMetadataLanguage => 'Prednostni jezik metapodatkov';

  @override
  String get adminMetadataLanguageHint => 'npr. en, de, fr';

  @override
  String get adminMetadataCountryCode => 'Koda države metapodatkov';

  @override
  String get adminMetadataCountryHint => 'npr. ZDA, DE, FR';

  @override
  String get adminLibraryTabPaths => 'Poti';

  @override
  String get adminLibraryTabOptions => 'Možnosti';

  @override
  String get adminLibraryTabDownloaders => 'Prenosniki';

  @override
  String get adminLibMetadataSavers => 'Shranjevalniki metapodatkov';

  @override
  String get adminLibSubtitleDownloaders => 'Prenosniki podnapisov';

  @override
  String get adminLibLyricDownloaders => 'Prenosniki besedil';

  @override
  String adminLibMetadataDownloadersFor(String type) {
    return 'Prenosniki metapodatkov: $type';
  }

  @override
  String adminLibImageFetchersFor(String type) {
    return 'Pridobivalniki slik: $type';
  }

  @override
  String get adminLibNoDownloaders =>
      'Ta strežnik za to vrsto knjižnice ne ponuja nobenih prenosnikov.';

  @override
  String get adminLibrarySectionGeneral => 'Splošno';

  @override
  String get adminLibrarySectionMetadata => 'Metapodatki';

  @override
  String get adminLibrarySectionEmbedded => 'Vgrajeni podatki';

  @override
  String get adminLibrarySectionSubtitles => 'Podnapisi';

  @override
  String get adminLibrarySectionImages => 'Slike';

  @override
  String get adminLibrarySectionSeries => 'Serije';

  @override
  String get adminLibrarySectionMusic => 'Glasba';

  @override
  String get adminLibrarySectionMovies => 'Filmi';

  @override
  String get adminLibRealtimeMonitor => 'Omogoči spremljanje v realnem času';

  @override
  String get adminLibRealtimeMonitorHint =>
      'Zaznaj spremembe datotek in jih samodejno obdelaj.';

  @override
  String get adminLibEnablePhotos => 'Prikaži fotografije';

  @override
  String get adminLibSaveLocalMetadata =>
      'Shrani slikovno gradivo v predstavnostne mape';

  @override
  String get adminLibRefreshInterval => 'Samodejno osveževanje metapodatkov';

  @override
  String get adminLibRefreshNever => 'Nikoli';

  @override
  String get adminLibDefault => 'Privzeto';

  @override
  String get adminLibDisplayTitle => 'Prikaz';

  @override
  String get adminLibDisplaySection => 'Prikaz knjižnice';

  @override
  String get adminLibFolderView =>
      'Prikaži pogled map z navadnimi predstavnostnimi mapami';

  @override
  String get adminLibSpecialsInSeasons =>
      'Prikaži posebne epizode v sezonah, v katerih so bile predvajane';

  @override
  String get adminLibGroupMovies => 'Združi filme v zbirke';

  @override
  String get adminLibGroupShows => 'Združi serije v zbirke';

  @override
  String get adminLibExternalSuggestions =>
      'Prikaži zunanjo vsebino med predlogi';

  @override
  String get adminLibDateAddedSection => 'Ravnanje z datumom dodajanja';

  @override
  String get adminLibDateAddedLabel => 'Uporabi datum dodajanja iz';

  @override
  String get adminLibDateAddedImport => 'Datum pregleda v knjižnico';

  @override
  String get adminLibDateAddedFile => 'Datum nastanka datoteke';

  @override
  String get adminLibMetadataTitle => 'Metapodatki in slike';

  @override
  String get adminLibMetadataLangSection => 'Prednostni jezik metapodatkov';

  @override
  String get adminLibChaptersSection => 'Poglavja';

  @override
  String get adminLibDummyChapterDuration =>
      'Trajanje nadomestnih poglavij (sekunde)';

  @override
  String get adminLibDummyChapterDurationHint =>
      'Dolžina poglavij, ustvarjenih za vsebine, ki jih nimajo. Nastavite na 0, da to onemogočite.';

  @override
  String get adminLibChapterImageResolution => 'Ločljivost slik poglavij';

  @override
  String get adminLibNfoTitle => 'Nastavitve NFO';

  @override
  String get adminLibNfoHelp =>
      'Metapodatki NFO so združljivi s Kodi in podobnimi odjemalci. Nastavitve veljajo za vse knjižnice, ki shranjujejo metapodatke NFO.';

  @override
  String get adminLibKodiUser =>
      'Uporabnik, za katerega se v datotekah NFO shranjujejo podatki o gledanju';

  @override
  String get adminLibSaveImagePaths => 'Shrani poti do slik v datoteke NFO';

  @override
  String get adminLibPathSubstitution =>
      'Omogoči zamenjavo poti za poti do slik v NFO';

  @override
  String get adminLibExtraThumbs =>
      'Kopiraj slike extrafanart v mapo extrathumbs';

  @override
  String get adminLibNone => 'Brez';

  @override
  String adminLibRefreshDays(int days) {
    return '$days dni';
  }

  @override
  String get adminLibEmbeddedTitles => 'Uporabi vgrajene naslove';

  @override
  String get adminLibEmbeddedExtrasTitles =>
      'Uporabi vgrajene naslove za dodatke';

  @override
  String get adminLibEmbeddedEpisodeInfos =>
      'Uporabi vgrajene podatke o epizodah';

  @override
  String get adminLibAllowEmbeddedSubtitles => 'Dovoli vgrajene podnapise';

  @override
  String get adminLibEmbeddedAllowAll => 'Dovoli vse';

  @override
  String get adminLibEmbeddedAllowText => 'Samo besedilne';

  @override
  String get adminLibEmbeddedAllowImage => 'Samo slikovne';

  @override
  String get adminLibEmbeddedAllowNone => 'Brez';

  @override
  String get adminLibSkipIfEmbeddedSubs =>
      'Preskoči prenos, če so prisotni vgrajeni podnapisi';

  @override
  String get adminLibSkipIfAudioMatches =>
      'Preskoči prenos, če se zvočna sled ujema z jezikom prenosa';

  @override
  String get adminLibRequirePerfectMatch =>
      'Zahtevaj popolno ujemanje podnapisov';

  @override
  String get adminLibSaveSubtitlesWithMedia =>
      'Shrani podnapise v predstavnostne mape';

  @override
  String get adminLibChapterImageExtraction => 'Izlušči slike poglavij';

  @override
  String get adminLibChapterImagesDuringScan =>
      'Izlušči slike poglavij med pregledom knjižnice';

  @override
  String get adminLibTrickplayExtraction => 'Omogoči luščenje slik trickplay';

  @override
  String get adminLibTrickplayDuringScan =>
      'Izlušči slike trickplay med pregledom knjižnice';

  @override
  String get adminLibSaveTrickplayWithMedia =>
      'Shrani slike trickplay v predstavnostne mape';

  @override
  String get adminLibAutomaticSeriesGrouping =>
      'Samodejno združi serije, ki so razpršene po več mapah';

  @override
  String get adminLibSeasonZeroName => 'Prikazano ime ničte sezone';

  @override
  String get adminLibLufsScan =>
      'Omogoči pregled LUFS za normalizacijo glasnosti';

  @override
  String get adminLibPreferNonstandardArtist =>
      'Prednostno uporabi nestandardno oznako izvajalcev';

  @override
  String get adminLibAutoAddToCollection => 'Samodejno dodajaj filme v zbirke';

  @override
  String get adminLibraryNameRequired => 'Zahtevano je ime knjižnice';

  @override
  String adminLibraryCreateFailed(String error) {
    return 'Knjižnice ni bilo mogoče ustvariti: $error';
  }

  @override
  String get adminLibraryName => 'Ime knjižnice';

  @override
  String get adminSelectedPaths => 'Izbrane poti:';

  @override
  String get adminCreateLibrary => 'Ustvari knjižnico';

  @override
  String get paths => 'Poti:';

  @override
  String get adminDisableUser => 'Onemogoči uporabnika';

  @override
  String get adminEnableUser => 'Omogoči uporabnika';

  @override
  String adminDisableUserConfirm(String name) {
    return 'Ali želite onemogočiti uporabnika $name? Ne bo se mogel prijaviti.';
  }

  @override
  String adminEnableUserConfirm(String name) {
    return 'Ali želite omogočiti uporabnika $name? Znova se bo lahko prijavil.';
  }

  @override
  String adminUserDisabled(String name) {
    return 'Uporabnik »$name« je onemogočen';
  }

  @override
  String adminUserEnabled(String name) {
    return 'Uporabnik »$name« je omogočen';
  }

  @override
  String adminUserPolicyUpdateFailed(String error) {
    return 'Pravilnika uporabnika ni bilo mogoče posodobiti: $error';
  }

  @override
  String get adminUsersLoadFailed => 'Uporabnikov ni bilo mogoče naložiti';

  @override
  String get adminSearchUsers => 'Iskanje uporabnikov';

  @override
  String get adminEditUser => 'Uredi uporabnika';

  @override
  String get adminAddUser => 'Dodaj uporabnika';

  @override
  String adminUserCreateFailed(String error) {
    return 'Uporabnika ni bilo mogoče ustvariti: $error';
  }

  @override
  String get adminCreateUser => 'Ustvari uporabnika';

  @override
  String get adminPasswordOptional => 'Geslo (neobvezno)';

  @override
  String get adminUsernameRequired => 'Uporabniško ime ne sme biti prazno';

  @override
  String adminSaveFailed(String error) {
    return 'Shranjevanje ni uspelo: $error';
  }

  @override
  String get adminPasswordsMismatch => 'Gesli se ne ujemata';

  @override
  String adminFailed(String error) {
    return 'Ni uspelo: $error';
  }

  @override
  String get adminUserLoadFailed => 'Uporabnika ni bilo mogoče naložiti';

  @override
  String get adminDeleteUser => 'Izbriši uporabnika';

  @override
  String get admin => 'skrbnik';

  @override
  String get adminFullAccessWarning =>
      'Administratorji imajo popoln dostop do strežnika. Dodelite previdno.';

  @override
  String get administrator => 'Skrbnik';

  @override
  String get adminHiddenUser => 'Skrit uporabnik';

  @override
  String get adminAllowMediaPlayback => 'Dovoli predvajanje medijev';

  @override
  String get adminAllowAudioTranscoding => 'Dovoli prekodiranje zvoka';

  @override
  String get adminAllowVideoTranscoding => 'Dovoli video prekodiranje';

  @override
  String get adminAllowRemuxing => 'Dovoli ponovno muksiranje';

  @override
  String get adminForceRemoteTranscoding =>
      'Vsili prekodiranje oddaljenega vira';

  @override
  String get adminAllowContentDownloading => 'Dovoli prenos vsebine';

  @override
  String get adminAllowPublicSharing => 'Dovoli javno skupno rabo';

  @override
  String get adminAllowRemoteControl =>
      'Dovoli daljinsko upravljanje drugih uporabnikov';

  @override
  String get adminAllowSharedDeviceControl => 'Dovoli skupni nadzor naprave';

  @override
  String get adminAllowRemoteAccess => 'Dovoli oddaljeni dostop';

  @override
  String get adminLeaveEmptyNoLimit => 'Pustite prazno, če ni omejitve';

  @override
  String get adminMaxActiveSessions => 'Največ aktivnih sej';

  @override
  String get adminAllowLiveTvAccess => 'Dovoli dostop do TV v živo';

  @override
  String get adminAllowLiveTvManagement => 'Dovoli upravljanje TV v živo';

  @override
  String get adminAllowCollectionManagement => 'Dovoli upravljanje zbirke';

  @override
  String get adminAllowSubtitleManagement => 'Dovoli upravljanje podnapisov';

  @override
  String get adminAllowLyricManagement => 'Dovoli upravljanje besedil';

  @override
  String get adminEnableAllLibraryAccess => 'Omogoči dostop do vseh knjižnic';

  @override
  String get adminChangePassword => 'Spremeni geslo';

  @override
  String get adminNewPassword => 'Novo geslo';

  @override
  String get adminConfirmPassword => 'Potrdite geslo';

  @override
  String get adminSetPassword => 'Nastavite geslo';

  @override
  String get adminResetPassword => 'Ponastavi geslo';

  @override
  String get adminPasswordReset => 'Ponastavitev gesla';

  @override
  String get adminPasswordUpdated => 'Geslo posodobljeno';

  @override
  String get adminUserSettings => 'Uporabniške nastavitve';

  @override
  String get adminLibraryAccess => 'Dostop do knjižnice';

  @override
  String get adminEnableAllDevices => 'Omogoči dostop do vseh naprav';

  @override
  String get adminEnableAllChannels => 'Omogoči dostop do vseh kanalov';

  @override
  String get adminParentalControl => 'Starševski nadzor';

  @override
  String get adminMaxParentalRating => 'Najvišja dovoljena starševska ocena';

  @override
  String get adminMaxParentalRatingHint =>
      'Vsebina z višjo oceno bo temu uporabniku skrita.';

  @override
  String get adminParentalRatingNone => 'Brez';

  @override
  String get adminBlockUnratedItems =>
      'Blokiraj elemente brez ocene ali z neprepoznano oceno';

  @override
  String get adminUnratedBook => 'Knjige';

  @override
  String get adminUnratedChannelContent => 'Kanali';

  @override
  String get adminUnratedLiveTvChannel => 'TV v živo';

  @override
  String get adminUnratedMovie => 'Filmi';

  @override
  String get adminUnratedMusic => 'Glasba';

  @override
  String get adminUnratedTrailer => 'Napovedniki';

  @override
  String get adminUnratedSeries => 'Serije';

  @override
  String get adminAccessSchedules => 'Urniki dostopa';

  @override
  String get adminAccessSchedulesHint =>
      'Dovoli dostop samo med spodaj načrtovanimi časi. Če urnik ni nastavljen, je dostop dovoljen ves dan.';

  @override
  String get adminAddSchedule => 'Dodaj urnik';

  @override
  String get adminScheduleDay => 'Dan';

  @override
  String get adminScheduleStart => 'Začetek';

  @override
  String get adminScheduleEnd => 'Konec';

  @override
  String get adminDayEveryday => 'Vsak dan';

  @override
  String get adminDayWeekday => 'Delovnik';

  @override
  String get adminDayWeekend => 'Vikend';

  @override
  String get adminDaySunday => 'Nedelja';

  @override
  String get adminDayMonday => 'Ponedeljek';

  @override
  String get adminDayTuesday => 'Torek';

  @override
  String get adminDayWednesday => 'Sreda';

  @override
  String get adminDayThursday => 'Četrtek';

  @override
  String get adminDayFriday => 'Petek';

  @override
  String get adminDaySaturday => 'Sobota';

  @override
  String get adminAllowedTags => 'Dovoljene oznake';

  @override
  String get adminAllowedTagsHint =>
      'Prikazana je samo vsebina s temi oznakami. Pustite prazno, če želite dovoliti vse.';

  @override
  String get adminBlockedTags => 'Blokirane oznake';

  @override
  String get adminBlockedTagsHint =>
      'Vsebina s temi oznakami bo temu uporabniku skrita.';

  @override
  String get adminAddTag => 'Dodaj oznako';

  @override
  String get adminAuthProvider => 'Ponudnik overjanja';

  @override
  String get adminPasswordResetProvider => 'Ponudnik ponastavitve gesla';

  @override
  String get adminLoginAttemptsBeforeLockout =>
      'Največje število neuspelih prijav pred zaklepom';

  @override
  String get adminLoginAttemptsHint =>
      'Nastavite 0 za privzeto vrednost ali -1, da zaklep onemogočite.';

  @override
  String get adminSyncPlayAccess => 'Dostop do SyncPlay';

  @override
  String get adminSyncPlayCreateAndJoin =>
      'Dovoli ustvarjanje skupin in pridruževanje';

  @override
  String get adminSyncPlayJoin => 'Dovoli pridruževanje skupinam';

  @override
  String get adminSyncPlayNone => 'Brez dostopa';

  @override
  String get adminContentDeletionFolders => 'Dovoli brisanje vsebine iz';

  @override
  String get adminResetPasswordWarning =>
      'To bo odstranilo geslo. Uporabnik se bo lahko prijavil brez gesla.';

  @override
  String adminServerReturnedHttp(int status) {
    return 'Strežnik je vrnil HTTP $status';
  }

  @override
  String adminDeleteUserConfirm(String name) {
    return 'Ali ste prepričani, da želite izbrisati uporabnika $name?';
  }

  @override
  String adminUserDeleted(String name) {
    return 'Uporabnik »$name« je izbrisan';
  }

  @override
  String adminUserDeleteFailed(String error) {
    return 'Uporabnika ni bilo mogoče izbrisati: $error';
  }

  @override
  String get adminCreateApiKey => 'Ustvari ključ API';

  @override
  String get adminAppName => 'Ime aplikacije';

  @override
  String get adminApiKeyCreated => 'API ključ ustvarjen';

  @override
  String get adminApiKeyCreatedNoToken =>
      'Ključ je bil uspešno ustvarjen. Strežnik ni vrnil žetona. Preverite ključe API strežnika.';

  @override
  String get adminKeyCopied => 'Ključ je kopiran v odložišče';

  @override
  String adminApiKeyCreateFailed(String error) {
    return 'Ključa ni bilo mogoče ustvariti: $error';
  }

  @override
  String get adminKeyTokenMissing => 'V odgovoru strežnika manjka žeton ključa';

  @override
  String get adminRevokeApiKey => 'Prekliči ključ API';

  @override
  String adminRevokeKeyConfirm(String name) {
    return 'Ali želite preklicati ključ za $name?';
  }

  @override
  String get adminApiKeyRevoked => 'Ključ API preklican';

  @override
  String adminApiKeyRevokeFailed(String error) {
    return 'Ključa ni bilo mogoče preklicati: $error';
  }

  @override
  String get adminApiKeysLoadFailed => 'Ključev API ni bilo mogoče naložiti';

  @override
  String get adminApiKeysTitle => 'API ključi';

  @override
  String get adminCreateKey => 'Ustvari ključ';

  @override
  String get adminNoApiKeys => 'Ni ključev API-ja';

  @override
  String get adminUnknownApp => 'Neznana aplikacija';

  @override
  String adminApiKeyTokenCreated(String token, String created) {
    return 'Žeton: $token\\nUstvarjeno: $created';
  }

  @override
  String get adminBackupOptionsTitle => 'Ustvari varnostno kopijo';

  @override
  String get adminBackupDatabase => 'Zbirka podatkov';

  @override
  String get adminBackupDatabaseAlways => 'Vedno vključeno';

  @override
  String get adminBackupMetadata => 'Metapodatki';

  @override
  String get adminBackupSubtitles => 'Podnapisi';

  @override
  String get adminBackupTrickplay => 'Slike trickplay';

  @override
  String get adminCreatingBackup => 'Ustvarjanje varnostne kopije ...';

  @override
  String get adminBackupCreated =>
      'Varnostna kopija je bila uspešno ustvarjena';

  @override
  String adminBackupCreateFailed(String error) {
    return 'Varnostne kopije ni bilo mogoče ustvariti: $error';
  }

  @override
  String get adminBackupPathMissing =>
      'V odgovoru strežnika manjka varnostna pot';

  @override
  String adminBackupManifest(String name) {
    return 'Manifest: $name';
  }

  @override
  String adminManifestLoadFailed(String error) {
    return 'Manifesta ni bilo mogoče naložiti: $error';
  }

  @override
  String get adminConfirmRestore => 'Potrdite obnovitev';

  @override
  String get adminRestoringBackup => 'Obnavljanje varnostne kopije ...';

  @override
  String adminRestoreFailed(String error) {
    return 'Varnostne kopije ni bilo mogoče obnoviti: $error';
  }

  @override
  String get adminBackupsLoadFailed => 'Nalaganje varnostnih kopij ni uspelo';

  @override
  String get adminCreateBackup => 'Ustvari varnostno kopijo';

  @override
  String get adminNoBackups => 'Ni varnostnih kopij';

  @override
  String get adminViewDetails => 'Poglej podrobnosti';

  @override
  String get restore => 'Obnovi';

  @override
  String get adminLogsLoadFailed =>
      'Dnevnikov strežnika ni bilo mogoče naložiti';

  @override
  String get adminNoLogFiles => 'Ni najdenih dnevniških datotek';

  @override
  String get adminLogCopied => 'Dnevnik kopiran v odložišče';

  @override
  String get adminSaveLogFile => 'Shrani dnevniško datoteko';

  @override
  String adminSavedTo(String path) {
    return 'Shranjeno v $path';
  }

  @override
  String adminFileSaveFailed(String error) {
    return 'Datoteke ni bilo mogoče shraniti: $error';
  }

  @override
  String adminLogFileLoadFailed(String fileName) {
    return 'Ni bilo mogoče naložiti $fileName';
  }

  @override
  String get adminSearchInLog => 'Iskanje v dnevniku';

  @override
  String get adminNoMatchingLines => 'Ni ustreznih vrstic';

  @override
  String adminTasksLoadFailed(String error) {
    return 'Opravil ni bilo mogoče naložiti: $error';
  }

  @override
  String get adminNoScheduledTasks => 'Ni načrtovanih opravil';

  @override
  String get adminNoTasksMatchFilter =>
      'Nobeno opravilo se ne ujema s trenutnim filtrom';

  @override
  String adminTaskStartFailed(String error) {
    return 'Opravila ni bilo mogoče zagnati: $error';
  }

  @override
  String adminTaskStopFailed(String error) {
    return 'Opravila ni bilo mogoče ustaviti: $error';
  }

  @override
  String adminTaskLoadFailed(String error) {
    return 'Opravila ni bilo mogoče naložiti: $error';
  }

  @override
  String get adminRunNow => 'Zaženi zdaj';

  @override
  String adminTriggerRemoveFailed(String error) {
    return 'Sprožilca ni bilo mogoče odstraniti: $error';
  }

  @override
  String adminTriggerAddFailed(String error) {
    return 'Sprožilca ni bilo mogoče dodati: $error';
  }

  @override
  String get adminLastExecution => 'Zadnja usmrtitev';

  @override
  String get adminTriggers => 'Sprožilci';

  @override
  String get adminAddTrigger => 'Dodaj sprožilec';

  @override
  String get adminNoTriggers => 'Ni konfiguriranih sprožilcev';

  @override
  String get adminTriggerType => 'Vrsta sprožilca';

  @override
  String get adminNoLimit => 'Brez omejitev';

  @override
  String adminHours(String hours) {
    return '$hours ur';
  }

  @override
  String get adminDayOfWeek => 'Dan v tednu';

  @override
  String get adminSearchPlugins => 'Iskanje vtičnikov ...';

  @override
  String adminPluginToggleFailed(String error) {
    return 'Vtičnika ni bilo mogoče preklopiti: $error';
  }

  @override
  String get adminUninstallPlugin => 'Odstrani vtičnik';

  @override
  String adminUninstallPluginConfirm(String name) {
    return 'Ali ste prepričani, da želite odstraniti »$name«?';
  }

  @override
  String adminPluginUninstallFailed(String error) {
    return 'Vtičnika ni bilo mogoče odstraniti: $error';
  }

  @override
  String adminPackageInstallFailed(String error) {
    return 'Paketa ni bilo mogoče namestiti: $error';
  }

  @override
  String adminPluginUpdateFailed(String error) {
    return 'Posodobitve ni bilo mogoče namestiti: $error';
  }

  @override
  String adminPluginsLoadFailed(String error) {
    return 'Vtičnikov ni bilo mogoče naložiti: $error';
  }

  @override
  String get adminNoPluginsMatchSearch =>
      'Noben vtičnik ne ustreza vašemu iskanju';

  @override
  String get adminNoPluginsInstalled => 'Ni nameščenih vtičnikov';

  @override
  String adminInstallUpdate(String version) {
    return 'Namesti posodobitev (v$version)';
  }

  @override
  String adminCatalogLoadFailed(String error) {
    return 'Kataloga ni bilo mogoče naložiti: $error';
  }

  @override
  String get adminNoPackagesMatchSearch =>
      'Noben paket ne ustreza vašemu iskanju';

  @override
  String get adminNoPackagesAvailable => 'Na voljo ni nobenih paketov';

  @override
  String get adminExperimentalIntegration => 'Eksperimentalna integracija';

  @override
  String get adminExperimentalWarning =>
      'Integracija nastavitev vtičnika je še poskusna. Nekatere strani z nastavitvami morda ne bodo pravilno upodobljene.';

  @override
  String get continueAction => 'Nadaljuj';

  @override
  String adminPluginRemoveAfterRestart(String name) {
    return '»$name« bo odstranjen po ponovnem zagonu strežnika';
  }

  @override
  String adminUninstallFailed(String error) {
    return 'Odstranitev ni uspela: $error';
  }

  @override
  String adminPluginUpdating(String name, String version) {
    return 'Posodabljanje »$name« na v$version...';
  }

  @override
  String adminPluginLoadFailed(String error) {
    return 'Vtičnika ni bilo mogoče naložiti: $error';
  }

  @override
  String get adminPluginNotFound => 'Vtičnika ni bilo mogoče najti';

  @override
  String adminPluginVersion(String version) {
    return 'Različica $version';
  }

  @override
  String get adminEnablePlugin => 'Omogoči vtičnik';

  @override
  String get adminPluginSettingsPage => 'Stran z nastavitvami vtičnika';

  @override
  String get adminRevisionHistory => 'Zgodovina revizij';

  @override
  String get adminNoChangelog => 'Dnevnik sprememb ni na voljo.';

  @override
  String get adminRemoveRepository => 'Odstrani repozitorij';

  @override
  String adminRemoveRepositoryConfirm(String name) {
    return 'Ali ste prepričani, da želite odstraniti »$name«?';
  }

  @override
  String adminRepositoriesSaveFailed(String error) {
    return 'Repozitorijev ni bilo mogoče shraniti: $error';
  }

  @override
  String adminRepositoriesLoadFailed(String error) {
    return 'Repozitorijev ni bilo mogoče naložiti: $error';
  }

  @override
  String get adminRepositoryNameHint => 'npr. Jellyfin Stable';

  @override
  String get adminRepositoryUrl => 'URL skladišča';

  @override
  String get adminAddEntry => 'Dodaj vnos';

  @override
  String get adminInvalidUrl => 'Neveljaven URL';

  @override
  String adminPluginSettingsLoadFailed(String error) {
    return 'Nastavitev vtičnika ni mogoče naložiti: $error';
  }

  @override
  String adminCouldNotOpenUrl(String uri) {
    return 'Ni bilo mogoče odpreti $uri';
  }

  @override
  String get adminOpenInBrowser => 'Odpri v brskalniku';

  @override
  String get adminOpenExternally => 'Odprto navzven';

  @override
  String get adminGeneralSettings => 'Splošne nastavitve';

  @override
  String get adminServerName => 'Ime strežnika';

  @override
  String get adminPreferredMetadataCountry => 'Prednostna država metapodatkov';

  @override
  String get adminCachePath => 'Pot predpomnilnika';

  @override
  String get adminMetadataPath => 'Pot do metapodatkov';

  @override
  String get adminLibraryScanConcurrency => 'Sočasnost skeniranja knjižnice';

  @override
  String get adminParallelImageEncodingLimit =>
      'Omejitev vzporednega kodiranja slike';

  @override
  String get adminSlowResponseThreshold => 'Prag počasnega odziva (ms)';

  @override
  String get adminBrandingLoadFailed =>
      'Nastavitev blagovne znamke ni bilo mogoče naložiti';

  @override
  String get adminLoginDisclaimer => 'Zavrnitev odgovornosti za prijavo';

  @override
  String get adminLoginDisclaimerHint =>
      'HTML prikazan pod obrazcem za prijavo';

  @override
  String get adminCustomCss => 'CSS po meri';

  @override
  String get adminCustomCssHint => 'CSS po meri, uporabljen za spletni vmesnik';

  @override
  String get adminEnableSplashScreen => 'Omogoči začetni zaslon';

  @override
  String get adminStreamingLoadFailed =>
      'Nastavitev pretakanja ni bilo mogoče naložiti';

  @override
  String get adminStreamingDescription =>
      'Nastavite globalne omejitve bitne hitrosti pretakanja za oddaljene povezave.';

  @override
  String get adminRemoteBitrateLimitMbps =>
      'Omejitev bitne hitrosti oddaljenega odjemalca (Mb/s)';

  @override
  String get adminLeaveEmptyForUnlimited => 'Pustite prazno ali 0 za neomejeno';

  @override
  String get adminPlaybackLoadFailed =>
      'Nalaganje nastavitev predvajanja ni uspelo';

  @override
  String get adminHardwareAcceleration => 'Strojno pospeševanje';

  @override
  String get adminVaapiDevice => 'Naprava VA-API';

  @override
  String get adminEnableHardwareEncoding => 'Omogoči strojno kodiranje';

  @override
  String get adminEnableHardwareDecoding =>
      'Omogoči dekodiranje strojne opreme za:';

  @override
  String get adminEncodingThreads => 'Kodiranje niti';

  @override
  String get adminAutomatic => '0 = samodejno';

  @override
  String get adminTranscodingTempPath => 'Začasna pot prekodiranja';

  @override
  String get adminEnableFallbackFont => 'Omogoči nadomestno pisavo';

  @override
  String get adminFallbackFontPath => 'Nadomestna pot pisave';

  @override
  String get adminAllowSegmentDeletion => 'Dovoli brisanje segmenta';

  @override
  String get adminSegmentKeepSeconds => 'Ohranjanje segmenta (sekunde)';

  @override
  String get adminThrottleBuffering => 'Medpomnilnik plina';

  @override
  String get adminTrickplayLoadFailed =>
      'Nastavitev trickplaya ni bilo mogoče naložiti';

  @override
  String get adminEnableHardwareAcceleration => 'Omogoči strojno pospeševanje';

  @override
  String get adminEnableKeyFrameExtraction =>
      'Omogoči ekstrakcijo samo ključnih okvirjev';

  @override
  String get adminKeyFrameSubtitle => 'Hitrejši, vendar nižja natančnost';

  @override
  String get adminScanBehavior => 'Vedenje skeniranja';

  @override
  String get adminProcessPriority => 'Prednost postopka';

  @override
  String get adminImageSettings => 'Nastavitve slike';

  @override
  String get adminIntervalMs => 'Interval (ms)';

  @override
  String get adminCaptureFrameSubtitle => 'Kako pogosto zajemati okvirje';

  @override
  String get adminWidthResolutions => 'Ločljivosti širine';

  @override
  String get adminTileWidth => 'Širina ploščice';

  @override
  String get adminTileHeight => 'Višina ploščice';

  @override
  String get adminQualitySubtitle =>
      'Nižje vrednosti = boljša kakovost, večje datoteke';

  @override
  String get adminProcessThreads => 'Obdelajte niti';

  @override
  String get adminResumeLoadFailed =>
      'Nalaganje nastavitev nadaljevanja ni uspelo';

  @override
  String get adminResumeDescription =>
      'Konfigurirajte, kdaj naj bo vsebina označena kot delno ali v celoti predvajana.';

  @override
  String get adminMinResumePercentage => 'Najmanjši odstotek nadaljevanja';

  @override
  String get adminMinResumeSubtitle =>
      'Vsebino je treba predvajati nad tem odstotkom, da shranite napredek';

  @override
  String get adminMaxResumePercentage => 'Največji odstotek nadaljevanja';

  @override
  String get adminMaxResumeSubtitle =>
      'Vsebina se po tem odstotku šteje za v celoti predvajano';

  @override
  String get adminMinResumeDuration =>
      'Minimalno trajanje nadaljevanja (sekunde)';

  @override
  String get adminMinResumeDurationSubtitle =>
      'Elementov, krajših od tega, ni mogoče nadaljevati';

  @override
  String get adminMinAudiobookResume =>
      'Najmanjši odstotek nadaljevanja zvočne knjige';

  @override
  String get adminMaxAudiobookResume =>
      'Največji odstotek nadaljevanja zvočne knjige';

  @override
  String get adminNetworkingLoadFailed =>
      'Omrežnih nastavitev ni bilo mogoče naložiti';

  @override
  String get adminNetworkingWarning =>
      'Spremembe omrežnih nastavitev bodo morda zahtevale ponovni zagon strežnika.';

  @override
  String get adminEnableRemoteAccess => 'Omogoči oddaljeni dostop';

  @override
  String get ports => 'Pristanišča';

  @override
  String get adminHttpPort => 'HTTP vrata';

  @override
  String get adminHttpsPort => 'vrata HTTPS';

  @override
  String get adminPublicHttpsPort => 'Javna vrata HTTPS';

  @override
  String get adminBaseUrl => 'Osnovni URL';

  @override
  String get adminBaseUrlHint => 'npr. /jellyfin';

  @override
  String get https => 'HTTPS';

  @override
  String get adminEnableHttps => 'Omogoči HTTPS';

  @override
  String get adminLocalNetwork => 'Lokalno omrežje';

  @override
  String get adminLocalNetworkAddresses => 'Naslovi lokalnega omrežja';

  @override
  String get adminKnownProxies => 'Znani posredniki';

  @override
  String get adminRemoteIpFilter => 'Oddaljeni IP filter';

  @override
  String get adminRemoteIpFilterEntries => 'Oddaljeni IP filter';

  @override
  String get adminCertificatePath => 'Pot potrdila';

  @override
  String get whitelist => 'Seznam dovoljenih';

  @override
  String get blacklist => 'Črni seznam';

  @override
  String get notSet => 'Ni nastavljeno';

  @override
  String adminMetadataLoadFailed(String error) {
    return 'Metapodatkov ni bilo mogoče naložiti: $error';
  }

  @override
  String get adminRefreshMetadata => 'Osveži metapodatke';

  @override
  String get recursive => 'Rekurzivno';

  @override
  String get adminReplaceAllMetadata => 'Zamenjaj vse metapodatke';

  @override
  String get adminMetadataRefreshRequested =>
      'Zahtevana je osvežitev metapodatkov';

  @override
  String adminMetadataRefreshFailed(String error) {
    return 'Metapodatkov ni bilo mogoče osvežiti: $error';
  }

  @override
  String get adminNoRemoteMatches => 'Ni oddaljenih ujemanj';

  @override
  String get adminRemoteResults => 'Rezultati na daljavo';

  @override
  String get adminRemoteMetadataApplied =>
      'Uporabljeni so oddaljeni metapodatki';

  @override
  String adminRemoteSearchFailed(String error) {
    return 'Oddaljeno iskanje ni uspelo: $error';
  }

  @override
  String get adminUpdateContentType => 'Posodobi vrsto vsebine';

  @override
  String get adminContentType => 'Vrsta vsebine';

  @override
  String get adminContentTypeUpdated => 'Vrsta vsebine posodobljena';

  @override
  String adminContentTypeUpdateFailed(String error) {
    return 'Vrste vsebine ni bilo mogoče posodobiti: $error';
  }

  @override
  String get adminMetadataEditorLoadFailed =>
      'Urejevalnika metapodatkov ni bilo mogoče naložiti';

  @override
  String get adminNoPeopleEntries => 'Ni vnosov oseb';

  @override
  String get adminNoExternalIds => 'Zunanji ID-ji niso na voljo';

  @override
  String adminImageUpdated(String imageType) {
    return 'Slika $imageType je posodobljena';
  }

  @override
  String adminImageDownloadFailed(String error) {
    return 'Slike ni bilo mogoče prenesti: $error';
  }

  @override
  String get adminUnsupportedImageFormat => 'Nepodprt format slike';

  @override
  String get adminImageReadFailed => 'Izbrane slike ni bilo mogoče prebrati';

  @override
  String adminImageUploaded(String imageType) {
    return 'Slika $imageType je naložena';
  }

  @override
  String adminImageUploadFailed(String error) {
    return 'Slike ni bilo mogoče naložiti: $error';
  }

  @override
  String adminDeleteImage(String imageType) {
    return 'Izbriši sliko $imageType';
  }

  @override
  String adminImageDeleted(String imageType) {
    return 'Slika $imageType je izbrisana';
  }

  @override
  String adminImageDeleteFailed(String error) {
    return 'Slike ni bilo mogoče izbrisati: $error';
  }

  @override
  String get adminAllProviders => 'Vsi ponudniki';

  @override
  String get adminNoRemoteImages => 'Ni oddaljenih slik';

  @override
  String adminTunerDiscoveryFailed(String error) {
    return 'Iskanje sprejemnikov ni uspelo: $error';
  }

  @override
  String get adminTunerTypeM3u => 'Sprejemnik M3U';

  @override
  String get adminTunerTypeHdHomerun => 'HDHomeRun';

  @override
  String get adminTunerFileOrUrl => 'Datoteka ali URL';

  @override
  String get adminTunerIpAddress => 'IP naslov sprejemnika';

  @override
  String get adminTunerFriendlyName => 'Razumljivo ime';

  @override
  String get adminTunerUserAgent => 'User agent';

  @override
  String get adminTunerCount => 'Omejitev hkratnih povezav';

  @override
  String get adminTunerCountHelp =>
      'Največje število pretokov, ki jih sprejemnik dovoli hkrati. Nastavite na 0 za neomejeno.';

  @override
  String get adminTunerFallbackBitrate =>
      'Nadomestna največja bitna hitrost pretakanja';

  @override
  String get adminTunerImportFavoritesOnly => 'Uvozi samo priljubljene kanale';

  @override
  String get adminTunerAllowHwTranscoding => 'Dovoli strojno prekodiranje';

  @override
  String get adminTunerAllowFmp4 => 'Dovoli vsebnik za prekodiranje fMP4';

  @override
  String get adminTunerAllowStreamSharing => 'Dovoli deljenje pretokov';

  @override
  String get adminTunerEnableStreamLooping => 'Omogoči ponavljanje pretoka';

  @override
  String get adminTunerIgnoreDts => 'Prezri DTS';

  @override
  String get adminTunerReadAtNativeFramerate =>
      'Beri vhod z izvorno hitrostjo sličic';

  @override
  String get adminProviderXmltv => 'XMLTV';

  @override
  String get adminProviderSchedulesDirect => 'Schedules Direct';

  @override
  String get adminXmltvPath => 'Datoteka ali URL';

  @override
  String get adminXmltvMoviePrefix => 'Predpona filmov';

  @override
  String get adminXmltvMovieCategories => 'Kategorije filmov';

  @override
  String get adminXmltvCategoriesHelp => 'Več kategorij ločite z navpičnico.';

  @override
  String get adminXmltvKidsCategories => 'Kategorije za otroke';

  @override
  String get adminXmltvNewsCategories => 'Kategorije novic';

  @override
  String get adminXmltvSportsCategories => 'Kategorije športa';

  @override
  String get adminSdUsername => 'Uporabniško ime';

  @override
  String get adminSdPassword => 'Geslo';

  @override
  String get adminSdCountry => 'Država';

  @override
  String get adminSdCountrySelect => 'Izberite državo';

  @override
  String get adminSdPostalCode => 'Poštna številka';

  @override
  String get adminEnableAllTuners => 'Omogoči vse sprejemnike';

  @override
  String adminTunerRemoveFailed(String error) {
    return 'Sprejemnika ni bilo mogoče odstraniti: $error';
  }

  @override
  String adminProviderRemoveFailed(String error) {
    return 'Ponudnika ni bilo mogoče odstraniti: $error';
  }

  @override
  String get adminSeriesRecordingPath => 'Pot snemanja serije';

  @override
  String get adminMovieRecordingPath => 'Pot za snemanje filmov';

  @override
  String get adminGuideDaysAuto => 'Samodejno';

  @override
  String get adminRecordingPostProcessor =>
      'Pot do aplikacije za naknadno obdelavo';

  @override
  String get adminRecordingPostProcessorArgs => 'Argumenti naknadne obdelave';

  @override
  String get adminSaveRecordingNfo => 'Shrani metapodatke NFO posnetkov';

  @override
  String get adminSaveRecordingImages => 'Shrani slike posnetkov';

  @override
  String get adminLiveTvSectionPaths => 'Poti posnetkov';

  @override
  String get adminLiveTvSectionPostProcessing => 'Naknadna obdelava';

  @override
  String adminSettingsSaveFailed(String error) {
    return 'Nastavitev ni bilo mogoče shraniti: $error';
  }

  @override
  String get adminLiveTvLoadFailed =>
      'Nalaganje administracije TV v živo ni uspelo';

  @override
  String get adminTunerDevices => 'Uglaševalne naprave';

  @override
  String get adminNoTunerHosts => 'Konfiguriran ni noben sprejemnik';

  @override
  String get adminGuideProviders => 'Ponudniki vodnikov';

  @override
  String get adminGuideRefreshStarted =>
      'Osveževanje podatkov sporeda se je začelo';

  @override
  String get adminGuideRefreshUnavailable =>
      'Opravilo za osveževanje sporeda na tem strežniku ni na voljo.';

  @override
  String get adminNoListingProviders => 'Konfiguriran ni noben ponudnik vnosov';

  @override
  String get adminSettingsSaved => 'Nastavitve shranjene';

  @override
  String get adminBackupsNotAvailable =>
      'Varnostne kopije niso na voljo v tej različici strežnika.';

  @override
  String get adminRestoreWarning1 =>
      'Obnovitev bo zamenjala VSE trenutne podatke strežnika s podatki varnostne kopije.';

  @override
  String get adminRestoreWarning2 =>
      'Trenutne nastavitve strežnika, uporabniki in podatki knjižnice bodo prepisani.';

  @override
  String get adminRestoreWarning3 =>
      'Strežnik se bo po obnovitvi znova zagnal.';

  @override
  String adminRestoreConfirmMessage(String name) {
    return 'Ali želite zdaj obnoviti varnostno kopijo $name?';
  }

  @override
  String get adminBackupsTitle => 'Varnostne kopije';

  @override
  String get adminUnknownDate => 'Neznan datum';

  @override
  String get adminUnnamedBackup => 'Neimenovana varnostna kopija';

  @override
  String get adminApply => 'Uporabi';

  @override
  String get adminLogsTitle => 'Dnevniki strežnika';

  @override
  String get adminLogsNewestFirst => 'Najprej najnovejše';

  @override
  String get adminLogsOldestFirst => 'Najprej najstarejši';

  @override
  String get adminLogsJustNow => 'Pravkar';

  @override
  String adminLogsMinutesAgo(int minutes) {
    return 'pred $minutes min';
  }

  @override
  String adminLogsHoursAgo(int hours) {
    return 'pred $hours h';
  }

  @override
  String adminLogsDaysAgo(int days) {
    return 'pred $days d';
  }

  @override
  String adminLogViewerLoadFailed(String fileName) {
    return 'Ni bilo mogoče naložiti $fileName';
  }

  @override
  String adminLogViewerMatches(int count) {
    return '$count zadetkov';
  }

  @override
  String get adminLogViewerNoMatches => 'Ni ustreznih vrstic';

  @override
  String get adminMetadataEditorTitle => 'Urejevalnik metapodatkov';

  @override
  String get adminMetadataIdentify => 'Prepoznaj';

  @override
  String get adminMetadataType => 'Vrsta';

  @override
  String get adminMetadataDetails => 'Podrobnosti';

  @override
  String get adminMetadataExternalIds => 'Zunanji ID-ji';

  @override
  String get adminMetadataImages => 'Slike';

  @override
  String get adminMetadataFieldTitle => 'Naslov';

  @override
  String get adminMetadataFieldSortTitle => 'Razvrsti naslov';

  @override
  String get adminMetadataFieldOriginalTitle => 'Izvirni naslov';

  @override
  String get adminMetadataFieldPremiereDate => 'Datum premiere (LLLL-MM-DD)';

  @override
  String get adminMetadataFieldEndDate => 'Končni datum (LLLL-MM-DD)';

  @override
  String get adminMetadataFieldProductionYear => 'Leto proizvodnje';

  @override
  String get adminMetadataFieldOfficialRating => 'Uradna ocena';

  @override
  String get adminMetadataFieldCommunityRating => 'Ocena skupnosti';

  @override
  String get adminMetadataFieldCriticRating => 'Kritična ocena';

  @override
  String get adminMetadataFieldCustomRating => 'Ocena po meri';

  @override
  String get adminMetadataFieldTagline => 'Slogan';

  @override
  String get adminMetadataFieldOverview => 'Pregled';

  @override
  String get adminMetadataFieldDisplayOrder => 'Vrstni red prikaza';

  @override
  String get adminMetadataDisplayOrderAired => 'Po predvajanju';

  @override
  String get adminMetadataDisplayOrderOriginalAirDate =>
      'Izvirni datum predvajanja';

  @override
  String get adminMetadataDisplayOrderAbsolute => 'Absolutno';

  @override
  String get adminMetadataDisplayOrderDvd => 'DVD';

  @override
  String get adminMetadataDisplayOrderDigital => 'Digitalno';

  @override
  String get adminMetadataDisplayOrderStoryArc => 'Zgodbeni lok';

  @override
  String get adminMetadataDisplayOrderProduction => 'Produkcijski';

  @override
  String get adminMetadataDisplayOrderTv => 'TV';

  @override
  String get adminMetadataDisplayOrderAlternate => 'Alternativni';

  @override
  String get adminMetadataDisplayOrderRegional => 'Regionalni';

  @override
  String get adminMetadataDisplayOrderAlternateDvd => 'Alternativni DVD';

  @override
  String get adminMetadataDisplayOrderDateModified => 'Datum spremembe';

  @override
  String get adminMetadataDisplayOrderSortName => 'Ime za razvrščanje';

  @override
  String get adminMetadataDisplayOrderReleaseDate => 'Datum izida';

  @override
  String get adminMetadataSettings => 'Nastavitve metapodatkov';

  @override
  String get adminMetadataDownloadLanguage => 'Želeni jezik za prenos';

  @override
  String get adminMetadataCountryRegion => 'Država/regija';

  @override
  String get adminMetadataInheritHelp =>
      'Pustite na „Privzeto“, da se nastavitev podeduje od nadrejenega elementa ali iz privzetih nastavitev strežnika.';

  @override
  String get adminMetadataField3DFormat => 'Format 3D';

  @override
  String get adminMetadataPersonKindActor => 'Igralec';

  @override
  String get adminMetadataPersonKindDirector => 'Režiser';

  @override
  String get adminMetadataPersonKindComposer => 'Skladatelj';

  @override
  String get adminMetadataPersonKindWriter => 'Scenarist';

  @override
  String get adminMetadataPersonKindGuestStar => 'Gostujoči igralec';

  @override
  String get adminMetadataPersonKindProducer => 'Producent';

  @override
  String get adminMetadataPersonKindConductor => 'Dirigent';

  @override
  String get adminMetadataPersonKindLyricist => 'Avtor besedila';

  @override
  String get adminMetadataPersonKindArranger => 'Aranžer';

  @override
  String get adminMetadataPersonKindEngineer => 'Tonski mojster';

  @override
  String get adminMetadataPersonKindMixer => 'Mešalec zvoka';

  @override
  String get adminMetadataPersonKindRemixer => 'Avtor remiksa';

  @override
  String get adminMetadataPersonKindCreator => 'Ustvarjalec';

  @override
  String get adminMetadataPersonKindArtist => 'Izvajalec';

  @override
  String get adminMetadataPersonKindAlbumArtist => 'Izvajalec albuma';

  @override
  String get adminMetadataPersonKindAuthor => 'Avtor';

  @override
  String get adminMetadataPersonKindIllustrator => 'Ilustrator';

  @override
  String get adminMetadataPersonKindPenciller => 'Risar';

  @override
  String get adminMetadataPersonKindInker => 'Tušer';

  @override
  String get adminMetadataPersonKindColorist => 'Kolorist';

  @override
  String get adminMetadataPersonKindLetterer => 'Oblikovalec besedila';

  @override
  String get adminMetadataPersonKindCoverArtist => 'Avtor naslovnice';

  @override
  String get adminMetadataPersonKindEditor => 'Urednik';

  @override
  String get adminMetadataPersonKindTranslator => 'Prevajalec';

  @override
  String get adminMetadataPersonKindNarrator => 'Pripovedovalec';

  @override
  String get adminMetadataAirDays => 'Dnevi predvajanja';

  @override
  String get adminMetadataLockItem =>
      'Zaklenite ta element, da preprečite prihodnje spremembe metapodatkov';

  @override
  String get adminMetadataEnabledFields => 'Omogočena polja';

  @override
  String get adminMetadataEnabledFieldsHelp =>
      'Odznačite polje, da ga zaklenete in preprečite spremembe njegovih podatkov.';

  @override
  String get adminMetadataLockFieldName => 'Ime';

  @override
  String get adminMetadataLockFieldOverview => 'Pregled';

  @override
  String get adminMetadataLockFieldGenres => 'Žanri';

  @override
  String get adminMetadataLockFieldOfficialRating => 'Starostna oznaka';

  @override
  String get adminMetadataLockFieldCast => 'Osebe';

  @override
  String get adminMetadataLockFieldProductionLocations => 'Lokacije produkcije';

  @override
  String get adminMetadataLockFieldBirthLocation => 'Kraj rojstva';

  @override
  String get adminMetadataLockFieldRuntime => 'Trajanje';

  @override
  String get adminMetadataLockFieldStudios => 'Garsonjere';

  @override
  String get adminMetadataLockFieldTags => 'Oznake';

  @override
  String get adminMetadataGenres => 'Žanri';

  @override
  String get adminMetadataTags => 'Oznake';

  @override
  String get adminMetadataStudios => 'Garsonjere';

  @override
  String get adminMetadataPeople => 'Ljudje';

  @override
  String get adminMetadataAddGenre => 'Dodajte zvrst';

  @override
  String get adminMetadataAddTag => 'Dodaj oznako';

  @override
  String get adminMetadataAddStudio => 'Dodaj studio';

  @override
  String get adminMetadataAddPerson => 'Dodaj osebo';

  @override
  String get adminMetadataEditPerson => 'Uredi osebo';

  @override
  String get adminMetadataRole => 'Vloga';

  @override
  String get adminMetadataImagePrimary => 'Primarni';

  @override
  String get adminMetadataImageBackdrop => 'Ozadje';

  @override
  String get adminMetadataImageLogo => 'Logotip';

  @override
  String get adminMetadataImageBanner => 'Pasica';

  @override
  String get adminMetadataImageThumb => 'Palec';

  @override
  String get adminMetadataProvider => 'Ponudnik';

  @override
  String adminMetadataImageUpdated(String imageType) {
    return 'Slika $imageType je posodobljena';
  }

  @override
  String adminMetadataImageUploaded(String imageType) {
    return 'Slika $imageType je naložena';
  }

  @override
  String adminMetadataImageDeleted(String imageType) {
    return 'Slika $imageType je izbrisana';
  }

  @override
  String adminMetadataImageDownloadFailed(String error) {
    return 'Slike ni bilo mogoče prenesti: $error';
  }

  @override
  String get adminMetadataImageReadFailed =>
      'Izbrane slike ni bilo mogoče prebrati';

  @override
  String adminMetadataImageUploadFailed(String error) {
    return 'Slike ni bilo mogoče naložiti: $error';
  }

  @override
  String adminMetadataDeleteImageTitle(String imageType) {
    return 'Izbriši sliko $imageType';
  }

  @override
  String get adminMetadataDeleteImageContent =>
      'S tem odstranite trenutno sliko iz predmeta.';

  @override
  String adminMetadataImageDeleteFailed(String error) {
    return 'Slike ni bilo mogoče izbrisati: $error';
  }

  @override
  String adminMetadataChooseImage(String imageType) {
    return 'Izberi sliko $imageType';
  }

  @override
  String get adminMetadataUpload => 'Naloži';

  @override
  String get adminMetadataUpdate => 'posodobitev';

  @override
  String get adminMetadataRemoteImage => 'Slika na daljavo';

  @override
  String get adminPluginsInstalled => 'Nameščeno';

  @override
  String get adminPluginsCatalog => 'Katalog';

  @override
  String get adminPluginsActive => 'Aktiven';

  @override
  String get adminPluginsRestart => 'Znova zaženite';

  @override
  String get adminPluginsRestartRequired => 'Zahtevan je ponovni zagon';

  @override
  String get adminPluginsNoSearchResults =>
      'Noben vtičnik ne ustreza vašemu iskanju';

  @override
  String get adminPluginsNoneInstalled => 'Ni nameščenih vtičnikov';

  @override
  String get adminPluginsNoneActive => 'Ni aktivnih vtičnikov';

  @override
  String get adminPluginsNoneRequireRestart =>
      'Noben vtičnik ne zahteva ponovnega zagona strežnika';

  @override
  String adminPluginsUpdateAvailable(String version) {
    return 'Na voljo je posodobitev: v$version';
  }

  @override
  String get adminPluginsUpdateAvailableGeneric => 'Na voljo je posodobitev';

  @override
  String get adminPluginsPendingRemoval =>
      'Čaka na odstranitev po ponovnem zagonu';

  @override
  String get adminPluginsChangesPending => 'Spremembe čakajo na ponovni zagon';

  @override
  String get adminPluginsEnable => 'Omogoči';

  @override
  String get adminPluginsDisable => 'Onemogoči';

  @override
  String get adminPluginsInstallUpdate => 'Namestite posodobitev';

  @override
  String adminPluginsInstallUpdateVersioned(String version) {
    return 'Namesti posodobitev (v$version)';
  }

  @override
  String get adminPluginsCatalogNoSearchResults =>
      'Noben paket ne ustreza vašemu iskanju';

  @override
  String get adminPluginsCatalogEmpty => 'Na voljo ni nobenih paketov';

  @override
  String adminPluginsInstalling(String name) {
    return '»$name« se namešča...';
  }

  @override
  String get adminPluginDetailExperimental => 'Eksperimentalna integracija';

  @override
  String get adminPluginDetailExperimentalContent =>
      'Integracija nastavitev vtičnika je še poskusna. Nekatera polja ali postavitve morda še niso pravilno upodobljene.';

  @override
  String get adminPluginDetailToggle404 =>
      'Vtičnika ni bilo mogoče preklopiti. Strežnik ni mogel najti te različice vtičnika. Poskusite osvežiti vtičnike in poskusite znova.';

  @override
  String get adminPluginDetailToggleDioError =>
      'Vtičnika ni bilo mogoče preklopiti. Za podrobnosti preverite dnevnike strežnika.';

  @override
  String adminPluginDetailSettingsTitle(String name) {
    return 'Nastavitve $name';
  }

  @override
  String get adminPluginDetailDetails => 'Podrobnosti';

  @override
  String get adminPluginDetailDeveloper => 'Razvijalec';

  @override
  String get adminPluginDetailRepository => 'Repozitorij';

  @override
  String get adminPluginDetailBundled => 'V paketu';

  @override
  String get adminPluginDetailEnablePlugin => 'Omogoči vtičnik';

  @override
  String get adminPluginDetailRestartRequired =>
      'Za uveljavitev sprememb je potreben ponovni zagon strežnika.';

  @override
  String get adminPluginDetailRemovalPending =>
      'Ta vtičnik bo odstranjen po ponovnem zagonu strežnika.';

  @override
  String get adminPluginDetailMalfunctioned =>
      'Ta vtičnik ni deloval pravilno in morda ne bo deloval pravilno.';

  @override
  String get adminPluginDetailNotSupported =>
      'Trenutna različica strežnika ne podpira tega vtičnika.';

  @override
  String get adminPluginDetailSuperseded =>
      'Ta vtičnik je nadomestila novejša različica.';

  @override
  String adminReposLoadFailed(String error) {
    return 'Repozitorijev ni bilo mogoče naložiti: $error';
  }

  @override
  String get adminReposRemoveTitle => 'Odstrani repozitorij';

  @override
  String adminReposRemoveConfirm(String name) {
    return 'Ali ste prepričani, da želite odstraniti »$name«?';
  }

  @override
  String get adminReposRemove => 'Odstrani';

  @override
  String adminReposSaveFailed(String error) {
    return 'Repozitorijev ni bilo mogoče shraniti: $error';
  }

  @override
  String get adminReposEmpty => 'Ni konfiguriranih repozitorijev';

  @override
  String get adminReposEmptySubtitle =>
      'Dodajte repozitorij za brskanje po razpoložljivih vtičnikih';

  @override
  String get adminReposUnnamed => '(neimenovano)';

  @override
  String get adminReposEditTitle => 'Uredi repozitorij';

  @override
  String get adminReposAddTitle => 'Dodaj repozitorij';

  @override
  String get adminReposUrl => 'URL skladišča';

  @override
  String get adminReposNameHint => 'npr. Jellyfin Stable';

  @override
  String get adminPluginSettingsInvalidUrl => 'Neveljaven URL';

  @override
  String get adminGeneralSettingsTitle => 'Splošne nastavitve';

  @override
  String get adminGeneralMetadataLanguage => 'Prednostni jezik metapodatkov';

  @override
  String get adminGeneralMetadataLanguageHint => 'npr. en, de, fr';

  @override
  String get adminGeneralMetadataCountry => 'Prednostna država metapodatkov';

  @override
  String get adminGeneralMetadataCountryHint => 'npr. ZDA, DE, FR';

  @override
  String get adminGeneralLibraryScanConcurrency =>
      'Sočasnost skeniranja knjižnice';

  @override
  String get adminGeneralImageEncodingLimit =>
      'Omejitev vzporednega kodiranja slike';

  @override
  String get adminUnknownError => 'Neznana napaka';

  @override
  String get adminBrowse => 'Prebrskaj';

  @override
  String get adminCloseBrowser => 'Zapri brskalnik';

  @override
  String get adminNetworkingTitle => 'Mreženje';

  @override
  String get adminNetworkingRestartWarning =>
      'Spremembe omrežnih nastavitev bodo morda zahtevale ponovni zagon strežnika.';

  @override
  String get adminNetworkingEnableHttps => 'Omogoči HTTPS';

  @override
  String get adminNetworkingAddressHint => 'npr. 192.168.1.0/24';

  @override
  String get adminNetworkingKnownProxies => 'Znani posredniki';

  @override
  String get adminNetworkingProxyHint => 'npr. 10.0.0.1';

  @override
  String get adminNetworkingWhitelist => 'Seznam dovoljenih';

  @override
  String get adminNetworkingBlacklist => 'Črni seznam';

  @override
  String get adminNetworkingAddEntry => 'Dodaj vnos';

  @override
  String get adminBrandingTitle => 'Znamčenje';

  @override
  String get adminBrandingLoginDisclaimer =>
      'Zavrnitev odgovornosti za prijavo';

  @override
  String get adminBrandingLoginDisclaimerHint =>
      'HTML prikazan pod obrazcem za prijavo';

  @override
  String get adminBrandingCustomCss => 'CSS po meri';

  @override
  String get adminBrandingCustomCssHint =>
      'CSS po meri, uporabljen za spletni vmesnik';

  @override
  String get adminBrandingEnableSplash => 'Omogoči začetni zaslon';

  @override
  String get adminBrandingSplashUpload => 'Naloži sliko';

  @override
  String get adminBrandingSplashUploaded => 'Uvodni zaslon je posodobljen';

  @override
  String get adminBrandingSplashUploadFailed =>
      'Uvodnega zaslona ni bilo mogoče naložiti';

  @override
  String get adminBrandingSplashDeleted => 'Uvodni zaslon je odstranjen';

  @override
  String get adminBrandingNoSplash => 'Ni uvodnega zaslona po meri';

  @override
  String get adminPlaybackHwAccel => 'Strojni pospešek';

  @override
  String get adminPlaybackHwAccelLabel => 'Strojno pospeševanje';

  @override
  String get adminPlaybackEnableHwEncoding => 'Omogoči strojno kodiranje';

  @override
  String get adminPlaybackQsvDevice => 'Naprava QSV';

  @override
  String get adminPlaybackEnhancedNvdec =>
      'Omogoči izboljšani dekodirnik NVDEC';

  @override
  String get adminPlaybackPreferNativeDecoder =>
      'Prednostno uporabi izvorni sistemski strojni dekodirnik';

  @override
  String get adminPlaybackColorDepth10Hevc => '10-bitno dekodiranje HEVC';

  @override
  String get adminPlaybackColorDepth10Vp9 => '10-bitno dekodiranje VP9';

  @override
  String get adminPlaybackColorDepth10HevcRext =>
      '8/10-bitno dekodiranje HEVC RExt';

  @override
  String get adminPlaybackColorDepth12HevcRext =>
      '12-bitno dekodiranje HEVC RExt';

  @override
  String get adminPlaybackHwEncodingSection => 'Strojno kodiranje';

  @override
  String get adminPlaybackAllowHevcEncoding => 'Dovoli kodiranje HEVC';

  @override
  String get adminPlaybackAllowAv1Encoding => 'Dovoli kodiranje AV1';

  @override
  String get adminPlaybackIntelLowPowerH264 =>
      'Omogoči Intelov nizkoenergijski kodirnik H.264';

  @override
  String get adminPlaybackIntelLowPowerHevc =>
      'Omogoči Intelov nizkoenergijski kodirnik HEVC';

  @override
  String get adminPlaybackToneMapping => 'Preslikava tonov';

  @override
  String get adminPlaybackEnableTonemapping => 'Omogoči preslikavo tonov';

  @override
  String get adminPlaybackEnableVppTonemapping =>
      'Omogoči preslikavo tonov VPP';

  @override
  String get adminPlaybackEnableVtTonemapping =>
      'Omogoči preslikavo tonov VideoToolbox';

  @override
  String get adminPlaybackTonemappingAlgorithm => 'Algoritem preslikave tonov';

  @override
  String get adminPlaybackTonemappingMode => 'Način preslikave tonov';

  @override
  String get adminPlaybackTonemappingRange => 'Obseg preslikave tonov';

  @override
  String get adminPlaybackTonemappingDesat =>
      'Zmanjšanje nasičenosti pri preslikavi tonov';

  @override
  String get adminPlaybackTonemappingPeak => 'Vrh preslikave tonov';

  @override
  String get adminPlaybackTonemappingParam => 'Parameter preslikave tonov';

  @override
  String get adminPlaybackVppTonemappingBrightness =>
      'Svetlost preslikave tonov VPP';

  @override
  String get adminPlaybackVppTonemappingContrast =>
      'Kontrast preslikave tonov VPP';

  @override
  String get adminPlaybackEncoderPreset => 'Prednastavitev kodirnika';

  @override
  String get adminPlaybackH264Crf => 'CRF kodiranja H.264';

  @override
  String get adminPlaybackH265Crf => 'CRF kodiranja H.265 (HEVC)';

  @override
  String get adminPlaybackDeinterlaceMethod => 'Način razpletanja';

  @override
  String get adminPlaybackDeinterlaceDoubleRate =>
      'Podvoji hitrost sličic pri razpletanju';

  @override
  String get adminPlaybackAudioSection => 'Zvok';

  @override
  String get adminPlaybackEnableAudioVbr => 'Omogoči zvočno kodiranje VBR';

  @override
  String get adminPlaybackDownmixBoost => 'Ojačitev zmiksanega zvoka';

  @override
  String get adminPlaybackDownmixAlgorithm => 'Algoritem zmiksanja v stereo';

  @override
  String get adminPlaybackMaxMuxingQueue =>
      'Največja velikost vrste za multipleksiranje';

  @override
  String get adminPlaybackAutoOption => 'Samodejno';

  @override
  String get adminPlaybackEncoding => 'Kodiranje';

  @override
  String get adminPlaybackEncodingThreads => 'Kodiranje niti';

  @override
  String get adminPlaybackFallbackFont => 'Omogoči nadomestno pisavo';

  @override
  String get adminPlaybackFallbackFontPath => 'Nadomestna pot pisave';

  @override
  String get adminPlaybackStreaming => 'Pretakanje';

  @override
  String get adminResumeVideo => 'Video';

  @override
  String get adminResumeAudiobooks => 'Zvočne knjige';

  @override
  String get adminStreamingBitrateLimit =>
      'Omejitev bitne hitrosti oddaljenega odjemalca (Mb/s)';

  @override
  String get adminStreamingBitrateLimitHint =>
      'Pustite prazno ali 0 za neomejeno';

  @override
  String get adminTrickplayHwAccel => 'Omogoči strojno pospeševanje';

  @override
  String get adminTrickplayHwEncoding => 'Omogoči strojno kodiranje';

  @override
  String get adminTrickplayKeyFrameOnly =>
      'Omogoči ekstrakcijo samo ključnih okvirjev';

  @override
  String get adminTrickplayKeyFrameOnlySubtitle =>
      'Hitrejši, vendar nižja natančnost';

  @override
  String get adminTrickplayNonBlocking => 'Brez blokiranja';

  @override
  String get adminTrickplayBlocking => 'Blokiranje';

  @override
  String get adminTrickplayPriorityHigh => 'visoko';

  @override
  String get adminTrickplayPriorityAboveNormal => 'Nad normalno';

  @override
  String get adminTrickplayPriorityNormal => 'normalno';

  @override
  String get adminTrickplayPriorityBelowNormal => 'Pod normalno';

  @override
  String get adminTrickplayPriorityIdle => 'nedejaven';

  @override
  String get adminTrickplayImageSettings => 'Nastavitve slike';

  @override
  String get adminTrickplayInterval => 'Interval (ms)';

  @override
  String get adminTrickplayIntervalSubtitle => 'Kako pogosto zajemati okvirje';

  @override
  String get adminTrickplayWidthResolutionsHint =>
      'Širine slikovnih pik, ločenih z vejico (npr. 320)';

  @override
  String get adminTrickplayQuality => 'Kakovost';

  @override
  String get adminTrickplayQScale => 'Lestvica kakovosti';

  @override
  String get adminTrickplayQScaleSubtitle =>
      'Nižje vrednosti = boljša kakovost, večje datoteke';

  @override
  String get adminTrickplayJpegQuality => 'Kakovost JPEG';

  @override
  String get adminTrickplayProcessing => 'Obdelava';

  @override
  String get adminTasksEmpty => 'Ni načrtovanih opravil';

  @override
  String get adminTasksNoFilterMatch =>
      'Nobeno opravilo se ne ujema s trenutnim filtrom';

  @override
  String get adminTaskCancelling => 'Preklic...';

  @override
  String get adminTaskRunning => 'Teče ...';

  @override
  String get adminTaskNeverRun => 'Nikoli ne teci';

  @override
  String get adminTaskStop => 'Ustavi';

  @override
  String get adminRunningTasks => 'Opravila v teku';

  @override
  String get adminTaskRun => 'Teči';

  @override
  String get adminTaskDetailLastExecution => 'Zadnja usmrtitev';

  @override
  String get adminTaskDetailStarted => 'Začelo';

  @override
  String get adminTaskDetailEnded => 'Končano';

  @override
  String get adminTaskDetailDuration => 'Trajanje';

  @override
  String get adminTaskDetailErrorLabel => 'Napaka:';

  @override
  String adminTaskTriggerDaily(String time) {
    return 'Dnevno ob $time';
  }

  @override
  String adminTaskTriggerWeekly(String day, String time) {
    return 'Vsak $day ob $time';
  }

  @override
  String get adminTaskTriggerStartup => 'Ob zagonu aplikacije';

  @override
  String get adminTaskTriggerTypeDaily => 'Dnevno';

  @override
  String get adminTaskTriggerTypeWeekly => 'Tedensko';

  @override
  String get adminTaskTriggerTypeInterval => 'V intervalu';

  @override
  String get adminTaskTriggerIntervalLabel => 'Interval';

  @override
  String get adminTaskTriggerEveryHour => 'Vsako uro';

  @override
  String adminTaskTriggerHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ur',
      few: '$count ure',
      two: '$count uri',
      one: '1 ura',
    );
    return '$_temp0';
  }

  @override
  String get adminTaskTriggerTime => 'Čas';

  @override
  String get adminActivityJustNow => 'Pravkar';

  @override
  String get adminActivityLastHour => 'Zadnja ura';

  @override
  String get adminActivityToday => 'Danes';

  @override
  String get adminActivityYesterday => 'včeraj';

  @override
  String get adminActivityOlder => 'Starejši';

  @override
  String adminActivityDaysAgo(int days) {
    return 'pred $days d';
  }

  @override
  String adminActivityHoursAgo(int hours) {
    return 'pred $hours h';
  }

  @override
  String adminActivityMinutesAgo(int minutes) {
    return 'pred $minutes min';
  }

  @override
  String get adminActivityNow => 'zdaj';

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
    return '$day. $month.';
  }

  @override
  String get adminTrickplayDescription =>
      'Konfigurirajte generiranje slike trickplay za sličice predogleda iskanja.';

  @override
  String get adminNetworkingPublicHttpsPort => 'Javna vrata HTTPS';

  @override
  String get adminNetworkingBaseUrl => 'Osnovni URL';

  @override
  String get adminNetworkingBaseUrlHint => 'npr. /jellyfin';

  @override
  String get adminNetworkingPublicHttpPort => 'Javna vrata HTTP';

  @override
  String get adminNetworkingRequireHttps => 'Zahtevaj HTTPS';

  @override
  String get adminNetworkingRequireHttpsHint =>
      'Preusmeri vse oddaljene zahteve na HTTPS. Nima učinka, če strežnik nima veljavnega potrdila.';

  @override
  String get adminNetworkingCertPassword => 'Geslo potrdila';

  @override
  String get adminNetworkingEnableIpv4 => 'Omogoči IPv4';

  @override
  String get adminNetworkingEnableIpv6 => 'Omogoči IPv6';

  @override
  String get adminNetworkingLocalSubnets => 'Omrežja LAN';

  @override
  String get adminNetworkingRemoteIpFilterLabel => 'Oddaljeni IP filter';

  @override
  String get adminPlaybackVaapiDevice => 'Naprava VA-API';

  @override
  String get adminPlaybackAutomatic => '0 = samodejno';

  @override
  String get adminPlaybackTranscodeTempPath => 'Začasna pot prekodiranja';

  @override
  String get adminPlaybackSegmentDeletion => 'Dovoli brisanje segmenta';

  @override
  String get adminPlaybackSegmentKeep => 'Ohranjanje segmenta (sekunde)';

  @override
  String get adminPlaybackThrottleBuffering => 'Medpomnilnik plina';

  @override
  String get adminPlaybackThrottleDelay => 'Zakasnitev omejevanja (sekunde)';

  @override
  String get adminPlaybackEnableSubtitleExtraction =>
      'Dovoli sprotno luščenje podnapisov';

  @override
  String get adminResumeMinPct => 'Najmanjši odstotek nadaljevanja';

  @override
  String get adminResumeMinPctSubtitle =>
      'Vsebino je treba predvajati nad tem odstotkom, da shranite napredek';

  @override
  String get adminResumeMaxPct => 'Največji odstotek nadaljevanja';

  @override
  String get adminResumeMaxPctSubtitle =>
      'Vsebina se po tem odstotku šteje za v celoti predvajano';

  @override
  String get adminResumeMinDuration =>
      'Minimalno trajanje nadaljevanja (sekunde)';

  @override
  String get adminResumeMinDurationSubtitle =>
      'Elementov, krajših od tega, ni mogoče nadaljevati';

  @override
  String get adminTrickplayScanBehavior => 'Vedenje skeniranja';

  @override
  String get adminTrickplayProcessPriority => 'Prednost postopka';

  @override
  String get adminTrickplayTileWidth => 'Širina ploščice';

  @override
  String get adminTrickplayTileHeight => 'Višina ploščice';

  @override
  String get adminTrickplayProcessThreads => 'Obdelajte niti';

  @override
  String get adminTrickplayWidthResolutions => 'Ločljivosti širine';

  @override
  String get adminMetadataDefault => 'Privzeto';

  @override
  String get adminMetadataContentTypeUpdated => 'Vrsta vsebine posodobljena';

  @override
  String adminMetadataContentTypeFailed(String error) {
    return 'Vrste vsebine ni bilo mogoče posodobiti: $error';
  }

  @override
  String get adminGeneralSlowResponseThreshold => 'Prag počasnega odziva (ms)';

  @override
  String get adminGeneralEnableSlowResponse =>
      'Omogoči opozorila o počasnem odzivu';

  @override
  String get adminGeneralQuickConnect => 'Omogoči Quick Connect';

  @override
  String get adminGeneralSectionServer => 'Strežnik';

  @override
  String get adminGeneralSectionMetadata => 'Metapodatki';

  @override
  String get adminGeneralSectionPaths => 'Poti';

  @override
  String get adminGeneralSectionPerformance => 'Zmogljivost';

  @override
  String get adminGeneralCachePath => 'Pot predpomnilnika';

  @override
  String get adminGeneralMetadataPath => 'Pot do metapodatkov';

  @override
  String get adminGeneralServerName => 'Ime strežnika';

  @override
  String get adminGeneralDisplayLanguage => 'Prednostni jezik prikaza';

  @override
  String get adminSettingsLoadFailed => 'Nastavitev ni bilo mogoče naložiti';

  @override
  String adminChannelMappingsUpdateFailed(String error) {
    return 'Preslikav ni bilo mogoče posodobiti: $error';
  }

  @override
  String adminTimeLimitDuration(String duration) {
    return 'Časovna omejitev: $duration';
  }

  @override
  String get folders => 'Mape';

  @override
  String get libraries => 'Knjižnice';

  @override
  String get syncPlay => 'SyncPlay';

  @override
  String get syncPlayDisabledTitle => 'SyncPlay onemogočen';

  @override
  String get syncPlayDisabledMessage =>
      'Omogočite SyncPlay v nastavitvah za uporabo sinhroniziranega predvajanja.';

  @override
  String get syncPlayServerUnsupportedTitle => 'Strežnik ni podprt';

  @override
  String get syncPlayServerUnsupportedMessage =>
      'SyncPlay zahteva strežnik Jellyfin. Trenutni strežnik tega ne podpira.';

  @override
  String get syncPlayGroupFallbackName => 'Skupina SyncPlay';

  @override
  String get syncPlayGroupTooltip => 'Skupina SyncPlay';

  @override
  String syncPlayParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# udeležencev',
      few: '# udeleženci',
      two: '# udeleženca',
      one: '# udeleženec',
    );
    return '$_temp0';
  }

  @override
  String get syncPlayIgnoreWait => 'Ignoriraj čakanje';

  @override
  String get syncPlayIgnoreWaitSubtitle =>
      'Ne zadržujte skupine, medtem ko ta naprava medpomnilnik';

  @override
  String get syncPlayContinueLocallyNoWait =>
      'Nadaljujte lokalno, ne da bi čakali na počasne člane';

  @override
  String get syncPlayRepeat => 'ponovi';

  @override
  String get syncPlayRepeatSubtitle =>
      'Ponovno predvajanje enega elementa ali celotne čakalne vrste';

  @override
  String get syncPlayRepeatOne => 'ena';

  @override
  String get syncPlayShuffleSubtitle =>
      'Predvajanje čakalne vrste po vrstnem redu ali naključno';

  @override
  String get syncPlayShuffleModeShuffled => 'Premešano';

  @override
  String get syncPlayShuffleModeSorted => 'Razvrščeno';

  @override
  String get syncPlayParticipantYou => 'Vi';

  @override
  String syncPlayGroupSubtitle(String participants, String detail) {
    return '$participants · $detail';
  }

  @override
  String get syncPlayNothingQueued => 'v vrsti še ni ničesar';

  @override
  String get syncPlayOthersCanJoinHint =>
      'Drugi se lahko pridružijo na svojem zaslonu SyncPlay, dokler ta skupina obstaja.';

  @override
  String get syncPlaySyncCurrentQueue =>
      'Sinhroniziraj trenutno čakalno vrsto predvajanja';

  @override
  String get syncPlaySyncCurrentQueueSubtitle =>
      'Zamenjajte skupinsko čakalno vrsto s tem, kar se predvaja lokalno';

  @override
  String get syncPlayLeaveGroup => 'Zapusti skupino';

  @override
  String get syncPlayGroupQueue => 'Skupinska čakalna vrsta';

  @override
  String syncPlayQueueItemFallback(int index) {
    return 'Element $index';
  }

  @override
  String get syncPlayPlayNow => 'Igraj zdaj';

  @override
  String get syncPlayCreateNewGroup => 'Ustvarite novo skupino';

  @override
  String get syncPlayCreateGroupSubtitle =>
      'Glejte skupaj z vsemi, ki se pridružijo';

  @override
  String get syncPlayGroupName => 'Ime skupine';

  @override
  String get syncPlayDefaultGroupName => 'Moja skupina SyncPlay';

  @override
  String get syncPlayCreateGroup => 'Ustvari skupino';

  @override
  String get syncPlayAvailableGroups => 'Razpoložljive skupine';

  @override
  String syncPlayAvailableGroupsCount(int count) {
    return 'Razpoložljive skupine · $count';
  }

  @override
  String get syncPlayNoGroupsAvailable => 'Ni na voljo nobene skupine';

  @override
  String get syncPlayNoGroupsAvailableHint =>
      'Tukaj se bodo prikazale skupine, ki jih na tem strežniku ustvarijo drugi.';

  @override
  String get syncPlayJoinGroupQuestion => 'Se pridružite skupini SyncPlay?';

  @override
  String get syncPlayJoinGroupWarning =>
      'Če se pridružite skupini SyncPlay, lahko zamenjate trenutno čakalno vrsto predvajanja. Nadaljevati?';

  @override
  String get syncPlayJoinReplacesQueueNote =>
      'Pridružitev skupini lahko zamenja vašo trenutno čakalno vrsto predvajanja.';

  @override
  String get syncPlayJoin => 'Pridruži se';

  @override
  String get syncPlayStateIdle => 'nedejaven';

  @override
  String get syncPlayStateWaiting => 'Čakanje';

  @override
  String get syncPlayStatePaused => 'Zaustavljeno';

  @override
  String get syncPlayStatePlaying => 'Igranje';

  @override
  String syncPlayUserJoinedGroup(String userName) {
    return '$userName se je pridružil skupini SyncPlay';
  }

  @override
  String syncPlayUserLeftGroup(String userName) {
    return '$userName je zapustil skupino SyncPlay';
  }

  @override
  String get syncPlayAccessDeniedTitle => 'Dostop do SyncPlay zavrnjen';

  @override
  String get syncPlayAccessDeniedMessage =>
      'Nimate dostopa do enega ali več elementov v tej skupini SyncPlay. Prosite lastnika skupine, da preveri dovoljenja za knjižnico, ali izberite drugo čakalno vrsto.';

  @override
  String syncPlaySyncingPlaybackToGroup(String groupName) {
    return 'Sinhroniziranje predvajanja s skupino $groupName';
  }

  @override
  String get voiceSearchUnavailable => 'Glasovno iskanje ni na voljo.';

  @override
  String get dolbyVisionDirectPlayFailedTitle =>
      'Neposredno predvajanje Dolby Vision ni uspelo';

  @override
  String get dolbyVisionDirectPlayFailedMessage =>
      'Začetek neposrednega predvajanja tega toka Dolby Vision se ni uspel. Znova poskusiti uporabiti prekodiranje strežnika?';

  @override
  String get retryWithTranscode => 'Poskusite znova s ​​prekodiranjem';

  @override
  String get dolbyVisionNotSupportedTitle => 'Dolby Vision ni podprt';

  @override
  String get dolbyVisionNotSupportedMessage =>
      'Ta naprava ne more neposredno dekodirati vsebine Dolby Vision. Uporabite nadomestni HDR10 ali zahtevajte prekodiranje strežnika.';

  @override
  String get rememberMyChoice => 'Zapomni si mojo izbiro';

  @override
  String get playHdr10Fallback => 'Predvajajte nadomestni HDR10';

  @override
  String get requestTranscode => 'Zahtevaj prekodiranje';

  @override
  String integrationRowsDiscoveredCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'odkritih # vrstic',
      few: 'odkrite # vrstice',
      two: 'odkriti # vrstici',
      one: 'odkrita # vrstica',
    );
    return '$_temp0';
  }

  @override
  String get seeAll => 'Poglej vse';

  @override
  String get noItems => 'Ni predmetov';

  @override
  String get switchUser => 'Preklopi uporabnika';

  @override
  String get remoteControl => 'Daljinski upravljalnik';

  @override
  String get mediaBarLoading => 'Nalaganje medijske vrstice ...';

  @override
  String get mediaBarError => 'Medijske vrstice ni bilo mogoče naložiti';

  @override
  String get offlineServerUnavailable =>
      'Povezan z internetom, vendar trenutni strežnik ni na voljo.';

  @override
  String get offlineNoInternet =>
      'Ste brez povezave. Na voljo je samo prenesena vsebina.';

  @override
  String get offlineFileNotAvailable => 'Datoteka ni na voljo';

  @override
  String get offlineSwitchServer => 'Zamenjaj strežnik';

  @override
  String get offlineSavedMedia => 'Shranjeni mediji';

  @override
  String get offlineBannerTitle => 'Niste povezani';

  @override
  String get offlineBannerSubtitle => 'Prikazani so vaši prenosi';

  @override
  String get serverUnreachableBannerTitle => 'Strežnik ni dosegljiv';

  @override
  String get serverUnreachableBannerSubtitle =>
      'Predvajanje iz prenosov, dokler se ne vrne';

  @override
  String get castGoogleCast => 'Google Cast';

  @override
  String get castAirPlay => 'AirPlay';

  @override
  String get castDlna => 'DLNA';

  @override
  String get castRemotePlayback => 'Oddaljeno predvajanje';

  @override
  String castControlFailed(String error) {
    return 'Upravljanje predvajanja na napravi ni uspelo: $error';
  }

  @override
  String castKindControls(String kind) {
    return 'Upravljanje $kind';
  }

  @override
  String get castDeviceVolume => 'Glasnost naprave';

  @override
  String get castVolumeUnavailable => 'Ni na voljo';

  @override
  String castStopKind(String kind) {
    return 'Ustavi $kind';
  }

  @override
  String get audioLabel => 'Avdio';

  @override
  String get subtitlesLabel => 'Podnapisi';

  @override
  String get pinConfirmTitle => 'Potrdite PIN';

  @override
  String get pinSetTitle => 'Nastavite PIN';

  @override
  String get pinEnterTitle => 'Vnesite PIN';

  @override
  String get pinReenterToConfirm => 'Za potrditev znova vnesite PIN';

  @override
  String pinEnterNDigit(int length) {
    return 'Vnesite $length-mestno kodo PIN';
  }

  @override
  String pinEnterYourNDigit(int length) {
    return 'Vnesite svojo $length-mestno kodo PIN';
  }

  @override
  String get kidsMode => 'Otroški način';

  @override
  String get kidsModeSubtitle =>
      'Poenostavi aplikacijo in zaklene izhod s kodo PIN';

  @override
  String get kidsModeExit => 'Zapusti otroški način';

  @override
  String get kidsModeExitSubtitle =>
      'Vnesite kodo PIN za obnovitev celotne aplikacije';

  @override
  String get kidsModeNoPin =>
      'Na tej napravi ni kode PIN za otroški način, zato ostane vklopljen. Izklopite ga tako, da počistite podatke aplikacije.';

  @override
  String get kidsShowsTitle => 'Moje serije';

  @override
  String get kidsShowsSayIt => 'Povej';

  @override
  String get kidsShowsSpellIt => 'Črkuj';

  @override
  String get kidsShowsEmpty => 'Tukaj še ni serij';

  @override
  String get kidsSpellPickLetter => 'Izberi črko';

  @override
  String kidsSpellNoMatch(String letters) {
    return 'Nič z imenom „$letters“';
  }

  @override
  String get kidsSpellTryAnother =>
      'Poskusi z drugo črko ali izberi kaj od tega';

  @override
  String get kidsMoviesTitle => 'Moji filmi';

  @override
  String get kidsMoviesEmpty => 'Tukaj še ni filmov';

  @override
  String get kidsGamesTitle => 'Moje igre';

  @override
  String get kidsGamesEmpty => 'Tukaj še ni iger';

  @override
  String kidsHomeGreeting(String name) {
    return 'Živjo, $name!';
  }

  @override
  String kidsModeAsk(String names) {
    return 'Vprašaj: $names';
  }

  @override
  String get kidsModeAskSubtitle =>
      'Pošlje jim sporočilo za izklop otroškega načina';

  @override
  String kidsModeAskOr(String first, String last) {
    return '$first ali $last';
  }

  @override
  String kidsModeAskWaiting(String names) {
    return 'Čakamo na odgovor: $names';
  }

  @override
  String kidsModeAskYes(String title) {
    return '$title pravi, da lahko';
  }

  @override
  String kidsModeAskNo(String title) {
    return '$title pravi, da zdaj ne';
  }

  @override
  String get kidsModeAskEnded =>
      'Nihče ni odgovoril. Pozneje lahko vprašaš znova.';

  @override
  String get kidsModeAskFailed => 'Sporočilo ni prispelo. Poskusi znova.';

  @override
  String kidsAskTitle(String name) {
    return '$name želi zapustiti otroški način';
  }

  @override
  String kidsAskBody(String name) {
    return 'Odobritev izklopi otroški način na napravi, ki jo uporablja $name.';
  }

  @override
  String kidsAskApproved(String name) {
    return 'Otroški način se izklaplja za profil $name';
  }

  @override
  String kidsAskDenied(String name) {
    return 'Otroški način ostaja vklopljen za profil $name';
  }

  @override
  String kidsAskAlreadyAnswered(String title) {
    return '$title je že odgovoril/-a';
  }

  @override
  String get kidsAskGone => 'Ta prošnja ni več aktivna';

  @override
  String get kidsAskInKidsMode =>
      'Ta naprava je v otroškem načinu, zato mora odrasla oseba odgovoriti na svoji napravi.';

  @override
  String kidsModePinToSwitchUser(String name) {
    return 'Vnesite kodo PIN za otroški način, da preklopite na profil $name';
  }

  @override
  String get kidsPlayerWords => 'Besede na zaslonu';

  @override
  String get kidsPlayerAlmostDone => 'Skoraj konec!';

  @override
  String get pinIncorrect => 'Napačen PIN';

  @override
  String pinTryAgainIn(String wait) {
    return 'Preveč poskusov. Poskusite znova čez $wait.';
  }

  @override
  String get pinMismatch => 'PIN-a se ne ujemata';

  @override
  String get pinForgot => 'Ste pozabili PIN?';

  @override
  String get pinClear => 'Počisti';

  @override
  String get pinBackspace => 'vračalka';

  @override
  String get quickConnectAuthorized => 'Zahteva Quick Connect je odobrena.';

  @override
  String get quickConnectInvalidOrExpired =>
      'Koda Quick Connect je neveljavna ali potekla.';

  @override
  String get quickConnectNotSupported =>
      'Quick Connect ni podprt na tem strežniku.';

  @override
  String get quickConnectAuthorizeFailed =>
      'Kode Quick Connect ni bilo mogoče avtorizirati.';

  @override
  String get quickConnectDisabled =>
      'Quick Connect je na tem strežniku onemogočen.';

  @override
  String get quickConnectForbidden =>
      'Vaš račun ne more odobriti te zahteve Quick Connect.';

  @override
  String get quickConnectNotFound =>
      'Kode Quick Connect ni bilo mogoče najti. Poskusite z novo kodo.';

  @override
  String quickConnectFailedWithMessage(String message) {
    return 'Quick Connect ni uspel: $message';
  }

  @override
  String get quickConnectEnterCode => 'Vnesite kodo';

  @override
  String get quickConnectAuthorize => 'Pooblasti';

  @override
  String remoteCommandFailed(String error) {
    return 'Ukaz ni uspel: $error';
  }

  @override
  String get remoteControlTitle => 'Daljinski upravljalnik';

  @override
  String get remoteFailedToLoadSessions => 'Nalaganje sej ni uspelo';

  @override
  String get remoteNoSessions => 'Ni nadzorovanih sej';

  @override
  String get remoteStartPlayback => 'Začnite predvajanje na drugi napravi';

  @override
  String get unknownUser => 'Neznano';

  @override
  String get unknownItem => 'Neznano';

  @override
  String get remoteNothingPlaying => 'Na tej seji se nič ne predvaja';

  @override
  String get castingStarted => 'Predvajanje se je začelo v izbrani napravi';

  @override
  String castingFailed(String error) {
    return 'Predvajanja na napravi ni bilo mogoče začeti: $error';
  }

  @override
  String get noRemoteDevices =>
      'Na voljo ni nobena naprava za oddaljeno predvajanje.';

  @override
  String get noRemoteDevicesIos =>
      'Na voljo ni nobena naprava za oddaljeno predvajanje.\n\nV sistemu iOS cilji AirPlay morda niso na voljo v simulatorju.';

  @override
  String get trackActionPlayNext => 'Predvajaj naprej';

  @override
  String get trackActionViewDetails => 'Poglej podrobnosti';

  @override
  String get trackActionAddToQueue => 'Dodaj v čakalno vrsto';

  @override
  String get trackActionAddToPlaylist => 'Dodaj na seznam predvajanja';

  @override
  String get trackActionCancelDownload => 'Prekliči prenos';

  @override
  String get trackActionDeleteFromPlaylist => 'Izbriši s seznama predvajanja';

  @override
  String get trackActionMoveUp => 'Premakni gor';

  @override
  String get trackActionMoveDown => 'Premakni navzdol';

  @override
  String get trackActionRemoveFromFavorites => 'Odstrani iz priljubljenih';

  @override
  String get trackActionAddToFavorites => 'Dodaj med priljubljene';

  @override
  String get trackActionGoToAlbum => 'Pojdite na Album';

  @override
  String get trackActionGoToArtist => 'Pojdite na Umetnik';

  @override
  String trackActionDownloading(String name) {
    return 'Prenašanje $name...';
  }

  @override
  String get trackActionDeletedFile => 'Izbrisana prenesena datoteka';

  @override
  String get trackActionDeleteFileFailed =>
      'Prenesene datoteke ni bilo mogoče izbrisati';

  @override
  String get shuffleBy => 'Premešaj po';

  @override
  String get shuffleLibrary => 'Knjižnica';

  @override
  String get shuffleGenre => 'Žanr';

  @override
  String get posterDisplayTitle => 'Zaslon';

  @override
  String get posterImageType => 'Vrsta slike';

  @override
  String get imageTypePoster => 'Plakat';

  @override
  String get imageTypeThumbnail => 'Sličica';

  @override
  String get imageTypeBanner => 'Pasica';

  @override
  String get playlistAddFailed => 'Ni bilo mogoče dodati na seznam predvajanja';

  @override
  String get playlistCreateFailed =>
      'Seznama predvajanja ni bilo mogoče ustvariti';

  @override
  String get playlistNew => 'Nov seznam predvajanja';

  @override
  String get playlistCreate => 'Ustvari';

  @override
  String get playlistCreateNew => 'Ustvari nov seznam predvajanja';

  @override
  String get playlistNoneFound => 'Ni seznamov predvajanja';

  @override
  String get addToPlaylist => 'Dodaj na seznam predvajanja';

  @override
  String get removeFromPlaylist => 'Odstrani s seznama predvajanja';

  @override
  String removeFromPlaylistConfirm(String item, String playlist) {
    return 'Želite odstraniti element $item s seznama predvajanja $playlist?';
  }

  @override
  String get removeFromPlaylistFailed =>
      'Odstranjevanje s seznama predvajanja ni uspelo';

  @override
  String get lyricsNotAvailable => 'Na voljo ni nobenega besedila';

  @override
  String get upNext => 'Naprej';

  @override
  String get playNext => 'Predvajaj naprej';

  @override
  String get stillWatchingContent => 'Predvajanje je zaustavljeno. še gledaš?';

  @override
  String get stillWatchingStop => 'Ustavi';

  @override
  String get stillWatchingContinue => 'Nadaljuj';

  @override
  String skipSegment(String segment) {
    return 'Preskoči $segment';
  }

  @override
  String get liveTv => 'TV v živo';

  @override
  String get continueWatchingAndNextUp => 'Nadaljuj z ogledom in naprej';

  @override
  String downloadingBatchProgress(int current, int total, String fileName) {
    return 'Prenašanje $current/$total — $fileName';
  }

  @override
  String downloadingFile(String fileName) {
    return 'Prenašanje $fileName';
  }

  @override
  String get nextEpisode => 'Naslednja epizoda';

  @override
  String get moreFromThisSeason => 'Več iz te sezone';

  @override
  String get playerTooltipPlaybackSpeed => 'Hitrost predvajanja';

  @override
  String get playerTooltipCastControls => 'Cast kontrole';

  @override
  String get playerTooltipPlaybackQuality => 'Bitna hitrost';

  @override
  String get playerTooltipEnterFullscreen => 'Vnesite celozaslonski način';

  @override
  String get playerTooltipExitFullscreen => 'Izhod iz celozaslonskega načina';

  @override
  String get playerTooltipFloatOnTop => 'Lebdi na vrhu';

  @override
  String get playerTooltipExitFloatOnTop => 'Onemogoči lebdenje na vrhu';

  @override
  String get playerTooltipPictureInPicture => 'Slika v sliki';

  @override
  String get playerTooltipExitPictureInPicture => 'Zapusti sliko v sliki';

  @override
  String get playerPlayingInPictureInPicture =>
      'Predvajanje v načinu slika v sliki';

  @override
  String get playerTooltipLockLandscape => 'Zakleni pokrajino';

  @override
  String get playerTooltipUnlockOrientation => 'Dovoli vrtenje';

  @override
  String get playerTooltipPrevious => 'Prejšnji';

  @override
  String get playerTooltipSeekBack => 'Išči nazaj';

  @override
  String get playerTooltipSeekForward => 'Išči naprej';

  @override
  String get playerTooltipMinimize => 'Pomanjšaj predvajalnik';

  @override
  String get miniPlayerOpenPlayer => 'Odpri predvajalnik';

  @override
  String get contextMenuMarkWatched => 'Označi kot gledano';

  @override
  String get contextMenuMarkUnwatched => 'Označi kot neogledano';

  @override
  String get contextMenuAddToFavorites => 'Dodaj med priljubljene';

  @override
  String get contextMenuRemoveFromFavorites => 'Odstrani iz priljubljenih';

  @override
  String get contextMenuGoToSeason => 'Pojdi na sezono';

  @override
  String get contextMenuGoToSeries => 'Pojdite na Serije';

  @override
  String get contextMenuHideFromContinueWatching =>
      'Skrij iz Nadaljuj z gledanjem';

  @override
  String get contextMenuHideFromNextUp => 'Skrij iz Sledi';

  @override
  String get contextMenuAddToCollection => 'Dodaj v zbirko';

  @override
  String get contextMenuRemoveFromCollection => 'Odstrani iz zbirke';

  @override
  String removeFromCollectionConfirm(String item, String collection) {
    return 'Ali želite odstraniti element $item iz zbirke $collection? Element ostane v vaši knjižnici.';
  }

  @override
  String get removeFromCollectionFailed => 'Odstranjevanje iz zbirke ni uspelo';

  @override
  String get settingsAdministrationSubtitle =>
      'Dostop do skrbniške plošče strežnika';

  @override
  String get settingsDynamicContent => 'Dinamična vsebina';

  @override
  String get settingsDynamicContentSubtitle =>
      'Medijska vrstica in vizualni prekrivki';

  @override
  String get settingsAboutSubtitle =>
      'Različica aplikacije, pravne informacije in krediti';

  @override
  String get settingsSortServersBy => 'Razvrsti strežnike po';

  @override
  String get settingsLastUsed => 'Nazadnje uporabljeno';

  @override
  String get settingsAlphabetical => 'Abecedno';

  @override
  String get settingsAllowSelfSignedCerts => 'Dovoli samopodpisana potrdila';

  @override
  String get settingsAllowSelfSignedCertsSubtitle =>
      'Zaupaj strežnikom s samopodpisanimi potrdili TLS ali potrdili zasebnega overitelja. Omogočite samo za strežnike, ki jih upravljate sami. S tem onemogočite preverjanje potrdil za vse povezave.';

  @override
  String get untrustedServerCertificate =>
      'Potrdilo tega strežnika ni zaupanja vredno. Če je to vaš strežnik s samopodpisanim ali zasebnim potrdilom, ga lahko dovolite tukaj.';

  @override
  String get clientCertTitle => 'Odjemalsko potrdilo';

  @override
  String clientCertHost(String host) {
    return 'Potrdilo za gostitelja $host';
  }

  @override
  String get clientCertChooseFile => 'Izberi datoteko';

  @override
  String get clientCertPassword => 'Geslo potrdila';

  @override
  String get clientCertStartUpload => 'Pošlji s telefona';

  @override
  String get clientCertUploadHint =>
      'S telefonom skenirajte to kodo ali odprite naslov v brskalniku, nato izberite datoteko in vnesite njeno geslo.';

  @override
  String get clientCertStopUpload => 'Ustavi čakanje';

  @override
  String get clientCertNoFileData =>
      'Datoteke ni bilo mogoče prebrati. Poskusite znova.';

  @override
  String get clientCertPickFailed =>
      'Izbirnika datotek ni bilo mogoče odpreti.';

  @override
  String get clientCertUploadFailed =>
      'Strani za nalaganje ni bilo mogoče zagnati. Poskusite znova.';

  @override
  String get clientCertNoSecureStorage =>
      'Ta naprava nima varne shrambe, zato potrdila ni mogoče shraniti. V sistemu Linux namestite paket libsecret in poskusite znova.';

  @override
  String get clientCertDecodeFailed =>
      'Te datoteke ni bilo mogoče prebrati kot potrdila. Preverite, ali gre za datoteko .p12 ali .pfx.';

  @override
  String get clientCertWrongPassword => 'To geslo ne odklene tega potrdila.';

  @override
  String get clientCertRequired =>
      'Ta strežnik zahteva odjemalsko potrdilo (mTLS). Za nadaljevanje dodajte potrdilo za tega gostitelja.';

  @override
  String clientCertExpired(String date) {
    return 'Potrdilo za ta strežnik je poteklo dne $date. Za nadaljevanje ga zamenjajte.';
  }

  @override
  String get clientCertAddButton => 'Dodaj odjemalsko potrdilo';

  @override
  String get settingsClientCertificates => 'Odjemalska potrdila';

  @override
  String get settingsClientCertificatesSubtitle =>
      'Potrdila, ki jih ta aplikacija predloži strežnikom, kadar to zahtevajo (mTLS)';

  @override
  String get clientCertSubject => 'Predmet';

  @override
  String clientCertExpires(String date) {
    return 'Poteče dne $date';
  }

  @override
  String get clientCertReplace => 'Zamenjaj';

  @override
  String get clientCertAdd => 'Dodaj potrdilo';

  @override
  String get clientCertAddHostPrompt =>
      'Kateri gostitelj strežnika potrebuje potrdilo?';

  @override
  String get itemBlockedByParentalControls => 'To ni na voljo';

  @override
  String get blockedRatingsCeilingHint =>
      'Če blokirate starostno oznako, se blokirajo tudi vse višje oznake.';

  @override
  String get blockedRatingsUnrankedSection => 'Blokira samo to oznako';

  @override
  String get settingsHomePage => 'Domača stran';

  @override
  String get settingsTwentyFourHourClock => '24-urna ura';

  @override
  String get settingsTwentyFourHourClockSubtitle =>
      'Uporabite 24-urno oblikovanje časa, kjer koli je prikazana ura';

  @override
  String get settingsDateFormat => 'Oblika datuma';

  @override
  String get settingsDateFormatDescription =>
      'Izberite obliko mesec-dan, dan-mesec ali privzeto obliko območnih nastavitev za koledar in datume izida';

  @override
  String get dateFormatSystem => 'Privzeto za območne nastavitve';

  @override
  String get dateFormatMonthDay => 'Mesec / dan (nov. 10)';

  @override
  String get dateFormatDayMonth => 'Dan / mesec (10. nov.)';

  @override
  String get settingsShowShuffleButtonInNavigation =>
      'Pokaži gumb za naključno predvajanje v navigacijski vrstici';

  @override
  String get settingsShowGenresButtonInNavigation =>
      'Pokaži gumb zvrsti v navigacijski vrstici';

  @override
  String get settingsShowFavoritesButtonInNavigation =>
      'Pokažite gumb priljubljenih v navigacijski vrstici';

  @override
  String get settingsShowLiveTvButtonInNavigation =>
      'Prikaže gumb TV v živo v navigacijski vrstici, ko ima strežnik knjižnico TV v živo';

  @override
  String get settingsShowLibrariesButtonInNavigation =>
      'Prikažite gumb za knjižnice v navigacijski vrstici';

  @override
  String get settingsShowSeerrButtonInNavigation =>
      'Prikaži gumb Seerr v navigacijski vrstici';

  @override
  String get settingsAlwaysExpandNavbarLabels =>
      'Vedno prikaži besedilne oznake v zgornji navigacijski vrstici';

  @override
  String get settingsLibraryVisibilitySubtitle =>
      'Preklopi vidnost domače strani na knjižnico. Znova zaženite Moonfin, da spremembe začnejo veljati.';

  @override
  String get settingsMediaBarAndLocalPreviews =>
      'Medijska vrstica in lokalni predogledi';

  @override
  String get settingsVisualOverlays => 'Vizualne prekrivke';

  @override
  String get settingsSeasonalSurprise => 'Sezonsko presenečenje';

  @override
  String get useNativeEmulator => 'Izvorna emulacija';

  @override
  String get useNativeEmulatorSubtitle =>
      'Igranje iger z izvornimi jedri namesto v spletnem predvajalniku EmulatorJS';

  @override
  String get emulatorCores => 'Jedra emulatorjev';

  @override
  String get emulatorCoresSubtitle =>
      'Prenesite sisteme za izvorno igranje iger';

  @override
  String get emulatorCoresDescription =>
      'Izberite sisteme, ki jih želite namestiti. Jedra zagotavlja projekt libretro in omogočajo, da igre tečejo izvorno in ne v pogledu brskalnika.';

  @override
  String get emulatorCoreDownloading => 'Prenašanje';

  @override
  String get emulatorCoreUnavailable => 'Ni na voljo za to napravo';

  @override
  String get emulatorCoreDownloadFailed =>
      'Jedra ni bilo mogoče prenesti. Preverite povezavo in poskusite znova.';

  @override
  String emulatorCoreResetSettings(String system) {
    return 'Ponastavi nastavitve za sistem $system na privzete vrednosti';
  }

  @override
  String get emulatorCoreSettingsReset =>
      'Nastavitve so ponastavljene na privzete vrednosti.';

  @override
  String get emulatorCoreResetSettingsFailed =>
      'Nastavitev ni bilo mogoče ponastaviti. Preverite povezavo in poskusite znova.';

  @override
  String get downloadedGames => 'Prenesene igre';

  @override
  String get downloadedGamesSubtitle =>
      'Sprostite prostor, ki ga zasedajo datoteke iger';

  @override
  String get downloadedGamesDescription =>
      'Igre se pred igranjem kopirajo na to napravo. Odstranite tiste, ki ste jih končali, da sprostite prostor. Shranjeni položaji ostanejo na strežniku in se ne izbrišejo.';

  @override
  String get downloadedGamesEmpty =>
      'Na to napravo še ni bila prenesena nobena igra.';

  @override
  String downloadedGamesTotal(int count, String size) {
    return 'Igre: $count, $size';
  }

  @override
  String get removeAllDownloadedGames => 'Odstrani vse';

  @override
  String removeDownloadedGameConfirm(String title) {
    return 'Želite odstraniti igro $title s te naprave? Ob naslednjem igranju se bo znova prenesla.';
  }

  @override
  String get removeAllDownloadedGamesConfirm =>
      'Želite odstraniti vse prenesene igre s te naprave? Ob naslednjem igranju se bodo znova prenesle.';

  @override
  String get settingsHigh => 'visoko';

  @override
  String get settingsLow => 'Nizka';

  @override
  String get settingsCustomPath => 'Pot po meri';

  @override
  String get settingsEnterDownloadFolderPath => 'Vnesite pot do mape za prenos';

  @override
  String get settingsConcurrentDownloads => 'Sočasni prenosi';

  @override
  String get settingsConcurrentDownloadsDescription =>
      'Največje število elementov za prenos hkrati.';

  @override
  String get settingsAppInfo => 'INFORMACIJE O APLIKACIJI';

  @override
  String get settingsReportAnIssue => 'Prijavite težavo';

  @override
  String get settingsReportAnIssueSubtitle =>
      'Odprite sledilnik težav na GitHubu';

  @override
  String get settingsJoinDiscord => 'Pridružite se Discordu';

  @override
  String get settingsJoinDiscordSubtitle => 'Klepetajte s skupnostjo';

  @override
  String get settingsJoinTheDiscord => 'Pridružite se Discordu';

  @override
  String get settingsSupportMoonfin => 'Podprite Moonfin';

  @override
  String get settingsSupportMoonfinSubtitle => 'Kupite razvijalcu kavo';

  @override
  String get settingsLegal => 'PRAVNO';

  @override
  String get settingsLicenses => 'Licence';

  @override
  String get settingsOpenSourceLicenseNotices =>
      'Obvestila o odprtokodnih licencah';

  @override
  String get settingsPrivacyPolicy => 'Politika zasebnosti';

  @override
  String get settingsPrivacyPolicySubtitle =>
      'Kako Moonfin ravna z vašimi podatki';

  @override
  String get settingsCheckForUpdates => 'Preverite posodobitve';

  @override
  String get settingsCheckForUpdatesSubtitle =>
      'Preverite najnovejšo izdajo Moonfin';

  @override
  String get settingsBoth => 'Oba';

  @override
  String get settingsShuffleContentTypeFilter =>
      'Filter vrste vsebine naključno';

  @override
  String get settingsAudioPreferencesSubtitle =>
      'Možnosti zvočnih posnetkov, obdelave in prehoda';

  @override
  String get settingsAutomationAndQueueSubtitle =>
      'Avtomatizirano predvajanje in zaporedje';

  @override
  String get settingsSyncplaySubtitle =>
      'Logika sinhronizacije za skupinske seje';

  @override
  String get settingsSkipIntrosAndOutros =>
      'Preskočiti uvodne in končne elemente?';

  @override
  String settingsMediaSegmentTypeAction(String segment) {
    return 'Odseki: $segment';
  }

  @override
  String get settingsMediaSegmentCountdown =>
      'Odštevanje predstavnostnih odsekov';

  @override
  String get settingsProgressBar => 'Vrstica napredka';

  @override
  String get settingsTimer => 'Časovnik';

  @override
  String get settingsNone => 'Brez';

  @override
  String get settingsSkipButtonAutoHide =>
      'Samodejno skrivanje gumba za preskok';

  @override
  String get settingsSkipButtonAutoHideDescription =>
      'Po nekaj sekundah samodejno skrije gumb za preskok uvoda in odjavne špice.';

  @override
  String get settingsPromptUser => 'Poziv uporabniku';

  @override
  String get settingsSkip => 'Preskoči';

  @override
  String get settingsDoNothing => 'Naredi nič';

  @override
  String get settingsMaxBitrateDescription =>
      'Omejite bitno hitrost pretakanja. Vsebina nad tem pragom bo prekodirana, da bo ustrezala.';

  @override
  String get settingsMaxResolutionDescription =>
      'Omejite največjo ločljivost, ki jo zahteva igralec. Vsebina višje ločljivosti bo prekodirana navzdol.';

  @override
  String get settingsPlayerZoomDescription =>
      'Kako naj se videoposnetek prilagodi velikosti zaslona.';

  @override
  String get settingsPlaybackEngineAndroidTv =>
      'Mehanizem predvajanja (Android TV)';

  @override
  String get settingsPlaybackEngineAndroidTvDescription =>
      'Izberite privzeti mehanizem predvajanja v napravah Android TV. Spremembe veljajo za naslednjo sejo predvajanja.';

  @override
  String get settingsPlaybackEngineMedia3Recommended => 'Media3 (priporočeno)';

  @override
  String get settingsPlaybackEngineMpvLegacy => 'mpv (podedovano)';

  @override
  String get settingsRedetectDisplay => 'Znova zaznaj zaslon';

  @override
  String get settingsRedetectDisplayDescription =>
      'Znova preverite pri televizorju, katere formate HDR podpira. To uporabite, če se naslovi Dolby Vision ali HDR10 prekodirajo, ker sta bila televizor ali sprejemnik vklopljena z zamudo.';

  @override
  String get settingsDisplayIsSdr => 'Moj televizor ne podpira HDR';

  @override
  String get settingsDisplayIsSdrDescription =>
      'Prenehajte sporočati podporo za HDR za ta zaslon. To uporabite le, če zaznavanje vztrajno poroča o HDR, ki ga vaš televizor dejansko ne zmore prikazati.';

  @override
  String settingsDisplayRedetected(String formats) {
    return 'Zaslon znova zaznan: $formats';
  }

  @override
  String get settingsDisplayNoHdrDetected => 'Ni zaznanih formatov HDR';

  @override
  String get settingsDisplayMarkedSdr => 'Zaslon shranjen kot SDR';

  @override
  String get settingsDolbyVisionFallback => 'Nadomestni Dolby Vision';

  @override
  String get settingsDolbyVisionFallbackDescription =>
      'Obnašanje naslovov Dolby Vision v napravah brez dekodiranja Dolby Vision.';

  @override
  String get settingsAskEachTime => 'Vsakič vprašaj';

  @override
  String get settingsPreferHdr10Fallback => 'Raje nadomestni HDR10';

  @override
  String get settingsPreferServerTranscode =>
      'Prednostno prekodiranje strežnika';

  @override
  String get settingsDolbyVisionProfile7DirectPlay =>
      'Dolby Vision Profil 7 Neposredna igra';

  @override
  String get settingsDolbyVisionProfile7DirectPlayDescription =>
      'Nadzira, ali naj tokovi sloja izboljšave profila Dolby Vision 7 usmerjajo predvajanje.';

  @override
  String get settingsAutoAftkrtEnabled => 'Samodejna';

  @override
  String get settingsEnabledOnThisDevice => 'Omogočeno';

  @override
  String get settingsDisabledPreferTranscode => 'Izklopljeno';

  @override
  String get settingsResumeRewindDescription =>
      'Za koliko sekund je treba previti nazaj pri nadaljevanju predvajanja (iz možnosti Nadaljuj z gledanjem ali strani z medijskim elementom)?';

  @override
  String get settingsUnpauseRewindDescription =>
      'Za koliko sekund je treba previti nazaj, ko nadaljujete s predvajanjem po pritisku na gumb za premor?';

  @override
  String get settingsSkipBackLengthDescription =>
      'Koliko sekund za skok nazaj po pritisku gumba za previjanje nazaj.';

  @override
  String get settingsOneSecond => '1 sekundo';

  @override
  String get settingsThreeSeconds => '3 sekunde';

  @override
  String get settingsFortyFiveSeconds => '45 sekund';

  @override
  String get settingsSixtySeconds => '60 sekund';

  @override
  String get settingsSkipForwardLengthDescription =>
      'Za koliko sekund skočiti naprej po pritisku gumba za hitro premikanje naprej.';

  @override
  String get settingsHideControlsAfter => 'Skrijte kontrolnike po';

  @override
  String get settingsHideControlsAfterDescription =>
      'Kako dolgo ostanejo kontrolniki predvajalnika na zaslonu po zadnjem pritisku gumba, dotiku ali premiku miške.';

  @override
  String get settingsHdrControlsDimming => 'Zatemnitev kontrolnikov v HDR';

  @override
  String get settingsHdrControlsDimmingDescription =>
      'Bela barva je ob videu HDR videti veliko svetlejša, zato se kontrolniki predvajalnika med predvajanjem zatemnijo za izbrano vrednost.';

  @override
  String get settingsBitstreamAc3ToExternalDecoder =>
      'Bitstream AC3 na zunanji dekoder';

  @override
  String get settingsCinemaMode => 'Kinodvorana';

  @override
  String get settingsCinemaModeSubtitle =>
      'Predvajajte napovednike/predstave pred glavno funkcijo';

  @override
  String get settingsCinemaModeEpisodes => 'Kinematografski način za epizode';

  @override
  String get settingsCinemaModeEpisodesSubtitle =>
      'Predvajaj uvodne posnetke tudi pred epizodami TV-serij';

  @override
  String get settingsNextUpDisplayDescription =>
      'Razširjeno prikazuje celotno kartico z ilustracijo in opisom epizode. Minimalno prikazuje kompaktno prekrivno odštevanje. Onemogočeno v celoti skrije poziv.';

  @override
  String get settingsShort => 'Kratek';

  @override
  String get settingsLong => 'dolgo';

  @override
  String get settingsVeryLong => 'Zelo dolgo';

  @override
  String get settingsVideoStartDelay => 'Zakasnitev začetka videa';

  @override
  String settingsMillisecondsValue(int value) {
    return '$value ms';
  }

  @override
  String get settingsLiveTvDirect => 'TV v živo neposredno';

  @override
  String get settingsLiveTvDirectSubtitle =>
      'Omogoči neposredno predvajanje za TV v živo';

  @override
  String get settingsOpenGroups => 'Odprite Skupine';

  @override
  String get settingsOpenGroupsSubtitle =>
      'Ustvarite, pridružite se ali upravljajte skupine SyncPlay';

  @override
  String get settingsSyncplayEnabled => 'SyncPlay omogočen';

  @override
  String get settingsSyncplayEnabledSubtitle =>
      'Omogoči funkcije skupinskega gledanja';

  @override
  String get settingsSyncplayButton => 'Gumb SyncPlay';

  @override
  String get settingsSyncplayButtonSubtitle =>
      'Pokažite gumb SyncPlay v navigacijski vrstici';

  @override
  String get settingsSyncplayAdvancedCorrection => 'Napredni popravek';

  @override
  String get settingsSyncplayAdvancedCorrectionSubtitle =>
      'Omogoči natančno logiko sinhronizacije';

  @override
  String get settingsSyncplaySyncCorrection => 'Popravek sinhronizacije';

  @override
  String get settingsSyncplaySyncCorrectionSubtitle =>
      'Samodejno prilagodite predvajanje, da ostanete sinhronizirani';

  @override
  String get settingsSyncplaySpeedToSync => 'Hitrost sinhronizacije';

  @override
  String get settingsSyncplaySpeedToSyncSubtitle =>
      'Za sinhronizacijo uporabite prilagoditev hitrosti predvajanja';

  @override
  String get settingsSyncplaySkipToSync => 'Preskoči na sinhronizacijo';

  @override
  String get settingsSyncplaySkipToSyncSubtitle =>
      'Za sinhronizacijo uporabite iskanje';

  @override
  String get settingsSyncplayMinimumSpeedDelay =>
      'Najmanjša zakasnitev hitrosti';

  @override
  String get settingsSyncplayMaximumSpeedDelay =>
      'Zakasnitev največje hitrosti';

  @override
  String get settingsSyncplaySpeedDuration => 'Hitrost Trajanje';

  @override
  String get settingsSyncplayMinimumSkipDelay =>
      'Najmanjša zakasnitev preskoka';

  @override
  String get settingsSyncplayExtraOffset => 'SyncPlay Dodatni odmik';

  @override
  String get onNow => 'Vklopljeno zdaj';

  @override
  String get collections => 'Zbirke';

  @override
  String get lastPlayed => 'Nazadnje predvajano';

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
    return 'Nedavno izdano – $libraryName';
  }

  @override
  String get autoplayNextEpisode => 'Samodejno predvajaj naslednjo epizodo';

  @override
  String get autoplayNextEpisodeSubtitle =>
      'Samodejno predvajaj naslednjo epizodo, ko je na voljo.';

  @override
  String get skipSilenceTitle => 'Preskakuj tišino';

  @override
  String get skipSilenceSubtitle =>
      'Samodejno preskoči tihe zvočne odseke, kadar to pretok podpira.';

  @override
  String get allowExternalAudioEffectsTitle => 'Dovoli zunanje zvočne učinke';

  @override
  String get allowExternalAudioEffectsSubtitle =>
      'Aplikacijam z izenačevalnikom in učinki (npr. Wavelet) dovoli povezavo s predvajalnimi sejami Media3.';

  @override
  String get disableTunnelingTitle => 'Onemogoči tuneliranje';

  @override
  String get disableTunnelingSubtitle =>
      'Vsili predvajanje brez tuneliranja. Uporabno na napravah s prekinitvami zvoka in slike pri tuneliranju.';

  @override
  String get enableTunnelingTitle => 'Omogoči tuneliranje';

  @override
  String get enableTunnelingSubtitle =>
      'Napredno. Zvok in sliko usmeri po povezani strojni poti. Privzeto izklopljeno, ker na nekaterih napravah povzroča izpade zvoka in slike.';

  @override
  String get mapDolbyVisionP7Title => 'Preslikaj Dolby Vision profil 7 v HEVC';

  @override
  String get mapDolbyVisionP7Subtitle =>
      'Pretoke Dolby Vision profil 7 predvajaj kot HEVC, združljiv s HDR10, na napravah brez podpore za Dolby Vision.';

  @override
  String get stripDolbyVisionHdr10PlusTitle =>
      'Predvajanje Dolby Vision s HDR10+ kot HDR10+';

  @override
  String get stripDolbyVisionHdr10PlusSubtitle =>
      'Izpustitev plasti Dolby Vision pri videoposnetkih, ki imajo tudi HDR10+. Vklopite to možnost, če se ti videoposnetki predvajajo z zvokom, a s črnim zaslonom.';

  @override
  String get subtitlesUseEmbeddedStyles => 'Uporabi vgrajene sloge podnapisov';

  @override
  String get subtitlesUseEmbeddedStylesSubtitle =>
      'Uporabi barve, pisave in postavitev, vgrajene v sled podnapisov. Onemogočite, če želite uporabiti svoje nastavitve sloga podnapisov.';

  @override
  String get subtitlesUseEmbeddedFontSizes =>
      'Uporabi vgrajene velikosti pisave podnapisov';

  @override
  String get subtitlesUseEmbeddedFontSizesSubtitle =>
      'Uporabi namige o velikosti pisave, vgrajene v sled podnapisov. Onemogočite, če želite uporabiti velikost podnapisov iz svojih nastavitev sloga.';

  @override
  String get showMediaDetailsOnLibraryPage => 'Prikaži podrobnosti vsebine';

  @override
  String get showMediaDetailsOnLibraryPageDescription =>
      'Prikaži podrobnosti izbranega elementa na vrhu strani knjižnice.';

  @override
  String get libraryCardTitles => 'Naslovi pod plakati';

  @override
  String get libraryCardTitlesDescription =>
      'Prikaže naslov in podrobnosti posameznega elementa pod sliko v mrežah knjižnic.';

  @override
  String get useDetailedSubHeadings => 'Uporabi podrobne podnaslove';

  @override
  String get useDetailedSubHeadingsDescription =>
      'Prikaži podrobno ali minimalno podvrstico na straneh knjižnice.';

  @override
  String get savedThemesDeleteDialogTitle =>
      'Ali želite izbrisati shranjeno temo?';

  @override
  String savedThemesDeleteDialogMessage(String themeName) {
    return 'Ali želite odstraniti »$themeName« iz predpomnilnika te naprave?';
  }

  @override
  String get themeStore => 'Trgovina s temami';

  @override
  String get themeStoreSubtitle =>
      'Brskajte po temah skupnosti in jih shranjujte';

  @override
  String get themeStoreDescription =>
      'Shranite temo, da jo boste lahko uporabljali kot druge shranjene teme.';

  @override
  String get themeStoreEmpty => 'Trenutno ni na voljo nobene teme.';

  @override
  String get themeStoreLoadFailed =>
      'Trgovine s temami ni bilo mogoče naložiti. Preverite povezavo in poskusite znova.';

  @override
  String get themeStoreSave => 'Shrani';

  @override
  String get themeStoreSaveAndApply => 'Shrani in uporabi';

  @override
  String get themeStoreSaved => 'Shranjeno';

  @override
  String get themeStoreInvalidMessage => 'Te teme ni bilo mogoče naložiti.';

  @override
  String get themeStoreNetworkErrorMessage =>
      'Te teme ni bilo mogoče prenesti. Preverite povezavo in poskusite znova.';

  @override
  String themeStoreSavedMessage(String themeName) {
    return 'Tema »$themeName« je shranjena.';
  }

  @override
  String savedThemesDeletedMessage(String themeName) {
    return 'Tema »$themeName« je izbrisana iz te naprave.';
  }

  @override
  String savedThemesDeleteFailedMessage(String themeName) {
    return 'Teme »$themeName« ni bilo mogoče izbrisati.';
  }

  @override
  String get savedThemesTitle => 'Shranjene teme';

  @override
  String get savedThemesEmpty =>
      'Za ta strežnik ni bilo najdenih shranjenih tem.';

  @override
  String get savedThemesListDescription =>
      'Teme z vašega strežnika in tiste, ki ste jih shranili iz Trgovine s temami. Tukaj lahko izbrišete samo teme iz Trgovine s temami.';

  @override
  String savedThemesCurrentThemeId(String themeId) {
    return '$themeId • Trenutno aktivna';
  }

  @override
  String get savedThemesDeleteTooltip => 'Izbriši shranjeno temo';

  @override
  String get savedThemesManageSubtitle =>
      'Upravljajte prenesene teme vtičnika na tej napravi';

  @override
  String get themePreview => 'Predogled';

  @override
  String get themePreviewKeep => 'obdrži';

  @override
  String get themePreviewRevert => 'Povrni';

  @override
  String themeLayoutPromptTitle(String themeName) {
    return 'Tema $themeName ima svojo postavitev';
  }

  @override
  String themeLayoutPromptMessage(String settings) {
    return 'Želite njeno postavitev uporabiti tudi na tej napravi? Spremembe: $settings.';
  }

  @override
  String get themeLayoutUse => 'Uporabi njeno postavitev';

  @override
  String get themeLayoutKeepMine => 'Ohrani moje';

  @override
  String get themeLayoutRestore => 'Obnovi prejšnjo postavitev';

  @override
  String get themeLayoutScreens => 'Postavitev strani s podrobnostmi';

  @override
  String get themeLayoutMediaBar => 'Postavitev medijske vrstice';

  @override
  String get themeScreenLayouts => 'Uporabi postavitev teme';

  @override
  String themeMediaBarLayoutSubtitle(String themeName) {
    return 'Tema $themeName postavi medijsko vrstico po svoje, namesto zgornjega načina';
  }

  @override
  String themeScreenLayoutsSubtitle(String themeName) {
    return 'Tema $themeName postavi to stran po svoje, namesto zgornjega sloga';
  }

  @override
  String get themeEditor => 'Urejevalnik tem';

  @override
  String get themeEditorSubtitle =>
      'Odprite urejevalnik tem Moonfin v brskalniku';

  @override
  String get homeScreen => 'Domači zaslon';

  @override
  String get bottomBar => 'Spodnja vrstica';

  @override
  String get homeRowsStyleClassic => 'Klasični';

  @override
  String get homeRowsStyleModern => 'Sodobni';

  @override
  String get homeRowsStyleCarousel => 'Vrtiljak';

  @override
  String get homeRowsSection => 'Vrstice na domači strani';

  @override
  String get rowsType => 'Rows Type';

  @override
  String get rowsTypeDescription =>
      'Klasični ohrani vrsto slike in informacijsko prekrivko za vsako vrstico. Sodobni uporablja vrstice s prehodom iz pokončne slike v ozadje.';

  @override
  String get modernCardsOnMyMediaRow =>
      'Sodobne kartice v vrstici „Moji mediji“';

  @override
  String get modernCardsOnMyMediaRowDescription =>
      'Prikaz prilagodljivih plakatov, ki se razširijo, ko jih označite. Onemogočite, da bo vedno prikazana ležeča sličica.';

  @override
  String get homeRowsAllRows => 'Vse vrstice';

  @override
  String get homeRowsAllRowsTypeDescription =>
      'Vrstice z nastavitvijo „Sledi vsem vrsticam“ uporabljajo to možnost';

  @override
  String get homeRowsAllRowsImageTypeDescription =>
      'Slika kartice za vrstice z nastavitvijo „Sledi vsem vrsticam“';

  @override
  String get homeRowTypeCarouselDescription =>
      'Plošča s podrobnostmi pod vrstico';

  @override
  String get homeRowTypeModernDescription =>
      'Kratka vrstica s podatki pod kartico';

  @override
  String get homeRowTypeClassicDescription =>
      'Izberite vrsto slike; podrobnosti so na vrhu zaslona Domov';

  @override
  String get homeRowTypeClassicPlainDescription =>
      'Kartice ohranijo svojo obliko, brez podrobnosti';

  @override
  String get homeRowFollowAllRows => 'Sledi vsem vrsticam';

  @override
  String homeRowFollowAllRowsNow(String type) {
    return 'Trenutno: $type';
  }

  @override
  String homeRowFollowAllRowsLine(String type) {
    return 'Sledi vsem vrsticam ($type)';
  }

  @override
  String get homeRowDetailsOn => 'Podrobnosti vklopljene';

  @override
  String get homeRowDetailsOff => 'Podrobnosti izklopljene';

  @override
  String get homeRowDetailsCarouselDescription =>
      'Prikažite podrobnosti izbranega elementa v plošči pod vrstico';

  @override
  String get homeRowDetailsModernDescription =>
      'Prikažite ocene in opis izbranega elementa pod njegovo kartico';

  @override
  String get homeRowDetailsClassicDescription =>
      'Prikažite podrobnosti izbranega elementa na vrhu zaslona Domov';

  @override
  String get homeRowImageTypeDescription => 'Slika kartice za to vrstico';

  @override
  String get homeRowOptions => 'Možnosti';

  @override
  String get homeRowShowOnHome => 'Prikaži na zaslonu Domov';

  @override
  String get homeRowMusicNote =>
      'Glasbene vrstice ohranijo kvadratne ovitke in nikoli ne prikazujejo podrobnosti, zato možnosti „Vrtiljak“, „Vrsta slike“ in „Podrobnosti“ tukaj niso na voljo.';

  @override
  String get homeRowMyMediaNote =>
      'Vrstica „Moji mediji“ ohrani ploščice knjižnic in nikoli ne prikazuje podrobnosti, zato možnosti „Vrtiljak“, „Vrsta slike“ in „Podrobnosti“ tukaj niso na voljo.';

  @override
  String get homeRowMergedNextUpNote =>
      'Združeno z vrstico „Nadaljuj z gledanjem“, ki določa videz te vrstice.';

  @override
  String get sortOrder => 'Vrstni red razvrščanja';

  @override
  String get ascending => 'Naraščajoče';

  @override
  String get descending => 'Padajoče';

  @override
  String get displayFavoritesRows => 'Prikaži vrstice priljubljenih';

  @override
  String get displayFavoritesRowsSubtitle =>
      'V razdelkih domače strani prikaži vrstice Priljubljeni filmi, Priljubljene serije in druge priljubljene.';

  @override
  String get favoritesRowSorting => 'Razvrščanje vrstic priljubljenih';

  @override
  String get favoritesRowSortingDescription =>
      'Vrstice priljubljenih razvrstite po datumu dodajanja, datumu izida, po abecedi in drugih merilih.';

  @override
  String get favoritesRowSortOrderDescription =>
      'Razvrsti vrstice priljubljenih naraščajoče ali padajoče.';

  @override
  String get displayCollectionsRows => 'Prikaži vrstice zbirk';

  @override
  String get displayCollectionsRowsSubtitle =>
      'V razdelkih domače strani prikaži vrstice zbirk.';

  @override
  String get collectionsRowSorting => 'Razvrščanje vrstic zbirk';

  @override
  String get collectionsRowSortingDescription =>
      'Vrstice zbirk razvrstite po datumu dodajanja, datumu izida, po abecedi in drugih merilih.';

  @override
  String get collectionsRowSortOrderDescription =>
      'Razvrsti vrstice zbirk naraščajoče ali padajoče.';

  @override
  String get collectionsRowShowEpisodes => 'Prikaži posamezne epizode';

  @override
  String get collectionsRowShowEpisodesSubtitle =>
      'Razširite serije, da se vsaka epizoda prikaže posebej.';

  @override
  String get displayGenresRows => 'Prikaži vrstice žanrov';

  @override
  String get displayGenresRowsSubtitle =>
      'V razdelkih domače strani prikaži vrstice žanrov.';

  @override
  String get genresRowSorting => 'Razvrščanje vrstic žanrov';

  @override
  String get genresRowSortingDescription =>
      'Vrstice žanrov razvrstite po datumu dodajanja, datumu izida, po abecedi in drugih merilih.';

  @override
  String get genresRowSortOrderDescription =>
      'Razvrsti vrstice žanrov naraščajoče ali padajoče.';

  @override
  String get genresRowItems => 'Elementi v vrsticah žanrov';

  @override
  String get genresRowItemsDescription =>
      'V vrsticah žanrov prikaži filme, serije ali oboje.';

  @override
  String get displayStudiosRows => 'Prikaži vrstico studiev';

  @override
  String get displayStudiosRowsSubtitle =>
      'Prikaže vrstico Studio v razdelkih strani Domov.';

  @override
  String get sinceYouWatched => 'Ker ste si ogledali';

  @override
  String get sinceYouWatchedRowTitle => 'Ker ste si ogledali';

  @override
  String sinceYouWatchedItemRowTitle(String title) {
    return 'Ker ste si ogledali „$title“';
  }

  @override
  String sinceYouWatchedRowNumber(int number) {
    return 'Ker ste si ogledali – vrstica $number';
  }

  @override
  String get displaySinceYouWatchedRows =>
      'Prikaži vrstice „Ker ste si ogledali“';

  @override
  String get displaySinceYouWatchedRowsSubtitle =>
      'Prikažite in prilagodite vrstice „Ker ste si ogledali“ v razdelkih zavihka Domov.';

  @override
  String get sinceYouWatchedSource => 'Vir priporočil';

  @override
  String get sinceYouWatchedSourceDescription =>
      'Izberite vir priporočil (lokalni algoritem po meri „Moonfin priporoča“, priporočila vašega medijskega strežnika „Strežnik priporoča“ ali meritve podobnosti TMDb. Opomba: spletna priporočila zahtevajo integracijo s storitvijo Seerr).';

  @override
  String get sinceYouWatchedSourceLocal => 'Moonfin priporoča';

  @override
  String get sinceYouWatchedSourceServer => 'Priporočila strežnika';

  @override
  String get sinceYouWatchedSourceOnline => 'Podobnost TMDb';

  @override
  String get sinceYouWatchedSourceType => 'Vrsta vira';

  @override
  String get sinceYouWatchedSourceTypeDescription =>
      'Izberite vrsto vsebin za priporočila';

  @override
  String get sinceYouWatchedSourceItem => 'Izvorni element';

  @override
  String get sinceYouWatchedSourceItemDescription =>
      'Izberite izvorno vsebino, na kateri naj temeljijo priporočila';

  @override
  String get sinceYouWatchedRecentlyWatched => 'Nedavno ogledano';

  @override
  String get sinceYouWatchedNumRows => 'Število vrstic za dodajanje';

  @override
  String get sinceYouWatchedNumRowsDescription =>
      'Izberite, koliko vrstic „Ker ste si ogledali“ naj se prikaže (1–5)';

  @override
  String get sinceYouWatchedIncludeWatched => 'Vključi predhodno ogledano';

  @override
  String get sinceYouWatchedIncludeWatchedSubtitle =>
      'Vključi ogledane elemente v priporočila';

  @override
  String get studiosRowSorting => 'Razvrščanje vrstice studiev';

  @override
  String get studiosRowSortingDescription =>
      'Vrstica studiev po imenu, nedavno dodano in drugo.';

  @override
  String get studiosRowSortOrderDescription =>
      'Izberite naraščajoče ali padajoče razvrščanje.';

  @override
  String get selectStudiosToInclude => 'Izberite studie za vključitev';

  @override
  String get selectStudiosToIncludeDescription =>
      'Izberite, katere studie želite vključiti v vrstico na strani Domov.';

  @override
  String get selectAllStudios => 'Izberite Vse';

  @override
  String get deselectAllStudios => 'Odznači vse';

  @override
  String get tvStudiosFilter => 'TV-studii';

  @override
  String get movieStudiosFilter => 'Filmski studii';

  @override
  String get selectedStudiosFilter => 'Izbrani studii';

  @override
  String get unselectedStudiosFilter => 'Neizbrani studii';

  @override
  String get filtersHeader => 'Filtri';

  @override
  String get showHeader => 'Prikaži';

  @override
  String get displayPlaylistsRows => 'Prikaži vrstice seznamov predvajanja';

  @override
  String get displayPlaylistsRowsSubtitle =>
      'V razdelkih domače strani prikaži vrstice seznamov predvajanja.';

  @override
  String get playlistsRowSorting => 'Razvrščanje vrstic seznamov predvajanja';

  @override
  String get playlistsRowSortingDescription =>
      'Vrstice seznamov predvajanja razvrstite po datumu dodajanja, datumu izida, po abecedi in drugih merilih.';

  @override
  String get playlistsRowSortOrderDescription =>
      'Razvrsti vrstice seznamov predvajanja naraščajoče ali padajoče.';

  @override
  String get playlistsRowShowEpisodes => 'Prikaži posamezne epizode';

  @override
  String get playlistsRowShowEpisodesSubtitle =>
      'Razširite serije, da se vsaka epizoda prikaže posebej.';

  @override
  String get displayAudioRows => 'Prikaži zvočne vrstice';

  @override
  String get displayAudioRowsSubtitle =>
      'V razdelkih domače strani prikaži zvočne vrstice.';

  @override
  String get audioRowsSorting => 'Razvrščanje zvočnih vrstic';

  @override
  String get audioRowsSortingDescription =>
      'Zvočne vrstice razvrstite po datumu dodajanja, datumu izida, po abecedi in drugih merilih.';

  @override
  String get audioRowsSortOrderDescription =>
      'Razvrsti vrstice z zvočno vsebino naraščajoče ali padajoče.';

  @override
  String get sorting => 'Razvrščanje';

  @override
  String get imdbRowsSorting => 'Razvrščanje vrstic IMDb';

  @override
  String get imdbRowsSortingDescription =>
      'Razvrščanje vrstic IMDb po imenu, datumu izida, oceni in drugem.';

  @override
  String get imdbRowsSortOrderDescription =>
      'Razvrščanje vrstic IMDb v naraščajočem ali padajočem vrstnem redu.';

  @override
  String get tmdbRowsSorting => 'Razvrščanje vrstic TMDB';

  @override
  String get tmdbRowsSortingDescription =>
      'Razvrstite vrstice TMDB po imenu, datumu izida, oceni in drugem.';

  @override
  String get tmdbRowsSortOrderDescription =>
      'Razvrstite vrstice TMDB naraščajoče ali padajoče.';

  @override
  String get seerrRowsSorting => 'Razvrščanje vrstic Seerr';

  @override
  String get seerrRowsSortingDescription =>
      'Razvrščanje vrstic Seerr po imenu, datumu izida, oceni in drugem.';

  @override
  String get seerrRowsSortOrderDescription =>
      'Razvrstite vrstice Seerr naraščajoče ali padajoče.';

  @override
  String get externalRowSortDefault => 'Privzeto (vrstni red seznama)';

  @override
  String get externalRowSortName => 'Ime';

  @override
  String get externalRowSortReleaseDate => 'Datum izdaje';

  @override
  String get externalRowSortRating => 'Ocena';

  @override
  String get externalRowSortPopularity => 'Priljubljenost';

  @override
  String get externalRowSortShuffle => 'Naključno';

  @override
  String get audioPlaylists => 'Zvočni seznami predvajanja';

  @override
  String get appearance => 'Videz';

  @override
  String get layout => 'Postavitev';

  @override
  String get theme => 'Tema';

  @override
  String get keyboard => 'Tipkovnica';

  @override
  String get navButtons => 'Gumbi';

  @override
  String get rendering => 'Izrisovanje';

  @override
  String get mpvConfiguration => 'Konfiguracija MPV';

  @override
  String get cardSize => 'Card Size';

  @override
  String get externalPlayerApp => 'Zunanja aplikacija za predvajanje';

  @override
  String get externalPlayerAppDescription =>
      'Nastavite zunanji predvajalnik, da omogočite možnost predvajanja z dolgim pritiskom';

  @override
  String get externalPlayerAskEachTimeSubtitle =>
      'Ob začetku predvajanja prikaži izbirnik aplikacij.';

  @override
  String get loadingInstalledPlayers =>
      'Nalaganje nameščenih predvajalnikov...';

  @override
  String get connection => 'Povezava';

  @override
  String get locallyDecodedCodecs => 'Lokalno dekodirani kodeki';

  @override
  String get transcodeTargetCodecs => 'Ciljni kodeki za prekodiranje';

  @override
  String get passthrough => 'Passthrough';

  @override
  String get supportedOnThisDevice => 'Podprto na tej napravi';

  @override
  String get notSupportedOnThisDevice => 'Ni podprto na tej napravi';

  @override
  String get mediaPlayerBehavior => 'Vedenje predvajalnika';

  @override
  String get playbackEnhancements => 'Izboljšave predvajanja';

  @override
  String get alwaysOn => 'Vedno vklopljeno.';

  @override
  String get replaceSkipOutroWithNextUpDisplay =>
      'Zamenjaj gumb Preskoči odjavno špico s prikazom Sledi';

  @override
  String get replaceSkipOutroWithNextUpDisplaySubtitle =>
      'Namesto gumba Preskoči odjavno špico prikaži prekrivko Sledi.';

  @override
  String get playerRouting => 'Usmerjanje predvajalnika';

  @override
  String get preferSoftwareDecoders =>
      'Prednostno uporabi programske dekodirnike';

  @override
  String get preferSoftwareDecodersSubtitle =>
      'Uporabi FFmpeg (zvok) in libgav1 (AV1) pred strojnimi dekodirniki. Onemogočite, če preneha delovati zvočni passthrough prek HDMI.';

  @override
  String get hevcSoftwareDirectPlay =>
      'Neposredno predvajanje HEVC (programsko dekodiranje)';

  @override
  String get hevcSoftwareDirectPlaySubtitle =>
      'Predvajajte HEVC do ločljivosti 1080p iz izvirne datoteke, namesto da jo prekodira strežnik. Ta naprava Apple TV ga dekodira programsko, zato se lahko zahtevnejše 10-bitne datoteke ali datoteke z visoko bitno hitrostjo zatikajo.';

  @override
  String get av1SoftwareUhdDirectPlay =>
      'Neposredno predvajanje 4K AV1 (programsko dekodiranje)';

  @override
  String get av1SoftwareUhdDirectPlaySubtitle =>
      'Predvajajte AV1 nad ločljivostjo 1080p, vključno s HDR10, iz izvirne datoteke, namesto da jo prekodira strežnik. Ta naprava dekodira AV1 programsko, zato se lahko zahtevnejše datoteke 4K ali datoteke z visoko bitno hitrostjo zatikajo.';

  @override
  String get cadenceSlowdown =>
      'Tekoče predvajanje 24 fps na 60-Hz televizorju';

  @override
  String get cadenceSlowdownSubtitle =>
      'Ko je možnost „Uskladi hitrost sličic“ izklopljena, se video s 24 fps predvaja 0,1 % počasneje, da se prilega televizorju brez izpuščenih sličic. Ne uporablja se pri neposrednem prehodu zvoka do sprejemnika.';

  @override
  String get upscaleLowResolutionVideo => 'Povečaj ločljivost videa pod 1080p';

  @override
  String get upscaleLowResolutionVideoSubtitle =>
      'Izostri video SD in 720p, da se prilega vašemu zaslonu. Zahteva iOS, tvOS ali macOS 26 in porabi več energije. HDR in Dolby Vision se predvajata kot običajno.';

  @override
  String get upscaleFullHdVideo => 'Povečaj ločljivost videa 1080p';

  @override
  String get upscaleFullHdVideoSubtitle =>
      'Izostri video 1080p na zaslonih z ločljivostjo nad 1080p, na primer na televizorju 4K. Zahteva iOS, tvOS ali macOS 26 in porabi več energije. Na napravi Apple TV se Dolby Atmos v formatu Dolby Digital Plus predvaja kot navaden prostorski zvok.';

  @override
  String get upscaleAnimationLineArt =>
      'Povečaj ločljivost animejev (risana grafika)';

  @override
  String get upscaleAnimationLineArtSubtitle =>
      'Pri animiranih serijah in vseh vsebinah žanra „Anime“ do ločljivosti 1080p uporablja algoritem za povečanje ločljivosti, prilagojen risani animaciji. Zahteva iOS, tvOS ali macOS 26 in porabi več energije.';

  @override
  String get hdrToneMapping => 'Preslikava tonov HDR';

  @override
  String get hdrToneMappingDescription =>
      'Nastavite najvišjo svetilnost svojega zaslona, da aplikacija Moonfin svetlejše naslove HDR10 tonsko preslika nanjo namesto zaslona. Zahteva tvOS ali macOS 26. Dolby Vision in HDR10+ se predvajata kot običajno. Na napravi Apple TV se Dolby Atmos v formatu Dolby Digital Plus predvaja kot navaden prostorski zvok.';

  @override
  String get binauralHeadphones => 'Binauralni zvok za slušalke';

  @override
  String get binauralHeadphonesSubtitle =>
      'Predvaja zvok 5.1 in 7.1 kot 3D-stereo, da prostorski zvok prihaja od vsepovsod okoli vas. Uporablja se samo, ko so povezane slušalke.';

  @override
  String get atmosSpeakerLayout => 'Razporeditev zvočnikov Atmos';

  @override
  String get atmosSpeakerLayoutDescription =>
      'Ohrani Dolby Atmos pri videoposnetkih, ki jih naprava Apple TV dekodira sama, na primer pri AV1. Izberite razporeditev zvočnikov svojega sprejemnika ali zvočne letve oziroma pustite možnost izklopljeno, če ne podpira formata Atmos.';

  @override
  String get loudnessTarget => 'Ciljna glasnost';

  @override
  String get loudnessTargetDescription =>
      'Filme in serije s tišjim zvokom okrepi na enakomerno glasnost. Glasnosti nikoli ne zniža. Ko je možnost vklopljena, se Atmos predvaja kot navaden prostorski zvok, neposredni prehod pa je izklopljen.';

  @override
  String get loudnessTargetStandard => 'Standardna (-24 LUFS)';

  @override
  String get loudnessTargetLoud => 'Glasna (-16 LUFS)';

  @override
  String get bufferAhead => 'Medpomnjenje vnaprej';

  @override
  String get bufferAheadDescription =>
      'Koliko videa se med predvajanjem naloži vnaprej. Večja vrednost pomaga pri šibki povezavi, vendar porabi več prostora za shranjevanje. Na TV v živo in prekodirane videoposnetke ne vpliva.';

  @override
  String get bufferAheadWholeVideo => 'Celoten video';

  @override
  String get cadenceTipTitle => 'Vklopite „Uskladi hitrost sličic“';

  @override
  String get cadenceTipMessage =>
      'Tega videa ni mogoče tekoče predvajati pri trenutni frekvenci osveževanja televizorja. Na napravi Apple TV odprite Nastavitve > Video in zvok > Uskladi vsebino in vklopite Uskladi hitrost sličic.';

  @override
  String get cadenceTipSlowdownHint =>
      'Ali pa v aplikaciji Moonfin v razdelku Predvajanje > Kakovost in dekodiranje vklopite možnost „Tekoče predvajanje 24 fps na 60-Hz televizorju“.';

  @override
  String get useExternalPlayer => 'Use external player';

  @override
  String get useExternalPlayerSubtitle =>
      'Predvajanje videa odpri v izbrani zunanji aplikaciji na Android TV.';

  @override
  String get externalPlayerLiveTvOnly => 'Samo TV v živo';

  @override
  String get externalPlayerLiveTvOnlySubtitle =>
      'Za TV v živo uporabljajte zunanji predvajalnik, za vse drugo pa vgrajenega.';

  @override
  String get automaticQueuing => 'Samodejno uvrščanje v vrsto';

  @override
  String get preferSdhSubtitles => 'Prednostno uporabi podnapise SDH';

  @override
  String get preferSdhSubtitlesSubtitle =>
      'Pri samodejni izbiri daj prednost sledem podnapisov SDH/CC.';

  @override
  String get preferTextSubtitles => 'Daj prednost besedilnim podnapisom';

  @override
  String get preferTextSubtitlesSubtitle =>
      'Daje prednost besedilnim podnapisom (SRT, VTT) pred slikovnimi formati (PGS, VobSub).';

  @override
  String get preferExternalSubtitles => 'Daj prednost zunanjim podnapisom';

  @override
  String get preferExternalSubtitlesSubtitle =>
      'Daje prednost zunanjim datotekam s podnapisi pred vdelanimi zapisi.';

  @override
  String get rewindSubtitles => 'Podnapisi ob kratkem previjanju nazaj';

  @override
  String get rewindSubtitlesDescription =>
      'Če so podnapisi izklopljeni, se ob previjanju nazaj za 30 sekund ali manj prikažejo, dokler predvajanje ne dohiti prvotnega mesta.';

  @override
  String get quickSubtitleToggle => 'Hiter preklop podnapisov';

  @override
  String get quickSubtitleToggleDescriptionTv =>
      'Ko so kontrolniki skriti, pritisnite gumb gor ali na kratko pritisnite gumb CC na daljinskem upravljalniku, da vklopite ali izklopite podnapise. Za izbiro zapisa dolgo pritisnite CC.';

  @override
  String get quickSubtitleToggleDescriptionMobile =>
      'Tapnite gumb za podnapise za njihov vklop ali izklop. Za izbiro zapisa ga dolgo pritisnite.';

  @override
  String get quickSubtitleToggleDescriptionDesktop =>
      'Pritisnite C ali kliknite gumb za podnapise za njihov vklop ali izklop. Za izbiro zapisa pridržite gumb.';

  @override
  String get quickSubtitleToggleToast => 'Obvestilo ob preklopu podnapisov';

  @override
  String get quickSubtitleToggleToastDescription =>
      'Prikažite kratko obvestilo ob hitrem preklopu podnapisov.';

  @override
  String get playerSubtitlesOff => 'Podnapisi: izklopljeni';

  @override
  String playerSubtitlesOn(String track) {
    return 'Podnapisi: $track';
  }

  @override
  String get playerNoSubtitlesAvailable => 'Podnapisi niso na voljo';

  @override
  String get webDiagnostics => 'Spletna diagnostika';

  @override
  String get webDiagnosticsTitle => 'Spletna diagnostika Moonfin';

  @override
  String get webDiagnosticsIntro =>
      'Na tej strani lahko diagnosticirate težave s povezljivostjo v brskalniku (CORS, mešana vsebina in nastavitve odkrivanja).';

  @override
  String get webDiagnosticsDetectedMixedContentFailure =>
      'Zaznana napaka zaradi mešane vsebine';

  @override
  String get webDiagnosticsDetectedCorsPreflightFailure =>
      'Zaznana napaka CORS/preflight';

  @override
  String get webDiagnosticsMixedContentFailureBody =>
      'Moonfin je zaznal, da stran HTTPS poskuša klicati URL strežnika prek HTTP. Brskalniki to zahtevo blokirajo, preden doseže vaš strežnik.';

  @override
  String get webDiagnosticsCorsFailureBody =>
      'Moonfin je zaznal napako zahteve na ravni brskalnika, ki jo običajno povzročijo manjkajoče glave CORS ali preflight na predstavnostnem strežniku.';

  @override
  String webDiagnosticsTargetUrl(String url) {
    return 'Ciljni URL: $url';
  }

  @override
  String webDiagnosticsDetail(String detail) {
    return 'Podrobnosti: $detail';
  }

  @override
  String get webDiagnosticsCurrentRuntimeContext =>
      'Trenutni kontekst izvajanja';

  @override
  String get webDiagnosticsOrigin => 'Origin';

  @override
  String get webDiagnosticsScheme => 'Shema';

  @override
  String get webDiagnosticsPluginMode => 'Način vtičnika';

  @override
  String get webDiagnosticsWebRtcScan => 'Pregled WebRTC';

  @override
  String get webDiagnosticsForcedServerUrl => 'Vsiljeni URL strežnika';

  @override
  String get webDiagnosticsDefaultServerUrl => 'Privzeti URL strežnika';

  @override
  String get webDiagnosticsDiscoveryProxyUrl =>
      'URL posredniškega strežnika za odkrivanje';

  @override
  String get notConfigured => 'ni nastavljeno';

  @override
  String get webDiagnosticsMixedContent => 'Mešana vsebina';

  @override
  String get webDiagnosticsMixedContentDetected =>
      'Ta stran je naložena prek HTTPS, vendar en ali več nastavljenih URL-jev uporablja HTTP. Brskalniki stranem HTTPS preprečujejo klice na vmesnike API prek HTTP.';

  @override
  String get webDiagnosticsMixedContentFix =>
      'Rešitev: predstavnostni strežnik ali posredniško končno točko ponudite prek HTTPS ali pa Moonfin nalagajte prek HTTP samo v zaupanja vrednih lokalnih omrežjih.';

  @override
  String get webDiagnosticsNoMixedContentDetected =>
      'V trenutnih nastavitvah izvajanja ni zaznane očitne konfiguracije z mešano vsebino.';

  @override
  String get webDiagnosticsCorsChecklist => 'Kontrolni seznam CORS';

  @override
  String get webDiagnosticsCorsChecklistItem1 =>
      '• Dovolite origin brskalnika v Access-Control-Allow-Origin.';

  @override
  String get webDiagnosticsCorsChecklistItem2 =>
      '• V Access-Control-Allow-Headers vključite Authorization, X-Emby-Authorization in X-Emby-Token.';

  @override
  String get webDiagnosticsCorsChecklistItem3 =>
      '• Izpostavite Content-Range in Accept-Ranges za pretakanje in iskanje po posnetku.';

  @override
  String get webDiagnosticsCorsChecklistItem4 =>
      '• Na zahteve OPTIONS preflight odgovarjajte s 204.';

  @override
  String get webDiagnosticsHeaderSnippetTitle => 'Primer glav (slog nginx)';

  @override
  String get note => 'Opomba';

  @override
  String get webDiagnosticsNonWebNote =>
      'Ta diagnostična pot je namenjena spletnim gradnjam. Če to vidite na drugi platformi, ta preverjanja morda ne veljajo.';

  @override
  String get backToServerSelect => 'Nazaj na izbiro strežnika';

  @override
  String get signOutAllUsers => 'Odjavi vse uporabnike';

  @override
  String get voiceSearchPermissionPermanentlyDenied =>
      'Dovoljenje za mikrofon je trajno zavrnjeno. Omogočite ga v sistemskih nastavitvah.';

  @override
  String get voiceSearchPermissionRequired =>
      'Glasovno iskanje zahteva dovoljenje za mikrofon.';

  @override
  String get voiceSearchNoMatch => 'Nismo razumeli. Poskusite znova.';

  @override
  String get voiceSearchNoSpeechDetected =>
      'Zaznanega ni bilo nobenega govora.';

  @override
  String get voiceSearchMicrophoneError => 'Napaka mikrofona.';

  @override
  String get voiceSearchNeedsInternet => 'Glasovno iskanje potrebuje internet.';

  @override
  String get voiceSearchServiceBusy =>
      'Glasovna storitev je zasedena. Poskusite znova.';

  @override
  String get microphonePermissionPermanentlyDenied =>
      'Dovoljenje za mikrofon je trajno zavrnjeno.';

  @override
  String get microphonePermissionDenied =>
      'Dovoljenje za mikrofon je zavrnjeno.';

  @override
  String get speechRecognitionUnavailable =>
      'Prepoznavanje govora na tej napravi ni na voljo.';

  @override
  String get openIosRoutePicker => 'Odpri izbirnik izhoda iOS';

  @override
  String get airPlayRoutePickerUnavailable =>
      'Izbirnik izhoda AirPlay na tej napravi ni na voljo.';

  @override
  String get videos => 'Videi';

  @override
  String get programs => 'Oddaje';

  @override
  String get songs => 'Skladbe';

  @override
  String get photoAlbums => 'Foto albumi';

  @override
  String get photos => 'Fotografije';

  @override
  String get people => 'Osebe';

  @override
  String get recentlyReleasedEpisodes => 'Nedavno izdane epizode';

  @override
  String get watchAgain => 'Poglej znova';

  @override
  String get guestAppearances => 'Gostujoči nastopi';

  @override
  String get appearancesSeerr => 'Nastopi (Seerr)';

  @override
  String get crewContributionsSeerr => 'Prispevki ekipe (Seerr)';

  @override
  String get personWebsite => 'Uradna spletna stran';

  @override
  String get watchWithGroup => 'Glej s skupino';

  @override
  String get watchPartyGroupSubtitles => 'Podnapisi za vse';

  @override
  String get watchPartyOwnSubtitles => 'Izbira posameznika';

  @override
  String get watchPartyLobby => 'V preddverju';

  @override
  String get watchPartyUpNextLabel => 'Naslednje na vrsti';

  @override
  String get watchPartyRoomSettings => 'Nastavitve sobe';

  @override
  String get watchPartyCodeOrLink => 'Koda sobe ali povezava za povabilo';

  @override
  String get watchPartyCopyInvite => 'Kopiraj povezavo za povabilo';

  @override
  String get watchPartyInviteCopied => 'Povezava za povabilo je kopirana';

  @override
  String get watchPartyLetEveryoneVote => 'Vsi lahko glasujejo o filmih';

  @override
  String get watchPartyVoteHelp =>
      'Dodajte filme, o katerih lahko glasujejo vsi, nato pa predvajajte želenega. Epizode serij še vedno izbirate sami.';

  @override
  String get watchPartyGuestVoteHelp =>
      'Glasujte za to, kar želite gledati. Gostitelj nato predvaja izbrani naslov.';

  @override
  String get watchPartySearchMovies => 'Išči filme';

  @override
  String get watchPartyNoSuggestions => 'Še ni filmov za glasovanje.';

  @override
  String get watchPartySuggested => 'Dodano v glasovanje za skupinski ogled';

  @override
  String watchPartyVoteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count glasov',
      few: '$count glasovi',
      two: '$count glasova',
      one: '$count glas',
    );
    return '$_temp0';
  }

  @override
  String get watchParty => 'Skupinski ogled';

  @override
  String get watchPartyUnavailable =>
      'Ta strežnik ne ponuja skupinskega ogleda.';

  @override
  String get watchPartyRoomCode => 'Koda sobe';

  @override
  String get watchPartyStart => 'Začni skupinski ogled';

  @override
  String get watchPartyPickTitle =>
      'Odprite naslov in izberite „Glej s skupino“, da določite, kaj bodo gledali vsi.';

  @override
  String get watchPartyWaitingForHost => 'Čakanje na gostiteljev izbor.';

  @override
  String get watchPartyShareCode =>
      'Drugi se pridružijo s to kodo na zaslonu skupinskega ogleda.';

  @override
  String get watchPartyReconnecting => 'Ponovno povezovanje ...';

  @override
  String get watchPartyOffline => 'brez povezave';

  @override
  String get watchPartyStartForEveryone => 'Začni za vse';

  @override
  String watchPartyResumeAt(String time) {
    return 'Nadaljuj pri $time';
  }

  @override
  String get watchPartyStartFromBeginning => 'Začni od začetka';

  @override
  String watchPartyResumeWhere(String name) {
    return 'Mesto, kjer je uporabnik $name končal – najzgodnejši položaj med vsemi tukaj.';
  }

  @override
  String get watchPartyResumeEarliest =>
      'Najzgodnejša točka, ki jo je dosegel kdor koli tukaj.';

  @override
  String get watchPartyResumeYours =>
      'Kjer ste končali. Vsi začnejo na tem mestu.';

  @override
  String watchPartyResumeNotStarted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count oseb še ni začelo z ogledom.',
      few: '$count osebe še niso začele z ogledom.',
      two: '$count osebi še nista začeli z ogledom.',
      one: '$count oseba še ni začela z ogledom.',
    );
    return '$_temp0';
  }

  @override
  String get watchPartyBackToLobby => 'Nazaj v preddverje';

  @override
  String get watchPartyGuestsCanPause =>
      'Gostje lahko predvajajo in začasno ustavijo';

  @override
  String get watchPartyEnd => 'Končaj za vse';

  @override
  String get watchPartyEnded => 'Skupinski ogled se je končal.';

  @override
  String get watchPartyStaged => 'Izbrano za skupinski ogled';

  @override
  String watchPartyUpNext(String title) {
    return 'Naslednje na vrsti: $title';
  }

  @override
  String get watchParties => 'SyncPlay omogočen';

  @override
  String get watchPartyStartWith => 'Za skupinske oglede uporabi';

  @override
  String get watchPartyServiceMoonbaseHint =>
      'Klepet, odzivi in glasovanje. Deluje prek storitve Moonbase.';

  @override
  String get watchPartyServiceSyncPlayHint =>
      'Vgrajeno v Jellyfin. Pridružijo se lahko prijatelji v drugih aplikacijah Jellyfin.';

  @override
  String get watchPartyServiceNote =>
      'Pridružite se lahko sobam obeh vrst. S tem izberete le vrsto sobe, ki jo začnete sami.';

  @override
  String get watchPartyDuringParty => 'Med skupinskim ogledom';

  @override
  String get watchPartyChatOverlay => 'Prikaži klepet čez videoposnetek';

  @override
  String get watchPartyChatOverlaySubtitle =>
      'Nova sporočila se prikažejo za nekaj sekund';

  @override
  String get watchPartyAlerts => 'Obvestila o skupinskih ogledih';

  @override
  String get watchPartyAlertsSubtitle =>
      'Obvesti me, ko kdo na tem strežniku začne skupinski ogled';

  @override
  String get watchPartyJoinWithCode => 'Pridruži se s kodo';

  @override
  String get watchPartyOnThisServer => 'Na tem strežniku';

  @override
  String watchPartyCountOnServer(int count) {
    return 'Na tem strežniku: $count';
  }

  @override
  String get watchPartyRoomsHint =>
      'Za pridružitev potrebujete dostop do elementa. Soba se zapre, ko jo zapusti zadnja oseba.';

  @override
  String get watchPartyRoomsEmpty =>
      'Skupinski ogledi, ki se jim lahko pridružite, se prikažejo tukaj. Ste od koga dobili kodo? Izberite „Pridruži se s kodo“.';

  @override
  String get watchPartyPasteHint =>
      'Sem lahko prilepite tudi povezavo za povabilo. V telefonu povezava odpre Moonfin neposredno v skupinski ogled.';

  @override
  String watchPartyWatchingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gledalcev',
      few: '$count gledalci',
      two: '$count gledalca',
      one: '$count gledalec',
    );
    return '$_temp0';
  }

  @override
  String watchPartyHostsParty(String name) {
    return 'Skupinski ogled ($name)';
  }

  @override
  String get watchPartyEveryoneControlsShort => 'Upravljajo vsi';

  @override
  String get watchPartyVotingNow => 'Glasovanje o izboru za ogled';

  @override
  String get watchPartyNeedsMoonbase =>
      'Skupinski ogledi na tem strežniku zahtevajo Moonbase';

  @override
  String get watchPartyNeedsMoonbaseHint =>
      'Prosite skrbnika strežnika, naj namesti vtičnik Moonbase. Na strežniku Jellyfin funkcija SyncPlay še vedno deluje brez njega.';

  @override
  String get watchPartyWrongPin => 'Ta koda PIN ni pravilna. Poskusite znova.';

  @override
  String get watchPartyTooManyTries => 'Preveč poskusov. Počakajte minuto.';

  @override
  String get watchPartyFull => 'Ta skupinski ogled je poln.';

  @override
  String get watchPartyNoSuchCode => 'Nobena soba nima te kode.';

  @override
  String get watchPartyNoAccess => 'Nimate dostopa do vsebine, ki jo gledajo.';

  @override
  String get watchPartyRemoved =>
      'Gostitelj vas je odstranil iz skupinskega ogleda.';

  @override
  String get watchPartyYours => 'Vaš skupinski ogled';

  @override
  String get watchPartyInviteHint =>
      'Prilepite jo v poljuben klepet. Odpre stran na tem strežniku z gumbom „Odpri v aplikaciji Moonfin“.';

  @override
  String get watchPartySendInvite => 'Pošljite povabilo';

  @override
  String get watchPartyScanInvite =>
      'Skenirajte s telefonom, da dobite povezavo do povabila, in jo nato pošljite. Ali pa preprosto delite kodo.';

  @override
  String get watchPartyStartsTogether =>
      'Predvajanje počaka na predvajalnike vseh udeležencev, največ 10 sekund, nato pa odšteva 3, 2, 1.';

  @override
  String get watchPartyStatusInSync => 'Sinhronizirano';

  @override
  String get watchPartyStatusCatchingUp => 'Dohitevanje';

  @override
  String get watchPartyStatusBuffering => 'Medpomnjenje';

  @override
  String get watchPartyStatusNotWatching => 'Ne gleda';

  @override
  String get watchPartyStatusReady => 'Pripravljen';

  @override
  String get watchPartyStatusJoining => 'Pridruževanje';

  @override
  String get watchPartyHost => 'Gostitelj';

  @override
  String watchPartyWaitingFor(String name) {
    return 'Čakanje na predvajalnik uporabnika $name';
  }

  @override
  String watchPartyWaitingForCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Čakanje na $count predvajalnikov',
      few: 'Čakanje na $count predvajalnike',
      two: 'Čakanje na $count predvajalnika',
      one: 'Čakanje na $count predvajalnik',
    );
    return '$_temp0';
  }

  @override
  String watchPartyStartingAnyway(int seconds) {
    return 'Začetek vseeno čez $seconds s';
  }

  @override
  String get watchPartyStartingTogether => 'Začenjamo skupaj';

  @override
  String watchPartyToastPaused(String name) {
    return 'Uporabnik $name je začasno ustavil predvajanje';
  }

  @override
  String watchPartyToastResumed(String name) {
    return 'Uporabnik $name je nadaljeval predvajanje';
  }

  @override
  String watchPartyToastSkipped(String name, String time) {
    return 'Uporabnik $name je preskočil na $time';
  }

  @override
  String watchPartyToastJoined(String name) {
    return 'Uporabnik $name se je pridružil';
  }

  @override
  String watchPartyToastLeft(String name) {
    return 'Uporabnik $name je odšel';
  }

  @override
  String watchPartyToastSwitched(String name, String title) {
    return 'Uporabnik $name je preklopil na $title';
  }

  @override
  String get watchPartyToastYouAreHost => 'Zdaj ste gostitelj';

  @override
  String watchPartyToastNewHost(String name) {
    return 'Uporabnik $name je zdaj gostitelj';
  }

  @override
  String get watchPartyToastEveryoneControls =>
      'Zdaj lahko vsi upravljajo predvajanje';

  @override
  String get watchPartyToastHostControls =>
      'Predvajanje zdaj upravlja samo gostitelj';

  @override
  String get watchPartyOnlyHostControls =>
      'Predvajanje lahko upravlja samo gostitelj.';

  @override
  String get watchPartyToastReconnecting =>
      'Ponovno povezovanje s skupnim ogledom ...';

  @override
  String get watchPartyToastReconnected => 'Nazaj v skupnem ogledu';

  @override
  String watchPartyToastEnded(String name) {
    return 'Oseba $name je končala skupinski ogled';
  }

  @override
  String get watchPartyChat => 'Klepet';

  @override
  String get watchPartySendToParty => 'Pošlji v skupni ogled';

  @override
  String get watchPartyBackToClose => 'Nazaj za zaprtje';

  @override
  String get watchPartyType => 'Vrsta';

  @override
  String get watchPartyReplyHaha => 'Haha';

  @override
  String get watchPartyReplyNoWay => 'Nemogoče';

  @override
  String get watchPartyReplyPausePlease => 'Premor, prosim';

  @override
  String get watchPartyReplyBrb => 'Takoj sem nazaj';

  @override
  String get watchPartyReplyAgain => 'Še enkrat!';

  @override
  String get watchPartyReactionLove => 'Obožujem';

  @override
  String get watchPartyReactionHaha => 'Haha';

  @override
  String get watchPartyReactionWow => 'Vau';

  @override
  String get watchPartyReactionSad => 'Žalostno';

  @override
  String get watchPartyReactionFire => 'Ogenj';

  @override
  String get watchPartyReactionPopcorn => 'Pokovka';

  @override
  String get watchPartyMakeHost => 'Dodeli vlogo gostitelja';

  @override
  String get watchPartyEveryoneControls => 'Vsi lahko upravljajo predvajanje';

  @override
  String get watchPartyEveryoneControlsHint =>
      'Vsakdo lahko predvaja, začasno ustavi in preskoči';

  @override
  String get watchPartyRoomPin => 'PIN sobe';

  @override
  String get watchPartyRoomPinHint => 'Zahtevaj kodo PIN pred pridružitvijo';

  @override
  String get watchPartyPinDigits => '4 do 8 števk';

  @override
  String get watchPartyLeave => 'Zapusti';

  @override
  String watchPartyLeaveHandsOver(String name) {
    return 'Zapusti · gosti $name';
  }

  @override
  String watchPartyStartedBy(String name) {
    return 'Uporabnik $name je začel skupinski ogled';
  }

  @override
  String watchPartyInLobbyCount(String title, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$title · $count oseb v preddverju',
      few: '$title · $count osebe v preddverju',
      two: '$title · $count osebi v preddverju',
      one: '$title · $count oseba v preddverju',
    );
    return '$_temp0';
  }

  @override
  String get watchPartyFirstOnHome =>
      'Na prvem mestu je med skupinskimi ogledi v razdelku Domov';

  @override
  String watchPartyAddServerQuestion(String address) {
    return 'To povabilo velja za strežnik, ki ga še niste dodali: $address. Dodajte ga in se prijavite, da se pridružite.';
  }

  @override
  String get disk => 'Disk';

  @override
  String get openInBrowser => 'Odpri v brskalniku';

  @override
  String get achievementBadges => 'Značke za dosežke';

  @override
  String get achievementBadgesSubtitle =>
      'Značke, uvrstitve in izzivi, ki si jih prislužite z gledanjem';

  @override
  String get achievementsBadges => 'Značke';

  @override
  String achievementsBadgeCount(int unlocked, int total) {
    return '$unlocked od $total značk';
  }

  @override
  String get achievementsUnlockToasts => 'Obvestila ob odklepanju';

  @override
  String get achievementsUnlockToastsSubtitle =>
      'Prikaže obvestilo, ko odklenete značko';

  @override
  String get achievementsUnlockedNotification => 'Odklenjen dosežek';

  @override
  String achievementsUnlockedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Odklenjenih $count dosežkov',
      few: 'Odklenjeni $count dosežki',
      two: 'Odklenjena $count dosežka',
      one: 'Odklenjen $count dosežek',
    );
    return '$_temp0';
  }

  @override
  String achievementsUnlockedMore(int count) {
    return '+$count več';
  }

  @override
  String get achievementsQuests => 'Izzivi';

  @override
  String achievementsQuestCount(int count) {
    return 'Dokončano: $count';
  }

  @override
  String get achievementsLeaderboard => 'Lestvica';

  @override
  String get achievementsLeaderboardSubtitle =>
      'Primerjava z drugimi uporabniki na tem strežniku';

  @override
  String get achievementsRecap => 'Povzetek';

  @override
  String get achievementsRecapSubtitle => 'Kaj ste nedavno gledali';

  @override
  String get achievementsLibraryCompletion => 'Dokončanost knjižnice';

  @override
  String achievementsLibraryCount(int count) {
    return '$count knjižnic';
  }

  @override
  String achievementsScore(int score) {
    return 'Točke: $score';
  }

  @override
  String get achievementsScoreLabel => 'Točke';

  @override
  String get achievementsTopRank => 'Dosežena najvišja stopnja';

  @override
  String achievementsPointsToNextRank(int points, String tier) {
    return '$points točk do stopnje $tier';
  }

  @override
  String achievementsCurrentStreak(int days) {
    return '$days-dnevni niz';
  }

  @override
  String achievementsBestStreak(int days) {
    return 'Najboljši: $days dni';
  }

  @override
  String get achievementsShowcase => 'Vitrina';

  @override
  String get achievementsUnlocked => 'Odklenjene';

  @override
  String get achievementsLocked => 'Zaklenjene';

  @override
  String get achievementsNothingHere => 'Tukaj še ni ničesar.';

  @override
  String get achievementsHiddenBadge => 'Skriti dosežek';

  @override
  String achievementsUnlockedOn(String date) {
    return 'Odklenjeno $date';
  }

  @override
  String achievementsPoints(int points) {
    return '$points točk';
  }

  @override
  String get achievementsDailyQuests => 'Dnevno';

  @override
  String get achievementsWeeklyQuests => 'Tedensko';

  @override
  String achievementsQuestReward(int points) {
    return '+$points';
  }

  @override
  String get achievementsRerollDaily => 'Zamenjaj dnevne izzive';

  @override
  String get achievementsRerollWeekly => 'Zamenjaj tedenske izzive';

  @override
  String get achievementsRerollOffer => 'Zamenjajte ta nabor z drugim';

  @override
  String get achievementsRerollSpentDaily =>
      'Porabljeno danes, znova na voljo ob polnoči (UTC)';

  @override
  String get achievementsRerollSpentWeekly =>
      'Porabljeno ta teden, znova na voljo v ponedeljek (UTC)';

  @override
  String get achievementsRerollConfirm => 'Želite zamenjati te izzive?';

  @override
  String get achievementsRerollConfirmBody =>
      'Na voljo imate eno dnevno in eno tedensko zamenjavo, to dejanje pa jo bo porabilo.';

  @override
  String get achievementsRerollFailed =>
      'Teh izzivov ni bilo mogoče zamenjati.';

  @override
  String get achievementsSuggested => 'Predlogi za ogled';

  @override
  String get achievementsNoSuggestions => 'Za to značko ni predlogov.';

  @override
  String get achievementsProgressLabel => 'Napredek';

  @override
  String get achievementsLoadout => 'Oprema';

  @override
  String get achievementsLoadoutSubtitle => 'Točke za porabo in vaše okrepitve';

  @override
  String get achievementsAppearance => 'Videz';

  @override
  String get achievementsAppearanceSubtitle =>
      'Avatar in naziv na vašem profilu';

  @override
  String get achievementsAvatars => 'Avatarji';

  @override
  String get achievementsTitles => 'Naslovi';

  @override
  String get achievementsEquipped => 'V uporabi';

  @override
  String get achievementsOwned => 'V lasti';

  @override
  String achievementsEarnedAt(int score) {
    return 'Prisluženo pri $score skupnih točkah';
  }

  @override
  String get achievementsAppearanceEmpty =>
      'Ta strežnik nima avatarjev ali nazivov za uporabo.';

  @override
  String get achievementsAppearanceFailed =>
      'Videza profila ni bilo mogoče spremeniti.';

  @override
  String get achievementsPowerUps => 'Okrepitve';

  @override
  String get achievementsStats => 'Statistika';

  @override
  String get achievementsStatsSubtitle => 'Vaši rekordi in stanje strežnika';

  @override
  String get achievementsStatsWatched => 'Ogledano';

  @override
  String get achievementsStatsBests => 'Rekordi';

  @override
  String get achievementsStatsHabits => 'Navade';

  @override
  String get achievementsStatsVariety => 'Raznolikost';

  @override
  String get achievementsStatsServer => 'Ta strežnik';

  @override
  String get achievementsStatsClock => 'Kdaj gledate';

  @override
  String get achievementsStatItems => 'Ogledani elementi';

  @override
  String get achievementsStatMovies => 'Ogledani filmi';

  @override
  String get achievementsStatSeries => 'Dokončane serije';

  @override
  String get achievementsStatHours => 'Ure gledanja';

  @override
  String get achievementsStatDays => 'Dni gledanja';

  @override
  String get achievementsStatRewatches => 'Ponovni ogledi';

  @override
  String get achievementsStatBestWatchStreak => 'Najboljši niz gledanja';

  @override
  String get achievementsStatBestLoginStreak => 'Najboljši niz prijav';

  @override
  String get achievementsStatMostEpisodes => 'Največ epizod v enem dnevu';

  @override
  String get achievementsStatMostMovies => 'Največ filmov v enem dnevu';

  @override
  String get achievementsStatLongestItem => 'Najdaljša posamezna vsebina';

  @override
  String get achievementsStatBestCombo => 'Najboljši niz';

  @override
  String get achievementsStatLateNight => 'Pozni nočni ogledi';

  @override
  String get achievementsStatEarlyMorning => 'Zgodnji jutranji ogledi';

  @override
  String get achievementsStatWeekend => 'Ogledi ob koncu tedna';

  @override
  String get achievementsStatDaysSignedIn => 'Dni prijave';

  @override
  String get achievementsStatLibraries => 'Obiskane knjižnice';

  @override
  String get achievementsStatGenres => 'Ogledani žanri';

  @override
  String get achievementsStatDecades => 'Ogledana desetletja';

  @override
  String get achievementsStatCountries => 'Ogledane države';

  @override
  String get achievementsStatLanguages => 'Jeziki ogledanih vsebin';

  @override
  String get achievementsStatUsers => 'Uporabniki';

  @override
  String get achievementsStatBadgesUnlocked => 'Odklenjene značke';

  @override
  String get achievementsStatScoreEarned => 'Pridobljene točke';

  @override
  String get achievementsStatCommonBadge => 'Najpogostejša značka';

  @override
  String get achievementsActivity => 'dejavnost';

  @override
  String get achievementsActivitySubtitle =>
      'Kaj je bilo na strežniku nedavno odklenjeno';

  @override
  String achievementsActivityUnlocked(String user, String badge) {
    return '$user: odklenjena značka $badge';
  }

  @override
  String get achievementsShop => 'Trgovina';

  @override
  String get achievementsShopSubtitle => 'Porabite točke za dodatne okrepitve';

  @override
  String achievementsShopPack(String name, int count) {
    return '$name ×$count';
  }

  @override
  String get achievementsShopEmpty => 'Trenutno ni ničesar naprodaj.';

  @override
  String get achievementsBuyConfirm => 'Želite to kupiti?';

  @override
  String get achievementsBuyConfirmBody =>
      'Odšteje se neposredno iz vaših zbranih točk.';

  @override
  String get achievementsBuyFailed => 'Nakupa ni bilo mogoče opraviti.';

  @override
  String get achievementsScoreBank => 'Razpoložljive točke';

  @override
  String get achievementsBoost => 'Povečanje XP';

  @override
  String get achievementsBoostBody =>
      'Podvoji točke za eno uro. Ponovna uporaba znova zažene časovnik.';

  @override
  String get achievementsDoubleCredit => 'Dvojne točke';

  @override
  String get achievementsDoubleCreditBody =>
      'Naslednja vsebina, ki jo dokončate, se za značke šteje dvojno.';

  @override
  String get achievementsStreakFreeze => 'Zamrznitev niza';

  @override
  String get achievementsStreakFreezeBody =>
      'Pokrije en zamujen dan. V zalogi je lahko največ 1.';

  @override
  String achievementsPowerUpHeld(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count v lasti',
      few: '$count v lasti',
      two: '$count v lasti',
      one: '$count v lasti',
      zero: 'Ni v lasti',
    );
    return '$_temp0';
  }

  @override
  String get achievementsPowerUpActive => 'Trenutno aktivno';

  @override
  String get achievementsUsePowerUp => 'Želite uporabiti to okrepitev?';

  @override
  String get achievementsUsePowerUpBody => 'Porabi se takoj, ko potrdite.';

  @override
  String get achievementsPowerUpFailed =>
      'Te okrepitve ni bilo mogoče uporabiti.';

  @override
  String get achievementsHours => 'Ure';

  @override
  String get achievementsStreak => 'Niz';

  @override
  String get achievementsPeriodWeek => 'Teden';

  @override
  String get achievementsPeriodMonth => 'Mesec';

  @override
  String get achievementsPeriodYear => 'Leto';

  @override
  String achievementsDaysWatched(int count) {
    return '$count dni gledanja';
  }

  @override
  String achievementsBadgesEarned(int count) {
    return 'Pridobljene značke: $count';
  }

  @override
  String get achievementsTopDirectors => 'Najbolj gledani režiserji';

  @override
  String get achievementsTopActors => 'Najbolj gledani igralci';

  @override
  String get achievementsLoadFailed =>
      'Vaših dosežkov ni bilo mogoče naložiti.';

  @override
  String get friends => 'Prijatelji';

  @override
  String get friendsSubtitle =>
      'Oglejte si, kdo je dosegljiv, in klepetajte z osebami na tem strežniku';

  @override
  String get friendsShowButton => 'Prikaži gumb za prijatelje';

  @override
  String get friendsShowButtonSubtitle =>
      'Prijatelji in klepet iz vtičnika Achievement Badges';

  @override
  String get friendsMessages => 'Sporočila';

  @override
  String friendsUnreadCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count neprebranih sporočil',
      few: '$count neprebrana sporočila',
      two: '$count neprebrani sporočili',
      one: '$count neprebrano sporočilo',
      zero: 'Ni neprebranih sporočil',
    );
    return '$_temp0';
  }

  @override
  String get friendsRequests => 'Prošnje za prijateljstvo';

  @override
  String friendsRequestCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jih čaka na vas',
      few: '$count čakajo na vas',
      two: '$count čakata na vas',
      one: '$count čaka na vas',
      zero: 'Nič ne čaka',
    );
    return '$_temp0';
  }

  @override
  String get friendsAdd => 'Dodaj prijatelje';

  @override
  String get friendsAddSubtitle => 'Poiščite osebe na tem strežniku';

  @override
  String get friendsPrivacy => 'Zasebnost';

  @override
  String get friendsPrivacySubtitle => 'Kaj lahko vidijo vaši prijatelji';

  @override
  String get friendsOnline => 'Na spletu';

  @override
  String get friendsOffline => 'Brez povezave';

  @override
  String get friendsNone =>
      'Še nimate prijateljev. Dodajte osebe s tega strežnika, da jih boste videli tukaj.';

  @override
  String friendsWatching(String title) {
    return 'Gleda: $title';
  }

  @override
  String friendsLastWatched(String title) {
    return 'Nazadnje gledano: $title';
  }

  @override
  String friendsLastSeen(String time) {
    return 'Nazadnje na spletu $time';
  }

  @override
  String get friendsLoadFailed =>
      'Tega ni bilo mogoče naložiti. Preverite povezavo in poskusite znova.';

  @override
  String get friendsActionFailed =>
      'To ni uspelo. Poskusite znova čez trenutek.';

  @override
  String get friendsIncoming => 'Čakajo na vas';

  @override
  String get friendsOutgoing => 'Vaše poslane prošnje';

  @override
  String get friendsNoRequests => 'Ni prošenj za prijateljstvo.';

  @override
  String get friendsAccept => 'Sprejmi';

  @override
  String get friendsDecline => 'Zavrni';

  @override
  String get friendsCancelRequest => 'Prekliči prošnjo';

  @override
  String friendsRequestFrom(String name) {
    return '$name vas želi dodati med prijatelje';
  }

  @override
  String friendsCancelRequestBody(String name) {
    return 'Ali želite umakniti prošnjo, ki ste jo poslali uporabniku $name?';
  }

  @override
  String get friendsSearchHint => 'Išči osebe';

  @override
  String get friendsNoMatches => 'Temu imenu ne ustreza nihče.';

  @override
  String friendsRequestSent(String name) {
    return 'Prošnja poslana uporabniku $name';
  }

  @override
  String get friendsSendRequest => 'Dodaj med prijatelje';

  @override
  String get friendsSendMessage => 'Pošlji sporočilo';

  @override
  String friendsOpenItem(String title) {
    return 'Odpri: $title';
  }

  @override
  String get friendsRemove => 'Odstrani prijatelja';

  @override
  String friendsRemoveBody(String name) {
    return 'Ali želite odstraniti osebo $name s seznama prijateljev? Kasneje jo lahko znova dodate.';
  }

  @override
  String get friendsBlock => 'Blokiraj';

  @override
  String get friendsUnblock => 'Odblokiraj';

  @override
  String friendsBlockBody(String name) {
    return 'Ali želite blokirati uporabnika $name? Nihče od vaju drugemu ne bo mogel pošiljati neposrednih sporočil. Skupinski klepeti, ki si jih delita, ostanejo odprti.';
  }

  @override
  String friendsUnblockBody(String name) {
    return 'Želite odblokirati uporabnika $name?';
  }

  @override
  String get friendsBlocked => 'Blokirani uporabniki';

  @override
  String friendsProfileHidden(String name) {
    return '$name ima zasebni profil.';
  }

  @override
  String get friendsAppearOffline => 'Prikaži stanje brez povezave';

  @override
  String get friendsAppearOfflineSubtitle =>
      'Za prijatelje ste vedno brez povezave';

  @override
  String get friendsHideNowPlaying => 'Skrij, kaj gledam';

  @override
  String get friendsHideNowPlayingSubtitle =>
      'Prijatelji še vedno vidijo, da ste povezani, ne pa tudi, kaj se predvaja';

  @override
  String get friendsHideLastWatched => 'Skrij nazadnje gledano';

  @override
  String get friendsHideLastWatchedSubtitle =>
      'Prijatelji ne bodo videli, kaj ste nazadnje gledali, ko niste povezani';

  @override
  String get friendsMessageNotifications => 'Obvestila o sporočilih';

  @override
  String get friendsMessageNotificationsSubtitle =>
      'Prikaže pasico, ko vam prijatelj pošlje sporočilo';

  @override
  String get friendsMuteDuringPlayback => 'Utišaj med predvajanjem';

  @override
  String get friendsMuteDuringPlaybackSubtitle =>
      'Brez pasic s sporočili med predvajanjem videa ali igre';

  @override
  String get friendsSaveFailed => 'Vaših nastavitev ni bilo mogoče shraniti.';

  @override
  String get chatNew => 'Novo sporočilo';

  @override
  String get chatNewSubtitle => 'Začnite klepet s prijateljem';

  @override
  String get chatNewGroup => 'Nova skupina';

  @override
  String get chatNewGroupSubtitle => 'Klepetajte z več prijatelji hkrati';

  @override
  String get chatNone => 'Še ni sporočil.';

  @override
  String get chatYou => 'Vi';

  @override
  String chatYouSaid(String text) {
    return 'Vi: $text';
  }

  @override
  String get chatPhoto => 'Fotografija';

  @override
  String get chatEmoji => 'Emodžiji';

  @override
  String get chatEmojiSearch => 'Išči emodžije';

  @override
  String get chatNoRecentEmoji => 'Ni nedavnih emodžijev';

  @override
  String get chatViewPhoto => 'Prikaži fotografijo';

  @override
  String get chatHint => 'Napišite sporočilo';

  @override
  String get chatAttach => 'Pošlji fotografijo';

  @override
  String get chatEdited => 'urejeno';

  @override
  String get chatSeen => 'Prebrano';

  @override
  String get chatSent => 'Poslano';

  @override
  String get chatEditing => 'Urejanje sporočila';

  @override
  String get chatMessageOptions => 'Možnosti sporočila';

  @override
  String get chatDeleteBody => 'Želite izbrisati to sporočilo za vse?';

  @override
  String get chatClear => 'Počisti pogovor';

  @override
  String get chatClearBody =>
      'Želite izbrisati vsa sporočila v tem klepetu za vse udeležence?';

  @override
  String get chatGroupInfo => 'Podatki o skupini';

  @override
  String get chatGroupName => 'Ime skupine';

  @override
  String chatMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count članov',
      few: '$count člani',
      two: '$count člana',
      one: '$count član',
    );
    return '$_temp0';
  }

  @override
  String get chatOwner => 'Lastnik';

  @override
  String get chatAdmin => 'skrbnik';

  @override
  String get chatMakeAdmin => 'Dodeli vlogo skrbnika';

  @override
  String get chatRemoveAdmin => 'Odstrani skrbniške pravice';

  @override
  String get chatRemoveMember => 'Odstrani iz skupine';

  @override
  String get chatAddMember => 'Dodaj osebe';

  @override
  String get chatNobodyToAdd => 'Nikogar več ni za dodajanje.';

  @override
  String get chatLeave => 'Zapusti skupino';

  @override
  String get chatLeaveBody =>
      'Želite zapustiti to skupino? Če se boste želeli vrniti, vas bo moral nekdo znova dodati.';

  @override
  String get chatCreate => 'Ustvari skupino';

  @override
  String get chatPickMembers => 'Izberite vsaj dva prijatelja';

  @override
  String chatNewMessageFrom(String name) {
    return 'Novo sporočilo: $name';
  }

  @override
  String get chatImageTooLarge => 'Ta slika presega 8 MB.';

  @override
  String get chatImageUnsupported =>
      'Pošljete lahko samo slike PNG, JPEG, GIF in WebP.';

  @override
  String get embeddedBrowserNotAvailable =>
      'Vgrajeni brskalnik na tej platformi ni na voljo.';

  @override
  String get adminRestartServerConfirmation =>
      'Ali ste prepričani, da želite znova zagnati strežnik?';

  @override
  String get adminShutdownServerConfirmation =>
      'Ali ste prepričani, da želite zaustaviti strežnik? Znova ga boste morali zagnati ročno.';

  @override
  String get internal => 'Notranje';

  @override
  String get idle => 'Nedejavno';

  @override
  String get os => 'OS';

  @override
  String get adminNoUsersFound => 'Ni najdenih uporabnikov';

  @override
  String get adminNoUsersMatchSearch =>
      'Vašemu iskanju ne ustreza noben uporabnik';

  @override
  String get adminNoDevicesFound => 'Ni najdenih naprav';

  @override
  String get adminNoDevicesMatchCurrentFilters =>
      'Trenutnim filtrom ne ustreza nobena naprava';

  @override
  String get remoteAccess => 'Oddaljeni dostop';

  @override
  String get localOnly => 'Samo lokalno';

  @override
  String get adminMediaAnalyticsLoadFailed =>
      'Analitike vsebin ni bilo mogoče naložiti';

  @override
  String get analyticsCombinedAcrossLibraries =>
      'Združena analitika po vseh predstavnostnih knjižnicah.';

  @override
  String get analyticsTopArtists => 'Najboljši izvajalci';

  @override
  String get analyticsTopAuthors => 'Najboljši avtorji';

  @override
  String get analyticsTopContributors => 'Najboljši sodelujoči';

  @override
  String analyticsLibrariesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count knjižnic',
      few: '$count knjižnice',
      two: '$count knjižnici',
      one: '1 knjižnica',
    );
    return '$_temp0';
  }

  @override
  String get analyticsNoIndexedMediaTotals =>
      'Za to izbiro še ni na voljo nobenih seštevkov indeksiranih vsebin.';

  @override
  String get analyticsLibraryDetails => 'Podrobnosti knjižnice';

  @override
  String get analyticsLibraryBreakdown => 'Razčlenitev knjižnic';

  @override
  String get analyticsNoLibrariesAvailable => 'Na voljo ni nobene knjižnice.';

  @override
  String get analyticsLibraryShare => 'Delež elementov po knjižnicah';

  @override
  String get analyticsTopRating => 'Najpogostejša ocena';

  @override
  String get analyticsTypicalRuntime => 'Običajno trajanje';

  @override
  String analyticsShareOfItems(String percent) {
    return '$percent % elementov';
  }

  @override
  String get adminServerAdministrationTitle => 'Upravljanje strežnika';

  @override
  String get adminServerPathData => 'Podatki';

  @override
  String get adminServerPathImageCache => 'Predpomnilnik slik';

  @override
  String get adminServerPathCache => 'Predpomnilnik';

  @override
  String get adminServerPathLogs => 'Dnevniki';

  @override
  String get adminServerPathMetadata => 'Metapodatki';

  @override
  String get adminServerPathTranscode => 'Prekodiranje';

  @override
  String get adminServerPathWeb => 'Web';

  @override
  String get adminNoServerPathsReturned => 'Ta strežnik ni vrnil nobenih poti.';

  @override
  String adminPercentUsed(int percent) {
    return '$percent % porabljeno';
  }

  @override
  String get userActivity => 'Dejavnost uporabnikov';

  @override
  String get systemEvents => 'Sistemski dogodki';

  @override
  String get needsAttention => 'Zahteva pozornost';

  @override
  String get homeVideos => 'Domači videi';

  @override
  String get mixedContent => 'Mešana vsebina';

  @override
  String get homeVideosAndPhotos => 'Domači videi in fotografije';

  @override
  String get mixedMoviesAndShows => 'Mešani filmi in serije';

  @override
  String get dolbyVision => 'Dolby Vision';

  @override
  String get noRecordingsFound => 'Ni najdenih posnetkov';

  @override
  String noImagePagesFoundInArchive(String extension) {
    return 'V arhivu .$extension ni najdenih slikovnih strani.';
  }

  @override
  String embeddedRendererFailed(int code, String description) {
    return 'Vgrajeno izrisovanje ni uspelo ($code): $description';
  }

  @override
  String epubRendererFailed(int code, String description) {
    return 'Izrisovanje EPUB ni uspelo ($code): $description';
  }

  @override
  String missingLocalFileForReader(String uri) {
    return 'Manjka lokalna datoteka za bralnik: $uri';
  }

  @override
  String httpStatusWhileOpeningBookData(int status, String uri) {
    return 'HTTP $status pri odpiranju podatkov knjige iz $uri';
  }

  @override
  String get noReadableBookEndpointAvailable =>
      'Na voljo ni nobene berljive končne točke knjige';

  @override
  String unsupportedComicArchiveFormat(String extension) {
    return 'Nepodprta oblika stripovskega arhiva: .$extension';
  }

  @override
  String get cbrExtractionPluginUnavailable =>
      'Vtičnik za razširjanje CBR na tej platformi ni na voljo.';

  @override
  String get failedToExtractCbrArchive =>
      'Arhiva .cbr ni bilo mogoče razširiti.';

  @override
  String get cb7ExtractionUnavailable =>
      'Razširjanje CB7 na tej platformi ni na voljo.';

  @override
  String get cb7ExtractionPluginUnavailable =>
      'Vtičnik za razširjanje CB7 na tej platformi ni na voljo.';

  @override
  String get autoHdrSwitching => 'Samodejno preklapljanje HDR';

  @override
  String get autoHdrSwitchingDescription =>
      'Samodejno omogoči HDR pri predvajanju videa HDR in ob izhodu obnovi način prikaza.';

  @override
  String get whenFullscreen => 'Na celotnem zaslonu';

  @override
  String get changeArtwork => 'Zamenjaj slikovno gradivo';

  @override
  String get missing => 'Manjka';

  @override
  String get clearAllArtworkButton =>
      'Ali želite počistiti vse slikovno gradivo?';

  @override
  String get clearAllArtworkWarning =>
      'Ali ste prepričani, da želite počistiti vse preneseno slikovno gradivo?';

  @override
  String get confirmClear => 'Potrdi čiščenje';

  @override
  String confirmClearMessage(String itemType) {
    return 'Ali ste prepričani, da želite počistiti element »$itemType«?';
  }

  @override
  String get uploadButton => 'Naložiti?';

  @override
  String get resolutionLabel => 'Ločljivost: ';

  @override
  String get onlyShowInterfaceLanguage =>
      'Prikaži samo slikovno gradivo v jeziku vmesnika';

  @override
  String get confirmClearAll => 'Potrdi čiščenje vsega';

  @override
  String get imageUploadSuccess => 'Slika je bila uspešno naložena!';

  @override
  String imageUploadFailed(String error) {
    return 'Slike ni bilo mogoče naložiti: $error';
  }

  @override
  String imageDownloadFailed(String error) {
    return 'Slike ni bilo mogoče nastaviti: $error';
  }

  @override
  String imageDeleteFailed(String error) {
    return 'Slike ni bilo mogoče izbrisati: $error';
  }

  @override
  String clearAllArtworkFailed(String error) {
    return 'Vsega slikovnega gradiva ni bilo mogoče počistiti: $error';
  }

  @override
  String get yes => 'Da';

  @override
  String get posterCategory => 'Plakat';

  @override
  String get backdropsCategory => 'Ozadja';

  @override
  String get bannerCategory => 'Pasica';

  @override
  String get logoCategory => 'Logotip';

  @override
  String get thumbnailCategory => 'Sličica';

  @override
  String get artCategory => 'Grafika';

  @override
  String get discArtCategory => 'Grafika diska';

  @override
  String get screenshotCategory => 'Zaslonska slika';

  @override
  String get boxCoverCategory => 'Sprednja stran ovitka';

  @override
  String get boxRearCoverCategory => 'Zadnja stran ovitka';

  @override
  String get menuArtCategory => 'Grafika menija';

  @override
  String get confirmItemPoster => 'plakat';

  @override
  String get confirmItemBackdrop => 'ozadje';

  @override
  String get confirmItemBanner => 'pasica';

  @override
  String get confirmItemLogo => 'logotip';

  @override
  String get confirmItemThumbnail => 'sličica';

  @override
  String get confirmItemArt => 'grafika';

  @override
  String get confirmItemDiscArt => 'grafika diska';

  @override
  String get confirmItemScreenshot => 'zaslonska slika';

  @override
  String get confirmItemBoxCover => 'sprednja stran ovitka';

  @override
  String get confirmItemBoxRearCover => 'zadnja stran ovitka';

  @override
  String get confirmItemMenuArt => 'grafika menija';

  @override
  String get resolutionAll => 'Vse';

  @override
  String get resolutionHigh => 'Visoka (1080p+)';

  @override
  String get resolutionMedium => 'Srednja (720p)';

  @override
  String get resolutionLow => 'Nizka (<720p)';

  @override
  String get sources => 'Viri';

  @override
  String get audiobookChapters => 'Poglavja';

  @override
  String get audiobookBookmarks => 'Zaznamki';

  @override
  String get audiobookNotes => 'Zapiski';

  @override
  String get audiobookQueue => 'Vrsta';

  @override
  String get audiobookTimeline => 'Časovnica';

  @override
  String get audiobookTimelineEmpty => 'Časovnica je prazna';

  @override
  String get audiobookFocusedTimeline => 'Osredotočena časovnica';

  @override
  String get audiobookFullTimeline => 'Celotna časovnica';

  @override
  String get audiobookExportBookmarks => 'Izvozi zaznamke';

  @override
  String get audiobookExportNotes => 'Izvozi zapiske';

  @override
  String get audiobookExportAll => 'Izvozi vse';

  @override
  String audiobookExportSuccess(String path) {
    return 'Izvoženo v $path';
  }

  @override
  String audiobookExportFailed(String error) {
    return 'Izvoz ni uspel: $error';
  }

  @override
  String get audiobookLyrics => 'Besedilo';

  @override
  String get audiobookAddBookmark => 'Dodaj zaznamek';

  @override
  String get audiobookAddNote => 'Dodaj zapisek';

  @override
  String get audiobookEditNote => 'Uredi zapisek';

  @override
  String get audiobookNoteHint => 'Zapišite zapisek za ta trenutek';

  @override
  String get audiobookSleepTimer => 'Časovnik spanja';

  @override
  String get audiobookSleepOff => 'Izklopljeno';

  @override
  String get audiobookSleepEndOfChapter => 'Konec poglavja';

  @override
  String get audiobookSleepCustom => 'Po meri';

  @override
  String audiobookSleepRemaining(String remaining) {
    return 'še $remaining';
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
  String get audiobookPlaybackSpeed => 'Hitrost predvajanja';

  @override
  String get audiobookRemainingTime => 'Preostalo';

  @override
  String get audiobookElapsedTime => 'Preteklo';

  @override
  String audiobookSkipBackSeconds(int seconds) {
    return 'Nazaj za $seconds s';
  }

  @override
  String audiobookSkipForwardSeconds(int seconds) {
    return 'Naprej za $seconds s';
  }

  @override
  String get audiobookPreviousChapter => 'Prejšnje poglavje';

  @override
  String get audiobookNextChapter => 'Naslednje poglavje';

  @override
  String audiobookChapterIndicator(int current, int total) {
    return 'Poglavje $current od $total';
  }

  @override
  String get audiobookNoChapters => 'Ni poglavij';

  @override
  String get audiobookNoBookmarks => 'Zaenkrat ni zaznamkov';

  @override
  String get audiobookNoNotes => 'Zaenkrat ni zapiskov';

  @override
  String audiobookBookmarkAdded(String position) {
    return 'Zaznamek dodan na $position';
  }

  @override
  String get audiobookSpeedReset => 'Ponastavi na 1.0x';

  @override
  String audiobookSpeedCustomLabel(String value) {
    return '${value}x';
  }

  @override
  String get audiobookSave => 'Shrani';

  @override
  String get audiobookCancel => 'Prekliči';

  @override
  String get audiobookDelete => 'Izbriši';

  @override
  String get subtitlePreferencesDescription =>
      'Spremenite načine podnapisov, privzete jezike, videz in možnosti izrisovanja.';

  @override
  String get subtitleRendering => 'Izrisovanje podnapisov';

  @override
  String get displayOptions => 'Možnosti prikaza';

  @override
  String get releaseDateAscending => 'Datum izida (naraščajoče)';

  @override
  String get releaseDateDescending => 'Datum izida (padajoče)';

  @override
  String get groupContributions => 'Združi prispevke';

  @override
  String get groupMultipleRoles => 'Združi več vlog';

  @override
  String get libraryWriteAccessWarningTitle =>
      'Opozorilo o pisalnem dostopu do knjižnice';

  @override
  String get libraryWriteAccessHowToFix => 'Kako to odpraviti:';

  @override
  String get libraryWriteAccessFixSteps =>
      '1. Storitvenemu uporabniku Jellyfin (npr. jellyfin ali Docker PUID/PGID) dodelite pravice za pisanje v mape vaše predstavnostne knjižnice na strežniku.\n\n2. Ali pa v nadzorni plošči Jellyfin pojdite v razdelek Libraries, uredite to knjižnico in onemogočite možnost »Save artwork into media folders«, da se slikovno gradivo shranjuje v notranjo zbirko podatkov Jellyfin.';

  @override
  String get dismiss => 'Opusti';

  @override
  String libraryWriteAccessProactiveBody(
    String libraryName,
    String failedPath,
  ) {
    return 'Vaša knjižnica »$libraryName« je nastavljena tako, da shranjuje slikovno gradivo neposredno v predstavnostne mape (možnost »Save artwork into media folders« je omogočena). Vendar je Jellyfin preizkusil pisalni dostop in nima dovoljenja za pisanje datotek v ta imenik:\n\n$failedPath';
  }

  @override
  String get libraryWriteAccessReactiveBody =>
      'Videti je, da Jellyfin ni uspel posodobiti slikovnega gradiva. Vaša knjižnica je nastavljena tako, da shranjuje slikovno gradivo neposredno v predstavnostne mape (možnost »Save artwork into media folders« je omogočena). Ta napaka se običajno pojavi, kadar strežniški proces Jellyfin nima dovoljenja za pisanje datotek v vaše predstavnostne imenike.';

  @override
  String get replay => 'Predvajaj znova';

  @override
  String get fileInformation => 'Podatki o datoteki';

  @override
  String fileSizeFormat(Object size, Object format) {
    return 'Velikost: $size  •  Oblika: $format';
  }

  @override
  String dateCreatedFormat(Object date) {
    return 'Datum dodajanja: $date';
  }

  @override
  String showAllAudioTracks(int count) {
    return 'Prikaži vse zvočne sledi ($count)';
  }

  @override
  String showAllSubtitleTracks(int count) {
    return 'Prikaži vse sledi podnapisov ($count)';
  }

  @override
  String get checkingDirectPlay =>
      'Preverjanje zmožnosti neposrednega predvajanja...';

  @override
  String get directPlayCapabilityLabel => 'Zmožnost neposrednega predvajanja: ';

  @override
  String get forced => 'Vsiljeno';

  @override
  String get transcodeContainerNotSupported =>
      'Predvajalnik ne podpira oblike vsebnika.';

  @override
  String get transcodeVideoCodecNotSupported => 'Video kodek ni podprt.';

  @override
  String get transcodeAudioCodecNotSupported => 'Zvočni kodek ni podprt.';

  @override
  String get transcodeSubtitleCodecNotSupported =>
      'Oblika podnapisov ni podprta (zahteva vžig v sliko).';

  @override
  String get transcodeAudioProfileNotSupported => 'Zvočni profil ni podprt.';

  @override
  String get transcodeVideoProfileNotSupported => 'Video profil ni podprt.';

  @override
  String get transcodeVideoLevelNotSupported => 'Raven videa ni podprta.';

  @override
  String get transcodeVideoResolutionNotSupported =>
      'Ta naprava ne podpira ločljivosti videa.';

  @override
  String get transcodeVideoBitDepthNotSupported =>
      'Bitna globina videa ni podprta.';

  @override
  String get transcodeVideoFramerateNotSupported =>
      'Hitrost sličic videa ni podprta.';

  @override
  String get transcodeContainerBitrateExceedsLimit =>
      'Bitna hitrost datoteke presega omejitev pretakanja predvajalnika.';

  @override
  String get transcodeVideoBitrateExceedsLimit =>
      'Bitna hitrost videa presega omejitev pretakanja.';

  @override
  String get transcodeAudioBitrateExceedsLimit =>
      'Bitna hitrost zvoka presega omejitev pretakanja.';

  @override
  String get transcodeAudioChannelsNotSupported =>
      'Število zvočnih kanalov ni podprto.';

  @override
  String transcodeAudioCodecWithCodec(String codec) {
    return 'Zvočni kodek ($codec) ni neposredno podprt.';
  }

  @override
  String transcodeAudioCodecHintPassthrough(String codec) {
    return 'Nasvet: če vaš zvočni sprejemnik ali zvočna letev podpira kodek $codec, v nastavitvah zvoka vklopite „Neposredni prehod zvoka“.';
  }

  @override
  String transcodeAudioChannelsExceeded(int channels) {
    return 'Število zvočnih kanalov ($channels kan.) presega omejitev predvajalnika.';
  }

  @override
  String get transcodeAudioChannelsHint =>
      'Nasvet: v nastavitvah zvoka prilagodite možnost „Največje število zvočnih kanalov“ ali večkanalno združevanje kanalov.';

  @override
  String get transcodeSubtitleBurnInAssDisabled =>
      'Podnapisi ASS/SSA zahtevajo prekodiranje, ker je neposredno predvajanje izklopljeno.';

  @override
  String get transcodeSubtitleBurnInAssHint =>
      'Nasvet: v nastavitvah predvajanja vklopite možnost „Neposredno predvajanje ASS/SSA“, da predvajate brez prekodiranja.';

  @override
  String get transcodeSubtitleBurnInPgsDisabled =>
      'Podnapisi PGS zahtevajo prekodiranje, ker je neposredno predvajanje izklopljeno.';

  @override
  String get transcodeSubtitleBurnInPgsHint =>
      'Nasvet: v nastavitvah predvajanja vklopite možnost „Neposredno predvajanje PGS“, da predvajate brez prekodiranja.';

  @override
  String transcodeSubtitleNotSupportedWithCodec(String codec) {
    return 'Format podnapisov ($codec) ni neposredno podprt, zato ga je treba vgraditi v sliko.';
  }

  @override
  String transcodeBitrateExceededWithValues(
    String fileBitrate,
    String maxBitrate,
  ) {
    return 'Bitna hitrost datoteke ($fileBitrate) presega nastavljeno omejitev pretakanja ($maxBitrate).';
  }

  @override
  String transcodeServerBitrateExceededWithValues(
    String fileBitrate,
    String maxBitrate,
  ) {
    return 'Bitna hitrost datoteke ($fileBitrate) presega omejitev pretakanja, nastavljeno na strežniku ($maxBitrate).';
  }

  @override
  String get transcodeBitrateHint =>
      'Nasvet: v nastavitvah predvajanja povečajte možnost „Največja bitna hitrost pretakanja“, da omogočite neposredni tok.';

  @override
  String get transcodeResolutionHint =>
      'Nasvet: v nastavitvah predvajanja povečajte možnost „Največja ločljivost“, da omogočite neposredni tok.';

  @override
  String get transcodeVideoRangeNotSupported =>
      'Ta zaslon ne podpira dinamičnega razpona videa (npr. Dolby Vision / HDR).';

  @override
  String get transcodeDolbyVisionProfile7ElDisabled =>
      'Neposredno predvajanje sloja za izboljšavo Dolby Vision Profile 7 je onemogočeno.';

  @override
  String get transcodeDolbyVisionProfile7ElHint =>
      'Nasvet: če vaš zaslon to podpira, v nastavitvah predvajanja vklopite možnost „Neposredno predvajanje Dolby Vision Profile 7“.';

  @override
  String get transcodeDolbyVisionFallbackPreferenceTranscode =>
      'Po uporabniških nastavitvah ima za nadomestni način Dolby Vision prednost prekodiranje.';

  @override
  String get transcodeDolbyVisionFallbackHint =>
      'Nasvet: v nastavitvah predvajanja nastavite možnost „Nadomestni način Dolby Vision“ na „Predvajaj kot HDR10“, da se izognete prekodiranju.';

  @override
  String get transcodeDisplayReportsNoHdr =>
      'Povezani zaslon ne javlja podpore za HDR ali Dolby Vision.';

  @override
  String get transcodeDisplayLacksHdr10ForFallback =>
      'Povezani zaslon ne podpira HDR10, kar je potrebno za nadomestni način Dolby Vision.';

  @override
  String get transcodeAudioSampleRateNotSupported =>
      'Frekvenca vzorčenja zvoka ni podprta.';

  @override
  String get transcodeAudioBitDepthNotSupported =>
      'Bitna globina zvoka ni podprta.';

  @override
  String get transcodeRefFramesNotSupported =>
      'Število referenčnih sličic videa presega omejitve predvajalnika.';

  @override
  String get transcodeAnamorphicVideoNotSupported =>
      'Anamorfni video ni podprt.';

  @override
  String get transcodeInterlacedVideoNotSupported =>
      'Prepleteni video ni podprt.';

  @override
  String get transcodeSecondaryAudioNotSupported =>
      'Sekundarni zvočni tok zahteva prekodiranje.';

  @override
  String get transcodeDirectPlayError =>
      'Neposredno predvajanje za to obliko zapisa ni podprto.';

  @override
  String get sortServerOrder => 'Vrstni red strežnika';

  @override
  String get sortAlphabetical => 'Po abecedi';

  @override
  String get sortReleaseAscending => 'Vrstni red izida (naraščajoče)';

  @override
  String get sortReleaseDescending => 'Vrstni red izida (padajoče)';

  @override
  String get sortCustomDragDrop => 'Po meri (povleci in spusti)';

  @override
  String sortCurrent(String option) {
    return 'Razvrščanje: $option';
  }

  @override
  String get playlistSortOptions => 'Možnosti razvrščanja seznama predvajanja';

  @override
  String playlistSortPill(String sort) {
    return 'Razvrščanje: $sort';
  }

  @override
  String playlistFilterPill(String filter) {
    return 'Filter: $filter';
  }

  @override
  String get resetSort => 'Ponastavi razvrščanje';

  @override
  String rewatchSeasonEpisode(int season, int episode) {
    return 'Poglej znova S$season:E$episode';
  }

  @override
  String get rewatchPlaylist => 'Znova predvajaj seznam predvajanja';

  @override
  String get noSubtitlesFound => 'Ni najdenih podnapisov.';

  @override
  String get adminControls => 'Skrbniško upravljanje';

  @override
  String get impellerRendering => 'Pogon za izrisovanje (Impeller)';

  @override
  String get impellerRenderingSubtitle =>
      'Impeller je sodobni GPU-izrisovalnik Flutterja za tekočejše animacije in manj zatikanja. Na nekaterih TV-škatlah in starejših grafičnih karticah lahko povzroči napake v prikazu ali črno sliko; v tem primeru ga izklopite. Samodejno izbere najboljšo privzeto nastavitev za vašo napravo. Za uveljavitev znova zaženite Moonfin.';

  @override
  String get impellerAuto => 'Samodejno';

  @override
  String get impellerOn => 'Vklopljeno';

  @override
  String get impellerOff => 'Izklopljeno';

  @override
  String get impellerRestartTitle => 'Zahtevan je ponovni zagon';

  @override
  String get impellerRestartMessage =>
      'Moonfin se mora znova zagnati, da spremeni pogon za izrisovanje. Zaprite aplikacijo in jo znova odprite.';

  @override
  String get impellerCloseNow => 'Zapri aplikacijo';

  @override
  String get adminRefreshLibrary => 'Osveži knjižnico';

  @override
  String get adminRefreshAllLibraries => 'Osveži vse knjižnice';

  @override
  String get adminRepoSortDateOldest => 'Datum dodajanja (najprej najstarejši)';

  @override
  String get adminRepoSortDateNewest => 'Datum dodajanja (najprej najnovejši)';

  @override
  String get adminRepoSortNameAsc => 'Po abecedi (A do Ž)';

  @override
  String get adminRepoSortNameDesc => 'Po abecedi (Ž do A)';

  @override
  String adminAnalyticsLoadingProgress(int percentage) {
    return 'Nalaganje analitike strežnika... $percentage %';
  }

  @override
  String get adminLibChapterImageResolutionMatchSource => 'Ujemaj z virom';

  @override
  String get imdbTop250Movies => 'IMDb Top 250 filmov';

  @override
  String get imdbTop250TvShows => 'IMDb Top 250 serij';

  @override
  String get imdbMostPopularMovies => 'Najbolj priljubljeni filmi na IMDb';

  @override
  String get imdbMostPopularTvShows => 'Najbolj priljubljene serije na IMDb';

  @override
  String get imdbLowestRatedMovies => 'Najslabše ocenjeni filmi na IMDb';

  @override
  String get imdbTopEnglishMovies => 'Najbolje ocenjeni angleški filmi na IMDb';

  @override
  String get addToWatchlist => 'Dodaj na seznam za ogled';

  @override
  String get removeFromWatchlist => 'Odstrani s seznama za ogled';

  @override
  String get watchlistUpdateFailed =>
      'Seznama za ogled ni bilo mogoče posodobiti';

  @override
  String get adminSearchParameters => 'Parametri iskanja';

  @override
  String get adminCurrentMetadata => 'Trenutni metapodatki';

  @override
  String get adminLabelYear => 'Leto';

  @override
  String get adminReplaceImages => 'Zamenjaj obstoječe slike';

  @override
  String get adminBackToSearch => 'Nazaj na merila iskanja';

  @override
  String get grouping => 'Združevanje';

  @override
  String get groupByType => 'Združi po vrsti';

  @override
  String get playlistTypes => 'Vrste seznamov predvajanja';

  @override
  String get playlistTypeVideo => 'Video';

  @override
  String get playlistTypeMusicVideo => 'Glasbeni videospot';

  @override
  String get playlistTypeAudio => 'Zvok (glasba)';

  @override
  String get playlistTypeAudiobook => 'Zvočna knjiga';

  @override
  String get playlistTypeBook => 'Knjiga';

  @override
  String get playlistTypePhoto => 'Fotografija';

  @override
  String get playlistTypeMixed => 'Mešano';

  @override
  String get videoPlaylistsSection => 'Seznami predvajanja videoposnetkov';

  @override
  String get musicVideoPlaylistsSection =>
      'Seznami predvajanja glasbenih videospotov';

  @override
  String get audioPlaylistsSection => 'Zvočni seznami predvajanja';

  @override
  String get audiobookPlaylistsSection => 'Seznami predvajanja zvočnih knjig';

  @override
  String get bookPlaylistsSection => 'Seznami predvajanja knjig';

  @override
  String get photoPlaylistsSection => 'Seznami predvajanja fotografij';

  @override
  String get mixedPlaylistsSection => 'Mešani seznami predvajanja';

  @override
  String get currentTime => 'Trenutni čas';

  @override
  String get playbackTimeDisplay => 'Čas ob vrstici napredka';

  @override
  String get settingsPlaybackTimeDisplayDescription =>
      'Izberite, katere časovne oznake naj se prikažejo ob vrstici napredka predvajanja.';

  @override
  String get playbackTimeTotal => 'Skupno trajanje';

  @override
  String get playbackTimeRemaining => 'Preostali čas';

  @override
  String get playbackTimeEndsAt => 'Konec ob';

  @override
  String get playbackTimeElapsed => 'Pretekli čas';

  @override
  String get playbackTimeVideoSection => 'Videopredvajalnik';

  @override
  String get playbackTimeMusicSection => 'Predvajalnik glasbe';

  @override
  String get playbackTimeSlotDescription =>
      'Izberite, kaj naj bo prikazano tukaj, ali to skrijte.';

  @override
  String get playbackTimeAboveBarLeft => 'Nad vrstico, levo';

  @override
  String get playbackTimeAboveBarCenter => 'Nad vrstico, na sredini';

  @override
  String get playbackTimeAboveBarRight => 'Nad vrstico, desno';

  @override
  String get playbackTimeBelowBarLeft => 'Pod vrstico, levo';

  @override
  String get playbackTimeBelowBarCenter => 'Pod vrstico, na sredini';

  @override
  String get playbackTimeBelowBarRight => 'Pod vrstico, desno';

  @override
  String get settingsMusicPlaybackTimeDescription =>
      'Izberite, kaj naj bo prikazano na desni strani vrstice napredka pri predvajanju glasbe.';

  @override
  String get groupByTitle => 'Združi po';

  @override
  String get groupByDecade => 'Desetletje (leto)';

  @override
  String get groupByParentalRating => 'Starostna oznaka';

  @override
  String get groupByStudio => 'Studio';

  @override
  String get showAlphabeticalFilters => 'Prikaži abecedo';

  @override
  String get libraryFolderView => 'Prikaz po mapah';

  @override
  String get personalRatingStyle => 'Slog osebne ocene';

  @override
  String get personalRatingThumbs => 'Všeč mi je / ni mi všeč';

  @override
  String get personalRatingStars => '5 zvezdic';

  @override
  String get personalRatingNumeric => 'Številčna ocena do 10';

  @override
  String get personalRatingIntervals => 'Koraki ocenjevanja';

  @override
  String get personalRatingIntervalWhole => 'Celi (1)';

  @override
  String get personalRatingIntervalHalf => 'Polovični (0,5)';

  @override
  String get personalRatingIntervalQuarter => 'Četrtinski (0,25)';

  @override
  String get rate => 'Oceni';

  @override
  String get like => 'Všeč mi je';

  @override
  String get dislike => 'Ni mi všeč';

  @override
  String get personalRatingClear => 'Počisti oceno';

  @override
  String get personalRatingRated => 'Ocenjeno';

  @override
  String get personalRatingMine => 'Moja ocena';

  @override
  String get personalRatingSaveFailed => 'Ocene ni bilo mogoče shraniti';

  @override
  String get increase => 'Povečaj';

  @override
  String get decrease => 'Zmanjšaj';

  @override
  String personalRatingOutOfTen(String rating) {
    return '$rating / 10';
  }

  @override
  String personalRatingOutOfFive(String rating) {
    return '$rating / 5';
  }

  @override
  String get filterInProgress => 'Delno ogledano';

  @override
  String get filterUnreleased => 'Neizdano';

  @override
  String get filterTrailers => 'Napovedniki';

  @override
  String get filterExtras => 'Dodatki';

  @override
  String get filterThemeSongs => 'Tematske skladbe';

  @override
  String get filterThemeVideos => 'Tematski videoposnetki';

  @override
  String get source => 'Vir';

  @override
  String get years => 'Leta';

  @override
  String get audioLanguage => 'Jezik zvoka';

  @override
  String get subtitleLanguage => 'Jezik podnapisov';

  @override
  String get clearFilters => 'Počisti filtre';

  @override
  String get seerrShortcutsRow => 'Brskanje (Seerr)';

  @override
  String get seerrReleased => 'Izdano';

  @override
  String get seerrMinRating => 'Najnižja ocena';

  @override
  String get seerrMinVotes => 'Najmanj glasov';

  @override
  String get seerrOriginalLanguage => 'Izvirni jezik';

  @override
  String get seerrRuntime => 'Trajanje';

  @override
  String get seerrStatusReturning => 'Se nadaljuje';

  @override
  String get seerrStatusPlanned => 'Načrtovano';

  @override
  String get seerrStatusInProduction => 'V produkciji';

  @override
  String get seerrStatusCanceled => 'Preklicano';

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
  String get subtitleHdrSeparate => 'Ločen slog za HDR';

  @override
  String get subtitleHdrSeparateSubtitle =>
      'Bela barva je v HDR veliko svetlejša kot v SDR, zato temnejši slog tukaj prepreči bleščanje';

  @override
  String get subtitleBold => 'Krepko besedilo';

  @override
  String get subtitleStrokeWidth => 'Debelina obrobe besedila';

  @override
  String get subtitleFont => 'Pisava';

  @override
  String get subtitleFontDescription =>
      'Pisave se ob prvi izbiri prenesejo iz storitve Google Fonts';

  @override
  String subtitleFontDownloadFailed(String font) {
    return 'Pisave $font ni bilo mogoče prenesti';
  }

  @override
  String get subtitleShadow => 'Senca besedila';

  @override
  String get subtitleShadowIntensity => 'Intenzivnost sence';

  @override
  String get subtitleShadowOffset => 'Odmik sence';

  @override
  String get subtitleShadowBlur => 'Zameglitev sence';

  @override
  String get scrollSensitivity => 'Občutljivost drsenja';

  @override
  String get scrollSensitivitySubtitle =>
      'Kako daleč se vsebina pomakne ob enem koraku kolesca miške';

  @override
  String get mediaDetailsAndSpoilers => 'Podrobnosti o medijih in spojlerji';

  @override
  String get openTrailersExternally =>
      'Odpiraj napovednike v zunanji aplikaciji';

  @override
  String get openTrailersExternallySubtitle =>
      'Napovedniki se odprejo v aplikaciji YouTube ali brskalniku namesto v vgrajenem predvajalniku';

  @override
  String get hideDetailsMediaDescription => 'Skrij opis vsebine';

  @override
  String get hideDetailsMediaDescriptionSubtitle =>
      'Skrije opis filma ali epizode.';

  @override
  String get toggleMediaDescriptionVisibility =>
      'Preklopi vidnost opisov vsebine';

  @override
  String get toggleMediaDescriptionVisibilityDescription =>
      'Skrijte opise vsebine na različnih straneh s podrobnostmi.';

  @override
  String get mediaDescriptionVisibilityTitle => 'Vidnost opisov vsebine';

  @override
  String get hideMediaDescriptionMovie => 'Strani filmov';

  @override
  String get hideMediaDescriptionMovieSubtitle =>
      'Skrijte opise na straneh s podrobnostmi o filmih';

  @override
  String get hideMediaDescriptionShow => 'Strani serij';

  @override
  String get hideMediaDescriptionShowSubtitle =>
      'Skrijte opise na straneh s podrobnostmi o TV-serijah';

  @override
  String get hideMediaDescriptionSeason => 'Strani sezon';

  @override
  String get hideMediaDescriptionSeasonSubtitle =>
      'Skrijte opise na straneh s podrobnostmi o sezonah';

  @override
  String get hideMediaDescriptionEpisode => 'Strani epizod';

  @override
  String get hideMediaDescriptionEpisodeSubtitle =>
      'Skrijte opise na straneh s podrobnostmi o epizodah, na seznamih epizod sezone in v predalu predvajalnika';

  @override
  String get hideMediaDescriptionBoxSet => 'Strani zbirk';

  @override
  String get hideMediaDescriptionBoxSetSubtitle =>
      'Skrijte opise na straneh zbirk in kompletov';

  @override
  String get detailUseSeriesThumbnails => 'Uporabi sličice serije';

  @override
  String get detailUseSeriesThumbnailsSubtitle =>
      'Vse sličice na klasični strani s podrobnostmi zamenjaj s sličico serije';

  @override
  String get minimalistEpisodeDetails =>
      'Podrobnosti epizod v minimalističnem slogu';

  @override
  String get minimalistEpisodeDetailsSubtitle =>
      'Prikaže opis, trajanje in napredek posamezne epizode na karticah epizod v slogu „Minimalističen“.';

  @override
  String get hideHomeMediaDescription => 'Skrij opis vsebine';

  @override
  String get hideHomeMediaDescriptionSubtitle =>
      'Skrije opis filma ali epizode.';

  @override
  String get hideHomeWatchProgress => 'Skrivanje napredka gledanja';

  @override
  String get hideHomeWatchProgressSubtitle =>
      'Skrije vrstico napredka na plakatih, ki ste jih začeli gledati.';

  @override
  String get hideHomeUnwatchedCount => 'Skrij število neogledanih';

  @override
  String get hideHomeUnwatchedCountSubtitle =>
      'Skrije značko, ki prikazuje, koliko epizod še čaka na ogled.';

  @override
  String get continueWatchingAndNextUpHeader =>
      'Nadaljuj z gledanjem in Naslednje na vrsti';

  @override
  String get setupSkip => 'Preskoči nastavitev';

  @override
  String get setupNavbarQuestion => 'Kje naj bo navigacija?';

  @override
  String get setupMediaBarQuestion =>
      'Kako naj bo videti zgornji del začetnega zaslona?';

  @override
  String get setupHomeRowsQuestion => 'Kako naj bodo videti vaše vrstice?';

  @override
  String get setupDetailQuestion =>
      'Kako naj bo videti film ali serija ob odprtju?';

  @override
  String get setupTourQuestion =>
      'Vse je pripravljeno. Oglejte si, kaj je še na voljo.';

  @override
  String get setupPlaybackLanguages => 'Jeziki predvajanja';

  @override
  String get setupOptional => 'Izbirno';

  @override
  String get setupStyleClassic => 'Klasični';

  @override
  String get setupStyleModern => 'Sodobni';

  @override
  String get setupRowsClassicHint => 'Kompaktno. Več vrstic na zaslonu hkrati.';

  @override
  String get setupRowsModernHint => 'Večje kartice z naslovi spodaj.';

  @override
  String get setupRowsCarouselHint =>
      'Plakati z velikim razdelkom s podrobnostmi pod njimi.';

  @override
  String get setupDetailClassicHint =>
      'Vse je sredinsko poravnano v enem stolpcu.';

  @override
  String get setupDetailModernHint =>
      'Kinematografsko, z zavihki za igralsko zasedbo in dodatke.';

  @override
  String get setupStyleSpotlight => 'Žaromet';

  @override
  String get setupDetailSpotlightHint =>
      'Poudarek na glavni sliki s pojavnimi karticami za zasedbo in dodatke.';

  @override
  String get setupStyleNouveau => 'Nouveau';

  @override
  String get setupDetailNouveauHint =>
      'Celozaslonski prikaz z razdelki drug pod drugim namesto zavihkov.';

  @override
  String get setupStyleMinimalist => 'Minimalističen';

  @override
  String get setupDetailMinimalistHint =>
      'Grafika, en gumb za predvajanje in epizode.';

  @override
  String get setupStyleStage => 'Oder';

  @override
  String get setupDetailStageHint =>
      'Plakat v ospredju, pod njim gumb za predvajanje in ob njem podrobnosti.';

  @override
  String get setupStylePremiere => 'Premiera';

  @override
  String get setupDetailPremiereHint =>
      'Naslov na sredini čez celozaslonsko ozadje, vse ostalo pa nižje na strani.';

  @override
  String get setupStyleQuickLook => 'Hitri pregled';

  @override
  String get setupDetailQuickLookHint =>
      'Plošča čez trenutni zaslon s predvajanjem in osnovnimi podatki, celotna stran pa je na voljo z enim pritiskom.';

  @override
  String get setupStyleFrost => 'Zmrzal';

  @override
  String get setupDetailFrostHint =>
      'Naslov v steklenem oknu nad zamegljeno sliko z zavihki pod gumbi.';

  @override
  String get setupStyleMarquee => 'Marquee';

  @override
  String get setupDetailMarqueeHint =>
      'Osvetljeni zavihki nad naslovom, gumb za predvajanje v obliki vstopnice in vsak del strani v svojem zavihku.';

  @override
  String get marqueeNowShowing => 'Zdaj na sporedu';

  @override
  String get marqueeDirectorsWriters => 'Režiserji in scenaristi';

  @override
  String get marqueePartOf => 'Vključeno v';

  @override
  String marqueeEpisodeNumber(int episode) {
    return 'E$episode';
  }

  @override
  String marqueeEpisodeRange(int first, int last) {
    return 'E$first-$last';
  }

  @override
  String get marqueeDirectPlayYes => 'Neposredno predvajanje na tej napravi';

  @override
  String get marqueeEpisodeDetails => 'Podrobnosti epizode';

  @override
  String get marqueeOpenSeason => 'Odpri sezono';

  @override
  String get marqueeNowReading => 'Trenutno berete';

  @override
  String marqueeSeriesBook(String series, int number) {
    return '$series, knjiga $number';
  }

  @override
  String marqueeChapterOf(int number, int count) {
    return 'Poglavje $number od $count';
  }

  @override
  String get marqueePerson => 'Oseba';

  @override
  String marqueeInTitles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'V $count naslovih',
      few: 'V $count naslovih',
      two: 'V $count naslovih',
      one: 'V $count naslovu',
    );
    return '$_temp0';
  }

  @override
  String get marqueeComingSoon => 'Kmalu na sporedu';

  @override
  String get marqueeNotInLibrary => 'Ni v vaši knjižnici';

  @override
  String marqueeRequestedOn(String date) {
    return 'Zahtevano: $date';
  }

  @override
  String get marqueeArtist => 'Izvajalec';

  @override
  String marqueeItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementov',
      few: '$count elementi',
      two: '$count elementa',
      one: '$count element',
    );
    return '$_temp0';
  }

  @override
  String marqueeFilmCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count filmov',
      few: '$count filmi',
      two: '$count filma',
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
    return '$count v vaši knjižnici';
  }

  @override
  String get marqueeDirectPlayNo => 'Prekodiranje na tej napravi';

  @override
  String get setupNavbarStyleQuestion => 'Kakšna naj bo spodnja vrstica?';

  @override
  String get setupTopNavbarStyleQuestion =>
      'Kako naj bo videti zgornja vrstica?';

  @override
  String get setupSidebarStyleQuestion =>
      'Kako naj bo videti stranska vrstica?';

  @override
  String get setupNavbarStyleDockHint =>
      'Lebdeča kapsula z oznakami pod vsakim zavihkom.';

  @override
  String get setupNavbarStyleSplitHint =>
      'Iskanje ima svoj gumb, vrstica pa se med drsenjem skrči.';

  @override
  String get setupNavbarStyleStripHint =>
      'Vrstica čez celotno širino ob spodnjem robu.';

  @override
  String get setupPickALook => 'Izberite videz';

  @override
  String get setupTourMoreHeader => 'V nastavitvah vas čaka še več';

  @override
  String get setupTourBulletRequests => 'Zahtevki v storitvi Seerr';

  @override
  String get setupTourBulletThemes => 'Teme po meri';

  @override
  String get setupTourBulletDownloads => 'Prenosi brez povezave';

  @override
  String get setupTourBulletMore => 'In še veliko več';

  @override
  String setupStepOf(int current, int total) {
    return 'Korak $current od $total';
  }

  @override
  String get setupCurrent => 'Trenutno';

  @override
  String get setupMoonbaseTitle => 'Dodajte Moonbase na svoj strežnik';

  @override
  String get setupMoonbaseHint =>
      'Brezplačen strežniški vtičnik, ki odklene več zmožnosti aplikacije Moonfin';

  @override
  String get setupMoonbaseIntro =>
      'Moonbase je brezplačen in deluje na vašem strežniku. Z njim Moonfin pridobi:';

  @override
  String get setupMoonbaseAskAdmin =>
      'Namesti ga lahko samo skrbnik strežnika. Pošljite mu to povezavo.';

  @override
  String get setupMoonbaseManualSteps =>
      'Namestitev na vašem strežniku zahteva nekaj korakov. Vsi so zbrani na tej povezavi.';

  @override
  String get setupMoonbaseInstalling => 'Nameščanje dodatka Moonbase ...';

  @override
  String get setupMoonbaseInstalled =>
      'Moonbase je nameščen. Vklopil se bo ob ponovnem zagonu strežnika, kar bo ustavilo trenutno predvajanje.';

  @override
  String get setupMoonbaseRestarting =>
      'Strežnik se znova zaganja. Moonbase se bo vklopil, ko bo spet na voljo.';

  @override
  String get moonbaseFeatureSync =>
      'Sinhronizirane nastavitve v vseh vaših napravah';

  @override
  String get moonbaseFeatureRatings => 'Dodatne ocene in recenzije TMDB';

  @override
  String get moonbaseFeatureRows =>
      'Vrstice po meri z vaših priljubljenih seznamov';

  @override
  String get moonbaseFeatureGames => 'Retro igre s sinhroniziranim napredkom';

  @override
  String get moonbaseFeatureCalendar => 'Koledar prihajajočih vsebin';

  @override
  String get moonbaseFeatureCollections => 'Lastno zaporedje za vsako zbirko';

  @override
  String get moonbaseFeatureMessages => 'Sporočila skrbnika strežnika';

  @override
  String setupMoonbaseInstallFailed(String error) {
    return 'Vtičnika Moonbase ni bilo mogoče namestiti. $error';
  }

  @override
  String get setupTvHint =>
      'Gor in dol za predogled · OK za izbor · Dvakrat Nazaj za preskok';

  @override
  String get setupNavbarTopHint => 'Zavihki na vrhu zaslona.';

  @override
  String get setupNavbarLeftHint => 'Ozek stolpec ikon ob levi strani.';

  @override
  String get setupNavbarBottomHint =>
      'Zavihki ob spodnjem robu, priročno na dosegu palca.';

  @override
  String get setupMediaBarMoonfinHint =>
      'Velika slika v ozadju, prek katere so prikazani naslov, podrobnosti in povzetek.';

  @override
  String get setupMediaBarMakdHint =>
      'Velika slika v ozadju z izrazitim logotipom naslova.';

  @override
  String get setupMediaBarBookshelfHint =>
      'Naslovi, postavljeni kot hrbti knjig, izpostavljeni pa je obrnjen s platnico naprej.';

  @override
  String get setupMediaBarGalleryHint =>
      'Razširjen izpostavljeni naslov, ob njem pa nekaj naslednjih.';

  @override
  String get setupMediaBarBannerHint =>
      'Nižja pasica nad vašimi vrsticami, da jih na zaslonu vidite več.';

  @override
  String get setupMediaBarAyaHint =>
      'Najprej grafika v uokvirjenem razdelku, vaše vrstice pa takoj spodaj.';

  @override
  String get setupMediaBarOffHint =>
      'Brez izpostavljenega razdelka. Zaslon Domov se odpre neposredno na vaših vrsticah.';

  @override
  String get runSetupAgain => 'Znova zaženi nastavitev';

  @override
  String get serverMessages => 'Sporočila';

  @override
  String get serverMessagesEmpty => 'Še ni sporočil z vašega strežnika';

  @override
  String get serverMessagesMarkAllRead => 'Označi vse kot prebrano';

  @override
  String get serverMessagesShowButton => 'Prikaži gumb za sporočila';

  @override
  String get serverMessagesShowButtonSubtitle =>
      'V meni doda gumb za sporočila skrbnika strežnika';

  @override
  String get showBookDiscoverTab => 'Prikaži zavihek „Odkrij“ za knjige';

  @override
  String get showBookDiscoverTabDescription =>
      'Brskajte po naslovih iz katalogov Open Library in LibriVox v svojih knjižnicah knjig in zvočnih knjig';

  @override
  String get bookFoldersAsSeries => 'Obravnavaj mape s knjigami kot serije';

  @override
  String get bookFoldersAsSeriesDescription =>
      'Obravnava mape s knjigami kot serije, namesto da bi se zanašala na metapodatke posameznih knjig';

  @override
  String get autoDownloadNewEpisodes => 'Samodejno prenašaj nove epizode';

  @override
  String get autoDownloadStop => 'Ustavi samodejno prenašanje';

  @override
  String autoDownloadKeepUnwatchedSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Prenese nove epizode, največ $count neogledanih hkrati',
      few: 'Prenese nove epizode, največ $count neogledane hkrati',
      two: 'Prenese nove epizode, največ $count neogledani hkrati',
      one: 'Prenese nove epizode, največ $count neogledano hkrati',
      zero: 'Prenese vsako novo epizodo',
    );
    return '$_temp0';
  }

  @override
  String autoDownloadStopSubtitle(String quality) {
    return 'Vklopljeno • $quality';
  }

  @override
  String get autoDownloadTranscodedForegroundNote =>
      'Prekodirane kakovosti se prenašajo samo, ko je aplikacija Moonfin odprta. Izvirna kakovost se prenaša tudi v ozadju.';

  @override
  String get autoDownloadTranscodedRunningNote =>
      'Prekodiranih prenosov po prekinitvi ni mogoče nadaljevati, zato se začnejo znova. Prenos izvirne kakovosti je mogoče nadaljevati.';

  @override
  String get autoDownloadForegroundOnly =>
      'Prenos samo, ko je aplikacija Moonfin odprta';

  @override
  String get autoDownloadQualityTitle => 'Kakovost samodejnega prenosa';

  @override
  String autoDownloadEnabledFor(String title) {
    return 'Samodejno prenašanje je omogočeno za serijo $title';
  }

  @override
  String autoDownloadStoppedFor(String title) {
    return 'Samodejno prenašanje je ustavljeno za serijo $title';
  }

  @override
  String get smartDownloadsSection => 'Pametni prenosi';

  @override
  String get smartDownloadsEnable => 'Prenašaj naslednje epizode';

  @override
  String get smartDownloadsEnableDescription =>
      'Ko si na kateri koli napravi do konca ogledate epizodo, aplikacija Moonfin prenese naslednje. Tako prenesene epizode se po ogledu izbrišejo.';

  @override
  String get smartDownloadsKeepReady => 'Število ohranjenih epizod';

  @override
  String smartDownloadsKeepReadySubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Naslednjih $count epizod ostane prenesenih',
      few: 'Naslednje $count epizode ostanejo prenesene',
      two: 'Naslednji $count epizodi ostaneta preneseni',
      one: 'Naslednja $count epizoda ostane prenesena',
    );
    return '$_temp0';
  }

  @override
  String get smartDownloadsKeepReadyLowered =>
      'Že prenesene epizode ostanejo na vaši napravi. Novo število velja za prihodnje prenose.';

  @override
  String get autoDownloadSection => 'Samodejni prenosi';

  @override
  String get autoDownloadEnable => 'Omogoči samodejne prenose';

  @override
  String get autoDownloadEnableSubtitle =>
      'Prenaša nove epizode serij, ki jih spremljate. Obstoječe epizode lahko še vedno prenesete ročno.';

  @override
  String get autoDownloadKeepUnwatched => 'Ohrani neogledane epizode';

  @override
  String get autoDownloadKeepAll => 'Vse';

  @override
  String get autoDownloadDelete => 'Brisanje prenesenih epizod';

  @override
  String get autoDownloadDeleteFollowedSubtitle =>
      'Kdaj odstraniti epizode spremljanih serij po ogledu';

  @override
  String get removeWatchedDownloads => 'Odstranjevanje ogledanih prenosov';

  @override
  String get removeWatchedDownloadsSubtitle =>
      'Kdaj odstraniti epizode in filme, ki ste jih prenesli sami. Odstranijo se samo tisti, ki si jih ogledate po vklopu te možnosti';

  @override
  String get removeWatchedAsk => 'Vprašaj me';

  @override
  String get deleteFinishedDownloadTitle => 'Želite izbrisati ta prenos?';

  @override
  String deleteFinishedDownloadMessage(String title) {
    return 'Končali ste ogled naslova $title. Izbrišite prenos, da sprostite prostor, ali ga obdržite brez nadaljnjih vprašanj.';
  }

  @override
  String get notNow => 'Ne zdaj';

  @override
  String get keepDownloaded => 'Ohrani prenos';

  @override
  String get keepDownloadedSubtitle => 'Po ogledu nikoli ne odstrani samodejno';

  @override
  String get autoDownloadDeleteNever => 'Nikoli';

  @override
  String get autoDownloadDeleteImmediately => 'Takoj po ogledu';

  @override
  String get autoDownloadDeleteAfterDay => '1 dan po ogledu';

  @override
  String get autoDownloadDeleteAfterWeek => '1 teden po ogledu';

  @override
  String get autoDownloadBackgroundRefresh => 'Preverjaj v ozadju';

  @override
  String get autoDownloadBackgroundRefreshSubtitle =>
      'Sistem lahko občasno preveri nove epizode, ko je aplikacija Moonfin zaprta';

  @override
  String get autoDownloadBackgroundRefreshDenied =>
      'Osveževanje aplikacij v ozadju je za Moonfin onemogočeno. Omogočite ga v nastavitvah sistema iOS.';

  @override
  String get autoDownloadBackgroundRestrictedAndroid =>
      'Uporaba v ozadju je za Moonfin omejena v nastavitvah sistema Android.';

  @override
  String get autoDownloadCheckNow => 'Preveri zdaj';

  @override
  String get autoDownloadChecking => 'Preverjanje ...';

  @override
  String get autoDownloadNeverChecked => 'Še ni preverjeno';

  @override
  String autoDownloadLastCheck(String when, int queued) {
    String _temp0 = intl.Intl.pluralLogic(
      queued,
      locale: localeName,
      other: '$queued epizod v čakalni vrsti',
      few: '$queued epizode v čakalni vrsti',
      two: '$queued epizodi v čakalni vrsti',
      one: '$queued epizoda v čakalni vrsti',
      zero: 'nič novega',
    );
    return 'Zadnje preverjanje $when: $_temp0';
  }

  @override
  String autoDownloadLastCheckFailed(String when, String error) {
    return 'Zadnje preverjanje ($when) ni uspelo: $error';
  }

  @override
  String get autoDownloadFollowedSeries => 'Spremljane serije';

  @override
  String get autoDownloadNoSubscriptions =>
      'Odprite serijo in v njenem meniju za prenos izberite „Samodejno prenašaj nove epizode“';

  @override
  String get autoDownloadRemove => 'Prenehaj spremljati';

  @override
  String get autoDownloadStorageFull => 'Premalo prostora za shranjevanje';

  @override
  String get autoDownloadWaitingForWifi => 'Čakanje na Wi-Fi';

  @override
  String get downloadNotificationRunning => 'Prenašanje';

  @override
  String downloadNotificationRunningBatch(int done, int total) {
    return 'Prenašanje ($done/$total)';
  }

  @override
  String downloadNotificationProgress(String name, int percent) {
    return '$name — $percent %';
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
      other: 'Prenosi končani',
      few: 'Prenosi končani',
      two: 'Prenosi končani',
      one: 'Prenosi končani',
    );
    return '$_temp0';
  }

  @override
  String downloadNotificationSaved(String name) {
    return '$name: shranjeno za ogled brez povezave';
  }

  @override
  String downloadNotificationSavedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementov shranjenih za uporabo brez povezave',
      few: '$count elementi shranjeni za uporabo brez povezave',
      two: '$count elementa shranjena za uporabo brez povezave',
      one: '$count element shranjen za uporabo brez povezave',
    );
    return '$_temp0';
  }

  @override
  String downloadNotificationSeriesEpisodes(String series, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count epizod',
      few: '$count epizode',
      two: '$count epizodi',
      one: '$count epizoda',
    );
    return '$series: $_temp0';
  }

  @override
  String get downloadNotificationFailedTitle => 'Prenos ni uspel';

  @override
  String downloadNotificationFailedBody(String name, String error) {
    return '$name: $error';
  }

  @override
  String get serverMessagesNotificationTitle => 'Oddaljeno sporočilo';

  @override
  String get serverMessagesNotificationReceived => 'Prejeto sporočilo';

  @override
  String get downloadStorageLimitReached =>
      'Omejitev prostora za shranjevanje je dosežena. Sprostite prostor ali povečajte omejitev.';

  @override
  String downloadNotEnoughStorage(String needed, String free) {
    return 'Premalo prostora za shranjevanje: potreben prostor $needed, na voljo $free';
  }

  @override
  String get autoDownloadStorageFullTitle => 'Premalo prostora za nove epizode';

  @override
  String autoDownloadStorageFullBody(int count, String name, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count epizod čaka na prostor.',
      few: '$count epizode čakajo na prostor.',
      two: '$count epizodi čakata na prostor.',
      one: '$count epizoda čaka na prostor.',
    );
    return '$_temp0 Sprostite prostor ali zvišajte omejitev prenosov.';
  }

  @override
  String get pageTransitions => 'Prehodi med stranmi';

  @override
  String get pageTransitionsSubtitle =>
      'Prilagodi trajanje preliva pri prehajanju med stranmi';

  @override
  String get navigationSpeed => 'Hitrost krmarjenja';

  @override
  String get navigationSpeedSubtitle =>
      'Prilagodi, kako hitro se oznaka fokusa premika med elementi in vrsticami';

  @override
  String get modernCardsTransitionSpeed => 'Hitrost prehoda sodobnih kartic';

  @override
  String get modernCardsTransitionSpeedSubtitle =>
      'Prilagodi hitrost animacije pri razširitvi sodobnih kartic v fokusu';

  @override
  String get animationSpeedExtraSlow => 'Izjemno počasi';

  @override
  String get animationSpeedSlow => 'Počasno';

  @override
  String get animationSpeedMedium => 'Srednje';

  @override
  String get animationSpeedFast => 'Hitro';

  @override
  String get animationSpeedOff => 'Izklopljeno';

  @override
  String get pageTransitionFadeNone => 'Brez preliva';

  @override
  String get pageTransitionFadeShort => 'Kratek preliv';

  @override
  String get pageTransitionFadeMedium => 'Srednji preliv';

  @override
  String get pageTransitionFadeLong => 'Dolg preliv';

  @override
  String get siriRemoteSwipeSensitivity =>
      'Občutljivost potegov po sledilni ploščici';

  @override
  String get siriRemoteSwipeSensitivityDescription =>
      'Kako daleč se fokus premakne ob vsakem potegu po sledilni ploščici daljinskega upravljalnika Siri Remote';

  @override
  String get appleTvHomeScreen => 'Začetni zaslon Apple TV';

  @override
  String get topShelf => 'Top Shelf';

  @override
  String get topShelfDescription =>
      'Kaj začetni zaslon naprave Apple TV prikaže nad ikono aplikacije Moonfin, ko je ta izbrana. Ta nastavitev ostane shranjena na tej napravi.';

  @override
  String get topShelfLatestMedia => 'Najnovejše vsebine';

  @override
  String get topShelfAppBanner => 'Pasica Moonfin';

  @override
  String get keepVideoClearOfDynamicIsland =>
      'Ohrani video zunaj območja Dynamic Island';

  @override
  String get keepVideoClearOfDynamicIslandDescription =>
      'V ležečem načinu ohišje kamere prekriva en rob zaslona. Ta nastavitev sliko odmakne od njega, kar vpliva le na dovolj široke videoposnetke, ki segajo do roba.';

  @override
  String get bottomNavbarStyle => 'Slog spodnje vrstice';

  @override
  String get bottomNavbarStyleDock => 'Kapsula';

  @override
  String get bottomNavbarStyleSplit => 'Deljena';

  @override
  String get bottomNavbarStyleStrip => 'Trak';

  @override
  String get bottomNavbarTabs => 'Zavihki spodnje vrstice';

  @override
  String get bottomNavbarTabsDescription =>
      'Pripnite do 3 zavihkov med zavihka „Domov“ in „Vi“. Vse preostalo je v središču spodnje navigacijske vrstice.';

  @override
  String get bottomNavbarTabsAutomatic => 'Samodejni';

  @override
  String get bottomNavbarTabsPinned => 'Pripeti';

  @override
  String get bottomNavbarTabsAvailable => 'Na voljo';

  @override
  String get bottomNavbarTabsReset => 'Ponastavi na samodejno';

  @override
  String get bottomNavbarTabsLimit =>
      'Pripnete lahko do 3 zavihkov. Odstranite enega, če želite pripeti drugega.';

  @override
  String get bottomNavbarTabTurnedOff => 'Izklopljeno v razdelku „Gumbi“';

  @override
  String get bottomNavbarSplitSearchNote =>
      'V slogu „Deljena“ ima Iskanje vedno svoj gumb.';

  @override
  String get bottomNavbarButtonsNote =>
      'Te nastavitve določajo, kaj se prikaže v središču spodnje navigacijske vrstice in katere zavihke lahko pripnete v spodnjo vrstico. Zavihki, ki so že v vrstici, tu niso navedeni.';

  @override
  String get navYou => 'Vi';

  @override
  String get cinemaSkipPrerolls => 'Gumb za preskok v kinematografskem načinu';

  @override
  String get cinemaSkipPrerollsDescription =>
      'Prikaže gumb „Preskoči“ med napovedniki, oglasi in drugimi uvodnimi posnetki v načinu Kino.';

  @override
  String get detailsPage => 'Stran s podrobnostmi';

  @override
  String get storageAndDownloads => 'Shranjevanje in prenosi';

  @override
  String get integrations => 'Integracije';

  @override
  String get settingsSync => 'Sinhronizacija nastavitev';

  @override
  String get settingsSyncSubtitle =>
      'Sinhronizacija vtičnika Moonbase in prilagoditveni profili';

  @override
  String get navigationBar => 'Navigacijska vrstica';

  @override
  String get homeRows => 'Vrstice';

  @override
  String get arrangeRows => 'Razporedi vrstice';

  @override
  String get arrangeRowsSubtitle =>
      'Vklapljajte ali izklapljajte vrstice in jih premikajte s tipkama „Levo“ in „Desno“';

  @override
  String get homeRowsSubtitle =>
      'Vklopite ali izklopite vrstice in spremenite njihov vrstni red';

  @override
  String get rowOptions => 'Možnosti vrstic';

  @override
  String get rowOptionsSubtitle =>
      'Razvrščanje in vsebina za posamezno vrstico';

  @override
  String get imageTypePerRow => 'Vrsta slike po vrsticah';

  @override
  String get externalSources => 'Zunanji viri';

  @override
  String get qualityAndDecoding => 'Kakovost in dekodiranje';

  @override
  String get qualityAndDecodingSubtitle =>
      'Bitna hitrost, ločljivost, dekodiranje, HDR in Dolby Vision';

  @override
  String get skippingAndAutoplay => 'Preskakovanje in samodejno predvajanje';

  @override
  String get advancedPlayback => 'Napredno predvajanje';

  @override
  String get advancedPlaybackSubtitle =>
      'Usmerjanje predvajalnika, zunanji predvajalniki in mpv';

  @override
  String get advancedPlaybackOpenInExternalPlayer =>
      'Odpri v zunanjem predvajalniku';

  @override
  String get advancedPlaybackTranscodeHigh =>
      'Prekodiraj tok: visoka kakovost (1080p)';

  @override
  String get advancedPlaybackTranscodeMedium =>
      'Prekodiraj tok: srednja kakovost (720p)';

  @override
  String get advancedPlaybackTranscodeLow =>
      'Prekodiraj tok: nizka kakovost (480p)';

  @override
  String get settingsAccountSubtitle =>
      'Prijava, koda PIN, otroški način, starševski nadzor in sinhronizacija nastavitev';

  @override
  String get settingsGeneralSubtitle => 'Jezik, ura, vnos in zmogljivost';

  @override
  String get settingsAppearanceSubtitle =>
      'Navigacija, začetni zaslon, knjižnice, stran s podrobnostmi in teme';

  @override
  String get settingsHomeScreenSubtitle =>
      'Vrstice, medijska vrstica, videz in zunanji viri';

  @override
  String get settingsLibrariesEntrySubtitle =>
      'Vidnost knjižnic, vrstni red in strani knjižnic';

  @override
  String get settingsDetailsPageSubtitle =>
      'Postavitev, gumbi, razdelki, ocene in tematska glasba';

  @override
  String get settingsPlaybackSubtitle =>
      'Predvajalnik, kakovost, zvok, podnapisi, preskakovanje in skupinski ogledi';

  @override
  String get settingsStorageSubtitle =>
      'Prenosi, mesto shranjevanja in predpomnilnik slik';

  @override
  String get settingsServicesSubtitle => 'Seerr in značke za dosežke';

  @override
  String get settingsSignInSection => 'Prijava';

  @override
  String get settingsFamilySection => 'Družina';

  @override
  String get settingsServersSection => 'Strežniki';

  @override
  String get settingsLanguageSection => 'Jezik';

  @override
  String get settingsInputSection => 'Vnos';

  @override
  String get settingsMotionSection => 'Gibanje';

  @override
  String get settingsContentsSection => 'Vsebina';

  @override
  String get settingsLooksSection => 'Videz';

  @override
  String get settingsAudioAndSubtitlesSection => 'Zvok in podnapisi';

  @override
  String get settingsSkippingAndQueueSection =>
      'Preskakovanje in čakalna vrsta';

  @override
  String get settingsWatchTogetherSection => 'SyncPlay omogočen';

  @override
  String get settingsAdvancedSection => 'Napredno';

  @override
  String get settingsDecodingAndRenderingSection =>
      'Dekodiranje in upodabljanje';

  @override
  String get settingsAudioStreamSection => 'Zvočni tok';

  @override
  String get settingsAudioOutputSection => 'Zvočni izhod';

  @override
  String get settingsPassthroughSettingsSection =>
      'Nastavitve neposrednega prehoda';

  @override
  String get settingsSeerrHomePageRowsSection =>
      'Vrstice Seerr na domači strani';

  @override
  String get settingsSavedCustomHomeRowsSection =>
      'Shranjene vrstice po meri za Domov';

  @override
  String get settingsRewatchSection => 'Ponovni ogled';

  @override
  String get favoritesSwitchViewSection => 'Preklop pogleda';

  @override
  String get playerSettingsSubtitle =>
      'Kontrolniki, pomikanje po času, gumbi predvajalnika in sličice pri previjanju';

  @override
  String get siloPasswordChangeTitle => 'Izberite novo geslo';

  @override
  String get siloPasswordChangeMessage =>
      'Ta račun ima začasno geslo. Izberite novo, da dokončate prijavo.';

  @override
  String get siloPasswordChangeNew => 'Novo geslo';

  @override
  String get siloPasswordChangeConfirm => 'Potrdite novo geslo';

  @override
  String get siloPasswordChangeSubmit => 'Spremenite geslo';

  @override
  String siloPasswordChangeTooShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Uporabite vsaj $count znakov',
      few: 'Uporabite vsaj $count znake',
      two: 'Uporabite vsaj $count znaka',
      one: 'Uporabite vsaj $count znak',
    );
    return '$_temp0';
  }

  @override
  String get siloPasswordChangeTooLong => 'To geslo je predolgo';

  @override
  String get siloPasswordChangeMismatch => 'Gesli se ne ujemata';

  @override
  String get siloPasswordChangeSameAsTemporary =>
      'Izberite geslo, ki se razlikuje od začasnega';

  @override
  String get siloPasswordChangeFailed =>
      'Gesla ni bilo mogoče spremeniti. Poskusite znova.';

  @override
  String get siloPasswordChangeUnavailable =>
      'Ta račun ima začasno geslo, vendar ga na tem strežniku ni mogoče spremeniti. Spremenite ga v spletni aplikaciji Silo, nato pa se znova prijavite.';

  @override
  String get siloPasswordChangedSignInAgain =>
      'Vaše geslo je bilo spremenjeno. Prijavite se z novim geslom.';

  @override
  String get siloServerRowSubtitle => 'Z vašega strežnika';

  @override
  String get playlistSortReleaseDate => 'Datum izdaje';

  @override
  String get playlistSortCriticRating => 'Ocena kritikov';

  @override
  String get playlistSortRuntime => 'Trajanje';

  @override
  String get playlistSortLastPlayed => 'Nazadnje predvajano';

  @override
  String get playlistSortPlayCount => 'Število predvajanj';

  @override
  String get playlistSortRandom => 'Naključno';

  @override
  String playlistFilterActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aktivnih',
      few: '$count aktivni',
      two: '$count aktivna',
      one: '$count aktiven',
    );
    return '$_temp0';
  }

  @override
  String get playlistNoMatchingTracks =>
      'Nobena skladba ne ustreza aktivnim filtrom';

  @override
  String get librarySortPlaylistOrder => 'Vrstni red seznama predvajanja';

  @override
  String get librarySortDateAdded => 'Datum dodajanja';

  @override
  String get librarySortDateEpisodeAdded => 'Datum dodajanja epizode';

  @override
  String get librarySortParentalRating => 'Starostna oznaka';

  @override
  String get librarySortMyRating => 'Moja ocena';

  @override
  String get librarySortAlbumArtist => 'Izvajalec albuma';

  @override
  String get librarySortAlbum => 'Album';

  @override
  String get librarySortArtist => 'Izvajalec';

  @override
  String get librarySortTrackNumber => 'Številka skladbe';

  @override
  String get librarySortGenre => 'Žanr';

  @override
  String get librarySortFoldersFirst => 'Najprej mape';

  @override
  String get librarySortLength => 'Dolžina';

  @override
  String get homeScreenBackdrop => 'Ozadje začetnega zaslona';

  @override
  String get homeScreenBackdropFullScreen => 'Celoten zaslon';

  @override
  String get homeScreenBackdropCorner => 'V kotu';

  @override
  String get homeScreenBackdropTop => 'Zgoraj';

  @override
  String get detailsScreenBackdrop => 'Ozadje zaslona s podrobnostmi';

  @override
  String get shuffleBackdrops => 'Premešaj slike ozadja';

  @override
  String get shuffleBackdropsDescription =>
      'Prikažite slike ozadja po vrstnem redu strežnika ali naključno';

  @override
  String get backdropDuration => 'Trajanje slike ozadja';

  @override
  String get detailsBackdropSize => 'Velikost slike ozadja';

  @override
  String get detailsBackdropFullScreen => 'Celoten zaslon';

  @override
  String get detailsBackdropFit => 'Fit';

  @override
  String get libraryBackdrops => 'Ozadja v knjižnicah';

  @override
  String get playbackInfoChannel => 'Kanal';

  @override
  String get playbackInfoProgram => 'Oddaja';

  @override
  String get playbackInfoWhy => 'Razlog';

  @override
  String get playbackInfoServerCompatibilityCheck =>
      'Preverjanje združljivosti strežnika';

  @override
  String get playbackInfoBitrateUnavailable => 'Bitna hitrost ni na voljo';

  @override
  String get playbackInfoQualityLimit => 'Omejitev kakovosti';

  @override
  String get playbackInfoFrameRate => 'Hitrost sličic';

  @override
  String get playbackInfoDelivery => 'Način prikaza';

  @override
  String get playbackInfoFile => 'Datoteka';

  @override
  String get playbackInfoTechnical => 'Tehnični podatki';

  @override
  String get playbackInfoDevice => 'Naprava';

  @override
  String get playbackInfoAudioRoute => 'Zvočna pot';

  @override
  String get playbackInfoSurround51 => '5.1 prostorski zvok';

  @override
  String get playbackInfoSurround71 => '7.1 prostorski zvok';

  @override
  String playbackInfoChannelCount(int count) {
    return '$count kanalov';
  }

  @override
  String get playbackInfoBurnedIn => 'Vrisani v sliko na strežniku';

  @override
  String playbackInfoOriginal(String value, String original) {
    return '$value (izvirno $original)';
  }

  @override
  String playbackInfoConvertedFrom(String value, String source) {
    return '$value (pretvorjeno iz $source)';
  }

  @override
  String playbackInfoResolutionConverted(
    String name,
    String size,
    String source,
  ) {
    return '$name ($size, pretvorjeno iz $source)';
  }

  @override
  String get playbackInfoNoteDirectPlay =>
      'Predvaja se izvirna datoteka brez sprememb.';

  @override
  String get playbackInfoNoteDirectStream =>
      'Strežnik datoteko le ponovno zapakira brez pretvarjanja.';

  @override
  String get playbackInfoNoteLiveRelay =>
      'Strežnik posreduje kanal brez pretvarjanja.';

  @override
  String playbackInfoFrameRateFrom(String rate, String source) {
    return '$rate fps ($source)';
  }

  @override
  String get playbackInfoRateSourceHeader => 'glava toka';

  @override
  String get playbackInfoRateSourceMeasured => 'izmerjeno';

  @override
  String get playbackInfoRateSourceServer => 'strežnik';

  @override
  String get playbackInfoServerFrameRate => 'Hitrost sličic strežnika';

  @override
  String get playbackInfoScan => 'Skeniranje';

  @override
  String get playbackInfoProgressive => 'Progresivno';

  @override
  String get playbackInfoInterlaced => 'Prepleteno';

  @override
  String get playbackInfoRepeatedFields => 'Telecine (ponovljena polja)';

  @override
  String get playbackInfoHdmiOutput => 'Izhod HDMI';

  @override
  String playbackInfoDisplayMode(String width, String height, String rate) {
    return '$width×$height @ $rate Hz';
  }

  @override
  String get playbackInfoRateCorrections => 'Popravki hitrosti';

  @override
  String get playbackInfoAudioOutput => 'Izhod';

  @override
  String playbackInfoPassthroughOf(String codec) {
    return 'Neposredni prehod ($codec)';
  }

  @override
  String playbackInfoDecodedTo(String channels) {
    return 'Dekodirano ($channels)';
  }

  @override
  String get playbackInfoNoteTranscodeVideo =>
      'Strežnik pretvarja video, da ga lahko ta naprava predvaja.';

  @override
  String get playbackInfoNoteTranscodeAudio =>
      'Strežnik pretvarja zvok, da ga lahko ta naprava predvaja.';

  @override
  String get playbackInfoNoteTranscodeBoth =>
      'Strežnik pretvarja video in zvok, da ju lahko ta naprava predvaja.';

  @override
  String get playbackInfoNoteTranscodeUnknown =>
      'Strežnik pretvarja to datoteko, da jo lahko ta naprava predvaja.';

  @override
  String get playbackInfoNoteTranscodeVideoBitrate =>
      'Strežnik pretvarja video, da ne preseže omejitve pretakanja.';

  @override
  String get playbackInfoNoteTranscodeAudioBitrate =>
      'Strežnik pretvarja zvok, da ne preseže omejitve pretakanja.';

  @override
  String get playbackInfoNoteTranscodeBothBitrate =>
      'Strežnik pretvarja video in zvok, da ne preseže omejitve pretakanja.';

  @override
  String get playbackInfoNoteTranscodeUnknownBitrate =>
      'Strežnik pretvarja to datoteko, da ne preseže omejitve pretakanja.';

  @override
  String get playbackInfoNoteOffline => 'Predvaja se prenesena kopija.';

  @override
  String get playbackInfoWhyForced => 'Prekodiranje je vsiljeno v nastavitvah';

  @override
  String get playbackInfoWhyBitrate =>
      'Bitna hitrost presega omejitev pretakanja';

  @override
  String get playbackInfoWhyContainer =>
      'Ta naprava ne more predvajati te vrste datoteke';

  @override
  String get playbackInfoWhyVideo =>
      'Ta naprava ne more predvajati tega videoformata';

  @override
  String get playbackInfoWhyHdr =>
      'Ta naprava ne more prikazati tega formata HDR';

  @override
  String get playbackInfoWhyAudio =>
      'Ta naprava ne more predvajati tega zvočnega formata';

  @override
  String get playbackInfoWhySubtitles => 'Podnapisi se vrisujejo v video';

  @override
  String get playbackInfoWhyOther =>
      'Datoteke ni bilo mogoče predvajati neposredno';

  @override
  String playbackInfoWhyBitrateLimit(String bitrate, String limit) {
    return 'Bitna hitrost $bitrate presega omejitev pretakanja ($limit)';
  }

  @override
  String playbackInfoWhyContainerName(String container) {
    return 'Ta naprava ne more odpreti datotek $container';
  }

  @override
  String playbackInfoWhyVideoCodec(String codec) {
    return 'Ta naprava ne more predvajati videa $codec';
  }

  @override
  String playbackInfoWhyVideoProfileUnknown(String codec) {
    return 'Strežnik ni mogel preveriti profila kodeka $codec za ta tok.';
  }

  @override
  String playbackInfoWhyVideoProfile(String codec, String profile) {
    return 'Ta naprava ne more predvajati videa $codec $profile';
  }

  @override
  String playbackInfoWhyVideoLevel(String codec, String level) {
    return 'Ta naprava ne more predvajati videa $codec ravni $level';
  }

  @override
  String playbackInfoWhyVideoBitDepth(int bits) {
    return 'Ta naprava ne more predvajati $bits-bitnega videa';
  }

  @override
  String playbackInfoWhyVideoResolution(String resolution) {
    return 'Ta naprava ne more predvajati videa v ločljivosti $resolution';
  }

  @override
  String playbackInfoWhyVideoFrameRate(String fps) {
    return 'Ta naprava ne more predvajati videa pri $fps fps';
  }

  @override
  String get playbackInfoWhyInterlaced =>
      'Ta naprava ne more predvajati prepletenega videa';

  @override
  String get playbackInfoWhyAnamorphic =>
      'Ta naprava ne more predvajati anamorfnega videa';

  @override
  String playbackInfoWhyHdrName(String range) {
    return 'Ta naprava ne more prikazati formata $range';
  }

  @override
  String playbackInfoWhyAudioCodec(String format) {
    return 'Ta naprava ne more predvajati zvoka $format';
  }

  @override
  String playbackInfoWhyAudioProfile(String fullFormat) {
    return 'Ta naprava ne more predvajati formata $fullFormat';
  }

  @override
  String playbackInfoWhyAudioChannels(String channels) {
    return 'Ta naprava ne more predvajati zvoka $channels';
  }

  @override
  String playbackInfoWhyAudioSampleRate(String rate) {
    return 'Ta naprava ne more predvajati zvoka pri $rate kHz';
  }

  @override
  String playbackInfoWhyAudioBitDepth(int bits) {
    return 'Ta naprava ne more predvajati $bits-bitnega zvoka';
  }

  @override
  String get playbackInfoWhyAudioExternal =>
      'Zvočni zapis je v ločeni datoteki';

  @override
  String get playbackInfoWhySecondaryAudio =>
      'Ta naprava lahko predvaja samo prvi zvočni zapis';

  @override
  String playbackInfoWhySubtitleFormat(String format) {
    return 'Podnapisi $format se vrisujejo v videoposnetek';
  }

  @override
  String get playbackInfoDroppedFrames => 'Izpuščene sličice';

  @override
  String get playFromServer => 'Predvajaj s strežnika';

  @override
  String get settingsApplePlayerUi => 'Videopredvajalnik';

  @override
  String get settingsApplePlayerUiStandard => 'Standardno';

  @override
  String get settingsApplePlayerUiNative => 'Izvorni slog Apple';

  @override
  String get playerTransportPosition => 'Gumbi za predvajanje';

  @override
  String get playerTransportPositionDescription =>
      'Prikaži gumbe za predvajanje, preskok in previjanje na sredini videa ali v spodnji vrstici';

  @override
  String get playerTransportOnScreen => 'Na zaslonu';

  @override
  String get playerTransportDocked => 'Zasidrana';

  @override
  String get incompleteRecording => 'Nepopoln';

  @override
  String incompleteRecordingMinutes(int recorded, int expected) {
    return '$recorded od $expected min';
  }

  @override
  String completeShowingScheduled(String dateTime) {
    return 'Načrtovano celotno predvajanje $dateTime';
  }

  @override
  String completeCopyRecorded(String dateTime) {
    return 'Celotna kopija posneta $dateTime';
  }

  @override
  String get noCompleteShowingFound => 'Celotno predvajanje ni bilo najdeno';

  @override
  String get keepAsComplete => 'Ohrani kot celoten';

  @override
  String get keptAsComplete => 'Označeno kot dokončano';

  @override
  String get unableToKeepAsComplete => 'Ni mogoče označiti kot dokončano';

  @override
  String recordPromptTitle(String name) {
    return 'Posnemi: $name';
  }

  @override
  String recordPromptStarted(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other:
          'To predvajanje se je začelo pred $minutes minutami, zato bo na posnetku manjkal začetek.',
      few:
          'To predvajanje se je začelo pred $minutes minutami, zato bo na posnetku manjkal začetek.',
      two:
          'To predvajanje se je začelo pred $minutes minutama, zato bo na posnetku manjkal začetek.',
      one:
          'To predvajanje se je začelo pred $minutes minuto, zato bo na posnetku manjkal začetek.',
    );
    return '$_temp0';
  }

  @override
  String get recordPromptAlsoRecordLater =>
      'Ali želite posneti tudi prihodnje predvajanje, da bo posnetek celoten?';

  @override
  String get recordPromptSearchLater =>
      'Ali želite za popoln posnetek samodejno posneti tudi prihodnje predvajanje, ko bo najdeno?';

  @override
  String get recordPromptNow => 'zdaj';

  @override
  String get recordPromptLater => 'Prihodnje predvajanje';

  @override
  String recordPromptAired(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Že predvajano: $minutes min',
      few: 'Že predvajano: $minutes min',
      two: 'Že predvajano: $minutes min',
      one: 'Že predvajano: $minutes min',
    );
    return '$_temp0';
  }

  @override
  String get recordPromptUncertainMatch =>
      'Ujemanje samo po naslovu in opisu. Preverite, ali gre za isto oddajo.';

  @override
  String get recordPromptDescriptionsDiffer =>
      'Opisa se razlikujeta, zato gre morda za drugo oddajo.';

  @override
  String recordPromptSameEpisode(int season, int episode) {
    return 'Ista epizoda (S$season:E$episode)';
  }

  @override
  String get recordPromptAlreadyScheduled => 'Snemanje je že načrtovano';

  @override
  String get recordPromptTomorrow => 'Jutri';

  @override
  String get recordNowOnly => 'Posnemi samo zdaj';

  @override
  String recordNowAnd(String when) {
    return 'Posnemi zdaj in $when';
  }

  @override
  String get recordNowAndLater => 'Posnemi zdaj in prihodnje predvajanje';

  @override
  String recordOnlyLater(String when) {
    return 'Posnemi samo $when';
  }

  @override
  String get recordLaterShowingOnly => 'Posnemi samo prihodnje predvajanje';

  @override
  String get laterShowingOnlyRequested => 'Prihodnje predvajanje bo posneto.';

  @override
  String get unableToRequestLaterShowingOnly =>
      'Prihodnjega predvajanja ni bilo mogoče zahtevati, zato se ne bo nič posnelo.';

  @override
  String get laterShowingRequested =>
      'Snemanje se je začelo. Posneto bo tudi prihodnje predvajanje.';

  @override
  String get unableToRequestLaterShowing =>
      'Snemanje se je začelo, vendar prihodnjega predvajanja ni bilo mogoče zahtevati.';

  @override
  String get siloCodeSignIn => 'Prijava s kodo';

  @override
  String siloCodeSignInInstruction(String address) {
    return 'Skenirajte kodo QR s telefonom ali obiščite naslov $address na kateri koli prijavljeni napravi in vnesite to kodo:';
  }

  @override
  String get siloCodeSignInInstructionNoLink =>
      'Vnesite to kodo v aplikaciji Silo na napravi, na kateri ste prijavljeni:';

  @override
  String get siloCodeSignInOpened =>
      'Koda je najdena. Odobrite prijavo na drugi napravi.';

  @override
  String get siloCodeSignInDenied => 'Ta prijava je bila zavrnjena.';

  @override
  String get siloCodeSignInNewCode => 'Pridobite novo kodo';

  @override
  String get siloCodeSignInOff =>
      'Prijava s kodo je na tem strežniku izklopljena.';

  @override
  String get siloCodeSignInPasswordChangeRequired =>
      'Ta račun ima začasno geslo. Enkrat se prijavite z geslom, da ga zamenjate.';

  @override
  String get siloApproveSignIn => 'Odobrite prijavo';

  @override
  String get siloApproveSignInHint => 'Koda, prikazana na drugi napravi';

  @override
  String get siloApproveSignInApprove => 'odobri';

  @override
  String get siloApproveSignInDone => 'Odobreno. Druga naprava se prijavlja.';

  @override
  String get siloApproveSignInNoRequest =>
      'S to kodo ne čaka nobena prijava. Preverite jo ali pridobite novo kodo na drugi napravi.';

  @override
  String get siloNativeOfferTitle =>
      'Se želite neposredno povezati s strežnikom Silo?';

  @override
  String siloNativeOfferMessage(String serverName, String address) {
    return 'Ta naslov je storitev strežnika $serverName, združljiva s strežnikom Jellyfin. Moonfin se lahko neposredno poveže s strežnikom Silo na naslovu $address in omogoči lastne funkcije strežnika Silo.';
  }

  @override
  String get siloNativeOfferUse => 'Uporabite Silo';

  @override
  String get siloNativeOfferKeep => 'Ohranite Jellyfin';

  @override
  String get siloAppUpdateRequired =>
      'Ta strežnik Silo zahteva novejšo različico aplikacije Moonfin. Posodobite Moonfin, da ga boste lahko uporabljali.';

  @override
  String get siloServerUpdateRequired =>
      'Ta strežnik Silo je prestar za to različico aplikacije Moonfin. Posodobite Silo, da ga boste lahko uporabljali.';

  @override
  String get siloTooManyAttempts => 'Preveč poskusov. Poskusite znova pozneje.';

  @override
  String siloTooManyAttemptsWait(String wait) {
    return 'Preveč poskusov. Poskusite znova čez $wait.';
  }

  @override
  String get siloServerBusy =>
      'Strežnik je zaseden ali se še zaganja. Poskusite znova pozneje.';

  @override
  String siloServerBusyWait(String wait) {
    return 'Strežnik je zaseden ali se še zaganja. Poskusite znova čez $wait.';
  }

  @override
  String siloWaitSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sekund',
      few: '$count sekunde',
      two: '$count sekundi',
      one: '$count sekundo',
    );
    return '$_temp0';
  }

  @override
  String siloWaitMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minut',
      few: '$count minute',
      two: '$count minuti',
      one: '$count minuto',
    );
    return '$_temp0';
  }

  @override
  String get siloPlaybackUnavailable =>
      'Predvajanje na tem strežniku Silo ni na voljo.';

  @override
  String get siloPlaybackUpdateRequired =>
      'Ta strežnik Silo za predvajanje zahteva novejšo različico aplikacije Moonfin.';

  @override
  String get siloPlaybackEndedOnServer =>
      'Predvajanje je bilo na strežniku Silo končano.';

  @override
  String get siloPlaybackStoppedOnServer =>
      'Predvajanje je bilo ustavljeno na strežniku Silo.';

  @override
  String siloPinTitle(String name) {
    return 'PIN za profil $name';
  }

  @override
  String get siloPinHint => 'PIN';

  @override
  String get siloPinUnlock => 'Odkleni';

  @override
  String get siloPinRemember => 'Zapomnite si PIN na tej napravi';

  @override
  String get siloPinWrong => 'Ta PIN ni pravilen.';

  @override
  String get siloPinLocked =>
      'Preveč napačnih vnosov kode PIN. Poskusite znova pozneje.';

  @override
  String siloPinLockedWait(String wait) {
    return 'Preveč napačnih vnosov kode PIN. Poskusite znova čez $wait.';
  }

  @override
  String get siloPinFailed =>
      'Kode PIN ni bilo mogoče preveriti. Poskusite znova.';

  @override
  String trailerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count napovednikov',
      few: '$count napovedniki',
      two: '$count napovednika',
      one: '$count napovednik',
    );
    return '$_temp0';
  }

  @override
  String trailerNumber(int number) {
    return 'Napovednik $number';
  }

  @override
  String get subtitled => 'S podnapisi';

  @override
  String get rommAccount => 'Račun RomM';

  @override
  String get rommAccountIntro =>
      'Povežite svoj račun RomM, da boste lahko igrali iz lastne knjižnice RomM in ohranjali shranjene igre v storitvi RomM.';

  @override
  String get rommLinkAccount => 'Povežite račun RomM';

  @override
  String get rommLinkInstructions =>
      'Prijavite se v storitev RomM in vnesite to kodo, da povežete svoj račun.';

  @override
  String rommLinkScanOrVisit(String url) {
    return 'Skenirajte kodo QR s telefonom ali obiščite naslov $url';
  }

  @override
  String get rommOpen => 'Odprite RomM';

  @override
  String get rommWaitingForApproval =>
      'Čakanje, da odobrite kodo v storitvi RomM ...';

  @override
  String rommLinkedAs(String username) {
    return 'Povezano kot $username';
  }

  @override
  String get rommLinked => 'Vaš račun RomM je povezan.';

  @override
  String get rommUnlinkNote =>
      'Prekinitev povezave prepreči, da bi Moonfin uporabljal vaš ključ RomM. Ključ ostane v storitvi RomM, dokler ga tam ne odstranite iz svojih žetonov API.';

  @override
  String get rommUnlink => 'Prekini povezavo';

  @override
  String get rommLinkExpired =>
      'Koda je potekla, preden je bila odobrena. Znova povežite račun, da pridobite novo.';

  @override
  String get rommLinkDenied => 'Povezava je bila zavrnjena v aplikaciji RomM.';

  @override
  String get rommUnreachable =>
      'Moonfin ni mogel vzpostaviti povezave s storitvijo RomM. Poskusite znova čez trenutek.';

  @override
  String get rommNotAvailable => 'Ta strežnik nima knjižnice RomM.';

  @override
  String get rommAccountLoadFailed =>
      'Vašega računa RomM ni bilo mogoče naložiti.';

  @override
  String get reviews => 'Recenzije';

  @override
  String get detailSectionReviews => 'Recenzije';

  @override
  String spotlightReviewsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count recenzij',
      few: '$count recenzije',
      two: '$count recenziji',
      one: '$count recenzija',
    );
    return '$_temp0';
  }

  @override
  String get readOnTmdb => 'Preberi na TMDB';

  @override
  String get addServerButtonSubtitle =>
      'Po naslovu ali z računom Plex oziroma Emby Connect';

  @override
  String get addServerChooseHow => 'Izberite, kako se želite povezati.';

  @override
  String get addServerAddressChoice =>
      'Jellyfin, Emby ali Silo v vašem omrežju ali na spletu';

  @override
  String get addServerPlexChoice =>
      'Uporabite svoj račun Plex za iskanje njegovih strežnikov';

  @override
  String get addServerAddressHelp =>
      'Isti naslov, ki ga odprete v brskalniku, vključno z vrati.';

  @override
  String get addServerDetectNote =>
      'Deluje s strežniki Jellyfin, Emby in Silo. Naslov Plex odpre prijavo v Plex.';

  @override
  String addServerChecking(String address) {
    return 'Preverjanje naslova $address';
  }

  @override
  String get addServerUnreachableDetail =>
      'Preverite naslov in vrata ter se prepričajte, da strežnik deluje.';

  @override
  String get addServerFound => 'Strežnik najden';

  @override
  String get addServerFoundNote => 'Nadaljujte, da izberete, kdo se prijavlja.';

  @override
  String get addServerUseDifferentAddress => 'Uporabi drug naslov';

  @override
  String musicArtistCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count izvajalcev',
      few: '$count izvajalci',
      two: '$count izvajalca',
      one: '$count izvajalec',
    );
    return '$_temp0';
  }

  @override
  String musicSongCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pesmi',
      few: '$count pesmi',
      two: '$count pesmi',
      one: '$count pesem',
    );
    return '$_temp0';
  }

  @override
  String musicPlaylistCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count seznamov predvajanja',
      few: '$count seznami predvajanja',
      two: '$count seznama predvajanja',
      one: '$count seznam predvajanja',
    );
    return '$_temp0';
  }

  @override
  String musicPlayCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count predvajanj',
      few: '$count predvajanja',
      two: '$count predvajanji',
      one: '$count predvajanje',
    );
    return '$_temp0';
  }

  @override
  String get allArtists => 'Vsi izvajalci';

  @override
  String get libraryZToA => 'Od Z do A';

  @override
  String get musicSortYear => 'Leto';

  @override
  String get musicFilter => 'Filtriraj';

  @override
  String get musicGenreFilterTitle => 'Filtriraj po žanru';

  @override
  String get openAlbum => 'Odpri album';

  @override
  String get openPlaylist => 'Odpri seznam predvajanja';

  @override
  String get allSongsAToZ => 'Vse pesmi od A do Ž';

  @override
  String get musicMix => 'Miks';

  @override
  String get musicMixEverything => 'Vse';

  @override
  String get musicMixEverythingSubtitle => '300 naključnih pesmi';

  @override
  String get mostPlayed => 'Največkrat predvajano';

  @override
  String get musicMixMostPlayedSubtitle => 'Vaših najboljših 100';

  @override
  String get musicMixFreshArrivals => 'Sveže skladbe';

  @override
  String get musicMixFreshArrivalsSubtitle => '100 najnovejših skladb';

  @override
  String get musicMixRediscover => 'Odkrij znova';

  @override
  String get musicMixRediscoverSubtitle =>
      'Priljubljeno, česar zadnje čase niste predvajali';

  @override
  String get musicSortMostAlbums => 'Največ albumov';

  @override
  String bookSeriesPosition(int index, int total) {
    return 'Knjiga $index od $total';
  }

  @override
  String bookFavoriteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count priljubljenih',
      few: '$count priljubljeni',
      two: '$count priljubljena',
      one: '$count priljubljen',
    );
    return '$_temp0';
  }

  @override
  String get bookSortZToA => 'Od Z do A';

  @override
  String get bookSortMostTitles => 'Največ naslovov';

  @override
  String get bookSurpriseMe => 'Preseneti me';

  @override
  String get bookShuffleAudiobooks => 'Premešaj zvočne knjige';

  @override
  String get bookStartReading => 'Začni brati';

  @override
  String get bookOtherBooks => 'Druge knjige';

  @override
  String get bookDiscoverSearchBooks => 'Išči v knjižnici Open Library';

  @override
  String get bookDiscoverSearchAudiobooks => 'Išči v zbirki LibriVox';

  @override
  String get bookDiscoverFeatured => 'Izpostavljeno';

  @override
  String get bookReaderControlsAutoHide => 'Kontrolniki se samodejno skrijejo';

  @override
  String get bookReaderControlsStayVisible => 'Kontrolniki ostanejo vidni';

  @override
  String get settingsLivePreview => 'Predogled v živo';

  @override
  String get settingsHide => 'Hide settings';

  @override
  String get settingsShow => 'Show settings';

  @override
  String settingsPreviewShowsOn(String screen) {
    return 'Prikaže se na predogledu zaslona $screen';
  }

  @override
  String get settingsPreviewNotShown => 'Ni prikazano v predogledu';

  @override
  String settingsPreviewAudioRowsOffInHomeRows(String group, String disabled) {
    return 'Albumi, Izvajalci in Zvočni seznami predvajanja so izklopljeni. Če želite katerega prikazati, pojdite v Vrstice, pod razdelkom $disabled odprite skupino $group in ga vklopite.';
  }

  @override
  String settingsPreviewAudioRowsOffInHomeRowsSwitchOff(
    String setting,
    String group,
    String disabled,
  ) {
    return 'Če želite na zaslonu Domov videti razdelke Albumi, Izvajalci ali Zvočni seznami predvajanja, najprej vklopite nastavitev $setting. Nato pojdite v Vrstice, pod razdelkom $disabled odprite skupino $group in enega vklopite.';
  }

  @override
  String settingsPreviewCollectionsOffInHomeRows(
    String group,
    String disabled,
  ) {
    return 'Vrstica „Zbirke“ je izklopljena. Če jo želite prikazati, pojdite v „Vrstice“, odprite skupino $group pod razdelkom $disabled in jo vklopite.';
  }

  @override
  String settingsPreviewCollectionsOffInHomeRowsSwitchOff(
    String setting,
    String group,
    String disabled,
  ) {
    return 'Če želite na zavihku Domov videti vrstico „Zbirke“, najprej vklopite nastavitev $setting. Nato pojdite v „Vrstice“, odprite skupino $group pod razdelkom $disabled in jo vklopite.';
  }

  @override
  String get settingsPreviewRowsOffInKidsMode =>
      'Otroški način teh vrstic ne prikazuje v razdelku Domov, zato te nastavitve ne vplivajo nanj.';

  @override
  String settingsPreviewNeedsRowInRows(String disabled) {
    return 'Vklopite vrstico v razdelku Vrstice pod možnostjo $disabled';
  }

  @override
  String settingsPreviewNeedsSwitchAndRow(String setting) {
    return 'Vklopite nastavitev $setting, nato vklopite vrstico v razdelku Vrstice';
  }

  @override
  String get settingsPreviewKeptOffByKidsMode =>
      'Otroški način tega ne prikazuje v razdelku Domov';

  @override
  String get settingsPreviewAudioRowsEmpty =>
      'Ni glasbe za prikaz, zato so te vrstice na zavihku Domov izpuščene.';

  @override
  String get settingsPreviewRowsEmpty =>
      'V teh vrsticah ni ničesar za prikaz, zato jih zaslon Domov izpusti.';

  @override
  String get settingsPreviewCollectionsEmpty =>
      'Ni zbirk za prikaz, zato je ta vrstica na zavihku Domov izpuščena.';

  @override
  String get settingsPreviewShowEpisodesNote =>
      'To spremeni le vrstice posamezne zbirke, dodane v razdelku „Vrstice“. Vrstica „Zbirke“ ostane enaka.';

  @override
  String get settingsPreviewSaved => 'Shranjeno';

  @override
  String get smartSearch => 'Pametno iskanje';

  @override
  String smartSearchOnSeerr(String seerr) {
    return 'Pametno iskanje v storitvi $seerr';
  }

  @override
  String get calendar => 'Koledar';

  @override
  String get showCalendarButton => 'Prikaži gumb za koledar';

  @override
  String get showCalendarButtonSubtitle =>
      'Prikaže koledar prihajajočih epizod in filmov v navigacijski vrstici';

  @override
  String get calendarFullCalendar => 'Celoten koledar';

  @override
  String get calendarUpcoming => 'Prihajajoče';

  @override
  String get calendarRecentlyAired => 'Nedavno predvajano';

  @override
  String get calendarRemindMe => 'Opomni me';

  @override
  String get calendarReminderSet => 'Opomnik nastavljen';

  @override
  String get calendarReminderFailed => 'Opomnika ni bilo mogoče shraniti';

  @override
  String get calendarReadyToWatch => 'Pripravljeno za ogled';

  @override
  String get calendarComingUpThisWeek => 'Prihaja ta teden';

  @override
  String get calendarNothingUpcoming => 'Ni prihajajočih vsebin';

  @override
  String get calendarNothingRecent => 'V zadnjem času ni bilo nič predvajano';

  @override
  String get calendarEmptyDay => 'Ta dan ni nič na sporedu';

  @override
  String get calendarStartsIn => 'Začetek čez';

  @override
  String get calendarUnitDays => 'dni';

  @override
  String get calendarUnitHours => 'h';

  @override
  String get calendarUnitMinutes => 'min';

  @override
  String calendarDayAtTime(String day, String time) {
    return '$day ob $time';
  }

  @override
  String get calendarAllDay => 'Ves dan';

  @override
  String get calendarBadgeSeriesPremiere => 'Premiera serije';

  @override
  String get calendarBadgeSeasonPremiere => 'Nova sezona';

  @override
  String get calendarBadgeSeasonFinale => 'Finale';

  @override
  String get calendarBadgeMidseasonFinale => 'Finale sredi sezone';

  @override
  String get calendarBadgeSeriesFinale => 'Finale serije';

  @override
  String get calendarBadgeNew => 'NOVO';

  @override
  String get calendarStatusInLibrary => 'V knjižnici';

  @override
  String get calendarNotMonitored => 'Ni spremljano';

  @override
  String get calendarMovieDetails => 'Podrobnosti o filmu';

  @override
  String get calendarProblemAdminsOnly =>
      'Koledar je na tem strežniku omejen na skrbnike.';

  @override
  String get calendarProblemNeedsSeerr =>
      'Skrbnik se mora v aplikaciji Moonfin prijaviti v storitev Seerr, preden se lahko naloži koledar.';

  @override
  String get calendarProblemNotConfigured =>
      'Povezan ni še noben strežnik Sonarr ali Radarr.';

  @override
  String get calendarProblemFailed => 'Koledarja ni bilo mogoče naložiti.';

  @override
  String get calendarSettingsSubtitle => 'Slog, filtri in dejanja za koledar';

  @override
  String get calendarSettingsView => 'Pogled';

  @override
  String get calendarSettingsStyle => 'Slog koledarja';

  @override
  String get calendarSettingsStyleDescription =>
      'Kaj odpre gumb Koledar. Celoten mesec je v obeh primerih le en pritisk stran.';

  @override
  String get calendarSettingsStyleAgenda => 'Urnik';

  @override
  String get calendarSettingsStyleCountdown => 'Odštevanje';

  @override
  String get calendarSettingsWeekStart => 'Prvi dan v tednu';

  @override
  String get calendarSettingsWhatShows => 'Kaj se prikazuje';

  @override
  String get calendarSettingsScope => 'Prikaži';

  @override
  String get calendarSettingsScopeDescription =>
      'Možnost „Moje serije“ prikaže le serije, ki ste jih dodali med priljubljene ali začeli gledati';

  @override
  String get calendarSettingsScopeEverything => 'Vse';

  @override
  String get calendarSettingsScopeMyShows => 'Moje serije';

  @override
  String get calendarSettingsUnmonitored => 'Vključi nespremljane';

  @override
  String get calendarSettingsUnmonitoredSubtitle =>
      'Prikaže tudi epizode in filme, ki jih Sonarr in Radarr nimata nastavljenih za prenos';

  @override
  String get calendarSettingsSpecials => 'Posebne ponudbe';

  @override
  String get calendarSettingsSpecialsSubtitle =>
      'Epizode 0. sezone, kot so dodatki in praznične posebne oddaje';

  @override
  String get calendarSettingsBadges => 'Oznake za premiere in zaključke';

  @override
  String get calendarSettingsBadgesSubtitle =>
      'Označite premiere, finale in nove sezone';

  @override
  String get calendarSettingsColorBy => 'Obarvaj glede na';

  @override
  String get calendarSettingsColorByDescription =>
      'Vrsta loči epizode od filmov. Stanje prikazuje, kaj je v vaši knjižnici, kaj prihaja ali kaj manjka.';

  @override
  String get calendarSettingsColorByType => 'Vrsta';

  @override
  String get calendarSettingsImageType => 'Slika kartice';

  @override
  String get calendarSettingsImageTypeDescription =>
      'Slika v vrsticah odštevanja';

  @override
  String get calendarSettingsSpoilerSafe => 'Brez razkritij vsebine';

  @override
  String get calendarSettingsSpoilerSafeSubtitle =>
      'Skrijte naslove in sličice epizod za serije, pri katerih zaostajate';

  @override
  String get calendarSettingsActions => 'Dejanja';

  @override
  String get calendarSettingsSelectAction => 'Izbira elementa';

  @override
  String get calendarSettingsSelectActionDescription =>
      'Kaj naredi tipka OK ali dotik pri vsebini, ki je že v vaši knjižnici';

  @override
  String get calendarSettingsSelectDetails => 'Odpri podrobnosti';

  @override
  String get calendarSettingsSelectPlay => 'Predvajaj, če je v knjižnici';

  @override
  String get calendarSettingsRequestButton => 'Gumb za zahtevek';

  @override
  String get calendarSettingsRequestButtonSubtitle =>
      'Prikaži gumb za zahtevek Seerr pri manjkajočih filmih in sezonah';

  @override
  String get calendarSettingsReminders => 'Opomniki';

  @override
  String get calendarSettingsRemindersSubtitle =>
      'Prikaži gumb „Opomni me“, ki pošlje obvestilo, ko je naslov dodan v vašo knjižnico';

  @override
  String get calendarRowSeeAll => 'Kartica „Prikaži vse“';

  @override
  String get calendarRowSeeAllSubtitle =>
      'Zaključite vrstice prihajajočih vsebin s kartico, ki odpre koledar';

  @override
  String get showNextAirDate => 'Datum naslednjega predvajanja na koncu';

  @override
  String get showNextAirDateSubtitle =>
      'Ko naslednje epizode še ni v vaši knjižnici, kartica ob koncu epizode prikaže, kdaj bo na sporedu';

  @override
  String get afterHoursTitle => 'After Hours';

  @override
  String get afterHoursUnlocked => 'Odklenjeno: After Hours';

  @override
  String afterHoursPressesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Še $count pritiskov',
      few: 'Še $count pritiski',
      two: 'Še $count pritiska',
      one: 'Še $count pritisk',
    );
    return '$_temp0';
  }

  @override
  String afterHoursTapsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Še $count dotikov',
      few: 'Še $count dotiki',
      two: 'Še $count dotika',
      one: 'Še $count dotik',
    );
    return '$_temp0';
  }

  @override
  String get afterHoursPlay => 'Predvajaj';

  @override
  String get afterHoursLeaderboards => 'Lestvice';

  @override
  String get afterHoursTop3 => 'Najboljši 3';

  @override
  String afterHoursScoresFrom(String server) {
    return 'Rezultati s strežnika $server';
  }

  @override
  String get afterHoursScoresOnDevice => 'Rezultati na tej napravi';

  @override
  String get afterHoursGameOver => 'Konec igre';

  @override
  String afterHoursNewRank(int rank) {
    return 'Novo mesto #$rank na lestvici';
  }

  @override
  String get afterHoursPlayAgain => 'Igraj znova';

  @override
  String get afterHoursBackToArcade => 'Nazaj v arkado';

  @override
  String get afterHoursArcade => 'Arkada';

  @override
  String get afterHoursLandscapeNote => 'Med igranjem se zaslon obrne ležeče';

  @override
  String get afterHoursTouch => 'Dotik';

  @override
  String get afterHoursNewTag => 'NOVO';

  @override
  String get afterHoursNoScores => 'Še ni rezultatov';

  @override
  String get afterHoursPerfect => 'POPOLNO';

  @override
  String get afterHoursBoxSet => 'KOMPLET';

  @override
  String get afterHoursBufferRun => 'Medpomnilniški tek';

  @override
  String get afterHoursBufferRunGenre =>
      'Neskončni tekač z obračanjem gravitacije';

  @override
  String get afterHoursBufferRunPitch =>
      'Tekač z zaslona za nalaganje ima končno kam teči. Dvojni skok in gravitacija ga obrneta na strop.';

  @override
  String get afterHoursBufferRunRemote =>
      'OK za skok, v zraku znova za obrat. Dol zdrsne. Na stropu se Gor in Dol zamenjata.';

  @override
  String get afterHoursBufferRunTouch =>
      'Tapni za skok, v zraku pa znova za obrat. Podrsaj proti svoji strani za zdrs.';

  @override
  String get afterHoursFastForward => 'Hitro naprej';

  @override
  String get afterHoursFastForwardGenre => 'Tekač na treh stezah';

  @override
  String get afterHoursFastForwardPitch =>
      'Šprint po treh hodnikih preddverja. Preskoči nizke ovire in ne pozabi, da se vozički s pokovko ne umaknejo nikomur.';

  @override
  String get afterHoursFastForwardRemote =>
      'Gor in Dol menjata stezo. S tipko OK skočiš.';

  @override
  String get afterHoursFastForwardTouch =>
      'Podrsaj gor ali dol za menjavo pasu. Tapni za skok.';

  @override
  String get afterHoursCableCrawl => 'Kabelski plazilec';

  @override
  String get afterHoursCableCrawlGenre => 'Mrežni plazilec';

  @override
  String get afterHoursCableCrawlPitch =>
      'Vodi kabel HDMI za TV-omarico in se priklopi na signal. Vsaka črtica ga podaljša.';

  @override
  String get afterHoursCableCrawlRemote =>
      'S puščicami spreminjaš smer. Kabel se nikoli ne ustavi.';

  @override
  String get afterHoursCableCrawlTouch => 'Podrsaj za zavoj.';

  @override
  String get afterHoursCaseStack => 'Stolp ovitkov';

  @override
  String get afterHoursCaseStackGenre => 'Zlaganje z enim gumbom';

  @override
  String get afterHoursCaseStackPitch =>
      'Zgradi stolp iz ovitkov Blu-ray do višine police, kjer vsak predstavlja naslov iz tvoje knjižnice. Kar štrli čez rob, se odreže, zato jih polagaj natančno.';

  @override
  String get afterHoursCaseStackRemote => 'OK spusti škatlico.';

  @override
  String get afterHoursCaseStackTouch => 'Tapni kamor koli, da spustiš.';

  @override
  String get afterHoursPixelPurge => 'Čistka pikslov';

  @override
  String get afterHoursPixelPurgeGenre => 'Razbijalec blokov z loparjem';

  @override
  String get afterHoursPixelPurgePitch =>
      'Slabo kodiranje je sliko napolnilo s kockastimi motnjami, ki vsako sekundo zlezejo malo nižje. Odbijaj gumb za predvajanje od vrstice za previjanje in jih počisti, preden jo dosežejo.';

  @override
  String get afterHoursPixelPurgeRemote =>
      'Levo in desno premikata drsnik. Žogica se izstreli sama.';

  @override
  String get afterHoursPixelPurgeTouch => 'Povleci za premik drsnika.';

  @override
  String get afterHoursHowToPlay => 'Kako igrati';

  @override
  String get afterHoursStart => 'Začetek';

  @override
  String get afterHoursBackToGame => 'Nazaj v igro';

  @override
  String get afterHoursEnemies => 'Sovražniki';

  @override
  String get afterHoursObstacles => 'Ovire';

  @override
  String get afterHoursPowerups => 'Ojačitve';

  @override
  String get afterHoursCastShieldLine => 'Ščit, ki prestreže en udarec.';

  @override
  String get afterHoursCastPointsLine => 'Po 25 točk.';

  @override
  String get afterHoursCastLagBat => 'Netopir zamika';

  @override
  String get afterHoursCastLagBatLine =>
      'Prileti v višini glave. Zdrsi pod njim.';

  @override
  String get afterHoursCastGremlin => 'Šumni gremlin';

  @override
  String get afterHoursCastGremlinLine =>
      'Skaklja proti tebi po tleh ali stropu. Preskoči ga.';

  @override
  String get afterHoursCastCable => 'Zvitek kabla';

  @override
  String get afterHoursCastCableLine =>
      'Nizko pri tleh ali stropu. Preskoči ga.';

  @override
  String get afterHoursCastBanner => 'Pasica medpomnjenja';

  @override
  String get afterHoursCastBannerLine =>
      'Zdrsi pod tablo. Njen drog je na drugi strani stena.';

  @override
  String get afterHoursCastSkipIntro => 'Preskoči uvod';

  @override
  String get afterHoursCastSkipIntroLine =>
      'Tri sekunde zaleta, ki razbije vse na poti.';

  @override
  String get afterHoursCastPopcorn => 'Pokovka';

  @override
  String get afterHoursCastRollingReel => 'Pobegli kolut';

  @override
  String get afterHoursCastRollingReelLine =>
      'Kotali se po pasu hitreje, kot tečeš. Preskoči ga.';

  @override
  String get afterHoursCastUsher => 'Biljeter';

  @override
  String get afterHoursCastUsherLine =>
      'Hodi proti tebi in enkrat zamenja pas.';

  @override
  String get afterHoursCastVelvetRope => 'Žametna vrv';

  @override
  String get afterHoursCastVelvetRopeLine =>
      'Nizka. Preskoči jo ali zamenjaj pas.';

  @override
  String get afterHoursCastPopcornCart => 'Voziček s pokovko';

  @override
  String get afterHoursCastPopcornCartLine =>
      'Previsok za preskok. Zamenjaj pas.';

  @override
  String get afterHoursCastFrontRowPass => 'Prepustnica za prvo vrsto';

  @override
  String get afterHoursCastMagnet => 'Magnet';

  @override
  String get afterHoursCastMagnetLine =>
      'Osem sekund privlači vstopnice z vseh pasov.';

  @override
  String get afterHoursCastTicket => 'Vstopnica';

  @override
  String get afterHoursCastBug => 'Motilni hrošč';

  @override
  String get afterHoursCastBugLine => 'Naključno tava naokoli.';

  @override
  String get afterHoursCastTangle => 'Zavozlani kabel';

  @override
  String get afterHoursCastTangleLine => 'Počasi zasleduje tvoj vtič.';

  @override
  String get afterHoursCastStatic => 'Statična';

  @override
  String get afterHoursCastStaticLine =>
      'Mrtva celica. Pojavi se ob vsakem tretjem signalu.';

  @override
  String get afterHoursCastBrick => 'Napajalnik';

  @override
  String get afterHoursCastBrickLine => 'Blok 2 × 2 ob vsakem petem signalu.';

  @override
  String get afterHoursCastGhost => 'Duh';

  @override
  String get afterHoursCastGhostLine =>
      'Pet sekund prehajaš skozi vse razen roba.';

  @override
  String get afterHoursCastSnip => 'Rez';

  @override
  String get afterHoursCastSnipLine => 'Prereže kabel na pol za dodatne točke.';

  @override
  String get afterHoursCastSignal => 'Signal';

  @override
  String get afterHoursCastSignalLine => 'Točke in dva dodatna odseka.';

  @override
  String get afterHoursCastShelfCat => 'Mačka na polici';

  @override
  String get afterHoursCastShelfCatLine =>
      'Udari prihajajočo škatlico, da ta drsi hitreje.';

  @override
  String get afterHoursCastBluCase => 'Škatlica Blu-ray';

  @override
  String get afterHoursCastBluCaseLine =>
      'Naslov iz tvoje knjižnice. Štrleči rob se odreže.';

  @override
  String get afterHoursCastSteelbook => 'Kovinska škatlica';

  @override
  String get afterHoursCastSteelbookLine =>
      'Vsaka deseta škatlica. Drsi veliko hitreje.';

  @override
  String get afterHoursCastPerfect => 'Popoln spust';

  @override
  String get afterHoursCastPerfectLine =>
      'Spusti jo povsem natančno in stolp se malo razširi.';

  @override
  String get afterHoursCastBoxSet => 'Komplet diskov';

  @override
  String get afterHoursCastBoxSetLine =>
      'Trije popolni spusti zapored močno razširijo stolp.';

  @override
  String get afterHoursCastDeadPixel => 'Mrtva pika';

  @override
  String get afterHoursCastDeadPixelLine =>
      'Pade iz odstranjenih blokov. Če jo ujameš, skrči drsnik.';

  @override
  String get afterHoursCastMacroblock => 'Makroblok';

  @override
  String get afterHoursCastMacroblockLine => 'En zadetek ga odstrani.';

  @override
  String get afterHoursCastKeyframe => 'Ključni kader';

  @override
  String get afterHoursCastKeyframeLine =>
      'Prenese tri zadetke in spusti ojačitev.';

  @override
  String get afterHoursCastHdrLine => 'Osem sekund dvakrat širši drsnik.';

  @override
  String get afterHoursCastBufferNet => 'Medpomnilnik';

  @override
  String get afterHoursCastBufferNetLine =>
      'Mreža pod drsnikom, ki reši en zgrešen odbitek.';

  @override
  String get afterHoursBufferRunCardTouch =>
      'Tapni za skok, v zraku za zamenjavo strani. Podrsaj proti svoji strani za zdrs.';

  @override
  String get afterHoursPixelPurgeCardRemote =>
      'Levo in desno premikata drsnik.';

  @override
  String get remoteMediaNotificationTitle =>
      'Obvestilo o oddaljenem predvajanju';

  @override
  String get remoteMediaNotificationSubtitle =>
      'Prikaži sistemske kontrolnike za predvajanje ob gledanju na drugi napravi';

  @override
  String get remoteActivityWatching => 'Gledanje v aplikaciji Moonfin';

  @override
  String get remoteActivityListening => 'Poslušanje v aplikaciji Moonfin';

  @override
  String get clickpadSeeking => 'Dovoli previjanje s klikno ploščico';

  @override
  String get clickpadSeekingDescription =>
      'Kdaj tipki Levo in Desno ter potegi po sledilni ploščici omogočajo previjanje. Sicer prvi pritisk ali poteg prikaže kontrolnike.';

  @override
  String get clickpadSeekingControlsVisible => 'Ko so prikazani kontrolniki';

  @override
  String get clickpadSeekingPausedOnly => 'Samo med premorom';

  @override
  String get topNavbarStyle => 'Slog zgornje vrstice';

  @override
  String get topNavbarStyleClassic => 'Klasični';

  @override
  String get topNavbarStyleTabline => 'Podčrtani zavihki';

  @override
  String get topNavbarStyleAtlas => 'Atlas';

  @override
  String get topNavbarStyleClassicHint => 'Standardna vrstica';

  @override
  String get topNavbarStyleTablineHint =>
      'Besedilni zavihki s podčrtajem, brez ozadja';

  @override
  String get topNavbarStyleAtlasHint =>
      'Zavihki odprejo ploščo z bližnjicami in grafikami';

  @override
  String get sidebarStyle => 'Slog stranske vrstice';

  @override
  String get sidebarStyleClassic => 'Klasični';

  @override
  String get sidebarStyleReel => 'Kolut';

  @override
  String get sidebarStyleMosaic => 'Mozaik';

  @override
  String get sidebarStyleClassicHint => 'Standardna stranska vrstica';

  @override
  String get sidebarStyleReelHint => 'Vrteči se kolut z razdelki';

  @override
  String get sidebarStyleMosaicHint => 'Mreža ploščic z grafikami knjižnic';

  @override
  String navContinueIn(String section) {
    return 'Nadaljuj v razdelku $section';
  }

  @override
  String navFeatured(String title) {
    return 'Izpostavljeno: $title';
  }

  @override
  String get navOpenMenu => 'Odpri meni';

  @override
  String get navReelSwipeHint => 'Podrsaj za vrtenje, tapni sredino za izbiro';

  @override
  String siloSectionBecauseYouEnjoy(String genres) {
    return 'Ker vam je všeč: $genres';
  }

  @override
  String get siloSectionBecauseYouWatched => 'Ker ste gledali';

  @override
  String siloSectionBecauseYouWatchedTitle(String title) {
    return 'Ker ste gledali: $title';
  }

  @override
  String get siloSectionForYou => 'Za vas';

  @override
  String get siloSectionHiddenGems => 'Skriti biseri';

  @override
  String get siloSectionHighlyRatedInLibrary =>
      'Visoko ocenjeno v vaši knjižnici';

  @override
  String get siloSectionNextInYourSeries => 'Naslednje v vaših serijah';

  @override
  String get siloSectionPickedFromYourHistory => 'Izbrano iz vaše zgodovine';

  @override
  String get siloSectionPopularOnServer => 'Priljubljeno na tem strežniku';

  @override
  String get siloSectionProfilesLikeYouEnjoyed => 'Všeč podobnim profilom';

  @override
  String get siloSectionRandomPicks => 'Naključni izbor';

  @override
  String get siloSectionRecentlyAddedAudiobooks =>
      'Nedavno dodane zvočne knjige';

  @override
  String get siloSectionRecentlyAddedEbooks => 'Nedavno dodane e-knjige';

  @override
  String siloSectionRecentlyAddedIn(String library) {
    return 'Nedavno dodano v knjižnici $library';
  }

  @override
  String get siloSectionRecentlyAddedManga => 'Nedavno dodane mange';

  @override
  String get siloSectionRecentlyAddedMovies => 'Nedavno dodani filmi';

  @override
  String get siloSectionRecentlyAddedTv => 'Nedavno dodane serije';

  @override
  String get siloSectionRecentlyReleasedAudiobooks =>
      'Nedavno izdane zvočne knjige';

  @override
  String get siloSectionRecentlyReleasedEbooks => 'Nedavno izdane e-knjige';

  @override
  String siloSectionRecentlyReleasedEpisodesIn(String library) {
    return 'Nedavno objavljene epizode v knjižnici $library';
  }

  @override
  String siloSectionRecentlyReleasedIn(String library) {
    return 'Nedavno objavljeno v knjižnici $library';
  }

  @override
  String get siloSectionRecentlyReleasedManga => 'Nedavno izdane mange';

  @override
  String get siloSectionRecentlyReleasedMovies => 'Nedavno izdani filmi';

  @override
  String get siloSectionRecommendedForYou => 'Priporočeno za vas';

  @override
  String get siloSectionReturningShows => 'Serije, ki se vračajo';

  @override
  String get siloSectionSeasonalChristmasClassics => 'Božične klasike';

  @override
  String get siloSectionSeasonalChristmasComedies => 'Božične komedije';

  @override
  String get siloSectionSeasonalChristmasFamily => 'Družinski božič';

  @override
  String get siloSectionSeasonalChristmasFavorites =>
      'Priljubljeni božični naslovi';

  @override
  String get siloSectionSeasonalChristmasHallmark => 'Hallmarkov božič';

  @override
  String get siloSectionSeasonalChristmasRomcoms =>
      'Božične romantične komedije';

  @override
  String get siloSectionSeasonalEasterFaith => 'Velikonočne zgodbe';

  @override
  String get siloSectionSeasonalEasterFamily => 'Velikonočni filmi';

  @override
  String get siloSectionSeasonalFamilyMovieNightFavorites =>
      'Priljubljeni družinski naslovi';

  @override
  String get siloSectionSeasonalFamilyMovieNight => 'Družinski filmski večer';

  @override
  String get siloSectionSeasonalHalloweenAnimated => 'Animirana noč čarovnic';

  @override
  String get siloSectionSeasonalHalloweenFamily => 'Družinska noč čarovnic';

  @override
  String get siloSectionSeasonalHalloweenFavorites =>
      'Priljubljeno za noč čarovnic';

  @override
  String get siloSectionSeasonalHalloweenHorror => 'Grozljivke za noč čarovnic';

  @override
  String get siloSectionSeasonalHalloweenTv => 'Serije za noč čarovnic';

  @override
  String get siloSectionSeasonalNewYearFavorites => 'Novoletni filmi';

  @override
  String get siloSectionSeasonalSaturdayMorningCartoons =>
      'Sobotne jutranje risanke';

  @override
  String get siloSectionSeasonalSaturdayMorningModern =>
      'Priljubljeno ob sobotnih jutrih';

  @override
  String get siloSectionSeasonalSaturdayMorningNineties =>
      'Sobotna jutra 90. let';

  @override
  String get siloSectionSeasonalStPatricksIrishFilm => 'Irski film';

  @override
  String get siloSectionSeasonalStPatricksIrishTv => 'Irska TV';

  @override
  String get siloSectionSeasonalSummerBlockbusters => 'Poletne uspešnice';

  @override
  String get siloSectionSeasonalSummerClassicSummer => 'Klasični poletni filmi';

  @override
  String get siloSectionSeasonalSummerNostalgia => 'Poletna nostalgija';

  @override
  String get siloSectionSeasonalThanksgivingFavorites =>
      'Filmi za zahvalni dan';

  @override
  String get siloSectionSeasonalThanksgivingFeelGood =>
      'Priljubljeno za dobro voljo';

  @override
  String get siloSectionSeasonalValentinesFavorites =>
      'Priljubljeno za valentinovo';

  @override
  String get siloSectionSeasonalValentinesLoveStories =>
      'Klasične ljubezenske zgodbe';

  @override
  String get siloSectionSeasonalValentinesRomanticDramas => 'Romantične drame';

  @override
  String get siloSectionSeasonalValentinesRomcoms =>
      'Valentinove romantične komedije';

  @override
  String get siloSectionSeasonalPicks => 'Sezonski izbor';

  @override
  String siloSectionTopGenre(String genre) {
    return 'Najboljše: $genre';
  }

  @override
  String get siloSectionTopPicksToday => 'Današnji izbor';

  @override
  String get siloSectionTopRated => 'Najbolje ocenjeno';

  @override
  String get siloSectionTopRatedMovies => 'Najbolje ocenjeni filmi';

  @override
  String get siloSectionTopRatedTv => 'Najbolje ocenjene serije';

  @override
  String get siloSectionTrendingOnServer => 'V trendu na strežniku';

  @override
  String get siloSectionTrendingThisWeek => 'V trendu ta teden';

  @override
  String get recordingsScopeMine => 'Moji';

  @override
  String get recordingsScopeEveryone => 'Vsi';

  @override
  String get myRecordings => 'Moji posnetki';

  @override
  String get myRecordingsEmpty =>
      'Posnetki, ki jih načrtujete, bodo prikazani tukaj.';

  @override
  String get addToMyRecordings => 'Dodaj med moje posnetke';

  @override
  String get addedToMyRecordings => 'Dodano med moje posnetke';

  @override
  String get addSeriesToMyRecordings => 'Dodaj serijo med moje posnetke';

  @override
  String ownerRecordingOne(String name) {
    return 'To snema $name';
  }

  @override
  String ownerRecordingTwo(String first, String second) {
    return 'To snemata $first in $second';
  }

  @override
  String ownerRecordingMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'To snema $count drugih uporabnikov',
      few: 'To snemajo $count drugi uporabniki',
      two: 'To snemata $count druga uporabnika',
      one: 'To snema $count drug uporabnik',
    );
    return '$_temp0';
  }

  @override
  String ownerWaitingOne(String name) {
    return 'Na to čaka tudi $name';
  }

  @override
  String ownerWaitingTwo(String first, String second) {
    return 'Na to čakata tudi $first in $second';
  }

  @override
  String ownerWaitingMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Na to čaka tudi $count drugih uporabnikov',
      few: 'Na to čakajo tudi $count drugi uporabniki',
      two: 'Na to čakata tudi $count druga uporabnika',
      one: 'Na to čaka tudi $count drug uporabnik',
    );
    return '$_temp0';
  }

  @override
  String sharedCancelOne(String name) {
    return 'Tudi $name ima to v razdelku Moji posnetki. Preklic bo snemanje ustavil za vse.';
  }

  @override
  String sharedCancelTwo(String first, String second) {
    return 'Tudi $first in $second imata to v razdelku Moji posnetki. Preklic bo snemanje ustavil za vse.';
  }

  @override
  String sharedCancelMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'To ima v razdelku „Moji posnetki“ tudi $count drugih uporabnikov. Preklic bo snemanje ustavil za vse.',
      few:
          'To imajo v razdelku „Moji posnetki“ tudi $count drugi uporabniki. Preklic bo snemanje ustavil za vse.',
      two:
          'To imata v razdelku „Moji posnetki“ tudi $count druga uporabnika. Preklic bo snemanje ustavil za vse.',
      one:
          'To ima v razdelku „Moji posnetki“ tudi $count drug uporabnik. Preklic bo snemanje ustavil za vse.',
    );
    return '$_temp0';
  }

  @override
  String sharedDeleteOne(String name) {
    return 'Tudi $name ima to v razdelku „Moji posnetki“. Izbris bo posnetek odstranil za vse.';
  }

  @override
  String sharedDeleteTwo(String first, String second) {
    return 'Tudi $first in $second imata to v razdelku „Moji posnetki“. Izbris bo posnetek odstranil za vse.';
  }

  @override
  String sharedDeleteMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'To ima v razdelku „Moji posnetki“ tudi $count drugih uporabnikov. Izbris bo posnetek odstranil za vse.',
      few:
          'To imajo v razdelku „Moji posnetki“ tudi $count drugi uporabniki. Izbris bo posnetek odstranil za vse.',
      two:
          'To imata v razdelku „Moji posnetki“ tudi $count druga uporabnika. Izbris bo posnetek odstranil za vse.',
      one:
          'To ima v razdelku „Moji posnetki“ tudi $count drug uporabnik. Izbris bo posnetek odstranil za vse.',
    );
    return '$_temp0';
  }

  @override
  String get sharedKeep => 'obdrži';

  @override
  String get sharedCancelForEveryone => 'Prekliči za vse';

  @override
  String get sharedDeleteForEveryone => 'Izbriši za vse';

  @override
  String get sharedSeriesChange =>
      'To serijo snemajo tudi drugi uporabniki. Spremembe veljajo za vse.';

  @override
  String get sharedKeepAsIs => 'Ohrani nespremenjeno';

  @override
  String get sharedChangeForEveryone => 'Spremeni za vse';

  @override
  String get showOriginalTitle => 'Prikaži izvirni naslov';

  @override
  String get showOriginalTitleDetailsDescription =>
      'Na straneh s podrobnostmi prikažite izvirni naslov, kadar se razlikuje od lokaliziranega naslova';

  @override
  String get showOriginalTitleLibraryDescription =>
      'Pri elementih v knjižnici prikažite izvirni naslov, kadar se razlikuje od lokaliziranega naslova';

  @override
  String get originalTitleModeOff => 'Izklopljeno';

  @override
  String get originalTitleModeReplace => 'Prikaži izvirni naslov';

  @override
  String get originalTitleModeSubtitle => 'Prikaži kot podnaslov';

  @override
  String get originalTitleModeParentheses => 'Prikaži v oklepaju';

  @override
  String get readerLayoutSingle => 'Ena stran';

  @override
  String get readerLayoutTwoPage => 'Dve strani';

  @override
  String get readerLayoutVertical => 'Navpično';

  @override
  String get readerRightToLeft => 'Od desne proti levi (manga)';

  @override
  String get readerLeftToRight => 'Od leve proti desni';

  @override
  String get readerThumbnails => 'Sličice';

  @override
  String get readerHighlight => 'Poudari';

  @override
  String get readerHighlightSaved => 'Poudarek je shranjen';

  @override
  String get readerTextSelected => 'Izbrano besedilo';

  @override
  String get readerSearchInDocument => 'Išči v dokumentu';

  @override
  String get readerContents => 'Vsebina';

  @override
  String get readerHighlights => 'Poudarki';

  @override
  String get readerNoHighlights => 'Še ni poudarkov';

  @override
  String get readerSettings => 'Nastavitve branja';

  @override
  String get readerThemeOriginal => 'Izvirna';

  @override
  String get readerThemePaper => 'Papir';

  @override
  String get readerThemeQuiet => 'Umirjeno';

  @override
  String get readerThemeCalm => 'Mirno';

  @override
  String get readerThemeNight => 'Noč';

  @override
  String get readerFontSystem => 'Sistemsko';

  @override
  String get readerFontSerif => 'Serifna';

  @override
  String get readerFontSans => 'Brezserifna';

  @override
  String get readerFontMono => 'Mono';

  @override
  String get readerJustify => 'Obojestranska poravnava';

  @override
  String get readerBold => 'Krepko';

  @override
  String get readerScroll => 'Drsenje';

  @override
  String get readerInvertColors => 'Obrni barve';

  @override
  String get readerMarkRead => 'Označi kot prebrano';

  @override
  String get readerReload => 'Znova naloži';

  @override
  String get readerFontBook => 'Knjiga';

  @override
  String get readerLinkFailed => 'Te povezave ni bilo mogoče odpreti';

  @override
  String get readerFitPage => 'Prilagodi strani';

  @override
  String get readerFitWidth => 'Prilagodi širini';

  @override
  String get readerFitHeight => 'Prilagodi višini';

  @override
  String get readerZoom => 'Povečaj';

  @override
  String get readerReadNextIssue => 'Preberi naslednjo številko';

  @override
  String get readerPdfWrongPassword =>
      'S tem geslom ni mogoče odpreti te datoteke PDF';

  @override
  String get shufflePickBadge => 'POMAGAJ MI IZBRATI';

  @override
  String shufflePickProgress(int current, int total) {
    return 'Vprašanje $current od $total';
  }

  @override
  String shufflePickProgressShort(int current, int total) {
    return '$current od $total';
  }

  @override
  String get shufflePickYourAnswers => 'VAŠI ODGOVORI';

  @override
  String get shufflePickChange => 'Spremeni';

  @override
  String shufflePickQuestionCaption(int number) {
    return 'VPRAŠANJE $number';
  }

  @override
  String get shufflePickTypeTitle => 'Film ali serija?';

  @override
  String get shufflePickTypeSub =>
      'Izberite eno možnost ali prepustite naključju.';

  @override
  String get shufflePickMovie => 'Film';

  @override
  String get shufflePickShow => 'Serija';

  @override
  String get shufflePickEither => 'Oboje';

  @override
  String get shufflePickAnythingGoes => 'Vse pride v poštev';

  @override
  String get shufflePickMovieOrShow => 'Film ali serija';

  @override
  String shufflePickMovieCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString filmov',
      few: '$countString filmi',
      two: '$countString filma',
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
      other: '$countString serij',
      few: '$countString serije',
      two: '$countString seriji',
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
      other: '$countString naslovov',
      few: '$countString naslovi',
      two: '$countString naslova',
      one: '$countString naslov',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickLibraryTitle => 'Katera knjižnica?';

  @override
  String get shufflePickLibrarySubMovies =>
      'Navedene so samo knjižnice s filmi.';

  @override
  String get shufflePickLibrarySubShows =>
      'Navedene so samo knjižnice s serijami.';

  @override
  String get shufflePickLibrarySubBoth =>
      'Navedene so samo knjižnice s filmi ali serijami.';

  @override
  String get shufflePickAllLibraries => 'Vse knjižnice';

  @override
  String get shufflePickGenreTitle => 'Imate v mislih kakšen žanr?';

  @override
  String get shufflePickGenreSub => 'Izberite enega ali pustite odprto.';

  @override
  String get shufflePickAnyGenre => 'Poljuben žanr';

  @override
  String get shufflePickTimeTitle => 'Koliko časa imate?';

  @override
  String get shufflePickTimeSub => 'Izbrali bomo samo filme, ki ustrezajo.';

  @override
  String get shufflePickTimeShort => 'Do 90 minut';

  @override
  String get shufflePickTimeShortHint => 'Nekaj kratkega';

  @override
  String get shufflePickTimeNormal => 'Približno 2 uri';

  @override
  String get shufflePickTimeNormalHint => 'Običajen filmski večer';

  @override
  String get shufflePickTimeLong => 'Filmski ep';

  @override
  String get shufflePickTimeLongHint => 'Tudi daljši so dobrodošli';

  @override
  String get shufflePickDoesntMatter => 'Vseeno';

  @override
  String get shufflePickAnyLength => 'Poljubna dolžina';

  @override
  String get shufflePickSeenTitle => 'Že ogledano?';

  @override
  String get shufflePickSeenSub =>
      'Držite se novih naslovov ali se vrnite k starim priljubljenim.';

  @override
  String get shufflePickSomethingNew => 'Nekaj novega';

  @override
  String get shufflePickSomethingNewHint => 'Še neogledano';

  @override
  String get shufflePickRewatch => 'Ponovni ogled';

  @override
  String get shufflePickRewatchHint => 'Priljubljena klasika';

  @override
  String get shufflePickSeenOrNot => 'Ogledano ali ne';

  @override
  String get shufflePickProgressTitle => 'Nekaj novega ali nadaljevanje?';

  @override
  String get shufflePickProgressSub =>
      'Začnite novo serijo ali nadaljujte z že začeto.';

  @override
  String get shufflePickStartNew => 'Začni nekaj novega';

  @override
  String get shufflePickStartNewHint => 'Serije, ki jih še niste začeli';

  @override
  String get shufflePickKeepWatching => 'Nadaljuj z gledanjem';

  @override
  String get shufflePickKeepWatchingHint => 'Nadaljujte tam, kjer ste končali';

  @override
  String get shufflePickNewOrStarted => 'Novo ali začeto';

  @override
  String get shufflePickSurprise => 'Preseneti me';

  @override
  String get shufflePickPicked => 'IZBRANO ZA VAS';

  @override
  String get shufflePickClosest => 'NAJBLIŽJE UJEMANJE';

  @override
  String shufflePickRelaxed(int count, String answers) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Nič ni ustrezalo vsem odgovorom, zato ta izbor ne upošteva vaših odgovorov ($answers).',
      few:
          'Nič ni ustrezalo vsem odgovorom, zato ta izbor ne upošteva vaših odgovorov ($answers).',
      two:
          'Nič ni ustrezalo vsem odgovorom, zato ta izbor ne upošteva vaših odgovorov ($answers).',
      one:
          'Nič ni ustrezalo vsem odgovorom, zato ta izbor ne upošteva vaših odgovorov ($answers).',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickRelaxSeen => 'že ogledano';

  @override
  String get shufflePickRelaxProgress => 'novo ali začeto';

  @override
  String get shufflePickRelaxTime => 'čas';

  @override
  String get shufflePickRelaxGenre => 'žanr';

  @override
  String get shufflePickRelaxLibrary => 'knjižnica';

  @override
  String shufflePickAnd(String first, String second) {
    return '$first in $second';
  }

  @override
  String get shufflePickMoreInfo => 'Več informacij';

  @override
  String get shufflePickNotThisOne => 'Drug predlog';

  @override
  String get shufflePickShuffleAgain => 'Znova premešaj';

  @override
  String get shufflePickStartOver => 'Začni znova';

  @override
  String shufflePickCount(int current, int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: 'Izbor $current od $totalString zadetkov',
      few: 'Izbor $current od $totalString zadetkov',
      two: 'Izbor $current od $totalString zadetkov',
      one: 'Izbor $current od $totalString zadetka',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickAlsoFits => 'USTREZA TUDI';

  @override
  String get shufflePickInProgress => 'Začeto';

  @override
  String get shufflePickNothing => 'Ni naslovov za izbor';

  @override
  String get shufflePickLoadFailed => 'Nalaganje s strežnika ni uspelo.';

  @override
  String get subtitleSyncTitle => 'Sinhroniziraj z zvokom';

  @override
  String get subtitleSyncAction => 'Sinhroniziraj';

  @override
  String get subtitleSyncReset => 'Ponastavi časovno uskladitev';

  @override
  String get subtitleSyncOriginalTiming => 'Izvirna časovna uskladitev';

  @override
  String get subtitleSyncHint =>
      'Strežnik posluša zvok in ustrezno premakne podnapise. Pri dolgem videoposnetku lahko to traja nekaj minut.';

  @override
  String get subtitleSyncQueued => 'Čakanje na strežnik';

  @override
  String get subtitleSyncAnalyzing => 'Poslušanje zvočnega zapisa';

  @override
  String get subtitleSyncMatching => 'Usklajevanje podnapisov';

  @override
  String get subtitleSyncAlreadySynced => 'Podnapisi se že ujemajo z zvokom.';

  @override
  String get subtitleSyncNoMatch =>
      'Ti podnapisi se ne ujemajo z zvokom. Verjetno so namenjeni drugi izdaji.';

  @override
  String get subtitleSyncNoAudio =>
      'Strežnik ne more prebrati zvoka tega videoposnetka.';

  @override
  String get subtitleSyncUnavailable =>
      'Strežnik trenutno ne more sinhronizirati podnapisov. Poskusite znova pozneje.';

  @override
  String get subtitleSyncChanged =>
      'Podnapisi so se med sinhronizacijo spremenili. Poskusite znova.';

  @override
  String get subtitleSyncFailed => 'Podnapisov ni bilo mogoče sinhronizirati.';

  @override
  String get subtitleSyncResetDone =>
      'Izvirna časovna uskladitev je obnovljena.';

  @override
  String get subtitleSyncError =>
      'Sinhronizacija podnapisov na strežniku ni dosegljiva.';

  @override
  String get subtitleSyncForbidden =>
      'Ta račun ne more sinhronizirati podnapisov.';

  @override
  String subtitleSyncSynced(String offset) {
    return 'Sinhronizirano ($offset)';
  }

  @override
  String get subtitleSyncStillRunning =>
      'Strežnik še vedno sinhronizira. Nova časovna uskladitev se bo prikazala ob naslednjem nalaganju podnapisov.';

  @override
  String get favoriteMoviesRow => 'Priljubljeni filmi';

  @override
  String get favoriteSeriesRow => 'Priljubljene serije';

  @override
  String get favoriteEpisodesRow => 'Priljubljene epizode';

  @override
  String get favoritePeopleRow => 'Priljubljene osebe';

  @override
  String get favoriteArtistsRow => 'Priljubljeni izvajalci';

  @override
  String get favoriteMusicVideosRow => 'Priljubljeni videospoti';

  @override
  String get favoriteAlbumsRow => 'Priljubljeni albumi';

  @override
  String get favoriteSongsRow => 'Priljubljene pesmi';

  @override
  String get imdbListsTitle => 'Seznami IMDb';

  @override
  String get imdbListsSubtitle => 'Razvrstite vrstice lestvic IMDb.';

  @override
  String get tmdbListsTitle => 'Seznami TMDB';

  @override
  String get tmdbListsSubtitle => 'Razvrstite vrstice lestvic TMDB.';

  @override
  String get tmdbListsNeedsKey =>
      'Za uporabo te funkcije mora biti v nastavitvah vtičnika Moonbase nastavljen ključ API za TMDB.';

  @override
  String get seerrRowsTitle => 'Vrstice Seerr';

  @override
  String get seerrRowsSubtitle => 'Nastavite vrstice za odkrivanje Seerr.';

  @override
  String get customRowsTitle => 'Vrstice po meri';

  @override
  String get customRowsSubtitle =>
      'NAPREDNO: Nastavite prilagojene vrstice na domačem zaslonu iz različnih virov.';

  @override
  String get mediaTypeBadgesTitle => 'Značke vrste medija';

  @override
  String get mediaTypeBadgesSubtitle =>
      'Prikaže oznake FILM / SERIJA na karticah zunanjih vrstic na domačem zaslonu';

  @override
  String get refreshCustomRowsTitle => 'Osveži prilagojene vrstice';

  @override
  String get refreshCustomRowsSubtitle =>
      'Vsili popolno posodobitev predpomnilnikov prilagojenih vrstic.';

  @override
  String get refreshCustomRowsProgressTitle =>
      'Osveževanje prilagojenih vrstic';

  @override
  String get refreshCustomRowsProgressBody =>
      'Osveževanje prilagojenih vrstic in posodabljanje predpomnilnikov ...';

  @override
  String get refreshCustomRowsDone => 'Prilagojene vrstice so osvežene.';

  @override
  String refreshCustomRowsFailed(String detail) {
    return 'Osveževanje prilagojenih vrstic ni uspelo: $detail';
  }

  @override
  String get rewatchRowTitle => 'Ponovni ogled';

  @override
  String get displayRewatchRow => 'Prikaži vrstico za ponovni ogled';

  @override
  String get displayRewatchRowSubtitle =>
      'Prikaže vrstico Ponovni ogled v razdelkih strani Domov.';

  @override
  String get rewatchSortDescription =>
      'Izberite način razvrščanja dokončanih vsebin';

  @override
  String get rewatchSortRecentlyWatched => 'Nedavno ogledano';

  @override
  String get rewatchSortRandom => 'Naključno';

  @override
  String get rewatchIncludeMovies => 'Vključi filme';

  @override
  String get rewatchIncludeMoviesSubtitle =>
      'Prikaže ogledane filme v vrstici za ponovni ogled';

  @override
  String get rewatchIncludeShows => 'Vključi serije';

  @override
  String get rewatchIncludeShowsSubtitle =>
      'Prikaže ogledane serije v vrstici za ponovni ogled';

  @override
  String get rewatchIncludeCollections => 'Vključi zbirke';

  @override
  String get rewatchIncludeCollectionsSubtitle =>
      'Prikaže ogledane zbirke v vrstici za ponovni ogled';

  @override
  String get homeRowKindCollections => 'Vrstica z zbirkami';

  @override
  String homeRowKindCollectionsFrom(String server) {
    return 'Vrstica z zbirkami s strežnika $server';
  }

  @override
  String get homeRowKindGenres => 'Vrstica z žanri';

  @override
  String get homeRowKindPlaylists => 'Vrstica s seznami predvajanja';

  @override
  String get homeRowKindAudio => 'Vrstica z zvočnimi vsebinami';

  @override
  String get stillWatchingPromptDescription =>
      'Poziv za nadaljevanje gledanja po X zaporednih epizodah.';

  @override
  String get audioRedetectTitle => 'Znova zaznaj in uporabi priporočeno';

  @override
  String get audioRedetectSubtitle =>
      'Znova zažene zaznavanje zvoka in ponastavi na priporočene nastavitve.';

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
