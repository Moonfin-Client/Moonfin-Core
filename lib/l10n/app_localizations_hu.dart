// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hungarian (`hu`).
class AppLocalizationsHu extends AppLocalizations {
  AppLocalizationsHu([String locale = 'hu']) : super(locale);

  @override
  String get appTitle => 'Moonfin';

  @override
  String get animeMarkerFiller => 'Filler';

  @override
  String get animeMarkerMixed => 'Vegyes';

  @override
  String get animeMarkerAnimeCanon => 'Anime kánon';

  @override
  String get animeMarkerMangaCanon => 'Manga kánon';

  @override
  String get animeMarkerSubbed => 'Feliratos';

  @override
  String get animeMarkerDubbed => 'Szinkronos';

  @override
  String get animeMarkerSubbedAndDubbed => 'Feliratos/Szinkronos';

  @override
  String get animeMarkerSubbedShort => 'Felirat';

  @override
  String get animeMarkerDubbedShort => 'Szinkron';

  @override
  String get animeMarkerSubbedAndDubbedShort => 'Felirat/Szinkron';

  @override
  String get animeMarkerPending => 'Függő';

  @override
  String get animeMarkerRecap => 'Összefoglaló';

  @override
  String get interfaceLanguage => 'Felület nyelve';

  @override
  String get systemLanguageDefault => 'Alapértelmezett';

  @override
  String get signIn => 'Bejelentkezés';

  @override
  String get signingIn => 'Bejelentkezés...';

  @override
  String get empty => 'Üres';

  @override
  String connectingToServer(String serverName) {
    return 'Csatlakozás folyamatban: $serverName';
  }

  @override
  String get quickConnect => 'Quick Connect';

  @override
  String get password => 'Jelszó';

  @override
  String get username => 'Felhasználónév';

  @override
  String get email => 'E-mail';

  @override
  String get quickConnectInstruction =>
      'Írd be ezt a kódot a szervered webes irányítópultján:';

  @override
  String get quickConnectScanHint =>
      'Vagy olvasd be egy olyan telefonnal, amely be van jelentkezve a szerveredre';

  @override
  String get quickConnectTapOrScanHint =>
      'Koppints ide a jóváhagyáshoz a böngészőben, vagy olvasd be egy másik eszközzel';

  @override
  String get timesUpTitle => 'Lejárt az idő';

  @override
  String get timesUpMessage => 'Ez a fiók jelenleg nem elérhető.';

  @override
  String timesUpMessageNamed(String name) {
    return '$name fiókja jelenleg nem elérhető.';
  }

  @override
  String timesUpBackIn(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Újra elérhető $minutes perc múlva',
      one: 'Újra elérhető 1 perc múlva',
    );
    return '$_temp0';
  }

  @override
  String timesUpResumesToday(String time) {
    return 'Ma újra használhatod ekkor: $time.';
  }

  @override
  String timesUpResumesTomorrow(String time) {
    return 'Holnap újra használhatod ekkor: $time.';
  }

  @override
  String timesUpResumesOn(String day, String time) {
    return 'Újra használhatod ekkor: $day, $time.';
  }

  @override
  String get waitingForAuthorization => 'Várakozás az engedélyezésre...';

  @override
  String get back => 'Vissza';

  @override
  String get serverUnavailable => 'A szerver nem elérhető';

  @override
  String get loginFailed => 'Nem sikerült bejelentkezni';

  @override
  String get loginForbidden =>
      'Ezzel a fiókkal jelenleg nem lehet bejelentkezni. Lehet, hogy az engedélyezett időszakon kívül van, zárolva lett vagy le van tiltva. Próbáld újra később, vagy fordulj a rendszergazdához.';

  @override
  String quickConnectUnavailable(String detail) {
    return 'QuickConnect nem érhető el: $detail';
  }

  @override
  String quickConnectUnavailableWithStatus(String status, String detail) {
    return 'QuickConnect nem érhető el ($status): $detail';
  }

  @override
  String get whosWatching => 'Ki nézi?';

  @override
  String get signedInOnThisDevice => 'Bejelentkezve ezen az eszközön';

  @override
  String get pinRequired => 'PIN szükséges';

  @override
  String get passwordRequired => 'Jelszó szükséges';

  @override
  String continueAsUser(String name) {
    return 'Folytatás: $name';
  }

  @override
  String switchToUser(String name) {
    return 'Váltás: $name';
  }

  @override
  String signedInAsOnServer(String user, String server) {
    return 'Bejelentkezve: $user ($server)';
  }

  @override
  String get accountActive => 'Aktív';

  @override
  String get profilePictureChange => 'Kép cseréje';

  @override
  String get profilePictureRemove => 'Kép eltávolítása';

  @override
  String get profilePictureEditHint => 'Profilkép cseréje';

  @override
  String profilePictureUnsupported(String server) {
    return 'Ez a kép nem használható profilképként ezen a szerveren: $server';
  }

  @override
  String get profilePictureFailed => 'Nem sikerült frissíteni a profilképet';

  @override
  String get avatarPickerTitle => 'Avatár kiválasztása';

  @override
  String get avatarPickerSubtitle => 'Ez lesz a profilképed ezen a szerveren.';

  @override
  String get avatarPickerPeople => 'Személyek';

  @override
  String get avatarPickerAnimals => 'Állatok';

  @override
  String get avatarPickerUse => 'Avatár használata';

  @override
  String get avatarPickerUpdated => 'Profilkép frissítve';

  @override
  String get avatarPickerUploadPhoto => 'Fotó feltöltése';

  @override
  String get avatarPickerNow => 'Most';

  @override
  String get avatarPickerNew => 'Új';

  @override
  String get avatarPickerYourPicture => 'Jelenlegi képed';

  @override
  String get avatarPickerKeepCurrent => 'Jelenlegi kép megtartása';

  @override
  String get addUser => 'Felhasználó hozzáadása';

  @override
  String get selectServer => 'Szerver kiválasztása';

  @override
  String appVersionFooter(String version) {
    return 'Moonfin verzió $version';
  }

  @override
  String get savedServers => 'Mentett szerverek';

  @override
  String get discoveredServers => 'Felfedezett szerverek';

  @override
  String get noneFound => 'Egyik sem található';

  @override
  String get unableToConnectToServer => 'Nem lehet csatlakozni a szerverhez';

  @override
  String get addServer => 'Szerver hozzáadása';

  @override
  String get embyConnect => 'Emby Connect';

  @override
  String get removeServer => 'Szerver eltávolítása';

  @override
  String removeServerConfirmation(String serverName) {
    return 'Eltávolítod a(z) „$serverName” szervert a szervereid közül?';
  }

  @override
  String get cancel => 'Mégse';

  @override
  String get remove => 'Eltávolítás';

  @override
  String get connectToServer => 'Csatlakozás a szerverhez';

  @override
  String get serverAddress => 'Szerver címe';

  @override
  String get serverAddressHint => 'https://te-szervered.pelda.com';

  @override
  String get connect => 'Csatlakozás';

  @override
  String get secureStorageUnavailable => 'Biztonságos tárhely nem érhető el';

  @override
  String get secureStorageUnavailableMessage =>
      'A Moonfin nem tudott hozzáférni a rendszer kulcstartójához. A bejelentkezés folytatódhat, de előfordulhat, hogy a biztonságos tokentároló nem érhető el, amíg a kulcstartót fel nem oldják.';

  @override
  String get ok => 'OK';

  @override
  String get settingsAppearanceTheme => 'Alkalmazástéma';

  @override
  String get detailScreenStyle => 'Részletképernyő stílusa';

  @override
  String get detailScreenStyleSubtitle =>
      'A Klasszikus az eredeti, középre igazított Moonfin elrendezés. A Modern egy reszponzív, moziszerű elrendezés. A Kiemelt egy tartalomközpontú elrendezés felugró tartalomkártyákkal. Az Újszerű egy teljesképernyős elrendezés, egymás alá rendezett szekciókkal. A Minimalista csak a borítóképet, lejátszási gombot és epizódlistát tartalmaz.';

  @override
  String detailScreenStyleTreeDescription(String themeName) {
    return 'Zenéhez, könyvekhez és lejátszási listákhoz használatos, amíg a téma elrendezése aktív ($themeName)';
  }

  @override
  String get detailScreenStyleMoonfin => 'Klasszikus';

  @override
  String get detailScreenStyleModern => 'Modern';

  @override
  String get detailScreenStyleSpotlight => 'Kiemelt';

  @override
  String get spotlightMoreActions => 'További lehetőségek';

  @override
  String get spotlightCastCrewStudios => 'Szereplők, stáb és stúdiók';

  @override
  String get spotlightChaptersExtras => 'Fejezetek és további tartalmak';

  @override
  String get spotlightFileDetails => 'Fájl részletek';

  @override
  String get spotlightSimilarRecommendations => 'Hasonló és javaslatok';

  @override
  String get spotlightSeasonsEpisodes => 'Évadok és epizódok';

  @override
  String get spotlightMoreEpisodes => 'További epizódok';

  @override
  String get spotlightFilmography => 'Filmográfia';

  @override
  String get spotlightCollectionsCard => 'Gyűjtemények';

  @override
  String get spotlightPlaylistOrder => 'Lejátszási lista sorrend';

  @override
  String get spotlightMoviesAndShows => 'Filmek & Sorozatok';

  @override
  String get spotlightSimilarSeerr => 'Hasonló (Seerr)';

  @override
  String get spotlightRecommendationsSeerr => 'Ajánlások (Seerr)';

  @override
  String spotlightPeopleCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count személy',
      one: '1 személy',
    );
    return '$_temp0';
  }

  @override
  String spotlightFactsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tény',
      one: '1 tény',
    );
    return '$_temp0';
  }

  @override
  String spotlightTagsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count címke',
      one: '1 címke',
    );
    return '$_temp0';
  }

  @override
  String spotlightStudiosCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count stúdió',
      one: '1 stúdió',
    );
    return '$_temp0';
  }

  @override
  String spotlightChaptersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fejezet',
      one: '1 fejezet',
    );
    return '$_temp0';
  }

  @override
  String spotlightExtrasCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kiegészítő',
      one: '1 kiegészítő',
    );
    return '$_temp0';
  }

  @override
  String spotlightSeasonsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count évad',
      one: '1 évad',
    );
    return '$_temp0';
  }

  @override
  String spotlightEpisodesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count epizód',
      one: '1 epizód',
    );
    return '$_temp0';
  }

  @override
  String spotlightMoviesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count film',
      one: '1 film',
    );
    return '$_temp0';
  }

  @override
  String spotlightShowsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sorozat',
      one: '1 sorozat',
    );
    return '$_temp0';
  }

  @override
  String spotlightTracksCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sáv',
      one: '1 sáv',
    );
    return '$_temp0';
  }

  @override
  String spotlightItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elem',
      one: '1 elem',
    );
    return '$_temp0';
  }

  @override
  String spotlightAlbumsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count album',
      one: '1 album',
    );
    return '$_temp0';
  }

  @override
  String spotlightCollectionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gyűjtemény',
      one: '1 gyűjtemény',
    );
    return '$_temp0';
  }

  @override
  String spotlightTitlesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cím',
      one: '1 cím',
    );
    return '$_temp0';
  }

  @override
  String get detailScreenStyleNouveau => 'Újszerű';

  @override
  String get detailScreenStyleMinimalist => 'Minimalista';

  @override
  String get detailScreenStyleStage => 'Színpad';

  @override
  String get detailScreenStylePremiere => 'Bemutató';

  @override
  String get detailScreenStyleQuickLook => 'Gyorsnézet';

  @override
  String get detailScreenStyleFrost => 'Frost';

  @override
  String get detailScreenStyleMarquee => 'Marquee';

  @override
  String get quickLookOpenFullPage => 'Teljes oldal megnyitása';

  @override
  String get quickLookBackToClose => 'Vissza a bezáráshoz';

  @override
  String quickLookSeasonPlayed(int played, int total) {
    return '$played / $total';
  }

  @override
  String get expandedTabs => 'Kibontott lapok';

  @override
  String get expandedTabsSubtitle =>
      'Lapok tartalmának automatikus megjelenítése a lapok böngészése közben. Kapcsold ki az egyes lapok kézi megnyitásához és bezárásához.';

  @override
  String get showTechnicalDetails => 'Technikai részletek megjelenítése';

  @override
  String get showTechnicalDetailsSubtitle =>
      'Kodek-, felbontás- és stream-információk megjelenítése a banner-összefoglalóban';

  @override
  String get detailShowFullDate => 'Teljes dátum megjelenítése';

  @override
  String get detailShowFullDateSubtitle =>
      'A részletoldalakon a teljes megjelenési vagy adási dátum megjelenítése az évszám helyett';

  @override
  String get recommendationSystem => 'Ajánlórendszer';

  @override
  String get recommendationSystemSubtitle =>
      'Használd a Moonfin helyi könyvtárhoz készült ajánlóalgoritmusát, a Jellyfin ajánlóalgoritmusát vagy a TMDb online hasonlósági mutatóit. Megjegyzés: Az online ajánlásokhoz Seerr-integráció szükséges.';

  @override
  String get recommendationSystemMoonfin => 'Moonfin ajánlásai';

  @override
  String get recommendationSystemJellyfin => 'Szerver ajánlások';

  @override
  String get recommendationSystemTmdb => 'TMDb hasonlóság';

  @override
  String get recommendationSystemHybrid => 'Hibrid';

  @override
  String get recommendationsApplyParentalRatingCap =>
      'Értékelési limit alkalmazása a Javaslatokra';

  @override
  String get recommendationsApplyParentalRatingCapSubtitle =>
      'Korlátozd a „Moonfin ajánlásai” javaslatait a célmédia szülői korhatár-besorolása alapján';

  @override
  String get interfaceStyle => 'Felület stílusa';

  @override
  String get interfaceStyleSubtitle =>
      'Az automatikus igazodik az eszközödhöz. Válaszd az Apple vagy a Material stílust a kinézet rögzítéséhez.';

  @override
  String get appIcon => 'Alkalmazásikon';

  @override
  String get appIconClassic => 'Klasszikus';

  @override
  String get appIconDeepSea => 'Mélytenger';

  @override
  String get appIconPearl => 'Gyöngy';

  @override
  String get appIconAurora => 'Sarki fény';

  @override
  String get appIconDusk => 'Alkony';

  @override
  String get appIconEmber => 'Parázs';

  @override
  String get appIconLagoon => 'Lagúna';

  @override
  String get appIconGilded => 'Aranyozott';

  @override
  String get appIconNeon => 'Neon';

  @override
  String get appIconGraphite => 'Grafit';

  @override
  String get appIconBlossom => 'Virágzás';

  @override
  String get appIconStarlight => 'Csillagfény';

  @override
  String get appIconAndroidCloses =>
      'A Moonfin bezárul az ikonváltáshoz. Nyisd meg újra az új ikonról.';

  @override
  String get interfaceStyleAutomatic => 'Automatikus';

  @override
  String get interfaceStyleApple => 'Apple';

  @override
  String get interfaceStyleMaterial => 'Material';

  @override
  String get interfaceLayout => 'Felület elrendezése';

  @override
  String get interfaceLayoutSubtitle =>
      'Írd felül az észlelt elrendezést, ha az eszközt a rendszer hibásan ismeri fel. A módosítások érvénybe lépéséhez indítsd újra a Moonfint.';

  @override
  String get interfaceLayoutAutomatic => 'Automatikus';

  @override
  String get interfaceLayoutTv => 'TV';

  @override
  String get interfaceLayoutDesktop => 'Asztali';

  @override
  String get interfaceLayoutPhone => 'Mobil';

  @override
  String get glassQuality => 'Üveghatás minősége';

  @override
  String get oledMode => 'OLED mód';

  @override
  String get oledModeSubtitle =>
      'Mélyebb feketék és élénkebb vizuális megjelenés. OLED kijelzőkhöz ideális.';

  @override
  String get oledModeSubtle => 'Visszafogott';

  @override
  String get oledModeVivid => 'Élénk';

  @override
  String get glassQualitySubtitle =>
      'Az Automatikus opció kiválasztja a legjobb üveghatást ehhez az eszközhöz. A Teljes opció valódi elmosódást kényszerít ki, a Csökkentett pedig egy könnyű üveget használ, amivel GPU-teljesítményt takaríthatsz meg.';

  @override
  String get glassQualityAuto => 'Automatikus';

  @override
  String get glassQualityFull => 'Teljes';

  @override
  String get glassQualityReduced => 'Csökkentett';

  @override
  String get performanceMode => 'Teljesítmény';

  @override
  String get performanceModeSubtitle =>
      'Az Automatikus mód az eszköz memóriájához igazítja a működést. Kevés memória esetén kevesebb képet tart betöltve, az előzeteseket pedig állóképként jeleníti meg. A beállítás a következő indításkor lép teljesen érvénybe.';

  @override
  String get performanceModeAuto => 'Automatikus';

  @override
  String get performanceModeStandard => 'Normál';

  @override
  String get performanceModeReduced => 'Csökkentett';

  @override
  String get rendererMode => 'Megjelenítő';

  @override
  String get rendererModeSubtitle =>
      'Az automatikus beállítás az Impellert használja azokon az eszközökön, amelyeken megfelelően működnek a grafikák, mindenhol máshol pedig a Skiát. Ha az animációk vagy videók nem megfelelően jelennek meg, válaszd a Skiát. A módosítás a következő indításkor lép érvénybe.';

  @override
  String get rendererModeAuto => 'Auto';

  @override
  String get rendererModeSkia => 'Skia';

  @override
  String get trailerPreviewHeldBack =>
      'Kikapcsolva, mert ezen az eszközön a Csökkentett teljesítmény van beállítva';

  @override
  String get settingsAppearanceThemeSubtitle =>
      'Alkalmazz egy teljesen egyedi témát, és válts az Apple vagy a Material által ihletett felhasználói felületre.';

  @override
  String get customThemeTitle => 'Egyedi téma';

  @override
  String get customThemeSubtitle =>
      'Az egyedi témák módosítják a Moonfin vizuális elemeit. Válassz egyet a stílusodhoz illő lehetőségek közül.';

  @override
  String get keyboardStyle => 'Billentyűzet stílusa';

  @override
  String get keyboardStyleDescription =>
      'A Rendszer a TV saját billentyűzetét használja. A Klasszikus az eredeti Moonfin-billentyűzet. Az Üveg egy mattüveg hatású panel nagyobb gombokkal. A Dokkolt a képernyő alját tölti ki, és a gombok felett mutatja, amit beírsz.';

  @override
  String get keyboardStyleNative => 'Rendszer';

  @override
  String get keyboardStyleClassic => 'Klasszikus';

  @override
  String get keyboardStyleGlass => 'Üveg';

  @override
  String get keyboardStyleDocked => 'Rögzített';

  @override
  String get keyboardSpace => 'szóköz';

  @override
  String get keyboardHoldForAccents => 'tartsd nyomva az ékezetekhez';

  @override
  String get keyboardClose => 'bezárás';

  @override
  String get controller => 'Kontroller';

  @override
  String get gamepadNavigation => 'Kontrolleres navigáció';

  @override
  String get gamepadNavigationDescription =>
      'Engedélyezi, hogy a csatlakoztatott kontrollerrel mozgasd a kijelölést és kiválaszd az elemeket';

  @override
  String get themeMoonfin => 'Moonfin';

  @override
  String get themeMoonfinSubtitle =>
      'Az eredeti, letisztult Moonfin alapértelmezés.';

  @override
  String get themeNeonPulse => 'Neon Pulse';

  @override
  String get themeNeonPulseSubtitle =>
      'Synthwave stílus bíbor fénnyel, ciánkék szöveggel és erősebb króm kontraszttal';

  @override
  String get themeGlass => 'Üveg';

  @override
  String get themeGlassSubtitle =>
      'Folyékony üveg stílus színátmenetes háttérrel, jeges felülettel és Apple-kék kiemelő színnel';

  @override
  String get theme8BitHero => '8-bites hős';

  @override
  String get theme8BitHeroSubtitle =>
      'Retró pixel-art stílus egyedi színpalettával, szögletes szegélyekkel, éles vetett árnyékokkal és pixel betűtípussal';

  @override
  String get embyConnectSignInSubtitle =>
      'Jelentkezz be az Emby Connect fiókoddal';

  @override
  String get emailOrUsername => 'E-mail-cím vagy felhasználónév';

  @override
  String get selectAServer => 'Válassz ki egy szervert';

  @override
  String get tryAgain => 'Próbáld újra';

  @override
  String get noLinkedServers =>
      'Nincsenek szerverek társítva ehhez az Emby Connect fiókhoz';

  @override
  String get invalidEmbyConnectCredentials =>
      'Érvénytelen Emby Connect hitelesítési adatok';

  @override
  String get invalidEmbyConnectLogin =>
      'Érvénytelen Emby Connect felhasználónév vagy jelszó';

  @override
  String get embyConnectExchangeNotSupported =>
      'A szerver nem támogatja az Emby Connect cserét';

  @override
  String get embyConnectNetworkError =>
      'Hálózati hiba az Emby Connecttel vagy a kiválasztott szerverrel való kapcsolatfelvétel során';

  @override
  String get signInWithPlex => 'Bejelentkezés Plex-fiókkal';

  @override
  String get plexLinkInstructions =>
      'Nyisd meg a plex.tv/link címet bármilyen eszközön, és add meg ezt a kódot';

  @override
  String get plexOpenLink => 'plex.tv/link megnyitása';

  @override
  String get plexWaitingForApproval => 'Várakozás a kód jóváhagyására...';

  @override
  String get plexSignInWithPassword => 'Bejelentkezés jelszóval';

  @override
  String get plexVerificationCode => 'Ellenőrző kód';

  @override
  String get plexNoServers => 'Nem találhatók Plex-szerverek ezen a fiókon';

  @override
  String get loadingLinkedServers => 'Összekapcsolt szerverek betöltése...';

  @override
  String get connectingToServerEllipsis => 'Csatlakozás a szerverhez...';

  @override
  String get noReachableAddress => 'Nincs megadva elérhető cím';

  @override
  String get invalidServerExchangeResponse =>
      'Érvénytelen válasz a szervercsere-végponttól';

  @override
  String unableToConnectTo(String target) {
    return 'Nem sikerült csatlakozni a következőhöz: $target';
  }

  @override
  String get exitApp => 'Kilépsz a Moonfinből?';

  @override
  String get exitAppConfirmation => 'Biztosan ki szeretnél lépni?';

  @override
  String get exit => 'Kilépés';

  @override
  String get gameMenu => 'Menü';

  @override
  String get gamePaused => 'Szüneteltetve';

  @override
  String get gameSaveState => 'Állás mentése';

  @override
  String get games => 'Játékok';

  @override
  String get gameLoadState => 'Állás betöltése';

  @override
  String get gameFastForward => 'Gyorstekerés';

  @override
  String get gameOrientation => 'Játék tájolás';

  @override
  String get gameOrientationSubtitle => 'Képernyőtájolás játék közben';

  @override
  String get landscape => 'Fekvő';

  @override
  String get portrait => 'Álló';

  @override
  String get gameEmulatorSettings => 'Emulátor-beállítások';

  @override
  String get gameNoCoreOptions =>
      'Ez a mag nem rendelkezik módosítható beállításokkal.';

  @override
  String get gameHoldToOpenMenu => 'Tartsd lenyomva a menü megnyitásához';

  @override
  String get gameKeepPlaying => 'Játék folytatása';

  @override
  String get gameSaveAndExit => 'Mentés és kilépés';

  @override
  String get gameExitGame => 'Kilépés a játékból';

  @override
  String get gameSavingBeforeExit => 'Mentés…';

  @override
  String get gameSaveFailedStillPlaying =>
      'Mentés nem sikerült. Játék folytatása.';

  @override
  String get gamePlaybackUnsupported =>
      'A játékok lejátszása még nem támogatott ezen az eszközön.';

  @override
  String get noHomeRowsLoaded => 'Nem sikerült betölteni a kezdősorokat';

  @override
  String get noHomeRowsHint =>
      'Próbáld meg frissíteni vagy csökkenteni az aktív kezdőképernyő-szakaszokat.';

  @override
  String get retryHomeRows => 'Kezdősorok újrapróbálása';

  @override
  String get guide => 'Műsorújság';

  @override
  String get recordings => 'Felvételek';

  @override
  String get schedule => 'Ütemezés';

  @override
  String get series => 'Sorozat';

  @override
  String get noItemsFound => 'Nem találhatók elemek';

  @override
  String get home => 'Kezdőlap';

  @override
  String get browseAll => 'Összes böngészése';

  @override
  String get genres => 'Műfajok';

  @override
  String get collectionPlaceholder => 'Itt jelennek meg a gyűjtemény elemei';

  @override
  String get browseByLetter => 'Böngészés betű szerint';

  @override
  String get alphabeticalBrowsePlaceholder =>
      'Itt jelenik meg az ábécé szerinti böngészés';

  @override
  String get suggestions => 'Javaslatok';

  @override
  String get suggestionsPlaceholder => 'A javasolt elemek itt jelennek meg';

  @override
  String get failedToLoadLibraries => 'Nem sikerült betölteni a könyvtárakat';

  @override
  String get noLibrariesFound => 'Nem található könyvtár';

  @override
  String get library => 'Könyvtár';

  @override
  String get displaySettings => 'Megjelenítési beállítások';

  @override
  String get allGenres => 'Minden műfaj';

  @override
  String get noGenresFound => 'Nem található műfaj';

  @override
  String failedToLoadFolderError(String error) {
    return 'Nem sikerült betölteni a mappát: $error';
  }

  @override
  String get thisFolderIsEmpty => 'Ez a mappa üres';

  @override
  String itemCountLabel(int count) {
    return '$count elem';
  }

  @override
  String get failedToLoadFavorites => 'Nem sikerült betölteni a kedvenceket';

  @override
  String get retry => 'Próbáld újra';

  @override
  String get noFavoritesYet => 'Még nincs kedvenc';

  @override
  String get favorites => 'Kedvencek';

  @override
  String totalCountItems(int count) {
    return '$count elem';
  }

  @override
  String get continuing => 'Folyamatban';

  @override
  String get ended => 'Véget ért';

  @override
  String get seriesStatusUnreleased => 'Még nem jelent meg';

  @override
  String get sortAndFilter => 'Rendezés és szűrés';

  @override
  String get type => 'Típus';

  @override
  String get sortBy => 'Rendezés';

  @override
  String get display => 'Megjelenítés';

  @override
  String get imageType => 'Kép típusa';

  @override
  String get posterSize => 'Poszter mérete';

  @override
  String get small => 'Kicsi';

  @override
  String get medium => 'Közepes';

  @override
  String get large => 'Nagy';

  @override
  String get extraLarge => 'Extra nagy';

  @override
  String get uiScaleGrandparents => 'Óriási';

  @override
  String get uiScaleGreatGrandparents => 'Gigantikus';

  @override
  String get scrollDirection => 'Görgetés iránya';

  @override
  String get scrollDirectionVertical => 'Függőleges';

  @override
  String get scrollDirectionHorizontal => 'Vízszintes';

  @override
  String libraryGenresTitle(String name) {
    return '$name — műfajok';
  }

  @override
  String get views => 'Nézetek';

  @override
  String get albums => 'Albumok';

  @override
  String get albumArtists => 'Album előadói';

  @override
  String get artists => 'Előadók';

  @override
  String get bookmarks => 'Könyvjelzők';

  @override
  String get noSavedBookmarks =>
      'Ehhez a címhez még nincsenek mentett könyvjelzők.';

  @override
  String get openBook => 'Könyv megnyitása';

  @override
  String get chapter => 'Fejezet';

  @override
  String get page => 'Oldal';

  @override
  String get bookmark => 'Könyvjelző';

  @override
  String get justNow => 'Éppen most';

  @override
  String minutesAgo(int count) {
    return '$count perce';
  }

  @override
  String hoursAgo(int count) {
    return '$count órája';
  }

  @override
  String daysAgo(int count) {
    return '$count napja';
  }

  @override
  String get discoverySubjects => 'Felfedezési témakörök';

  @override
  String get apply => 'Alkalmaz';

  @override
  String get openLink => 'Hivatkozás megnyitása';

  @override
  String get scanWithYourPhone => 'Olvasd be a telefonoddal';

  @override
  String get audiobookGenres => 'Hangoskönyv műfajok';

  @override
  String get scrollLeft => 'Görgess balra';

  @override
  String get scrollRight => 'Görgess jobbra';

  @override
  String get scrollToTop => 'Görgetés a tetejére';

  @override
  String get couldNotLoadGenre =>
      'Jelenleg nem sikerült betölteni ezt a műfajt.';

  @override
  String get continueReading => 'Olvasás folytatása';

  @override
  String get savedHighlights => 'Mentett kiemelések';

  @override
  String get continueListening => 'Hallgatás folytatása';

  @override
  String get listen => 'Hallgatás';

  @override
  String get resume => 'Folytatás';

  @override
  String get failedToLoadLibrary => 'Nem sikerült betölteni a könyvtárat';

  @override
  String get popularNow => 'Most népszerű';

  @override
  String get savedForLater => 'Későbbre mentve';

  @override
  String get topListens => 'Legtöbbet hallgatott';

  @override
  String get unreadDiscoveries => 'Olvasatlan felfedezések';

  @override
  String get pickUpAgain => 'Vedd fel újra';

  @override
  String get bookHighlightsDescription =>
      'Könyveid kiemelésekkel, kedvencekkel vagy olvasási folyamattal.';

  @override
  String get handPickedFromLibrary => 'Kézzel válogatott a könyvtáradból.';

  @override
  String get handPickedFromListeningQueue =>
      'Kézzel válogatott a hallgatási sorodból.';

  @override
  String get booksWithHighlights =>
      'Könyvek kiemelésekkel, kedvencekkel vagy olvasási folyamattal.';

  @override
  String get jumpBackNarration =>
      'Ugorj vissza a narrációba anélkül, hogy keresgélnéd a helyed.';

  @override
  String get unreadBooksReady =>
      'Olvasatlan könyvek készen állnak a következő csendes órára.';

  @override
  String get quickAccessFavorites =>
      'Gyors hozzáférés a könyvekhez, amelyekhez folyamatosan visszatérsz.';

  @override
  String get searchAudiobooks => 'Hangoskönyvek keresése';

  @override
  String get searchYourLibrary => 'Keresés a könyvtáradban';

  @override
  String get pickUpStory => 'Folytasd a történetet ott, ahol abbahagytad';

  @override
  String get savedPlacesChapters =>
      'Mentett helyeid és befejezetlen fejezeteid';

  @override
  String authorsCount(int count) {
    return '$count szerző';
  }

  @override
  String genresCount(int count) {
    return '$count műfaj';
  }

  @override
  String percentCompleted(int percent) {
    return '$percent% kész';
  }

  @override
  String get readyWhenYouAre => 'Készen áll, ha te is.';

  @override
  String get details => 'Részletek';

  @override
  String get listeningRoom => 'Hallgatószoba';

  @override
  String get bookmarksAndProgress => 'Könyvjelzők és folyamat';

  @override
  String titlesArrangedForBrowsing(int count) {
    return '$count cím olvasás-központú böngészésre rendezve.';
  }

  @override
  String get titles => 'Címek';

  @override
  String get allTitles => 'Minden cím';

  @override
  String get authors => 'Szerzők';

  @override
  String get browseByAuthor => 'Böngészés szerző szerint';

  @override
  String get browseByGenre => 'Böngészés műfaj szerint';

  @override
  String get discover => 'Felfedezés';

  @override
  String get noBookmarkedItems =>
      'Még nincsenek könyvjelzővel ellátott tételek';

  @override
  String get nothingMatchesSection =>
      'Ebben a szakaszban még nem szerepel semmi. Próbálj ki egy másik lapot, vagy térj vissza, miután befejeződött a könyvtár szinkronizálása.';

  @override
  String get audiobooks => 'Hangoskönyvek';

  @override
  String noLabelFound(String label) {
    return 'Nem található $label';
  }

  @override
  String get folder => 'Mappa';

  @override
  String get filters => 'Szűrők';

  @override
  String get readingStatus => 'Olvasási állapot';

  @override
  String get playedStatus => 'Lejátszott állapot';

  @override
  String get readStatus => 'Olvasott';

  @override
  String get watched => 'Megtekintett';

  @override
  String get unread => 'Olvasatlan';

  @override
  String get unwatched => 'Nézetlen';

  @override
  String get seriesStatus => 'Sorozat állapota';

  @override
  String get allLibraries => 'Minden könyvtár';

  @override
  String get books => 'Könyvek';

  @override
  String get latestBooks => 'Legújabb könyvek';

  @override
  String get latestAudiobooks => 'Legújabb hangoskönyvek';

  @override
  String get latestComics => 'Legutóbbi Képregények';

  @override
  String get comics => 'Képregények';

  @override
  String bookSeriesItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count könyv',
      one: '1 könyv',
    );
    return '$_temp0';
  }

  @override
  String get bookFormatBook => 'Könyv';

  @override
  String get bookFormatAudiobook => 'Hangoskönyv';

  @override
  String get bookFormatComic => 'Képregény';

  @override
  String get noBooksFound => 'Nem található könyv ehhez a szerzőhöz.';

  @override
  String get noBooksFoundDescription =>
      'Ebben a könyvtárban még nincs könyv, hangoskönyv vagy képregény.';

  @override
  String bookPercentRead(int percent) {
    return '$percent% elolvasva';
  }

  @override
  String bookTimeLeft(String time) {
    return '$time van hátra';
  }

  @override
  String get bookHeroRead => 'Olvasás';

  @override
  String get bookHeroListen => 'Hallgatás';

  @override
  String get author => 'Szerző';

  @override
  String get unknownAuthor => 'Ismeretlen szerző';

  @override
  String get uncategorized => 'Nincs kategorizálva';

  @override
  String get overview => 'Áttekintés';

  @override
  String get noLibrivoxDescription =>
      'Ehhez a műhöz még nincs leírás a LibriVoxtól.';

  @override
  String get readers => 'Felolvasók';

  @override
  String get openLinks => 'Hivatkozások megnyitása';

  @override
  String get librivoxPage => 'LibriVox oldal';

  @override
  String get internetArchive => 'Internet Archive';

  @override
  String get rssFeed => 'RSS-csatorna';

  @override
  String get downloadZip => 'ZIP letöltése';

  @override
  String sectionCountLabel(int count) {
    return '$count szakasz';
  }

  @override
  String firstPublished(int year) {
    return 'Első megjelenés: $year';
  }

  @override
  String get noOpenLibraryOverview =>
      'Ehhez a címhez még nem áll rendelkezésre áttekintés az Open Library-től.';

  @override
  String get subjects => 'Témakörök';

  @override
  String get all => 'Minden';

  @override
  String booksCount(int count) {
    return '$count könyv';
  }

  @override
  String get couldNotLoadSubject => 'Ez a téma jelenleg nem tölthető be.';

  @override
  String get audiobookDetails => 'Hangoskönyv részletei';

  @override
  String authorsCountTitle(int count) {
    return '$count szerző';
  }

  @override
  String audiobookCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hangoskönyv',
      one: '1 hangoskönyv',
    );
    return '$_temp0';
  }

  @override
  String get trackList => 'Dallista';

  @override
  String get itemListPlaceholder => 'Itt fog megjelenni a tétellista';

  @override
  String get failedToLoad => 'Nem sikerült betölteni';

  @override
  String get delete => 'Törlés';

  @override
  String get save => 'Mentés';

  @override
  String get moreLikeThis => 'Még több ilyen';

  @override
  String get castAndCrew => 'Szereplők és stáb';

  @override
  String get collection => 'Gyűjtemény';

  @override
  String get episodes => 'Epizódok';

  @override
  String get nextUp => 'Következő';

  @override
  String get seasons => 'Évadok';

  @override
  String get chapters => 'Fejezetek';

  @override
  String get features => 'Különlegességek';

  @override
  String get movies => 'Filmek';

  @override
  String get musicVideos => 'Zenei videók';

  @override
  String get other => 'Egyéb';

  @override
  String get discography => 'Diszkográfia';

  @override
  String get similarArtists => 'Hasonló előadók';

  @override
  String get tableOfContents => 'Tartalomjegyzék';

  @override
  String get tracklist => 'Dallista';

  @override
  String discNumber(int number) {
    return '$number. lemez';
  }

  @override
  String get biography => 'Életrajz';

  @override
  String get authorDetails => 'Szerző adatai';

  @override
  String get noOverviewAvailable =>
      'Erről a címről még nem áll rendelkezésre áttekintés.';

  @override
  String get noBiographyAvailable => 'A szerző életrajza nem érhető el.';

  @override
  String get unableToLoadAuthorDetails =>
      'Jelenleg nem lehet betölteni a szerző adatait.';

  @override
  String published(int year) {
    return 'Megjelent: $year';
  }

  @override
  String get publicationDateUnknown => 'A megjelenés dátuma ismeretlen';

  @override
  String seasonCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count évad',
      one: '1 évad',
    );
    return '$_temp0';
  }

  @override
  String endsAt(String time) {
    return 'Befejezés: $time';
  }

  @override
  String get items => 'Elemek';

  @override
  String get extras => 'Extrák';

  @override
  String get additionalParts => 'További részek';

  @override
  String get behindTheScenes => 'Kulisszák mögött';

  @override
  String get deletedScenes => 'Kivágott jelenetek';

  @override
  String get featurettes => 'Kisfilmek';

  @override
  String get interviews => 'Interjúk';

  @override
  String get scenes => 'Jelenetek';

  @override
  String get shorts => 'Rövidfilmek';

  @override
  String get trailers => 'Előzetesek';

  @override
  String timeRemaining(String time) {
    return '$time van hátra';
  }

  @override
  String endsIn(String time) {
    return 'Befejezés $time múlva';
  }

  @override
  String get view => 'Megtekintés';

  @override
  String get resumeReading => 'Olvasás folytatása';

  @override
  String get read => 'Olvasás';

  @override
  String resumeFrom(String position) {
    return 'Folytatás innen: $position';
  }

  @override
  String get play => 'Lejátszás';

  @override
  String get startOver => 'Kezdés elölről';

  @override
  String get restart => 'Újraindítás';

  @override
  String get readOffline => 'Offline olvasás';

  @override
  String get playOffline => 'Lejátszás offline';

  @override
  String get audio => 'Hangsáv';

  @override
  String get subtitles => 'Feliratok';

  @override
  String get version => 'Változat';

  @override
  String get cast => 'Átküldés';

  @override
  String get castMembers => 'Szereplők';

  @override
  String get trailer => 'Előzetes';

  @override
  String get finished => 'Befejezve';

  @override
  String get favorited => 'Kedvenc';

  @override
  String get favorite => 'Kedvenc';

  @override
  String get playlist => 'Lejátszási listához adás';

  @override
  String get downloaded => 'Letöltve';

  @override
  String get finalizingDownload => 'Befejezés…';

  @override
  String get queuedDownload => 'Várólistán';

  @override
  String queuedMoreCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Még $count várakozik',
      one: 'Még 1 várakozik',
    );
    return '$_temp0';
  }

  @override
  String get downloadAll => 'Az összes letöltése';

  @override
  String get download => 'Letöltés';

  @override
  String get deleteDownloaded => 'Letöltöttek törlése';

  @override
  String get goToSeries => 'Ugrás a sorozathoz';

  @override
  String get goToAlbum => 'Ugrás az albumhoz';

  @override
  String get goToArtist => 'Ugrás az előadóhoz';

  @override
  String get goToAlbumOrArtist => 'Ugrás az albumhoz vagy előadóhoz';

  @override
  String get editMetadata => 'Metaadatok szerkesztése';

  @override
  String get less => 'Kevesebb';

  @override
  String get more => 'Több';

  @override
  String get deleteItem => 'Elem törlése';

  @override
  String get deletePlaylist => 'Lejátszási lista törlése';

  @override
  String get deletePlaylistMessage =>
      'Törlöd ezt a lejátszási listát a szerverről?';

  @override
  String get deleteItemMessage => 'Törlöd ezt az elemet a szerverről?';

  @override
  String get failedToDeletePlaylist =>
      'Nem sikerült törölni a lejátszási listát';

  @override
  String get failedToDeleteItem => 'Nem sikerült törölni az elemet';

  @override
  String failedToDeleteItemWithError(String error) {
    return 'A törlés sikertelen volt a következő hiba miatt: $error';
  }

  @override
  String get renamePlaylist => 'Lejátszási lista átnevezése';

  @override
  String get playlistName => 'Lejátszási lista neve';

  @override
  String get deleteDownloadedAlbum => 'Letöltött album törlése';

  @override
  String deleteDownloadedTracksMessage(String title) {
    return 'Törlöd a(z) „$title” letöltött számait?';
  }

  @override
  String get downloadedTracksDeleted => 'A letöltött számok törölve';

  @override
  String get downloadedTracksDeleteFailed =>
      'Néhány letöltött zeneszámot nem sikerült törölni';

  @override
  String get noTracksLoaded => 'Nincsenek betöltve számok';

  @override
  String noItemsLoaded(String itemLabel) {
    return 'Nincs betöltött $itemLabel';
  }

  @override
  String downloadingTitle(String title, int count) {
    return '$title letöltése ($count elem)...';
  }

  @override
  String deleteConfirmMessage(String name) {
    return 'Biztosan törlöd a(z) „$name” elemet a szerverről? Ez a művelet nem vonható vissza.';
  }

  @override
  String get itemDeleted => 'Elem törölve';

  @override
  String get noPlayableTrailerFound => 'Nem található lejátszható előzetes.';

  @override
  String unsupportedBookFormat(String extension) {
    return 'Nem támogatott könyvformátum: .$extension';
  }

  @override
  String get audioTrack => 'Hangsáv';

  @override
  String get noOtherAudioTracks => 'Nincs más hangsáv';

  @override
  String get subtitleTrack => 'Feliratsáv';

  @override
  String get none => 'Nincs';

  @override
  String get downloadSubtitlesLabel => 'Feliratok letöltése...';

  @override
  String get searchOpenSubtitlesPlugin =>
      'Keresés az OpenSubtitles beépülő modul használatával';

  @override
  String get downloadSubtitles => 'Feliratok letöltése';

  @override
  String get searchingSubtitles => 'Feliratok keresése…';

  @override
  String get fetchingSubtitles => 'Feliratok keresése';

  @override
  String get downloadingSubtitle => 'Felirat letöltése…';

  @override
  String get selectedSubtitleInvalid => 'A kiválasztott felirat érvénytelen.';

  @override
  String subtitleDownloadedSelected(String name) {
    return 'Felirat letöltve és kiválasztva: $name';
  }

  @override
  String get subtitleDownloadedPending =>
      'Felirat letöltve. A megjelenése eltarthat egy kis ideig, amíg a Jellyfin frissíti az elemet.';

  @override
  String noRemoteSubtitlesFound(String language) {
    return 'Nem találhatók távoli feliratok a(z) $language nyelvhez.';
  }

  @override
  String get selectVersion => 'Verzió kiválasztása';

  @override
  String versionNumber(int number) {
    return 'Verzió: $number';
  }

  @override
  String get downloadAllQuality => 'Az összes letöltése — minőség';

  @override
  String get downloadQuality => 'Letöltés minősége';

  @override
  String get downloadQualityHigh => 'Magas';

  @override
  String get downloadQualityMedium => 'Közepes';

  @override
  String get downloadQualityLow => 'Alacsony';

  @override
  String get downloadQualityMobile => 'Mobil';

  @override
  String get originalFileNoReencoding => 'Eredeti fájl, nincs újrakódolás';

  @override
  String get originalFilesNoReencoding => 'Eredeti fájlok, nincs újrakódolás';

  @override
  String get noEpisodesLoaded => 'Nincsenek betöltve epizódok';

  @override
  String get downloadScopeTitle => 'Letöltés tartalma';

  @override
  String get downloadAllEpisodes => 'Minden epizód';

  @override
  String get downloadUnwatchedEpisodes => 'Összes megtekintetlen epizód';

  @override
  String get downloadAllMovies => 'Minden film';

  @override
  String get downloadUnwatchedMovies => 'Összes megtekintetlen film';

  @override
  String get downloadAllItems => 'Összes elem';

  @override
  String get downloadUnwatchedItems => 'Összes megtekintetlen elem';

  @override
  String get downloadScopeLoading => 'Elemek betöltése...';

  @override
  String get downloadScopeLoadFailed =>
      'Nem sikerült betölteni a letöltésre váró elemeket';

  @override
  String downloadEstimateTotal(String size) {
    return 'Összesen ~$size';
  }

  @override
  String downloadBytesOfTotal(String received, String total) {
    return '$received / $total';
  }

  @override
  String downloadSpeed(String speed) {
    return '$speed/s';
  }

  @override
  String downloadSizeTotal(String size) {
    return 'Összesen $size';
  }

  @override
  String downloadEstimateUnknownCount(int count) {
    return '$count ismeretlen';
  }

  @override
  String downloadingItem(String name, String quality) {
    return '$name letöltése ($quality)...';
  }

  @override
  String get deleteDownloadedFiles => 'Letöltött fájlok törlése';

  @override
  String deleteLocalFilesMessage(String typeLabel) {
    return 'Törlöd a(z) $typeLabel helyben tárolt fájljait?\n\nEzzel tárhelyet szabadítasz fel. Később újra letöltheted.';
  }

  @override
  String get downloadedFilesDeleted => 'A letöltött fájlok törölve';

  @override
  String get failedToDeleteFiles => 'Nem sikerült törölni a fájlokat';

  @override
  String get deleteFiles => 'Fájlok törlése';

  @override
  String get director => 'RENDEZŐ';

  @override
  String get starring => 'Főszerepben';

  @override
  String get directors => 'RENDEZŐK';

  @override
  String get writer => 'ÍRÓ';

  @override
  String get writers => 'ÍRÓK';

  @override
  String get episodeDirector => 'Epizódrendező';

  @override
  String episodeDirectorWithRole(String role) {
    return '$role (epizódrendező)';
  }

  @override
  String get episodeWriter => 'Epizódíró';

  @override
  String episodeWriterWithRole(String role) {
    return '$role (epizódíró)';
  }

  @override
  String get guestStar => 'Vendégszereplő';

  @override
  String guestStarWithRole(String role) {
    return '$role (vendégszereplő)';
  }

  @override
  String get studio => 'STÚDIÓ';

  @override
  String studioMoreCount(int count) {
    return '+$count további';
  }

  @override
  String totalEpisodes(int count) {
    return '$count epizód';
  }

  @override
  String episodeProgress(int watched, int total) {
    return '$watched / $total';
  }

  @override
  String episodeLabel(int number) {
    return '$number. epizód';
  }

  @override
  String chapterNumber(int number) {
    return '$number. fejezet';
  }

  @override
  String trackCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count zeneszám',
      one: '1 zeneszám',
    );
    return '$_temp0';
  }

  @override
  String chapterCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fejezet',
      one: '1 fejezet',
    );
    return '$_temp0';
  }

  @override
  String born(String date) {
    return 'Született: $date';
  }

  @override
  String died(String date) {
    return 'Elhunyt: $date';
  }

  @override
  String age(int age) {
    return 'Életkor: $age';
  }

  @override
  String get showLess => 'Mutass kevesebbet';

  @override
  String get readMore => 'Olvass tovább';

  @override
  String get shuffle => 'Keverés';

  @override
  String get shuffleAll => 'Összes keverése';

  @override
  String get shuffleAllMusic => 'Összes zene keverése';

  @override
  String get carSignInPrompt => 'Jelentkezz be a Moonfinbe a telefonodon';

  @override
  String get carServerUnreachable => 'A szervered nem érhető el';

  @override
  String get carListenNow => 'Hallgatás most';

  @override
  String get carRecentlyPlayed => 'Nemrég lejátszott';

  @override
  String get carInstantMix => 'Azonnali mix';

  @override
  String downloadsCount(int count) {
    return '$count letöltés';
  }

  @override
  String get perfectMatch => 'Tökéletes párosítás';

  @override
  String get aiTranslated => 'MI által fordított';

  @override
  String get machineTranslated => 'Gépi fordítás';

  @override
  String get hearingImpaired => 'Hallássérülteknek';

  @override
  String framerateFps(String rate) {
    return 'Képkockasebesség $rate';
  }

  @override
  String get mono => 'Monó';

  @override
  String get stereo => 'Sztereó';

  @override
  String remoteSubtitlePermissionError(String action) {
    return 'A távoli felirat $action műveletéhez a felhasználónak Jellyfin feliratkezelési jogosultságra van szüksége.';
  }

  @override
  String remoteSubtitleNotFoundError(String action) {
    return 'Ez az elem nem található a szerveren a távoli felirat $action műveletéhez.';
  }

  @override
  String remoteSubtitleDetailError(String action, String detail) {
    return 'Nem sikerült a távoli felirat $action művelete: $detail';
  }

  @override
  String remoteSubtitleHttpError(String action, int status) {
    return 'Nem sikerült a távoli felirat $action művelete (HTTP $status).';
  }

  @override
  String remoteSubtitleGenericError(String action) {
    return 'Nem sikerült a távoli feliratok $action.';
  }

  @override
  String deleteSeriesFiles(String name) {
    return 'a(z) „$name” összes letöltött epizódja';
  }

  @override
  String get deleteSeasonFiles => 'az összes letöltött epizód ebben az évadban';

  @override
  String get stillWatching => 'Még mindig nézed?';

  @override
  String get unableToLoadTrailerStream =>
      'Nem sikerült betölteni az előzetes adatfolyamot.';

  @override
  String get trailerTimedOut =>
      'Az előzetes betöltése közben időtúllépés történt.';

  @override
  String get playbackFailedForTrailer =>
      'Ennek az előzetesnek a lejátszása nem sikerült.';

  @override
  String photoCountOf(int current, int total) {
    return '$current / $total';
  }

  @override
  String get castingUnavailableOffline =>
      'Az átküldés nem érhető el offline lejátszás közben.';

  @override
  String castActionFailed(String label, String error) {
    return 'Nem sikerült a(z) $label művelet: $error';
  }

  @override
  String failedToSetCastVolume(String error) {
    return 'Nem sikerült beállítani az átküldés hangerejét: $error';
  }

  @override
  String castControlsTitle(String label) {
    return '$label vezérlése';
  }

  @override
  String get deviceVolume => 'Eszköz hangereje';

  @override
  String get unavailable => 'Nem elérhető';

  @override
  String get pause => 'Szünet';

  @override
  String get syncPosition => 'Szinkronizálási pozíció';

  @override
  String stopCast(String label) {
    return '$label leállítása';
  }

  @override
  String get playerQueue => 'Lejátszási sor';

  @override
  String get playerPreviousQueueItem => 'Előző elem a lejátszási sorban';

  @override
  String get playerNextQueueItem => 'Következő elem a lejátszási sorban';

  @override
  String get queueIsEmpty => 'A sor üres';

  @override
  String trackNumber(int number) {
    return '$number. szám';
  }

  @override
  String get remotePlayback => 'Távoli lejátszás';

  @override
  String get castingToGoogleCast => 'Átküldés ide: Google Cast';

  @override
  String get castingViaAirPlay => 'Átküldés a következőn keresztül: AirPlay';

  @override
  String get castingViaDlna => 'Átküldés a következőn keresztül: DLNA';

  @override
  String secondsCount(int seconds) {
    return '$seconds másodperc';
  }

  @override
  String get longPressToUnlock => 'Tartsd nyomva hosszan a feloldáshoz';

  @override
  String get off => 'Ki';

  @override
  String streamTypeFallback(String streamType, int number) {
    return '$streamType $number';
  }

  @override
  String get auto => 'Automatikus';

  @override
  String bitrateValueMbps(int mbps) {
    return '$mbps Mbps';
  }

  @override
  String bitrateValueKbps(int kbps) {
    return '$kbps kbps';
  }

  @override
  String get audioDelay => 'Hangkésleltetés';

  @override
  String delayMinusMs(int value) {
    return '-${value}ms';
  }

  @override
  String delayPlusMs(int value) {
    return '+${value}ms';
  }

  @override
  String get subtitleDelay => 'Feliratkésleltetés';

  @override
  String get reset => 'Visszaállítás';

  @override
  String get unknown => 'Ismeretlen';

  @override
  String get unknownSize => 'Ismeretlen méret';

  @override
  String get unknownCodec => 'Ismeretlen kodek';

  @override
  String get playbackInformation => 'Lejátszási információk';

  @override
  String get showMpvStats => 'mpv statisztikák mutatása (Shift+I)';

  @override
  String get hideMpvStats => 'mpv statisztikák elrejtése (Shift+I)';

  @override
  String get showPlaybackStats => 'Lejátszási statisztikák megjelenítése';

  @override
  String get hidePlaybackStats => 'Lejátszási statisztikák elrejtése';

  @override
  String get playbackStatsNetworkActivity => 'Hálózati forgalom';

  @override
  String get playbackStatsBufferHealth => 'Puffer állapota';

  @override
  String get playbackStatsBufferMemory => 'Puffermemória';

  @override
  String get playbackStatsRebuffers => 'Újrapufferelések';

  @override
  String get keyboardShortcutsTitle => 'Gyorsbillentyűk';

  @override
  String get keyboardShortcutsSubtitle =>
      'Gyorsbillentyű az alkalmazáshoz, videólejátszóhoz és olvasóhoz';

  @override
  String get keyboardShortcutsPlayerHint =>
      'A ? vagy F1 gomb lenyomásával megtekinteheted a listát a lejátszó elhagyása nélkül.';

  @override
  String get keyboardShortcutsSectionApp => 'Mindenhol';

  @override
  String get keyboardShortcutsSectionAppScope => 'Bármely oldalon';

  @override
  String get keyboardShortcutsSectionPlayer => 'Videólejátszó';

  @override
  String get keyboardShortcutsSectionPlayerScope =>
      'Amikor egy videó megtekintés alatt áll vagy szüneteltetett';

  @override
  String get keyboardShortcutsSectionReader => 'Könyv és képregény olvasó';

  @override
  String get keyboardShortcutsSectionReaderScope =>
      'Amikor olvasol egy könyvet vagy képregényt';

  @override
  String get keyNameArrowKeys => 'Nyilak';

  @override
  String get keyNameSpace => 'Szóköz';

  @override
  String get keyNameEnter => 'Enter';

  @override
  String get keyNameEsc => 'Esc';

  @override
  String get keyNameBackspace => 'Backspace';

  @override
  String get keyNameDelete => 'Törlés';

  @override
  String get keyNamePageUp => 'Page Up';

  @override
  String get keyNamePageDown => 'Page Down';

  @override
  String get keyNameHome => 'Home';

  @override
  String get keyNameEnd => 'End';

  @override
  String get keyNameShift => 'Shift';

  @override
  String get keyNameCtrl => 'Ctrl';

  @override
  String get keyNameAlt => 'Alt';

  @override
  String get keyNameScrollWheel => 'Görgetés';

  @override
  String get shortcutMoveFocus => 'Elemek közötti mozgás';

  @override
  String get shortcutActivate => 'Kiválasztott elem megnyitása';

  @override
  String get shortcutGoBack => 'Visszalépés';

  @override
  String get shortcutToggleFullscreen => 'Teljesképernyő be- vagy kikapcsolása';

  @override
  String get shortcutQuit => 'Kilépés a Moonfinből';

  @override
  String get shortcutPlayPause => 'Lejátszás vagy szüneteltetés';

  @override
  String get shortcutShowControlsOrPlayPause =>
      'Irányítópanel megjelenítése vagy lejátszás/szüneteltetés ha már látható';

  @override
  String get shortcutSeekBack =>
      'Visszaugrás (hosszan nyomva nagyobb ugrásokkal)';

  @override
  String get shortcutSeekForward =>
      'Előreugrás (hosszan nyomva nagyobb ugrásokkal)';

  @override
  String get shortcutVolumeUp => 'Hangerő fel';

  @override
  String get shortcutVolumeDown => 'Hangerő le';

  @override
  String get shortcutMute => 'Némítás vagy némítás megszüntetése';

  @override
  String get shortcutToggleSubtitles => 'Feliratok be- vagy kikapcsolása';

  @override
  String get shortcutSlower => 'Lelassítás';

  @override
  String get shortcutFaster => 'Felgyorsítás';

  @override
  String get shortcutPlaybackInfo => 'Lejátszási információ megjelenítése';

  @override
  String get shortcutMpvStats => 'mpv statisztikák be- vagy kikapcsolása';

  @override
  String get shortcutRecropBlackBars => 'Fekete sávok eltüntetése';

  @override
  String get shortcutLeaveFullscreenOrStop =>
      'Teljesképernyő kikapcsolása vagy megállítás, ha teljesképernyős mód aktív';

  @override
  String get shortcutHideControls => 'Vezérlők elrejtése';

  @override
  String get shortcutStopPlayback => 'Lejátszás megállítása';

  @override
  String get shortcutNextItem => 'Következő elem';

  @override
  String get shortcutPreviousItem => 'Előző elem';

  @override
  String get shortcutSkipSegment =>
      'Bevezető vagy stáblista átugrása, ha elérhető';

  @override
  String get shortcutShowShortcuts => 'Mutasd ezt a listát';

  @override
  String get shortcutNextPage => 'Következő oldal';

  @override
  String get shortcutPreviousPage => 'Előző oldal';

  @override
  String get shortcutScrollPage => 'Oldal görgetése (ebookok esetén)';

  @override
  String get shortcutFirstPage => 'Első oldal vagy fejezet kezdete';

  @override
  String get shortcutLastPage => 'Utolsó oldal vagy fejezet vége';

  @override
  String get shortcutZoom => 'Be- vagy kizoomolás (képregények esetén)';

  @override
  String get shortcutResetZoom => 'Zoom visszaállítása (képregények esetén)';

  @override
  String get playback => 'Lejátszás';

  @override
  String get playMethod => 'Lejátszás módja';

  @override
  String get directPlay => 'Közvetlen lejátszás';

  @override
  String get directStream => 'Közvetlen adatfolyam';

  @override
  String get transcoding => 'Átkódolás';

  @override
  String get transcodeReasons => 'Átkódolási okok';

  @override
  String get player => 'Lejátszó';

  @override
  String get container => 'Konténer';

  @override
  String get bitrate => 'Bitráta';

  @override
  String get video => 'Videó';

  @override
  String get resolution => 'Felbontás';

  @override
  String get hdr => 'HDR';

  @override
  String get videoRenderer => 'Videómegjelenítő';

  @override
  String get videoRendererDescription =>
      'A natív ablak biztosítja a legfolyamatosabb mozgásmegjelenítést, és a HDR-tartalmat módosítás nélkül továbbítja a kijelzőre. Ha problémát tapasztalsz a videólejátszás során, próbálj ki egy másik beállítást.';

  @override
  String get videoRendererNativeWindow => 'Natív ablak (ajánlott)';

  @override
  String get videoRendererNativeHdrOnly =>
      'Natív ablak csak a HDR tartalmaknál';

  @override
  String get videoRendererInApp => 'Alkalmazásbeli (hagyományos)';

  @override
  String get track => 'Sáv';

  @override
  String get channels => 'Csatornák';

  @override
  String get format => 'Formátum';

  @override
  String get external => 'Külső';

  @override
  String get embedded => 'Beágyazott';

  @override
  String castSessionError(String protocol) {
    return '$protocol munkamenet-hiba';
  }

  @override
  String failedToLoadBookDetails(String error) {
    return 'Nem sikerült betölteni a könyv részleteit: $error';
  }

  @override
  String get epubUnavailableOnPlatform =>
      'Az alkalmazáson belüli EPUB-megjelenítés még nem érhető el ezen a platformon.';

  @override
  String get bookReadingUnavailableTitle =>
      'A könyvek nem olvashatók Apple TV-n';

  @override
  String get bookReadingUnavailableMessage =>
      'Az olvasáshoz nyisd meg a Moonfin alkalmazásban telefonon, táblagépen vagy számítógépen. A hangoskönyvek itt továbbra is lejátszhatók.';

  @override
  String formatCannotRenderInApp(String extension) {
    return 'Ez a formátum (.$extension) még nem jeleníthető meg az alkalmazáson belül.';
  }

  @override
  String get embeddedRenderingUnavailable =>
      'A beágyazott dokumentum-megjelenítés nem érhető el ezen a platformon.';

  @override
  String get couldNotOpenExternalViewer =>
      'Nem sikerült megnyitni a külső megjelenítőt.';

  @override
  String failedToOpenInAppReader(String error) {
    return 'Nem sikerült megnyitni az alkalmazáson belüli olvasót: $error';
  }

  @override
  String bookmarkAlreadySaved(String label) {
    return 'Már van mentett könyvjelző a következő helyen: $label.';
  }

  @override
  String bookmarkAdded(String label) {
    return 'Könyvjelző hozzáadva: $label';
  }

  @override
  String get noBookmarksYet =>
      'Még nincsenek könyvjelzők.\nÉrintsd meg a könyvjelző ikont olvasás közben a pozíció mentéséhez.';

  @override
  String get noTableOfContentsAvailable => 'Nincs elérhető tartalomjegyzék';

  @override
  String pageLabel(int number) {
    return '$number. oldal';
  }

  @override
  String get position => 'Pozíció';

  @override
  String get bookReader => 'Könyvolvasó';

  @override
  String formatExtension(String extension) {
    return 'Formátum: .$extension';
  }

  @override
  String percentRead(String percent) {
    return '$percent% elolvasva';
  }

  @override
  String get updating => 'Frissítés...';

  @override
  String get markUnread => 'Megjelölés olvasatlanként';

  @override
  String get markAsRead => 'Megjelölés olvasottként';

  @override
  String get reloadReader => 'Olvasó újratöltése';

  @override
  String get noPagesFound => 'Nem található oldal.';

  @override
  String get failedToDecodePageImage =>
      'Nem sikerült dekódolni az oldal képét.';

  @override
  String resetZoom(String zoom) {
    return 'Nagyítás alaphelyzetbe (${zoom}x)';
  }

  @override
  String get singlePage => 'Egyoldalas';

  @override
  String get twoPageSpread => 'Kétoldalas terítés';

  @override
  String get addBookmark => 'Könyvjelző hozzáadása';

  @override
  String get bookmarksEllipsis => 'Könyvjelzők...';

  @override
  String get markedAsRead => 'Olvasottként megjelölve';

  @override
  String get markedAsUnread => 'Olvasatlanként megjelölve';

  @override
  String failedToUpdateReadState(String error) {
    return 'Nem sikerült frissíteni az olvasási állapotot: $error';
  }

  @override
  String get themeSystem => 'Téma: Rendszer';

  @override
  String get themeLight => 'Téma: Világos';

  @override
  String get themeDark => 'Téma: Sötét';

  @override
  String get themeSepia => 'Téma: Szépia';

  @override
  String get invertColorsFixedLayout =>
      'Színek megfordítása (rögzített elrendezés)';

  @override
  String get invertColorsPdf => 'Színek megfordítása (PDF)';

  @override
  String get preparingInAppReader =>
      'Alkalmazáson belüli olvasó előkészítése...';

  @override
  String get pdfDataNotAvailable => 'PDF-adatok nem állnak rendelkezésre.';

  @override
  String get readerFallbackModeActive => 'Az olvasó tartalék üzemmódja aktív';

  @override
  String platformCannotHostDocumentEngine(String extension) {
    return 'Ez a platform nem tudja futtatni a beágyazott dokumentum-megjelenítőt a(z) $extension fájlokhoz.';
  }

  @override
  String get reloadReaderPlatformHint =>
      'Használd az Olvasó újratöltése opciót, miután támogatott célplatformra váltottál (Android, iOS, macOS).';

  @override
  String get openExternally => 'Megnyitás külső alkalmazással';

  @override
  String get noEpubChaptersFound => 'Nem található EPUB-fejezet.';

  @override
  String get readerNotReady => 'Az olvasó nem áll készen.';

  @override
  String get seriesRecordings => 'Sorozatfelvételek';

  @override
  String get now => 'Most';

  @override
  String get sports => 'Sport';

  @override
  String get news => 'Hírek';

  @override
  String get kids => 'Gyerekek';

  @override
  String get premiere => 'Bemutató';

  @override
  String get guideRepeatBadge => 'Ismétlés';

  @override
  String get guideTimeline => 'Műsorújság idővonala';

  @override
  String failedToLoadGuide(String error) {
    return 'Nem sikerült betölteni a műsorújságot: $error';
  }

  @override
  String get noChannelsFound => 'Nem található csatorna';

  @override
  String get noProgramData => 'Nincs műsoradat';

  @override
  String get liveBadge => 'ÉLŐ';

  @override
  String get liveTvJumpToLive => 'Ugrás az Élőhöz';

  @override
  String guideNextProgram(String time, String title) {
    return 'Következő: $time  $title';
  }

  @override
  String guideMinutesLeft(int minutes) {
    return '$minutes perc van hátra';
  }

  @override
  String guideHoursLeft(int hours) {
    return '$hours óra van hátra';
  }

  @override
  String guideHoursMinutesLeft(int hours, int minutes) {
    return '$hours óra $minutes perc van hátra';
  }

  @override
  String get movie => 'Film';

  @override
  String get removedFromFavoriteChannels =>
      'Eltávolítva a kedvenc csatornák közül';

  @override
  String get addedToFavoriteChannels => 'Hozzáadva a kedvenc csatornákhoz';

  @override
  String get failedToUpdateFavoriteChannel =>
      'Nem sikerült frissíteni a kedvenc csatornát';

  @override
  String get unfavoriteChannel => 'Kedvenc eltávolítása';

  @override
  String get favoriteChannel => 'Kedvenc csatorna';

  @override
  String get record => 'Felvétel';

  @override
  String nextSeriesRecording(String dateTime) {
    return 'A sorozat következő felvétele: $dateTime';
  }

  @override
  String get noUpcomingSeriesRecording =>
      'A sorozat felvétele be van ütemezve, de a műsorújságban nem szerepelnek közelgő epizódok';

  @override
  String get seriesRecordingSkipsShowing =>
      'A sorozatfelvétel kihagyja ezt az adást';

  @override
  String get seriesRecordingEpisodesQuestion =>
      'Melyik epizódokat szeretnéd rögzíteni?';

  @override
  String get seriesRecordingAllEpisodes => 'Összes epizód';

  @override
  String get seriesRecordingAllEpisodesDescription =>
      'Minden adás, az ismétlésekkel együtt';

  @override
  String get seriesRecordingNotRecordedEpisodes => 'Még nem rögzített epizódok';

  @override
  String get seriesRecordingNotRecordedEpisodesDescription =>
      'Kihagyja a könyvtáradban már meglévő epizódokat, és minden epizódot csak egyszer rögzít';

  @override
  String get seriesRecordingNewEpisodesOnly => 'Csak új epizódok';

  @override
  String get seriesRecordingNewEpisodesOnlyDescription =>
      'Csak első vetítések, ismétlés nélkül';

  @override
  String get seriesRecordingSettings => 'Sorozatfelvétel beállításai';

  @override
  String get seriesRecordingUpdated => 'Sorozatfelvétel frissítve';

  @override
  String get failedToUpdateSeriesRecording =>
      'Nem sikerült frissíteni a sorozatfelvételt';

  @override
  String get recordCurrentEpisode => 'Epizód felvétele';

  @override
  String get recordCurrentProgram => 'Műsor felvétele';

  @override
  String get cancelCurrentRecording => 'Felvétel visszavonása';

  @override
  String get cancelRecordingAction => 'Felvétel megszakítása';

  @override
  String get programSetToRecord => 'Műsor felvételre beállítva';

  @override
  String get recordingCancelled => 'Felvétel megszakítva';

  @override
  String get unableToCreateRecording => 'Nem sikerült létrehozni a felvételt';

  @override
  String get recordSeries => 'Sorozat felvétele';

  @override
  String get seriesSetToRecord => 'Sorozatfelvétel beütemezve';

  @override
  String get seriesRecordingCancelled => 'Sorozatfelvétel visszavonva';

  @override
  String get unableToCreateSeriesRecording =>
      'Sorozatfelvétel létrehozása nem sikerült';

  @override
  String get watch => 'Megtekintés';

  @override
  String get watchChannelLive => 'Csatorna nézése élőben';

  @override
  String get liveTvWatchFromStart => 'Megtekintés az elejétől';

  @override
  String get liveTvRecordingFromStartPrompt =>
      'Ennek a műsornak éppen zajlik a felvétele, így az elejétől nézheted.';

  @override
  String get close => 'Bezárás';

  @override
  String failedToPlayChannel(String name) {
    return 'Nem sikerült lejátszani: $name';
  }

  @override
  String get playbackStreamLost =>
      'A lejátszás leállt, és nem sikerült helyreállítani.';

  @override
  String get playbackVideoUnsupported =>
      'Ez az eszköz nem támogatja ezt a videóformátumot. Próbáld meg külső lejátszóval.';

  @override
  String liveReconnecting(int attempt, int total) {
    return 'Újracsatlakozás... ($attempt of $total)';
  }

  @override
  String playerMatchingDisplayRate(String fps) {
    return 'Kijelző igazítása: $fps fps…';
  }

  @override
  String get playerLoadingStream => 'Adatfolyam betöltése...';

  @override
  String get playerStoppingPrevious => 'Előző lejátszás leállítása...';

  @override
  String get playerRestoringPosition => 'Pozíció visszaállítása...';

  @override
  String get failedToLoadRecordings => 'Nem sikerült betölteni a felvételeket';

  @override
  String get scheduledInNext24Hours => 'Ütemezett a következő 24 órában';

  @override
  String get recentRecordings => 'Legutóbbi felvételek';

  @override
  String get tvSeries => 'TV-sorozat';

  @override
  String get failedToLoadSchedule => 'Nem sikerült betölteni az ütemezést';

  @override
  String get noScheduledRecordings => 'Nincsenek ütemezett felvételek';

  @override
  String get cancelRecording => 'Megszakítod a felvételt?';

  @override
  String cancelScheduledRecordingOf(String name) {
    return 'Megszakítod a(z) „$name” ütemezett felvételét?';
  }

  @override
  String get no => 'Nem';

  @override
  String get yesCancel => 'Igen, megszakítom';

  @override
  String get failedToCancelRecording => 'Nem sikerült megszakítani a felvételt';

  @override
  String get failedToLoadSeriesRecordings =>
      'Nem sikerült betölteni a sorozatfelvételeket';

  @override
  String get noSeriesRecordings => 'Nincsenek sorozatfelvételek';

  @override
  String get cancelSeriesRecording => 'Sorozatfelvétel megszakítása';

  @override
  String get cancelSeriesRecordingQuestion => 'Megszakítod a sorozatfelvételt?';

  @override
  String stopRecordingName(String name) {
    return 'Leállítod a(z) „$name” felvételét?';
  }

  @override
  String get failedToCancelSeriesRecording =>
      'Nem sikerült megszakítani a sorozatfelvételt';

  @override
  String get searchThisLibrary => 'Keresés ebben a könyvtárban...';

  @override
  String get searchEllipsis => 'Keresés...';

  @override
  String noResultsForQuery(String query) {
    return 'Nincs találat a következőre: „$query”';
  }

  @override
  String searchFailedError(String error) {
    return 'A keresés sikertelen: $error';
  }

  @override
  String searchStillSearching(String sources) {
    return 'Keresés folyamatban: $sources';
  }

  @override
  String get seerr => 'Seerr';

  @override
  String get seerrAccountType => 'Seerr-fiók típusa';

  @override
  String get jellyfinAccount => 'Jellyfin';

  @override
  String get localAccount => 'Helyi';

  @override
  String get savedMedia => 'Letöltések';

  @override
  String get tvShows => 'TV-műsorok';

  @override
  String get music => 'Zene';

  @override
  String get musicAlbums => 'Zenei albumok';

  @override
  String get noMediaInFilter => 'Nincs média ebben a szűrőben';

  @override
  String get noDownloadedMediaYet => 'Még nincs letöltött média';

  @override
  String get browseLibrary => 'Böngészés a könyvtárban';

  @override
  String get deleteDownload => 'Letöltés törlése';

  @override
  String removeItemAndFiles(String name) {
    return 'Eltávolítod a(z) „$name” elemet és a fájljait?';
  }

  @override
  String tracksCount(int count) {
    return '$count zeneszám';
  }

  @override
  String get album => 'Album';

  @override
  String get playAlbum => 'Album lejátszása';

  @override
  String failedToLoadAlbum(String error) {
    return 'Nem sikerült betölteni az albumot: $error';
  }

  @override
  String noDownloadedTracksForAlbum(String name) {
    return 'Nem találhatók letöltött zeneszámok a(z) $name albumhoz.';
  }

  @override
  String get season => 'Évad';

  @override
  String get errorLoadingEpisodes => 'Hiba az epizódok betöltésekor';

  @override
  String get noDownloadedEpisodes => 'Nincsenek letöltött epizódok';

  @override
  String get deleteEpisode => 'Epizód törlése';

  @override
  String removeName(String name) {
    return 'Eltávolítod a(z) „$name” elemet?';
  }

  @override
  String durationMinutes(int minutes) {
    return '$minutes perc';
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
    return '$number. epizód';
  }

  @override
  String episodeRangeLabel(int first, int last) {
    return '$first–$last. epizód';
  }

  @override
  String get seriesNotFound => 'A sorozat nem található';

  @override
  String get errorLoadingSeries => 'Hiba a sorozat betöltésekor';

  @override
  String get downloadedEpisodes => 'Letöltött epizódok';

  @override
  String seasonNumber(int number) {
    return '$number. évad';
  }

  @override
  String seasonChip(int number) {
    return 'S$number';
  }

  @override
  String get specials => 'Különlegességek';

  @override
  String get deleteSeason => 'Évad törlése';

  @override
  String deleteAllEpisodesInSeason(String season) {
    return 'Törlöd a(z) $season összes letöltött epizódját?';
  }

  @override
  String episodeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count epizód',
      one: '1 epizód',
    );
    return '$_temp0';
  }

  @override
  String get storageManagement => 'Tároláskezelés';

  @override
  String get storageBreakdown => 'Tárolási bontás';

  @override
  String get downloadedItems => 'Letöltött elemek';

  @override
  String get activeDownloads => 'Aktív letöltések';

  @override
  String savedMediaCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elem',
      one: '1 elem',
    );
    return '$_temp0';
  }

  @override
  String savedMediaOfLimit(String used, String limit) {
    return 'Felhasználva: $used / $limit';
  }

  @override
  String get savedMediaSelectItems => 'Elemek kiválasztása';

  @override
  String get savedMediaNoDownloads => 'Még nincs mentett elem';

  @override
  String get savedMediaNoDownloadsDetail =>
      'Az elindított letöltések itt jelennek meg, és internetkapcsolat nélkül is lejátszhatók.';

  @override
  String get savedMediaNoActiveDownloads => 'Jelenleg nincs letöltés';

  @override
  String get savedMediaNoResults => 'Nincs a keresésnek megfelelő letöltés';

  @override
  String get savedMediaPlayFromStart => 'Lejátszás az elejétől';

  @override
  String get savedMediaGoToDetails => 'Részletek megjelenítése';

  @override
  String get savedMediaDeleteDownload => 'Letöltés törlése';

  @override
  String savedMediaDeleteSeason(String season) {
    return '$season törlése';
  }

  @override
  String savedMediaDeleteEpisodes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count epizód törlése',
      one: '1 epizód törlése',
    );
    return '$_temp0';
  }

  @override
  String get savedMediaOpenShow => 'Sorozat megnyitása';

  @override
  String get savedMediaPlayNextUnwatched =>
      'Következő megtekintetlen epizód lejátszása';

  @override
  String get savedMediaRead => 'Olvasás';

  @override
  String get savedMediaCancelDownload => 'Letöltés visszavonása';

  @override
  String get sortBySize => 'Méret';

  @override
  String get sortByName => 'Név';

  @override
  String get sortByDateAdded => 'Hozzáadás dátuma';

  @override
  String get storageLimit => 'Tárolási korlát';

  @override
  String get noLimit => 'Nincs korlátozás';

  @override
  String get deleteAllDownloads => 'Az összes letöltés törlése';

  @override
  String get deleteAllDownloadsWarning =>
      'Ez eltávolítja az összes letöltött médiafájlt, és a művelet nem vonható vissza.';

  @override
  String get deleteAll => 'Összes törlése';

  @override
  String get deleteSelected => 'Kijelölt törlése';

  @override
  String deleteSelectedCount(int count) {
    return 'Törlöd a(z) $count letöltött elemet?';
  }

  @override
  String get musicAndAudiobooks => 'Zene és hangoskönyvek';

  @override
  String get images => 'Képek';

  @override
  String get database => 'Adatbázis';

  @override
  String ofStorageLimit(String limit) {
    return 'a(z) $limit limitből';
  }

  @override
  String get settings => 'Beállítások';

  @override
  String get settingsSearchHint => 'Keresés a beállításokban';

  @override
  String get authentication => 'Hitelesítés';

  @override
  String get autoLoginServerManagement =>
      'Automatikus bejelentkezés, szerverkezelés';

  @override
  String get pinCode => 'PIN-kód';

  @override
  String get setUpPinCodeProtection => 'Állítsd be a PIN-kódos védelmet';

  @override
  String get parentalControls => 'Szülői felügyelet';

  @override
  String get contentRatingRestrictions => 'Tartalombesorolási korlátozások';

  @override
  String get bitRateResolutionBehavior => 'Bitráta, felbontás, viselkedés';

  @override
  String get languageSizeAppearance => 'Nyelv, méret, megjelenés';

  @override
  String get qualityStorage => 'Minőség, tárolás';

  @override
  String get mediaRequestIntegration => 'Médiakérelem-integráció';

  @override
  String get switchServer => 'Szerver váltása';

  @override
  String get signOut => 'Kijelentkezés';

  @override
  String get versionLicenses => 'Verzió, licencek';

  @override
  String get account => 'Fiók';

  @override
  String get signInAndSecurity => 'Bejelentkezés és biztonság';

  @override
  String get administration => 'Adminisztráció';

  @override
  String get serverSettingsUsersLibraries =>
      'Szerverbeállítások, felhasználók, könyvtárak';

  @override
  String get customization => 'Testreszabás';

  @override
  String get themeAndLayout => 'Téma és elrendezés';

  @override
  String get videoAndSubtitles => 'Videó és felirat';

  @override
  String get pluginAndRequests => 'Beépülő modulok és kérések';

  @override
  String get customizeAccountPlaybackInterface =>
      'A fiók, a lejátszás és a felület viselkedésének testreszabása';

  @override
  String optionsCount(int count) {
    return '$count opció';
  }

  @override
  String get themeAndAppearance => 'Téma és megjelenés';

  @override
  String get focusBorderColor => 'Fókuszkeret színe';

  @override
  String get focusColorThemeDefault => 'Alapértelmezett téma';

  @override
  String get watchedIndicators => 'Megtekintési jelölők';

  @override
  String get showPosterLabels => 'Posztercímkék';

  @override
  String get showPosterLabelsSubtitle =>
      'Címkék megjelenítése a posztereken, például 4K vagy HDR.';

  @override
  String get always => 'Mindig';

  @override
  String get mixedRowsOnly => 'Csak vegyes sorok';

  @override
  String get hideUnwatched => 'Nem megtekintettek elrejtése';

  @override
  String get episodesOnly => 'Csak epizódok';

  @override
  String get never => 'Soha';

  @override
  String get focusExpansionAnimation => 'Fókuszkiemelési animáció';

  @override
  String get desktopUiScale => 'Felület méretezése';

  @override
  String get scaleFocusedCards =>
      'Fókuszált vagy lebegtetett kártyák és lapkák skálázása';

  @override
  String get seriesThumbnails => 'Sorozatminiatűrök';

  @override
  String get seriesThumbnailsDescription =>
      'TV-sorozatok esetén használd a fő sorozatképet az epizód miniatűrje helyett.';

  @override
  String get homeRowInfoOverlay => 'Kezdősori információs fedvény';

  @override
  String get showTitleMetadataOnHomeRows =>
      'Cím és metaadatok megjelenítése a kezdősorok böngészésekor';

  @override
  String get clockDisplay => 'Órakijelzés';

  @override
  String get inMenus => 'Menükben';

  @override
  String get inVideo => 'Videóban';

  @override
  String get seasonalEffects => 'Szezonális effektusok';

  @override
  String get seasonalEffectsDescription =>
      'Vizuális effektusok és szezonális dekorációk';

  @override
  String get loadingAnimation => 'Betöltési animáció';

  @override
  String get loadingAnimationDescription =>
      'A Moonfin alkalmazásban használt betöltési animációk testreszabása';

  @override
  String get loadingAnimationConfiguration => 'Betöltési animáció beállítások';

  @override
  String get loadingAnimationImage => 'Kép';

  @override
  String get loadingAnimationImageMoonfinLogo => 'Moonfin logo';

  @override
  String get loadingAnimationImageSpinner => 'Forgó betöltésjelző';

  @override
  String get loadingAnimationImageRunner => 'Futó';

  @override
  String get loadingAnimationImageMoonPhases => 'Holdfázisok';

  @override
  String get loadingAnimationImageMoonfinPhases => 'Moonfin fázisok';

  @override
  String get loadingAnimationImageNeonfinPhases => 'Neonfin fázisok';

  @override
  String get loadingAnimationSize => 'Animáció mérete';

  @override
  String get loadingAnimationSizeThumbnail => 'Bélyegkép';

  @override
  String get loadingAnimationSizeSmall => 'Kicsi';

  @override
  String get loadingAnimationSizeMedium => 'Közepes';

  @override
  String get loadingAnimationSizeLarge => 'Nagy';

  @override
  String get loadingAnimationPosition => 'Animáció elhelyezkedése';

  @override
  String get loadingAnimationPositionTopLeft => 'Bal felül';

  @override
  String get loadingAnimationPositionTopCenter => 'Középen felül';

  @override
  String get loadingAnimationPositionTopRight => 'Jobb felül';

  @override
  String get loadingAnimationPositionMiddleLeft => 'Bal középen';

  @override
  String get loadingAnimationPositionMiddle => 'Középen';

  @override
  String get loadingAnimationPositionMiddleRight => 'Jobb középen';

  @override
  String get loadingAnimationPositionBottomLeft => 'Bal alul';

  @override
  String get loadingAnimationPositionBottomCenter => 'Középen alul';

  @override
  String get loadingAnimationPositionBottomRight => 'Jobb alul';

  @override
  String get loadingAnimationPositionBouncing => 'Ugráló DVD';

  @override
  String get loadingAnimationSpeed => 'Animáció sebessége';

  @override
  String get loadingAnimationSpeedSlow => 'Lassú';

  @override
  String get loadingAnimationSpeedModerate => 'Mérsékelt';

  @override
  String get loadingAnimationSpeedFast => 'Gyors';

  @override
  String get loadingAnimationSpeedUltra => 'Nagyon gyors';

  @override
  String get showLoadingAnimationText => 'Szöveg megjelenítése';

  @override
  String get loadingAnimationPreview => 'Előnézet';

  @override
  String get snow => 'Hó';

  @override
  String get fireworks => 'Tűzijáték';

  @override
  String get confetti => 'Konfetti';

  @override
  String get fallingLeaves => 'Lehulló levelek';

  @override
  String get seasonalChristmas => 'Karácsony';

  @override
  String get seasonalPetals => 'Tavaszi szirmok';

  @override
  String get seasonalFireflies => 'Szentjánosbogarak';

  @override
  String get seasonalHalloween => 'Halloween';

  @override
  String get seasonalDensity => 'Mennyiség';

  @override
  String get seasonalDensityLight => 'Kevés';

  @override
  String get seasonalDensityNormal => 'Normál';

  @override
  String get seasonalDensityHeavy => 'Sok';

  @override
  String get seasonalFollower => 'Fókuszkövető';

  @override
  String get seasonalFollowerDescription =>
      'Egy ünnepi dísz, például a halloweeni planchette, követi a Főoldalon kijelölt elemet';

  @override
  String get seasonalFollowerPointerDescription =>
      'Ünnepi figura (például a halloweeni planchette) helyettesíti az egérmutatót a Főoldalon';

  @override
  String get seasonalRow => 'Ünnepi sor';

  @override
  String get seasonalRowDescription =>
      'Ünnepi filmek megjelenítése egy sorban a médiatáradból, kiegészítve a Seerr ajánlásaival, ha elérhetők.';

  @override
  String get seasonalRowSubtitle => 'Ünnepi';

  @override
  String get seasonalRowCountry => 'Ország';

  @override
  String get seasonalRowCountryAuto => 'Auto';

  @override
  String get countryUnitedStates => 'Egyesült Államok';

  @override
  String get countryCanada => 'Kanada';

  @override
  String get seasonalRowCountryOther => 'Egyéb';

  @override
  String get seasonalRowHolidays => 'Ünnepek';

  @override
  String get seasonalRowHolidaysHint =>
      'Vedd ki a pipát az ünnep mellől a hozzá tartozó sor elrejtéséhez.';

  @override
  String get seasonalRowAllYear => 'Megjelenítés egész évben';

  @override
  String get seasonalRowAllYearDescription =>
      'Ünnepi sor megjelenítése az ünnepi dátumokon kívül is, naponta egy másik bejelölt ünneppel.';

  @override
  String get holidayNewYear => 'Újév';

  @override
  String get holidayValentines => 'Valentin nap';

  @override
  String get holidayEaster => 'Húsvét';

  @override
  String get holidayPride => 'Pride';

  @override
  String get holidayHalloween => 'Halloween';

  @override
  String get holidayThanksgiving => 'Hálaadás';

  @override
  String get holidayChristmas => 'Karácsonyi filmek';

  @override
  String get holidayLunarNewYear => 'Holdújév';

  @override
  String get holidayDiwali => 'Diváli';

  @override
  String get themeMusic => 'Témazene';

  @override
  String get playThemeMusicOnDetailPages =>
      'Témazene lejátszása a részletező oldalakon';

  @override
  String get themeMusicVolume => 'Témazene hangereje';

  @override
  String percentValue(int value) {
    return '$value%';
  }

  @override
  String get themeMusicOnHomeRows => 'Témazene a kezdősorokon';

  @override
  String get playWhenBrowsingHomeScreen =>
      'Lejátszás a kezdőképernyő böngészése közben';

  @override
  String get loopThemeMusic => 'Témazene ismétlése';

  @override
  String get loopThemeMusicSubtitle =>
      'A zeneszám ismétlése az egyszeri lejátszás helyett';

  @override
  String get detailsBackgroundBlur => 'Háttér elmosása';

  @override
  String get detailsBackgroundOpacity => 'Háttér áttetszősége';

  @override
  String pixelValue(int value) {
    return '${value}px';
  }

  @override
  String get browsingBackgroundBlur => 'Böngészőnézet háttérelmosása';

  @override
  String get maxStreamingBitrate => 'Maximális streamelési bitráta';

  @override
  String get maxResolution => 'Maximális felbontás';

  @override
  String get playerZoomMode => 'Lejátszó zoommódja';

  @override
  String get settingsScrollWheelAction => 'Egérgörgő';

  @override
  String get settingsScrollWheelActionDescription =>
      'Válaszd ki, mit tegyen az egér görgetése a videó lejátszása közben.';

  @override
  String get scrollWheelActionOff => 'Ki';

  @override
  String get scrollWheelActionSeek => 'Pörgetés (előre / hátra)';

  @override
  String get scrollWheelActionVolume => 'Hangerő';

  @override
  String get playerTooltipVolume => 'Hangerő';

  @override
  String get fit => 'Illesztés';

  @override
  String get autoCrop => 'Zoomolás kitöltéshez';

  @override
  String get cropBlackBars => 'Fekete sávok levágása';

  @override
  String get settingsCropBlackBarsDescription =>
      'A lejátszás megkezdése után felismeri és levágja a videóba kódolt fekete sávokat, majd kitölti a képernyőt. A levágás a lejátszó zoomgombjával megismételhető.';

  @override
  String get cropBlackBarsRecropInterval => 'Újravágás időköze';

  @override
  String get cropBlackBarsOnce => 'Indításkor egyszer';

  @override
  String get cropBlackBarsEverySecond => 'Minden másodpercben';

  @override
  String get settingsCropBlackBarsIntervalDescription =>
      'A képarány változásainak követése lejátszás közben.';

  @override
  String get playerRecroppingBlackBars => 'Fekete sávok újravágása';

  @override
  String get playerBlackBarsCropped => 'Fekete sávok levágva';

  @override
  String get playerNoBlackBarsFound => 'Nem találhatók fekete sávok';

  @override
  String get playerBlackBarsNotDetected =>
      'Nem sikerült felismerni a fekete sávokat. Próbáld újra egy világosabb jelenetnél';

  @override
  String get stretch => 'Nyújtás';

  @override
  String get refreshRateSwitching => 'Frissítési gyakoriság váltása';

  @override
  String get disabled => 'Letiltva';

  @override
  String get manual => 'Kézi';

  @override
  String get autoDetect => 'Automatikus felismerés';

  @override
  String get scaleOnTv => 'Skálázás a tévén';

  @override
  String get scaleOnDevice => 'Skálázás az eszközön';

  @override
  String get trickPlay => 'Trick Play';

  @override
  String get showPreviewThumbnailsWhenSeeking =>
      'Az előnézeti bélyegképek megjelenítése kereséskor';

  @override
  String get trickplayDisplayStyleSingle => 'Egyetlen bélyegkép';

  @override
  String get trickplayDisplayStyleStrip => 'Filmszalag';

  @override
  String get trickplayModeFull => 'Teljesképernyő';

  @override
  String get trickplaySettingsPreviewHint =>
      'Húzd el a csúszkát a tekerés előnézetének megtekintéséhez';

  @override
  String get trickplayPreviewScale => 'Előnézet mérete';

  @override
  String get trickplayVerticalOffset => 'Távolság a tekerősávtól';

  @override
  String get trickplayFollowScrubPosition => 'Tekerési pozíció követése';

  @override
  String get trickplayFollowScrubPositionSubtitle =>
      'Az előnézet tekerés közben a tekerősáv mentén mozog, ahelyett, hogy középen maradna';

  @override
  String get trickplayPauseWhileScrubbing =>
      'Lejátszás szüneteltetése tekerés közben';

  @override
  String get trickplayPauseWhileScrubbingSubtitle =>
      'Tekerés közben a lejátszás szünetel, és a lejátszás gomb megnyomásakor folytatódik. Kapcsold ki ezt a beállítást, ha azt szeretnéd, hogy a lejátszás ne álljon meg, hanem azonnal a kiválasztott pontra ugorjon';

  @override
  String get showDescriptionOnPause => 'Leírás megjelenítése szüneteltetéskor';

  @override
  String get dimVideoShowOverview =>
      'A videó halványítása és az áttekintő szöveg megjelenítése szüneteltetés közben';

  @override
  String get showChapterMarkers => 'Fejezetjelölők';

  @override
  String get showChapterMarkersDescription =>
      'A fejezetek kezdőpontjainak megjelölése a tekerősávon';

  @override
  String get osdLockButton => 'OSD-zárgomb';

  @override
  String get osdLockButtonDescription =>
      'Egy olyan zárgomb megjelenítése, amely hosszan nyomva tartásig blokkolja az érintéses bevitelt.';

  @override
  String get playerSwipeGestures =>
      'Hangerő és fényerő szabályozása ujjmozdulatokkal';

  @override
  String get playerSwipeGesturesDescription =>
      'Húzd az ujjad felfelé vagy lefelé a lejátszó bal oldalán a fényerő, a jobb oldalán pedig a hangerő szabályozásához';

  @override
  String get playerSwipeSeek => 'Tekerés csúsztatással';

  @override
  String get playerSwipeSeekDescription =>
      'Csúsztass balra vagy jobbra a lejátszón a vissza- vagy előretekeréshez, amíg a vezérlők rejtve vannak';

  @override
  String get invertGestureIndicators => 'Gesztusjelzők megfordítása';

  @override
  String get invertGestureIndicatorsDescription =>
      'A fényerő- és hangerőjelzők elhelyezése a csúsztatással azonos vagy ellentétes oldalon';

  @override
  String get gestureIndicatorSame => 'Azonos';

  @override
  String get gestureIndicatorInverted => 'Megfordított';

  @override
  String get osdButtons => 'Lejátszó gombok';

  @override
  String get osdButtonsDescription =>
      'Válaszd ki, mely gombok jelenjenek meg a lejátszóban';

  @override
  String get osdButtonsSectionDescription =>
      'A lejátszásvezérlő gombok mindig láthatók. Az alábbi gombok megjelenítése szabadon beállítható, és minden eszköztípushoz külön beállítások tartoznak.';

  @override
  String get detailButtons => 'Műveletgombok';

  @override
  String get detailButtonsDescription =>
      'A részletképernyőn megjelenő gombok kiválasztása';

  @override
  String get detailButtonsSectionDescription =>
      'A lejátszás gombja mindig az első helyen szerepel, a zárolt gombok pedig mindig láthatók. A többi gomb megjelenítése szabadon beállítható, és minden eszköztípushoz külön beállítások tartoznak.';

  @override
  String get actionButtonsOnScreen => 'Képernyőn megjelenő műveletgombok száma';

  @override
  String get actionButtonsOnScreenDescription =>
      'Beállítható, hogy hány műveletgomb jelenjen meg közvetlenül a képernyőn, mielőtt a többi a „További műveletek” menübe kerülne.';

  @override
  String get actionButtonsOnScreenCappedDescription =>
      'A „Színpad” legfeljebb 5 gombot jelenít meg, a „Gyorsnézet” 6-ot, a „Fagy” pedig képernyőtől függően 5-öt vagy 6-ot. A többi a „Továbbiak” alatt található.';

  @override
  String get actionButtonsOnScreenAuto => 'Auto (Téma alapbeállítás)';

  @override
  String get actionButtonsOnScreenPlayOnly => '1 (Csak lejátszás)';

  @override
  String get actionButtonsOnScreenAll => 'Mind (Vízszintes görgetés)';

  @override
  String get detailMetadata => 'Metaadat sor';

  @override
  String get detailMetadataDescription =>
      'A részletképernyőn megjelenő metaadatok kiválasztása és sorrendjük módosítása';

  @override
  String get detailMetadataSectionDescription =>
      'A metaadatok megjelenítése ki- és bekapcsolható, valamint a részletképernyőn megjelenő sorrendjük is módosítható. Minden eszköztípushoz külön beállítások tartoznak.';

  @override
  String get detailMetadataYear => 'Megjelenés éve';

  @override
  String get detailMetadataParentalRating => 'Korhatárbesorolás';

  @override
  String get detailMetadataRuntimeAndSeasons => 'Játékidő és évadok';

  @override
  String get detailMetadataStatus => 'Sorozat állapota';

  @override
  String get detailMetadataStatusSubtitle =>
      'Megjeleníti, hogy a sorozat folytatódik, véget ért, vagy új évaddal tér vissza';

  @override
  String get detailMetadataGenres => 'Műfajok';

  @override
  String get detailMetadataSeerrAvailability => 'Seerr elérhetőség';

  @override
  String get detailMetadataSeerrAvailabilitySubtitle =>
      'Megjeleníti a Seerrből származó igénylések állapotát és a médiatartalmak elérhetőségét';

  @override
  String get detailMetadataUpcomingEpisodeDate => 'Közelgő epizódok';

  @override
  String get detailMetadataUpcomingEpisodeDateSubtitle =>
      'A Sonarr és a TMDB adatai alapján megjeleníti a közelgő megjelenési dátumokat';

  @override
  String get detailSections => 'Szakaszok';

  @override
  String get detailSectionsDescription =>
      'A részletképernyőn megjelenő szakaszok kiválasztása';

  @override
  String get detailSectionsScreenDescription =>
      'Csak az aktuális részletképernyő-stílusban megjeleníthető szakaszok szerepelnek a listában. Egy szakasz elrejtése minden olyan stílusra érvényes, amely tartalmazza azt.';

  @override
  String get detailSectionGroupHeader => 'Fejléc';

  @override
  String get detailSectionGroupSections => 'Szakaszok';

  @override
  String get detailSectionGroupPerson => 'Személyek adatlapjai';

  @override
  String get detailSectionGroupCollection => 'Gyűjtemények adatlapjai';

  @override
  String get detailSectionGroupOther => 'Egyéb';

  @override
  String get detailSectionLogo => 'Logo';

  @override
  String get detailSectionLogoSubtitle =>
      'Cím megjelenítése szövegként, ha a logo szakasz ki van kapcsolva';

  @override
  String get detailSectionTagline => 'Jelmondat';

  @override
  String get detailSectionPoster => 'Poszter';

  @override
  String get detailSectionVersionBadge => 'Verzió jelvény';

  @override
  String get detailSectionUpNext => 'Következik';

  @override
  String get detailSectionLyrics => 'Dalszöveg';

  @override
  String get detailSectionCast => 'Szereplők';

  @override
  String get detailSectionCastSubtitle => 'Gyűjtemények adatlapjain is';

  @override
  String get detailSectionCrew => 'Rendezők és írók';

  @override
  String get detailSectionStudios => 'Stúdiók';

  @override
  String get detailSectionChapters => 'Fejezetek';

  @override
  String get detailSectionExtras => 'Extrák';

  @override
  String get detailSectionCollections => 'Gyűjtemények';

  @override
  String get detailSectionMoreLikeThis => 'Hasonlók';

  @override
  String get detailSectionMoreLikeThisSubtitle =>
      'Hasonló albumok és előadók is';

  @override
  String get detailSectionMoreEpisodes => 'További epizódok';

  @override
  String get detailSectionMoreEpisodesSubtitle => 'Epizódok oldalain';

  @override
  String get detailSectionMediaInfo => 'Média infó';

  @override
  String get detailSectionMediaInfoSubtitle =>
      'Fájl, stream és közvetlen lejátszás ellenőrzése';

  @override
  String get detailSectionSeerrGenresTags => 'Műfajok és címkék';

  @override
  String get detailSectionSeerrStats => 'Statisztikák';

  @override
  String get detailSectionSeerrStreaming => 'Streamingszolgáltatók';

  @override
  String get seerrStreamingOn => 'Elérhető itt';

  @override
  String get detailSectionSeerrRecommendations => 'Ajánlások';

  @override
  String get detailSectionSeerrSimilar => 'Hasonló címek';

  @override
  String get detailSectionSeerrCollection => 'Gyűjtemény borítókép';

  @override
  String get detailSectionSeerrPersonAppearances => 'Szereplések';

  @override
  String get detailSectionSeerrPersonCrew => 'Stábtagként végzett munkák';

  @override
  String get detailSectionPersonPagesSubtitle => 'Személyek adatlapjain';

  @override
  String get detailSectionBiography => 'Életrajz';

  @override
  String get detailSectionBirthplace => 'Születési hely';

  @override
  String get detailSectionPersonLinks => 'Hivatkozások';

  @override
  String get detailSectionPersonLinksSubtitle =>
      'IMDb, TMDB és közösségi média';

  @override
  String get detailSectionMinimalistFallbackSubtitle =>
      'Azokon az oldalakon jelenik meg, amelyeket a „Minimalista” a „Reflektorfény” stílusnak ad át';

  @override
  String get detailSectionGuestAppearances => 'Vendégszereplések';

  @override
  String get detailSectionMusicVideos => 'Videóklippek';

  @override
  String get detailSectionPlaylistOrder => 'Lejátszási lista sorrend';

  @override
  String get detailSectionBookGenres => 'Könyvműfajok';

  @override
  String get detailSectionPhotoExif => 'Fényképrészletek';

  @override
  String upcomingEpisodeNext(String date, int season, int episode) {
    return 'Következő: $date ($season. évad, $episode. epizód)';
  }

  @override
  String get upcomingEpisodeToday => 'Ma';

  @override
  String get upcomingEpisodeTomorrow => 'Holnap';

  @override
  String get radarrCalendarRow => 'Közelgő filmek (Radarr)';

  @override
  String get sonarrCalendarRow => 'Közelgő sorozatok (Sonarr)';

  @override
  String get mergedCalendarRow => 'Közelgő megjelenések';

  @override
  String get arrCalendarsRowSubtitle => 'Radarr- és Sonarr-naptárak';

  @override
  String get radarrCalendarRowSubtitle => 'Radarr-naptár';

  @override
  String get sonarrCalendarRowSubtitle => 'Sonarr-naptár';

  @override
  String calendarReleaseIn(int days, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days nap múlva',
      one: 'Holnap',
      zero: 'Ma',
    );
    return '$_temp0 ($date)';
  }

  @override
  String get calendarReleaseCinema => 'Mozi';

  @override
  String get calendarReleaseDigital => 'Digitális';

  @override
  String get calendarReleasePhysical => 'Fizikai kiadás';

  @override
  String get upcomingCalendars => 'Megjelenési naptárak';

  @override
  String get upcomingCalendarsDescription =>
      'Válaszd ki, mit jelenítsenek meg a Radarr és Sonarr sorok.';

  @override
  String get radarrCalendarShowCinema => 'Közelgő mozibemutatók megjelenítése';

  @override
  String get radarrCalendarShowDigital =>
      'Közelgő digitális premierek megjelenítése';

  @override
  String get radarrCalendarShowPhysical =>
      'Közelgő fizikai kiadások megjelenítése';

  @override
  String get calendarShowReleaseDate =>
      'Megjelenési dátum mutatása a Főoldalon';

  @override
  String get radarrCalendarHideDownloaded =>
      'A szerveren már meglévő filmek elrejtése';

  @override
  String get sonarrCalendarShowEpisodeInfo => 'Epizódadatok megjelenítése';

  @override
  String get sonarrCalendarHideDownloaded =>
      'Már a szerveren lévő epizódok elrejtése';

  @override
  String get mergeRadarrSonarrCalendars =>
      'Sonarr- és Radarr-naptárak egyesítése';

  @override
  String get moveUp => 'Feljebb';

  @override
  String get moveDown => 'Lejjebb';

  @override
  String get buttonOrderHint =>
      'A sorrend a nyilakkal módosítható. Távirányító használatakor a bal és jobb nyílgombokkal mozgatható a kijelölt gomb. Egy gomb kikapcsolásakor az a lista végére kerül.';

  @override
  String get buttonShownInSyncPlayGroup =>
      'Csak SyncPlay-csoporthoz csatlakozva jelenik meg';

  @override
  String get orientationLock => 'Tájolás zár';

  @override
  String get fullscreen => 'Teljesképernyő';

  @override
  String get audioBehavior => 'Hangviselkedés';

  @override
  String get downmixToStereo => 'Lekeverés sztereóra';

  @override
  String get defaultAudioLanguage => 'Alapértelmezett hangnyelv';

  @override
  String get fallbackAudioLanguage => 'Tartalék hangnyelv';

  @override
  String get preferDefaultAudioTrack =>
      'Alapértelmezett hangsáv előnyben részesítése';

  @override
  String get preferFileDefaultAudioTrackDescription =>
      'A nyelvi egyeztetés előtt a fájlban alapértelmezettként jelölt hangsáv kiválasztása.';

  @override
  String get preferAudioDescription =>
      'Audionarrációs sávok előnyben részesítése';

  @override
  String get preferAudioDescriptionDescription =>
      'Az audionarrációs sávok előnyben részesítése a normál sávokkal szemben.';

  @override
  String get autoServerDefault => 'Automatikus (szerver-alapértelmezés)';

  @override
  String get english => 'angol';

  @override
  String get spanish => 'spanyol';

  @override
  String get french => 'francia';

  @override
  String get german => 'német';

  @override
  String get italian => 'olasz';

  @override
  String get portuguese => 'portugál';

  @override
  String get japanese => 'japán';

  @override
  String get korean => 'koreai';

  @override
  String get chinese => 'kínai';

  @override
  String get russian => 'orosz';

  @override
  String get arabic => 'arab';

  @override
  String get hindi => 'hindi';

  @override
  String get dutch => 'holland';

  @override
  String get swedish => 'svéd';

  @override
  String get norwegian => 'norvég';

  @override
  String get danish => 'dán';

  @override
  String get finnish => 'finn';

  @override
  String get polish => 'lengyel';

  @override
  String get ac3Passthrough => 'AC3-átengedés';

  @override
  String get dtsPassthrough => 'DTS-átengedés';

  @override
  String get trueHdSupport => 'TrueHD támogatás';

  @override
  String get enableDtsPassthrough =>
      'DTS hang közvetlen átvitele az erősítőnek (bitstream); erősítő-támogatást és DTS hangsávot igényel';

  @override
  String get settingsAudioFallbackCodec => 'Tartalék hangkodek';

  @override
  String get settingsAudioFallbackCodecDescription =>
      'Válaszd ki a célformátumot a többcsatornás hang átkódolásához, ha a forrás-adatfolyam nem játszható le közvetlen lejátszással, vagy nem engedhető át.';

  @override
  String get transcodeAudioCodecs => 'Átkódolandó hangkodekek';

  @override
  String get transcodeAudioCodecsDescription =>
      'A szerver átkódolja az ilyen formátumú hangot, ahelyett hogy változatlanul továbbítaná.';

  @override
  String get settingsAudioFallbackCodecAuto =>
      'Automatikus észlelés\n(Ajánlott)';

  @override
  String get settingsAudioFallbackCodecAac => 'AAC\n(Alapértelmezett)';

  @override
  String get settingsAudioFallbackCodecAc3 => 'AC3\n(Dolby Digital)';

  @override
  String get settingsAudioFallbackCodecEac3 => 'EAC3\n(Dolby Digital Plus)';

  @override
  String get settingsAudioFallbackCodecMp3 => 'MP3\n(Csak sztereó)';

  @override
  String get settingsAudioFallbackCodecOpus => 'Opus\n(Hatékony)';

  @override
  String get settingsAudioFallbackCodecFlac => 'FLAC\n(Veszteségmentes)';

  @override
  String get settingsMaxAudioChannels => 'Maximális hangcsatornák';

  @override
  String get settingsMaxAudioChannelsDescription =>
      'Állítsd be a hangrendszered maximális csatornaszámát. Az ezt a limitet meghaladó többcsatornás adatfolyamok lekeverésre vagy átkódolásra kerülnek.';

  @override
  String get settingsMaxAudioChannelsAuto =>
      'Automatikus észlelés\n(Hardveres alapértelmezés)';

  @override
  String get settingsMaxAudioChannelsMono => '1.0 mono';

  @override
  String get settingsMaxAudioChannelsStereo => '2.0 sztereó';

  @override
  String get settingsMaxAudioChannels3_0 => '3.0 / 2.1 térhangzás';

  @override
  String get settingsMaxAudioChannels4_0 => '4.0 / 3.1 kvadrofón';

  @override
  String get settingsMaxAudioChannels5_0 => '5.0 / 4.1 térhangzás';

  @override
  String get settingsMaxAudioChannels5_1 => '5.1 térhangzás';

  @override
  String get settingsMaxAudioChannels6_1 => '6.1 térhangzás';

  @override
  String get settingsMaxAudioChannels7_1 => '7.1 térhangzás';

  @override
  String get settingsAudioPassthroughAdvanced => 'Hangátengedés (speciális)';

  @override
  String get settingsAudioCodecPassthrough => 'Kodek-átengedés';

  @override
  String get settingsAudioCodecPassthroughDescription =>
      'Csak azokat a formátumokat engedélyezd, amelyeket az AVR-ed vagy a HDMI-fogadód támogat.';

  @override
  String get settingsAudioEac3Passthrough => 'EAC3-átengedés';

  @override
  String get settingsAudioDtsCorePassthrough => 'DTS Core-átengedés';

  @override
  String get settingsAudioDtsHdPassthrough => 'DTS-HD MA-átengedés';

  @override
  String get settingsAudioPassthroughMode => 'Továbbítás';

  @override
  String get settingsAudioPassthroughModeDescription =>
      'A tömörített térhatású hang televízióra vagy vevőegységre történő továbbításának módja.';

  @override
  String get settingsAudioDelayDecoded => 'Hangkésleltetés (dekódolt)';

  @override
  String get settingsAudioDelayDecodedDescription =>
      'Minden videónál érvényes, amikor ez az eszköz dekódolja a hangot. A negatív érték előrébb hozza a hangot.';

  @override
  String get settingsAudioDelayPassthrough => 'Hangkésleltetés (átengedés)';

  @override
  String get settingsAudioDelayPassthroughDescription =>
      'Minden videónál érvényes, amikor a hang átengedve jut el a TV-hez vagy az erősítőhöz. A negatív érték előrébb hozza a hangot.';

  @override
  String get settingsAudioPassthroughModeDisabled =>
      'Kikapcsolva (a dekódolás mindig ezen az eszközön történik)';

  @override
  String get settingsAudioPassthroughModeAuto =>
      'Automatikus (az észlelt eszköz támogatásához igazítva)';

  @override
  String get settingsAudioPassthroughModeManual =>
      'Kézi (az alábbi formátumok kiválasztásával)';

  @override
  String get settingsAudioPassthroughSystemNote =>
      'Az Apple-eszközöd saját maga dönti el, mely hangformátumok jutnak el érintetlenül az erősítődhöz. A DTS és a TrueHD formátumot az eszköz mindig először dekódolja.';

  @override
  String get settingsAudioPassthroughOutput => 'Hangtovábbítás kimenete';

  @override
  String get settingsAudioPassthroughOutputDescription =>
      'A HDMI-kapcsolaton továbbított bitfolyamok csomagolásának módja. Ha a hangtovábbítás nem működik megfelelően, vagy a hang akadozik, érdemes az alkalmazás saját csomagolóját használni.';

  @override
  String get settingsAudioPassthroughOutputPlatform =>
      'Automatikus, rendszerszintű csomagolás (AudioTrack RAW)';

  @override
  String get settingsAudioPassthroughOutputIec =>
      'Alkalmazásszintű csomagolás (AudioTrack IEC)';

  @override
  String get settingsAudioPassthroughOutputIecLabel => 'Alkalmazás (IEC)';

  @override
  String get settingsAudioPassthroughOutputIecTrueHd =>
      'Alkalmazás általi csomagolás csak TrueHD esetén';

  @override
  String get settingsAudioPassthroughOutputIecTrueHdLabel =>
      'Alkalmazás (csak TrueHD)';

  @override
  String get settingsAudioPassthroughOutputPlatformHint =>
      'A legtöbb TV-vel és erősítővel működik. Kezdd ezzel.';

  @override
  String get settingsAudioPassthroughOutputIecHint =>
      'Próbáld ki ezt, ha az „Automatikus” beállítással az átengedés néma vagy akadozó.';

  @override
  String get settingsAudioPassthroughOutputIecTrueHdHint =>
      'Próbáld ki ezt, ha az „Automatikus” beállítással a TrueHD Atmos nélkül szól, de más formátumok nem indulnak el az alkalmazás általi csomagolással.';

  @override
  String get settingsAudioPassthroughFallback => 'Néma átengedés dekódolása';

  @override
  String get settingsAudioPassthroughFallbackDescription =>
      'Ha a kimenet nem tudja lejátszani az átengedett hangsávot és néma marad, inkább ez az eszköz dekódolja.';

  @override
  String get settingsDownmixToStereoDescription =>
      'Az összes dekódolt hang két csatornára keverése.';

  @override
  String get settingsAudioEac3IncludesAtmos =>
      'E-AC-3 bitfolyam továbbítása, beleértve a Dolby Atmos (JOC) hangot is.';

  @override
  String get settingsAudioDtsHdIncludesDtsX =>
      'DTS-HD bitfolyam továbbítása, beleértve a DTS:X hangot is.';

  @override
  String get settingsAudioTrueHdIncludesAtmos =>
      'TrueHD bitfolyam továbbítása, beleértve a Dolby Atmos hangot is.';

  @override
  String get settingsAudioTrueHdPassthrough => 'TrueHD-átengedés';

  @override
  String get settingsDetectedAudioCapabilities => 'Észlelt hangképességek';

  @override
  String get settingsDetectedAudioCapabilitiesUnavailable =>
      'Még nem érhető el futásidejű képességpillanatkép.';

  @override
  String get settingsAudioRouteLabel => 'Hangútvonal';

  @override
  String get settingsAudioDecodeLabel => 'Dekódolás';

  @override
  String get settingsAudioPassthroughLabel => 'Hangátengedés';

  @override
  String get settingsAudioHdRoute => 'HD hangútvonal';

  @override
  String get settingsAudioRouteHdmi => 'HDMI';

  @override
  String get settingsAudioRouteArc => 'ARC';

  @override
  String get settingsAudioRouteEarc => 'eARC';

  @override
  String get settingsAudioRouteBluetooth => 'Bluetooth';

  @override
  String get settingsAudioRouteSpeaker => 'Hangszóró';

  @override
  String get settingsAudioRouteHeadphones => 'Fejhallgató';

  @override
  String settingsAudioPcmChannels(int count) {
    return '$count csatornás PCM';
  }

  @override
  String get nightMode => 'Éjszakai mód';

  @override
  String get compressDynamicRange => 'Dinamikus tartomány tömörítése';

  @override
  String get advancedMpv => 'Haladó mpv';

  @override
  String get enableCustomMpvConf => 'Egyéni mpv.conf engedélyezése';

  @override
  String get applyMpvConfBeforePlayback =>
      'A felhasználó által megadott mpv.conf fájl alkalmazása a lejátszás megkezdése előtt';

  @override
  String get unsafeAdvancedMpvOptions =>
      'Nem biztonságos, speciális mpv-opciók';

  @override
  String get unsafeMpvOptionsDescription =>
      'Az mpv-opciók szélesebb körének engedélyezése. Megzavarhatja a lejátszás működését.';

  @override
  String get hardwareDecoding => 'Hardveres dekódolás';

  @override
  String get hardwareDecodingSubtitle =>
      'Javíthatja a teljesítményt, de bizonyos eszközökön lejátszási problémákat okozhat.';

  @override
  String get nextUpAndQueuing => 'Következő és sorba állítás';

  @override
  String get nextUpDisplay => '„Következő” megjelenítése';

  @override
  String get extended => 'Kiterjedt';

  @override
  String get minimal => 'Minimális';

  @override
  String get nextUpTimeout => '„Következő” időkorlátja';

  @override
  String secondsValue(int value) {
    return '$value mp';
  }

  @override
  String get mediaQueuing => 'Média sorba állítása';

  @override
  String get autoQueueNextEpisodes =>
      'A következő epizódok automatikus sorba állítása';

  @override
  String get stillWatchingPrompt => '„Még mindig nézed?” kérdés';

  @override
  String afterEpisodesAndHours(int episodes, double hours) {
    return '$episodes epizód / $hours óra után';
  }

  @override
  String get resumeAndSkip => 'Folytatás és kihagyás';

  @override
  String get resumeRewind => 'Visszatekerés folytatáskor';

  @override
  String get unpauseRewind => 'Szünet utáni visszatekerés';

  @override
  String get fiveSeconds => '5 másodperc';

  @override
  String get tenSeconds => '10 másodperc';

  @override
  String get fifteenSeconds => '15 másodperc';

  @override
  String get thirtySeconds => '30 másodperc';

  @override
  String get skipBackLength => 'Visszaugrás hossza';

  @override
  String get skipForwardLength => 'Előreugrás hossza';

  @override
  String get customMpvConfPath => 'Egyéni mpv.conf elérési út';

  @override
  String get notSetMpvConf =>
      'Nincs beállítva. A Moonfin megpróbálja az alapértelmezett mpv.conf fájlt az alkalmazás/adat mappákban.';

  @override
  String get selectMpvConf => 'mpv.conf kiválasztása';

  @override
  String get pathToMpvConf => '/elérési/út/mpv.conf';

  @override
  String get subtitleStyleDescription =>
      'A stílusbeállítások (méret, szín, eltolás) a szöveges feliratokra vonatkoznak (SRT, VTT, TTML). Az ASS/SSA feliratok saját beágyazott stílusukat használják, kivéve, ha az „ASS/SSA Direct Play” ki van kapcsolva. A bittérképes feliratok (PGS, DVB, VobSub) stílusa nem módosítható.';

  @override
  String get defaultSubtitleLanguage => 'Alapértelmezett feliratnyelv';

  @override
  String get subtitleDownloadLanguages => 'Feliratletöltések nyelve';

  @override
  String get subtitleDownloadLanguagesDescription =>
      'A feliratok letöltésekor keresett nyelvek, legfeljebb 5. Automatikus módban a keresés a feliratok alapértelmezett nyelve vagy a videó alapján kiválasztott egyetlen nyelven történik.';

  @override
  String get preferredSecondarySubtitleLanguage =>
      'Előnyben részesített másodlagos feliratnyelv';

  @override
  String get secondarySubtitlesEnabledSubtitle =>
      'Második feliratsáv egyidejű megjelenítése. Ezután a feliratmenü először az elsődleges vagy másodlagos sáv kiválasztását kéri';

  @override
  String get defaultToNoSubtitles => 'Alapértelmezés szerint nincs felirat';

  @override
  String get turnOffSubtitlesByDefault =>
      'Feliratok kikapcsolása alapértelmezés szerint';

  @override
  String get subtitleSize => 'Felirat mérete';

  @override
  String get primarySubtitleSlot => 'Elsődleges';

  @override
  String get secondarySubtitleSlot => 'Másodlagos';

  @override
  String get secondarySubtitleTrack => 'Másodlagos feliratsáv';

  @override
  String get secondaryDelayAdjustment => 'Másodlagos késleltetés beállítása';

  @override
  String decreaseValue(String setting) {
    return '$setting csökkentése';
  }

  @override
  String increaseValue(String setting) {
    return '$setting növelése';
  }

  @override
  String get textFillColor => 'Szöveg kitöltési színe';

  @override
  String get backgroundColor => 'Háttérszín';

  @override
  String get textStrokeColor => 'Szöveg körvonalszíne';

  @override
  String get subtitleCustomization => 'Felirat testreszabása';

  @override
  String get subtitleCustomizationDescription =>
      'A felirat megjelenésének testreszabása';

  @override
  String get subtitleMode => 'Feliratmód';

  @override
  String get subtitleModeFlagged => 'Megjelölt';

  @override
  String get subtitleModeAlways => 'Mindig';

  @override
  String get subtitleModeForeign => 'Idegen nyelvű';

  @override
  String get subtitleModeForced => 'Kényszerített';

  @override
  String get subtitleModeFlaggedDescription =>
      'Lejátssza a médiafájl metaadataiban belsőleg \"default\" (alapértelmezett) vagy \"forced\" (kényszerített) jelöléssel ellátott sávokat.';

  @override
  String get subtitleModeAlwaysDescription =>
      'Automatikusan betölti és megjeleníti a feliratokat minden videó indításakor.';

  @override
  String get subtitleModeForeignDescription =>
      'Automatikusan bekapcsolja a feliratokat, ha az alapértelmezett hangsáv idegen nyelvű.';

  @override
  String get subtitleModeForcedDescription =>
      'Csak azokat a feliratokat tölti be, amelyek kifejezetten a kényszerített (forced) metaadat-jelölővel vannak ellátva.';

  @override
  String get subtitleModeNoneDescription =>
      'Teljesen letiltja az automatikus feliratbetöltést.';

  @override
  String get fallbackSubtitleLanguage => 'Tartalék feliratnyelv';

  @override
  String get subtitleStream => 'Felirat-adatfolyam';

  @override
  String get subtitlePreviewText => 'A gyors barna róka átugrik a lusta kutyán';

  @override
  String get verticalOffset => 'Függőleges eltolás';

  @override
  String get pgsDirectPlay => 'PGS közvetlen lejátszás';

  @override
  String get directPlayPgsSubtitles => 'PGS-feliratok közvetlen lejátszása';

  @override
  String get assSsaDirectPlay => 'ASS/SSA közvetlen lejátszás';

  @override
  String get directPlayAssSsaSubtitles =>
      'ASS/SSA-feliratok közvetlen lejátszása';

  @override
  String get white => 'Fehér';

  @override
  String get black => 'Fekete';

  @override
  String get yellow => 'Sárga';

  @override
  String get green => 'Zöld';

  @override
  String get cyan => 'Cián';

  @override
  String get red => 'Piros';

  @override
  String get transparent => 'Átlátszó';

  @override
  String get semiTransparentBlack => 'Félig átlátszó fekete';

  @override
  String get semiTransparentWhite => 'Félig áttetsző fehér';

  @override
  String get lightGray => 'Világosszürke';

  @override
  String get darkGray => 'Sötétszürke';

  @override
  String get blue => 'Kék';

  @override
  String get magenta => 'Magenta';

  @override
  String get global => 'Globális';

  @override
  String get desktop => 'Asztali';

  @override
  String get mobile => 'Mobil';

  @override
  String get tv => 'TV';

  @override
  String loadedProfileSettings(String profile) {
    return 'A(z) $profile profil beállításai betöltve.';
  }

  @override
  String failedToLoadProfileSettings(String profile) {
    return 'Nem sikerült betölteni a(z) $profile profil beállításait.';
  }

  @override
  String syncedSettingsToProfile(String profile) {
    return 'Helyi beállítások szinkronizálva a(z) $profile profillal.';
  }

  @override
  String get syncing => 'Szinkronizálás...';

  @override
  String resetProfileTitle(String profile) {
    return '$profile visszaállítása?';
  }

  @override
  String resetProfileDescription(String profile) {
    return 'Ez törli $profile profilját a szerverről, és visszaállítja az összes szinkronizált beállítást az alapértelmezett értékére ezen az eszközön.';
  }

  @override
  String get resetGlobalProfileDescription =>
      'Ez törli az összes mentett profilt a szerverről, és visszaállítja az összes szinkronizált beállítást az alapértelmezett értékére ezen az eszközön.';

  @override
  String profileReset(String profile) {
    return '$profile profiljának visszaállítása az alapértelmezett beállításokra.';
  }

  @override
  String get resetRatingsTitle => 'Értékelések visszaállítása?';

  @override
  String get resetRatingsDescription =>
      'Ez visszaállítja az értékelések összes beállítását az alapértelmezett értékére, beleértve a megjelenített forrásokat és azok sorrendjét is.';

  @override
  String get ratingsReset => 'Az értékelések visszaállítva az alapértékekre.';

  @override
  String failedToResetProfile(String profile) {
    return 'Nem sikerült visszaállítani a profilt: $profile.';
  }

  @override
  String get profileSyncHidden => 'A profilszinkronizálás elrejtve';

  @override
  String get enablePluginSyncDescription =>
      'A profilvezérlők megjelenítéséhez engedélyezd a szerver beépülőmodul-szinkronizálását a beépülő modulok beállításaiban.';

  @override
  String get quality => 'Minőség';

  @override
  String get defaultDownloadQuality => 'Alapértelmezett letöltési minőség';

  @override
  String get network => 'Hálózat';

  @override
  String get wifiOnlyDownloads => 'Csak WiFi letöltések';

  @override
  String get tvOfflineDownloads => 'Offline letöltések engedélyezése';

  @override
  String get tvOfflineDownloadsSubtitle =>
      'Letöltési lehetőségek mutatása az elemek adatlapján';

  @override
  String get reportDownloadsActivity => 'Letöltések megjelenítése a szerveren';

  @override
  String get reportDownloadsActivitySubtitle =>
      'A szerver adminisztrátora láthatja az átkódolt letöltéseidet az irányítópulton';

  @override
  String get onlyDownloadOnWifi => 'Csak Wi-Fi-hálózaton töltsd le';

  @override
  String get storage => 'Tárhely';

  @override
  String get storageUsed => 'Használt tárhely';

  @override
  String get manage => 'Kezelés';

  @override
  String get calculating => 'Számítás...';

  @override
  String get downloadLocation => 'Letöltés helye';

  @override
  String get defaultLabel => 'Alapértelmezett';

  @override
  String get sdCard => 'SD-kártya';

  @override
  String get downloadLocationLimitedByAndroid =>
      'Az Android csak a saját mappáiba engedi írni a Moonfint, ezen az eszközön pedig nincs cserélhető tárhely. Kapcsold be fent a „Mentés a Letöltések mappába” opciót, hogy más alkalmazások is elérjék a letöltéseket.';

  @override
  String get saveToDownloadsFolder => 'Mentés a Letöltések mappába';

  @override
  String get downloadsVisibleToOtherApps =>
      'Letöltések/Moonfin – más alkalmazások számára látható';

  @override
  String get dangerZone => 'Veszélyzóna';

  @override
  String get clearAllDownloads => 'Minden letöltés törlése';

  @override
  String get original => 'Eredeti';

  @override
  String get changeDownloadLocation => 'Letöltési hely módosítása';

  @override
  String get changeDownloadLocationDescription =>
      'Az új letöltések a kiválasztott mappába kerülnek. A meglévő letöltések a jelenlegi helyükön maradnak, és a Tárhely beállításai között kezelhetők.';

  @override
  String get confirm => 'Megerősítés';

  @override
  String get cannotWriteToFolder =>
      'Nem lehet írni a kiválasztott mappába. Kérlek, válassz másik helyet, vagy adj tárhely-engedélyeket.';

  @override
  String get saveToDownloadsFolderQuestion => 'Mentés a Letöltések mappába?';

  @override
  String get saveToDownloadsFolderDescription =>
      'A letöltött médiát a rendszer a Letöltések/Moonfin mappába menti az eszközödön. Ezeket a fájlokat más alkalmazások is láthatják, például a galéria vagy a zenelejátszó.\n\nA meglévő letöltések a jelenlegi helyükön maradnak.';

  @override
  String get transcodingTimeRemainingUnavailable =>
      'Átkódolás: a hátralévő idő nem elérhető';

  @override
  String get enable => 'Engedélyezés';

  @override
  String get clearAllDownloadsWarning =>
      'Ezzel törlöd az összes letöltött médiát, és a művelet nem vonható vissza.';

  @override
  String get clearAll => 'Összes törlése';

  @override
  String get navigationStyle => 'Navigációs stílus';

  @override
  String get topBar => 'Felső sáv';

  @override
  String get leftSidebar => 'Bal oldalsáv';

  @override
  String get showShuffleButton => 'Véletlenszerű lejátszás gomb megjelenítése';

  @override
  String get showGenresButton => 'Műfajok gomb megjelenítése';

  @override
  String get showFavoritesButton => 'Kedvencek gomb megjelenítése';

  @override
  String get showLiveTvButton => 'Élő TV gomb megjelenítése';

  @override
  String get showDownloadsButton => 'Letöltések gomb megjelenítése';

  @override
  String get showLibrariesInButton =>
      'Könyvtárak megjelenítése az eszköztárban';

  @override
  String get showLibrariesIndividually => 'Könyvtárak külön megjelenítése';

  @override
  String get showLibrariesIndividuallySubtitle =>
      'Minden könyvtár külön gombként jelenik meg a navigációs sávban a Könyvtárak menü helyett';

  @override
  String get navbarAlwaysExpanded =>
      'Navigációs sáv címkéinek folyamatos kibontása';

  @override
  String get showSeerrButton => 'Seerr gomb megjelenítése';

  @override
  String get navbarOpacity => 'Navigációs sáv átlátszósága';

  @override
  String get navbarColor => 'Navigációs sáv színe';

  @override
  String get mediaBarOverlayColor => 'Átfedés színe';

  @override
  String get mediaBarOverlayOpacity => 'Átfedés átlátszatlansága';

  @override
  String get gray => 'Szürke';

  @override
  String get darkBlue => 'Sötétkék';

  @override
  String get purple => 'Lila';

  @override
  String get teal => 'Kékeszöld';

  @override
  String get navy => 'Tengerészkék';

  @override
  String get charcoal => 'Grafitszürke';

  @override
  String get brown => 'Barna';

  @override
  String get darkRed => 'Sötétvörös';

  @override
  String get darkGreen => 'Sötétzöld';

  @override
  String get slate => 'Palaszürke';

  @override
  String get indigo => 'Indigó';

  @override
  String get libraryDisplay => 'Könyvtári megjelenítés';

  @override
  String get posterLabel => 'Poszter';

  @override
  String get thumbnailLabel => 'Miniatűr';

  @override
  String get bannerLabel => 'Bannerkép';

  @override
  String get overridePerLibrarySettings =>
      'Könyvtáronkénti beállítások felülbírálása';

  @override
  String get applyImageTypeToAllLibraries =>
      'Képtípus alkalmazása az összes könyvtárra';

  @override
  String get multiServerLibraries => 'Többszerveres könyvtárak';

  @override
  String get showLibrariesFromAllServers =>
      'Az összes csatlakoztatott szerver könyvtárainak megjelenítése';

  @override
  String get mergeLibrariesByType => 'Film- és sorozatkönyvtárak egyesítése';

  @override
  String get mergeLibrariesByTypeDescription =>
      'Többszerveres könyvtárak esetén minden szerverről egyetlen „Filmek” és egyetlen „Sorozatok” könyvtár jelenik meg. A több szerveren is tárolt címek csak egyszer szerepelnek.';

  @override
  String mergedServerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count szerveren',
    );
    return '$_temp0';
  }

  @override
  String mergedCopiesNotChanged(String servers) {
    return 'Nem módosult: $servers';
  }

  @override
  String get recentlyAddedAndReleased => 'Nemrég hozzáadott és megjelent';

  @override
  String get hideWatchedInRecentRows => 'Megtekintettek elrejtése';

  @override
  String get hideWatchedInRecentRowsDescription =>
      'Elrejti a megtekintett tartalmakat a Nemrég hozzáadott és a Nemrég megjelent főoldali sorokból.';

  @override
  String get mergeRecentRowsByType =>
      'Legutóbbi sorok összevonása típus szerint';

  @override
  String get mergeRecentRowsByTypeDescription =>
      'Azonos típusú könyvtárak összevonása a „Nemrég hozzáadott” és a „Nemrég megjelent” főoldali sorokban.';

  @override
  String get libraryView => 'Könyvtári nézet';

  @override
  String get libraryStyle => 'Videókönyvtár stílusa';

  @override
  String get libraryStyleDescription =>
      'A „Klasszikus” az eredeti, ikongombos fejléc. A „Modern” egy sávban jeleníti meg a keresést, valamint a szöveges rendezési, csoportosítási és szűrési gombokat. A „Dokkolt” egy oldalsó panelre helyezi a vezérlőket és a betűket.';

  @override
  String get libraryStyleDescriptionPhone =>
      'A „Klasszikus” az eredeti, ikongombos fejléc. A „Modern” szöveges rendezési, csoportosítási és szűrési gombokat ad a keresés alá. A „Dokkolt” a képernyő alján lévő sávban tartja a vezérlőket.';

  @override
  String get libraryStyleClassic => 'Klasszikus';

  @override
  String get libraryStyleModern => 'Modern';

  @override
  String get libraryStyleDocked => 'Rögzített';

  @override
  String get bookLibraryStyle => 'Könyvkönyvtár stílusa';

  @override
  String get bookLibraryStyleDescription =>
      'A Klasszikus az eredeti polcokat mutatja egy kiemelt cím alatt. Az Olvasószoba nagy kártyákon emeli ki az éppen olvasott könyveket. A Könyvesbolt rácsos nézetben jeleníti meg a teljes könyvtárat.';

  @override
  String get bookLibraryStyleClassic => 'Klasszikus';

  @override
  String get bookLibraryStyleReadingRoom => 'Olvasószoba';

  @override
  String get bookLibraryStyleBookstore => 'Könyvesbolt';

  @override
  String get musicLibraryStyle => 'Zenei könyvtár stílusa';

  @override
  String get musicLibraryStyleDescription =>
      'A Klasszikus az eredeti sorokat jeleníti meg a „Folytasd, ahol abbahagytad” kártya alatt. A Gyorselérés a legutóbbi albumok és lejátszási listák rácsával indul. A Magával ragadó az éppen hallgatott albummal nyit.';

  @override
  String get musicLibraryStyleClassic => 'Klasszikus';

  @override
  String get musicLibraryStyleQuickAccess => 'Gyorselérés';

  @override
  String get musicLibraryStyleImmersive => 'Magával ragadó';

  @override
  String get jumpBackIn => 'Hallgatás folytatása';

  @override
  String get yourPlaylists => 'Lejátszási listáid';

  @override
  String get fromThisAlbum => 'Erről az albumról';

  @override
  String get searchMusic => 'Zene keresése';

  @override
  String bookSeriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sorozat',
      one: '1 sorozat',
    );
    return '$_temp0';
  }

  @override
  String bookInProgressCount(int count) {
    return '$count folyamatban';
  }

  @override
  String bookBrowseAllTitles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Az összes cím böngészése ($count)',
      one: '1 cím böngészése',
    );
    return '$_temp0';
  }

  @override
  String get searchBooks => 'Könyvek keresése';

  @override
  String get libraryShowLabel => 'Megjelenítés';

  @override
  String get libraryAToZ => 'A–Z';

  @override
  String get libraryJumpToLetter => 'Ugrás betűhöz';

  @override
  String get groupItemsIntoCollections =>
      'Elemek csoportosítása gyűjteményekbe';

  @override
  String get hideCollectionAssociatedItems =>
      'Gyűjteményekhez társított könyvtári elemek elrejtése a könyvtárak böngészése közben';

  @override
  String get groupItemsIntoCollectionsDialogTitle =>
      'Könyvtárcsoportosítási értesítés';

  @override
  String get groupItemsIntoCollectionsDialogMessage =>
      'A beállítás használatához győződj meg róla, hogy a „Filmek csoportosítása gyűjteményekbe” és/vagy „Sorozatok csoportosítása gyűjteményekbe” könyvtári beállítások engedélyezve vannak a könyvtárad megjelenítési beállításai között a Jellyfin vagy Emby szervereden.';

  @override
  String get libraryVisibility => 'Könyvtár láthatósága';

  @override
  String get libraryVisibilityDescription =>
      'A kezdőlap láthatóságának váltása könyvtáronként. A módosítások életbe lépéséhez indítsd újra a Moonfin alkalmazást.';

  @override
  String get showInNavigation => 'Megjelenítés a navigációban';

  @override
  String get showInLatestMedia =>
      'Megjelenítés a legutóbb hozzáadott/megjelent médiában';

  @override
  String get libraryOrder => 'Könyvtárak sorrendje';

  @override
  String get libraryOrderSubtitle => 'Állítsd be a könyvtáraid sorrendjét';

  @override
  String get libraryOrderDescription =>
      'A könyvtáraid ebben a sorrendben jelennek meg a Saját média szakaszban, a nemrég hozzáadott sorokban és a navigációs sávon. A sorrendet a szerverfiókod tárolja, így más alkalmazások is ezt használják, amelyekbe bejelentkezel.';

  @override
  String get libraryOrderTvHint =>
      'Nyomd meg a bal vagy jobb iránygombot a kiemelt könyvtár mozgatásához.';

  @override
  String get libraryOrderSaveFailed =>
      'Nem sikerült menteni a könyvtárak sorrendjét';

  @override
  String get sourceLibraries => 'Forráskönyvtárak';

  @override
  String get sourceCollections => 'Forrásgyűjtemények';

  @override
  String get excludedGenres => 'Kizárt műfajok';

  @override
  String get selectAll => 'Összes kijelölése';

  @override
  String itemsSelected(int count) {
    return '$count kiválasztva';
  }

  @override
  String get mediaBar => 'Médiasáv';

  @override
  String get mediaSources => 'Médiaforrások';

  @override
  String get behavior => 'Viselkedés';

  @override
  String get seconds => 'másodperc';

  @override
  String get mediaBarMode => 'Médiasáv stílusa';

  @override
  String get mediaBarModeDescription =>
      'Válassz a különböző médiasáv-stílusok közül, vagy kapcsold ki a médiasávot';

  @override
  String get peekHomeRows => 'Főoldali sorok részleges mutatása';

  @override
  String get peekHomeRowsDescription =>
      'Az első sor felső felének megjelenítése a médiasáv alján';

  @override
  String get mediaBarModeMoonfin => 'Moonfin';

  @override
  String get mediaBarModeMakd => 'MakD';

  @override
  String get mediaBarModeOff => 'Ki';

  @override
  String get mediaBarModeBookshelf => 'Könyvespolc';

  @override
  String get mediaBarModeGallery => 'Galéria';

  @override
  String get mediaBarModeBanner => 'Bannerkép';

  @override
  String get mediaBarModeAya => 'Aya';

  @override
  String get enableMediaBar => 'Médiasáv engedélyezése';

  @override
  String get showFeaturedContentSlideshow =>
      'Kiemelt tartalom diavetítésének megjelenítése a kezdőlapon';

  @override
  String get contentType => 'Tartalom típusa';

  @override
  String get mediaBarSourceType => 'Forrás';

  @override
  String get mediaBarSourceRandom => 'Véletlenszerű';

  @override
  String get mediaBarSortOrder => 'Rendezési sorrend';

  @override
  String get mediaBarSortOrderDescription =>
      'A kiválasztott médiasáv-diák megjelenítési sorrendje';

  @override
  String get mediaBarSortDefault => 'Forrás alapértelmezése';

  @override
  String get mediaBarSortRandom => 'Véletlenszerű';

  @override
  String get mediaBarSortDateAddedNewest => 'Hozzáadás dátuma (legújabb elöl)';

  @override
  String get mediaBarSortDateAddedOldest =>
      'Hozzáadás dátuma (legrégebbi elöl)';

  @override
  String get mediaBarSortReleaseDateNewest =>
      'Megjelenés dátuma (legújabb elöl)';

  @override
  String get mediaBarSortReleaseDateOldest =>
      'Megjelenés dátuma (legrégebbi elöl)';

  @override
  String get mediaBarNewReleaseBanner => 'Új megjelenések bannere';

  @override
  String get mediaBarNewReleaseDaysDescription =>
      'Mennyi ideig számít újnak egy epizód a megjelenése után.';

  @override
  String get mediaBarNewSeries => 'Új sorozat';

  @override
  String get mediaBarNewSeason => 'Új évad';

  @override
  String get mediaBarNewEpisode => 'Új epizód';

  @override
  String get mediaBarNewEpisodes => 'Új epizódok';

  @override
  String get mediaBarNewMovie => 'Új film';

  @override
  String get mediaBarNewReleasesSection => 'Új megjelenések';

  @override
  String get mediaBarSourceNewReleasesAll => 'Új megjelenések';

  @override
  String get mediaBarNewReleaseBannerAllDescription =>
      'Új sorozatok, évadok, epizódok és filmek megjelölése.';

  @override
  String get mediaBarNewReleaseKinds => 'Címkék';

  @override
  String get mediaBarNewEpisodeDays => 'Új epizód időszaka';

  @override
  String get mediaBarNewMovieDays => 'Új film időszaka';

  @override
  String get mediaBarNewMovieDaysDescription =>
      'Mennyi ideig számít újnak egy film a megjelenése után. A mozifilmek gyakran csak jóval a premier után kerülnek fel a szerverekre, ezért adj meg hosszabb időszakot, mint az epizódoknál.';

  @override
  String get mediaBarNewMovieDetail => 'Szlogen megjelenítése';

  @override
  String get mediaBarNewMovieDetailDescription =>
      'Az „Új film” címke alatt a film szlogenje is megjelenik. Ha nincs ilyen, a címke önmagában marad.';

  @override
  String get mediaBarFollowedFirst => 'Követett sorozatok elöl';

  @override
  String get mediaBarFollowedFirstDescription =>
      'Az elkezdett vagy kedvencnek jelölt sorozatok kerülnek előre.';

  @override
  String get moviesAndTvShows => 'Filmek és tévéműsorok';

  @override
  String get moviesOnly => 'Csak filmek';

  @override
  String get tvShowsOnly => 'Csak tévéműsorok';

  @override
  String get itemCount => 'Tételszám';

  @override
  String get noneSelected => 'Nincs kiválasztva';

  @override
  String get noneExcluded => 'Egyik sem kizárt';

  @override
  String get autoAdvance => 'Automatikus előrelépés';

  @override
  String get autoAdvanceSlides => 'Automatikus ugrás a következő diára';

  @override
  String get autoAdvanceInterval => 'Automatikus előrelépés időköze';

  @override
  String get trailerPreview => 'Előzetes előnézet';

  @override
  String get autoPlayTrailers =>
      'Előzetesek automatikus lejátszása a médiasávon 3 másodperc után';

  @override
  String get trailerAudio => 'Előzetesek hangja';

  @override
  String get enableTrailerAudio =>
      'Előzetesek hangjának engedélyezése a médiasávban';

  @override
  String get trailerVolume => 'Előzetesek hangereje';

  @override
  String get trailerVolumeDescription => 'A médiasáv előzeteseinek hangereje';

  @override
  String get trailerCaptions => 'Előzetesek feliratai';

  @override
  String get trailerCaptionsDescription =>
      'Feliratok megjelenítése a YouTube-előzeteseken';

  @override
  String get episodePreview => 'Epizód-előnézet';

  @override
  String get mediaPreview => 'Média előnézet';

  @override
  String get episodePreviewDescription =>
      'Játssz le egy 30 másodperces beágyazott előnézetet fókuszált, lebegtetett vagy hosszan lenyomott kártyákon';

  @override
  String get mediaPreviewDescription =>
      'Játssz le egy 30 másodperces beágyazott előnézetet fókuszált, lebegtetett vagy hosszan lenyomott kártyákon';

  @override
  String get previewAudio => 'Hang előnézete';

  @override
  String get enablePreviewAudio =>
      'Hang engedélyezése az előzetes és az epizód előnézetéhez';

  @override
  String get previewVolume => 'Előnézet hangereje';

  @override
  String get previewVolumeDescription =>
      'A kártyákon megjelenő médiaelőnézetek hangereje';

  @override
  String get latestMedia => 'Legutóbb hozzáadott média';

  @override
  String get recentlyReleased => 'Nemrég megjelent';

  @override
  String get recentlyReleasedSeriesType =>
      'Nemrég megjelent sorozatok rendezése';

  @override
  String get recentlyReleasedSeriesTypeDescription =>
      'A „Nemrég megjelent sorozatok” főoldali sorok rendezése a sorozat, a legújabb évad vagy a legutóbbi epizód sugárzási dátuma alapján';

  @override
  String get myMedia => 'Saját médiám';

  @override
  String get myMediaSmall => 'Saját médiám (kicsi)';

  @override
  String get continueWatching => 'Folytatás';

  @override
  String get resumeAudio => 'Hang folytatása';

  @override
  String get resumeBooks => 'Könyvek folytatása';

  @override
  String get activeRecordings => 'Aktív felvételek';

  @override
  String get playlists => 'Lejátszási listák';

  @override
  String get liveTV => 'Élő TV';

  @override
  String get favoriteChannels => 'Kedvenc csatornák';

  @override
  String get resetToDefaults => 'Alapértelmezett értékek visszaállítása';

  @override
  String get homeRowPosterSize => 'Kezdősor posztermérete';

  @override
  String get configureImageTypeForEachRow =>
      'Állítsd be a képtípust minden engedélyezett kezdősorhoz';

  @override
  String get mergeContinueWatchingAndNextUp =>
      'A „Folytatás” és a „Következő” egyesítése';

  @override
  String get combineBothRows =>
      'Mindkét sor egyesítése egyetlen kezdőlapszakaszba';

  @override
  String get continueWatchingDefaultAction => 'Alapértelmezett művelet';

  @override
  String get continueWatchingDefaultActionDescription =>
      'A Megtekintés folytatása vagy a Következő egyik elemének kiválasztásakor végrehajtott művelet';

  @override
  String get goToDetailsScreen => 'Részletek megnyitása';

  @override
  String get playImmediately => 'Azonnali lejátszás';

  @override
  String get nextUpMaxDays => 'Max. napok száma a Következő sorban';

  @override
  String get nextUpMaxDaysDescription =>
      'Mennyi ideig maradjon a sorozat a Következő sorban az utolsó megtekintés után';

  @override
  String daysValue(int days) {
    return '$days nap';
  }

  @override
  String get fullScreenRows => 'Kibontott kezdőképernyő-sorok';

  @override
  String get fullScreenRowsDescription =>
      'Korlátozd a kezdőképernyő sorait képernyőnként 1 sorra';

  @override
  String get homeRowsPadding => 'Sorok térköze';

  @override
  String get homeRowsPaddingDescription =>
      'A főoldali sorok közötti térköz testreszabása';

  @override
  String get homeRowsPaddingClassic => 'Klasszikus sorok térköze';

  @override
  String get homeRowsPaddingModern => 'Modern sorok térköze';

  @override
  String get homeRowsGenresAndStudios => 'Műfajok és stúdiók';

  @override
  String get homeRowsExternalLists => 'Külső listák';

  @override
  String get homeRowsStreamingServices => 'Streamingszolgáltatások';

  @override
  String get perRowSettings => 'Soronkénti beállítások';

  @override
  String get autoLogin => 'Automatikus bejelentkezés';

  @override
  String get lastUser => 'Utolsó felhasználó';

  @override
  String get currentUser => 'Jelenlegi felhasználó';

  @override
  String get alwaysAuthenticate => 'Hitelesítés megkövetelése mindig';

  @override
  String get requirePasswordWithToken => 'Jelszó kérése tárolt token esetén is';

  @override
  String get confirmExit => 'Kilépés megerősítése';

  @override
  String get showConfirmationBeforeExiting =>
      'Megerősítés megjelenítése kilépés előtt';

  @override
  String get blockContentWithRatings =>
      'A következő besorolású tartalom letiltása:';

  @override
  String get noContentRatingsFound =>
      'Ezen a szerveren még nem található tartalombesorolás.';

  @override
  String get couldNotLoadServerRatings =>
      'Nem sikerült betölteni a szerver értékeléseit. Csak a mentett értékelések megjelenítése.';

  @override
  String get couldNotRefreshRatings =>
      'Nem sikerült frissíteni az értékeléseket a szerverről. Mentett értékelések megjelenítése.';

  @override
  String get enablePinCode => 'PIN-kód engedélyezése';

  @override
  String get pinSynced => 'PIN szinkronizálva';

  @override
  String get pinResetFailed =>
      'A szerveren tárolt PIN-kód törlése nem sikerült. Ha továbbra is be van állítva, kérd meg a szerver adminisztrátorát, hogy távolítsa el.';

  @override
  String get requirePinToAccess => 'A fiók eléréséhez PIN-kód szükséges';

  @override
  String get changePin => 'PIN módosítása';

  @override
  String get setNewPinCode => 'Új PIN-kód beállítása';

  @override
  String get removePin => 'PIN-kód eltávolítása';

  @override
  String get removePinProtection => 'PIN-kódos védelem eltávolítása';

  @override
  String get screensaver => 'Képernyővédő';

  @override
  String get inAppScreensaver => 'Alkalmazáson belüli képernyővédő';

  @override
  String get enableBuiltInScreensaver =>
      'Engedélyezd a beépített képernyővédőt';

  @override
  String get mode => 'Mód';

  @override
  String get libraryArt => 'Könyvtári borítóképek';

  @override
  String get logo => 'Logó';

  @override
  String get clock => 'Óra';

  @override
  String get timeout => 'Időtúllépés';

  @override
  String minutesShort(int minutes) {
    return '$minutes perc';
  }

  @override
  String get dimmingLevel => 'Tompítási szint';

  @override
  String get screensaverDuringAudio =>
      'Megjelenítés zene és hangoskönyvek alatt';

  @override
  String get screensaverDuringAudioDescription =>
      'Engedélyezi a képernyővédő elindulását hanglejátszás közben, hogy a borítókép ne maradjon órákig a képernyőn.';

  @override
  String get sleepAfterIdle => 'TV elalvása ennyi idő után';

  @override
  String get sleepAfterIdleDescriptionAndroid =>
      'Ennyi idő tétlenség után bezárja a Moonfin alkalmazást, hogy a TV saját képernyővédője és elalváskapcsolója átvehesse az irányítást. A szüneteltetett lejátszást előbb leállítja, így megmarad a folytatási pont.';

  @override
  String get sleepAfterIdleDescriptionAppleTv =>
      'Ennyi gombnyomás nélküli idő után átadja a képernyőt az Apple TV saját képernyővédőjének és alvási beállításainak. A Moonfin nyitva marad, így ott folytathatod, ahol abbahagytad.';

  @override
  String get maxAgeRating => 'Maximális korhatár';

  @override
  String get any => 'Bármilyen';

  @override
  String agePlusValue(int age) {
    return '$age+';
  }

  @override
  String get requireAgeRating => 'Korhatár-besorolás szükséges';

  @override
  String get onlyShowRatedContent =>
      'Csak a besorolással rendelkező tartalmak megjelenítése';

  @override
  String get displayClockDuringScreensaver =>
      'Óra megjelenítése képernyővédő közben';

  @override
  String get clockModeStatic => 'Statikus';

  @override
  String get clockModeBouncing => 'Pattogó';

  @override
  String get screensaverGeneralSettings => 'Általános beállítások';

  @override
  String get screensaverVisualComponents => 'Vizuális elemek';

  @override
  String get screensaverLibraryContent => 'Könyvtári tartalom';

  @override
  String get screensaverBackdrop => 'Háttérkép';

  @override
  String get screensaverBackdropBlack => 'Fekete';

  @override
  String get screensaverBackdropMoonfin => 'Moonfin';

  @override
  String get screensaverBackdropCalm => 'Nyugodt';

  @override
  String get screensaverBackdropNeonPulse => 'Neon Pulse';

  @override
  String get screensaverBackdropAurora => 'Sarki fény';

  @override
  String get screensaverAdditionalComponent => 'Kiegészítő elem';

  @override
  String get screensaverComponentMoonfinLogo => 'Moonfin logo';

  @override
  String get screensaverComponentRunner => 'Futó';

  @override
  String get screensaverComponentMovement => 'Elem mozgása';

  @override
  String get screensaverComponentPosition => 'Elem pozíciója';

  @override
  String get screensaverComponentSize => 'Elem mérete';

  @override
  String get screensaverSourceLibrariesDefault => 'Összes (alapértelmezett)';

  @override
  String get rottenTomatoesCritics => 'Rotten Tomatoes (kritikusok)';

  @override
  String get rottenTomatoesAudience => 'Rotten Tomatoes (közönség)';

  @override
  String get imdb => 'IMDb';

  @override
  String get tmdb => 'TMDB';

  @override
  String get metacritic => 'Metacritic';

  @override
  String get metacriticUser => 'Metacritic (felhasználó)';

  @override
  String get trakt => 'Trakt';

  @override
  String get letterboxd => 'Letterboxd';

  @override
  String get myAnimeList => 'MyAnimeList';

  @override
  String get aniList => 'AniList';

  @override
  String get communityRating => 'Közösségi értékelés';

  @override
  String get ratings => 'Értékelések';

  @override
  String get additionalRatings => 'További értékelések';

  @override
  String get mdblistWatchingNow => 'Most nézik az MDBList-en';

  @override
  String watchingNowWatchersCount(int count) {
    return '$count néző';
  }

  @override
  String watchingNowLiveSummary(String users, String movies, String shows) {
    return '$users néző most · $movies film · $shows sorozat';
  }

  @override
  String watchingNowLiveSummaryToday(
    String users,
    String movies,
    String shows,
  ) {
    return '$users néző ma · $movies film · $shows sorozat';
  }

  @override
  String get showMdbListAndTmdbRatings =>
      'MDBList és TMDB értékelések megjelenítése';

  @override
  String get ratingLabels => 'Értékelési címkék';

  @override
  String get showLabelsNextToIcons =>
      'Címkék megjelenítése az értékelési ikonok mellett';

  @override
  String get ratingBadges => 'Értékelési jelvények';

  @override
  String get showDecorativeBadges =>
      'Díszítő jelvények megjelenítése az értékelések mögött';

  @override
  String get episodeRatings => 'Az epizódok értékelései';

  @override
  String get showRatingsOnEpisodes =>
      'Az egyes epizódok értékeléseinek megjelenítése';

  @override
  String get ratingSources => 'Értékelési források';

  @override
  String get ratingSourcesDescription =>
      'Az alkalmazásban megjelenő értékelési források engedélyezése és átrendezése';

  @override
  String get pluginDetected => 'Beépülő modul észlelve';

  @override
  String get pluginNotDetected => 'Beépülő modul nem észlelhető';

  @override
  String get pluginNotDetectedDescription =>
      'A szerver beépülő modul jelenleg nem észlelhető. A helyi beállítások továbbra is a mentett értékeket vagy a beépített alapértelmezett értékeket használják.';

  @override
  String get moonbaseAddress => 'Moonbase címe';

  @override
  String get pluginConnected => 'Csatlakoztatva';

  @override
  String pluginConnectedVersion(String version) {
    return 'Csatlakoztatva, verzió: $version';
  }

  @override
  String get pluginSyncOn => 'Szinkronizálás bekapcsolva';

  @override
  String get pluginSyncOff => 'Szinkronizálás kikapcsolva';

  @override
  String get syncProfileDescription =>
      'Ez az eszköz a kiválasztott profillal szinkronizál, amíg egy másikat nem választasz.';

  @override
  String get profileAppliesEverywhere => 'Mindenhol érvényes';

  @override
  String get profileOverridesGlobal => 'Felülírja a globális beállítást';

  @override
  String get profileThisDevice => 'Ez az eszköz';

  @override
  String get profileLoad => 'Betöltés';

  @override
  String get profileLoadSubtitle => 'A szerverről erre az eszközre';

  @override
  String get profileSaveSubtitle => 'Erről az eszközről a szerverre';

  @override
  String resetNamedProfile(String profile) {
    return 'Profil visszaállítása: $profile';
  }

  @override
  String get recentRequests => 'Legutóbbi kérések';

  @override
  String get recentlyAdded => 'Nemrég hozzáadva';

  @override
  String get trending => 'Felkapott';

  @override
  String get popularMovies => 'Népszerű filmek';

  @override
  String get movieGenres => 'Filmműfajok';

  @override
  String get upcomingMovies => 'Közelgő filmek';

  @override
  String get studios => 'Stúdiók';

  @override
  String get popularSeries => 'Népszerű sorozatok';

  @override
  String get seriesGenres => 'Sorozatműfajok';

  @override
  String get upcomingSeries => 'Közelgő sorozatok';

  @override
  String get networks => 'Tévéadók';

  @override
  String get tags => 'Címkék';

  @override
  String get genresAndTags => 'Műfajok és címkék';

  @override
  String get seerrDiscoveryRows => 'Seerr felfedezési sorok';

  @override
  String get seerrDiscoverSliders => 'Seerr Felfedezés-csúszkák';

  @override
  String get yourWatchlist => 'Megtekintési listád';

  @override
  String get resetRowsToDefaults =>
      'A sorok visszaállítása az alapértelmezett értékekre';

  @override
  String get enableSeerr => 'Seerr engedélyezése';

  @override
  String get showSeerrInNavigation =>
      'Seerr megjelenítése a navigációban (szerver beépülő modul szükséges)';

  @override
  String get seerrUnavailable =>
      'Nem érhető el, mert a szerver beépülő modul Seerr-támogatása le van tiltva.';

  @override
  String get nsfwFilter => 'NSFW-szűrő';

  @override
  String get hideAdultContent =>
      'A felnőtteknek szánt tartalom elrejtése a találatok között';

  @override
  String get showMissingCollectionItems =>
      'Hiányzó gyűjteményelemek megjelenítése';

  @override
  String get showMissingCollectionItemsDesc =>
      'Hiányzó elemek megjelenítése a gyűjteményoldalakon';

  @override
  String get showSeerrAvailabilityBadges =>
      'Seerr-elérhetőségi jelvények megjelenítése';

  @override
  String get showSeerrAvailabilityBadgesDescription =>
      'A Seerr-állapot megjelenítése a posztereken és az évadoknál az egész alkalmazásban';

  @override
  String get seerrBadgeStyle => 'Jelvény stílusa';

  @override
  String get seerrBadgeStyleDescription =>
      'A jelvény a Seerr állapotpontját egy sarokba helyezi. A banner a poszter tetején jeleníti meg az állapotot.';

  @override
  String get seerrBadgeStyleBadge => 'Jelvény';

  @override
  String get seerrNotificationsSection => 'Értesítések';

  @override
  String get seerrNotifyNewRequestsTitle => 'Értesítések új kérésekről';

  @override
  String get seerrNotifyNewRequestsSubtitle =>
      'Értesíts, ha valaki kérést küld be';

  @override
  String get seerrNotifyLibraryAddedTitle => 'Kérések frissítései';

  @override
  String get seerrNotifyLibraryAddedSubtitle =>
      'Jóváhagyva, elutasítva és hozzáadva a könyvtáradhoz';

  @override
  String get seerrNotifyIssuesTitle => 'Problémafrissítések';

  @override
  String get seerrNotifyIssuesSubtitle =>
      'Új problémák, válaszok és megoldások';

  @override
  String get seerrNotifyNewMediaTitle => 'Új tartalom hozzáadva';

  @override
  String get seerrNotifyNewMediaSubtitle =>
      'Bármilyen új tartalom a szerver könyvtárában';

  @override
  String get seerrTestNotification => 'Tesztértesítés küldése';

  @override
  String get seerrTestNotificationDesc =>
      'Alkalmazáson belüli és háttérbeli push értesítések ellenőrzése';

  @override
  String seerrTestNotificationSentBody(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString eszközre',
      one: '1 eszközre',
    );
    return 'Kiküldve $_temp0.';
  }

  @override
  String get seerrTestNotificationPushDisabled =>
      'Alkalmazáson belüli értesítés elküldve. A push értesítések nincsenek engedélyezve a szerveren.';

  @override
  String get seerrTestNotificationFailed =>
      'Nem sikerült elküldeni a tesztértesítést';

  @override
  String get seerrPushServerStatus => 'Szerveroldali push';

  @override
  String get seerrPushDeviceStatus => 'Eszközoldali push';

  @override
  String get seerrPushDeviceRegistered => 'Regisztrálva';

  @override
  String get seerrPushDeviceNotRegistered => 'Nincs regisztrálva';

  @override
  String get notificationsTitle => 'Értesítések';

  @override
  String get notificationsSettingsSubtitle =>
      'Szerverértesítések, csendes időszak és előzmények';

  @override
  String get notificationsSeerrLink =>
      'Válaszd ki, milyen kérési, hibajelentési és könyvtárértesítéseket szeretnél kapni';

  @override
  String get notificationsLibrarySection => 'Könyvtár';

  @override
  String get notificationsNewEpisodes => 'Új epizódok';

  @override
  String get notificationsNewEpisodesDescription =>
      'A filmekről mindig kapsz értesítést. Ide azok a sorozatok tartoznak, amelyeket kedvencnek jelöltél vagy már elkezdtél.';

  @override
  String get notificationsNewEpisodesAll => 'Minden sorozat';

  @override
  String get notificationsNewEpisodesWatching =>
      'Csak a sorozatok, amiket nézek';

  @override
  String get notificationsRecordings => 'Felvételek';

  @override
  String get notificationsRecordingsSubtitle =>
      'Amikor egy ütemezett felvétel befejeződik vagy meghiúsul';

  @override
  String get notificationsOtherSection => 'Egyéb';

  @override
  String get quietHours => 'Csendes időszak';

  @override
  String get quietHoursSubtitle =>
      'Telefonos értesítések visszatartása és egyetlen összefoglaló küldése az időszak végén';

  @override
  String get quietHoursStart => 'Kezdés';

  @override
  String get quietHoursEnd => 'Befejezés';

  @override
  String get notificationHistory => 'Értesítési előzmények';

  @override
  String notificationHistoryUnread(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString olvasatlan',
      one: '1 olvasatlan',
      zero: 'Nincs olvasatlan',
    );
    return '$_temp0';
  }

  @override
  String get notificationHistoryEmpty => 'Még nincsenek értesítések';

  @override
  String testNotificationSent(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString eszközre',
      one: '1 eszközre',
    );
    return 'Elküldve $_temp0.';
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
          '$countString eszköz már nincs regisztrálva, ezért eltávolítottuk.',
      one: '1 eszköz már nincs regisztrálva, ezért eltávolítottuk.',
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
      other: '$countString eszközt nem sikerült elérni.',
      one: '1 eszközt nem sikerült elérni.',
    );
    return '$_temp0';
  }

  @override
  String get testNotificationNoDevices =>
      'Alkalmazáson belüli értesítés elküldve. Nincs push értesítésre regisztrált eszköz.';

  @override
  String get notificationChannelGeneral => 'Általános';

  @override
  String get notificationChannelRequests => 'Új kérések';

  @override
  String get notificationChannelRequestUpdates => 'Kérések frissítései';

  @override
  String get notificationChannelIssues => 'Problémák';

  @override
  String get notificationChannelNewMedia => 'Új tartalmak';

  @override
  String get notificationChannelReminders => 'Emlékeztetők';

  @override
  String get notificationChannelMessages => 'Szerverüzenetek';

  @override
  String get notificationChannelWatchParty => 'Közös vetítések';

  @override
  String get notificationChannelRecordings => 'Felvételek';

  @override
  String loggedInAs(String username) {
    return 'Bejelentkezve mint: $username';
  }

  @override
  String get discoverRows => 'Seerr felfedezési oldal';

  @override
  String get discoverRowsDescriptionPlugin =>
      'Engedélyezd a Seerr főoldalán megjelenő sorokat. Húzd őket az átrendezéshez. Az egyedi sorrend szinkronizálódik a Moonbase-zel.';

  @override
  String get discoverRowsDescription =>
      'Engedélyezd a Seerr főoldalán megjelenő sorokat. Húzd őket az átrendezéshez. Az egyedi sorrend szinkronizálódik a Moonbase-zel.';

  @override
  String get enabled => 'Engedélyezve';

  @override
  String get hidden => 'Rejtett';

  @override
  String get aboutTitle => 'Névjegy';

  @override
  String versionValue(String version) {
    return 'Verzió $version';
  }

  @override
  String get openSourceLicenses => 'Nyílt forráskódú licencek';

  @override
  String get sourceCode => 'Forráskód';

  @override
  String get sourceCodeUrl => 'https://github.com/Moonfin-Client/Moonfin-Core';

  @override
  String get checkForUpdatesNow => 'Frissítések keresése most';

  @override
  String get checksLatestDesktopRelease =>
      'Ellenőrzi a platform legújabb asztali kiadását';

  @override
  String get youAreUpToDate => 'Naprakész vagy.';

  @override
  String get couldNotCheckForUpdates =>
      'Jelenleg nem sikerült ellenőrizni a frissítéseket.';

  @override
  String get noCompatibleUpdate =>
      'Nem található kompatibilis frissítési csomag ehhez a platformhoz.';

  @override
  String get updateChecksNotSupported =>
      'A frissítések ellenőrzése nem támogatott ezen a platformon.';

  @override
  String get updateNotificationsDisabled =>
      'A frissítési értesítések le vannak tiltva.';

  @override
  String get pleaseWaitBeforeChecking =>
      'Kérlek, várj, mielőtt újra ellenőriznéd.';

  @override
  String get latestUpdateAlreadyShown => 'A legutóbbi frissítés már megjelent.';

  @override
  String get updateAvailable => 'Frissítés elérhető.';

  @override
  String updateAvailableVersion(String version) {
    return 'Frissítés érhető el: v$version';
  }

  @override
  String get updateNotifications => 'Frissítési értesítések';

  @override
  String get showWhenUpdatesAvailable =>
      'Megjelenítés, ha van elérhető frissítés';

  @override
  String updateAvailableTitle(String version) {
    return 'v$version elérhető';
  }

  @override
  String get readReleaseNotes => 'Kiadási megjegyzések megtekintése';

  @override
  String get downloadingUpdate => 'Frissítés letöltése...';

  @override
  String get updateDownloadFailed =>
      'Nem sikerült letölteni a frissítést. Kérlek, próbáld újra.';

  @override
  String get openReleasesPage => 'Kiadások oldalának megnyitása';

  @override
  String get navigation => 'Navigáció';

  @override
  String get watchedIndicatorsBackdrops => 'Megtekintett jelzők, hátterek';

  @override
  String get focusColorWatchedIndicatorsBackdrops =>
      'Fókuszszín, megtekintett jelzők, hátterek';

  @override
  String get navbarStyleToolbarAppearance =>
      'Navigációs stílus, eszköztár gombjai, megjelenés';

  @override
  String get featuredContentAppearance => 'Kiemelt tartalom, megjelenés';

  @override
  String gbValue(String value) {
    return '$value GB';
  }

  @override
  String mbValue(int value) {
    return '$value MB';
  }

  @override
  String get imageCacheLimit => 'Képgyorsítótár korlátja';

  @override
  String get clearImageCache => 'Képgyorsítótár törlése';

  @override
  String get imageCacheCleared => 'Képgyorsítótár törölve';

  @override
  String get clear => 'Törlés';

  @override
  String get browse => 'Tallózás';

  @override
  String get noResults => 'Nincs eredmény';

  @override
  String get seerrAvailableStatus => 'Elérhető';

  @override
  String get seerrRequestedStatus => 'Kért';

  @override
  String get seerrDownloading => 'Letöltés';

  @override
  String seerrDownloadingSize(String done, String total) {
    return 'Letöltés · $done / $total';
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
    return 'Letöltés · $percent%';
  }

  @override
  String get seerrImportingStatus => 'Importálás';

  @override
  String get seerrWaitingForImport => 'Letöltve, importálásra vár';

  @override
  String get seerrDownloadStalled => 'Elakadt';

  @override
  String get seerrDownloadFailed => 'Sikertelen letöltés';

  @override
  String get seerrImportBlocked => 'Importálás blokkolva';

  @override
  String get seerrNotFoundYet => 'Még nincs találat';

  @override
  String get seerrSearchingIndexers => 'Keresés az indexerekben';

  @override
  String seerrNotFoundYetSearched(String when) {
    return 'Még nem található · utolsó keresés: $when';
  }

  @override
  String get seerrNotAvailableYet => 'Még nem elérhető';

  @override
  String seerrAvailableOn(String date) {
    return 'Elérhető: $date';
  }

  @override
  String seerrNextEpisodeOn(String date) {
    return 'Következő epizód: $date';
  }

  @override
  String get seerrGetDifferentRelease => 'Másik kiadás keresése';

  @override
  String seerrGetDifferentReleaseConfirm(String service, String release) {
    return 'A(z) $service eltávolítja a letöltőkliensből a(z) $release kiadást, letiltja, hogy ne töltődjön le újra, és másik kiadást keres.';
  }

  @override
  String seerrGetDifferentReleaseDone(String service) {
    return 'Eltávolítva. A(z) $service másik kiadást keres.';
  }

  @override
  String get seerrGetDifferentReleaseFailed =>
      'Nem sikerült eltávolítani a letöltést';

  @override
  String itemsCount(int count) {
    return '$count elem';
  }

  @override
  String get seerrSettings => 'Seerr-beállítások';

  @override
  String get requestMore => 'Továbbiak igénylése';

  @override
  String get requestMore4k => 'Továbbiak kérése 4K-ban';

  @override
  String get request => 'Igénylés';

  @override
  String get request4k => 'Igénylés 4K-ban';

  @override
  String get requested4k => '4K kérve';

  @override
  String get cancelRequest => 'Igénylés visszavonása';

  @override
  String get cancelRequest4k => '4K-kérés visszavonása';

  @override
  String get playInMoonfin => 'Lejátszás a Moonfinben';

  @override
  String get requestedByLabel => 'Kérte';

  @override
  String requestedByName(String name) {
    return 'Igényelte: $name';
  }

  @override
  String get manageRequests => 'Kérések kezelése';

  @override
  String get watchlist => 'Megtekintési lista';

  @override
  String get onWatchlist => 'A megtekintési listán';

  @override
  String get approve => 'Jóváhagyás';

  @override
  String get declineAction => 'Elutasítás';

  @override
  String get similar => 'Hasonló';

  @override
  String get recommendations => 'Ajánlások';

  @override
  String cancelRequestForTitle(String title) {
    return 'Visszavonod a(z) „$title” igénylését?';
  }

  @override
  String cancelCountRequestsForTitle(int count, String title) {
    return 'Visszavonod a(z) „$title” $count igénylését?';
  }

  @override
  String get keep => 'Megtartás';

  @override
  String get removeRequest => 'Kérés eltávolítása';

  @override
  String removeFailedRequestForTitle(String title) {
    return 'A sikertelen kérésed törölve lesz: „$title”. Később újra kérheted.';
  }

  @override
  String get removeFailedRequestRefused =>
      'A kérést nem sikerült eltávolítani. Újrapróbálták, vagy egy része megérkezett.';

  @override
  String removeOthersFailedRequestForTitle(String title, String name) {
    return 'A sikertelen kérés törölve lesz: „$title” (kérő: $name). Később újra kérheti.';
  }

  @override
  String get removeFailedRequestError =>
      'Nem sikerült eltávolítani a kérést. Próbáld újra.';

  @override
  String get itemNotFoundInLibrary =>
      'Az elem nem található a Moonfin-könyvtáradban';

  @override
  String get errorSearchingLibrary => 'Hiba a könyvtár keresése közben';

  @override
  String budgetAmount(String amount) {
    return 'Költségvetés: \$$amount';
  }

  @override
  String revenueAmount(String amount) {
    return 'Bevétel: \$$amount';
  }

  @override
  String seasonsCount(int count, String label) {
    return '$count $label';
  }

  @override
  String requestSeriesOrMovie(String type) {
    return '$type igénylése';
  }

  @override
  String requestSeriesOrMovie4k(String type) {
    return 'Kérés 4K minőségben: $type';
  }

  @override
  String get submitRequest => 'Igénylés elküldése';

  @override
  String get allSeasons => 'Minden évad';

  @override
  String get seerrSeriesContinuing =>
      'A sorozat folytatódik · A jövőbeli évadok kérhetők';

  @override
  String get seerrSeriesMatchDescription =>
      'Nem sikerült automatikusan párosítani ezt a sorozatot. Válaszd ki a megfelelőt alább.';

  @override
  String get seerrSeriesNoMatch =>
      'Nem találtunk egyezést ehhez a sorozathoz, ezért nem kérhető.';

  @override
  String get seerrSeriesMatchFailed =>
      'A Sonarr nem talált egyezést ehhez a sorozathoz, vagy nem volt elérhető. Próbáld újra, vagy ellenőrizd a sorozatot a Seerr felületén.';

  @override
  String get advancedOptions => 'Speciális beállítások';

  @override
  String get noServiceServersConfigured =>
      'Nincsenek konfigurálva szervizszerverek';

  @override
  String get server => 'Szerver';

  @override
  String get qualityProfile => 'Minőségi profil';

  @override
  String get rootFolder => 'Gyökérmappa';

  @override
  String get showMore => 'Továbbiak megjelenítése';

  @override
  String get appearances => 'Szereplések';

  @override
  String get crewSection => 'Stáb';

  @override
  String get noRequests => 'Nincsenek kérések';

  @override
  String get pendingStatus => 'Függőben lévő';

  @override
  String get declinedStatus => 'Elutasítva';

  @override
  String get partiallyAvailable => 'Részben elérhető';

  @override
  String get downloadingStatus => 'Letöltés';

  @override
  String get approvedStatus => 'Jóváhagyott';

  @override
  String get notRequestedStatus => 'Nem kért';

  @override
  String get blocklistedStatus => 'Blokklistán';

  @override
  String get deletedStatus => 'Törölve';

  @override
  String get failedStatus => 'Sikertelen';

  @override
  String get processingStatus => 'Feldolgozás';

  @override
  String modifiedByName(String name) {
    return 'Módosította: $name';
  }

  @override
  String get completedStatus => 'Elkészült';

  @override
  String get requestErrorDuplicate => 'Ezt a címet már igényelték';

  @override
  String get requestErrorQuota => 'Elérted az igénylési korlátot';

  @override
  String get requestErrorBlocklisted => 'Ez a cím tiltólistás';

  @override
  String get requestErrorNoSeasons => 'Nem maradt igényelhető évad';

  @override
  String get requestErrorPermission =>
      'Nincs jogosultságod ehhez az igényléshez';

  @override
  String get seerrRequestsTitle => 'Igénylések';

  @override
  String get seerrIssuesTitle => 'Problémák';

  @override
  String get sortNewest => 'Legújabb';

  @override
  String get sortLastModified => 'Legutóbbi módosítás';

  @override
  String get noIssues => 'Nincsenek problémák';

  @override
  String movieQuotaRemaining(int remaining, int limit) {
    return 'Még $remaining filmigénylés maradt a(z) $limit-ből';
  }

  @override
  String seasonQuotaRemaining(int remaining, int limit) {
    return 'Még $remaining évadigénylés maradt a(z) $limit-ből';
  }

  @override
  String partOfCollectionName(String name) {
    return 'A(z) $name része';
  }

  @override
  String get viewCollection => 'Gyűjtemény megtekintése';

  @override
  String get requestCollection => 'Gyűjtemény igénylése';

  @override
  String requestMoviesCount(int count) {
    return '$count film igénylése';
  }

  @override
  String requestingProgress(int current, int total) {
    return '$current / $total igénylése...';
  }

  @override
  String requestedMoviesCount(int count) {
    return 'Sikeresen igényeltél $count filmet';
  }

  @override
  String requestedMoviesPartial(int ok, int total) {
    return 'Sikeresen igényeltél $ok filmet a(z) $total-ből';
  }

  @override
  String get reportIssue => 'Probléma bejelentése';

  @override
  String get issueTypeVideo => 'Videó';

  @override
  String get issueTypeAudio => 'Hang';

  @override
  String get issueTypeMetadata => 'Adatok vagy képek';

  @override
  String get issueTypeVersion => 'Hibás verzió vagy kiadás';

  @override
  String get issueDetailsOptional => 'Részletek (nem kötelező)';

  @override
  String get issueDetailsRequiredHint =>
      'Írd le a problémát az „Egyéb” kategóriás bejelentéshez.';

  @override
  String issueDetailsTooLong(int max) {
    return 'Legfeljebb $max karaktert adj meg.';
  }

  @override
  String get issueReportPrivate =>
      'A bejelentésedet csak te és az adminok látjátok.';

  @override
  String get issueReportSharedWithTracker =>
      'A bejelentésedet a Silo felületén csak te és az adminok látjátok. A neveddel együtt az adminok által használt hibakövetőbe is elküldjük.';

  @override
  String get issueReported => 'Probléma bejelentve';

  @override
  String get issueStatusDismissed => 'Elvetve';

  @override
  String issueReportCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bejelentés',
      one: '1 bejelentés',
    );
    return '$_temp0';
  }

  @override
  String reportedByNameAndOthers(String name, int count) {
    return 'Bejelentette: $name és még $count fő';
  }

  @override
  String get issueCommentSharedWithTracker =>
      'A hozzászólásokat a szerver adminjai által használt hibakövetőbe is elküldjük.';

  @override
  String get withdrawIssueAction => 'Hibajelentés visszavonása';

  @override
  String get withdrawIssueConfirm =>
      'Visszavonod ezt a hibajelentést? A jelentésed és a hozzászólásaid törlődnek.';

  @override
  String get deleteSiloIssueConfirm =>
      'Törlöd ezt a hibajelentést? A jelentések és az idővonal törlődnek. A hibakövetőben szereplő másolat megmarad.';

  @override
  String get issueReportDisabled =>
      'A problémabejelentés ki van kapcsolva ezen a szerveren.';

  @override
  String get issueReportUnavailable =>
      'Ez a tartalom már nem érhető el számodra.';

  @override
  String get issueReportQuota =>
      'Túl sok nyitott bejelentésed van. Újakat akkor küldhetsz, ha néhányat megoldanak.';

  @override
  String get issueReportLater =>
      'Most nem tudsz több problémát bejelenteni. Próbáld újra később.';

  @override
  String get issueReportFailed =>
      'Nem sikerült bejelenteni a problémát. Próbáld újra.';

  @override
  String get issueActionFailed =>
      'Nem sikerült frissíteni a bejelentést. Próbáld újra.';

  @override
  String get whatsWrong => 'Mi a probléma?';

  @override
  String get allEpisodes => 'Összes epizód';

  @override
  String get episode => 'Epizód';

  @override
  String get openStatus => 'Nyitott';

  @override
  String get resolvedStatus => 'Megoldott';

  @override
  String get resolveAction => 'Megoldás';

  @override
  String get reopenAction => 'Újranyitás';

  @override
  String reportedByName(String name) {
    return 'Bejelentette: $name';
  }

  @override
  String commentsCount(int count) {
    return '$count hozzászólás';
  }

  @override
  String get addComment => 'Hozzászólás hozzáadása';

  @override
  String get deleteIssueConfirm => 'Törlöd ezt a problémát?';

  @override
  String get submitReport => 'Jelentés elküldése';

  @override
  String get tmdbScore => 'TMDB pontszám';

  @override
  String get releaseDateLabel => 'Megjelenés dátuma';

  @override
  String get firstAirDateLabel => 'Első adás';

  @override
  String get revenueLabel => 'Bevétel';

  @override
  String get runtimeLabel => 'Futásidő';

  @override
  String get budgetLabel => 'Költségvetés';

  @override
  String get originalLanguageLabel => 'Eredeti nyelv';

  @override
  String get seasonsLabel => 'Évadok';

  @override
  String get episodesLabel => 'Epizódok';

  @override
  String get access => 'Hozzáférés';

  @override
  String get add => 'Hozzáadás';

  @override
  String get address => 'Cím';

  @override
  String get analytics => 'Analitika';

  @override
  String get catalog => 'Katalógus';

  @override
  String get content => 'Tartalom';

  @override
  String get copy => 'Másolás';

  @override
  String get create => 'Létrehozás';

  @override
  String get disable => 'Letiltás';

  @override
  String get done => 'Kész';

  @override
  String get edit => 'Szerkesztés';

  @override
  String get encoding => 'Kódolás';

  @override
  String get error => 'Hiba';

  @override
  String get forward => 'Előre';

  @override
  String get general => 'Általános';

  @override
  String get go => 'Mehet';

  @override
  String get install => 'Telepítés';

  @override
  String get installed => 'Telepítve';

  @override
  String get interval => 'Intervallum';

  @override
  String get name => 'Név';

  @override
  String get networking => 'Hálózat';

  @override
  String get next => 'Következő';

  @override
  String get path => 'Útvonal';

  @override
  String get paused => 'Szüneteltetve';

  @override
  String get permissions => 'Engedélyek';

  @override
  String get processing => 'Feldolgozás';

  @override
  String get profile => 'Profil';

  @override
  String get provider => 'Szolgáltató';

  @override
  String get refresh => 'Frissítés';

  @override
  String get remote => 'Távoli';

  @override
  String get rename => 'Átnevezés';

  @override
  String get revoke => 'Visszavonás';

  @override
  String get role => 'Szerep';

  @override
  String get root => 'Gyökér';

  @override
  String get run => 'Futtatás';

  @override
  String get search => 'Keresés';

  @override
  String get select => 'Kiválasztás';

  @override
  String get send => 'Elküld';

  @override
  String get sessions => 'Munkamenetek';

  @override
  String get set => 'Készlet';

  @override
  String get status => 'Állapot';

  @override
  String get stop => 'Leállítás';

  @override
  String get streaming => 'Streamelés';

  @override
  String get time => 'Idő';

  @override
  String get trickplay => 'Trickplay';

  @override
  String get uninstall => 'Eltávolítás';

  @override
  String get up => 'Fel';

  @override
  String get update => 'Frissítés';

  @override
  String get upload => 'Feltöltés';

  @override
  String get unmute => 'Némítás feloldása';

  @override
  String get mute => 'Némítás';

  @override
  String get branding => 'Arculat';

  @override
  String get adminDrawerDashboard => 'Irányítópult';

  @override
  String get adminDrawerAnalytics => 'Analitika';

  @override
  String get adminDrawerSettings => 'Beállítások';

  @override
  String get adminDrawerBranding => 'Arculat';

  @override
  String get adminDrawerUsers => 'Felhasználók';

  @override
  String get adminDrawerLibraries => 'Könyvtárak';

  @override
  String get adminDrawerDisplay => 'Megjelenítés';

  @override
  String get adminDrawerMetadata => 'Metaadatok';

  @override
  String get adminDrawerNfo => 'NFO-beállítások';

  @override
  String get adminDrawerTranscoding => 'Átkódolás';

  @override
  String get adminDrawerResume => 'Folytatás';

  @override
  String get adminDrawerStreaming => 'Streamelés';

  @override
  String get adminDrawerTrickplay => 'Trickplay';

  @override
  String get adminDrawerDevices => 'Eszközök';

  @override
  String get adminDrawerActivity => 'Tevékenység';

  @override
  String get adminDrawerNetworking => 'Hálózat';

  @override
  String get adminDrawerApiKeys => 'API-kulcsok';

  @override
  String get adminDrawerBackups => 'Biztonsági mentések';

  @override
  String get adminDrawerLogs => 'Naplók';

  @override
  String get adminDrawerScheduledTasks => 'Ütemezett feladatok';

  @override
  String get adminDrawerPlugins => 'Beépülő modulok';

  @override
  String get adminDrawerRepositories => 'Adattárak';

  @override
  String get adminDrawerLiveTv => 'Élő TV';

  @override
  String get adminExitTooltip => 'Kilépés az adminisztrációból';

  @override
  String get adminPremiereNoteLiveTv =>
      'Az Élő TV használatához Emby Premiere szükséges. Enélkül a szerver nem importál csatornákat és nem rögzít semmit.';

  @override
  String get adminPremiereNoteBackups =>
      'A Backup & Restore használatához a próbaidőszak lejárta után Emby Premiere szükséges.';

  @override
  String get adminGeneralRunAtStartup => 'Szerver futtatása indításkor';

  @override
  String get adminGeneralLaunchWebApp =>
      'Webes alkalmazás megnyitása böngészőben a szerver indulásakor';

  @override
  String get adminGeneralBannerText => 'Főoldali banner szövege';

  @override
  String get adminGeneralBannerTextHelp =>
      'Minden felhasználó főoldalán megjelenik';

  @override
  String get adminGeneralSectionMaintenance => 'Karbantartási mód';

  @override
  String get adminGeneralMaintenanceMode =>
      'Szerver karbantartási módba állítása';

  @override
  String get adminGeneralMaintenanceModeHelp =>
      'A felhasználók csak a karbantartási üzenetet látják.';

  @override
  String get adminGeneralMaintenanceMessage => 'Karbantartási üzenet';

  @override
  String get adminGeneralMaintenanceMessageHelp =>
      'Üresen hagyva minden felhasználó a saját nyelvén látja az általános üzenetet.';

  @override
  String get adminGeneralSectionUpdates => 'Automatikus frissítések';

  @override
  String get adminGeneralAutoUpdate => 'Szerver automatikus frissítése';

  @override
  String get adminGeneralAutoRestart =>
      'Automatikus újraindítás a frissítések alkalmazásához';

  @override
  String get adminGeneralAutoRestartHelp =>
      'A szerver csak akkor indul újra, ha nincs aktív felhasználó.';

  @override
  String adminTaskTriggerSystemEvent(String event) {
    return 'Rendszeresemény után ($event)';
  }

  @override
  String get adminPluginNeedsPremiere =>
      'A 14 napos ingyenes próbaidőszak után Emby Premiere szükséges';

  @override
  String get adminEmbyBackupsHelp =>
      'Az Emby a Backup & Restore bővítménnyel készít biztonsági mentést.';

  @override
  String get adminEmbyBackupsNoPlugin =>
      'A Backup & Restore bővítmény nincs telepítve. A szerver biztonsági mentéséhez telepítsd a bővítménykatalógusból.';

  @override
  String get adminEmbyBackupNow => 'Biztonsági mentés most';

  @override
  String get adminEmbyFullBackup => 'Teljes biztonsági mentés';

  @override
  String get adminEmbyLightBackups => 'Adatbázis-mentések';

  @override
  String adminEmbyBackupServerVersion(String version) {
    return 'Emby $version';
  }

  @override
  String adminEmbyRestoreConfirm(String name) {
    return 'Biztosan visszaállítod: $name? Ez lecseréli a szerver könyvtárait, beállításait, felhasználóit és jelszavait, a művelet végén pedig a szerver leáll. Előfordulhat, hogy manuálisan kell újra elindítanod.';
  }

  @override
  String get adminEmbyRestoreServerId => 'Szerverazonosító visszaállítása';

  @override
  String get adminEmbyRestoreServerIdHelp =>
      'Kapcsold ki, ha ugyanazt a biztonsági mentést több szerverre állítod vissza.';

  @override
  String get adminEmbyRestoreShuttingDown =>
      'A visszaállítás kész, a szerver leáll. Ha nem indul újra magától, indítsd el manuálisan.';

  @override
  String get adminHiddenRemotely =>
      'Elrejtés a bejelentkezési képernyőkön távoli kapcsolódáskor';

  @override
  String get adminHiddenFromUnusedDevices =>
      'Elrejtés a bejelentkezési képernyőkön azokon az eszközökön, amelyeken még nem jelentkezett be';

  @override
  String get adminSimultaneousStreamLimitHelp =>
      'Korlátozza, hogy a felhasználó egyszerre hány videót játszhat le.';

  @override
  String get adminUnlimited => 'Korlátlan';

  @override
  String get adminAutoRemoteQuality => 'Automatikus távoli minőség (Mbps)';

  @override
  String get adminAutoRemoteQualityHelp =>
      'Távoli kapcsolat esetén használatos, ha a lejátszó automatikus minőségre van állítva. Hagyd üresen az automatikus felismeréshez.';

  @override
  String get adminAllowCameraUpload => 'Kamerafeltöltés engedélyezése';

  @override
  String get adminAllowSubtitleDownloading => 'Feliratletöltés engedélyezése';

  @override
  String get adminAllowMediaConversion => 'Médiakonvertálás engedélyezése';

  @override
  String get adminAllowSyncTranscoding =>
      'Átkódolást igénylő letöltések engedélyezése';

  @override
  String get adminAllowSharingPersonalItems =>
      'Lejátszási listák megosztásának engedélyezése más felhasználókkal';

  @override
  String get adminAllowPreferenceAccess =>
      'Saját jelszó és profilkép módosításának engedélyezése';

  @override
  String get adminTagMode => 'Címkemód';

  @override
  String get adminEmbyConnect => 'Emby Connect';

  @override
  String get adminEmbyConnectUser =>
      'Emby Connect-felhasználónév vagy e-mail-cím';

  @override
  String get adminEmbyConnectHelp =>
      'Lehetővé teszi, hogy a felhasználó bármelyik Emby-alkalmazásból bejelentkezzen a szervercím ismerete nélkül.';

  @override
  String get adminEmbyConnectLink => 'Összekapcsolás';

  @override
  String get adminEmbyConnectUnlink => 'Leválasztás';

  @override
  String get adminEmbyConnectLinked => 'Összekapcsolva az Emby Connect-fiókkal';

  @override
  String get adminEmbyConnectPending =>
      'Meghívó elküldve. Az összekapcsolás az elfogadás után jön létre.';

  @override
  String get adminEmbyConnectUnlinked => 'Emby Connect-kapcsolat eltávolítva';

  @override
  String get adminEmbyConnectNotFound =>
      'Nincs ilyen felhasználónévvel vagy e-mail-címmel rendelkező Emby Connect-fiók.';

  @override
  String get adminLibImportPlaylists => 'Lejátszásilista-fájlok importálása';

  @override
  String get adminLibExcludeFromSearch => 'Kizárás a globális keresésből';

  @override
  String get adminLibForcedSubtitlesOnly =>
      'Csak kényszerített feliratok letöltése';

  @override
  String get adminLibImportCollections =>
      'Gyűjtemények importálása metaadat-letöltőkből';

  @override
  String get adminLibThumbnailInterval => 'Előnézeti bélyegképek időköze';

  @override
  String adminLibThumbnailEverySeconds(int count) {
    return '$count másodpercenként';
  }

  @override
  String get adminLibThumbnailAtChapters => 'Fejezetjelölőknél';

  @override
  String get adminLibSaveThumbnailsWithMedia =>
      'Előnézeti bélyegképek mentése a médiamappákba';

  @override
  String get adminLibrarySectionMarkers => 'Bevezetőjelölők';

  @override
  String get adminLibIntroDetection => 'Bevezetők felismerése';

  @override
  String get adminLibIntroDetectionDuringScan =>
      'Bevezetők felismerése a könyvtár beolvasása közben';

  @override
  String get adminProviderEmbyGuide => 'Emby műsorújság-adatok';

  @override
  String get adminLiveTvEmbyGuideSelectLineup =>
      'Válassz csatornakiosztást. Ha egy sem jelenik meg, ellenőrizd az irányítószámot. A csatornakiosztásokhoz Emby Premiere szükséges.';

  @override
  String get adminLiveTvWakeServer => 'Szerver felébresztése felvételekhez';

  @override
  String get adminDrawerLiveTvChannels => 'Élő TV-csatornák';

  @override
  String get adminPageDescLiveTvChannels =>
      'Csatornák be- és kikapcsolása, valamint sorrendjük beállítása';

  @override
  String get adminLiveTvChannelsEmpty =>
      'Még nincsenek csatornák. Miután beállítottál egy tunert, és a szerver importálta a csatornáit, itt jelennek meg.';

  @override
  String get adminTranscodingHwaAdvanced => 'Speciális';

  @override
  String get adminTranscodingHwaHelp =>
      'A Haladó módban kiválaszthatod és sorrendbe állíthatod a hardveres kodekeket.';

  @override
  String get adminTranscodingHwDecoders =>
      'Előnyben részesített hardveres dekódolók';

  @override
  String get adminTranscodingHwEncoders =>
      'Előnyben részesített hardveres kódolók';

  @override
  String get adminTranscodingTempPathHelp =>
      'Az átkódoló munkafájljainak helye. Hagyd üresen a szerver adatmappájának használatához.';

  @override
  String get adminTranscodingThrottleHelp =>
      'Lelassítja az átkódolást, ha elég adat került a pufferbe, így csökkenti a CPU-használatot.';

  @override
  String get adminTranscodingDownmixHelp =>
      'Megemeli a hangerőt a hang lekeverésekor. Az 1 az eredeti hangerőt tartja meg.';

  @override
  String get adminTranscodingFontExtraction =>
      'Betűtípusok menet közbeni kinyerésének engedélyezése';

  @override
  String get adminTranscodingMaxResolution => 'Maximális átkódolási felbontás';

  @override
  String get adminTranscodingMaxResolutionHelp =>
      'Minden átkódolásra érvényes korlát, függetlenül attól, milyen minőséget kér az alkalmazás.';

  @override
  String get adminTranscodingToneMapSoftware =>
      'Tónusleképezés szoftveres átkódolásnál';

  @override
  String get adminTranscodingToneMapHardware =>
      'Tónusleképezés hardveres átkódolásnál';

  @override
  String get adminTranscodingToneMapHelp =>
      'Megakadályozza, hogy a HDR-videók sötétnek és fakónak tűnjenek átkódoláskor.';

  @override
  String get adminNetworkingLocalAddress => 'Helyi IP-cím';

  @override
  String get adminNetworkingLocalAddressHelp =>
      'Az alkalmazásoknak megadott helyi szervercím. Hagyd üresen az automatikus felismeréshez.';

  @override
  String get adminNetworkingBehindProxy => 'A HTTPS-t fordított proxy kezeli';

  @override
  String get adminNetworkingExternalDomain => 'Külső domain';

  @override
  String get adminNetworkingExternalDomainHelp =>
      'Domain vagy dinamikus DNS-név távoli kapcsolatokhoz, protokoll és port nélkül. Egyéni tanúsítványhoz szükséges.';

  @override
  String get adminNetworkingUpnp => 'Automatikus portleképezés engedélyezése';

  @override
  String get adminNetworkingUpnpHelp =>
      'Megpróbálja a nyilvános portot a helyi portra leképezni UPnP segítségével. Egyes routerek nem támogatják.';

  @override
  String get adminNetworkingProxyHeaders =>
      'Proxyfejlécek kiolvasása a klienscímekhez';

  @override
  String get adminNetworkingProxyHeadersHelp =>
      'Az egyes kliensek címének meghatározásához olyan fejléceket használ, mint az X-Forwarded-For. Csak fordított proxy mögött kapcsold be.';

  @override
  String get adminNetworkingProxyHeadersRemote =>
      'Csak akkor, ha távoli címeket tartalmaznak';

  @override
  String get adminNetworkingIpv4Only => 'IPv4 használata kimenő kérésekhez';

  @override
  String get adminNetworkingIpv4OnlyHelp =>
      'Akkor hasznos, ha a metaadat-szolgáltatók és más szolgáltatások nem érhetők el IPv6-on.';

  @override
  String get adminOnePerLine => 'Soronként egy';

  @override
  String get adminStreamingStreamLimit =>
      'Egyidejű videóstreamek maximális száma';

  @override
  String get adminStreamingStreamLimitHelp =>
      'Hány videó játszható le egyszerre a szerveren. A 0 azt jelenti, hogy nincs korlát.';

  @override
  String get adminSyncJobsConversions => 'Konvertálási feladatok';

  @override
  String get adminSyncJobsDownloads => 'Letöltési feladatok';

  @override
  String get adminSyncJobsEmpty => 'Nincs feladat';

  @override
  String get adminSyncJobCancel => 'Feladat megszakítása';

  @override
  String adminSyncJobCancelConfirm(String name) {
    return 'Megszakítod a feladatot ($name), és eltávolítod a listáról?';
  }

  @override
  String get adminSyncJobConverting => 'Konvertálás';

  @override
  String get adminSyncJobReady => 'Átvitelre kész';

  @override
  String get adminSyncJobTransferring => 'Átvitel';

  @override
  String get adminSyncJobCompletedWithError => 'Hibákkal befejezve';

  @override
  String adminSyncJobItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elem',
      one: '1 elem',
    );
    return '$_temp0';
  }

  @override
  String get adminDrawerDatabase => 'Adatbázis';

  @override
  String get adminPageDescDatabase => 'Gyorsítótár mérete és karbantartása';

  @override
  String get adminDatabaseWarning =>
      'Ezek haladó beállítások. Hagyd őket az alapértelmezett értéken, hacsak nincs okod megváltoztatni őket.';

  @override
  String get adminDatabaseCacheSize => 'Adatbázis-gyorsítótár mérete (MB)';

  @override
  String get adminDatabaseCacheSizeHelp =>
      'Az egyes adatbázisfájlok memóriában tartott részének mérete. A nagyobb érték gyorsíthatja a szervert. Újraindítás után lép érvénybe.';

  @override
  String get adminDatabaseOptimize =>
      'Adatbázis optimalizálása a szerver leállásakor';

  @override
  String get adminDatabaseOptimizeHelp =>
      'Általában nem csinál semmit, de időnként futtat egy elemzést, amely segíti a szerver lekérdezéseit. A leállás így hosszabb ideig tarthat.';

  @override
  String get adminDatabaseAnalysisLimit => 'Elemzési sorkorlát';

  @override
  String get adminDatabaseAnalysisLimitHelp =>
      'Körülbelül hány sort olvas be az optimalizálás az egyes indexekből. A több sor jobb eredményt ad, de lassíthatja a leállást.';

  @override
  String get adminDatabaseVacuum =>
      'Adatbázis tömörítése a következő indításkor';

  @override
  String get adminDatabaseVacuumHelp =>
      'Újraépíti az adatbázisfájlt, hogy a lehető legkevesebb helyet foglalja el, ami javíthatja a teljesítményt. Futtatás közben a szerver nem használható, és nem mutat előrehaladást, ezért ne zárd be kényszerítve. Az indítás befejezése után automatikusan kikapcsol.';

  @override
  String get adminDrawerCinemaIntros => 'Mozis bevezetők';

  @override
  String get adminPageDescCinemaIntros =>
      'Előzetesek és bevezetők lejátszás előtt';

  @override
  String get adminCinemaIntrosPlayBefore => 'Bevezetők lejátszása ezek előtt';

  @override
  String get adminCinemaIntrosUpcoming =>
      'Új és hamarosan érkező filmek előzetesei';

  @override
  String get adminCinemaIntrosOlder => 'Régebbi filmek előzetesei';

  @override
  String get adminCinemaIntrosLibrary =>
      'A könyvtáraimban lévő filmek előzetesei';

  @override
  String get adminCinemaIntrosLibraryHelp =>
      'Helyi előzetesek beállítása szükséges.';

  @override
  String get adminCinemaIntrosCount => 'Lejátszandó előzetesek száma';

  @override
  String get adminCinemaIntrosParental => 'Intelligens szülői felügyelet';

  @override
  String get adminCinemaIntrosParentalHelp =>
      'Csak olyan előzeteseket választ, amelyek korhatár-besorolása megegyezik a nézett tartaloméval, vagy annál alacsonyabb.';

  @override
  String get adminCinemaIntrosUnwatchedOnly =>
      'Bevezetők lejátszása csak megtekintetlen tartalom előtt';

  @override
  String get adminCinemaIntrosSimilarOnly =>
      'Csak a nézett tartalomhoz hasonló előzetesek lejátszása';

  @override
  String get adminCinemaIntrosSimilarOnlyHelp =>
      'Közös műfajok, címkék, stúdiók és hasonlók alapján.';

  @override
  String get adminCinemaIntrosCustom => 'Egyéni bevezetők';

  @override
  String get adminCinemaIntrosCustomPath => 'Egyéni bevezetők mappája';

  @override
  String get adminCinemaIntrosCustomPathHelp =>
      'Videókat tartalmazó mappa. A rendszer véletlenszerűen kiválaszt egyet, és az előzetesek után lejátssza.';

  @override
  String get adminCinemaIntrosCodecPath => 'Kodekbevezetők mappája';

  @override
  String get adminCinemaIntrosCodecPathHelp =>
      'Videókat tartalmazó mappa. A főfilm előtt az a videó játszódik le, amelynek fájlneve egyezik a videókodekkel, a hangkodekkel, a hangprofillal vagy egy címkével.';

  @override
  String get adminDrawerDlna => 'DLNA';

  @override
  String get adminPageDescDlna => 'Play To és a DLNA-szerver';

  @override
  String get adminDlnaPlayTo => 'DLNA Play To engedélyezése';

  @override
  String get adminDlnaPlayToHelp =>
      'Az Emby megkeresheti a hálózatodon lévő eszközöket, és távolról vezérelheti őket.';

  @override
  String get adminDlnaServer => 'DLNA-szerver engedélyezése';

  @override
  String get adminDlnaServerHelp =>
      'Lehetővé teszi, hogy a szerver médiatartalmakat közvetítsen DLNA-eszközökre.';

  @override
  String get adminDlnaDefaultUser => 'Alapértelmezett felhasználó';

  @override
  String get adminDlnaDefaultUserHelp =>
      'Meghatározza, kinek a könyvtárait látják a csatlakoztatott eszközök. Egy eszközprofil ezt felülbírálhatja.';

  @override
  String get adminDlnaDebugLog => 'DLNA-hibakeresési naplózás engedélyezése';

  @override
  String get adminDlnaDebugLogHelp =>
      'Nagy méretű naplófájlokat hoz létre. Csak hibakereséshez kapcsold be.';

  @override
  String get adminDrawerCameraUpload => 'Kamerafeltöltés';

  @override
  String get adminPageDescCameraUpload =>
      'A telefonokról származó fotók mentési helye';

  @override
  String get adminCameraUploadPath => 'Kamerafeltöltési mappa';

  @override
  String get adminCameraUploadPathHelp =>
      'Hagyd üresen az alapértelmezett mappa használatához. Az egyéni mappát könyvtárként is hozzá kell adni.';

  @override
  String get adminCameraUploadSubfolders =>
      'Almappa létrehozása minden eszközhöz';

  @override
  String get adminDrawerConversions => 'Konvertálások';

  @override
  String get adminPageDescConversions =>
      'Konvertált médiatartalmak és letöltések';

  @override
  String get adminConversionsTempPath => 'Ideiglenes fájlok mappája';

  @override
  String get adminConversionsTempPathHelp =>
      'A médiatartalmak tárolási helye konvertálás közben.';

  @override
  String get adminConversionsFullSpeed => 'Konvertálás teljes sebességgel';

  @override
  String get adminConversionsFullSpeedHelp =>
      'A terhelés csökkentése érdekében a konvertálások alapértelmezetten lassan futnak.';

  @override
  String get adminDrawerPremiere => 'Emby Premiere';

  @override
  String get adminPageDescPremiere => 'Licencállapot és kulcs';

  @override
  String get adminPremiereActive => 'A Premiere aktív ezen a szerveren.';

  @override
  String get adminPremiereInactive =>
      'Ehhez a szerverhez nincs Premiere-kulcs beállítva.';

  @override
  String get adminPremiereKeyInvalid =>
      'Van beállított kulcs, de nem aktív. Lehet, hogy elgépelted, vagy lejárt.';

  @override
  String get adminPremiereCurrentKey => 'Jelenlegi kulcs';

  @override
  String get adminPremiereNewKey => 'Új kulcs';

  @override
  String get adminPremiereNewKeyHint =>
      'Illeszd be az Emby Premiere e-mailben kapott kulcsot.';

  @override
  String get adminPremiereSaveKey => 'Kulcs mentése';

  @override
  String get adminPremiereRemoveKey => 'Kulcs eltávolítása';

  @override
  String get adminPremiereKeyRejected =>
      'Az Emby elmentette a kulcsot, de nem fogadta el.';

  @override
  String get adminPremiereLoadFailed =>
      'Nem sikerült betölteni a Premiere állapotát';

  @override
  String get embyPremiereRequiredTitle => 'Emby Premiere szükséges';

  @override
  String get embyPremiereRequiredBody =>
      'Ehhez aktív Emby Premiere-előfizetés szükséges a szerveren.';

  @override
  String get embyPremiereRequiredSaveBody =>
      'Ehhez aktív Emby Premiere-előfizetés szükséges. Az Emby megőrzi a beállítást, de nem használja, amíg a Premiere nem aktív.';

  @override
  String get embyPremiereLearnMore => 'További információ';

  @override
  String get embyPremiereSaveAnyway => 'Mentés mindenképp';

  @override
  String get embyPremiereEnterKey => 'Kulcs megadása';

  @override
  String get adminPremiereNote =>
      'Emby Premiere szükséges hozzá. A szerver megőrzi ezt a beállítást, de nem használja, amíg a Premiere nem aktív.';

  @override
  String adminExternalIdLabel(String name) {
    return '$name azonosító';
  }

  @override
  String get adminExternalIdTypePerson => 'Személy';

  @override
  String get adminExternalIdTypeArtist => 'Előadó';

  @override
  String get adminExternalIdTypeAlbumArtist => 'Album előadója';

  @override
  String get adminExternalIdTypeOtherArtist => 'Egyéb előadó';

  @override
  String get adminExternalIdTypeReleaseGroup => 'Kiadási csoport';

  @override
  String get adminExternalIdTypeBook => 'Könyv';

  @override
  String get adminPlaybackHwAccelWarning =>
      'A hardveres gyorsítás egyes rendszereken instabil lehet. Tartsd naprakészen az operációs rendszert és a grafikus illesztőprogramokat, és ha a videók lejátszása leáll, állítsd vissza „Nincs” értékre.';

  @override
  String get adminLibMetadataChangeHelp =>
      'A metaadat-beállítások módosításai az új tartalmakra vonatkoznak. A meglévő tartalmak frissítéséhez frissítsd őket az adatlapjukon, vagy frissítsd a könyvtárat.';

  @override
  String get adminLibFetcherSettings => 'Lekérdezők beállításai';

  @override
  String adminLibImageOptionsTitle(String type) {
    return 'Képbeállítások: $type';
  }

  @override
  String get adminLibFetchImages => 'Képek lekérése';

  @override
  String get adminLibMaxBackdrops => 'Háttérképek maximális száma elemenként';

  @override
  String get adminLibMinBackdropWidth =>
      'Letöltött háttérkép minimális szélessége';

  @override
  String get adminImageTypeArt => 'Clearart';

  @override
  String get adminImageTypeBox => 'Tok';

  @override
  String get adminImageTypeBoxRear => 'Tok (hátlap)';

  @override
  String get adminImageTypeDisc => 'Lemez';

  @override
  String get adminImageTypeMenu => 'Menü';

  @override
  String get adminActivityMediaDetails => 'Média részletei';

  @override
  String get adminNetworkingOtherPublishedUriHint =>
      'pl. 192.168.1.0/24=http://192.168.1.5:8096';

  @override
  String get adminMetadataFieldOriginalLanguage => 'Eredeti nyelv';

  @override
  String get adminMetadataFieldDateAdded => 'Hozzáadás dátuma';

  @override
  String get adminMetadataFieldArtists => 'Előadók';

  @override
  String get adminMetadataFieldAlbumArtists => 'Albumelőadók';

  @override
  String get adminMetadataFieldAlbum => 'Album';

  @override
  String get adminMetadataFieldSeriesName => 'Sorozat címe';

  @override
  String get adminMetadataFieldEpisodeNumber => 'Epizódszám';

  @override
  String get adminMetadataFieldSeasonNumber => 'Évadszám';

  @override
  String get adminMetadataFieldTrackNumber => 'Szám sorszáma';

  @override
  String get adminMetadataFieldDiscNumber => 'Lemez sorszáma';

  @override
  String get adminMetadataFieldAirTime => 'Adásidő';

  @override
  String get adminMetadataFieldRuntime => 'Játékidő percben';

  @override
  String get adminMetadataFieldPlaceOfBirth => 'Születési hely';

  @override
  String get adminMetadataFieldBirthDate => 'Születési dátum';

  @override
  String get adminMetadataFieldBirthYear => 'Születési év';

  @override
  String get adminMetadataFieldDeathDate => 'Halálozási dátum';

  @override
  String get adminMetadataFieldAspectRatio => 'Eredeti képarány';

  @override
  String get adminMetadataFieldAirsBeforeSeason =>
      'Ezen évad előtt kerül adásba';

  @override
  String get adminMetadataFieldAirsAfterSeason => 'Ezen évad után kerül adásba';

  @override
  String get adminMetadataFieldAirsBeforeEpisode =>
      'Ezen epizód előtt kerül adásba';

  @override
  String get adminMetadataNamesHelp => 'Több nevet pontosvesszővel válassz el.';

  @override
  String get adminMetadataSectionRatings => 'Értékelések';

  @override
  String get adminMetadataItemLocked =>
      'Ennek az elemnek a metaadatai zárolva vannak. Azonosítás előtt oldd fel a zárolást.';

  @override
  String get adminMetadataNameOrIdRequired =>
      'Adj meg egy nevet vagy külső azonosítót.';

  @override
  String get adminLibMetadataReaders => 'Metaadat-olvasók';

  @override
  String adminLibSimilarProvidersFor(String type) {
    return 'Hasonló elemek szolgáltatói: $type';
  }

  @override
  String get adminLibMediaSegmentProviders => 'Médiaszegmens-szolgáltatók';

  @override
  String get adminLibEnableLibrary => 'Könyvtár engedélyezése';

  @override
  String get adminLibEnableLibraryHelp =>
      'Ha letiltod a könyvtárat, minden felhasználói nézetből eltűnik.';

  @override
  String get adminLibSaveLyricsWithMedia =>
      'Dalszövegek mentése a médiamappákba';

  @override
  String get adminLibUseCustomTagDelimiters =>
      'Egyéni címkeelválasztó használata';

  @override
  String get adminLibCustomTagDelimiters => 'Egyéni címkeelválasztó';

  @override
  String get adminLibCustomTagDelimitersHelp =>
      'A címkék elválasztására szolgáló karakterek.';

  @override
  String get adminLibDelimiterWhitelist => 'Elválasztók engedélyezési listája';

  @override
  String get adminLibDelimiterWhitelistHelp =>
      'A címkék szétválasztásából kihagyandó elemek, soronként egy.';

  @override
  String get adminLibDownloadLanguages => 'Letöltési nyelvek';

  @override
  String get adminLibraryFolderRequired =>
      'Adj hozzá legalább egy mappát ehhez a könyvtárhoz.';

  @override
  String get adminRenameLibraryWarning =>
      'A könyvtár átnevezése az összes metaadat elvesztésével jár. Csak óvatosan folytasd.';

  @override
  String adminDeleteLibraryConfirm(String name) {
    return 'Eltávolítod a következő könyvtárat: „$name”? A lemezen lévő fájlok nem törlődnek.';
  }

  @override
  String get adminDeleteLibraryLocations =>
      'Az alábbi médiahelyeket távolítjuk el a könyvtárból:';

  @override
  String get adminRefreshMode => 'Frissítési mód';

  @override
  String get adminRefreshModeScan => 'Új és frissített fájlok keresése';

  @override
  String get adminRefreshModeMissing => 'Hiányzó metaadatok keresése';

  @override
  String get adminReplaceTrickplayImages => 'Meglévő trickplay-képek cseréje';

  @override
  String get adminRefreshDialogHelp =>
      'A metaadatok frissítése az irányítópulton engedélyezett beállítások és internetes szolgáltatások alapján történik.';

  @override
  String adminActivityCount(String shown, String total) {
    return '$shown / $total';
  }

  @override
  String get adminLiveTvTabSources => 'Tunerek és műsorújság';

  @override
  String get adminLiveTvTabRecordings => 'Felvételek';

  @override
  String get adminLiveTvAddTuner => 'Tunereszköz hozzáadása';

  @override
  String get adminLiveTvEditTuner => 'Tunereszköz szerkesztése';

  @override
  String get adminLiveTvTunerType => 'Tunertípus';

  @override
  String get adminLiveTvDetectDevices => 'Eszközeim észlelése';

  @override
  String get adminLiveTvNoNewDevices => 'Nem találhatók új eszközök';

  @override
  String get adminLiveTvDrmNote =>
      'A DRM-védett csatornákat nem importálja a szerver.';

  @override
  String get adminLiveTvTunerSaved => 'Tuner mentve';

  @override
  String get adminLiveTvDeleteTuner => 'Tunereszköz törlése';

  @override
  String get adminLiveTvDeleteTunerConfirm =>
      'Biztosan törölni szeretnéd ezt a tunereszközt?';

  @override
  String get adminLiveTvDeleteProvider => 'Műsorújság-szolgáltató törlése';

  @override
  String get adminLiveTvDeleteProviderConfirm =>
      'Biztosan törölni szeretnéd ezt a műsorújság-szolgáltatót?';

  @override
  String get adminLiveTvProviderSaved => 'Műsorújság-szolgáltató mentve';

  @override
  String get adminLiveTvAddProvider => 'Szolgáltató hozzáadása';

  @override
  String get adminLiveTvRefreshGuide => 'Műsorújság-adatok frissítése';

  @override
  String get adminLiveTvMapChannels => 'Csatornák hozzárendelése';

  @override
  String get adminLiveTvNoTunerChannels => 'Nem találhatók tunercsatornák';

  @override
  String get adminLiveTvXmltvPathHelp =>
      'Egy XMLTV-fájl elérési útja vagy URL-címe. A szerver beolvassa és ellenőrzi a frissítéseit. A fájl létrehozása és frissítése a te feladatod.';

  @override
  String adminLiveTvSdCreateAccount(String url) {
    return 'Fiók létrehozása itt: $url';
  }

  @override
  String get adminLiveTvSdSignIn => 'Bejelentkezés';

  @override
  String get adminLiveTvSdLineup => 'Csatornakiosztás';

  @override
  String get adminLiveTvSdSelectLineup =>
      'Válassz csatornakiosztást. Ha a lista üres, ellenőrizd a felhasználónevet, a jelszót és az irányítószámot.';

  @override
  String get adminLiveTvGuideDays =>
      'Letöltendő műsorújság-adatok (napok száma)';

  @override
  String get adminLiveTvGuideDaysHelp =>
      'Ha több napot adsz meg, távolabbi időpontokra is ütemezhetsz, és több műsort láthatsz, de a letöltés tovább tart. Az automatikus beállítás a csatornák száma alapján választ értéket.';

  @override
  String get adminLiveTvRecordingPath => 'Alapértelmezett felvételi útvonal';

  @override
  String get adminLiveTvRecordingPathHelp =>
      'A felvételek mentési helye. Ha üresen hagyod, a szerver programadat-mappáját használja.';

  @override
  String get adminLiveTvStartWhenPossible => 'Indítás, amint lehetséges';

  @override
  String get adminLiveTvStopWhenPossible => 'Leállítás, amint lehetséges';

  @override
  String get adminLiveTvMinutesBefore => 'perccel előtte';

  @override
  String get adminLiveTvMinutesAfter => 'perccel utána';

  @override
  String get adminLiveTvSectionGuide => 'Műsorújság-adatok';

  @override
  String get adminLiveTvSectionDefaultRecording =>
      'Alapértelmezett felvételi beállítások';

  @override
  String get adminLiveTvSectionMetadata => 'Felvételek metaadatai';

  @override
  String adminUserLastActivity(String time) {
    return 'Utolsó tevékenység: $time';
  }

  @override
  String get adminCurrentPassword => 'Jelenlegi jelszó';

  @override
  String get adminChannelAccess => 'Csatornahozzáférés';

  @override
  String get adminDeviceAccess => 'Eszközhozzáférés';

  @override
  String get adminDeleteFromAllLibraries => 'Minden könyvtár';

  @override
  String get adminUserDisabledBanner =>
      'Ez a felhasználó le van tiltva. A bejelentkezéshez kapcsold ki a „Letiltva” opciót a Jogosultságok alatt.';

  @override
  String get adminNewPasswordEmpty => 'Az új jelszó nem lehet üres';

  @override
  String get adminScheduleStartBeforeEnd =>
      'A kezdésnek korábbinak kell lennie a befejezésnél';

  @override
  String get adminDashboardAlerts => 'Riasztások';

  @override
  String get adminSessionGoHome => 'Ugrás a főoldalra';

  @override
  String get adminPlayMethodRemux => 'Átcsomagolás';

  @override
  String get adminPlayMethodDirectStream => 'Közvetlen streamelés';

  @override
  String get adminPlayMethodDirectPlay => 'Közvetlen lejátszás';

  @override
  String get adminLogLevelTrace => 'Nyomkövetés';

  @override
  String get adminLogLevelDebug => 'Hibakeresés';

  @override
  String get adminLogLevelInformation => 'Információ';

  @override
  String get adminLogLevelWarning => 'Figyelmeztetés';

  @override
  String get adminLogLevelError => 'Hiba';

  @override
  String get adminLogLevelCritical => 'Kritikus';

  @override
  String get adminLogLevelNone => 'Nincs';

  @override
  String get adminActivityAllUsers => 'Minden felhasználó';

  @override
  String adminTaskLastRan(String time, String duration) {
    return 'Utolsó futás: $time, időtartam: $duration.';
  }

  @override
  String get adminTaskResultFailed => 'Sikertelen';

  @override
  String get adminTaskResultCancelled => 'Megszakítva';

  @override
  String get adminTaskResultAborted => 'Szerverleállítás miatt megszakadt';

  @override
  String adminDurationSecondsShort(String seconds) {
    return '$seconds mp';
  }

  @override
  String get adminDeleteTaskTrigger => 'Feladatindító törlése';

  @override
  String get adminDeleteTaskTriggerConfirm =>
      'Biztosan törölni szeretnéd ezt a feladatindítót?';

  @override
  String adminTaskTriggerEveryMinutes(String minutes) {
    return '$minutes percenként';
  }

  @override
  String adminTaskTriggerEveryHours(String hours) {
    return '$hours óránként';
  }

  @override
  String adminTaskMinutesValue(String minutes) {
    return '$minutes perc';
  }

  @override
  String adminTaskHoursValue(String hours) {
    return '$hours óra';
  }

  @override
  String get adminTimeLimitHours => 'Időkorlát (óra)';

  @override
  String get adminTranscodingDecodingFor =>
      'Hardveres dekódolás engedélyezése ezekhez';

  @override
  String get adminTranscodingThreadCountHelp =>
      'Egy átkódolás legfeljebb ennyi szálat használhat. A kevesebb szál csökkenti a CPU-használatot, de túl lassú lehet a zökkenőmentes lejátszáshoz.';

  @override
  String get adminTranscodingThreadMax => 'Maximum';

  @override
  String get adminTranscodingFfmpegPath => 'FFmpeg elérési útja';

  @override
  String get adminTranscodingFfmpegPathHelp =>
      'A szerver által használt FFmpeg. Ezt a szerveren kell beállítani, nem itt.';

  @override
  String get adminTranscodingAudioSeek => 'Hangpozicionálási stratégia';

  @override
  String get adminTranscodingAudioSeekHelp =>
      'Így kezeli a szerver a hangot, amikor egy HLS-adatfolyamban ugrasz.';

  @override
  String get adminTranscodingTrimCopiedAudio => 'Másolt hang vágása';

  @override
  String get adminTranscodingTranscodeAudio => 'Hang átkódolása';

  @override
  String get adminResumeMinAudiobookMinutes =>
      'Hangoskönyv folytatásának alsó határa (perc)';

  @override
  String get adminResumeMinAudiobookHelp =>
      'Az ennél rövidebb ideig hallgatott hangoskönyvek lejátszatlannak számítanak.';

  @override
  String get adminResumeAudiobookRemaining =>
      'Hátralévő percek a hangoskönyv folytatásához';

  @override
  String get adminResumeAudiobookRemainingHelp =>
      'Az ennél kevesebb hátralévő perccel leállított hangoskönyvek lejátszottnak számítanak.';

  @override
  String get adminBrandingSplashSection => 'Indítóképernyő';

  @override
  String get adminBrandingSectionWebClient => 'Webkliens';

  @override
  String get adminBrandingSplashSizeHint =>
      'Az egyéni képek képaránya legyen 16:9, minimális mérete pedig 1920×1080.';

  @override
  String get adminNetworkingSectionServerAddress => 'Szervercím beállításai';

  @override
  String get adminNetworkingSectionHttps => 'HTTPS-beállítások';

  @override
  String get adminNetworkingSectionRemoteAccess => 'Távoli elérés beállításai';

  @override
  String get adminNetworkingSectionIpProtocols => 'IP-protokollok';

  @override
  String get adminNetworkingSectionDiscovery => 'Hálózati felderítés';

  @override
  String get adminNetworkingSectionFirewall => 'Tűzfal- és proxybeállítások';

  @override
  String get adminNetworkingLocalHttpPort => 'Helyi HTTP-portszám';

  @override
  String get adminNetworkingLocalHttpPortHelp =>
      'A HTTP-szerver TCP-portszáma.';

  @override
  String get adminNetworkingEnableHttpsHelp =>
      'Figyelés a HTTPS-porton. Ehhez érvényes tanúsítványt is be kell állítani.';

  @override
  String get adminNetworkingLocalHttpsPort => 'Helyi HTTPS-portszám';

  @override
  String get adminNetworkingLocalHttpsPortHelp =>
      'A HTTPS-szerver TCP-portszáma.';

  @override
  String get adminNetworkingBaseUrlHelp =>
      'Alkönyvtárat ad hozzá a szerver URL-címéhez, például: https://example.com/jellyfin.';

  @override
  String get adminNetworkingBindAddress => 'Kötés helyi hálózati címhez';

  @override
  String get adminNetworkingBindAddressHelp =>
      'Felülírja a HTTP-szerver helyi IP-címét. Hagyd üresen, hogy minden címhez kapcsolódjon. A módosítás újraindítást igényel.';

  @override
  String get adminNetworkingLanNetworksHelp =>
      'Helyinek tekintett hálózatok IP-címei vagy IP/alhálózati maszk bejegyzései a sávszélesség- és távoli elérési korlátozásokhoz. Hagyd üresen, hogy minden RFC1918-cím helyinek számítson.';

  @override
  String get adminNetworkingKnownProxiesHelp =>
      'A szerver előtti proxyk IP-címei vagy hosztnevei. Az X-Forwarded-For fejlécek beolvasásához szükséges. A módosítás újraindítást igényel.';

  @override
  String get adminNetworkingCustomCertPath => 'Egyéni SSL-tanúsítvány útvonala';

  @override
  String get adminNetworkingCertPathHelp =>
      'Egy tanúsítványt és privát kulcsot tartalmazó PKCS #12 fájl elérési útja egyéni domainen használt TLS-hez.';

  @override
  String get adminNetworkingCertPasswordHelp =>
      'Add meg a jelszót, ha a tanúsítványhoz szükséges.';

  @override
  String get adminNetworkingAllowRemote =>
      'Távoli kapcsolatok engedélyezése a szerverhez';

  @override
  String get adminNetworkingAllowRemoteHelp =>
      'Kikapcsolt állapotban minden távoli kapcsolat blokkolva van.';

  @override
  String get adminNetworkingRemoteIpFilterHelp =>
      'Távoli hálózatok IP-címei vagy IP/alhálózati maszk bejegyzései. Hagyd üresen, hogy minden távoli cím engedélyezve legyen.';

  @override
  String get adminNetworkingRemoteIpFilterMode =>
      'Távoli IP-címek szűrési módja';

  @override
  String get adminNetworkingPublicHttpPortHelp =>
      'A helyi HTTP-porthoz rendelt nyilvános port.';

  @override
  String get adminNetworkingPublicHttpsPortHelp =>
      'A helyi HTTPS-porthoz rendelt nyilvános port.';

  @override
  String get adminNetworkingAutoDiscoveryLabel =>
      'Automatikus felderítés engedélyezése';

  @override
  String get adminNetworkingAutoDiscoveryHelp =>
      'Lehetővé teszi, hogy az alkalmazások megtalálják ezt a szervert a 7359-es UDP-porton.';

  @override
  String get adminNetworkingSamePublishedUri =>
      'Azonos közzétett szerver-URI használata belső és külső eléréshez';

  @override
  String get adminNetworkingPublishedUri => 'Közzétett szerver-URI';

  @override
  String get adminNetworkingPublishedUriHelp =>
      'Felülírja a szerver által kiadott URI-t a hálózati interfész vagy a kliens IP-címe alapján.';

  @override
  String get adminNetworkingInternalUri => 'Belső URI';

  @override
  String get adminNetworkingInternalUriHelp =>
      'Közzétett szerver-URI belső eléréshez.';

  @override
  String get adminNetworkingExternalUri => 'Külső URI';

  @override
  String get adminNetworkingExternalUriHelp =>
      'Közzétett szerver-URI külső eléréshez.';

  @override
  String get adminNetworkingOtherPublishedUris => 'Egyéb közzétett URI-k';

  @override
  String get adminNetworkingOtherPublishedUrisHelp =>
      'Egy alhálózathoz vagy interfészhez tartozó URI-k, alhálózat=URI formátumban.';

  @override
  String get adminBackupsHelp =>
      'Pillanatképek létrehozása és visszaállítása a szerverről. Tartalmazhatják az adatbázist, a metaadatokat, a feliratokat és a trickplay-képeket.';

  @override
  String get adminBackupDisclaimer =>
      'A könyvtár méretétől függően a biztonsági mentés eltarthat egy ideig.';

  @override
  String get adminBackupTasksWarningTitle => 'Ütemezett feladatok futnak';

  @override
  String get adminBackupTasksWarning =>
      'Állítsd le ezeket a feladatokat, vagy várd meg a befejezésüket a biztonsági mentés létrehozása előtt.';

  @override
  String get adminBackupArchiveNotFound =>
      'A szerver nem találja ezt a biztonsági mentési archívumot.';

  @override
  String get adminRestoreInProgress => 'Visszaállítás folyamatban';

  @override
  String get adminRestoreWaitingForServer =>
      'Várakozás, amíg a szerver újra elérhető lesz.';

  @override
  String get adminRestoreSucceeded => 'Visszaállítás befejezve';

  @override
  String get adminLogWatch => 'Megtekintés';

  @override
  String get adminLogStopWatching => 'Figyelés leállítása';

  @override
  String get adminPluginInstallConfirmTitle =>
      'Bővítmény telepítésének megerősítése';

  @override
  String get adminPluginInstallDisclaimer =>
      'Harmadik féltől származó bővítmény telepítése kockázattal jár. Instabil vagy kártékony kódot tartalmazhat, és bármikor megváltozhat. Csak megbízható fejlesztők bővítményeit telepítsd, és légy tisztában azzal, mit tehetnek – például külső szolgáltatásokat kérdezhetnek le, lassíthatják a könyvtárvizsgálatot, vagy háttérfeladatokat adhatnak hozzá.';

  @override
  String get adminGroupOverview => 'Áttekintés';

  @override
  String get adminGroupLibrary => 'Könyvtár';

  @override
  String get adminGroupPlayback => 'Lejátszás';

  @override
  String get adminGroupPeople => 'Személyek';

  @override
  String get adminGroupSystem => 'Rendszer';

  @override
  String get adminAreasLabel => 'Adminisztrációs területek';

  @override
  String get adminPagesLabel => 'Oldalak';

  @override
  String get adminPageDescDashboard =>
      'Szerverállapot, munkamenetek és legutóbbi tevékenységek';

  @override
  String get adminPageDescAnalytics => 'Könyvtárméretek, kodekek és formátumok';

  @override
  String get adminPageDescActivity => 'Minden, ami a szerveren történt';

  @override
  String get adminPageDescTasks =>
      'Vizsgálatok, tisztítások és kiváltó eseményeik';

  @override
  String get adminPageDescLibraries => 'Mappák, vizsgálók és metaadat-letöltők';

  @override
  String get adminPageDescDisplay =>
      'Hogyan jelennek meg a könyvtárak a felhasználóknak';

  @override
  String get adminPageDescMetadata => 'Alapértelmezett nyelv, ország és képek';

  @override
  String get adminPageDescNfo => 'Kodi NFO-fájlok olvasása és mentése';

  @override
  String get adminPageDescLiveTv => 'Tunerek, műsorújság-adatok és felvételek';

  @override
  String get adminPageDescTranscoding =>
      'Hardveres gyorsítás, kódolók, tónusleképezés';

  @override
  String get adminPageDescResume =>
      'Mikor számít egy elem elkezdettnek vagy megtekintettnek';

  @override
  String get adminPageDescStreaming => 'Távoli bitrátakorlát';

  @override
  String get adminPageDescTrickplay => 'Tekerés közbeni előnézeti bélyegképek';

  @override
  String get adminPageDescUsers => 'Fiókok, hozzáférés és szülői felügyelet';

  @override
  String get adminPageDescDevices => 'Bejelentkezett eszközök és neveik';

  @override
  String get adminPageDescApiKeys => 'Kulcsok alkalmazásokhoz és szkriptekhez';

  @override
  String get adminPageDescSettings =>
      'Szervernév, nyelv, elérési utak, teljesítmény';

  @override
  String get adminPageDescBranding =>
      'Bejelentkezési üzenet, egyéni CSS, indítóképernyő';

  @override
  String get adminPageDescNetworking =>
      'Portok, HTTPS, LAN és távoli hozzáférés';

  @override
  String get adminPageDescPlugins => 'Telepített bővítmények és a katalógus';

  @override
  String get adminPageDescRepositories => 'Honnan származnak a bővítmények';

  @override
  String get adminPageDescBackups =>
      'Szerver biztonsági mentéseinek készítése és visszaállítása';

  @override
  String get adminPageDescLogs => 'A szerver naplófájljai';

  @override
  String adminSearchSettingsHint(int count) {
    return 'Keresés $count beállítás között';
  }

  @override
  String get adminSearchNoResults => 'Nincs egyező beállítás';

  @override
  String get adminSearchClear => 'Keresés törlése';

  @override
  String get adminUnsavedChanges => 'Mentetlen módosítások';

  @override
  String get adminDiscard => 'Elvetés';

  @override
  String get adminLeaveTitle => 'Elveted a mentetlen módosításokat?';

  @override
  String get adminLeaveMessage =>
      'Az ezen az oldalon végzett módosítások még nincsenek elmentve.';

  @override
  String get adminKeepEditing => 'Szerkesztés folytatása';

  @override
  String get adminDashboardLoadFailed =>
      'Nem sikerült betölteni az irányítópultot';

  @override
  String get adminMediaOverview => 'Média áttekintése';

  @override
  String get adminMediaTotalsError =>
      'Nem sikerült betölteni a szerver média-összesítéseit.';

  @override
  String get adminMediaOverviewSubtitle =>
      'Gyors áttekintés arról, hogy mennyi tartalom van ezen a szerveren.';

  @override
  String adminPluginUpdatesAvailable(int count) {
    return 'Elérhető beépülőmodul-frissítések: $count';
  }

  @override
  String adminPluginsRequiringRestart(int count) {
    return 'Újraindítást igénylő beépülő modulok: $count';
  }

  @override
  String adminFailedScheduledTasks(int count) {
    return 'Sikertelen ütemezett feladatok: $count';
  }

  @override
  String get analyticsMediaDistribution => 'Média megoszlása';

  @override
  String get analyticsVideoCodecs => 'Videókodekek';

  @override
  String get analyticsAudioCodecs => 'Audiokodekek';

  @override
  String get analyticsContainers => 'Konténerek';

  @override
  String get analyticsTopGenres => 'Legjobb műfajok';

  @override
  String get analyticsReleaseYears => 'Kiadási évek';

  @override
  String get analyticsContentRatings => 'Tartalomértékelések';

  @override
  String get analyticsRuntimeBuckets => 'Futásidő-tartományok';

  @override
  String get analyticsFileFormats => 'Fájlformátumok';

  @override
  String get analyticsNoData => 'Nincs elérhető adat.';

  @override
  String get adminServerInfo => 'Szerverinfó';

  @override
  String get adminRestartPending => 'Újraindítás függőben';

  @override
  String get adminServerPaths => 'Szerver útvonalai';

  @override
  String get adminServerActions => 'Szerverműveletek';

  @override
  String get adminRestartServer => 'Szerver újraindítása';

  @override
  String get adminShutdownServer => 'Szerver leállítása';

  @override
  String get adminLibraryScanStarted => 'Könyvtárbeolvasás elindult';

  @override
  String errorGeneric(String error) {
    return 'Hiba: $error';
  }

  @override
  String get adminServerRebootInProgress =>
      'A szerver újraindítása folyamatban van';

  @override
  String get adminServerRebootMessage =>
      'A szerver újraindítása folyamatban van, kérlek, indítsd újra a Moonfint';

  @override
  String get adminActiveSessions => 'Aktív munkamenetek';

  @override
  String get adminSessionsLoadFailed =>
      'Nem sikerült betölteni a munkameneteket';

  @override
  String get adminNoActiveSessions => 'Nincsenek aktív munkamenetek';

  @override
  String get adminRecentActivity => 'Legutóbbi tevékenység';

  @override
  String get adminNoRecentActivity => 'Nincs legutóbbi tevékenység';

  @override
  String adminCommandFailed(String error) {
    return 'A parancs nem sikerült: $error';
  }

  @override
  String get adminSendMessage => 'Üzenet küldése';

  @override
  String get adminMessageTextHint => 'Üzenet szövege';

  @override
  String get adminSetVolume => 'Hangerő beállítása';

  @override
  String get sessionPrev => 'Előző';

  @override
  String get sessionRewind => 'Visszatekerés';

  @override
  String get sessionForward => 'Előretekerés';

  @override
  String get sessionNext => 'Következő';

  @override
  String get sessionVolumeDown => 'Hangerő –';

  @override
  String get sessionVolumeUp => 'Hangerő +';

  @override
  String get uhd4k => '4K';

  @override
  String get nowPlaying => 'Most játszott';

  @override
  String get volume => 'Hangerő';

  @override
  String get actions => 'Műveletek';

  @override
  String get videoCodec => 'Videókodek';

  @override
  String get audioCodec => 'Audiokodek';

  @override
  String get hwAccel => 'Hardveres gyorsítás';

  @override
  String get completion => 'Befejezés';

  @override
  String get adminClearDates => 'Dátumok törlése';

  @override
  String get adminActivitySeverityAll => 'Minden súlyosság';

  @override
  String get adminActivityDateRange => 'Dátumtartomány';

  @override
  String adminActivityLoadFailed(String error) {
    return 'Nem sikerült betölteni a tevékenységnaplót: $error';
  }

  @override
  String get adminNoActivityEntries => 'Nincsenek tevékenységbejegyzések';

  @override
  String get adminEditDeviceName => 'Eszköznév szerkesztése';

  @override
  String get adminCustomName => 'Egyéni név';

  @override
  String get adminDeviceNameUpdated => 'Az eszköz neve frissítve';

  @override
  String adminDeviceUpdateFailed(String error) {
    return 'Nem sikerült frissíteni az eszközt: $error';
  }

  @override
  String get adminDeleteDevice => 'Eszköz törlése';

  @override
  String get adminDeviceDeleted => 'Eszköz törölve';

  @override
  String adminDeviceDeleteFailed(String error) {
    return 'Nem sikerült törölni az eszközt: $error';
  }

  @override
  String adminRemoveDeviceConfirm(String name) {
    return 'Eltávolítod a(z) „$name” eszközt? A felhasználónak újra be kell majd jelentkeznie ezen az eszközön.';
  }

  @override
  String get adminDeleteAllDevices => 'Minden eszköz törlése';

  @override
  String adminDeleteAllDevicesConfirm(int count) {
    return 'Eltávolítasz $count eszközt? Az érintett felhasználóknak újra be kell majd jelentkezniük. A jelenlegi eszközödet ez nem érinti.';
  }

  @override
  String get adminDevicesDeletedAll => 'Eszközök eltávolítva';

  @override
  String adminDevicesDeletedPartial(int count) {
    return 'Néhány eszköz eltávolítva; $count eszközt nem sikerült eltávolítani.';
  }

  @override
  String get adminDevicesLoadFailed => 'Nem sikerült betölteni az eszközöket';

  @override
  String get adminSearchDevices => 'Eszközök keresése';

  @override
  String get adminThisDevice => 'Ez az eszköz';

  @override
  String get adminEditName => 'Név szerkesztése';

  @override
  String get adminLibrariesLoadFailed =>
      'Nem sikerült betölteni a könyvtárakat';

  @override
  String get adminNoLibraries => 'Nincsenek konfigurálva könyvtárak';

  @override
  String get adminScanAllLibraries => 'Az összes könyvtár beolvasása';

  @override
  String get adminAddLibrary => 'Könyvtár hozzáadása';

  @override
  String adminScanFailed(String error) {
    return 'Nem sikerült elindítani a beolvasást: $error';
  }

  @override
  String get adminRenameLibrary => 'Könyvtár átnevezése';

  @override
  String get adminNewName => 'Új név';

  @override
  String adminLibraryRenamed(String name) {
    return 'A könyvtár átnevezve erre: „$name”';
  }

  @override
  String adminRenameFailed(String error) {
    return 'Nem sikerült az átnevezés: $error';
  }

  @override
  String get adminDeleteLibrary => 'Könyvtár törlése';

  @override
  String adminLibraryDeleted(String name) {
    return 'A(z) „$name” könyvtár törölve';
  }

  @override
  String adminLibraryDeleteFailed(String error) {
    return 'Nem sikerült törölni a könyvtárat: $error';
  }

  @override
  String adminAddPathFailed(String error) {
    return 'Nem sikerült hozzáadni az elérési utat: $error';
  }

  @override
  String get adminRemovePath => 'Elérési út eltávolítása';

  @override
  String adminRemovePathConfirm(String path) {
    return 'Eltávolítod a(z) „$path” elérési utat ebből a könyvtárból?';
  }

  @override
  String adminRemovePathFailed(String error) {
    return 'Nem sikerült eltávolítani az elérési utat: $error';
  }

  @override
  String get adminLibraryLoadFailed => 'Nem sikerült betölteni a könyvtárat';

  @override
  String get adminNoMediaPaths => 'Nincsenek konfigurálva médiaútvonalak';

  @override
  String get adminAddPath => 'Elérési út hozzáadása';

  @override
  String get adminBrowseFilesystem => 'Tallózás a szerver fájlrendszerében:';

  @override
  String get adminPreferredMetadataLanguage =>
      'Előnyben részesített metaadat-nyelv';

  @override
  String get adminMetadataLanguageHint => 'például en, de, fr';

  @override
  String get adminMetadataCountryCode => 'Metaadatok országkódja';

  @override
  String get adminMetadataCountryHint => 'pl. US, DE, FR';

  @override
  String get adminLibraryTabPaths => 'Elérési utak';

  @override
  String get adminLibraryTabOptions => 'Opciók';

  @override
  String get adminLibraryTabDownloaders => 'Letöltők';

  @override
  String get adminLibMetadataSavers => 'Metaadat-mentők';

  @override
  String get adminLibSubtitleDownloaders => 'Feliratletöltők';

  @override
  String get adminLibLyricDownloaders => 'Dalszövegletöltők';

  @override
  String adminLibMetadataDownloadersFor(String type) {
    return 'Metaadat-letöltők: $type';
  }

  @override
  String adminLibImageFetchersFor(String type) {
    return 'Képletöltők: $type';
  }

  @override
  String get adminLibNoDownloaders =>
      'Ez a szerver nem kínál letöltőket ehhez a könyvtártípushoz.';

  @override
  String get adminLibrarySectionGeneral => 'Általános';

  @override
  String get adminLibrarySectionMetadata => 'Metaadatok';

  @override
  String get adminLibrarySectionEmbedded => 'Beágyazott információk';

  @override
  String get adminLibrarySectionSubtitles => 'Feliratok';

  @override
  String get adminLibrarySectionImages => 'Képek';

  @override
  String get adminLibrarySectionSeries => 'Sorozatok';

  @override
  String get adminLibrarySectionMusic => 'Zene';

  @override
  String get adminLibrarySectionMovies => 'Filmek';

  @override
  String get adminLibRealtimeMonitor => 'Valós idejű megfigyelés engedélyezése';

  @override
  String get adminLibRealtimeMonitorHint =>
      'Fájlváltozások észlelése és automatikus feldolgozása.';

  @override
  String get adminLibEnablePhotos => 'Fotók megjelenítése';

  @override
  String get adminLibSaveLocalMetadata => 'Borítóképek mentése a médiamappákba';

  @override
  String get adminLibRefreshInterval => 'Automatikus metaadat-frissítés';

  @override
  String get adminLibRefreshNever => 'Soha';

  @override
  String get adminLibDefault => 'Alapértelmezett';

  @override
  String get adminLibDisplayTitle => 'Megjelenítés';

  @override
  String get adminLibDisplaySection => 'Könyvtár megjelenítése';

  @override
  String get adminLibFolderView =>
      'Mappanézet megjelenítése az egyszerű médiamappákhoz';

  @override
  String get adminLibSpecialsInSeasons =>
      'Különleges epizódok megjelenítése a sugárzásuknak megfelelő évadokban';

  @override
  String get adminLibGroupMovies => 'Filmek csoportosítása gyűjteményekbe';

  @override
  String get adminLibGroupShows => 'Sorozatok csoportosítása gyűjteményekbe';

  @override
  String get adminLibExternalSuggestions =>
      'Külső tartalom megjelenítése a javaslatokban';

  @override
  String get adminLibDateAddedSection => 'Hozzáadás dátumának viselkedése';

  @override
  String get adminLibDateAddedLabel => 'Hozzáadás dátuma innen';

  @override
  String get adminLibDateAddedImport => 'A könyvtárba való beolvasás dátuma';

  @override
  String get adminLibDateAddedFile => 'A fájl létrehozásának dátuma';

  @override
  String get adminLibMetadataTitle => 'Metaadatok és képek';

  @override
  String get adminLibMetadataLangSection =>
      'Előnyben részesített metaadat-nyelv';

  @override
  String get adminLibChaptersSection => 'Fejezetek';

  @override
  String get adminLibDummyChapterDuration =>
      'Helykitöltő fejezetek hossza (másodperc)';

  @override
  String get adminLibDummyChapterDurationHint =>
      'A fejezetek nélküli médiákhoz generált fejezetek hossza. Állítsd 0-ra a letiltáshoz.';

  @override
  String get adminLibChapterImageResolution => 'Fejezetképek felbontása';

  @override
  String get adminLibNfoTitle => 'NFO-beállítások';

  @override
  String get adminLibNfoHelp =>
      'Az NFO-metaadatok kompatibilisek a Kodi és hasonló kliensekkel. A beállítások minden olyan könyvtárra érvényesek, amely NFO-metaadatokat ment.';

  @override
  String get adminLibKodiUser =>
      'Felhasználó, akinek a megtekintési adatait az NFO-fájlokba menti';

  @override
  String get adminLibSaveImagePaths => 'Képútvonalak mentése az NFO-fájlokba';

  @override
  String get adminLibPathSubstitution =>
      'Útvonal-helyettesítés engedélyezése az NFO-képútvonalakhoz';

  @override
  String get adminLibExtraThumbs =>
      'Extrafanart képek másolása egy extrathumbs mappába';

  @override
  String get adminLibNone => 'Nincs';

  @override
  String adminLibRefreshDays(int days) {
    return '$days nap';
  }

  @override
  String get adminLibEmbeddedTitles => 'Beágyazott címek használata';

  @override
  String get adminLibEmbeddedExtrasTitles =>
      'Beágyazott címek használata az extrákhoz';

  @override
  String get adminLibEmbeddedEpisodeInfos =>
      'Beágyazott epizódinformációk használata';

  @override
  String get adminLibAllowEmbeddedSubtitles =>
      'Beágyazott feliratok engedélyezése';

  @override
  String get adminLibEmbeddedAllowAll => 'Összes engedélyezése';

  @override
  String get adminLibEmbeddedAllowText => 'Csak szöveg';

  @override
  String get adminLibEmbeddedAllowImage => 'Csak kép';

  @override
  String get adminLibEmbeddedAllowNone => 'Nincs';

  @override
  String get adminLibSkipIfEmbeddedSubs =>
      'Letöltés kihagyása, ha vannak beágyazott feliratok';

  @override
  String get adminLibSkipIfAudioMatches =>
      'Letöltés kihagyása, ha a hangsáv megegyezik a letöltési nyelvvel';

  @override
  String get adminLibRequirePerfectMatch =>
      'Pontos felirat-egyezőség megkövetelése';

  @override
  String get adminLibSaveSubtitlesWithMedia =>
      'Feliratok mentése a médiamappákba';

  @override
  String get adminLibChapterImageExtraction => 'Fejezetképek kinyerése';

  @override
  String get adminLibChapterImagesDuringScan =>
      'Fejezetképek kinyerése a könyvtár beolvasása közben';

  @override
  String get adminLibTrickplayExtraction =>
      'Trickplay-képek kinyerésének engedélyezése';

  @override
  String get adminLibTrickplayDuringScan =>
      'Trickplay-képek kinyerése a könyvtár beolvasása közben';

  @override
  String get adminLibSaveTrickplayWithMedia =>
      'Trickplay-képek mentése a médiamappákba';

  @override
  String get adminLibAutomaticSeriesGrouping =>
      'Több mappában elszórt sorozatok automatikus összevonása';

  @override
  String get adminLibSeasonZeroName => 'Nulladik évad megjelenített neve';

  @override
  String get adminLibLufsScan =>
      'LUFS-beolvasás engedélyezése a hangnormalizáláshoz';

  @override
  String get adminLibPreferNonstandardArtist =>
      'Nem szabványos előadócímkék előnyben részesítése';

  @override
  String get adminLibAutoAddToCollection =>
      'Filmek automatikus hozzáadása a gyűjteményekhez';

  @override
  String get adminLibraryNameRequired => 'A könyvtár neve kötelező';

  @override
  String adminLibraryCreateFailed(String error) {
    return 'Nem sikerült létrehozni a könyvtárat: $error';
  }

  @override
  String get adminLibraryName => 'Könyvtár neve';

  @override
  String get adminSelectedPaths => 'Kiválasztott útvonalak:';

  @override
  String get adminCreateLibrary => 'Könyvtár létrehozása';

  @override
  String get paths => 'Elérési utak:';

  @override
  String get adminDisableUser => 'Felhasználó letiltása';

  @override
  String get adminEnableUser => 'Felhasználó engedélyezése';

  @override
  String adminDisableUserConfirm(String name) {
    return 'Letiltod $name felhasználót? Nem fog tudni bejelentkezni.';
  }

  @override
  String adminEnableUserConfirm(String name) {
    return 'Engedélyezed $name felhasználót? Újra be fog tudni jelentkezni.';
  }

  @override
  String adminUserDisabled(String name) {
    return 'A(z) „$name” felhasználó letiltva';
  }

  @override
  String adminUserEnabled(String name) {
    return 'A(z) „$name” felhasználó engedélyezve';
  }

  @override
  String adminUserPolicyUpdateFailed(String error) {
    return 'Nem sikerült frissíteni a felhasználói szabályzatot: $error';
  }

  @override
  String get adminUsersLoadFailed => 'Nem sikerült betölteni a felhasználókat';

  @override
  String get adminSearchUsers => 'Felhasználók keresése';

  @override
  String get adminEditUser => 'Felhasználó szerkesztése';

  @override
  String get adminAddUser => 'Felhasználó hozzáadása';

  @override
  String adminUserCreateFailed(String error) {
    return 'Nem sikerült létrehozni a felhasználót: $error';
  }

  @override
  String get adminCreateUser => 'Felhasználó létrehozása';

  @override
  String get adminPasswordOptional => 'Jelszó (nem kötelező)';

  @override
  String get adminUsernameRequired => 'A felhasználónév nem lehet üres';

  @override
  String adminSaveFailed(String error) {
    return 'Nem sikerült menteni: $error';
  }

  @override
  String get adminPasswordsMismatch => 'A jelszavak nem egyeznek';

  @override
  String adminFailed(String error) {
    return 'Sikertelen: $error';
  }

  @override
  String get adminUserLoadFailed => 'Nem sikerült betölteni a felhasználót';

  @override
  String get adminDeleteUser => 'Felhasználó törlése';

  @override
  String get admin => 'Adminisztrátor';

  @override
  String get adminFullAccessWarning =>
      'A rendszergazdák teljes hozzáféréssel rendelkeznek a szerverhez. Óvatosan add meg a hozzáférést.';

  @override
  String get administrator => 'Adminisztrátor';

  @override
  String get adminHiddenUser => 'Rejtett felhasználó';

  @override
  String get adminAllowMediaPlayback => 'Médialejátszás engedélyezése';

  @override
  String get adminAllowAudioTranscoding => 'Hangsáv-átkódolás engedélyezése';

  @override
  String get adminAllowVideoTranscoding => 'Videó-átkódolás engedélyezése';

  @override
  String get adminAllowRemuxing => 'Újrakeverés engedélyezése';

  @override
  String get adminForceRemoteTranscoding =>
      'A távoli forrás átkódolásának kényszerítése';

  @override
  String get adminAllowContentDownloading =>
      'Tartalom letöltésének engedélyezése';

  @override
  String get adminAllowPublicSharing => 'Nyilvános megosztás engedélyezése';

  @override
  String get adminAllowRemoteControl =>
      'Más felhasználók távvezérlésének engedélyezése';

  @override
  String get adminAllowSharedDeviceControl =>
      'Megosztott eszközvezérlés engedélyezése';

  @override
  String get adminAllowRemoteAccess => 'Távoli hozzáférés engedélyezése';

  @override
  String get adminLeaveEmptyNoLimit =>
      'Hagyd üresen, ha nem szeretnél korlátozást';

  @override
  String get adminMaxActiveSessions => 'Maximális aktív munkamenet';

  @override
  String get adminAllowLiveTvAccess => 'Élő TV-hozzáférés engedélyezése';

  @override
  String get adminAllowLiveTvManagement => 'Élő TV-kezelés engedélyezése';

  @override
  String get adminAllowCollectionManagement =>
      'Gyűjteménykezelés engedélyezése';

  @override
  String get adminAllowSubtitleManagement => 'Feliratkezelés engedélyezése';

  @override
  String get adminAllowLyricManagement => 'Dalszövegkezelés engedélyezése';

  @override
  String get adminEnableAllLibraryAccess =>
      'Hozzáférés engedélyezése az összes könyvtárhoz';

  @override
  String get adminChangePassword => 'Jelszó módosítása';

  @override
  String get adminNewPassword => 'Új jelszó';

  @override
  String get adminConfirmPassword => 'Jelszó megerősítése';

  @override
  String get adminSetPassword => 'Jelszó beállítása';

  @override
  String get adminResetPassword => 'Jelszó visszaállítása';

  @override
  String get adminPasswordReset => 'Jelszó-visszaállítás';

  @override
  String get adminPasswordUpdated => 'Jelszó frissítve';

  @override
  String get adminUserSettings => 'Felhasználói beállítások';

  @override
  String get adminLibraryAccess => 'Könyvtár-hozzáférés';

  @override
  String get adminEnableAllDevices =>
      'Hozzáférés engedélyezése az összes eszközhöz';

  @override
  String get adminEnableAllChannels =>
      'Hozzáférés engedélyezése az összes csatornához';

  @override
  String get adminParentalControl => 'Szülői felügyelet';

  @override
  String get adminMaxParentalRating =>
      'Maximálisan engedélyezett szülői értékelés';

  @override
  String get adminMaxParentalRatingHint =>
      'Az ennél magasabb szülői értékelésű tartalmak el lesznek rejtve a felhasználó elől.';

  @override
  String get adminParentalRatingNone => 'Nincs';

  @override
  String get adminBlockUnratedItems =>
      'Értékelés nélküli vagy ismeretlen értékelésű elemek blokkolása';

  @override
  String get adminUnratedBook => 'Könyvek';

  @override
  String get adminUnratedChannelContent => 'Csatornák';

  @override
  String get adminUnratedLiveTvChannel => 'Élő TV';

  @override
  String get adminUnratedMovie => 'Filmek';

  @override
  String get adminUnratedMusic => 'Zene';

  @override
  String get adminUnratedTrailer => 'Előzetesek';

  @override
  String get adminUnratedSeries => 'Sorozatok';

  @override
  String get adminAccessSchedules => 'Hozzáférési ütemezések';

  @override
  String get adminAccessSchedulesHint =>
      'A hozzáférés csak az alábbi ütemezett időszakokban engedélyezett. Ha nincs beállítva ütemezés, a hozzáférés egész nap megengedett.';

  @override
  String get adminAddSchedule => 'Ütemezés hozzáadása';

  @override
  String get adminScheduleDay => 'Nap';

  @override
  String get adminScheduleStart => 'Kezdés';

  @override
  String get adminScheduleEnd => 'Vége';

  @override
  String get adminDayEveryday => 'Minden nap';

  @override
  String get adminDayWeekday => 'Hétköznap';

  @override
  String get adminDayWeekend => 'Hétvége';

  @override
  String get adminDaySunday => 'Vasárnap';

  @override
  String get adminDayMonday => 'Hétfő';

  @override
  String get adminDayTuesday => 'Kedd';

  @override
  String get adminDayWednesday => 'Szerda';

  @override
  String get adminDayThursday => 'Csütörtök';

  @override
  String get adminDayFriday => 'Péntek';

  @override
  String get adminDaySaturday => 'Szombat';

  @override
  String get adminAllowedTags => 'Engedélyezett címkék';

  @override
  String get adminAllowedTagsHint =>
      'Csak az ezekkel a címkékkel rendelkező tartalom jelenik meg. Hagyd üresen az összes engedélyezéséhez.';

  @override
  String get adminBlockedTags => 'Tiltott címkék';

  @override
  String get adminBlockedTagsHint =>
      'Az ilyen címkékkel rendelkező tartalmak el lesznek rejtve a felhasználó elől.';

  @override
  String get adminAddTag => 'Címke hozzáadása';

  @override
  String get adminAuthProvider => 'Hitelesítési szolgáltató';

  @override
  String get adminPasswordResetProvider => 'Jelszó-visszaállítási szolgáltató';

  @override
  String get adminLoginAttemptsBeforeLockout =>
      'Sikertelen bejelentkezési kísérletek maximális száma a kizárás előtt';

  @override
  String get adminLoginAttemptsHint =>
      'Állítsd 0-ra az alapértelmezetthez, vagy -1-re a kizárás letiltásához.';

  @override
  String get adminSyncPlayAccess => 'SyncPlay-hozzáférés';

  @override
  String get adminSyncPlayCreateAndJoin =>
      'Csoportok létrehozásának és az azokhoz való csatlakozásnak az engedélyezése';

  @override
  String get adminSyncPlayJoin => 'Csoportokhoz való csatlakozás engedélyezése';

  @override
  String get adminSyncPlayNone => 'Nincs hozzáférés';

  @override
  String get adminContentDeletionFolders =>
      'Tartalomtörlés engedélyezése innen';

  @override
  String get adminResetPasswordWarning =>
      'Ez eltávolítja a jelszót. A felhasználó jelszó nélkül is be tud majd jelentkezni.';

  @override
  String adminServerReturnedHttp(int status) {
    return 'A szerver HTTP $status kódot adott vissza';
  }

  @override
  String adminDeleteUserConfirm(String name) {
    return 'Biztosan törölni szeretnéd $name felhasználót?';
  }

  @override
  String adminUserDeleted(String name) {
    return 'A(z) „$name” felhasználó törölve';
  }

  @override
  String adminUserDeleteFailed(String error) {
    return 'Nem sikerült törölni a felhasználót: $error';
  }

  @override
  String get adminCreateApiKey => 'API-kulcs létrehozása';

  @override
  String get adminAppName => 'Alkalmazás neve';

  @override
  String get adminApiKeyCreated => 'API-kulcs létrehozva';

  @override
  String get adminApiKeyCreatedNoToken =>
      'A kulcs sikeresen létrehozva. A szerver nem küldte vissza a tokent. Ellenőrizd a szerver API-kulcsait.';

  @override
  String get adminKeyCopied => 'A kulcs vágólapra másolva';

  @override
  String adminApiKeyCreateFailed(String error) {
    return 'Nem sikerült létrehozni a kulcsot: $error';
  }

  @override
  String get adminKeyTokenMissing =>
      'A kulcstoken hiányzik a szerver válaszából';

  @override
  String get adminRevokeApiKey => 'API-kulcs visszavonása';

  @override
  String adminRevokeKeyConfirm(String name) {
    return 'Visszavonod $name kulcsát?';
  }

  @override
  String get adminApiKeyRevoked => 'API-kulcs visszavonva';

  @override
  String adminApiKeyRevokeFailed(String error) {
    return 'Nem sikerült visszavonni a kulcsot: $error';
  }

  @override
  String get adminApiKeysLoadFailed =>
      'Nem sikerült betölteni az API-kulcsokat';

  @override
  String get adminApiKeysTitle => 'API-kulcsok';

  @override
  String get adminCreateKey => 'Kulcs létrehozása';

  @override
  String get adminNoApiKeys => 'Nem található API-kulcs';

  @override
  String get adminUnknownApp => 'Ismeretlen alkalmazás';

  @override
  String adminApiKeyTokenCreated(String token, String created) {
    return 'Token: $token\\nLétrehozva: $created';
  }

  @override
  String get adminBackupOptionsTitle => 'Biztonsági mentés készítése';

  @override
  String get adminBackupDatabase => 'Adatbázis';

  @override
  String get adminBackupDatabaseAlways => 'Mindig a mentés része';

  @override
  String get adminBackupMetadata => 'Metaadatok';

  @override
  String get adminBackupSubtitles => 'Feliratok';

  @override
  String get adminBackupTrickplay => 'Trickplay-képek';

  @override
  String get adminCreatingBackup => 'Biztonsági mentés készítése...';

  @override
  String get adminBackupCreated => 'Biztonsági mentés sikeresen létrehozva';

  @override
  String adminBackupCreateFailed(String error) {
    return 'Nem sikerült létrehozni a biztonsági mentést: $error';
  }

  @override
  String get adminBackupPathMissing =>
      'A szerver válaszában hiányzik a biztonsági mentési útvonal';

  @override
  String adminBackupManifest(String name) {
    return 'Manifesztum: $name';
  }

  @override
  String adminManifestLoadFailed(String error) {
    return 'Nem sikerült betölteni a manifesztumot: $error';
  }

  @override
  String get adminConfirmRestore => 'Visszaállítás megerősítése';

  @override
  String get adminRestoringBackup => 'Biztonsági mentés visszaállítása...';

  @override
  String adminRestoreFailed(String error) {
    return 'Nem sikerült visszaállítani a biztonsági mentést: $error';
  }

  @override
  String get adminBackupsLoadFailed =>
      'Nem sikerült betölteni a biztonsági mentéseket';

  @override
  String get adminCreateBackup => 'Biztonsági mentés készítése';

  @override
  String get adminNoBackups => 'Nem található biztonsági mentés';

  @override
  String get adminViewDetails => 'Részletek megtekintése';

  @override
  String get restore => 'Visszaállítás';

  @override
  String get adminLogsLoadFailed => 'Nem sikerült betölteni a szervernaplókat';

  @override
  String get adminNoLogFiles => 'Nem található naplófájl';

  @override
  String get adminLogCopied => 'Napló a vágólapra másolva';

  @override
  String get adminSaveLogFile => 'Naplófájl mentése';

  @override
  String adminSavedTo(String path) {
    return 'Mentve ide: $path';
  }

  @override
  String adminFileSaveFailed(String error) {
    return 'Nem sikerült menteni a fájlt: $error';
  }

  @override
  String adminLogFileLoadFailed(String fileName) {
    return 'Nem sikerült betölteni a(z) $fileName fájlt';
  }

  @override
  String get adminSearchInLog => 'Keresés a naplóban';

  @override
  String get adminNoMatchingLines => 'Nincsenek egyező sorok';

  @override
  String adminTasksLoadFailed(String error) {
    return 'Nem sikerült betölteni a feladatokat: $error';
  }

  @override
  String get adminNoScheduledTasks => 'Nem található ütemezett feladat';

  @override
  String get adminNoTasksMatchFilter =>
      'Egyetlen feladat sem felel meg az aktuális szűrőnek';

  @override
  String adminTaskStartFailed(String error) {
    return 'Nem sikerült elindítani a feladatot: $error';
  }

  @override
  String adminTaskStopFailed(String error) {
    return 'Nem sikerült leállítani a feladatot: $error';
  }

  @override
  String adminTaskLoadFailed(String error) {
    return 'Nem sikerült betölteni a feladatot: $error';
  }

  @override
  String get adminRunNow => 'Futtatás most';

  @override
  String adminTriggerRemoveFailed(String error) {
    return 'Nem sikerült eltávolítani az indítót: $error';
  }

  @override
  String adminTriggerAddFailed(String error) {
    return 'Nem sikerült hozzáadni az indítót: $error';
  }

  @override
  String get adminLastExecution => 'Legutóbbi futtatás';

  @override
  String get adminTriggers => 'Indítók';

  @override
  String get adminAddTrigger => 'Indító hozzáadása';

  @override
  String get adminNoTriggers => 'Nincsenek konfigurálva indítók';

  @override
  String get adminTriggerType => 'Indító típusa';

  @override
  String get adminNoLimit => 'Nincs korlátozás';

  @override
  String adminHours(String hours) {
    return '$hours óra';
  }

  @override
  String get adminDayOfWeek => 'A hét napja';

  @override
  String get adminSearchPlugins => 'Beépülő modulok keresése...';

  @override
  String adminPluginToggleFailed(String error) {
    return 'Nem sikerült átváltani a beépülő modult: $error';
  }

  @override
  String get adminUninstallPlugin => 'Beépülő modul eltávolítása';

  @override
  String adminUninstallPluginConfirm(String name) {
    return 'Biztosan el szeretnéd távolítani a(z) „$name” beépülő modult?';
  }

  @override
  String adminPluginUninstallFailed(String error) {
    return 'Nem sikerült eltávolítani a beépülő modult: $error';
  }

  @override
  String adminPackageInstallFailed(String error) {
    return 'Nem sikerült telepíteni a csomagot: $error';
  }

  @override
  String adminPluginUpdateFailed(String error) {
    return 'Nem sikerült telepíteni a frissítést: $error';
  }

  @override
  String adminPluginsLoadFailed(String error) {
    return 'Nem sikerült betölteni a beépülő modulokat: $error';
  }

  @override
  String get adminNoPluginsMatchSearch =>
      'Egyetlen beépülő modul sem felel meg a keresésnek';

  @override
  String get adminNoPluginsInstalled => 'Nincsenek telepítve beépülő modulok';

  @override
  String adminInstallUpdate(String version) {
    return 'Frissítés telepítése (v$version)';
  }

  @override
  String adminCatalogLoadFailed(String error) {
    return 'Nem sikerült betölteni a katalógust: $error';
  }

  @override
  String get adminNoPackagesMatchSearch =>
      'Nincs a keresésnek megfelelő csomag';

  @override
  String get adminNoPackagesAvailable => 'Nincsenek elérhető csomagok';

  @override
  String get adminExperimentalIntegration => 'Kísérleti integráció';

  @override
  String get adminExperimentalWarning =>
      'A beépülő modulok beállításainak integrációja még kísérleti fázisban van. Előfordulhat, hogy egyes beállítási oldalak nem jelennek meg megfelelően.';

  @override
  String get continueAction => 'Folytatás';

  @override
  String adminPluginRemoveAfterRestart(String name) {
    return 'A(z) „$name” a szerver újraindítása után lesz eltávolítva';
  }

  @override
  String adminUninstallFailed(String error) {
    return 'Nem sikerült az eltávolítás: $error';
  }

  @override
  String adminPluginUpdating(String name, String version) {
    return 'A(z) „$name” frissítése a(z) v$version verzióra...';
  }

  @override
  String adminPluginLoadFailed(String error) {
    return 'Nem sikerült betölteni a beépülő modult: $error';
  }

  @override
  String get adminPluginNotFound => 'A beépülő modul nem található';

  @override
  String adminPluginVersion(String version) {
    return 'Verzió: $version';
  }

  @override
  String get adminEnablePlugin => 'Beépülő modul engedélyezése';

  @override
  String get adminPluginSettingsPage => 'Beépülő modul beállítási oldala';

  @override
  String get adminRevisionHistory => 'Revíziótörténet';

  @override
  String get adminNoChangelog => 'Nem érhető el változásnapló.';

  @override
  String get adminRemoveRepository => 'Adattár eltávolítása';

  @override
  String adminRemoveRepositoryConfirm(String name) {
    return 'Biztosan el szeretnéd távolítani a(z) „$name” adattárat?';
  }

  @override
  String adminRepositoriesSaveFailed(String error) {
    return 'Nem sikerült menteni az adattárakat: $error';
  }

  @override
  String adminRepositoriesLoadFailed(String error) {
    return 'Nem sikerült betölteni az adattárakat: $error';
  }

  @override
  String get adminRepositoryNameHint => 'például Jellyfin stabil';

  @override
  String get adminRepositoryUrl => 'Adattár URL-je';

  @override
  String get adminAddEntry => 'Bejegyzés hozzáadása';

  @override
  String get adminInvalidUrl => 'Érvénytelen URL';

  @override
  String adminPluginSettingsLoadFailed(String error) {
    return 'Nem sikerült betölteni a beépülő modul beállításait: $error';
  }

  @override
  String adminCouldNotOpenUrl(String uri) {
    return 'Nem sikerült megnyitni a(z) $uri címet';
  }

  @override
  String get adminOpenInBrowser => 'Megnyitás böngészőben';

  @override
  String get adminOpenExternally => 'Megnyitás külső lejátszóval';

  @override
  String get adminGeneralSettings => 'Általános beállítások';

  @override
  String get adminServerName => 'Szerver neve';

  @override
  String get adminPreferredMetadataCountry =>
      'Előnyben részesített metaadatok országa';

  @override
  String get adminCachePath => 'Gyorsítótár elérési útja';

  @override
  String get adminMetadataPath => 'Metaadatok elérési útja';

  @override
  String get adminLibraryScanConcurrency =>
      'A könyvtári szkennelés párhuzamossága';

  @override
  String get adminParallelImageEncodingLimit => 'Párhuzamos képkódolási korlát';

  @override
  String get adminSlowResponseThreshold => 'Lassú válaszküszöb (ms)';

  @override
  String get adminBrandingLoadFailed =>
      'Nem sikerült betölteni a márkaépítési beállításokat';

  @override
  String get adminLoginDisclaimer => 'Bejelentkezési felelősség kizárása';

  @override
  String get adminLoginDisclaimerHint => 'HTML a bejelentkezési űrlap alatt';

  @override
  String get adminCustomCss => 'Egyedi CSS';

  @override
  String get adminCustomCssHint => 'A webes felületre alkalmazott egyedi CSS';

  @override
  String get adminEnableSplashScreen => 'Indítóképernyő engedélyezése';

  @override
  String get adminStreamingLoadFailed =>
      'Nem sikerült betölteni a streamelési beállításokat';

  @override
  String get adminStreamingDescription =>
      'Globális adatfolyam-bitráta-korlátok beállítása a távoli kapcsolatokhoz.';

  @override
  String get adminRemoteBitrateLimitMbps =>
      'Távoli kliens bitráta-korlátja (Mbps)';

  @override
  String get adminLeaveEmptyForUnlimited =>
      'Hagyd üresen, vagy adj meg 0-t a korlátlanhoz';

  @override
  String get adminPlaybackLoadFailed =>
      'Nem sikerült betölteni a lejátszási beállításokat';

  @override
  String get adminHardwareAcceleration => 'Hardveres gyorsítás';

  @override
  String get adminVaapiDevice => 'VA-API eszköz';

  @override
  String get adminEnableHardwareEncoding => 'Hardveres kódolás engedélyezése';

  @override
  String get adminEnableHardwareDecoding =>
      'Hardveres dekódolás engedélyezése:';

  @override
  String get adminEncodingThreads => 'Kódolási szálak';

  @override
  String get adminAutomatic => '0 = automatikus';

  @override
  String get adminTranscodingTempPath => 'Ideiglenes átkódolási útvonal';

  @override
  String get adminEnableFallbackFont => 'Tartalék betűtípus engedélyezése';

  @override
  String get adminFallbackFontPath => 'Tartalék betűtípus elérési útja';

  @override
  String get adminAllowSegmentDeletion => 'Szegmens törlésének engedélyezése';

  @override
  String get adminSegmentKeepSeconds => 'Szegmens megtartása (másodperc)';

  @override
  String get adminThrottleBuffering => 'Pufferelés korlátozása';

  @override
  String get adminTrickplayLoadFailed =>
      'Nem sikerült betölteni a Trickplay-beállításokat';

  @override
  String get adminEnableHardwareAcceleration =>
      'Hardveres gyorsítás engedélyezése';

  @override
  String get adminEnableKeyFrameExtraction =>
      'Csak a kulcskockák kinyerésének engedélyezése';

  @override
  String get adminKeyFrameSubtitle => 'Gyorsabb, de kisebb pontosság';

  @override
  String get adminScanBehavior => 'Szkennelési viselkedés';

  @override
  String get adminProcessPriority => 'A folyamat prioritása';

  @override
  String get adminImageSettings => 'Képbeállítások';

  @override
  String get adminIntervalMs => 'Időköz (ms)';

  @override
  String get adminCaptureFrameSubtitle => 'Képkockák rögzítésének gyakorisága';

  @override
  String get adminWidthResolutions => 'Szélességi felbontások';

  @override
  String get adminTileWidth => 'Csempe szélessége';

  @override
  String get adminTileHeight => 'Csempe magassága';

  @override
  String get adminQualitySubtitle =>
      'Alacsonyabb érték = jobb minőség, nagyobb fájlok';

  @override
  String get adminProcessThreads => 'Folyamatszálak';

  @override
  String get adminResumeLoadFailed =>
      'Nem sikerült betölteni a folytatási beállításokat';

  @override
  String get adminResumeDescription =>
      'Konfiguráld, hogy a tartalom mikor legyen részben vagy teljesen lejátszottként megjelölve.';

  @override
  String get adminMinResumePercentage => 'Minimális folytatási százalék';

  @override
  String get adminMinResumeSubtitle =>
      'A haladás mentéséhez a tartalmat ezen a százalékon túl kell lejátszani';

  @override
  String get adminMaxResumePercentage => 'Maximális folytatási százalék';

  @override
  String get adminMaxResumeSubtitle =>
      'A tartalom e százalék után teljesen lejátszottnak minősül';

  @override
  String get adminMinResumeDuration =>
      'Minimális folytatási időtartam (másodperc)';

  @override
  String get adminMinResumeDurationSubtitle =>
      'Az ennél rövidebb elemek lejátszása nem folytatható';

  @override
  String get adminMinAudiobookResume =>
      'A hangoskönyv-folytatás minimális százaléka';

  @override
  String get adminMaxAudiobookResume =>
      'A hangoskönyv-folytatás maximális százaléka';

  @override
  String get adminNetworkingLoadFailed =>
      'Nem sikerült betölteni a hálózati beállításokat';

  @override
  String get adminNetworkingWarning =>
      'A hálózati beállítások módosítása a szerver újraindítását teheti szükségessé.';

  @override
  String get adminEnableRemoteAccess => 'Távoli hozzáférés engedélyezése';

  @override
  String get ports => 'Portok';

  @override
  String get adminHttpPort => 'HTTP-port';

  @override
  String get adminHttpsPort => 'HTTPS-port';

  @override
  String get adminPublicHttpsPort => 'Nyilvános HTTPS-port';

  @override
  String get adminBaseUrl => 'Alap URL';

  @override
  String get adminBaseUrlHint => 'például /jellyfin';

  @override
  String get https => 'HTTPS';

  @override
  String get adminEnableHttps => 'HTTPS engedélyezése';

  @override
  String get adminLocalNetwork => 'Helyi hálózat';

  @override
  String get adminLocalNetworkAddresses => 'Helyi hálózati címek';

  @override
  String get adminKnownProxies => 'Ismert proxyk';

  @override
  String get adminRemoteIpFilter => 'Távoli IP-szűrő';

  @override
  String get adminRemoteIpFilterEntries => 'Távoli IP-szűrő';

  @override
  String get adminCertificatePath => 'Tanúsítvány elérési útja';

  @override
  String get whitelist => 'Fehérlista';

  @override
  String get blacklist => 'Feketelista';

  @override
  String get notSet => 'Nincs beállítva';

  @override
  String adminMetadataLoadFailed(String error) {
    return 'Nem sikerült betölteni a metaadatokat: $error';
  }

  @override
  String get adminRefreshMetadata => 'Metaadatok frissítése';

  @override
  String get recursive => 'Rekurzív';

  @override
  String get adminReplaceAllMetadata => 'Összes metaadat cseréje';

  @override
  String get adminMetadataRefreshRequested => 'Metaadatok frissítése kérve';

  @override
  String adminMetadataRefreshFailed(String error) {
    return 'Nem sikerült frissíteni a metaadatokat: $error';
  }

  @override
  String get adminNoRemoteMatches => 'Nem található távoli egyezés';

  @override
  String get adminRemoteResults => 'Távoli eredmények';

  @override
  String get adminRemoteMetadataApplied => 'Távoli metaadatok alkalmazva';

  @override
  String adminRemoteSearchFailed(String error) {
    return 'Távoli keresés sikertelen: $error';
  }

  @override
  String get adminUpdateContentType => 'Tartalomtípus frissítése';

  @override
  String get adminContentType => 'Tartalomtípus';

  @override
  String get adminContentTypeUpdated => 'Tartalomtípus frissítve';

  @override
  String adminContentTypeUpdateFailed(String error) {
    return 'Nem sikerült frissíteni a tartalomtípust: $error';
  }

  @override
  String get adminMetadataEditorLoadFailed =>
      'Nem sikerült betölteni a metaadatszerkesztőt';

  @override
  String get adminNoPeopleEntries => 'Nincsenek személybejegyzések';

  @override
  String get adminNoExternalIds => 'Nem állnak rendelkezésre külső azonosítók';

  @override
  String adminImageUpdated(String imageType) {
    return '$imageType kép frissítve';
  }

  @override
  String adminImageDownloadFailed(String error) {
    return 'Nem sikerült letölteni a képet: $error';
  }

  @override
  String get adminUnsupportedImageFormat => 'Nem támogatott képformátum';

  @override
  String get adminImageReadFailed =>
      'Nem sikerült beolvasni a kiválasztott képet';

  @override
  String adminImageUploaded(String imageType) {
    return '$imageType kép feltöltve';
  }

  @override
  String adminImageUploadFailed(String error) {
    return 'Nem sikerült feltölteni a képet: $error';
  }

  @override
  String adminDeleteImage(String imageType) {
    return '$imageType kép törlése';
  }

  @override
  String adminImageDeleted(String imageType) {
    return '$imageType kép törölve';
  }

  @override
  String adminImageDeleteFailed(String error) {
    return 'Nem sikerült törölni a képet: $error';
  }

  @override
  String get adminAllProviders => 'Minden szolgáltató';

  @override
  String get adminNoRemoteImages => 'Nem találhatók távoli képek';

  @override
  String adminTunerDiscoveryFailed(String error) {
    return 'Tuner felderítése sikertelen: $error';
  }

  @override
  String get adminTunerTypeM3u => 'M3U-tuner';

  @override
  String get adminTunerTypeHdHomerun => 'HDHomeRun';

  @override
  String get adminTunerFileOrUrl => 'Fájl vagy URL';

  @override
  String get adminTunerIpAddress => 'Tuner IP-címe';

  @override
  String get adminTunerFriendlyName => 'Barátságos név';

  @override
  String get adminTunerUserAgent => 'User agent';

  @override
  String get adminTunerCount => 'Egyidejű kapcsolatok korlátja';

  @override
  String get adminTunerCountHelp =>
      'A tuner által egyidejűleg engedélyezett streamek maximális száma. Állítsd 0-ra a korlátlanhoz.';

  @override
  String get adminTunerFallbackBitrate =>
      'Tartalék maximális streamelési bitráta';

  @override
  String get adminTunerImportFavoritesOnly =>
      'Csak a kedvenc csatornák importálása';

  @override
  String get adminTunerAllowHwTranscoding =>
      'Hardveres átkódolás engedélyezése';

  @override
  String get adminTunerAllowFmp4 => 'fMP4 átkódolási konténer engedélyezése';

  @override
  String get adminTunerAllowStreamSharing => 'Streammegosztás engedélyezése';

  @override
  String get adminTunerEnableStreamLooping => 'Streamismétlés engedélyezése';

  @override
  String get adminTunerIgnoreDts => 'DTS figyelmen kívül hagyása';

  @override
  String get adminTunerReadAtNativeFramerate =>
      'Bemenet olvasása natív képsebességgel';

  @override
  String get adminProviderXmltv => 'XMLTV';

  @override
  String get adminProviderSchedulesDirect => 'Schedules Direct';

  @override
  String get adminXmltvPath => 'Fájl vagy URL';

  @override
  String get adminXmltvMoviePrefix => 'Filmelőtag';

  @override
  String get adminXmltvMovieCategories => 'Filmkategóriák';

  @override
  String get adminXmltvCategoriesHelp =>
      'Több kategória elválasztásához használj függőleges vonalat.';

  @override
  String get adminXmltvKidsCategories => 'Gyerekkategóriák';

  @override
  String get adminXmltvNewsCategories => 'Hírkategóriák';

  @override
  String get adminXmltvSportsCategories => 'Sportkategóriák';

  @override
  String get adminSdUsername => 'Felhasználónév';

  @override
  String get adminSdPassword => 'Jelszó';

  @override
  String get adminSdCountry => 'Ország';

  @override
  String get adminSdCountrySelect => 'Válassz országot';

  @override
  String get adminSdPostalCode => 'Irányítószám';

  @override
  String get adminEnableAllTuners => 'Összes tuner engedélyezése';

  @override
  String adminTunerRemoveFailed(String error) {
    return 'Nem sikerült eltávolítani a tunert: $error';
  }

  @override
  String adminProviderRemoveFailed(String error) {
    return 'Nem sikerült eltávolítani a szolgáltatót: $error';
  }

  @override
  String get adminSeriesRecordingPath => 'Sorozatok felvételi útvonala';

  @override
  String get adminMovieRecordingPath => 'Filmek felvételi útvonala';

  @override
  String get adminGuideDaysAuto => 'Automatikus';

  @override
  String get adminRecordingPostProcessor => 'Utófeldolgozó alkalmazás útvonala';

  @override
  String get adminRecordingPostProcessorArgs => 'Utófeldolgozó argumentumai';

  @override
  String get adminSaveRecordingNfo => 'Felvétel NFO-metaadatainak mentése';

  @override
  String get adminSaveRecordingImages => 'Felvétel képeinek mentése';

  @override
  String get adminLiveTvSectionPaths => 'Felvételi útvonalak';

  @override
  String get adminLiveTvSectionPostProcessing => 'Utófeldolgozás';

  @override
  String adminSettingsSaveFailed(String error) {
    return 'Nem sikerült menteni a beállításokat: $error';
  }

  @override
  String get adminLiveTvLoadFailed =>
      'Nem sikerült betölteni az élő tévéadás adminisztrációját';

  @override
  String get adminTunerDevices => 'Tuner eszközök';

  @override
  String get adminNoTunerHosts => 'Nincs beállítva tunergazda';

  @override
  String get adminGuideProviders => 'Műsorújság-szolgáltatók';

  @override
  String get adminGuideRefreshStarted =>
      'Műsorújság-adatok frissítése elindult';

  @override
  String get adminGuideRefreshUnavailable =>
      'A műsorújság-frissítési feladat nem érhető el ezen a szerveren.';

  @override
  String get adminNoListingProviders =>
      'Nincsenek beállítva műsorújság-szolgáltatók';

  @override
  String get adminSettingsSaved => 'A beállítások elmentve';

  @override
  String get adminBackupsNotAvailable =>
      'Biztonsági másolatok nem érhetők el ezen a szerver builden.';

  @override
  String get adminRestoreWarning1 =>
      'A visszaállítás az ÖSSZES jelenlegi szerveradatot lecseréli a biztonsági mentési adatokra.';

  @override
  String get adminRestoreWarning2 =>
      'A jelenlegi szerverbeállítások, felhasználók és könyvtáradatok felülíródnak.';

  @override
  String get adminRestoreWarning3 =>
      'A szerver a visszaállítás után újraindul.';

  @override
  String adminRestoreConfirmMessage(String name) {
    return 'Visszaállítod a(z) $name biztonsági mentést most?';
  }

  @override
  String get adminBackupsTitle => 'Biztonsági mentések';

  @override
  String get adminUnknownDate => 'Ismeretlen dátum';

  @override
  String get adminUnnamedBackup => 'Névtelen biztonsági mentés';

  @override
  String get adminApply => 'Alkalmaz';

  @override
  String get adminLogsTitle => 'Szervernaplók';

  @override
  String get adminLogsNewestFirst => 'Legújabb első';

  @override
  String get adminLogsOldestFirst => 'Legrégebbi első';

  @override
  String get adminLogsJustNow => 'Éppen most';

  @override
  String adminLogsMinutesAgo(int minutes) {
    return '$minutes perce';
  }

  @override
  String adminLogsHoursAgo(int hours) {
    return '$hours órája';
  }

  @override
  String adminLogsDaysAgo(int days) {
    return '$days napja';
  }

  @override
  String adminLogViewerLoadFailed(String fileName) {
    return 'Nem sikerült betölteni a(z) $fileName fájlt';
  }

  @override
  String adminLogViewerMatches(int count) {
    return '$count találat';
  }

  @override
  String get adminLogViewerNoMatches => 'Nincsenek egyező sorok';

  @override
  String get adminMetadataEditorTitle => 'Metaadat-szerkesztő';

  @override
  String get adminMetadataIdentify => 'Azonosítás';

  @override
  String get adminMetadataType => 'Típus';

  @override
  String get adminMetadataDetails => 'Részletek';

  @override
  String get adminMetadataExternalIds => 'Külső azonosítók';

  @override
  String get adminMetadataImages => 'Képek';

  @override
  String get adminMetadataFieldTitle => 'Cím';

  @override
  String get adminMetadataFieldSortTitle => 'Rendezési cím';

  @override
  String get adminMetadataFieldOriginalTitle => 'Eredeti cím';

  @override
  String get adminMetadataFieldPremiereDate => 'Premier dátuma (ÉÉÉÉ-HH-NN)';

  @override
  String get adminMetadataFieldEndDate => 'Befejezés dátuma (ÉÉÉÉ-HH-NN)';

  @override
  String get adminMetadataFieldProductionYear => 'Gyártási év';

  @override
  String get adminMetadataFieldOfficialRating => 'Hivatalos minősítés';

  @override
  String get adminMetadataFieldCommunityRating => 'Közösségi minősítés';

  @override
  String get adminMetadataFieldCriticRating => 'Kritikus értékelés';

  @override
  String get adminMetadataFieldCustomRating => 'Egyéni értékelés';

  @override
  String get adminMetadataFieldTagline => 'Címsor';

  @override
  String get adminMetadataFieldOverview => 'Áttekintés';

  @override
  String get adminMetadataFieldDisplayOrder => 'Megjelenítési sorrend';

  @override
  String get adminMetadataDisplayOrderAired => 'Sugárzási';

  @override
  String get adminMetadataDisplayOrderOriginalAirDate =>
      'Eredeti sugárzási dátum';

  @override
  String get adminMetadataDisplayOrderAbsolute => 'Abszolút';

  @override
  String get adminMetadataDisplayOrderDvd => 'DVD';

  @override
  String get adminMetadataDisplayOrderDigital => 'Digitális';

  @override
  String get adminMetadataDisplayOrderStoryArc => 'Történetív';

  @override
  String get adminMetadataDisplayOrderProduction => 'Gyártási';

  @override
  String get adminMetadataDisplayOrderTv => 'TV';

  @override
  String get adminMetadataDisplayOrderAlternate => 'Alternatív';

  @override
  String get adminMetadataDisplayOrderRegional => 'Regionális';

  @override
  String get adminMetadataDisplayOrderAlternateDvd => 'Alternatív DVD';

  @override
  String get adminMetadataDisplayOrderDateModified => 'Módosítás dátuma';

  @override
  String get adminMetadataDisplayOrderSortName => 'Rendezési név';

  @override
  String get adminMetadataDisplayOrderReleaseDate => 'Megjelenés dátuma';

  @override
  String get adminMetadataSettings => 'Metaadat-beállítások';

  @override
  String get adminMetadataDownloadLanguage =>
      'Előnyben részesített letöltési nyelv';

  @override
  String get adminMetadataCountryRegion => 'Ország/régió';

  @override
  String get adminMetadataInheritHelp =>
      'Hagyd „Alapértelmezett” értéken, hogy a szülőelemtől vagy a szerver alapbeállításától örökölje.';

  @override
  String get adminMetadataField3DFormat => '3D formátum';

  @override
  String get adminMetadataPersonKindActor => 'Színész';

  @override
  String get adminMetadataPersonKindDirector => 'Rendező';

  @override
  String get adminMetadataPersonKindComposer => 'Zeneszerző';

  @override
  String get adminMetadataPersonKindWriter => 'Forgatókönyvíró';

  @override
  String get adminMetadataPersonKindGuestStar => 'Vendégszereplő';

  @override
  String get adminMetadataPersonKindProducer => 'Producer';

  @override
  String get adminMetadataPersonKindConductor => 'Karmester';

  @override
  String get adminMetadataPersonKindLyricist => 'Dalszövegíró';

  @override
  String get adminMetadataPersonKindArranger => 'Hangszerelő';

  @override
  String get adminMetadataPersonKindEngineer => 'Hangmérnök';

  @override
  String get adminMetadataPersonKindMixer => 'Keverőmérnök';

  @override
  String get adminMetadataPersonKindRemixer => 'Remixelő';

  @override
  String get adminMetadataPersonKindCreator => 'Alkotó';

  @override
  String get adminMetadataPersonKindArtist => 'Előadó';

  @override
  String get adminMetadataPersonKindAlbumArtist => 'Album előadója';

  @override
  String get adminMetadataPersonKindAuthor => 'Szerző';

  @override
  String get adminMetadataPersonKindIllustrator => 'Illusztrátor';

  @override
  String get adminMetadataPersonKindPenciller => 'Ceruzarajzoló';

  @override
  String get adminMetadataPersonKindInker => 'Tuskihúzó';

  @override
  String get adminMetadataPersonKindColorist => 'Színező';

  @override
  String get adminMetadataPersonKindLetterer => 'Szövegbeíró';

  @override
  String get adminMetadataPersonKindCoverArtist => 'Borítótervező';

  @override
  String get adminMetadataPersonKindEditor => 'Szerkesztő';

  @override
  String get adminMetadataPersonKindTranslator => 'Fordító';

  @override
  String get adminMetadataPersonKindNarrator => 'Narrátor';

  @override
  String get adminMetadataAirDays => 'Sugárzási napok';

  @override
  String get adminMetadataLockItem =>
      'Elem zárolása a jövőbeni metaadat-módosítások megakadályozására';

  @override
  String get adminMetadataEnabledFields => 'Engedélyezett mezők';

  @override
  String get adminMetadataEnabledFieldsHelp =>
      'Vedd ki a pipát egy mező elől a zárolásához, hogy az adatai ne változhassanak meg.';

  @override
  String get adminMetadataLockFieldName => 'Név';

  @override
  String get adminMetadataLockFieldOverview => 'Áttekintés';

  @override
  String get adminMetadataLockFieldGenres => 'Műfajok';

  @override
  String get adminMetadataLockFieldOfficialRating => 'Korhatár-besorolás';

  @override
  String get adminMetadataLockFieldCast => 'Személyek';

  @override
  String get adminMetadataLockFieldProductionLocations => 'Gyártási helyszínek';

  @override
  String get adminMetadataLockFieldBirthLocation => 'Születési hely';

  @override
  String get adminMetadataLockFieldRuntime => 'Játékidő';

  @override
  String get adminMetadataLockFieldStudios => 'Stúdiók';

  @override
  String get adminMetadataLockFieldTags => 'Címkék';

  @override
  String get adminMetadataGenres => 'Műfajok';

  @override
  String get adminMetadataTags => 'Címkék';

  @override
  String get adminMetadataStudios => 'Stúdiók';

  @override
  String get adminMetadataPeople => 'Emberek';

  @override
  String get adminMetadataAddGenre => 'Műfaj hozzáadása';

  @override
  String get adminMetadataAddTag => 'Címke hozzáadása';

  @override
  String get adminMetadataAddStudio => 'Stúdió hozzáadása';

  @override
  String get adminMetadataAddPerson => 'Személy hozzáadása';

  @override
  String get adminMetadataEditPerson => 'Személy szerkesztése';

  @override
  String get adminMetadataRole => 'Szerep';

  @override
  String get adminMetadataImagePrimary => 'Elsődleges';

  @override
  String get adminMetadataImageBackdrop => 'Háttér';

  @override
  String get adminMetadataImageLogo => 'Logó';

  @override
  String get adminMetadataImageBanner => 'Bannerkép';

  @override
  String get adminMetadataImageThumb => 'Bélyegkép';

  @override
  String get adminMetadataProvider => 'Szolgáltató';

  @override
  String adminMetadataImageUpdated(String imageType) {
    return '$imageType kép frissítve';
  }

  @override
  String adminMetadataImageUploaded(String imageType) {
    return '$imageType kép feltöltve';
  }

  @override
  String adminMetadataImageDeleted(String imageType) {
    return '$imageType kép törölve';
  }

  @override
  String adminMetadataImageDownloadFailed(String error) {
    return 'Nem sikerült letölteni a képet: $error';
  }

  @override
  String get adminMetadataImageReadFailed =>
      'Nem sikerült beolvasni a kiválasztott képet';

  @override
  String adminMetadataImageUploadFailed(String error) {
    return 'Nem sikerült feltölteni a képet: $error';
  }

  @override
  String adminMetadataDeleteImageTitle(String imageType) {
    return '$imageType kép törlése';
  }

  @override
  String get adminMetadataDeleteImageContent =>
      'Ezzel eltávolítod az aktuális képet az elemből.';

  @override
  String adminMetadataImageDeleteFailed(String error) {
    return 'Nem sikerült törölni a képet: $error';
  }

  @override
  String adminMetadataChooseImage(String imageType) {
    return 'Válassz $imageType képet';
  }

  @override
  String get adminMetadataUpload => 'Feltöltés';

  @override
  String get adminMetadataUpdate => 'Frissítés';

  @override
  String get adminMetadataRemoteImage => 'Távoli kép';

  @override
  String get adminPluginsInstalled => 'Telepítve';

  @override
  String get adminPluginsCatalog => 'Katalógus';

  @override
  String get adminPluginsActive => 'Aktív';

  @override
  String get adminPluginsRestart => 'Újraindítás';

  @override
  String get adminPluginsRestartRequired => 'Újraindítás szükséges';

  @override
  String get adminPluginsNoSearchResults =>
      'Egyetlen beépülő modul sem felel meg a keresésnek';

  @override
  String get adminPluginsNoneInstalled => 'Nincs telepítve beépülő modul';

  @override
  String get adminPluginsNoneActive => 'Nincs aktív bővítmény';

  @override
  String get adminPluginsNoneRequireRestart =>
      'Egyik bővítmény miatt sem kell újraindítani a szervert';

  @override
  String adminPluginsUpdateAvailable(String version) {
    return 'Frissítés érhető el: v$version';
  }

  @override
  String get adminPluginsUpdateAvailableGeneric => 'Frissítés elérhető';

  @override
  String get adminPluginsPendingRemoval =>
      'Újraindítás utáni eltávolításra vár';

  @override
  String get adminPluginsChangesPending =>
      'A változtatások újraindításra várnak';

  @override
  String get adminPluginsEnable => 'Engedélyezés';

  @override
  String get adminPluginsDisable => 'Letiltás';

  @override
  String get adminPluginsInstallUpdate => 'Frissítés telepítése';

  @override
  String adminPluginsInstallUpdateVersioned(String version) {
    return 'Frissítés telepítése (v$version)';
  }

  @override
  String get adminPluginsCatalogNoSearchResults =>
      'Nincs a keresésnek megfelelő csomag';

  @override
  String get adminPluginsCatalogEmpty => 'Nincsenek elérhető csomagok';

  @override
  String adminPluginsInstalling(String name) {
    return 'A(z) „$name” telepítése folyamatban van...';
  }

  @override
  String get adminPluginDetailExperimental => 'Kísérleti integráció';

  @override
  String get adminPluginDetailExperimentalContent =>
      'A beépülő modulok beállításainak integrációja még csak kísérleti jellegű. Előfordulhat, hogy egyes mezők vagy elrendezések még nem jelennek meg megfelelően.';

  @override
  String get adminPluginDetailToggle404 =>
      'Nem sikerült átkapcsolni a beépülő modult. A szerver nem találta a beépülő modul ezen verzióját. Próbáld meg frissíteni a beépülő modulokat, majd próbáld újra.';

  @override
  String get adminPluginDetailToggleDioError =>
      'Nem sikerült átkapcsolni a beépülő modult. Kérlek, ellenőrizd a szervernaplókat a részletekért.';

  @override
  String adminPluginDetailSettingsTitle(String name) {
    return '$name beállítások';
  }

  @override
  String get adminPluginDetailDetails => 'Részletek';

  @override
  String get adminPluginDetailDeveloper => 'Fejlesztő';

  @override
  String get adminPluginDetailRepository => 'Adattár';

  @override
  String get adminPluginDetailBundled => 'Csomagban';

  @override
  String get adminPluginDetailEnablePlugin => 'Beépülő modul engedélyezése';

  @override
  String get adminPluginDetailRestartRequired =>
      'A változtatások életbe léptetéséhez a szerver újraindítása szükséges.';

  @override
  String get adminPluginDetailRemovalPending =>
      'Ez a beépülő modul eltávolításra kerül a szerver újraindítása után.';

  @override
  String get adminPluginDetailMalfunctioned =>
      'Ez a beépülő modul meghibásodott, és előfordulhat, hogy nem működik megfelelően.';

  @override
  String get adminPluginDetailNotSupported =>
      'Ezt a beépülő modult a jelenlegi szerververzió nem támogatja.';

  @override
  String get adminPluginDetailSuperseded =>
      'Ezt a beépülő modult egy újabb verzió váltotta fel.';

  @override
  String adminReposLoadFailed(String error) {
    return 'Nem sikerült betölteni a tárolókat: $error';
  }

  @override
  String get adminReposRemoveTitle => 'Adattár eltávolítása';

  @override
  String adminReposRemoveConfirm(String name) {
    return 'Biztosan el akarod távolítani a(z) „$name” elemet?';
  }

  @override
  String get adminReposRemove => 'Eltávolítás';

  @override
  String adminReposSaveFailed(String error) {
    return 'Nem sikerült menteni a tárolókat: $error';
  }

  @override
  String get adminReposEmpty => 'Nincsenek beállítva tárolók';

  @override
  String get adminReposEmptySubtitle =>
      'Adj hozzá egy adattárat az elérhető beépülő modulok böngészéséhez';

  @override
  String get adminReposUnnamed => '(névtelen)';

  @override
  String get adminReposEditTitle => 'Adattár szerkesztése';

  @override
  String get adminReposAddTitle => 'Adattár hozzáadása';

  @override
  String get adminReposUrl => 'Adattár URL-je';

  @override
  String get adminReposNameHint => 'például Jellyfin stabil';

  @override
  String get adminPluginSettingsInvalidUrl => 'Érvénytelen URL';

  @override
  String get adminGeneralSettingsTitle => 'Általános beállítások';

  @override
  String get adminGeneralMetadataLanguage =>
      'Előnyben részesített metaadat-nyelv';

  @override
  String get adminGeneralMetadataLanguageHint => 'például en, de, fr';

  @override
  String get adminGeneralMetadataCountry =>
      'Előnyben részesített metaadatok országa';

  @override
  String get adminGeneralMetadataCountryHint => 'például USA, DE, FR';

  @override
  String get adminGeneralLibraryScanConcurrency =>
      'A könyvtár-beolvasás párhuzamossága';

  @override
  String get adminGeneralImageEncodingLimit => 'Párhuzamos képkódolási korlát';

  @override
  String get adminUnknownError => 'Ismeretlen hiba';

  @override
  String get adminBrowse => 'Tallózás';

  @override
  String get adminCloseBrowser => 'Böngésző bezárása';

  @override
  String get adminNetworkingTitle => 'Hálózat';

  @override
  String get adminNetworkingRestartWarning =>
      'A hálózati beállítások módosítása a szerver újraindítását teheti szükségessé.';

  @override
  String get adminNetworkingEnableHttps => 'HTTPS engedélyezése';

  @override
  String get adminNetworkingAddressHint => 'például 192.168.1.0/24';

  @override
  String get adminNetworkingKnownProxies => 'Ismert proxyk';

  @override
  String get adminNetworkingProxyHint => 'például 10.0.0.1';

  @override
  String get adminNetworkingWhitelist => 'Fehérlista';

  @override
  String get adminNetworkingBlacklist => 'Feketelista';

  @override
  String get adminNetworkingAddEntry => 'Bejegyzés hozzáadása';

  @override
  String get adminBrandingTitle => 'Márkaépítés';

  @override
  String get adminBrandingLoginDisclaimer =>
      'Bejelentkezési felelősség kizárása';

  @override
  String get adminBrandingLoginDisclaimerHint =>
      'A bejelentkezési űrlap alatt megjelenő HTML';

  @override
  String get adminBrandingCustomCss => 'Egyedi CSS';

  @override
  String get adminBrandingCustomCssHint =>
      'A webes felületre alkalmazott egyedi CSS';

  @override
  String get adminBrandingEnableSplash => 'Indítóképernyő engedélyezése';

  @override
  String get adminBrandingSplashUpload => 'Kép feltöltése';

  @override
  String get adminBrandingSplashUploaded => 'Indítóképernyő frissítve';

  @override
  String get adminBrandingSplashUploadFailed =>
      'Nem sikerült feltölteni az indítóképernyőt';

  @override
  String get adminBrandingSplashDeleted => 'Indítóképernyő eltávolítva';

  @override
  String get adminBrandingNoSplash => 'Nincs egyéni indítóképernyő';

  @override
  String get adminPlaybackHwAccel => 'Hardveres gyorsítás';

  @override
  String get adminPlaybackHwAccelLabel => 'Hardveres gyorsítás';

  @override
  String get adminPlaybackEnableHwEncoding => 'Hardveres kódolás engedélyezése';

  @override
  String get adminPlaybackQsvDevice => 'QSV-eszköz';

  @override
  String get adminPlaybackEnhancedNvdec =>
      'Speciális NVDEC dekóder engedélyezése';

  @override
  String get adminPlaybackPreferNativeDecoder =>
      'A rendszer saját hardveres dekóderének előnyben részesítése';

  @override
  String get adminPlaybackColorDepth10Hevc => '10 bites HEVC dekódolás';

  @override
  String get adminPlaybackColorDepth10Vp9 => '10 bites VP9 dekódolás';

  @override
  String get adminPlaybackColorDepth10HevcRext =>
      'HEVC RExt 8/10 bites dekódolás';

  @override
  String get adminPlaybackColorDepth12HevcRext =>
      'HEVC RExt 12 bites dekódolás';

  @override
  String get adminPlaybackHwEncodingSection => 'Hardveres kódolás';

  @override
  String get adminPlaybackAllowHevcEncoding => 'HEVC kódolás engedélyezése';

  @override
  String get adminPlaybackAllowAv1Encoding => 'AV1 kódolás engedélyezése';

  @override
  String get adminPlaybackIntelLowPowerH264 =>
      'Alacsony fogyasztású Intel H.264 kódoló engedélyezése';

  @override
  String get adminPlaybackIntelLowPowerHevc =>
      'Alacsony fogyasztású Intel HEVC kódoló engedélyezése';

  @override
  String get adminPlaybackToneMapping => 'Tónusleképezés';

  @override
  String get adminPlaybackEnableTonemapping => 'Tónusleképezés engedélyezése';

  @override
  String get adminPlaybackEnableVppTonemapping =>
      'VPP tónusleképezés engedélyezése';

  @override
  String get adminPlaybackEnableVtTonemapping =>
      'VideoToolbox tónusleképezés engedélyezése';

  @override
  String get adminPlaybackTonemappingAlgorithm => 'Tónusleképezési algoritmus';

  @override
  String get adminPlaybackTonemappingMode => 'Tónusleképezési mód';

  @override
  String get adminPlaybackTonemappingRange => 'Tónusleképezési tartomány';

  @override
  String get adminPlaybackTonemappingDesat => 'Tónusleképezési deszaturáció';

  @override
  String get adminPlaybackTonemappingPeak => 'Tónusleképezési csúcsérték';

  @override
  String get adminPlaybackTonemappingParam => 'Tónusleképezési paraméter';

  @override
  String get adminPlaybackVppTonemappingBrightness =>
      'VPP-tónusleképezés fényereje';

  @override
  String get adminPlaybackVppTonemappingContrast =>
      'VPP-tónusleképezés kontrasztja';

  @override
  String get adminPlaybackEncoderPreset => 'Kódoló előbeállítása';

  @override
  String get adminPlaybackH264Crf => 'H.264 kódolás CRF értéke';

  @override
  String get adminPlaybackH265Crf => 'H.265 (HEVC) kódolás CRF értéke';

  @override
  String get adminPlaybackDeinterlaceMethod => 'Deinterlace-eljárás';

  @override
  String get adminPlaybackDeinterlaceDoubleRate =>
      'Képsebesség duplázása váltottsorosság megszüntetésekor';

  @override
  String get adminPlaybackAudioSection => 'Hang';

  @override
  String get adminPlaybackEnableAudioVbr =>
      'Változó bitsebességű (VBR) hangkódolás engedélyezése';

  @override
  String get adminPlaybackDownmixBoost => 'Hanglekeverés erősítése';

  @override
  String get adminPlaybackDownmixAlgorithm => 'Sztereó lekeverési algoritmus';

  @override
  String get adminPlaybackMaxMuxingQueue => 'Maximális muxolási sor mérete';

  @override
  String get adminPlaybackAutoOption => 'Automatikus';

  @override
  String get adminPlaybackEncoding => 'Kódolás';

  @override
  String get adminPlaybackEncodingThreads => 'Kódolási szálak';

  @override
  String get adminPlaybackFallbackFont => 'Tartalék betűtípus engedélyezése';

  @override
  String get adminPlaybackFallbackFontPath => 'Tartalék betűtípus elérési útja';

  @override
  String get adminPlaybackStreaming => 'Streamelés';

  @override
  String get adminResumeVideo => 'Videó';

  @override
  String get adminResumeAudiobooks => 'Hangoskönyvek';

  @override
  String get adminStreamingBitrateLimit =>
      'Távoli kliens bitsebesség-korlátja (Mbps)';

  @override
  String get adminStreamingBitrateLimitHint =>
      'Hagyd üresen, vagy adj meg 0-t a korlátlanhoz';

  @override
  String get adminTrickplayHwAccel => 'Hardveres gyorsítás engedélyezése';

  @override
  String get adminTrickplayHwEncoding => 'Hardveres kódolás engedélyezése';

  @override
  String get adminTrickplayKeyFrameOnly =>
      'Csak kulcskockák kinyerésének engedélyezése';

  @override
  String get adminTrickplayKeyFrameOnlySubtitle =>
      'Gyorsabb, de kisebb pontosság';

  @override
  String get adminTrickplayNonBlocking => 'Nem blokkoló';

  @override
  String get adminTrickplayBlocking => 'Blokkoló';

  @override
  String get adminTrickplayPriorityHigh => 'Magas';

  @override
  String get adminTrickplayPriorityAboveNormal => 'Normál felett';

  @override
  String get adminTrickplayPriorityNormal => 'Normál';

  @override
  String get adminTrickplayPriorityBelowNormal => 'Normál alatt';

  @override
  String get adminTrickplayPriorityIdle => 'Tétlen';

  @override
  String get adminTrickplayImageSettings => 'Képbeállítások';

  @override
  String get adminTrickplayInterval => 'Időköz (ms)';

  @override
  String get adminTrickplayIntervalSubtitle =>
      'Milyen gyakran rögzítse a képkockákat';

  @override
  String get adminTrickplayWidthResolutionsHint =>
      'Vesszővel elválasztott képpontszélességek (pl. 320)';

  @override
  String get adminTrickplayQuality => 'Minőség';

  @override
  String get adminTrickplayQScale => 'Minőségi skála';

  @override
  String get adminTrickplayQScaleSubtitle =>
      'Alacsonyabb értékek = jobb minőség, nagyobb fájlok';

  @override
  String get adminTrickplayJpegQuality => 'JPEG-minőség';

  @override
  String get adminTrickplayProcessing => 'Feldolgozás';

  @override
  String get adminTasksEmpty => 'Nem található ütemezett feladat';

  @override
  String get adminTasksNoFilterMatch =>
      'Egyetlen feladat sem felel meg az aktuális szűrőnek';

  @override
  String get adminTaskCancelling => 'Megszakítás...';

  @override
  String get adminTaskRunning => 'Fut...';

  @override
  String get adminTaskNeverRun => 'Soha nem futott';

  @override
  String get adminTaskStop => 'Leállítás';

  @override
  String get adminRunningTasks => 'Futó feladatok';

  @override
  String get adminTaskRun => 'Futtatás';

  @override
  String get adminTaskDetailLastExecution => 'Legutóbbi futtatás';

  @override
  String get adminTaskDetailStarted => 'Elindult';

  @override
  String get adminTaskDetailEnded => 'Véget ért';

  @override
  String get adminTaskDetailDuration => 'Időtartam';

  @override
  String get adminTaskDetailErrorLabel => 'Hiba:';

  @override
  String adminTaskTriggerDaily(String time) {
    return 'Naponta $time-kor';
  }

  @override
  String adminTaskTriggerWeekly(String day, String time) {
    return 'Minden $day $time-kor';
  }

  @override
  String get adminTaskTriggerStartup => 'Az alkalmazás indításakor';

  @override
  String get adminTaskTriggerTypeDaily => 'Napi';

  @override
  String get adminTaskTriggerTypeWeekly => 'Heti';

  @override
  String get adminTaskTriggerTypeInterval => 'Időközönként';

  @override
  String get adminTaskTriggerIntervalLabel => 'Intervallum';

  @override
  String get adminTaskTriggerEveryHour => 'Minden órában';

  @override
  String adminTaskTriggerHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count óra',
      one: '1 óra',
    );
    return '$_temp0';
  }

  @override
  String get adminTaskTriggerTime => 'Idő';

  @override
  String get adminActivityJustNow => 'Éppen most';

  @override
  String get adminActivityLastHour => 'Elmúlt óra';

  @override
  String get adminActivityToday => 'Ma';

  @override
  String get adminActivityYesterday => 'Tegnap';

  @override
  String get adminActivityOlder => 'Régebbi';

  @override
  String adminActivityDaysAgo(int days) {
    return '$days napja';
  }

  @override
  String adminActivityHoursAgo(int hours) {
    return '$hours órája';
  }

  @override
  String adminActivityMinutesAgo(int minutes) {
    return '$minutes perce';
  }

  @override
  String get adminActivityNow => 'most';

  @override
  String adminActivityMinutesShort(int minutes) {
    return '$minutes p';
  }

  @override
  String adminActivityHoursShort(int hours) {
    return '$hours ó';
  }

  @override
  String adminActivityDaysShort(int days) {
    return '$days n';
  }

  @override
  String adminActivityDateShort(int month, int day) {
    return '$month. $day.';
  }

  @override
  String get adminTrickplayDescription =>
      'Állítsd be a gyorstekerési (trickplay) képek generálását az előnézeti képekhez.';

  @override
  String get adminNetworkingPublicHttpsPort => 'Nyilvános HTTPS-port';

  @override
  String get adminNetworkingBaseUrl => 'Alap URL';

  @override
  String get adminNetworkingBaseUrlHint => 'például /jellyfin';

  @override
  String get adminNetworkingPublicHttpPort => 'Nyilvános HTTP-port';

  @override
  String get adminNetworkingRequireHttps => 'HTTPS megkövetelése';

  @override
  String get adminNetworkingRequireHttpsHint =>
      'Minden távoli kérést irányíts át HTTPS-re. Nincs hatása, ha a szervernek nincs érvényes tanúsítványa.';

  @override
  String get adminNetworkingCertPassword => 'Tanúsítvány jelszava';

  @override
  String get adminNetworkingEnableIpv4 => 'IPv4 engedélyezése';

  @override
  String get adminNetworkingEnableIpv6 => 'IPv6 engedélyezése';

  @override
  String get adminNetworkingLocalSubnets => 'Helyi hálózatok (LAN)';

  @override
  String get adminNetworkingRemoteIpFilterLabel => 'Távoli IP-szűrő';

  @override
  String get adminPlaybackVaapiDevice => 'VA-API eszköz';

  @override
  String get adminPlaybackAutomatic => '0 = automatikus';

  @override
  String get adminPlaybackTranscodeTempPath =>
      'Átkódolás ideiglenes elérési útja';

  @override
  String get adminPlaybackSegmentDeletion =>
      'Szegmensek törlésének engedélyezése';

  @override
  String get adminPlaybackSegmentKeep => 'Szegmensek megőrzése (másodperc)';

  @override
  String get adminPlaybackThrottleBuffering => 'Pufferelés korlátozása';

  @override
  String get adminPlaybackThrottleDelay =>
      'Visszafogási késleltetés (másodperc)';

  @override
  String get adminPlaybackEnableSubtitleExtraction =>
      'Feliratok menet közbeni kinyerésének engedélyezése';

  @override
  String get adminResumeMinPct => 'Minimális folytatási százalék';

  @override
  String get adminResumeMinPctSubtitle =>
      'A haladás mentéséhez a tartalmat ezen a százalékon túl kell lejátszani';

  @override
  String get adminResumeMaxPct => 'Maximális folytatási százalék';

  @override
  String get adminResumeMaxPctSubtitle =>
      'A tartalom e százalék után teljesen lejátszottnak minősül';

  @override
  String get adminResumeMinDuration =>
      'Folytatás minimális időtartama (másodperc)';

  @override
  String get adminResumeMinDurationSubtitle =>
      'Az ennél rövidebb elemek lejátszása nem folytatható';

  @override
  String get adminTrickplayScanBehavior => 'Szkennelési viselkedés';

  @override
  String get adminTrickplayProcessPriority => 'Folyamat prioritása';

  @override
  String get adminTrickplayTileWidth => 'Csempe szélessége';

  @override
  String get adminTrickplayTileHeight => 'Csempe magassága';

  @override
  String get adminTrickplayProcessThreads => 'Feldolgozási szálak';

  @override
  String get adminTrickplayWidthResolutions => 'Szélességi felbontások';

  @override
  String get adminMetadataDefault => 'Alapértelmezett';

  @override
  String get adminMetadataContentTypeUpdated => 'Tartalomtípus frissítve';

  @override
  String adminMetadataContentTypeFailed(String error) {
    return 'Nem sikerült frissíteni a tartalomtípust: $error';
  }

  @override
  String get adminGeneralSlowResponseThreshold => 'Lassú válaszküszöb (ms)';

  @override
  String get adminGeneralEnableSlowResponse =>
      'Lassú válaszokra vonatkozó figyelmeztetések engedélyezése';

  @override
  String get adminGeneralQuickConnect => 'Quick Connect engedélyezése';

  @override
  String get adminGeneralSectionServer => 'Szerver';

  @override
  String get adminGeneralSectionMetadata => 'Metaadatok';

  @override
  String get adminGeneralSectionPaths => 'Útvonalak';

  @override
  String get adminGeneralSectionPerformance => 'Teljesítmény';

  @override
  String get adminGeneralCachePath => 'Gyorsítótár elérési útja';

  @override
  String get adminGeneralMetadataPath => 'Metaadatok elérési útja';

  @override
  String get adminGeneralServerName => 'Szerver neve';

  @override
  String get adminGeneralDisplayLanguage =>
      'Előnyben részesített megjelenítési nyelv';

  @override
  String get adminSettingsLoadFailed =>
      'Nem sikerült betölteni a beállításokat';

  @override
  String adminChannelMappingsUpdateFailed(String error) {
    return 'Nem sikerült frissíteni a leképezéseket: $error';
  }

  @override
  String adminTimeLimitDuration(String duration) {
    return 'Időkorlát: $duration';
  }

  @override
  String get folders => 'Mappák';

  @override
  String get libraries => 'Könyvtárak';

  @override
  String get syncPlay => 'SyncPlay';

  @override
  String get syncPlayDisabledTitle => 'SyncPlay letiltva';

  @override
  String get syncPlayDisabledMessage =>
      'A szinkronizált lejátszás használatához engedélyezd a SyncPlay-t a Beállításokban.';

  @override
  String get syncPlayServerUnsupportedTitle => 'A szerver nem támogatott';

  @override
  String get syncPlayServerUnsupportedMessage =>
      'A SyncPlay Jellyfin-szervert igényel. A jelenlegi szerver nem támogatja.';

  @override
  String get syncPlayGroupFallbackName => 'SyncPlay-csoport';

  @override
  String get syncPlayGroupTooltip => 'SyncPlay-csoport';

  @override
  String syncPlayParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# résztvevő',
      one: '# résztvevő',
    );
    return '$_temp0';
  }

  @override
  String get syncPlayIgnoreWait => 'Várakozás figyelmen kívül hagyása';

  @override
  String get syncPlayIgnoreWaitSubtitle =>
      'Ne tartsd fel a csoportot, amíg ez az eszköz pufferel';

  @override
  String get syncPlayContinueLocallyNoWait =>
      'Folytasd helyben, anélkül, hogy a lassú tagokra várnál';

  @override
  String get syncPlayRepeat => 'Ismétlés';

  @override
  String get syncPlayRepeatSubtitle =>
      'Egy elem vagy a teljes lejátszási sor ismétlése';

  @override
  String get syncPlayRepeatOne => 'Egy';

  @override
  String get syncPlayShuffleSubtitle =>
      'A lejátszási sor lejátszása sorrendben vagy keverve';

  @override
  String get syncPlayShuffleModeShuffled => 'Megkeverve';

  @override
  String get syncPlayShuffleModeSorted => 'Rendezett';

  @override
  String get syncPlayParticipantYou => 'Te';

  @override
  String syncPlayGroupSubtitle(String participants, String detail) {
    return '$participants · $detail';
  }

  @override
  String get syncPlayNothingQueued => 'még nincs semmi a lejátszási sorban';

  @override
  String get syncPlayOthersCanJoinHint =>
      'Amíg ez a csoport létezik, mások a saját SyncPlay-képernyőjükről csatlakozhatnak.';

  @override
  String get syncPlaySyncCurrentQueue =>
      'Az aktuális lejátszási sor szinkronizálása';

  @override
  String get syncPlaySyncCurrentQueueSubtitle =>
      'Cseréld le a csoport lejátszási sorát a helyben lejátszottra';

  @override
  String get syncPlayLeaveGroup => 'Csoport elhagyása';

  @override
  String get syncPlayGroupQueue => 'Csoportos lejátszási sor';

  @override
  String syncPlayQueueItemFallback(int index) {
    return '$index. elem';
  }

  @override
  String get syncPlayPlayNow => 'Lejátszás most';

  @override
  String get syncPlayCreateNewGroup => 'Új csoport létrehozása';

  @override
  String get syncPlayCreateGroupSubtitle =>
      'Nézzétek együtt mindenkivel, aki csatlakozik';

  @override
  String get syncPlayGroupName => 'Csoport neve';

  @override
  String get syncPlayDefaultGroupName => 'Saját SyncPlay-csoportom';

  @override
  String get syncPlayCreateGroup => 'Csoport létrehozása';

  @override
  String get syncPlayAvailableGroups => 'Elérhető csoportok';

  @override
  String syncPlayAvailableGroupsCount(int count) {
    return 'Elérhető csoportok · $count';
  }

  @override
  String get syncPlayNoGroupsAvailable => 'Nincsenek elérhető csoportok';

  @override
  String get syncPlayNoGroupsAvailableHint =>
      'Itt jelennek meg a mások által ezen a szerveren létrehozott csoportok.';

  @override
  String get syncPlayJoinGroupQuestion => 'Csatlakozol a SyncPlay-csoporthoz?';

  @override
  String get syncPlayJoinGroupWarning =>
      'A SyncPlay-csoporthoz való csatlakozás lecserélheti a jelenlegi lejátszási sorodat. Folytatod?';

  @override
  String get syncPlayJoinReplacesQueueNote =>
      'Csoportba lépéskor a jelenlegi lejátszási sor lecserélődhet.';

  @override
  String get syncPlayJoin => 'Csatlakozás';

  @override
  String get syncPlayStateIdle => 'Tétlen';

  @override
  String get syncPlayStateWaiting => 'Várakozás';

  @override
  String get syncPlayStatePaused => 'Szüneteltetve';

  @override
  String get syncPlayStatePlaying => 'Lejátszás';

  @override
  String syncPlayUserJoinedGroup(String userName) {
    return '$userName csatlakozott a SyncPlay-csoporthoz';
  }

  @override
  String syncPlayUserLeftGroup(String userName) {
    return '$userName elhagyta a SyncPlay-csoportot';
  }

  @override
  String get syncPlayAccessDeniedTitle => 'SyncPlay-hozzáférés megtagadva';

  @override
  String get syncPlayAccessDeniedMessage =>
      'Nincs hozzáférésed egy vagy több elemhez ebben a SyncPlay-csoportban. Kérd meg a csoport tulajdonosát, hogy ellenőrizze a könyvtárengedélyeket, vagy válassz másik lejátszási sort.';

  @override
  String syncPlaySyncingPlaybackToGroup(String groupName) {
    return 'Lejátszás szinkronizálása a(z) $groupName csoporttal';
  }

  @override
  String get voiceSearchUnavailable => 'A hangalapú keresés nem érhető el.';

  @override
  String get dolbyVisionDirectPlayFailedTitle =>
      'A Dolby Vision közvetlen lejátszása nem sikerült';

  @override
  String get dolbyVisionDirectPlayFailedMessage =>
      'Nem sikerült elindítani a közvetlen lejátszást ehhez a Dolby Vision-streamhez. Újrapróbálod szerveroldali átkódolással?';

  @override
  String get retryWithTranscode => 'Újrapróbálás átkódolással';

  @override
  String get dolbyVisionNotSupportedTitle => 'A Dolby Vision nem támogatott';

  @override
  String get dolbyVisionNotSupportedMessage =>
      'Ez az eszköz nem képes közvetlenül dekódolni a Dolby Vision tartalmakat. Használd a HDR10-tartalékot, vagy kérj szerveroldali átkódolást.';

  @override
  String get rememberMyChoice => 'Választás megjegyzése';

  @override
  String get playHdr10Fallback => 'HDR10-tartalék lejátszása';

  @override
  String get requestTranscode => 'Átkódolás kérése';

  @override
  String integrationRowsDiscoveredCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# felfedezett sor',
      one: '# felfedezett sor',
    );
    return '$_temp0';
  }

  @override
  String get seeAll => 'Összes megtekintése';

  @override
  String get noItems => 'Nincsenek tételek';

  @override
  String get switchUser => 'Felhasználóváltás';

  @override
  String get remoteControl => 'Távirányító';

  @override
  String get mediaBarLoading => 'Médiasáv betöltése...';

  @override
  String get mediaBarError => 'A médiasáv betöltése nem sikerült';

  @override
  String get offlineServerUnavailable =>
      'Csatlakozva az internethez, de a jelenlegi szerver nem elérhető.';

  @override
  String get offlineNoInternet =>
      'Offline vagy. Csak a letöltött tartalom érhető el.';

  @override
  String get offlineFileNotAvailable => 'A fájl nem érhető el';

  @override
  String get offlineSwitchServer => 'Szerverváltás';

  @override
  String get offlineSavedMedia => 'Mentett média';

  @override
  String get offlineBannerTitle => 'Offline vagy';

  @override
  String get offlineBannerSubtitle => 'A letöltéseid megjelenítése';

  @override
  String get serverUnreachableBannerTitle => 'A szervered nem érhető el';

  @override
  String get serverUnreachableBannerSubtitle =>
      'Lejátszás a letöltésekből, amíg újra elérhető nem lesz';

  @override
  String get castGoogleCast => 'Google Cast';

  @override
  String get castAirPlay => 'AirPlay';

  @override
  String get castDlna => 'DLNA';

  @override
  String get castRemotePlayback => 'Távoli lejátszás';

  @override
  String castControlFailed(String error) {
    return 'Nem sikerült az átküldés vezérlése: $error';
  }

  @override
  String castKindControls(String kind) {
    return '$kind vezérlők';
  }

  @override
  String get castDeviceVolume => 'Eszköz hangereje';

  @override
  String get castVolumeUnavailable => 'Nem elérhető';

  @override
  String castStopKind(String kind) {
    return '$kind leállítása';
  }

  @override
  String get audioLabel => 'Hang';

  @override
  String get subtitlesLabel => 'Feliratok';

  @override
  String get pinConfirmTitle => 'Erősítsd meg a PIN-kódot';

  @override
  String get pinSetTitle => 'PIN-kód beállítása';

  @override
  String get pinEnterTitle => 'Írd be a PIN-kódot';

  @override
  String get pinReenterToConfirm => 'A megerősítéshez add meg újra a PIN-kódot';

  @override
  String pinEnterNDigit(int length) {
    return 'Adj meg egy $length jegyű PIN-kódot';
  }

  @override
  String pinEnterYourNDigit(int length) {
    return 'Add meg a(z) $length jegyű PIN-kódodat';
  }

  @override
  String get kidsMode => 'Gyerekmód';

  @override
  String get kidsModeSubtitle =>
      'Egyszerűsíti az alkalmazást és PIN-kóddal zárja le a kilépést';

  @override
  String get kidsModeExit => 'Kilépés a gyerekmódból';

  @override
  String get kidsModeExitSubtitle =>
      'Add meg a PIN-kódot a teljes alkalmazás visszaállításához';

  @override
  String get kidsModeNoPin =>
      'Nincs PIN beállítva a Gyerekmódhoz ezen az eszközön, ezért a Gyerekmód bekapcsolva marad. Az alkalmazás adatainak törlésével kapcsolható ki.';

  @override
  String get kidsShowsTitle => 'Sorozataim';

  @override
  String get kidsShowsSayIt => 'Mondd ki';

  @override
  String get kidsShowsSpellIt => 'Betűzd le';

  @override
  String get kidsShowsEmpty => 'Még nincs itt sorozat';

  @override
  String get kidsSpellPickLetter => 'Válassz egy betűt';

  @override
  String kidsSpellNoMatch(String letters) {
    return 'Nincs semmi „$letters” néven';
  }

  @override
  String get kidsSpellTryAnother =>
      'Próbálj meg egy másik betűt, vagy válassz ezek közül';

  @override
  String get kidsMoviesTitle => 'Filmjeim';

  @override
  String get kidsMoviesEmpty => 'Még nincs itt film';

  @override
  String get kidsGamesTitle => 'Játékaim';

  @override
  String get kidsGamesEmpty => 'Még nincs itt játék';

  @override
  String kidsHomeGreeting(String name) {
    return 'Szia, $name!';
  }

  @override
  String kidsModeAsk(String names) {
    return 'Kérd $names segítségét';
  }

  @override
  String get kidsModeAskSubtitle =>
      'Üzenetet küld nekik a Gyerekmód kikapcsolásához';

  @override
  String kidsModeAskOr(String first, String last) {
    return '$first vagy $last';
  }

  @override
  String kidsModeAskWaiting(String names) {
    return 'Várjuk $names válaszát';
  }

  @override
  String kidsModeAskYes(String title) {
    return '$title igent mondott';
  }

  @override
  String kidsModeAskNo(String title) {
    return '$title azt mondta, most nem';
  }

  @override
  String get kidsModeAskEnded =>
      'Senki nem válaszolt. Később újra megpróbálhatod.';

  @override
  String get kidsModeAskFailed => 'Nem ment el az üzenet. Próbáld újra.';

  @override
  String kidsAskTitle(String name) {
    return '$name ki szeretne lépni a Gyerekmódból';
  }

  @override
  String kidsAskBody(String name) {
    return 'A jóváhagyással kikapcsolod a Gyerekmódot azon az eszközön, amelyet $name használ.';
  }

  @override
  String kidsAskApproved(String name) {
    return 'A Gyerekmód kikapcsolása folyamatban: $name';
  }

  @override
  String kidsAskDenied(String name) {
    return 'A Gyerekmód bekapcsolva marad: $name';
  }

  @override
  String kidsAskAlreadyAnswered(String title) {
    return '$title már válaszolt';
  }

  @override
  String get kidsAskGone => 'Ez a kérés már nem érvényes';

  @override
  String get kidsAskInKidsMode =>
      'Ez az eszköz Gyerekmódban van, ezért egy felnőttnek a saját eszközén kell válaszolnia.';

  @override
  String kidsModePinToSwitchUser(String name) {
    return 'Add meg a Gyerekmód PIN-kódját a váltáshoz: $name';
  }

  @override
  String get kidsPlayerWords => 'Szöveg a képernyőn';

  @override
  String get kidsPlayerAlmostDone => 'Mindjárt vége!';

  @override
  String get pinIncorrect => 'Helytelen PIN-kód';

  @override
  String pinTryAgainIn(String wait) {
    return 'Túl sok próbálkozás. Próbáld újra ennyi idő múlva: $wait.';
  }

  @override
  String get pinMismatch => 'A PIN-kódok nem egyeznek';

  @override
  String get pinForgot => 'Elfelejtetted a PIN-kódot?';

  @override
  String get pinClear => 'Törlés';

  @override
  String get pinBackspace => 'Visszatörlés';

  @override
  String get quickConnectAuthorized => 'A Quick Connect-kérés jóváhagyva.';

  @override
  String get quickConnectInvalidOrExpired =>
      'A Quick Connect-kód érvénytelen vagy lejárt.';

  @override
  String get quickConnectNotSupported =>
      'A Quick Connect nem támogatott ezen a szerveren.';

  @override
  String get quickConnectAuthorizeFailed =>
      'Nem sikerült jóváhagyni a Quick Connect-kódot.';

  @override
  String get quickConnectDisabled =>
      'A Quick Connect le van tiltva ezen a szerveren.';

  @override
  String get quickConnectForbidden =>
      'A fiókod nem tudja jóváhagyni ezt a Quick Connect-kérést.';

  @override
  String get quickConnectNotFound =>
      'A Quick Connect-kód nem található. Próbálj ki egy új kódot.';

  @override
  String quickConnectFailedWithMessage(String message) {
    return 'A Quick Connect sikertelen: $message';
  }

  @override
  String get quickConnectEnterCode => 'Írd be a kódot';

  @override
  String get quickConnectAuthorize => 'Jóváhagyás';

  @override
  String remoteCommandFailed(String error) {
    return 'Nem sikerült a parancs: $error';
  }

  @override
  String get remoteControlTitle => 'Távirányító';

  @override
  String get remoteFailedToLoadSessions =>
      'Nem sikerült betölteni a munkameneteket';

  @override
  String get remoteNoSessions => 'Nincsenek vezérelhető munkamenetek';

  @override
  String get remoteStartPlayback => 'Lejátszás indítása egy másik eszközön';

  @override
  String get unknownUser => 'Ismeretlen';

  @override
  String get unknownItem => 'Ismeretlen';

  @override
  String get remoteNothingPlaying => 'Nincs lejátszás ezen a munkameneten';

  @override
  String get castingStarted =>
      'Az átküldés megkezdődött a kiválasztott eszközön';

  @override
  String castingFailed(String error) {
    return 'Nem sikerült elindítani az átküldést: $error';
  }

  @override
  String get noRemoteDevices =>
      'Nem állnak rendelkezésre távoli lejátszóeszközök.';

  @override
  String get noRemoteDevicesIos =>
      'Nem állnak rendelkezésre távoli lejátszóeszközök.\n\niOS rendszeren előfordulhat, hogy az AirPlay-célpontok nem érhetők el a szimulátorban.';

  @override
  String get trackActionPlayNext => 'Lejátszás következőként';

  @override
  String get trackActionViewDetails => 'Részletek megtekintése';

  @override
  String get trackActionAddToQueue => 'Hozzáadás a lejátszási sorhoz';

  @override
  String get trackActionAddToPlaylist => 'Lejátszási listához adás';

  @override
  String get trackActionCancelDownload => 'Letöltés megszakítása';

  @override
  String get trackActionDeleteFromPlaylist =>
      'Eltávolítás a lejátszási listáról';

  @override
  String get trackActionMoveUp => 'Mozgatás fel';

  @override
  String get trackActionMoveDown => 'Mozgatás le';

  @override
  String get trackActionRemoveFromFavorites => 'Eltávolítás a kedvencekből';

  @override
  String get trackActionAddToFavorites => 'Hozzáadás a kedvencekhez';

  @override
  String get trackActionGoToAlbum => 'Ugrás az albumhoz';

  @override
  String get trackActionGoToArtist => 'Ugrás az előadóhoz';

  @override
  String trackActionDownloading(String name) {
    return '$name letöltése...';
  }

  @override
  String get trackActionDeletedFile => 'A letöltött fájl törölve';

  @override
  String get trackActionDeleteFileFailed =>
      'Nem sikerült törölni a letöltött fájlt';

  @override
  String get shuffleBy => 'Keverés alapja';

  @override
  String get shuffleLibrary => 'Könyvtár';

  @override
  String get shuffleGenre => 'Műfaj';

  @override
  String get posterDisplayTitle => 'Megjelenítés';

  @override
  String get posterImageType => 'Képtípus';

  @override
  String get imageTypePoster => 'Poszter';

  @override
  String get imageTypeThumbnail => 'Miniatűr';

  @override
  String get imageTypeBanner => 'Bannerkép';

  @override
  String get playlistAddFailed =>
      'Nem sikerült hozzáadni a lejátszási listához';

  @override
  String get playlistCreateFailed =>
      'Nem sikerült létrehozni a lejátszási listát';

  @override
  String get playlistNew => 'Új lejátszási lista';

  @override
  String get playlistCreate => 'Létrehozás';

  @override
  String get playlistCreateNew => 'Új lejátszási lista létrehozása';

  @override
  String get playlistNoneFound => 'Nem található lejátszási lista';

  @override
  String get addToPlaylist => 'Lejátszási listához adás';

  @override
  String get removeFromPlaylist => 'Eltávolítás a lejátszási listáról';

  @override
  String removeFromPlaylistConfirm(String item, String playlist) {
    return 'Eltávolítod ezt az elemet ($item) erről a lejátszási listáról ($playlist)?';
  }

  @override
  String get removeFromPlaylistFailed =>
      'Nem sikerült eltávolítani a lejátszási listából';

  @override
  String get lyricsNotAvailable => 'Nincs elérhető dalszöveg';

  @override
  String get upNext => 'Következő';

  @override
  String get playNext => 'Lejátszás következőként';

  @override
  String get stillWatchingContent => 'A lejátszás szünetel. Még mindig nézed?';

  @override
  String get stillWatchingStop => 'Leállítás';

  @override
  String get stillWatchingContinue => 'Folytatás';

  @override
  String skipSegment(String segment) {
    return '$segment kihagyása';
  }

  @override
  String get liveTv => 'Élő TV';

  @override
  String get continueWatchingAndNextUp => 'Megtekintés folytatása és következő';

  @override
  String downloadingBatchProgress(int current, int total, String fileName) {
    return '$current/$total letöltése — $fileName';
  }

  @override
  String downloadingFile(String fileName) {
    return '$fileName letöltése';
  }

  @override
  String get nextEpisode => 'Következő epizód';

  @override
  String get moreFromThisSeason => 'Még több ebből az évadból';

  @override
  String get playerTooltipPlaybackSpeed => 'Lejátszási sebesség';

  @override
  String get playerTooltipCastControls => 'Cast vezérlők';

  @override
  String get playerTooltipPlaybackQuality => 'Bitráta';

  @override
  String get playerTooltipEnterFullscreen => 'Belépés teljes képernyőre';

  @override
  String get playerTooltipExitFullscreen => 'Kilépés teljes képernyőből';

  @override
  String get playerTooltipFloatOnTop => 'Lebegtetés felül';

  @override
  String get playerTooltipExitFloatOnTop => 'Lebegtetés felül kikapcsolása';

  @override
  String get playerTooltipPictureInPicture => 'Kép a képben';

  @override
  String get playerTooltipExitPictureInPicture =>
      'Kilépés a kép a képben módból';

  @override
  String get playerPlayingInPictureInPicture => 'Lejátszás kép a képben módban';

  @override
  String get playerTooltipLockLandscape => 'Fekvő tájolás rögzítése';

  @override
  String get playerTooltipUnlockOrientation => 'Forgatás engedélyezése';

  @override
  String get playerTooltipPrevious => 'Előző';

  @override
  String get playerTooltipSeekBack => 'Visszatekerés';

  @override
  String get playerTooltipSeekForward => 'Előretekerés';

  @override
  String get playerTooltipMinimize => 'Lejátszó minimalizálása';

  @override
  String get miniPlayerOpenPlayer => 'Lejátszó megnyitása';

  @override
  String get contextMenuMarkWatched => 'Megjelölés megtekintettként';

  @override
  String get contextMenuMarkUnwatched => 'Megjelölés megtekintetlenként';

  @override
  String get contextMenuAddToFavorites => 'Hozzáadás a kedvencekhez';

  @override
  String get contextMenuRemoveFromFavorites => 'Eltávolítás a kedvencek közül';

  @override
  String get contextMenuGoToSeason => 'Ugrás az évadhoz';

  @override
  String get contextMenuGoToSeries => 'Ugrás a sorozathoz';

  @override
  String get contextMenuHideFromContinueWatching => 'Elrejtés a Folytatásból';

  @override
  String get contextMenuHideFromNextUp => 'Elrejtés a Következőből';

  @override
  String get contextMenuAddToCollection => 'Hozzáadás gyűjteményhez';

  @override
  String get contextMenuRemoveFromCollection => 'Eltávolítás a gyűjteményből';

  @override
  String removeFromCollectionConfirm(String item, String collection) {
    return 'Eltávolítod a(z) „$item” elemet a(z) „$collection” gyűjteményből? Az elem megmarad a könyvtáradban.';
  }

  @override
  String get removeFromCollectionFailed =>
      'Nem sikerült eltávolítani a gyűjteményből';

  @override
  String get settingsAdministrationSubtitle =>
      'A szerveradminisztrációs panel megnyitása';

  @override
  String get settingsDynamicContent => 'Dinamikus tartalom';

  @override
  String get settingsDynamicContentSubtitle => 'Médiasáv és vizuális fedvények';

  @override
  String get settingsAboutSubtitle =>
      'Az alkalmazás verziója, jogi információk és közreműködők';

  @override
  String get settingsSortServersBy => 'Szerverek rendezése szerint';

  @override
  String get settingsLastUsed => 'Utoljára használt';

  @override
  String get settingsAlphabetical => 'Betűrendes';

  @override
  String get settingsAllowSelfSignedCerts =>
      'Önaláírt tanúsítványok engedélyezése';

  @override
  String get settingsAllowSelfSignedCertsSubtitle =>
      'Bízz meg az önaláírt vagy privát hitelesítésszolgáltatótól (CA) származó TLS-tanúsítványokat használó szerverekben. Csak az általad felügyelt szervereknél engedélyezd. Ez letiltja a tanúsítványok ellenőrzését minden kapcsolatnál.';

  @override
  String get untrustedServerCertificate =>
      'A szerver tanúsítványa nem megbízható. Ha a saját szervered, és önaláírt vagy privát tanúsítványt használ, itt engedélyezheted.';

  @override
  String get clientCertTitle => 'Ügyféltanúsítvány';

  @override
  String clientCertHost(String host) {
    return 'Tanúsítvány ehhez a szerverhez: $host';
  }

  @override
  String get clientCertChooseFile => 'Fájl kiválasztása';

  @override
  String get clientCertPassword => 'Tanúsítvány jelszava';

  @override
  String get clientCertStartUpload => 'Küldés telefonról';

  @override
  String get clientCertUploadHint =>
      'Olvasd be ezt a kódot a telefonoddal, vagy nyisd meg a címet a böngészőjében, majd válaszd ki a fájlt, és add meg a jelszavát.';

  @override
  String get clientCertStopUpload => 'Várakozás leállítása';

  @override
  String get clientCertNoFileData =>
      'Nem sikerült beolvasni a fájlt. Próbáld újra.';

  @override
  String get clientCertPickFailed => 'Nem sikerült megnyitni a fájlválasztót.';

  @override
  String get clientCertUploadFailed =>
      'Nem sikerült elindítani a feltöltési oldalt. Próbáld újra.';

  @override
  String get clientCertNoSecureStorage =>
      'Ezen az eszközön nincs biztonságos tárhely, ezért a tanúsítvány nem menthető el. Linux alatt telepítsd a libsecret csomagot, majd próbáld újra.';

  @override
  String get clientCertDecodeFailed =>
      'A fájl nem olvasható be tanúsítványként. Győződj meg róla, hogy .p12 vagy .pfx formátumú.';

  @override
  String get clientCertWrongPassword =>
      'Ez a jelszó nem oldja fel a tanúsítványt.';

  @override
  String get clientCertRequired =>
      'Ehhez a szerverhez ügyféltanúsítvány szükséges (mTLS). A folytatáshoz adj hozzá egyet ehhez a címhez.';

  @override
  String clientCertExpired(String date) {
    return 'A szerver tanúsítványa ekkor járt le: $date. A folytatáshoz cseréld le.';
  }

  @override
  String get clientCertAddButton => 'Ügyféltanúsítvány hozzáadása';

  @override
  String get settingsClientCertificates => 'Ügyféltanúsítványok';

  @override
  String get settingsClientCertificatesSubtitle =>
      'Tanúsítványok, amelyeket az alkalmazás bemutat az ezt megkövetelő szervereknek (mTLS)';

  @override
  String get clientCertSubject => 'Tulajdonos';

  @override
  String clientCertExpires(String date) {
    return 'Lejárat: $date';
  }

  @override
  String get clientCertReplace => 'Csere';

  @override
  String get clientCertAdd => 'Tanúsítvány hozzáadása';

  @override
  String get clientCertAddHostPrompt =>
      'Melyik szervercímhez kell tanúsítvány?';

  @override
  String get itemBlockedByParentalControls => 'Ez nem elérhető';

  @override
  String get blockedRatingsCeilingHint =>
      'Egy korhatár-besorolás letiltása az annál szigorúbbakat is letiltja.';

  @override
  String get blockedRatingsUnrankedSection => 'Csak önmagát tiltja';

  @override
  String get settingsHomePage => 'Kezdőképernyő';

  @override
  String get settingsTwentyFourHourClock => '24 órás formátum';

  @override
  String get settingsTwentyFourHourClockSubtitle =>
      '24 órás időformátum használata, ahol az óra látható';

  @override
  String get settingsDateFormat => 'Dátumformátum';

  @override
  String get settingsDateFormatDescription =>
      'Válassz a hónap-nap, nap-hónap vagy a nyelvi alapértelmezés közül a naptári és megjelenési dátumokhoz';

  @override
  String get dateFormatSystem => 'Nyelvi alapértelmezés';

  @override
  String get dateFormatMonthDay => 'Hónap / nap (nov. 10.)';

  @override
  String get dateFormatDayMonth => 'Nap / hónap (10. nov.)';

  @override
  String get settingsShowShuffleButtonInNavigation =>
      'Keverés gomb megjelenítése a navigációs sávban';

  @override
  String get settingsShowGenresButtonInNavigation =>
      'Műfajok gomb megjelenítése a navigációs sávban';

  @override
  String get settingsShowFavoritesButtonInNavigation =>
      'Kedvencek gomb megjelenítése a navigációs sávban';

  @override
  String get settingsShowLiveTvButtonInNavigation =>
      'Az Élő TV gomb megjelenítése a navigációs sávban, ha a szerver rendelkezik Élő TV könyvtárral';

  @override
  String get settingsShowLibrariesButtonInNavigation =>
      'Könyvtárak gomb megjelenítése a navigációs sávban';

  @override
  String get settingsShowSeerrButtonInNavigation =>
      'Seerr gomb megjelenítése a navigációs sávban';

  @override
  String get settingsAlwaysExpandNavbarLabels =>
      'Mindig jelenjenek meg a szöveges címkék a felső navigációs sávban';

  @override
  String get settingsLibraryVisibilitySubtitle =>
      'A kezdőlap láthatóságának váltása könyvtáronként. Indítsd újra a Moonfin alkalmazást, hogy a változtatások életbe lépjenek.';

  @override
  String get settingsMediaBarAndLocalPreviews => 'Médiasáv és helyi előnézetek';

  @override
  String get settingsVisualOverlays => 'Vizuális fedvények';

  @override
  String get settingsSeasonalSurprise => 'Szezonális meglepetés';

  @override
  String get useNativeEmulator => 'Natív emuláció';

  @override
  String get useNativeEmulatorSubtitle =>
      'Játékok futtatása natív magokkal az EmulatorJS weblejátszó helyett';

  @override
  String get emulatorCores => 'Emulátormagok';

  @override
  String get emulatorCoresSubtitle => 'Rendszerek letöltése a natív játékhoz';

  @override
  String get emulatorCoresDescription =>
      'Válaszd ki a telepíteni kívánt rendszereket. A magokat a libretro projekt biztosítja, és lehetővé teszik, hogy a játékok böngészőnézet helyett natívan fussanak.';

  @override
  String get emulatorCoreDownloading => 'Letöltés';

  @override
  String get emulatorCoreUnavailable => 'Nem érhető el ezen az eszközön';

  @override
  String get emulatorCoreDownloadFailed =>
      'Nem sikerült letölteni a magot. Ellenőrizd a kapcsolatot, és próbáld újra.';

  @override
  String emulatorCoreResetSettings(String system) {
    return 'Beállítások visszaállítása alapértelmezettre: $system';
  }

  @override
  String get emulatorCoreSettingsReset =>
      'Beállítások visszaállítva alapértelmezettre.';

  @override
  String get emulatorCoreResetSettingsFailed =>
      'Nem sikerült visszaállítani a beállításokat. Ellenőrizd a kapcsolatot, és próbáld újra.';

  @override
  String get downloadedGames => 'Letöltött játékok';

  @override
  String get downloadedGamesSubtitle =>
      'A játékfájlok által foglalt tárhely felszabadítása';

  @override
  String get downloadedGamesDescription =>
      'A játékok indítás előtt erre az eszközre kerülnek. A helyfelszabadítás érdekében távolítsd el azokat, amelyeket már befejeztél. A mentések a szerveren maradnak, és nem törlődnek.';

  @override
  String get downloadedGamesEmpty =>
      'Még nincs letöltött játék ezen az eszközön.';

  @override
  String downloadedGamesTotal(int count, String size) {
    return '$count játék, $size';
  }

  @override
  String get removeAllDownloadedGames => 'Összes eltávolítása';

  @override
  String removeDownloadedGameConfirm(String title) {
    return 'Eltávolítod ezt a játékot erről az eszközről: $title? A következő indításkor újra letöltődik.';
  }

  @override
  String get removeAllDownloadedGamesConfirm =>
      'Eltávolítod az összes letöltött játékot erről az eszközről? A következő indításkor újra letöltődnek.';

  @override
  String get settingsHigh => 'Magas';

  @override
  String get settingsLow => 'Alacsony';

  @override
  String get settingsCustomPath => 'Egyéni elérési út';

  @override
  String get settingsEnterDownloadFolderPath =>
      'Add meg a letöltési mappa elérési útját';

  @override
  String get settingsConcurrentDownloads => 'Egyidejű letöltések';

  @override
  String get settingsConcurrentDownloadsDescription =>
      'Az egyszerre letölthető elemek maximális száma.';

  @override
  String get settingsAppInfo => 'ALKALMAZÁS-INFORMÁCIÓ';

  @override
  String get settingsReportAnIssue => 'Probléma bejelentése';

  @override
  String get settingsReportAnIssueSubtitle =>
      'A GitHub problémakövető megnyitása';

  @override
  String get settingsJoinDiscord => 'Csatlakozz a Discordhoz';

  @override
  String get settingsJoinDiscordSubtitle => 'Csevegés a közösséggel';

  @override
  String get settingsJoinTheDiscord => 'Csatlakozz a Discordhoz';

  @override
  String get settingsSupportMoonfin => 'Moonfin támogatása';

  @override
  String get settingsSupportMoonfinSubtitle =>
      'Hívd meg a fejlesztőt egy kávéra';

  @override
  String get settingsLegal => 'JOGI';

  @override
  String get settingsLicenses => 'Licencek';

  @override
  String get settingsOpenSourceLicenseNotices =>
      'Nyílt forráskódú licencnyilatkozatok';

  @override
  String get settingsPrivacyPolicy => 'Adatvédelmi szabályzat';

  @override
  String get settingsPrivacyPolicySubtitle =>
      'Hogyan kezeli a Moonfin az adataidat';

  @override
  String get settingsCheckForUpdates => 'Frissítések ellenőrzése';

  @override
  String get settingsCheckForUpdatesSubtitle =>
      'A legújabb Moonfin kiadás ellenőrzése';

  @override
  String get settingsBoth => 'Mindkettő';

  @override
  String get settingsShuffleContentTypeFilter =>
      'Véletlenszerű tartalomtípus-szűrő';

  @override
  String get settingsAudioPreferencesSubtitle =>
      'Hangsávok, feldolgozás és átengedési lehetőségek';

  @override
  String get settingsAutomationAndQueueSubtitle =>
      'Automatikus lejátszás és szekvenálás';

  @override
  String get settingsSyncplaySubtitle =>
      'Szinkronizálási logika a csoportos munkamenetekhez';

  @override
  String get settingsSkipIntrosAndOutros =>
      'Kihagyod a bevezetőket és a stáblistákat?';

  @override
  String settingsMediaSegmentTypeAction(String segment) {
    return '$segment szegmensek';
  }

  @override
  String get settingsMediaSegmentCountdown => 'Médiaszegmens visszaszámlálása';

  @override
  String get settingsProgressBar => 'Folyamatjelző sáv';

  @override
  String get settingsTimer => 'Időzítő';

  @override
  String get settingsNone => 'Nincs';

  @override
  String get settingsSkipButtonAutoHide => 'Átugrás gomb automatikus elrejtése';

  @override
  String get settingsSkipButtonAutoHideDescription =>
      'Néhány másodperc után automatikusan elrejti a bevezető és a stáblista átugrása gombot.';

  @override
  String get settingsPromptUser => 'Felhasználó megkérdezése';

  @override
  String get settingsSkip => 'Kihagyás';

  @override
  String get settingsDoNothing => 'Nincs művelet';

  @override
  String get settingsMaxBitrateDescription =>
      'A streamelési bitráta korlátozása. A küszöbérték feletti tartalmat a szerver átkódolja, hogy lejátszható legyen.';

  @override
  String get settingsMaxResolutionDescription =>
      'A lejátszó által kért maximális felbontás korlátozása. A nagyobb felbontású tartalom átkódolásra kerül.';

  @override
  String get settingsPlayerZoomDescription =>
      'Hogyan kell a videót a képernyőhöz igazítani.';

  @override
  String get settingsPlaybackEngineAndroidTv => 'Lejátszómotor (Android TV)';

  @override
  String get settingsPlaybackEngineAndroidTvDescription =>
      'Válaszd ki az alapértelmezett lejátszási motort Android TV-eszközökön. A változtatások a következő lejátszási munkamenetre vonatkoznak.';

  @override
  String get settingsPlaybackEngineMedia3Recommended => 'Media3 (ajánlott)';

  @override
  String get settingsPlaybackEngineMpvLegacy => 'mpv (korábbi)';

  @override
  String get settingsRedetectDisplay => 'Kijelző újbóli felismerése';

  @override
  String get settingsRedetectDisplayDescription =>
      'Újra lekérdezi a TV-től, milyen HDR-formátumokat támogat. Akkor használd, ha a Dolby Vision vagy HDR10 formátumú tartalmakat átkódolja a szerver, mert a TV-t vagy az erősítőt később kapcsoltad be.';

  @override
  String get settingsDisplayIsSdr => 'A TV-m nem HDR-képes';

  @override
  String get settingsDisplayIsSdrDescription =>
      'A HDR-támogatás jelzésének leállítása ezen a kijelzőn. Csak akkor használd, ha a felismerés továbbra is olyan HDR-t jelez, amelyet a TV valójában nem tud megjeleníteni.';

  @override
  String settingsDisplayRedetected(String formats) {
    return 'Kijelző újra felismerve: $formats';
  }

  @override
  String get settingsDisplayNoHdrDetected => 'Nem található HDR-formátum';

  @override
  String get settingsDisplayMarkedSdr => 'Kijelző SDR-ként mentve';

  @override
  String get settingsDolbyVisionFallback => 'Dolby Vision-tartalék';

  @override
  String get settingsDolbyVisionFallbackDescription =>
      'A Dolby Vision-tartalmak lejátszási viselkedése olyan eszközökön, amelyek nem támogatják a Dolby Vision dekódolást.';

  @override
  String get settingsAskEachTime => 'Kérdezd meg minden alkalommal';

  @override
  String get settingsPreferHdr10Fallback =>
      'HDR10-tartalék előnyben részesítése';

  @override
  String get settingsPreferServerTranscode =>
      'Szerveroldali átkódolás előnyben részesítése';

  @override
  String get settingsDolbyVisionProfile7DirectPlay =>
      'Dolby Vision 7. profil közvetlen lejátszás';

  @override
  String get settingsDolbyVisionProfile7DirectPlayDescription =>
      'Azt szabályozza, hogy a Dolby Vision 7. profil bővítőrétegű adatfolyamai közvetlenül lejátszhatók-e.';

  @override
  String get settingsAutoAftkrtEnabled => 'Automatikus';

  @override
  String get settingsEnabledOnThisDevice => 'Engedélyezve';

  @override
  String get settingsDisabledPreferTranscode => 'Ki';

  @override
  String get settingsResumeRewindDescription =>
      'A lejátszás folytatásakor (a „Megtekintés folytatása” szakaszból vagy egy médiaelem oldaláról) hány másodpercet tekerjen vissza a lejátszó?';

  @override
  String get settingsUnpauseRewindDescription =>
      'Hány másodperccel tekerjen vissza a rendszer a szüneteltetés feloldásakor?';

  @override
  String get settingsSkipBackLengthDescription =>
      'Hány másodpercet ugorjon vissza a lejátszó a visszatekerés gomb megnyomása után.';

  @override
  String get settingsOneSecond => '1 másodperc';

  @override
  String get settingsThreeSeconds => '3 másodperc';

  @override
  String get settingsFortyFiveSeconds => '45 másodperc';

  @override
  String get settingsSixtySeconds => '60 másodperc';

  @override
  String get settingsSkipForwardLengthDescription =>
      'Hány másodpercet ugorjon előre a lejátszó a gyors előretekerés gomb megnyomása után.';

  @override
  String get settingsHideControlsAfter => 'Vezérlők elrejtése ennyi idő után';

  @override
  String get settingsHideControlsAfterDescription =>
      'Mennyi ideig maradnak láthatók a lejátszó vezérlői az utolsó gombnyomás, koppintás vagy egérmozdulat után.';

  @override
  String get settingsHdrControlsDimming =>
      'Vezérlők halványítása HDR-tartalomnál';

  @override
  String get settingsHdrControlsDimmingDescription =>
      'A fehér szín sokkal világosabbnak tűnik a HDR-videó mellett, ezért a lejátszó vezérlői ennyivel elhalványulnak lejátszás közben.';

  @override
  String get settingsBitstreamAc3ToExternalDecoder =>
      'AC3-bitfolyam külső dekóderre';

  @override
  String get settingsCinemaMode => 'Mozi mód';

  @override
  String get settingsCinemaModeSubtitle =>
      'Előzetesek és bevezetők lejátszása a főfilm előtt';

  @override
  String get settingsCinemaModeEpisodes => 'Mozi mód epizódokhoz';

  @override
  String get settingsCinemaModeEpisodesSubtitle =>
      'Felvezető videók lejátszása sorozatepizódok előtt is';

  @override
  String get settingsNextUpDisplayDescription =>
      'A „Bővített” egy teljes kártyát jelenít meg az epizód képével és leírásával. A „Minimális” egy kompakt visszaszámláló fedvényt mutat. A „Letiltva” teljesen elrejti a panelt.';

  @override
  String get settingsShort => 'Rövid';

  @override
  String get settingsLong => 'Hosszú';

  @override
  String get settingsVeryLong => 'Nagyon hosszú';

  @override
  String get settingsVideoStartDelay => 'Videó indítási késleltetése';

  @override
  String settingsMillisecondsValue(int value) {
    return '$value ms';
  }

  @override
  String get settingsLiveTvDirect => 'Élő TV közvetlen';

  @override
  String get settingsLiveTvDirectSubtitle =>
      'Közvetlen lejátszás engedélyezése az élő tévéadáshoz';

  @override
  String get settingsOpenGroups => 'Csoportok megnyitása';

  @override
  String get settingsOpenGroupsSubtitle =>
      'SyncPlay csoport létrehozása, csatlakozás vagy kezelés';

  @override
  String get settingsSyncplayEnabled => 'SyncPlay engedélyezve';

  @override
  String get settingsSyncplayEnabledSubtitle =>
      'Csoportos megtekintési funkciók engedélyezése';

  @override
  String get settingsSyncplayButton => 'SyncPlay gomb';

  @override
  String get settingsSyncplayButtonSubtitle =>
      'SyncPlay gomb megjelenítése a navigációs sávban';

  @override
  String get settingsSyncplayAdvancedCorrection => 'Speciális javítás';

  @override
  String get settingsSyncplayAdvancedCorrectionSubtitle =>
      'Finomszemcsés szinkronizálási logika engedélyezése';

  @override
  String get settingsSyncplaySyncCorrection => 'Szinkronizálás korrekciója';

  @override
  String get settingsSyncplaySyncCorrectionSubtitle =>
      'A lejátszás automatikus beállítása, hogy szinkronban maradjon';

  @override
  String get settingsSyncplaySpeedToSync => 'Szinkronizálási sebesség';

  @override
  String get settingsSyncplaySpeedToSyncSubtitle =>
      'A szinkronizáláshoz használd a lejátszási sebesség beállítását';

  @override
  String get settingsSyncplaySkipToSync => 'Ugrás a szinkronizáláshoz';

  @override
  String get settingsSyncplaySkipToSyncSubtitle =>
      'Használd a tekerést a szinkronizáláshoz';

  @override
  String get settingsSyncplayMinimumSpeedDelay =>
      'Minimális sebességkésleltetés';

  @override
  String get settingsSyncplayMaximumSpeedDelay =>
      'Maximális sebességkésleltetés';

  @override
  String get settingsSyncplaySpeedDuration => 'Sebesség időtartama';

  @override
  String get settingsSyncplayMinimumSkipDelay =>
      'Minimális kihagyási késleltetés';

  @override
  String get settingsSyncplayExtraOffset => 'SyncPlay extra eltolás';

  @override
  String get onNow => 'Most műsoron';

  @override
  String get collections => 'Gyűjtemények';

  @override
  String get lastPlayed => 'Utoljára játszott';

  @override
  String libraryNameWithServer(String libraryName, String serverName) {
    return '$libraryName ($serverName)';
  }

  @override
  String latestLibraryName(String libraryName) {
    return 'Legutóbb hozzáadott $libraryName';
  }

  @override
  String recentlyReleasedLibraryName(String libraryName) {
    return 'Legutóbb megjelent $libraryName';
  }

  @override
  String get autoplayNextEpisode => 'Következő epizód automatikus lejátszása';

  @override
  String get autoplayNextEpisodeSubtitle =>
      'A következő epizód automatikus lejátszása, ha elérhető.';

  @override
  String get skipSilenceTitle => 'Csend átugrása';

  @override
  String get skipSilenceSubtitle =>
      'A csendes hangrészletek automatikus átugrása, ha a stream támogatja.';

  @override
  String get allowExternalAudioEffectsTitle =>
      'Külső hangeffektusok engedélyezése';

  @override
  String get allowExternalAudioEffectsSubtitle =>
      'Hangszínszabályzó és effektusalkalmazások (pl. Wavelet) engedélyezése a Media3 lejátszási munkamenetekhez való kapcsolódásra.';

  @override
  String get disableTunnelingTitle => 'Alagútkezelés letiltása';

  @override
  String get disableTunnelingSubtitle =>
      'Nem alagútkezelt lejátszás kényszerítése. Olyan eszközökön hasznos, ahol az alagútkezelt hang/videó szétesik.';

  @override
  String get enableTunnelingTitle => 'Alagútkezelés engedélyezése';

  @override
  String get enableTunnelingSubtitle =>
      'Speciális. A hangot és a videót egy összekapcsolt hardveres útvonalon keresztül irányítja. Alapértelmezés szerint ki van kapcsolva, mivel egyes eszközökön hang- vagy videókiesést okoz.';

  @override
  String get mapDolbyVisionP7Title =>
      'Dolby Vision 7-es profil leképezése HEVC-re';

  @override
  String get mapDolbyVisionP7Subtitle =>
      'Dolby Vision profile 7 streamek lejátszása HDR10-kompatibilis HEVC-ként a Dolby Visiont nem támogató eszközökön.';

  @override
  String get stripDolbyVisionHdr10PlusTitle =>
      'Dolby Vision és HDR10+ tartalmak lejátszása HDR10+-ként';

  @override
  String get stripDolbyVisionHdr10PlusSubtitle =>
      'A Dolby Vision réteg elhagyása azoknál a videóknál, amelyekben HDR10+ is van. Kapcsold be, ha ezek a videók hanggal, de fekete képernyővel indulnak.';

  @override
  String get subtitlesUseEmbeddedStyles =>
      'Beágyazott feliratstílusok használata';

  @override
  String get subtitlesUseEmbeddedStylesSubtitle =>
      'A feliratsávba beágyazott színek, betűtípusok és elhelyezések alkalmazása. Tiltsd le, ha inkább a saját feliratstílus-beállításaidat használnád.';

  @override
  String get subtitlesUseEmbeddedFontSizes =>
      'Beágyazott felirat-betűméretek használata';

  @override
  String get subtitlesUseEmbeddedFontSizesSubtitle =>
      'A feliratsávba beágyazott betűméret-javaslatok alkalmazása. Tiltsd le, ha a saját stílusbeállításaid szerinti feliratméretet használnád.';

  @override
  String get showMediaDetailsOnLibraryPage =>
      'Média részleteinek megjelenítése';

  @override
  String get showMediaDetailsOnLibraryPageDescription =>
      'A kijelölt elem részleteinek megjelenítése a könyvtároldalak tetején.';

  @override
  String get libraryCardTitles => 'Címek a poszterek alatt';

  @override
  String get libraryCardTitlesDescription =>
      'Az egyes elemek címének és adatainak megjelenítése a borítókép alatt a könyvtárrácsokban.';

  @override
  String get useDetailedSubHeadings => 'Részletes alcímek használata';

  @override
  String get useDetailedSubHeadingsDescription =>
      'Részletes vagy minimális alsó sor megjelenítése a könyvtároldalakon.';

  @override
  String get savedThemesDeleteDialogTitle => 'Mentett téma törlése?';

  @override
  String savedThemesDeleteDialogMessage(String themeName) {
    return 'Eltávolítod a(z) „$themeName” témát az eszköz gyorsítótárából?';
  }

  @override
  String get themeStore => 'Témaáruház';

  @override
  String get themeStoreSubtitle => 'Közösségi témák böngészése és mentése';

  @override
  String get themeStoreDescription =>
      'Ments el egy témát, hogy úgy használhasd, mint a többi elmentett témádat.';

  @override
  String get themeStoreEmpty => 'Jelenleg nem érhetők el témák.';

  @override
  String get themeStoreLoadFailed =>
      'Nem sikerült betölteni a témaáruházat. Ellenőrizd a kapcsolatot, és próbáld újra.';

  @override
  String get themeStoreSave => 'Mentés';

  @override
  String get themeStoreSaveAndApply => 'Mentés és alkalmazás';

  @override
  String get themeStoreSaved => 'Mentve';

  @override
  String get themeStoreInvalidMessage => 'Nem sikerült betölteni ezt a témát.';

  @override
  String get themeStoreNetworkErrorMessage =>
      'Nem sikerült letölteni ezt a témát. Ellenőrizd a kapcsolatot, és próbáld újra.';

  @override
  String themeStoreSavedMessage(String themeName) {
    return '„$themeName” mentve.';
  }

  @override
  String savedThemesDeletedMessage(String themeName) {
    return 'A(z) „$themeName” törölve erről az eszközről.';
  }

  @override
  String savedThemesDeleteFailedMessage(String themeName) {
    return 'Nem sikerült törölni a(z) „$themeName” témát.';
  }

  @override
  String get savedThemesTitle => 'Mentett témák';

  @override
  String get savedThemesEmpty =>
      'Nem találhatók mentett témák ehhez a szerverhez.';

  @override
  String get savedThemesListDescription =>
      'A szerveredről származó és a Témaáruházból mentett témák. Itt csak a Témaáruházból származó témák törölhetők.';

  @override
  String savedThemesCurrentThemeId(String themeId) {
    return '$themeId • Jelenleg aktív';
  }

  @override
  String get savedThemesDeleteTooltip => 'Mentett téma törlése';

  @override
  String get savedThemesManageSubtitle =>
      'A letöltött beépülőmodul-témák kezelése ezen az eszközön';

  @override
  String get themePreview => 'Előnézet';

  @override
  String get themePreviewKeep => 'Megtartás';

  @override
  String get themePreviewRevert => 'Visszaállítás';

  @override
  String themeLayoutPromptTitle(String themeName) {
    return '„$themeName” saját elrendezést használ';
  }

  @override
  String themeLayoutPromptMessage(String settings) {
    return 'Használod az elrendezését ezen az eszközön is? Ezt módosítja: $settings.';
  }

  @override
  String get themeLayoutUse => 'Elrendezés alkalmazása';

  @override
  String get themeLayoutKeepMine => 'Saját megtartása';

  @override
  String get themeLayoutRestore => 'Előző elrendezésem visszaállítása';

  @override
  String get themeLayoutScreens => 'Részletek oldal elrendezése';

  @override
  String get themeLayoutMediaBar => 'Médiasáv elrendezése';

  @override
  String get themeScreenLayouts => 'A téma elrendezésének használata';

  @override
  String themeMediaBarLayoutSubtitle(String themeName) {
    return 'A médiasáv a fenti mód helyett a téma saját elrendezését használja ($themeName)';
  }

  @override
  String themeScreenLayoutsSubtitle(String themeName) {
    return 'Ez az oldal a fenti stílus helyett a téma saját elrendezését használja ($themeName)';
  }

  @override
  String get themeEditor => 'Témaszerkesztő';

  @override
  String get themeEditorSubtitle =>
      'Nyisd meg a Moonfin témaszerkesztőt a böngésződben';

  @override
  String get homeScreen => 'Kezdőképernyő';

  @override
  String get bottomBar => 'Alsó sáv';

  @override
  String get homeRowsStyleClassic => 'Klasszikus';

  @override
  String get homeRowsStyleModern => 'Modern';

  @override
  String get homeRowsStyleCarousel => 'Körhinta';

  @override
  String get homeRowsSection => 'Kezdőképernyő sorai';

  @override
  String get rowsType => 'Sor típusa';

  @override
  String get rowsTypeDescription =>
      'A klasszikus megtartja a soronkénti képtípust és az információs fedvényt. A modern állóképről háttérképre váltó sorokat használ.';

  @override
  String get modernCardsOnMyMediaRow => 'Modern kártyák a Saját média sorban';

  @override
  String get modernCardsOnMyMediaRowDescription =>
      'Testreszabható, kijelöléskor kibővülő poszterek megjelenítése. Kapcsold ki, ha mindig fekvő tájolású bélyegképet szeretnél látni.';

  @override
  String get homeRowsAllRows => 'Minden sor';

  @override
  String get homeRowsAllRowsTypeDescription =>
      'A „Minden sor követése” beállítású sorok ezt használják';

  @override
  String get homeRowsAllRowsImageTypeDescription =>
      'Kártyakép a „Minden sor követése” beállítású sorokhoz';

  @override
  String get homeRowTypeCarouselDescription => 'Részletpanel a sor alatt';

  @override
  String get homeRowTypeModernDescription =>
      'Rövid információs sor a kártya alatt';

  @override
  String get homeRowTypeClassicDescription =>
      'Képtípus választása, részletek a Főoldal tetején';

  @override
  String get homeRowTypeClassicPlainDescription =>
      'A kártyák megtartják az alakjukat, részletek nélkül';

  @override
  String get homeRowFollowAllRows => 'Minden sor követése';

  @override
  String homeRowFollowAllRowsNow(String type) {
    return 'Jelenleg: $type';
  }

  @override
  String homeRowFollowAllRowsLine(String type) {
    return 'Minden sor követése ($type)';
  }

  @override
  String get homeRowDetailsOn => 'Részletek bekapcsolva';

  @override
  String get homeRowDetailsOff => 'Részletek kikapcsolva';

  @override
  String get homeRowDetailsCarouselDescription =>
      'A kijelölt elem részleteinek megjelenítése a sor alatti panelen';

  @override
  String get homeRowDetailsModernDescription =>
      'A kijelölt elem értékeléseinek és leírásának megjelenítése a kártya alatt';

  @override
  String get homeRowDetailsClassicDescription =>
      'A kijelölt elem részleteinek megjelenítése a Főoldal tetején';

  @override
  String get homeRowImageTypeDescription => 'Kártyakép ehhez a sorhoz';

  @override
  String get homeRowOptions => 'Opciók';

  @override
  String get homeRowShowOnHome => 'Megjelenítés a Főoldalon';

  @override
  String get homeRowMusicNote =>
      'A zenei sorok megtartják a négyzetes borítókat, és sosem jelenítenek meg részleteket, ezért a Körhinta, a Képtípus és a Részletek itt nem érhetők el.';

  @override
  String get homeRowMyMediaNote =>
      'A Saját média megtartja a könyvtárcsempéit, és sosem jelenít meg részleteket, ezért a Körhinta, a Képtípus és a Részletek itt nem érhetők el.';

  @override
  String get homeRowMergedNextUpNote =>
      'Összevonva a „Megtekintés folytatása” sorral, amely meghatározza ennek a sornak a megjelenését.';

  @override
  String get sortOrder => 'Rendezési sorrend';

  @override
  String get ascending => 'Növekvő';

  @override
  String get descending => 'Csökkenő';

  @override
  String get displayFavoritesRows => 'Kedvencek sorainak megjelenítése';

  @override
  String get displayFavoritesRowsSubtitle =>
      'A kedvenc filmek, sorozatok és más kedvenc sorok megjelenítése a kezdőképernyő szakaszaiban.';

  @override
  String get favoritesRowSorting => 'Kedvencek sorainak rendezése';

  @override
  String get favoritesRowSortingDescription =>
      'A kedvencek sorainak rendezése a hozzáadás dátuma, a megjelenés dátuma, ábécérend vagy egyebek szerint.';

  @override
  String get favoritesRowSortOrderDescription =>
      'A Kedvencek sorok rendezése növekvő vagy csökkenő sorrendbe.';

  @override
  String get displayCollectionsRows => 'Gyűjtemények sorainak megjelenítése';

  @override
  String get displayCollectionsRowsSubtitle =>
      'A gyűjtemények sorainak megjelenítése a kezdőképernyő szakaszaiban.';

  @override
  String get collectionsRowSorting => 'Gyűjtemények sorainak rendezése';

  @override
  String get collectionsRowSortingDescription =>
      'A gyűjtemények sorainak rendezése a hozzáadás dátuma, a megjelenés dátuma, ábécérend vagy egyebek szerint.';

  @override
  String get collectionsRowSortOrderDescription =>
      'A Gyűjtemények sorok rendezése növekvő vagy csökkenő sorrendbe.';

  @override
  String get collectionsRowShowEpisodes => 'Epizódok egyenkénti megjelenítése';

  @override
  String get collectionsRowShowEpisodesSubtitle =>
      'Sorozatok kibontása az egyes epizódok külön megjelenítéséhez.';

  @override
  String get displayGenresRows => 'Műfajok sorainak megjelenítése';

  @override
  String get displayGenresRowsSubtitle =>
      'A műfajok sorainak megjelenítése a kezdőképernyő szakaszaiban.';

  @override
  String get genresRowSorting => 'Műfajok sorainak rendezése';

  @override
  String get genresRowSortingDescription =>
      'A műfajok sorainak rendezése a hozzáadás dátuma, a megjelenés dátuma, ábécérend vagy egyebek szerint.';

  @override
  String get genresRowSortOrderDescription =>
      'A Műfajok sorok rendezése növekvő vagy csökkenő sorrendbe.';

  @override
  String get genresRowItems => 'Műfajsorok elemei';

  @override
  String get genresRowItemsDescription =>
      'Filmek, sorozatok vagy mindkettő megjelenítése a műfajsorokban.';

  @override
  String get displayStudiosRows => 'Stúdió sor megjelenítése';

  @override
  String get displayStudiosRowsSubtitle =>
      'A Stúdió sor megjelenítése a Főoldal szakaszaiban.';

  @override
  String get sinceYouWatched => 'Mivel megnézted';

  @override
  String get sinceYouWatchedRowTitle => 'Mert megnézted';

  @override
  String sinceYouWatchedItemRowTitle(String title) {
    return 'Mivel megnézted: „$title”';
  }

  @override
  String sinceYouWatchedRowNumber(int number) {
    return 'Mivel megnézted – $number. sor';
  }

  @override
  String get displaySinceYouWatchedRows =>
      '„Mivel megnézted” sorok megjelenítése';

  @override
  String get displaySinceYouWatchedRowsSubtitle =>
      'A „Mivel megnézted” sorok megjelenítése és testreszabása a Főoldal szekcióiban.';

  @override
  String get sinceYouWatchedSource => 'Ajánlások forrása';

  @override
  String get sinceYouWatchedSourceDescription =>
      'Válaszd ki az ajánlások forrását (a Moonfin ajánlásai egyéni helyi algoritmussal, a Szerverajánlások a médiaszerveredről, vagy a TMDb hasonlósági adatai. Megjegyzés: az online ajánlásokhoz Seerr-integráció szükséges).';

  @override
  String get sinceYouWatchedSourceLocal => 'Moonfin ajánlásai';

  @override
  String get sinceYouWatchedSourceServer => 'Szerver ajánlások';

  @override
  String get sinceYouWatchedSourceOnline => 'TMDb hasonlóság';

  @override
  String get sinceYouWatchedSourceType => 'Forrástípus';

  @override
  String get sinceYouWatchedSourceTypeDescription =>
      'Válaszd ki az ajánlandó elemek típusát';

  @override
  String get sinceYouWatchedSourceItem => 'Forráselem';

  @override
  String get sinceYouWatchedSourceItemDescription =>
      'Válaszd ki, melyik forráselemen alapuljanak az ajánlások';

  @override
  String get sinceYouWatchedRecentlyWatched => 'Nemrég megtekintett';

  @override
  String get sinceYouWatchedNumRows => 'Hozzáadandó sorok száma';

  @override
  String get sinceYouWatchedNumRowsDescription =>
      'Válaszd ki, hány „Mivel megnézted” sor jelenjen meg (1–5)';

  @override
  String get sinceYouWatchedIncludeWatched =>
      'Korábban megtekintettek bevonása';

  @override
  String get sinceYouWatchedIncludeWatchedSubtitle =>
      'Megtekintett elemek bevonása az ajánlásokba';

  @override
  String get studiosRowSorting => 'Stúdió sor rendezése';

  @override
  String get studiosRowSortingDescription =>
      'Stúdiósor név, nemrég hozzáadottak és egyebek alapján.';

  @override
  String get studiosRowSortOrderDescription =>
      'Válassz növekvő vagy csökkenő rendezési sorrendet.';

  @override
  String get selectStudiosToInclude => 'Megjelenítendő stúdiók kiválasztása';

  @override
  String get selectStudiosToIncludeDescription =>
      'Válaszd ki, mely stúdiók jelenjenek meg a Főoldal sorában.';

  @override
  String get selectAllStudios => 'Összes kijelölése';

  @override
  String get deselectAllStudios => 'Kijelölés törlése';

  @override
  String get tvStudiosFilter => 'TV-stúdiók';

  @override
  String get movieStudiosFilter => 'Filmstúdiók';

  @override
  String get selectedStudiosFilter => 'Kiválasztott stúdiók';

  @override
  String get unselectedStudiosFilter => 'Nem kiválasztott stúdiók';

  @override
  String get filtersHeader => 'Szűrők';

  @override
  String get showHeader => 'Megjelenítés';

  @override
  String get displayPlaylistsRows => 'Lejátszási listák sorainak megjelenítése';

  @override
  String get displayPlaylistsRowsSubtitle =>
      'Lejátszási listák sorainak megjelenítése a kezdőképernyő szakaszaiban.';

  @override
  String get playlistsRowSorting => 'Lejátszási listák sorainak rendezése';

  @override
  String get playlistsRowSortingDescription =>
      'Lejátszási listák sorainak rendezése a hozzáadás dátuma, a megjelenés dátuma, ábécérend vagy egyéb szempontok szerint.';

  @override
  String get playlistsRowSortOrderDescription =>
      'A Lejátszási lista sorok rendezése növekvő vagy csökkenő sorrendbe.';

  @override
  String get playlistsRowShowEpisodes => 'Epizódok egyenkénti megjelenítése';

  @override
  String get playlistsRowShowEpisodesSubtitle =>
      'Sorozatok kibontása az egyes epizódok külön megjelenítéséhez.';

  @override
  String get displayAudioRows => 'Audiósorok megjelenítése';

  @override
  String get displayAudioRowsSubtitle =>
      'Audiósorok megjelenítése a kezdőképernyő szakaszaiban.';

  @override
  String get audioRowsSorting => 'Audiósorok rendezése';

  @override
  String get audioRowsSortingDescription =>
      'Audiósorok rendezése a hozzáadás dátuma, a megjelenés dátuma, ábécérend vagy egyéb szempontok szerint.';

  @override
  String get audioRowsSortOrderDescription =>
      'A Hang sorok rendezése növekvő vagy csökkenő sorrendbe.';

  @override
  String get sorting => 'Rendezés';

  @override
  String get imdbRowsSorting => 'IMDb-sorok rendezése';

  @override
  String get imdbRowsSortingDescription =>
      'IMDb-sorok rendezése név, megjelenési dátum, értékelés és más szempontok alapján.';

  @override
  String get imdbRowsSortOrderDescription =>
      'IMDb-sorok rendezése növekvő vagy csökkenő sorrendben.';

  @override
  String get tmdbRowsSorting => 'TMDB-sorok rendezése';

  @override
  String get tmdbRowsSortingDescription =>
      'TMDB-sorok rendezése név, megjelenési dátum, értékelés és más szempontok alapján.';

  @override
  String get tmdbRowsSortOrderDescription =>
      'TMDB-sorok rendezése növekvő vagy csökkenő sorrendben.';

  @override
  String get seerrRowsSorting => 'Seerr-sorok rendezése';

  @override
  String get seerrRowsSortingDescription =>
      'Seerr-sorok rendezése név, megjelenési dátum, értékelés és más szempontok alapján.';

  @override
  String get seerrRowsSortOrderDescription =>
      'Seerr-sorok rendezése növekvő vagy csökkenő sorrendben.';

  @override
  String get externalRowSortDefault => 'Alapértelmezett (listasorrend)';

  @override
  String get externalRowSortName => 'Név';

  @override
  String get externalRowSortReleaseDate => 'Megjelenés dátuma';

  @override
  String get externalRowSortRating => 'Értékelés';

  @override
  String get externalRowSortPopularity => 'Népszerűség';

  @override
  String get externalRowSortShuffle => 'Keverés';

  @override
  String get audioPlaylists => 'Audió lejátszási listák';

  @override
  String get appearance => 'Megjelenés';

  @override
  String get layout => 'Elrendezés';

  @override
  String get theme => 'Téma';

  @override
  String get keyboard => 'Billentyűzet';

  @override
  String get navButtons => 'Gombok';

  @override
  String get rendering => 'Renderelés';

  @override
  String get mpvConfiguration => 'MPV-konfiguráció';

  @override
  String get cardSize => 'Kártyaméret a kezdőképernyő sorain';

  @override
  String get externalPlayerApp => 'Külső lejátszóalkalmazás';

  @override
  String get externalPlayerAppDescription =>
      'Állíts be külső lejátszót a hosszan történő lenyomásra aktiválódó lejátszás opció engedélyezéséhez';

  @override
  String get externalPlayerAskEachTimeSubtitle =>
      'Alkalmazásválasztó megjelenítése a lejátszás indításakor.';

  @override
  String get loadingInstalledPlayers => 'Telepített lejátszók betöltése...';

  @override
  String get connection => 'Kapcsolat';

  @override
  String get locallyDecodedCodecs => 'Helyileg dekódolt kodekek';

  @override
  String get transcodeTargetCodecs => 'Átkódolási célkodekek';

  @override
  String get passthrough => 'Átengedés';

  @override
  String get supportedOnThisDevice => 'Támogatott ezen az eszközön';

  @override
  String get notSupportedOnThisDevice => 'Nem támogatott ezen az eszközön';

  @override
  String get mediaPlayerBehavior => 'Médialejátszó viselkedése';

  @override
  String get playbackEnhancements => 'Lejátszási fejlesztések';

  @override
  String get alwaysOn => 'Mindig bekapcsolva.';

  @override
  String get replaceSkipOutroWithNextUpDisplay =>
      'Stáblista kihagyása gomb lecserélése a Következő elem megjelenítésére';

  @override
  String get replaceSkipOutroWithNextUpDisplaySubtitle =>
      'A Következő elem fedvény megjelenítése a Stáblista kihagyása gomb helyett.';

  @override
  String get playerRouting => 'Lejátszó-útvonalválasztás';

  @override
  String get preferSoftwareDecoders =>
      'Szoftveres dekódolók előnyben részesítése';

  @override
  String get preferSoftwareDecodersSubtitle =>
      'Használd az FFmpeg-et (audió) és a libgav1-et (AV1) a hardveres dekódolók előtt. Tiltsd le, ha a HDMI-hangátengedés elromlik.';

  @override
  String get hevcSoftwareDirectPlay =>
      'HEVC közvetlen lejátszása (szoftveres dekódolás)';

  @override
  String get hevcSoftwareDirectPlaySubtitle =>
      'Legfeljebb 1080p felbontású HEVC-videók lejátszása az eredeti fájlból átkódolás kérése helyett. Ez az Apple TV szoftveresen dekódolja, így a nagyobb 10 bites vagy magas bitrátájú fájlok szaggathatnak.';

  @override
  String get av1SoftwareUhdDirectPlay =>
      '4K AV1 közvetlen lejátszása (szoftveres dekódolás)';

  @override
  String get av1SoftwareUhdDirectPlaySubtitle =>
      '1080p feletti – beleértve a HDR10-es – AV1-videók lejátszása az eredeti fájlból átkódolás kérése helyett. Ez az eszköz szoftveresen dekódolja az AV1-et, így a nagyobb 4K-s vagy magas bitrátájú fájlok szaggathatnak.';

  @override
  String get cadenceSlowdown => 'Gördülékeny 24 FPS 60 Hz-es TV-n';

  @override
  String get cadenceSlowdownSubtitle =>
      'Ha a Képkockasebesség illesztése ki van kapcsolva, a 24 FPS-es videót 0,1%-kal lassabban játssza le, így képkockavesztés nélkül illeszkedik a TV-hez. Nem aktív, ha a hang átengedéssel jut az erősítőhöz.';

  @override
  String get upscaleLowResolutionVideo => '1080p alatti videók felskálázása';

  @override
  String get upscaleLowResolutionVideoSubtitle =>
      'Élesíti az SD- és 720p-videókat a kijelződhöz igazítva. iOS, tvOS vagy macOS 26 szükséges hozzá, és több energiát fogyaszt. A HDR és a Dolby Vision a megszokott módon játszódik le.';

  @override
  String get upscaleFullHdVideo => '1080p videók felskálázása';

  @override
  String get upscaleFullHdVideoSubtitle =>
      'Élesíti az 1080p videókat az 1080p-nél nagyobb kijelzőkön, például 4K TV-n. iOS, tvOS vagy macOS 26 szükséges hozzá, és több energiát fogyaszt. Apple TV-n a Dolby Digital Plus alapú Dolby Atmos egyszerű térhangzásként szól.';

  @override
  String get upscaleAnimationLineArt => 'Vonalrajzos felskálázás animéhez';

  @override
  String get upscaleAnimationLineArtSubtitle =>
      'Rajzolt animációhoz készült skálázót használ az animációs sorozatoknál és az Anime műfajú tartalmaknál, legfeljebb 1080p felbontásig. iOS, tvOS vagy macOS 26 szükséges hozzá, és több energiát fogyaszt.';

  @override
  String get hdrToneMapping => 'HDR-tónusleképezés';

  @override
  String get hdrToneMappingDescription =>
      'Állítsd be a kijelződ csúcsfényerejére, így az ennél fényesebbre készített HDR10-tartalmakat a kijelző helyett a Moonfin képezi le. tvOS vagy macOS 26 szükséges hozzá. A Dolby Vision és a HDR10+ a megszokott módon játszódik le. Apple TV-n a Dolby Digital Plus alapú Dolby Atmos egyszerű térhangzásként szól.';

  @override
  String get binauralHeadphones => 'Binaurális hang fejhallgatóhoz';

  @override
  String get binauralHeadphonesSubtitle =>
      'Az 5.1-es és 7.1-es hangot 3D sztereóként szólaltatja meg, így a térhangzás minden irányból körülvesz. Csak csatlakoztatott fejhallgatóval működik.';

  @override
  String get atmosSpeakerLayout => 'Atmos hangszóró-elrendezés';

  @override
  String get atmosSpeakerLayoutDescription =>
      'Megtartja a Dolby Atmos hangot azoknál a videóknál, amelyeket az Apple TV maga dekódol, például AV1 esetén. Válaszd ki az erősítőd vagy hangprojektorod hangszóró-elrendezését, vagy hagyd kikapcsolva, ha nincs Atmos-támogatása.';

  @override
  String get loudnessTarget => 'Célhangosság';

  @override
  String get loudnessTargetDescription =>
      'A halkan kevert filmeket és sorozatokat egyenletes hangosságra emeli. Soha nem halkít le semmit. Bekapcsolt állapotban az Atmos egyszerű térhangzásként szól, és az átengedés ki van kapcsolva.';

  @override
  String get loudnessTargetStandard => 'Szabványos (-24 LUFS)';

  @override
  String get loudnessTargetLoud => 'Hangos (-16 LUFS)';

  @override
  String get bufferAhead => 'Előrepufferelés';

  @override
  String get bufferAheadDescription =>
      'Mennyire töltsön előre a videó lejátszás közben. A nagyobb érték segít gyenge kapcsolat esetén, de több tárhelyet foglal. Az Élő TV-t és az átkódolt videókat nem érinti.';

  @override
  String get bufferAheadWholeVideo => 'Teljes videó';

  @override
  String get cadenceTipTitle => 'Képkockasebesség illesztésének bekapcsolása';

  @override
  String get cadenceTipMessage =>
      'Ez a videó nem játszható le gördülékenyen a TV jelenlegi képfrissítési frekvenciáján. Az Apple TV-n nyisd meg a Beállítások > Videó és hang > Tartalomillesztés menüpontot, és kapcsold be a Képkockasebesség illesztése opciót.';

  @override
  String get cadenceTipSlowdownHint =>
      'Vagy kapcsold be a Gördülékeny 24 FPS 60 Hz-es TV-n beállítást a Moonfin alkalmazásban a Lejátszás > Minőség és dekódolás alatt.';

  @override
  String get useExternalPlayer => 'Mindig külső lejátszó használata';

  @override
  String get useExternalPlayerSubtitle =>
      'Nyisd meg a videólejátszást a kiválasztott külső alkalmazásban Android TV-n.';

  @override
  String get externalPlayerLiveTvOnly => 'Csak Élő TV';

  @override
  String get externalPlayerLiveTvOnlySubtitle =>
      'Külső lejátszó használata az Élő TV-hez, minden más pedig a beépített lejátszóban marad.';

  @override
  String get automaticQueuing => 'Automatikus sorba állítás';

  @override
  String get preferSdhSubtitles => 'SDH feliratok előnyben részesítése';

  @override
  String get preferSdhSubtitlesSubtitle =>
      'Sorold előre az SDH/CC feliratsávokat az automatikus kiválasztás során.';

  @override
  String get preferTextSubtitles => 'Szöveges feliratok előnyben részesítése';

  @override
  String get preferTextSubtitlesSubtitle =>
      'Szöveges feliratok (SRT, VTT) előnyben részesítése a kép alapú formátumokkal (PGS, VobSub) szemben.';

  @override
  String get preferExternalSubtitles => 'Külső feliratok előnyben részesítése';

  @override
  String get preferExternalSubtitlesSubtitle =>
      'Külső feliratfájlok előnyben részesítése a beágyazott sávokkal szemben.';

  @override
  String get rewindSubtitles => 'Feliratok rövid visszatekeréskor';

  @override
  String get rewindSubtitlesDescription =>
      'Kikapcsolt feliratoknál 30 másodperc vagy annál rövidebb visszatekeréskor megjelennek, amíg a lejátszás el nem éri a korábbi pozíciót.';

  @override
  String get quickSubtitleToggle => 'Gyors feliratkapcsoló';

  @override
  String get quickSubtitleToggleDescriptionTv =>
      'A feliratok be- és kikapcsolásához nyomd meg a Felfelé gombot elrejtett vezérlőknél, vagy röviden a távirányító CC gombját. Sávválasztáshoz tartsd nyomva a CC gombot.';

  @override
  String get quickSubtitleToggleDescriptionMobile =>
      'A feliratok be- és kikapcsolásához koppints a felirat gombra. Sávválasztáshoz tartsd nyomva.';

  @override
  String get quickSubtitleToggleDescriptionDesktop =>
      'A feliratok be- és kikapcsolásához nyomd meg a C gombot, vagy kattints a felirat gombra. Sávválasztáshoz tartsd nyomva a gombot.';

  @override
  String get quickSubtitleToggleToast => 'Feliratkapcsolási értesítés';

  @override
  String get quickSubtitleToggleToastDescription =>
      'Rövid értesítés megjelenítése a feliratok gyors be- és kikapcsolásakor.';

  @override
  String get playerSubtitlesOff => 'Feliratok: Kikapcsolva';

  @override
  String playerSubtitlesOn(String track) {
    return 'Feliratok: $track';
  }

  @override
  String get playerNoSubtitlesAvailable => 'Nincs elérhető felirat';

  @override
  String get webDiagnostics => 'Webes diagnosztika';

  @override
  String get webDiagnosticsTitle => 'Moonfin webes diagnosztika';

  @override
  String get webDiagnosticsIntro =>
      'Használd ezt az oldalt a böngésző csatlakozási problémáinak diagnosztizálására (CORS, vegyes tartalom és felderítési beállítások).';

  @override
  String get webDiagnosticsDetectedMixedContentFailure =>
      'Vegyes tartalom miatti hiba észlelve';

  @override
  String get webDiagnosticsDetectedCorsPreflightFailure =>
      'CORS/Preflight hiba észlelve';

  @override
  String get webDiagnosticsMixedContentFailureBody =>
      'A Moonfin észlelte, hogy egy HTTPS-oldal próbál hívni egy HTTP-szerver URL-t. A böngészők blokkolják ezt a kérést, mielőtt az elérné a szerveredet.';

  @override
  String get webDiagnosticsCorsFailureBody =>
      'A Moonfin böngészőszintű kéréshibát észlelt, amelyet általában a CORS- vagy preflight-fejlécek hiánya okoz a médiaszerveren.';

  @override
  String webDiagnosticsTargetUrl(String url) {
    return 'Cél-URL: $url';
  }

  @override
  String webDiagnosticsDetail(String detail) {
    return 'Részletek: $detail';
  }

  @override
  String get webDiagnosticsCurrentRuntimeContext =>
      'Jelenlegi futtatókörnyezet';

  @override
  String get webDiagnosticsOrigin => 'Eredet';

  @override
  String get webDiagnosticsScheme => 'Séma';

  @override
  String get webDiagnosticsPluginMode => 'Beépülő modul mód';

  @override
  String get webDiagnosticsWebRtcScan => 'WebRTC-vizsgálat';

  @override
  String get webDiagnosticsForcedServerUrl => 'Kényszerített szerver-URL';

  @override
  String get webDiagnosticsDefaultServerUrl => 'Alapértelmezett szerver-URL';

  @override
  String get webDiagnosticsDiscoveryProxyUrl => 'Felderítési proxy-URL';

  @override
  String get notConfigured => 'nincs beállítva';

  @override
  String get webDiagnosticsMixedContent => 'Vegyes tartalom';

  @override
  String get webDiagnosticsMixedContentDetected =>
      'Ez az oldal HTTPS-en keresztül van betöltve, de egy vagy több beállított URL HTTP-s. A böngészők blokkolják a HTTPS-oldalakról indított HTTP API-hívásokat.';

  @override
  String get webDiagnosticsMixedContentFix =>
      'Megoldás: szolgáld ki a médiaszerveredet vagy a proxyvégpontodat HTTPS-en keresztül, vagy a Moonfint csak megbízható helyi hálózatokon töltsd be HTTP-n.';

  @override
  String get webDiagnosticsNoMixedContentDetected =>
      'A jelenlegi futási beállítások alapján nem észlelhető egyértelmű vegyes tartalmú konfiguráció.';

  @override
  String get webDiagnosticsCorsChecklist => 'CORS-ellenőrzőlista';

  @override
  String get webDiagnosticsCorsChecklistItem1 =>
      '• Engedélyezd a böngésző eredetét (origin) az Access-Control-Allow-Origin fejlécben.';

  @override
  String get webDiagnosticsCorsChecklistItem2 =>
      '• Vedd fel az Authorization, X-Emby-Authorization és X-Emby-Token fejléceket az Access-Control-Allow-Headers listába.';

  @override
  String get webDiagnosticsCorsChecklistItem3 =>
      '• Tedd elérhetővé (expose) a Content-Range és Accept-Ranges fejléceket a streameléshez és a tekeréshez.';

  @override
  String get webDiagnosticsCorsChecklistItem4 =>
      '• Adj vissza 204-es kódot az OPTIONS preflight kérésekre.';

  @override
  String get webDiagnosticsHeaderSnippetTitle =>
      'Példa fejlécrészlet (nginx-stílusú)';

  @override
  String get note => 'Megjegyzés';

  @override
  String get webDiagnosticsNonWebNote =>
      'Ez a diagnosztikai útvonal webes buildekhez készült. Ha ezt egy másik platformon látod, előfordulhat, hogy ezek az ellenőrzések nem érvényesek.';

  @override
  String get backToServerSelect => 'Vissza a szerverválasztáshoz';

  @override
  String get signOutAllUsers => 'Minden felhasználó kijelentkeztetése';

  @override
  String get voiceSearchPermissionPermanentlyDenied =>
      'A mikrofon-hozzáférés véglegesen meg van tagadva. Engedélyezd a rendszerbeállításokban.';

  @override
  String get voiceSearchPermissionRequired =>
      'A hangalapú kereséshez mikrofon-hozzáférés szükséges.';

  @override
  String get voiceSearchNoMatch => 'Nem értettem. Próbáld újra.';

  @override
  String get voiceSearchNoSpeechDetected => 'Nem észlelhető beszéd.';

  @override
  String get voiceSearchMicrophoneError => 'Mikrofonhiba.';

  @override
  String get voiceSearchNeedsInternet =>
      'A hangalapú kereséshez internetkapcsolat szükséges.';

  @override
  String get voiceSearchServiceBusy =>
      'A hangalapú szolgáltatás elfoglalt. Próbáld újra.';

  @override
  String get microphonePermissionPermanentlyDenied =>
      'A mikrofon-hozzáférés véglegesen meg van tagadva.';

  @override
  String get microphonePermissionDenied =>
      'A mikrofon-hozzáférés meg van tagadva.';

  @override
  String get speechRecognitionUnavailable =>
      'A beszédfelismerés nem érhető el ezen az eszközön.';

  @override
  String get openIosRoutePicker => 'iOS útvonalválasztó megnyitása';

  @override
  String get airPlayRoutePickerUnavailable =>
      'Az AirPlay útvonalválasztó nem érhető el ezen az eszközön.';

  @override
  String get videos => 'Videók';

  @override
  String get programs => 'Programok';

  @override
  String get songs => 'Dalok';

  @override
  String get photoAlbums => 'Fotóalbumok';

  @override
  String get photos => 'Fotók';

  @override
  String get people => 'Személyek';

  @override
  String get recentlyReleasedEpisodes => 'Nemrég megjelent epizódok';

  @override
  String get watchAgain => 'Nézd újra';

  @override
  String get guestAppearances => 'Vendégszereplések';

  @override
  String get appearancesSeerr => 'Szereplések (Seerr)';

  @override
  String get crewContributionsSeerr => 'Stábtag közreműködések (Seerr)';

  @override
  String get personWebsite => 'Hivatalos weboldal';

  @override
  String get watchWithGroup => 'Nézés csoporttal';

  @override
  String get watchPartyGroupSubtitles => 'Feliratok mindenkinek';

  @override
  String get watchPartyOwnSubtitles => 'Mindenki saját választása';

  @override
  String get watchPartyLobby => 'A váróban';

  @override
  String get watchPartyUpNextLabel => 'Következik';

  @override
  String get watchPartyRoomSettings => 'Szobabeállítások';

  @override
  String get watchPartyCodeOrLink => 'Szobakód vagy meghívólink';

  @override
  String get watchPartyCopyInvite => 'Meghívólink másolása';

  @override
  String get watchPartyInviteCopied => 'Meghívólink másolva';

  @override
  String get watchPartyLetEveryoneVote => 'Mindenki szavazhat a filmekre';

  @override
  String get watchPartyVoteHelp =>
      'Adj hozzá filmeket, amelyekre mindenki szavazhat, majd indítsd el, amelyiket szeretnéd. A sorozatepizódokat továbbra is te választod ki.';

  @override
  String get watchPartyGuestVoteHelp =>
      'Szavazz arra, amit nézni szeretnél. A házigazda elindítja az egyiket.';

  @override
  String get watchPartySearchMovies => 'Filmek keresése';

  @override
  String get watchPartyNoSuggestions => 'Még nincsenek filmek a szavazáson.';

  @override
  String get watchPartySuggested => 'Hozzáadva a Watch Party szavazásához';

  @override
  String watchPartyVoteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count szavazat',
      one: '$count szavazat',
    );
    return '$_temp0';
  }

  @override
  String get watchParty => 'Watch Party';

  @override
  String get watchPartyUnavailable =>
      'Ez a szerver nem támogatja a Watch Party funkciót.';

  @override
  String get watchPartyRoomCode => 'Szobakód';

  @override
  String get watchPartyStart => 'Közös nézés indítása';

  @override
  String get watchPartyPickTitle =>
      'Nyiss meg egy címet, és a „Közös nézés” lehetőséggel állítsd be, mit nézzen mindenki.';

  @override
  String get watchPartyWaitingForHost => 'Várakozás a házigazda választására.';

  @override
  String get watchPartyShareCode =>
      'Mások ezzel a kóddal csatlakozhatnak a Watch Party képernyőről.';

  @override
  String get watchPartyReconnecting => 'Újracsatlakozás...';

  @override
  String get watchPartyOffline => 'offline';

  @override
  String get watchPartyStartForEveryone => 'Indítás mindenkinek';

  @override
  String watchPartyResumeAt(String time) {
    return 'Folytatás innen: $time';
  }

  @override
  String get watchPartyStartFromBeginning => 'Indítás elölről';

  @override
  String watchPartyResumeWhere(String name) {
    return 'Ahol $name abbahagyta – a legkorábbi pont, ameddig itt bárki eljutott.';
  }

  @override
  String get watchPartyResumeEarliest =>
      'A legkorábbi pont, ameddig itt bárki eljutott.';

  @override
  String get watchPartyResumeYours => 'Ahol abbahagytad. Mindenki innen indul.';

  @override
  String watchPartyResumeNotStarted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count személy még nem kezdte el.',
      one: '1 személy még nem kezdte el.',
    );
    return '$_temp0';
  }

  @override
  String get watchPartyBackToLobby => 'Vissza a váróba';

  @override
  String get watchPartyGuestsCanPause =>
      'A vendégek indíthatják és szüneteltethetik a lejátszást';

  @override
  String get watchPartyEnd => 'Befejezés mindenkinek';

  @override
  String get watchPartyEnded => 'A Watch Party véget ért.';

  @override
  String get watchPartyStaged => 'Kiválasztva a Watch Party számára';

  @override
  String watchPartyUpNext(String title) {
    return 'Következő: $title';
  }

  @override
  String get watchParties => 'SyncPlay engedélyezve';

  @override
  String get watchPartyStartWith => 'Közös nézés típusa';

  @override
  String get watchPartyServiceMoonbaseHint =>
      'Csevegés, reakciók és szavazás. A Moonbase működteti.';

  @override
  String get watchPartyServiceSyncPlayHint =>
      'A Jellyfin saját megoldása. Barátaid más Jellyfin-alkalmazásokból is csatlakozhatnak.';

  @override
  String get watchPartyServiceNote =>
      'Mindkét típusú szobához csatlakozhatsz. Ez csak azt határozza meg, hogy mit indítasz.';

  @override
  String get watchPartyDuringParty => 'Közös nézés közben';

  @override
  String get watchPartyChatOverlay => 'Csevegés megjelenítése a videó felett';

  @override
  String get watchPartyChatOverlaySubtitle =>
      'Az új üzenetek néhány másodpercig láthatók';

  @override
  String get watchPartyAlerts => 'Közös nézés értesítései';

  @override
  String get watchPartyAlertsSubtitle =>
      'Értesítés, ha valaki indít egyet ezen a szerveren';

  @override
  String get watchPartyJoinWithCode => 'Csatlakozás kóddal';

  @override
  String get watchPartyOnThisServer => 'Ezen a szerveren';

  @override
  String watchPartyCountOnServer(int count) {
    return '$count szoba ezen a szerveren';
  }

  @override
  String get watchPartyRoomsHint =>
      'A csatlakozáshoz hozzá kell férned az elemhez. A szoba bezárul, amikor az utolsó résztvevő is kilép.';

  @override
  String get watchPartyRoomsEmpty =>
      'Itt jelennek meg a közös nézések, amelyekhez csatlakozhatsz. Kaptál valakitől kódot? Válaszd a „Csatlakozás kóddal” lehetőséget.';

  @override
  String get watchPartyPasteHint =>
      'Meghívólink beillesztése is működik itt. Telefonon a link közvetlenül a közös nézésbe nyitja meg a Moonfin alkalmazást.';

  @override
  String watchPartyWatchingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count néző',
      one: '$count néző',
    );
    return '$_temp0';
  }

  @override
  String watchPartyHostsParty(String name) {
    return '$name közös nézése';
  }

  @override
  String get watchPartyEveryoneControlsShort => 'Közös vezérlés';

  @override
  String get watchPartyVotingNow => 'Szavazás a néznivalóról';

  @override
  String get watchPartyNeedsMoonbase =>
      'A közös nézésekhez Moonbase szükséges ezen a szerveren';

  @override
  String get watchPartyNeedsMoonbaseHint =>
      'Kérd meg a szerver üzemeltetőjét, hogy telepítse a Moonbase-bővítményt. Jellyfin esetén a SyncPlay enélkül is működik.';

  @override
  String get watchPartyWrongPin => 'Ez a PIN nem megfelelő. Próbáld újra.';

  @override
  String get watchPartyTooManyTries => 'Túl sok próbálkozás. Várj egy percet.';

  @override
  String get watchPartyFull => 'Ez a közös nézés megtelt.';

  @override
  String get watchPartyNoSuchCode => 'Nincs szoba ezzel a kóddal.';

  @override
  String get watchPartyNoAccess => 'Nincs hozzáférésed ahhoz, amit néznek.';

  @override
  String get watchPartyRemoved => 'A házigazda eltávolított a közös nézésből.';

  @override
  String get watchPartyYours => 'A közös nézésed';

  @override
  String get watchPartyInviteHint =>
      'Illeszd be bármelyik csevegésbe. Olyan oldalt nyit meg ezen a szerveren, amelyen egy „Megnyitás a Moonfinban” gomb szerepel.';

  @override
  String get watchPartySendInvite => 'Meghívó elküldése';

  @override
  String get watchPartyScanInvite =>
      'Olvasd be a telefonoddal a meghívó linkjét, és küldd el onnan. Vagy csak oszd meg a kódot.';

  @override
  String get watchPartyStartsTogether =>
      'A lejátszás megvárja mindenki lejátszóját (legfeljebb 10 másodpercig), majd visszaszámol: 3, 2, 1.';

  @override
  String get watchPartyStatusInSync => 'Szinkronban';

  @override
  String get watchPartyStatusCatchingUp => 'Felzárkózás';

  @override
  String get watchPartyStatusBuffering => 'Pufferelés';

  @override
  String get watchPartyStatusNotWatching => 'Nem nézi';

  @override
  String get watchPartyStatusReady => 'Készen áll';

  @override
  String get watchPartyStatusJoining => 'Csatlakozik';

  @override
  String get watchPartyHost => 'Házigazda';

  @override
  String watchPartyWaitingFor(String name) {
    return 'Várakozás $name lejátszójára';
  }

  @override
  String watchPartyWaitingForCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Várakozás $count lejátszóra',
      one: 'Várakozás $count lejátszóra',
    );
    return '$_temp0';
  }

  @override
  String watchPartyStartingAnyway(int seconds) {
    return 'Indítás mindenképp $seconds mp múlva';
  }

  @override
  String get watchPartyStartingTogether => 'Közös indítás';

  @override
  String watchPartyToastPaused(String name) {
    return '$name szüneteltette';
  }

  @override
  String watchPartyToastResumed(String name) {
    return '$name folytatta';
  }

  @override
  String watchPartyToastSkipped(String name, String time) {
    return '$name ide ugrott: $time';
  }

  @override
  String watchPartyToastJoined(String name) {
    return '$name csatlakozott';
  }

  @override
  String watchPartyToastLeft(String name) {
    return '$name kilépett';
  }

  @override
  String watchPartyToastSwitched(String name, String title) {
    return '$name erre váltott: $title';
  }

  @override
  String get watchPartyToastYouAreHost => 'Most te vagy a házigazda';

  @override
  String watchPartyToastNewHost(String name) {
    return 'Most $name a házigazda';
  }

  @override
  String get watchPartyToastEveryoneControls =>
      'Mostantól mindenki vezérelheti a lejátszást';

  @override
  String get watchPartyToastHostControls =>
      'Mostantól csak a szervező vezérli a lejátszást';

  @override
  String get watchPartyOnlyHostControls =>
      'Csak a szervező vezérelheti a lejátszást.';

  @override
  String get watchPartyToastReconnecting =>
      'Újracsatlakozás a közös nézéshez...';

  @override
  String get watchPartyToastReconnected => 'Újra a szobában';

  @override
  String watchPartyToastEnded(String name) {
    return '$name befejezte a közös nézést';
  }

  @override
  String get watchPartyChat => 'Csevegés';

  @override
  String get watchPartySendToParty => 'Üzenet a többieknek';

  @override
  String get watchPartyBackToClose => 'Vissza a bezáráshoz';

  @override
  String get watchPartyType => 'Típus';

  @override
  String get watchPartyReplyHaha => 'Haha';

  @override
  String get watchPartyReplyNoWay => 'Ne már';

  @override
  String get watchPartyReplyPausePlease => 'Szünetet kérek';

  @override
  String get watchPartyReplyBrb => 'Mindjárt jövök';

  @override
  String get watchPartyReplyAgain => 'Még egyszer!';

  @override
  String get watchPartyReactionLove => 'Imádom';

  @override
  String get watchPartyReactionHaha => 'Haha';

  @override
  String get watchPartyReactionWow => 'Hűha';

  @override
  String get watchPartyReactionSad => 'Szomorú';

  @override
  String get watchPartyReactionFire => 'Tűz';

  @override
  String get watchPartyReactionPopcorn => 'Popcorn';

  @override
  String get watchPartyMakeHost => 'Kinevezés házigazdává';

  @override
  String get watchPartyEveryoneControls => 'Mindenki vezérelheti a lejátszást';

  @override
  String get watchPartyEveryoneControlsHint =>
      'Bárki indíthat, szüneteltethet és léptethet';

  @override
  String get watchPartyRoomPin => 'Szoba PIN-kódja';

  @override
  String get watchPartyRoomPinHint => 'PIN-kód kérése csatlakozás előtt';

  @override
  String get watchPartyPinDigits => '4–8 számjegy';

  @override
  String get watchPartyLeave => 'Kilépés';

  @override
  String watchPartyLeaveHandsOver(String name) {
    return 'Kilépés · új házigazda: $name';
  }

  @override
  String watchPartyStartedBy(String name) {
    return '$name közös nézést indított';
  }

  @override
  String watchPartyInLobbyCount(String title, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$title · $count fő a váróban',
      one: '$title · $count fő a váróban',
    );
    return '$_temp0';
  }

  @override
  String get watchPartyFirstOnHome =>
      'Elsőként jelenik meg a Főoldal Közös nézések részében';

  @override
  String watchPartyAddServerQuestion(String address) {
    return 'Ez a meghívó egy még hozzá nem adott szerverre szól: $address. Add hozzá, és jelentkezz be a csatlakozáshoz.';
  }

  @override
  String get disk => 'Lemez';

  @override
  String get openInBrowser => 'Megnyitás böngészőben';

  @override
  String get achievementBadges => 'Eredményjelvények';

  @override
  String get achievementBadgesSubtitle =>
      'Megtekintésekért szerezhető jelvények, rangok és küldetések';

  @override
  String get achievementsBadges => 'Jelvények';

  @override
  String achievementsBadgeCount(int unlocked, int total) {
    return '$unlocked / $total jelvény';
  }

  @override
  String get achievementsUnlockToasts => 'Feloldási értesítések';

  @override
  String get achievementsUnlockToastsSubtitle =>
      'Értesítés megjelenítése jelvény feloldásakor';

  @override
  String get achievementsUnlockedNotification => 'Eredmény feloldva';

  @override
  String achievementsUnlockedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jelvény feloldva',
      one: '$count jelvény feloldva',
    );
    return '$_temp0';
  }

  @override
  String achievementsUnlockedMore(int count) {
    return '+$count további';
  }

  @override
  String get achievementsQuests => 'Küldetések';

  @override
  String achievementsQuestCount(int count) {
    return '$count teljesítve';
  }

  @override
  String get achievementsLeaderboard => 'Ranglista';

  @override
  String get achievementsLeaderboardSubtitle =>
      'Hogyan állsz a szerver többi felhasználójához képest';

  @override
  String get achievementsRecap => 'Összefoglaló';

  @override
  String get achievementsRecapSubtitle => 'Amiket nemrég néztél';

  @override
  String get achievementsLibraryCompletion => 'Könyvtár teljesítése';

  @override
  String achievementsLibraryCount(int count) {
    return '$count könyvtár';
  }

  @override
  String achievementsScore(int score) {
    return '$score pont';
  }

  @override
  String get achievementsScoreLabel => 'Pontszám';

  @override
  String get achievementsTopRank => 'Elérted a legmagasabb rangot';

  @override
  String achievementsPointsToNextRank(int points, String tier) {
    return '$points pont a következő rangig: $tier';
  }

  @override
  String achievementsCurrentStreak(int days) {
    return '$days napos széria';
  }

  @override
  String achievementsBestStreak(int days) {
    return 'Legjobb: $days nap';
  }

  @override
  String get achievementsShowcase => 'Kirakat';

  @override
  String get achievementsUnlocked => 'Feloldott';

  @override
  String get achievementsLocked => 'Zárolt';

  @override
  String get achievementsNothingHere => 'Még nincs itt semmi.';

  @override
  String get achievementsHiddenBadge => 'Rejtett eredmény';

  @override
  String achievementsUnlockedOn(String date) {
    return 'Feloldva: $date';
  }

  @override
  String achievementsPoints(int points) {
    return '$points pont';
  }

  @override
  String get achievementsDailyQuests => 'Napi';

  @override
  String get achievementsWeeklyQuests => 'Heti';

  @override
  String achievementsQuestReward(int points) {
    return '+$points';
  }

  @override
  String get achievementsRerollDaily => 'Napi küldetések újrasorsolása';

  @override
  String get achievementsRerollWeekly => 'Heti küldetések újrasorsolása';

  @override
  String get achievementsRerollOffer =>
      'Cseréld le ezt a készletet egy másikra';

  @override
  String get achievementsRerollSpentDaily =>
      'Ma felhasználva, éjfélkor (UTC) újra elérhető';

  @override
  String get achievementsRerollSpentWeekly =>
      'A héten felhasználva, hétfőn (UTC) újra elérhető';

  @override
  String get achievementsRerollConfirm => 'Újrasorsolod ezeket a küldetéseket?';

  @override
  String get achievementsRerollConfirmBody =>
      'Naponta egy és hetente egy újrasorsolás jár, és ez most felhasználja.';

  @override
  String get achievementsRerollFailed =>
      'Nem sikerült újrasorsolni ezeket a küldetéseket.';

  @override
  String get achievementsSuggested => 'Megtekintésre javasolt tartalmak';

  @override
  String get achievementsNoSuggestions => 'Ehhez a jelvényhez nincs ajánlás.';

  @override
  String get achievementsProgressLabel => 'Haladás';

  @override
  String get achievementsLoadout => 'Felszerelés';

  @override
  String get achievementsLoadoutSubtitle =>
      'Elkölthető pontszám és a meglévő bónuszok';

  @override
  String get achievementsAppearance => 'Megjelenés';

  @override
  String get achievementsAppearanceSubtitle =>
      'A profilodon látható avatar és titulus';

  @override
  String get achievementsAvatars => 'Avatárok';

  @override
  String get achievementsTitles => 'Címek';

  @override
  String get achievementsEquipped => 'Használatban';

  @override
  String get achievementsOwned => 'Birtokodban';

  @override
  String achievementsEarnedAt(int score) {
    return 'Elérhető $score összpontszámnál';
  }

  @override
  String get achievementsAppearanceEmpty =>
      'Ezen a szerveren nincsenek elérhető avatarok vagy titulusok.';

  @override
  String get achievementsAppearanceFailed =>
      'Nem sikerült módosítani a profil megjelenését.';

  @override
  String get achievementsPowerUps => 'Erősítők';

  @override
  String get achievementsStats => 'Statisztikák';

  @override
  String get achievementsStatsSubtitle => 'A rekordjaid és a szerver állapota';

  @override
  String get achievementsStatsWatched => 'Megtekintett';

  @override
  String get achievementsStatsBests => 'Rekordok';

  @override
  String get achievementsStatsHabits => 'Szokások';

  @override
  String get achievementsStatsVariety => 'Változatosság';

  @override
  String get achievementsStatsServer => 'Ez a szerver';

  @override
  String get achievementsStatsClock => 'Nézési időpontok';

  @override
  String get achievementsStatItems => 'Megtekintett elemek';

  @override
  String get achievementsStatMovies => 'Megtekintett filmek';

  @override
  String get achievementsStatSeries => 'Befejezett sorozatok';

  @override
  String get achievementsStatHours => 'Nézéssel töltött órák';

  @override
  String get achievementsStatDays => 'Megtekintési napok';

  @override
  String get achievementsStatRewatches => 'Újranézések';

  @override
  String get achievementsStatBestWatchStreak => 'Legjobb megtekintési széria';

  @override
  String get achievementsStatBestLoginStreak => 'Legjobb bejelentkezési széria';

  @override
  String get achievementsStatMostEpisodes => 'Legtöbb epizód egy nap alatt';

  @override
  String get achievementsStatMostMovies => 'Legtöbb film egy nap alatt';

  @override
  String get achievementsStatLongestItem => 'Leghosszabb egyedi elem';

  @override
  String get achievementsStatBestCombo => 'Legjobb kombó';

  @override
  String get achievementsStatLateNight => 'Késő esti megtekintések';

  @override
  String get achievementsStatEarlyMorning => 'Kora reggeli alkalmak';

  @override
  String get achievementsStatWeekend => 'Hétvégi alkalmak';

  @override
  String get achievementsStatDaysSignedIn => 'Bejelentkezési napok';

  @override
  String get achievementsStatLibraries => 'Meglátogatott könyvtárak';

  @override
  String get achievementsStatGenres => 'Megtekintett műfajok';

  @override
  String get achievementsStatDecades => 'Megtekintett évtizedek';

  @override
  String get achievementsStatCountries => 'Megtekintett országok';

  @override
  String get achievementsStatLanguages => 'Megtekintett nyelvek';

  @override
  String get achievementsStatUsers => 'Felhasználók';

  @override
  String get achievementsStatBadgesUnlocked => 'Feloldott jelvények';

  @override
  String get achievementsStatScoreEarned => 'Szerzett pontszám';

  @override
  String get achievementsStatCommonBadge => 'Leggyakoribb jelvény';

  @override
  String get achievementsActivity => 'Tevékenység';

  @override
  String get achievementsActivitySubtitle => 'A szerver legutóbbi feloldásai';

  @override
  String achievementsActivityUnlocked(String user, String badge) {
    return '$user feloldotta: $badge';
  }

  @override
  String get achievementsShop => 'Bolt';

  @override
  String get achievementsShopSubtitle => 'Pontok elköltése további bónuszokra';

  @override
  String achievementsShopPack(String name, int count) {
    return '$name ×$count';
  }

  @override
  String get achievementsShopEmpty => 'Jelenleg nem kapható semmi.';

  @override
  String get achievementsBuyConfirm => 'Megvásárolod?';

  @override
  String get achievementsBuyConfirmBody =>
      'Közvetlenül a pontegyenlegedből vonódik le.';

  @override
  String get achievementsBuyFailed => 'Nem sikerült megvásárolni.';

  @override
  String get achievementsScoreBank => 'Pontegyenleg';

  @override
  String get achievementsBoost => 'XP-bónusz';

  @override
  String get achievementsBoostBody =>
      'Egy órára megduplázza a pontszámot. Újabb használata újraindítja az órát.';

  @override
  String get achievementsDoubleCredit => 'Dupla beszámítás';

  @override
  String get achievementsDoubleCreditBody =>
      'A következő befejezett tartalmad duplán számít bele a jelvényekbe.';

  @override
  String get achievementsStreakFreeze => 'Szériafagyasztás';

  @override
  String get achievementsStreakFreezeBody =>
      'Egy kihagyott napot fedez. Egyszerre csak egyet lehet tartalékolni.';

  @override
  String achievementsPowerUpHeld(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count db',
      one: '1 db',
      zero: 'Egy sincs',
    );
    return '$_temp0';
  }

  @override
  String get achievementsPowerUpActive => 'Most aktív';

  @override
  String get achievementsUsePowerUp => 'Felhasználod ezt a bónuszt?';

  @override
  String get achievementsUsePowerUpBody =>
      'Amint megerősíted, azonnal felhasználódik.';

  @override
  String get achievementsPowerUpFailed =>
      'Nem sikerült felhasználni ezt az erősítőt.';

  @override
  String get achievementsHours => 'Órák';

  @override
  String get achievementsStreak => 'Széria';

  @override
  String get achievementsPeriodWeek => 'Hét';

  @override
  String get achievementsPeriodMonth => 'Hónap';

  @override
  String get achievementsPeriodYear => 'Év';

  @override
  String achievementsDaysWatched(int count) {
    return '$count megtekintési nap';
  }

  @override
  String achievementsBadgesEarned(int count) {
    return '$count megszerzett jelvény';
  }

  @override
  String get achievementsTopDirectors => 'Legnézettebb rendezők';

  @override
  String get achievementsTopActors => 'Legnézettebb színészek';

  @override
  String get achievementsLoadFailed =>
      'Nem sikerült betölteni az eredményeidet.';

  @override
  String get friends => 'Barátok';

  @override
  String get friendsSubtitle =>
      'Nézd meg, ki elérhető, és csevegj a szerver többi tagjával';

  @override
  String get friendsShowButton => 'Barátok gomb megjelenítése';

  @override
  String get friendsShowButtonSubtitle =>
      'Barátok és csevegés az Achievement Badges bővítményből';

  @override
  String get friendsMessages => 'Üzenetek';

  @override
  String friendsUnreadCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count olvasatlan üzenet',
      one: '1 olvasatlan üzenet',
      zero: 'Nincs olvasatlan üzenet',
    );
    return '$_temp0';
  }

  @override
  String get friendsRequests => 'Barátkérelmek';

  @override
  String friendsRequestCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vár rád',
      one: '1 vár rád',
      zero: 'Nincs várakozó',
    );
    return '$_temp0';
  }

  @override
  String get friendsAdd => 'Barátok hozzáadása';

  @override
  String get friendsAddSubtitle => 'Felhasználók keresése ezen a szerveren';

  @override
  String get friendsPrivacy => 'Adatvédelem';

  @override
  String get friendsPrivacySubtitle => 'Mit láthatnak a barátaid';

  @override
  String get friendsOnline => 'Online';

  @override
  String get friendsOffline => 'Offline';

  @override
  String get friendsNone =>
      'Még nincsenek barátaid. Adj hozzá embereket erről a szerverről, hogy itt lásd őket.';

  @override
  String friendsWatching(String title) {
    return 'Épp ezt nézi: $title';
  }

  @override
  String friendsLastWatched(String title) {
    return 'Legutóbb megtekintve: $title';
  }

  @override
  String friendsLastSeen(String time) {
    return 'Utoljára elérhető: $time';
  }

  @override
  String get friendsLoadFailed =>
      'Nem sikerült betölteni. Ellenőrizd a kapcsolatot, és próbáld újra.';

  @override
  String get friendsActionFailed =>
      'Ez nem sikerült. Próbáld újra egy pillanat múlva.';

  @override
  String get friendsIncoming => 'Rád vár';

  @override
  String get friendsOutgoing => 'Elküldött kéréseid';

  @override
  String get friendsNoRequests => 'Nincsenek barátfelkérések.';

  @override
  String get friendsAccept => 'Elfogadás';

  @override
  String get friendsDecline => 'Elutasítás';

  @override
  String get friendsCancelRequest => 'Kérés visszavonása';

  @override
  String friendsRequestFrom(String name) {
    return '$name szeretne a barátod lenni';
  }

  @override
  String friendsCancelRequestBody(String name) {
    return 'Visszavonod a következő felhasználónak küldött kérést: $name?';
  }

  @override
  String get friendsSearchHint => 'Személyek keresése';

  @override
  String get friendsNoMatches => 'Nincs találat erre a névre.';

  @override
  String friendsRequestSent(String name) {
    return 'Kérés elküldve: $name';
  }

  @override
  String get friendsSendRequest => 'Hozzáadás barátként';

  @override
  String get friendsSendMessage => 'Üzenet küldése';

  @override
  String friendsOpenItem(String title) {
    return 'Megnyitás: $title';
  }

  @override
  String get friendsRemove => 'Barát eltávolítása';

  @override
  String friendsRemoveBody(String name) {
    return 'Eltávolítod a barátaid közül: $name? Később újra hozzáadhatod.';
  }

  @override
  String get friendsBlock => 'Letiltás';

  @override
  String get friendsUnblock => 'Tiltás feloldása';

  @override
  String friendsBlockBody(String name) {
    return 'Letiltod ezt a felhasználót: $name? Egyikőtök sem küldhet közvetlen üzenetet a másiknak. A közös csoportos beszélgetések nyitva maradnak.';
  }

  @override
  String friendsUnblockBody(String name) {
    return 'Feloldod $name tiltását?';
  }

  @override
  String get friendsBlocked => 'Letiltott felhasználók';

  @override
  String friendsProfileHidden(String name) {
    return '$name profilja privát.';
  }

  @override
  String get friendsAppearOffline => 'Offline megjelenés';

  @override
  String get friendsAppearOfflineSubtitle =>
      'A barátaid mindig offline-nak látnak';

  @override
  String get friendsHideNowPlaying => 'Éppen nézett tartalom elrejtése';

  @override
  String get friendsHideNowPlayingSubtitle =>
      'A barátaid továbbra is online látnak, de nem látják, mit játszol le';

  @override
  String get friendsHideLastWatched =>
      'Utoljára megtekintett tartalom elrejtése';

  @override
  String get friendsHideLastWatchedSubtitle =>
      'Amíg offline vagy, a barátaid nem látják, mit néztél meg utoljára';

  @override
  String get friendsMessageNotifications => 'Üzenetértesítések';

  @override
  String get friendsMessageNotificationsSubtitle =>
      'Banner megjelenítése, ha egy barátod üzenetet küld';

  @override
  String get friendsMuteDuringPlayback => 'Némítás lejátszás közben';

  @override
  String get friendsMuteDuringPlaybackSubtitle =>
      'Ne jelenjenek meg üzenetértesítések videó lejátszása vagy játék közben';

  @override
  String get friendsSaveFailed => 'Nem sikerült menteni a beállításokat.';

  @override
  String get chatNew => 'Új üzenet';

  @override
  String get chatNewSubtitle => 'Csevegés indítása egy baráttal';

  @override
  String get chatNewGroup => 'Új csoport';

  @override
  String get chatNewGroupSubtitle => 'Csevegj egyszerre több barátoddal';

  @override
  String get chatNone => 'Még nincsenek üzenetek.';

  @override
  String get chatYou => 'Te';

  @override
  String chatYouSaid(String text) {
    return 'Te: $text';
  }

  @override
  String get chatPhoto => 'Fotó';

  @override
  String get chatEmoji => 'Emoji';

  @override
  String get chatEmojiSearch => 'Emoji keresése';

  @override
  String get chatNoRecentEmoji => 'Nincsenek legutóbbi emojik';

  @override
  String get chatViewPhoto => 'Fotó megtekintése';

  @override
  String get chatHint => 'Írj üzenetet';

  @override
  String get chatAttach => 'Fotó küldése';

  @override
  String get chatEdited => 'szerkesztve';

  @override
  String get chatSeen => 'Látva';

  @override
  String get chatSent => 'Elküldve';

  @override
  String get chatEditing => 'Üzenet szerkesztése';

  @override
  String get chatMessageOptions => 'Üzenet műveletei';

  @override
  String get chatDeleteBody => 'Törlöd ezt az üzenetet mindenkinél?';

  @override
  String get chatClear => 'Beszélgetés kiürítése';

  @override
  String get chatClearBody =>
      'Törlöd a beszélgetés összes üzenetét minden résztvevőnél?';

  @override
  String get chatGroupInfo => 'Csoport adatai';

  @override
  String get chatGroupName => 'Csoport neve...';

  @override
  String chatMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tag',
      one: '1 tag',
    );
    return '$_temp0';
  }

  @override
  String get chatOwner => 'Tulajdonos';

  @override
  String get chatAdmin => 'Adminisztrátor';

  @override
  String get chatMakeAdmin => 'Kinevezés adminná';

  @override
  String get chatRemoveAdmin => 'Adminisztrátori jog elvétele';

  @override
  String get chatRemoveMember => 'Eltávolítás a csoportból';

  @override
  String get chatAddMember => 'Résztvevők hozzáadása';

  @override
  String get chatNobodyToAdd => 'Nincs kit hozzáadni.';

  @override
  String get chatLeave => 'Csoport elhagyása';

  @override
  String get chatLeaveBody =>
      'Kilépsz ebből a csoportból? Az újbóli csatlakozáshoz valakinek vissza kell majd vennie.';

  @override
  String get chatCreate => 'Csoport létrehozása';

  @override
  String get chatPickMembers => 'Válassz legalább két barátot';

  @override
  String chatNewMessageFrom(String name) {
    return 'Új üzenet: $name';
  }

  @override
  String get chatImageTooLarge => 'A kép mérete meghaladja a 8 MB-ot.';

  @override
  String get chatImageUnsupported =>
      'Csak PNG, JPEG, GIF és WebP formátumú képek küldhetők.';

  @override
  String get embeddedBrowserNotAvailable =>
      'A beágyazott böngésző nem érhető el ezen a platformon.';

  @override
  String get adminRestartServerConfirmation =>
      'Biztosan újra akarod indítani a szervert?';

  @override
  String get adminShutdownServerConfirmation =>
      'Biztosan le akarod állítani a szervert? Manuálisan kell majd újraindítanod.';

  @override
  String get internal => 'Belső';

  @override
  String get idle => 'Tétlen';

  @override
  String get os => 'OS';

  @override
  String get adminNoUsersFound => 'Nem találhatók felhasználók';

  @override
  String get adminNoUsersMatchSearch =>
      'Nincs a keresésednek megfelelő felhasználó';

  @override
  String get adminNoDevicesFound => 'Nem találhatók eszközök';

  @override
  String get adminNoDevicesMatchCurrentFilters =>
      'Nincs a jelenlegi szűrőknek megfelelő eszköz';

  @override
  String get remoteAccess => 'Távoli hozzáférés';

  @override
  String get localOnly => 'Csak helyi';

  @override
  String get adminMediaAnalyticsLoadFailed =>
      'Nem sikerült betölteni a médiaelemzéseket';

  @override
  String get analyticsCombinedAcrossLibraries =>
      'Kombinált elemzések az összes médiakönyvtárra vonatkozóan.';

  @override
  String get analyticsTopArtists => 'Legnépszerűbb előadók';

  @override
  String get analyticsTopAuthors => 'Legnépszerűbb szerzők';

  @override
  String get analyticsTopContributors => 'Legaktívabb közreműködők';

  @override
  String analyticsLibrariesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count könyvtár',
      one: '1 könyvtár',
    );
    return '$_temp0';
  }

  @override
  String get analyticsNoIndexedMediaTotals =>
      'Ehhez a kiválasztáshoz még nem érhetők el indexelt médiaösszesítések.';

  @override
  String get analyticsLibraryDetails => 'Könyvtár részletei';

  @override
  String get analyticsLibraryBreakdown => 'Könyvtár részletezése';

  @override
  String get analyticsNoLibrariesAvailable => 'Nem érhetők el könyvtárak.';

  @override
  String get analyticsLibraryShare => 'Elemek megoszlása könyvtáranként';

  @override
  String get analyticsTopRating => 'Leggyakoribb értékelés';

  @override
  String get analyticsTypicalRuntime => 'Jellemző játékidő';

  @override
  String analyticsShareOfItems(String percent) {
    return 'Az elemek $percent%-a';
  }

  @override
  String get adminServerAdministrationTitle => 'Szerveradminisztráció';

  @override
  String get adminServerPathData => 'Adat';

  @override
  String get adminServerPathImageCache => 'Képgyorsítótár';

  @override
  String get adminServerPathCache => 'Gyorsítótár';

  @override
  String get adminServerPathLogs => 'Naplók';

  @override
  String get adminServerPathMetadata => 'Metaadatok';

  @override
  String get adminServerPathTranscode => 'Átkódolás';

  @override
  String get adminServerPathWeb => 'Web';

  @override
  String get adminNoServerPathsReturned =>
      'Ez a szerver nem adott vissza szerverútvonalakat.';

  @override
  String adminPercentUsed(int percent) {
    return '$percent% használatban';
  }

  @override
  String get userActivity => 'Felhasználói tevékenység';

  @override
  String get systemEvents => 'Rendszeresemények';

  @override
  String get needsAttention => 'Figyelmet igényel';

  @override
  String get homeVideos => 'Saját videók';

  @override
  String get mixedContent => 'Vegyes tartalom';

  @override
  String get homeVideosAndPhotos => 'Saját videók és fotók';

  @override
  String get mixedMoviesAndShows => 'Vegyes filmek és sorozatok';

  @override
  String get dolbyVision => 'Dolby Vision';

  @override
  String get noRecordingsFound => 'Nem találhatók felvételek';

  @override
  String noImagePagesFoundInArchive(String extension) {
    return 'Nem találhatók képoldalak a(z) .$extension archívumban.';
  }

  @override
  String embeddedRendererFailed(int code, String description) {
    return 'A beágyazott renderelő meghibásodott ($code): $description';
  }

  @override
  String epubRendererFailed(int code, String description) {
    return 'Az EPUB renderelő meghibásodott ($code): $description';
  }

  @override
  String missingLocalFileForReader(String uri) {
    return 'Hiányzó helyi fájl az olvasóhoz: $uri';
  }

  @override
  String httpStatusWhileOpeningBookData(int status, String uri) {
    return 'HTTP $status a könyvadatok megnyitásakor innen: $uri';
  }

  @override
  String get noReadableBookEndpointAvailable =>
      'Nincs elérhető olvasható könyv-végpont';

  @override
  String unsupportedComicArchiveFormat(String extension) {
    return 'Nem támogatott képregény-archívum formátum: .$extension';
  }

  @override
  String get cbrExtractionPluginUnavailable =>
      'A CBR-kicsomagoló beépülő modul nem érhető el ezen a platformon.';

  @override
  String get failedToExtractCbrArchive =>
      'Nem sikerült kicsomagolni a .cbr archívumot.';

  @override
  String get cb7ExtractionUnavailable =>
      'A CB7-kicsomagolás nem érhető el ezen a platformon.';

  @override
  String get cb7ExtractionPluginUnavailable =>
      'A CB7-kicsomagoló beépülő modul nem érhető el ezen a platformon.';

  @override
  String get autoHdrSwitching => 'Automatikus HDR-váltás';

  @override
  String get autoHdrSwitchingDescription =>
      'Automatikusan engedélyezd a HDR-t HDR-videó lejátszásakor, és állítsd vissza a megjelenítési módot kilépéskor.';

  @override
  String get whenFullscreen => 'Teljes képernyőn';

  @override
  String get changeArtwork => 'Borítókép módosítása';

  @override
  String get missing => 'Hiányzik';

  @override
  String get clearAllArtworkButton => 'Törlöd az összes borítóképet?';

  @override
  String get clearAllArtworkWarning =>
      'Biztosan törölni szeretnéd az összes letöltött borítóképet?';

  @override
  String get confirmClear => 'Törlés megerősítése';

  @override
  String confirmClearMessage(String itemType) {
    return 'Biztosan törölni szeretnéd ezt a(z) $itemType elemet?';
  }

  @override
  String get uploadButton => 'Feltöltés?';

  @override
  String get resolutionLabel => 'Felbontás: ';

  @override
  String get onlyShowInterfaceLanguage =>
      'Borítóképek megjelenítése csak a felület nyelvén';

  @override
  String get confirmClearAll => 'Összes törlésének megerősítése';

  @override
  String get imageUploadSuccess => 'Kép sikeresen feltöltve!';

  @override
  String imageUploadFailed(String error) {
    return 'Nem sikerült a kép feltöltése: $error';
  }

  @override
  String imageDownloadFailed(String error) {
    return 'Nem sikerült a kép beállítása: $error';
  }

  @override
  String imageDeleteFailed(String error) {
    return 'Nem sikerült a kép törlése: $error';
  }

  @override
  String clearAllArtworkFailed(String error) {
    return 'Nem sikerült az összes borítókép törlése: $error';
  }

  @override
  String get yes => 'Igen';

  @override
  String get posterCategory => 'Plakát';

  @override
  String get backdropsCategory => 'Háttérképek';

  @override
  String get bannerCategory => 'Bannerkép';

  @override
  String get logoCategory => 'Logó';

  @override
  String get thumbnailCategory => 'Bélyegkép';

  @override
  String get artCategory => 'Illusztráció';

  @override
  String get discArtCategory => 'Lemezkép';

  @override
  String get screenshotCategory => 'Képernyőkép';

  @override
  String get boxCoverCategory => 'Dobozborító';

  @override
  String get boxRearCoverCategory => 'Hátoldali dobozborító';

  @override
  String get menuArtCategory => 'Menüháttér';

  @override
  String get confirmItemPoster => 'plakát';

  @override
  String get confirmItemBackdrop => 'háttérkép';

  @override
  String get confirmItemBanner => 'bannerkép';

  @override
  String get confirmItemLogo => 'logó';

  @override
  String get confirmItemThumbnail => 'bélyegkép';

  @override
  String get confirmItemArt => 'illusztráció';

  @override
  String get confirmItemDiscArt => 'lemezkép';

  @override
  String get confirmItemScreenshot => 'képernyőkép';

  @override
  String get confirmItemBoxCover => 'dobozborító';

  @override
  String get confirmItemBoxRearCover => 'hátoldali dobozborító';

  @override
  String get confirmItemMenuArt => 'menüháttér';

  @override
  String get resolutionAll => 'Összes';

  @override
  String get resolutionHigh => 'Magas (1080p+)';

  @override
  String get resolutionMedium => 'Közepes (720p)';

  @override
  String get resolutionLow => 'Alacsony (<720p)';

  @override
  String get sources => 'Források';

  @override
  String get audiobookChapters => 'Fejezetek';

  @override
  String get audiobookBookmarks => 'Könyvjelzők';

  @override
  String get audiobookNotes => 'Jegyzetek';

  @override
  String get audiobookQueue => 'Sor';

  @override
  String get audiobookTimeline => 'Idővonal';

  @override
  String get audiobookTimelineEmpty => 'Az idővonal üres';

  @override
  String get audiobookFocusedTimeline => 'Fókuszált idővonal';

  @override
  String get audiobookFullTimeline => 'Teljes idővonal';

  @override
  String get audiobookExportBookmarks => 'Könyvjelzők exportálása';

  @override
  String get audiobookExportNotes => 'Jegyzetek exportálása';

  @override
  String get audiobookExportAll => 'Összes exportálása';

  @override
  String audiobookExportSuccess(String path) {
    return 'Sikeresen exportálva ide: $path';
  }

  @override
  String audiobookExportFailed(String error) {
    return 'Az exportálás sikertelen: $error';
  }

  @override
  String get audiobookLyrics => 'Dalszöveg';

  @override
  String get audiobookAddBookmark => 'Könyvjelző hozzáadása';

  @override
  String get audiobookAddNote => 'Jegyzet hozzáadása';

  @override
  String get audiobookEditNote => 'Jegyzet szerkesztése';

  @override
  String get audiobookNoteHint => 'Írj jegyzetet ehhez a pillanathoz';

  @override
  String get audiobookSleepTimer => 'Elalváskapcsoló';

  @override
  String get audiobookSleepOff => 'Ki';

  @override
  String get audiobookSleepEndOfChapter => 'Fejezet vége';

  @override
  String get audiobookSleepCustom => 'Egyéni';

  @override
  String audiobookSleepRemaining(String remaining) {
    return '$remaining van hátra';
  }

  @override
  String audiobookSleepMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count perc',
      one: '1 perc',
    );
    return '$_temp0';
  }

  @override
  String get audiobookPlaybackSpeed => 'Lejátszási sebesség';

  @override
  String get audiobookRemainingTime => 'Hátralévő';

  @override
  String get audiobookElapsedTime => 'Eltelt';

  @override
  String audiobookSkipBackSeconds(int seconds) {
    return 'Vissza $seconds mp';
  }

  @override
  String audiobookSkipForwardSeconds(int seconds) {
    return 'Előre $seconds mp';
  }

  @override
  String get audiobookPreviousChapter => 'Előző fejezet';

  @override
  String get audiobookNextChapter => 'Következő fejezet';

  @override
  String audiobookChapterIndicator(int current, int total) {
    return '$current / $total. fejezet';
  }

  @override
  String get audiobookNoChapters => 'Nincsenek fejezetek';

  @override
  String get audiobookNoBookmarks => 'Még nincsenek könyvjelzők';

  @override
  String get audiobookNoNotes => 'Még nincsenek jegyzetek';

  @override
  String audiobookBookmarkAdded(String position) {
    return 'Könyvjelző hozzáadva itt: $position';
  }

  @override
  String get audiobookSpeedReset => 'Visszaállítás 1.0x-re';

  @override
  String audiobookSpeedCustomLabel(String value) {
    return '${value}x';
  }

  @override
  String get audiobookSave => 'Mentés';

  @override
  String get audiobookCancel => 'Mégse';

  @override
  String get audiobookDelete => 'Törlés';

  @override
  String get subtitlePreferencesDescription =>
      'Módosítsd a feliratmódokat, az alapértelmezett nyelveket, a megjelenést és a renderelési opciókat.';

  @override
  String get subtitleRendering => 'Feliratrenderelés';

  @override
  String get displayOptions => 'Megjelenítési beállítások';

  @override
  String get releaseDateAscending => 'Megjelenési dátum (növekvő)';

  @override
  String get releaseDateDescending => 'Megjelenési dátum (csökkenő)';

  @override
  String get groupContributions => 'Közreműködések csoportosítása';

  @override
  String get groupMultipleRoles => 'Több szerepkör csoportosítása';

  @override
  String get libraryWriteAccessWarningTitle =>
      'Figyelmeztetés a könyvtár írási jogosultságára';

  @override
  String get libraryWriteAccessHowToFix => 'Hogyan javíthatod ezt:';

  @override
  String get libraryWriteAccessFixSteps =>
      '1. Adj írási jogosultságot a Jellyfin szolgáltatásfelhasználónak (pl. jellyfin vagy Docker PUID/PGID) a szerveren lévő médiakönyvtár-mappáidhoz.\n\n2. Vagy lépj a Jellyfin irányítópult -> Könyvtárak lapra, szerkeszd ezt a könyvtárat, és tiltsd le a „Borítóképek mentése a médiamappákba” opciót, hogy a borítóképek a Jellyfin belső adatbázisába kerüljenek.';

  @override
  String get dismiss => 'Elvetés';

  @override
  String libraryWriteAccessProactiveBody(
    String libraryName,
    String failedPath,
  ) {
    return 'A(z) „$libraryName” könyvtárad úgy van konfigurálva, hogy a borítóképeket közvetlenül a médiamappákba mentse (a „Borítóképek mentése a médiamappákba” opció engedélyezve van). A Jellyfin azonban tesztelte az írási hozzáférést, és nincs jogosultsága fájlokat írni ebbe a mappába:\n\n$failedPath';
  }

  @override
  String get libraryWriteAccessReactiveBody =>
      'Úgy tűnik, a Jellyfinnek nem sikerült frissítenie a borítóképeket. A könyvtárad úgy van konfigurálva, hogy a borítóképeket közvetlenül a médiamappákba mentse (a „Borítóképek mentése a médiamappákba” opció engedélyezve van). Ez a hiba általában akkor fordul elő, ha a Jellyfin szerverfolyamatnak nincs jogosultsága fájlokat írni a médiamappáidba.';

  @override
  String get replay => 'Újrajátszás';

  @override
  String get fileInformation => 'Fájlinformációk';

  @override
  String fileSizeFormat(Object size, Object format) {
    return 'Méret: $size  •  Formátum: $format';
  }

  @override
  String dateCreatedFormat(Object date) {
    return 'Hozzáadás dátuma: $date';
  }

  @override
  String showAllAudioTracks(int count) {
    return 'Összes ($count) hangsáv megjelenítése';
  }

  @override
  String showAllSubtitleTracks(int count) {
    return 'Összes ($count) feliratsáv megjelenítése';
  }

  @override
  String get checkingDirectPlay =>
      'Közvetlen lejátszási képesség ellenőrzése...';

  @override
  String get directPlayCapabilityLabel => 'Közvetlen lejátszási képesség: ';

  @override
  String get forced => 'Kényszerített';

  @override
  String get transcodeContainerNotSupported =>
      'A lejátszó nem támogatja a konténerformátumot.';

  @override
  String get transcodeVideoCodecNotSupported => 'A videókodek nem támogatott.';

  @override
  String get transcodeAudioCodecNotSupported => 'A hangkodek nem támogatott.';

  @override
  String get transcodeSubtitleCodecNotSupported =>
      'A feliratformátum nem támogatott (beégetést igényel).';

  @override
  String get transcodeAudioProfileNotSupported =>
      'A hangprofil nem támogatott.';

  @override
  String get transcodeVideoProfileNotSupported =>
      'A videoprofil nem támogatott.';

  @override
  String get transcodeVideoLevelNotSupported => 'A videószint nem támogatott.';

  @override
  String get transcodeVideoResolutionNotSupported =>
      'Ez az eszköz nem támogatja a videófelbontást.';

  @override
  String get transcodeVideoBitDepthNotSupported =>
      'A videó színmélysége nem támogatott.';

  @override
  String get transcodeVideoFramerateNotSupported =>
      'A videó képkockasebessége nem támogatott.';

  @override
  String get transcodeContainerBitrateExceedsLimit =>
      'A fájl bitsebessége meghaladja a lejátszó adatfolyam-korlátját.';

  @override
  String get transcodeVideoBitrateExceedsLimit =>
      'A videó bitsebessége meghaladja az adatfolyam-korlátot.';

  @override
  String get transcodeAudioBitrateExceedsLimit =>
      'A hang bitsebessége meghaladja az adatfolyam-korlátot.';

  @override
  String get transcodeAudioChannelsNotSupported =>
      'A hangcsatornák száma nem támogatott.';

  @override
  String transcodeAudioCodecWithCodec(String codec) {
    return 'A hangkodek ($codec) közvetlenül nem támogatott.';
  }

  @override
  String transcodeAudioCodecHintPassthrough(String codec) {
    return 'Tipp: Ha az erősítőd vagy a hangprojektorod támogatja a következő formátumot: $codec, engedélyezd a hangátengedést a Hang beállításokban.';
  }

  @override
  String transcodeAudioChannelsExceeded(int channels) {
    return 'A hangcsatornák száma (${channels}ch) meghaladja a lejátszó korlátját.';
  }

  @override
  String get transcodeAudioChannelsHint =>
      'Tipp: Módosítsd a „Max. hangcsatornák” beállítást vagy a többcsatornás lekeverést a Hang beállításokban.';

  @override
  String get transcodeSubtitleBurnInAssDisabled =>
      'Az ASS/SSA feliratokhoz átkódolás szükséges, mert a közvetlen lejátszás ki van kapcsolva.';

  @override
  String get transcodeSubtitleBurnInAssHint =>
      'Tipp: Engedélyezd az „ASS/SSA közvetlen lejátszás” beállítást a Lejátszás beállításokban, hogy átkódolás nélkül induljon a lejátszás.';

  @override
  String get transcodeSubtitleBurnInPgsDisabled =>
      'A PGS-feliratok átkódolást igényelnek, mert a közvetlen lejátszás ki van kapcsolva.';

  @override
  String get transcodeSubtitleBurnInPgsHint =>
      'Tipp: Engedélyezd a „PGS közvetlen lejátszás” beállítást a Lejátszás beállításokban, hogy átkódolás nélkül induljon a lejátszás.';

  @override
  String transcodeSubtitleNotSupportedWithCodec(String codec) {
    return 'A feliratformátum ($codec) közvetlenül nem támogatott, ezért be kell égetni.';
  }

  @override
  String transcodeBitrateExceededWithValues(
    String fileBitrate,
    String maxBitrate,
  ) {
    return 'A fájl bitrátája ($fileBitrate) meghaladja a beállított streamelési korlátot ($maxBitrate).';
  }

  @override
  String transcodeServerBitrateExceededWithValues(
    String fileBitrate,
    String maxBitrate,
  ) {
    return 'A fájl bitrátája ($fileBitrate) meghaladja a szerveren beállított streamelési korlátot ($maxBitrate).';
  }

  @override
  String get transcodeBitrateHint =>
      'Tipp: Növeld a „Max. streamelési bitráta” értéket a Lejátszás beállításokban a közvetlen streamelés engedélyezéséhez.';

  @override
  String get transcodeResolutionHint =>
      'Tipp: Növeld a „Maximális felbontás” értéket a Lejátszás beállításokban a közvetlen streamelés engedélyezéséhez.';

  @override
  String get transcodeVideoRangeNotSupported =>
      'Ez a kijelző nem támogatja a videó dinamikatartományát (pl. Dolby Vision / HDR).';

  @override
  String get transcodeDolbyVisionProfile7ElDisabled =>
      'A Dolby Vision Profile 7 bővítőrétegének közvetlen lejátszása le van tiltva.';

  @override
  String get transcodeDolbyVisionProfile7ElHint =>
      'Tipp: Engedélyezd a „Dolby Vision Profile 7 közvetlen lejátszás” beállítást a Lejátszás beállításokban, ha a kijelződ támogatja.';

  @override
  String get transcodeDolbyVisionFallbackPreferenceTranscode =>
      'A felhasználói beállítások alapján az átkódolás az elsődleges Dolby Vision-tartalékmód.';

  @override
  String get transcodeDolbyVisionFallbackHint =>
      'Tipp: Az átkódolás elkerüléséhez állítsd a „Dolby Vision-tartalékmód” beállítást „Lejátszás HDR10-ként” értékre a Lejátszás beállításokban.';

  @override
  String get transcodeDisplayReportsNoHdr =>
      'A csatlakoztatott kijelző nem jelez HDR- vagy Dolby Vision-támogatást.';

  @override
  String get transcodeDisplayLacksHdr10ForFallback =>
      'A csatlakoztatott kijelző nem rendelkezik a Dolby Vision-tartalékmódhoz szükséges HDR10-támogatással.';

  @override
  String get transcodeAudioSampleRateNotSupported =>
      'A hang mintavételi frekvenciája nem támogatott.';

  @override
  String get transcodeAudioBitDepthNotSupported =>
      'A hang bitmélysége nem támogatott.';

  @override
  String get transcodeRefFramesNotSupported =>
      'A videó referencia-képkockáinak száma meghaladja a lejátszó korlátait.';

  @override
  String get transcodeAnamorphicVideoNotSupported =>
      'Az anamorfikus videó nem támogatott.';

  @override
  String get transcodeInterlacedVideoNotSupported =>
      'A váltott soros videó nem támogatott.';

  @override
  String get transcodeSecondaryAudioNotSupported =>
      'A másodlagos hangsávhoz átkódolás szükséges.';

  @override
  String get transcodeDirectPlayError =>
      'A közvetlen lejátszás nem támogatott ehhez a médiaformátumhoz.';

  @override
  String get sortServerOrder => 'Szerver szerinti sorrend';

  @override
  String get sortAlphabetical => 'Betűrendben';

  @override
  String get sortReleaseAscending => 'Megjelenés sorrendje (növekvő)';

  @override
  String get sortReleaseDescending => 'Megjelenés sorrendje (csökkenő)';

  @override
  String get sortCustomDragDrop => 'Egyéni (fogd és vidd)';

  @override
  String sortCurrent(String option) {
    return 'Rendezés: $option';
  }

  @override
  String get playlistSortOptions => 'Lejátszási lista rendezési opciói';

  @override
  String playlistSortPill(String sort) {
    return 'Rendezés: $sort';
  }

  @override
  String playlistFilterPill(String filter) {
    return 'Szűrés: $filter';
  }

  @override
  String get resetSort => 'Rendezés visszaállítása';

  @override
  String rewatchSeasonEpisode(int season, int episode) {
    return 'S$season:E$episode újranézése';
  }

  @override
  String get rewatchPlaylist => 'Lejátszási lista újranézése';

  @override
  String get noSubtitlesFound => 'Nem találhatók feliratok.';

  @override
  String get adminControls => 'Adminisztrátori vezérlők';

  @override
  String get impellerRendering => 'Megjelenítő motor (Impeller)';

  @override
  String get impellerRenderingSubtitle =>
      'Az Impeller a Flutter modern GPU-megjelenítője a simább animációkért és a kevesebb akadozásért. Néhány TV-boxon és régebbi GPU-n képhibákat vagy fekete videót okozhat; ha ezeket tapasztalod, kapcsold ki. Az Automatikus a legmegfelelőbb alapértelmezést választja ki az eszközödhöz. Indítsd újra a Moonfint a beállítások érvényesítéséhez.';

  @override
  String get impellerAuto => 'Automatikus';

  @override
  String get impellerOn => 'Be';

  @override
  String get impellerOff => 'Ki';

  @override
  String get impellerRestartTitle => 'Újraindítás szükséges';

  @override
  String get impellerRestartMessage =>
      'A Moonfinnek újra kell indulnia a megjelenítő motor megváltoztatásához. Zárd be most az alkalmazást, majd nyisd meg újra a beállítások érvényesítéséhez.';

  @override
  String get impellerCloseNow => 'Alkalmazás bezárása most';

  @override
  String get adminRefreshLibrary => 'Könyvtár frissítése';

  @override
  String get adminRefreshAllLibraries => 'Összes könyvtár frissítése';

  @override
  String get adminRepoSortDateOldest => 'Hozzáadás dátuma (legrégebbi elöl)';

  @override
  String get adminRepoSortDateNewest => 'Hozzáadás dátuma (legújabb elöl)';

  @override
  String get adminRepoSortNameAsc => 'Betűrendben (A-tól Z-ig)';

  @override
  String get adminRepoSortNameDesc => 'Betűrendben (Z-től A-ig)';

  @override
  String adminAnalyticsLoadingProgress(int percentage) {
    return 'Szerveranalitika betöltése... $percentage%';
  }

  @override
  String get adminLibChapterImageResolutionMatchSource => 'Forrással megegyező';

  @override
  String get imdbTop250Movies => 'IMDb Top 250 film';

  @override
  String get imdbTop250TvShows => 'IMDb Top 250 sorozat';

  @override
  String get imdbMostPopularMovies => 'IMDb legnépszerűbb filmek';

  @override
  String get imdbMostPopularTvShows => 'IMDb legnépszerűbb sorozatok';

  @override
  String get imdbLowestRatedMovies => 'IMDb legalacsonyabb értékelésű filmek';

  @override
  String get imdbTopEnglishMovies =>
      'IMDb legjobb értékelésű angol nyelvű filmek';

  @override
  String get addToWatchlist => 'Hozzáadás a megtekintési listához';

  @override
  String get removeFromWatchlist => 'Eltávolítás a megtekintési listáról';

  @override
  String get watchlistUpdateFailed =>
      'Nem sikerült frissíteni a megtekintési listát';

  @override
  String get adminSearchParameters => 'Keresési paraméterek';

  @override
  String get adminCurrentMetadata => 'Jelenlegi metaadatok';

  @override
  String get adminLabelYear => 'Év';

  @override
  String get adminReplaceImages => 'Meglévő képek cseréje';

  @override
  String get adminBackToSearch => 'Vissza a keresési feltételekhez';

  @override
  String get grouping => 'Csoportosítás';

  @override
  String get groupByType => 'Csoportosítás típus szerint';

  @override
  String get playlistTypes => 'Lejátszási listák típusai';

  @override
  String get playlistTypeVideo => 'Videó';

  @override
  String get playlistTypeMusicVideo => 'Videoklip';

  @override
  String get playlistTypeAudio => 'Hang (zene)';

  @override
  String get playlistTypeAudiobook => 'Hangoskönyv';

  @override
  String get playlistTypeBook => 'Könyv';

  @override
  String get playlistTypePhoto => 'Fotó';

  @override
  String get playlistTypeMixed => 'Vegyes';

  @override
  String get videoPlaylistsSection => 'Videós lejátszási listák';

  @override
  String get musicVideoPlaylistsSection => 'Videoklip-lejátszási listák';

  @override
  String get audioPlaylistsSection => 'Audió lejátszási listák';

  @override
  String get audiobookPlaylistsSection => 'Hangoskönyv-lejátszási listák';

  @override
  String get bookPlaylistsSection => 'Könyv-lejátszási listák';

  @override
  String get photoPlaylistsSection => 'Fotó-lejátszási listák';

  @override
  String get mixedPlaylistsSection => 'Vegyes lejátszási listák';

  @override
  String get currentTime => 'Pontos idő';

  @override
  String get playbackTimeDisplay => 'Idő a folyamatjelzőn';

  @override
  String get settingsPlaybackTimeDisplayDescription =>
      'Válaszd ki, mely időadatok jelenjenek meg a lejátszási csúszka körül';

  @override
  String get playbackTimeTotal => 'Teljes hossz';

  @override
  String get playbackTimeRemaining => 'Hátralévő idő';

  @override
  String get playbackTimeEndsAt => 'Vége';

  @override
  String get playbackTimeElapsed => 'Eltelt idő';

  @override
  String get playbackTimeVideoSection => 'Videolejátszó';

  @override
  String get playbackTimeMusicSection => 'Zenelejátszó';

  @override
  String get playbackTimeSlotDescription =>
      'Válaszd ki, mi jelenjen meg itt, vagy rejtsd el.';

  @override
  String get playbackTimeAboveBarLeft => 'A csúszka felett, balra';

  @override
  String get playbackTimeAboveBarCenter => 'A csúszka felett, középen';

  @override
  String get playbackTimeAboveBarRight => 'A csúszka felett, jobbra';

  @override
  String get playbackTimeBelowBarLeft => 'A csúszka alatt, balra';

  @override
  String get playbackTimeBelowBarCenter => 'A csúszka alatt, középen';

  @override
  String get playbackTimeBelowBarRight => 'A csúszka alatt, jobbra';

  @override
  String get settingsMusicPlaybackTimeDescription =>
      'A zenei csúszka jobb oldalán jelenik meg';

  @override
  String get groupByTitle => 'Csoportosítás';

  @override
  String get groupByDecade => 'Évtized (év)';

  @override
  String get groupByParentalRating => 'Korhatárbesorolás';

  @override
  String get groupByStudio => 'Stúdió';

  @override
  String get showAlphabeticalFilters => 'Ábécé megjelenítése';

  @override
  String get libraryFolderView => 'Mappanézet';

  @override
  String get personalRatingStyle => 'Saját értékelés stílusa';

  @override
  String get personalRatingThumbs => 'Tetszik / nem tetszik';

  @override
  String get personalRatingStars => '5 csillag';

  @override
  String get personalRatingNumeric => 'Számszerű pontszám 10-ből';

  @override
  String get personalRatingIntervals => 'Értékelési lépésköz';

  @override
  String get personalRatingIntervalWhole => 'Egész (1)';

  @override
  String get personalRatingIntervalHalf => 'Fél (0,5)';

  @override
  String get personalRatingIntervalQuarter => 'Negyed (0,25)';

  @override
  String get rate => 'Értékelés';

  @override
  String get like => 'Tetszik';

  @override
  String get dislike => 'Nem tetszik';

  @override
  String get personalRatingClear => 'Értékelés törlése';

  @override
  String get personalRatingRated => 'Értékelve';

  @override
  String get personalRatingMine => 'Saját értékelés';

  @override
  String get personalRatingSaveFailed => 'Nem sikerült menteni az értékelést';

  @override
  String get increase => 'Növelés';

  @override
  String get decrease => 'Csökkentés';

  @override
  String personalRatingOutOfTen(String rating) {
    return '$rating / 10';
  }

  @override
  String personalRatingOutOfFive(String rating) {
    return '$rating / 5';
  }

  @override
  String get filterInProgress => 'Folyamatban';

  @override
  String get filterUnreleased => 'Még nem jelent meg';

  @override
  String get filterTrailers => 'Előzetesek';

  @override
  String get filterExtras => 'Extrák';

  @override
  String get filterThemeSongs => 'Főcímzenék';

  @override
  String get filterThemeVideos => 'Főcímvideók';

  @override
  String get source => 'Forrás';

  @override
  String get years => 'Évek';

  @override
  String get audioLanguage => 'Hang nyelve';

  @override
  String get subtitleLanguage => 'Felirat nyelve';

  @override
  String get clearFilters => 'Szűrők törlése';

  @override
  String get seerrShortcutsRow => 'Seerr-böngészés';

  @override
  String get seerrReleased => 'Megjelent';

  @override
  String get seerrMinRating => 'Minimális értékelés';

  @override
  String get seerrMinVotes => 'Minimális szavazatszám';

  @override
  String get seerrOriginalLanguage => 'Eredeti nyelv';

  @override
  String get seerrRuntime => 'Játékidő';

  @override
  String get seerrStatusReturning => 'Visszatérő';

  @override
  String get seerrStatusPlanned => 'Tervezett';

  @override
  String get seerrStatusInProduction => 'Gyártás alatt';

  @override
  String get seerrStatusCanceled => 'Megszakítva';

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
  String get subtitleHdrSeparate => 'Külön HDR-stílus';

  @override
  String get subtitleHdrSeparateSubtitle =>
      'HDR-ben a fehér sokkal fényesebb, mint SDR-ben, ezért egy halványabb stílus segít elkerülni a vakítást';

  @override
  String get subtitleBold => 'Félkövér szöveg';

  @override
  String get subtitleStrokeWidth => 'Szövegkörvonal vastagsága';

  @override
  String get subtitleFont => 'Betűtípus';

  @override
  String get subtitleFontDescription =>
      'A betűtípusok az első kiválasztáskor töltődnek le a Google Fonts szolgáltatásból';

  @override
  String subtitleFontDownloadFailed(String font) {
    return 'Nem sikerült letölteni: $font';
  }

  @override
  String get subtitleShadow => 'Szövegárnyék';

  @override
  String get subtitleShadowIntensity => 'Árnyék erőssége';

  @override
  String get subtitleShadowOffset => 'Árnyék eltolása';

  @override
  String get subtitleShadowBlur => 'Árnyék elmosása';

  @override
  String get scrollSensitivity => 'Görgetési érzékenység';

  @override
  String get scrollSensitivitySubtitle =>
      'Mekkorát görget az egérgörgő egy lépése';

  @override
  String get mediaDetailsAndSpoilers => 'Médiarészletek és spoilerek';

  @override
  String get openTrailersExternally =>
      'Előzetesek megnyitása külső alkalmazásban';

  @override
  String get openTrailersExternallySubtitle =>
      'Az előzetesek a beépített lejátszó helyett a YouTube alkalmazásban vagy a böngészőben nyílnak meg';

  @override
  String get hideDetailsMediaDescription => 'Tartalomleírás elrejtése';

  @override
  String get hideDetailsMediaDescriptionSubtitle =>
      'A film vagy epizód leírásának elrejtése.';

  @override
  String get toggleMediaDescriptionVisibility =>
      'Médialeírások láthatóságának beállítása';

  @override
  String get toggleMediaDescriptionVisibilityDescription =>
      'Médialeírások elrejtése a különböző részletoldalakon.';

  @override
  String get mediaDescriptionVisibilityTitle => 'Médialeírások láthatósága';

  @override
  String get hideMediaDescriptionMovie => 'Filmoldalak';

  @override
  String get hideMediaDescriptionMovieSubtitle =>
      'Leírások elrejtése a filmek részletoldalain';

  @override
  String get hideMediaDescriptionShow => 'Sorozatoldalak';

  @override
  String get hideMediaDescriptionShowSubtitle =>
      'Leírások elrejtése a sorozatok részletoldalain';

  @override
  String get hideMediaDescriptionSeason => 'Évadoldalak';

  @override
  String get hideMediaDescriptionSeasonSubtitle =>
      'Leírások elrejtése az évadok részletoldalain';

  @override
  String get hideMediaDescriptionEpisode => 'Epizódoldalak';

  @override
  String get hideMediaDescriptionEpisodeSubtitle =>
      'Leírások elrejtése az epizódok részletoldalain, az évadok epizódlistáin és a lejátszó paneljén';

  @override
  String get hideMediaDescriptionBoxSet => 'Gyűjteményoldalak';

  @override
  String get hideMediaDescriptionBoxSetSubtitle =>
      'Leírások elrejtése a gyűjtemények és díszdobozok oldalain';

  @override
  String get detailUseSeriesThumbnails => 'Sorozatbélyegképek használata';

  @override
  String get detailUseSeriesThumbnailsSubtitle =>
      'A Klasszikus részletek oldal összes bélyegképének cseréje a sorozat bélyegképére';

  @override
  String get minimalistEpisodeDetails => 'Minimalista epizódrészletek';

  @override
  String get minimalistEpisodeDetailsSubtitle =>
      'Minden epizód leírásának, játékidejének és előrehaladásának megjelenítése a Minimalista stílus epizódkártyáin.';

  @override
  String get hideHomeMediaDescription => 'Tartalomleírás elrejtése';

  @override
  String get hideHomeMediaDescriptionSubtitle =>
      'A film vagy epizód leírásának elrejtése.';

  @override
  String get hideHomeWatchProgress => 'Megtekintési folyamat elrejtése';

  @override
  String get hideHomeWatchProgressSubtitle =>
      'Elrejti a folyamatsávot a már elkezdett tartalmak poszterein.';

  @override
  String get hideHomeUnwatchedCount => 'Nem megtekintett darabszám elrejtése';

  @override
  String get hideHomeUnwatchedCountSubtitle =>
      'Elrejti a jelvényt, amely a hátralévő epizódok számát mutatja.';

  @override
  String get continueWatchingAndNextUpHeader =>
      'Megtekintés folytatása és Következő';

  @override
  String get setupSkip => 'Beállítás kihagyása';

  @override
  String get setupNavbarQuestion => 'Hová kerüljön a navigációs sáv?';

  @override
  String get setupMediaBarQuestion => 'Hogyan nézzen ki a Főoldal felső része?';

  @override
  String get setupHomeRowsQuestion => 'Hogyan nézzenek ki a soraid?';

  @override
  String get setupDetailQuestion =>
      'Hogyan nézzen ki egy film vagy sorozat, amikor megnyitod?';

  @override
  String get setupTourQuestion => 'Minden kész. Íme, mit találsz még itt.';

  @override
  String get setupPlaybackLanguages => 'Lejátszási nyelvek';

  @override
  String get setupOptional => 'Nem kötelező';

  @override
  String get setupStyleClassic => 'Klasszikus';

  @override
  String get setupStyleModern => 'Modern';

  @override
  String get setupRowsClassicHint =>
      'Kompakt. Egyszerre több sor fér el a képernyőn.';

  @override
  String get setupRowsModernHint => 'Nagyobb kártyák, alattuk a címekkel.';

  @override
  String get setupRowsCarouselHint =>
      'Poszterek, alattuk nagy részletpanellel.';

  @override
  String get setupDetailClassicHint =>
      'Minden középre igazítva, egyetlen oszlopban.';

  @override
  String get setupDetailModernHint =>
      'Moziszerű, fülekkel a szereplők és az extrák számára.';

  @override
  String get setupStyleSpotlight => 'Kiemelt';

  @override
  String get setupDetailSpotlightHint =>
      'Előtérben a nagy kép, előugró kártyákkal a szereplőknek és az extráknak.';

  @override
  String get setupStyleNouveau => 'Újszerű';

  @override
  String get setupDetailNouveauHint =>
      'Teljesképernyő, fülek helyett rendezett szekciókkal.';

  @override
  String get setupStyleMinimalist => 'Minimalista';

  @override
  String get setupDetailMinimalistHint =>
      'Kép, egy lejátszás gomb és az epizódok.';

  @override
  String get setupStyleStage => 'Színpad';

  @override
  String get setupDetailStageHint =>
      'A poszter elöl, alatta a lejátszás, mellette pedig a részletek.';

  @override
  String get setupStylePremiere => 'Bemutató';

  @override
  String get setupDetailPremiereHint =>
      'A cím középen, teljes képernyős háttérkép felett, minden más pedig lejjebb az oldalon.';

  @override
  String get setupStyleQuickLook => 'Gyorsnézet';

  @override
  String get setupDetailQuickLookHint =>
      'Az épp nyitott képernyő fölé csúszó panel a lejátszással és az alapadatokkal – a teljes oldal pedig egy gombnyomásra van.';

  @override
  String get setupStyleFrost => 'Frost';

  @override
  String get setupDetailFrostHint =>
      'A cím üvegfelületen az elmosott háttérkép felett, a gombok alatt pedig a lapfülek.';

  @override
  String get setupStyleMarquee => 'Marquee';

  @override
  String get setupDetailMarqueeHint =>
      'Kivilágított fülek a cím felett, jegy alakú lejátszás gomb, és az oldal minden része saját fülön.';

  @override
  String get marqueeNowShowing => 'Műsoron';

  @override
  String get marqueeDirectorsWriters => 'Rendezők és írók';

  @override
  String get marqueePartOf => 'Ide tartozik';

  @override
  String marqueeEpisodeNumber(int episode) {
    return 'E$episode';
  }

  @override
  String marqueeEpisodeRange(int first, int last) {
    return 'E$first-$last';
  }

  @override
  String get marqueeDirectPlayYes => 'Közvetlen lejátszás ezen az eszközön';

  @override
  String get marqueeEpisodeDetails => 'Epizód részletei';

  @override
  String get marqueeOpenSeason => 'Évad megnyitása';

  @override
  String get marqueeNowReading => 'Most olvasod';

  @override
  String marqueeSeriesBook(String series, int number) {
    return '$series, $number. könyv';
  }

  @override
  String marqueeChapterOf(int number, int count) {
    return '$number/$count. fejezet';
  }

  @override
  String get marqueePerson => 'Személy';

  @override
  String marqueeInTitles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count címben',
      one: '1 címben',
    );
    return '$_temp0';
  }

  @override
  String get marqueeComingSoon => 'Hamarosan';

  @override
  String get marqueeNotInLibrary => 'Nincs a könyvtáradban';

  @override
  String marqueeRequestedOn(String date) {
    return 'Kérve: $date';
  }

  @override
  String get marqueeArtist => 'Előadó';

  @override
  String marqueeItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elem',
      one: '1 elem',
    );
    return '$_temp0';
  }

  @override
  String marqueeFilmCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count film',
      one: '1 film',
    );
    return '$_temp0';
  }

  @override
  String marqueeFilmOf(int position, int count) {
    return '$position / $count';
  }

  @override
  String marqueeInLibrary(int count) {
    return '$count a könyvtáradban';
  }

  @override
  String get marqueeDirectPlayNo => 'Átkódolás ezen az eszközön';

  @override
  String get setupNavbarStyleQuestion => 'Hogyan nézzen ki az alsó sáv?';

  @override
  String get setupTopNavbarStyleQuestion => 'Hogyan nézzen ki a felső sáv?';

  @override
  String get setupSidebarStyleQuestion => 'Hogyan nézzen ki az oldalsáv?';

  @override
  String get setupNavbarStyleDockHint =>
      'Lebegő, kapszula alakú sáv, minden fül alatt címkével.';

  @override
  String get setupNavbarStyleSplitHint =>
      'A Keresés külön gombot kap, a sáv pedig görgetés közben összemegy.';

  @override
  String get setupNavbarStyleStripHint =>
      'Teljes szélességű sáv az alsó szélen.';

  @override
  String get setupPickALook => 'Válassz megjelenést';

  @override
  String get setupTourMoreHeader => 'Még több lehetőség vár a Beállításokban';

  @override
  String get setupTourBulletRequests => 'Seerr-kérések';

  @override
  String get setupTourBulletThemes => 'Egyéni témák';

  @override
  String get setupTourBulletDownloads => 'Offline letöltések';

  @override
  String get setupTourBulletMore => 'És még sok minden más';

  @override
  String setupStepOf(int current, int total) {
    return '$current/$total. lépés';
  }

  @override
  String get setupCurrent => 'Jelenlegi';

  @override
  String get setupMoonbaseTitle => 'Moonbase hozzáadása a szerverhez';

  @override
  String get setupMoonbaseHint =>
      'Ingyenes szerverbővítmény, amely még több Moonfin-funkciót tesz elérhetővé';

  @override
  String get setupMoonbaseIntro =>
      'A Moonbase ingyenes, és a szervereden fut. Segítségével a Moonfin a következőket kapja:';

  @override
  String get setupMoonbaseAskAdmin =>
      'Csak a szerver adminisztrátora telepítheti. Küldd el neki ezt a linket.';

  @override
  String get setupMoonbaseManualSteps =>
      'A telepítés néhány lépést igényel a szervereden. Mindet megtalálod ezen a linken.';

  @override
  String get setupMoonbaseInstalling => 'A Moonbase telepítése...';

  @override
  String get setupMoonbaseInstalled =>
      'A Moonbase telepítve van. A szerver újraindítása után kapcsol be, ami leállítja az éppen futó lejátszásokat.';

  @override
  String get setupMoonbaseRestarting =>
      'A szerver újraindul. Amint újra elérhető, a Moonbase bekapcsol.';

  @override
  String get moonbaseFeatureSync =>
      'Az eszközeid között szinkronizált beállítások';

  @override
  String get moonbaseFeatureRatings => 'További értékelések és TMDB-vélemények';

  @override
  String get moonbaseFeatureRows => 'Egyéni sorok a kedvenc listáidból';

  @override
  String get moonbaseFeatureGames => 'Retró játékok szinkronizált mentésekkel';

  @override
  String get moonbaseFeatureCalendar => 'Közelgő megjelenések naptára';

  @override
  String get moonbaseFeatureCollections => 'Saját sorrend minden gyűjteményhez';

  @override
  String get moonbaseFeatureMessages => 'Üzenetek a szerver adminisztrátorától';

  @override
  String setupMoonbaseInstallFailed(String error) {
    return 'A Moonbase telepítése nem sikerült. $error';
  }

  @override
  String get setupTvHint =>
      'Fel és le: előnézet · OK: kiválasztás · Vissza kétszer: kihagyás';

  @override
  String get setupNavbarTopHint => 'Fülek a képernyő tetején.';

  @override
  String get setupNavbarLeftHint => 'Keskeny ikonsáv a képernyő bal szélén.';

  @override
  String get setupNavbarBottomHint =>
      'Fülek az alsó szélen, a hüvelykujjaddal könnyen elérhetően.';

  @override
  String get setupMediaBarMoonfinHint =>
      'Nagy borítókép, rajta a címmel, részletekkel és leírással.';

  @override
  String get setupMediaBarMakdHint =>
      'Nagy borítókép, előtérben egy méretes címlogóval.';

  @override
  String get setupMediaBarBookshelfHint =>
      'A tartalmak könyvgerincként sorakoznak, a kiemelt pedig szemből látható.';

  @override
  String get setupMediaBarGalleryHint =>
      'A kiemelt tartalom kibontva jelenik meg, mellette sorban a következőkkel.';

  @override
  String get setupMediaBarBannerHint =>
      'Alacsonyabb banner a sorok felett, így több fér el a képernyőn.';

  @override
  String get setupMediaBarAyaHint =>
      'Kiemelt kép egy keretezett panelben, közvetlenül alatta pedig a sorok.';

  @override
  String get setupMediaBarOffHint =>
      'Nincs kiemelt rész. A Főoldal közvetlenül a soraiddal nyílik meg.';

  @override
  String get runSetupAgain => 'Beállítás újbóli futtatása';

  @override
  String get serverMessages => 'Üzenetek';

  @override
  String get serverMessagesEmpty => 'Még nincsenek üzenetek a szervertől';

  @override
  String get serverMessagesMarkAllRead => 'Összes megjelölése olvasottként';

  @override
  String get serverMessagesShowButton => 'Üzenetek gomb megjelenítése';

  @override
  String get serverMessagesShowButtonSubtitle =>
      'Hozzáad egy gombot a menühöz a szerver rendszergazdájától kapott üzenetekhez';

  @override
  String get showBookDiscoverTab => 'Könyvfelfedezés megjelenítése';

  @override
  String get showBookDiscoverTabDescription =>
      'Böngéssz az Open Library és a LibriVox címei között a könyv- és hangoskönyv-könyvtáraidban';

  @override
  String get bookFoldersAsSeries => 'Könyvmappák kezelése sorozatként';

  @override
  String get bookFoldersAsSeriesDescription =>
      'A könyveket tartalmazó mappákat sorozatként kezeli az egyes könyvek metaadatai helyett';

  @override
  String get autoDownloadNewEpisodes => 'Új epizódok automatikus letöltése';

  @override
  String get autoDownloadStop => 'Automatikus letöltés leállítása';

  @override
  String autoDownloadKeepUnwatchedSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Letölti az új epizódokat, egyszerre legfeljebb $count megtekintetlent',
      one: 'Letölti az új epizódokat, egyszerre legfeljebb 1 megtekintetlent',
      zero: 'Minden új epizódot letölt',
    );
    return '$_temp0';
  }

  @override
  String autoDownloadStopSubtitle(String quality) {
    return 'Bekapcsolva • $quality';
  }

  @override
  String get autoDownloadTranscodedForegroundNote =>
      'Az átkódolt minőségek csak akkor töltődnek le, amikor a Moonfin nyitva van. Az eredeti minőség a háttérben is letöltődik.';

  @override
  String get autoDownloadTranscodedRunningNote =>
      'Az átkódolt letöltések megszakítás után nem folytathatók, ezért elölről indulnak. Az eredeti minőségű letöltések folytathatók.';

  @override
  String get autoDownloadForegroundOnly =>
      'Csak akkor töltődik le, ha a Moonfin nyitva van';

  @override
  String get autoDownloadQualityTitle => 'Automatikus letöltés minősége';

  @override
  String autoDownloadEnabledFor(String title) {
    return 'Automatikus letöltés bekapcsolva: $title';
  }

  @override
  String autoDownloadStoppedFor(String title) {
    return 'Automatikus letöltés leállítva: $title';
  }

  @override
  String get smartDownloadsSection => 'Intelligens letöltések';

  @override
  String get smartDownloadsEnable => 'Következő epizódok letöltése';

  @override
  String get smartDownloadsEnableDescription =>
      'Amikor befejezel egy epizódot bármelyik eszközön, a Moonfin letölti a következőket. Az így letöltött epizódok megtekintés után törlődnek.';

  @override
  String get smartDownloadsKeepReady => 'Letöltve tartott epizódok száma';

  @override
  String smartDownloadsKeepReadySubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Letöltve tartja a következő $count epizódot',
      one: 'Letöltve tartja a következő epizódot',
    );
    return '$_temp0';
  }

  @override
  String get smartDownloadsKeepReadyLowered =>
      'A már letöltött epizódok az eszközödön maradnak. Az új szám csak a jövőbeli letöltésekre vonatkozik.';

  @override
  String get autoDownloadSection => 'Automatikus letöltések';

  @override
  String get autoDownloadEnable => 'Automatikus letöltések engedélyezése';

  @override
  String get autoDownloadEnableSubtitle =>
      'Letölti a követett sorozatok új epizódjait. A meglévő epizódok továbbra is letölthetők manuálisan.';

  @override
  String get autoDownloadKeepUnwatched => 'Megtekintetlen epizódok megtartása';

  @override
  String get autoDownloadKeepAll => 'Összes';

  @override
  String get autoDownloadDelete => 'Letöltött epizódok törlése';

  @override
  String get autoDownloadDeleteFollowedSubtitle =>
      'Mikor törlődjenek a követett sorozatok letöltött epizódjai megtekintés után';

  @override
  String get removeWatchedDownloads => 'Megtekintett letöltések eltávolítása';

  @override
  String get removeWatchedDownloadsSubtitle =>
      'Mikor törlődjenek az általad letöltött epizódok és filmek. Csak a bekapcsolás után megtekintettek törlődnek';

  @override
  String get removeWatchedAsk => 'Kérdezzen rá';

  @override
  String get deleteFinishedDownloadTitle => 'Törlöd ezt a letöltést?';

  @override
  String deleteFinishedDownloadMessage(String title) {
    return 'Befejezted a következőt: $title. Töröld a letöltést a tárhely felszabadításához, vagy tartsd meg, és többé nem kérdez rá.';
  }

  @override
  String get notNow => 'Most nem';

  @override
  String get keepDownloaded => 'Letöltés megtartása';

  @override
  String get keepDownloadedSubtitle =>
      'Soha ne távolítsa el automatikusan megtekintés után';

  @override
  String get autoDownloadDeleteNever => 'Soha';

  @override
  String get autoDownloadDeleteImmediately => 'Közvetlenül megtekintés után';

  @override
  String get autoDownloadDeleteAfterDay => 'Megtekintés után 1 nappal';

  @override
  String get autoDownloadDeleteAfterWeek => 'Megtekintés után 1 héttel';

  @override
  String get autoDownloadBackgroundRefresh => 'Ellenőrzés a háttérben';

  @override
  String get autoDownloadBackgroundRefreshSubtitle =>
      'A rendszer időszakosan ellenőrizheti az új epizódokat, amíg a Moonfin zárva van';

  @override
  String get autoDownloadBackgroundRefreshDenied =>
      'Az Alkalmazásfrissítés a háttérben le van tiltva a Moonfin számára. Engedélyezd az iOS Beállításokban.';

  @override
  String get autoDownloadBackgroundRestrictedAndroid =>
      'A háttérbeli használat korlátozva van a Moonfin számára az Android Beállításokban.';

  @override
  String get autoDownloadCheckNow => 'Ellenőrzés most';

  @override
  String get autoDownloadChecking => 'Ellenőrzés...';

  @override
  String get autoDownloadNeverChecked => 'Még nem lett ellenőrizve';

  @override
  String autoDownloadLastCheck(String when, int queued) {
    String _temp0 = intl.Intl.pluralLogic(
      queued,
      locale: localeName,
      other: '$queued epizód sorba állítva',
      one: '1 epizód sorba állítva',
      zero: 'nincs újdonság',
    );
    return 'Legutóbbi ellenőrzés ($when): $_temp0';
  }

  @override
  String autoDownloadLastCheckFailed(String when, String error) {
    return 'Az utolsó ellenőrzés ($when) sikertelen volt: $error';
  }

  @override
  String get autoDownloadFollowedSeries => 'Követett sorozatok';

  @override
  String get autoDownloadNoSubscriptions =>
      'Nyiss meg egy sorozatot, és válaszd az „Új epizódok automatikus letöltése” lehetőséget a letöltési menüjéből';

  @override
  String get autoDownloadRemove => 'Követés leállítása';

  @override
  String get autoDownloadStorageFull => 'Nincs elég tárhely';

  @override
  String get autoDownloadWaitingForWifi => 'Várakozás Wi-Fi-re';

  @override
  String get downloadNotificationRunning => 'Letöltés';

  @override
  String downloadNotificationRunningBatch(int done, int total) {
    return 'Letöltés ($done/$total)';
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
      other: 'Letöltések befejezve',
      one: 'Letöltés befejezve',
    );
    return '$_temp0';
  }

  @override
  String downloadNotificationSaved(String name) {
    return 'Offline mentve: $name';
  }

  @override
  String downloadNotificationSavedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elem mentve offline használatra',
      one: '1 elem mentve offline használatra',
    );
    return '$_temp0';
  }

  @override
  String downloadNotificationSeriesEpisodes(String series, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count epizód',
      one: '1 epizód',
    );
    return '$series: $_temp0';
  }

  @override
  String get downloadNotificationFailedTitle => 'Sikertelen letöltés';

  @override
  String downloadNotificationFailedBody(String name, String error) {
    return '$name: $error';
  }

  @override
  String get serverMessagesNotificationTitle => 'Távoli üzenet';

  @override
  String get serverMessagesNotificationReceived => 'Üzenet érkezett';

  @override
  String get downloadStorageLimitReached =>
      'Elérted a tárhelykorlátot. Szabadíts fel helyet, vagy növeld a korlátot.';

  @override
  String downloadNotEnoughStorage(String needed, String free) {
    return 'Nincs elég tárhely: $needed szükséges, $free szabad';
  }

  @override
  String get autoDownloadStorageFullTitle =>
      'Nincs elég tárhely az új epizódokhoz';

  @override
  String autoDownloadStorageFullBody(int count, String name, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count epizód vár tárhelyre.',
      one: '$size tárhely szükséges ($name).',
    );
    return '$_temp0 Szabadíts fel helyet, vagy növeld a letöltési korlátot.';
  }

  @override
  String get pageTransitions => 'Oldalátmenetek';

  @override
  String get pageTransitionsSubtitle =>
      'Beállítja az oldalak közötti váltás áttűnési idejét';

  @override
  String get navigationSpeed => 'Navigációs sebesség';

  @override
  String get navigationSpeedSubtitle =>
      'Beállítja, milyen gyorsan mozog a kijelölés az elemek és sorok között';

  @override
  String get modernCardsTransitionSpeed => 'Modern kártyák átmeneti sebessége';

  @override
  String get modernCardsTransitionSpeedSubtitle =>
      'A kijelölt modern kártyák kinagyításának animációs sebességét állítja be';

  @override
  String get animationSpeedExtraSlow => 'Extra lassú';

  @override
  String get animationSpeedSlow => 'Lassú';

  @override
  String get animationSpeedMedium => 'Közepes';

  @override
  String get animationSpeedFast => 'Gyors';

  @override
  String get animationSpeedOff => 'Ki';

  @override
  String get pageTransitionFadeNone => 'Nincs áttűnés';

  @override
  String get pageTransitionFadeShort => 'Rövid áttűnés';

  @override
  String get pageTransitionFadeMedium => 'Közepes áttűnés';

  @override
  String get pageTransitionFadeLong => 'Hosszú áttűnés';

  @override
  String get siriRemoteSwipeSensitivity => 'Érintőfelület húzásérzékenysége';

  @override
  String get siriRemoteSwipeSensitivityDescription =>
      'Meghatározza, mennyit lép a kijelölés egy húzásra a Siri Remote érintőfelületén';

  @override
  String get appleTvHomeScreen => 'Apple TV főképernyő';

  @override
  String get topShelf => 'Top Shelf';

  @override
  String get topShelfDescription =>
      'Ezt jeleníti meg az Apple TV főképernyője a Moonfin ikonja felett, amikor ki van jelölve. Ez a beállítás ezen az eszközön marad.';

  @override
  String get topShelfLatestMedia => 'Legújabb tartalmak';

  @override
  String get topShelfAppBanner => 'Moonfin-banner';

  @override
  String get keepVideoClearOfDynamicIsland =>
      'Videó a Dynamic Island területén kívül';

  @override
  String get keepVideoClearOfDynamicIslandDescription =>
      'Fekvő tájolásban a kamerakivágás eltakarja a képernyő egyik szélét. Ez a beállítás távol tartja tőle a képet, így csak az olyan széles videóknál van hatása, amelyek odáig érnek.';

  @override
  String get bottomNavbarStyle => 'Alsó sáv stílusa';

  @override
  String get bottomNavbarStyleDock => 'Dokk';

  @override
  String get bottomNavbarStyleSplit => 'Osztott';

  @override
  String get bottomNavbarStyleStrip => 'Sáv';

  @override
  String get bottomNavbarTabs => 'Alsó sáv fülei';

  @override
  String get bottomNavbarTabsDescription =>
      'Legfeljebb 3 fület tűzhetsz ki a Főoldal és a Te közé. Minden más az alsó navigációs sáv központjában érhető el.';

  @override
  String get bottomNavbarTabsAutomatic => 'Automatikus';

  @override
  String get bottomNavbarTabsPinned => 'Kitűzve';

  @override
  String get bottomNavbarTabsAvailable => 'Elérhető';

  @override
  String get bottomNavbarTabsReset => 'Visszaállítás automatikusra';

  @override
  String get bottomNavbarTabsLimit =>
      'Legfeljebb 3 fület tűzhetsz ki. Távolíts el egyet egy másik kitűzéséhez.';

  @override
  String get bottomNavbarTabTurnedOff => 'Kikapcsolva a Gombok alatt';

  @override
  String get bottomNavbarSplitSearchNote =>
      'Osztott stílusban a Keresés mindig saját gombot kap.';

  @override
  String get bottomNavbarButtonsNote =>
      'Ezek határozzák meg, mi jelenik meg az alsó navigációs sáv központjában, és mely füleket tűzheted ki az alsó sávra. A sávon már lévő fülek nem szerepelnek itt.';

  @override
  String get navYou => 'Te';

  @override
  String get cinemaSkipPrerolls => 'Átugrás gomb mozimódban';

  @override
  String get cinemaSkipPrerollsDescription =>
      'Átugrás gomb megjelenítése a Mozimód előzetesei, reklámjai és egyéb bejátszásai közben.';

  @override
  String get detailsPage => 'Részletek oldal';

  @override
  String get storageAndDownloads => 'Tárhely és letöltések';

  @override
  String get integrations => 'Integrációk';

  @override
  String get settingsSync => 'Beállítások szinkronizálása';

  @override
  String get settingsSyncSubtitle =>
      'Moonbase-bővítmény szinkronizálása és testreszabási profilok';

  @override
  String get navigationBar => 'Navigációs sáv';

  @override
  String get homeRows => 'Sorok';

  @override
  String get arrangeRows => 'Sorok elrendezése';

  @override
  String get arrangeRowsSubtitle =>
      'Sorok be- és kikapcsolása, valamint mozgatásuk a Bal és Jobb gombbal';

  @override
  String get homeRowsSubtitle =>
      'Sorok be- és kikapcsolása, valamint sorrendjük módosítása';

  @override
  String get rowOptions => 'Sorbeállítások';

  @override
  String get rowOptionsSubtitle => 'Rendezés és tartalom soronként';

  @override
  String get imageTypePerRow => 'Képtípus soronként';

  @override
  String get externalSources => 'Külső források';

  @override
  String get qualityAndDecoding => 'Minőség és dekódolás';

  @override
  String get qualityAndDecodingSubtitle =>
      'Bitráta, felbontás, dekódolás, HDR és Dolby Vision';

  @override
  String get skippingAndAutoplay => 'Átugrás és automatikus lejátszás';

  @override
  String get advancedPlayback => 'Speciális lejátszás';

  @override
  String get advancedPlaybackSubtitle =>
      'Lejátszóválasztás, külső lejátszók és mpv';

  @override
  String get advancedPlaybackOpenInExternalPlayer =>
      'Megnyitás külső lejátszóban';

  @override
  String get advancedPlaybackTranscodeHigh =>
      'Adatfolyam átkódolása: magas minőség (1080p)';

  @override
  String get advancedPlaybackTranscodeMedium =>
      'Adatfolyam átkódolása: közepes minőség (720p)';

  @override
  String get advancedPlaybackTranscodeLow =>
      'Adatfolyam átkódolása: alacsony minőség (480p)';

  @override
  String get settingsAccountSubtitle =>
      'Bejelentkezés, PIN-kód, Gyerekmód, szülői felügyelet és beállítások szinkronizálása';

  @override
  String get settingsGeneralSubtitle => 'Nyelv, óra, bevitel és teljesítmény';

  @override
  String get settingsAppearanceSubtitle =>
      'Navigáció, főoldal, könyvtárak, részletek oldal és témák';

  @override
  String get settingsHomeScreenSubtitle =>
      'Sorok, médiasáv, megjelenés és külső források';

  @override
  String get settingsLibrariesEntrySubtitle =>
      'Könyvtárak láthatósága, sorrendje és oldalai';

  @override
  String get settingsDetailsPageSubtitle =>
      'Elrendezés, gombok, szakaszok, értékelések és témazene';

  @override
  String get settingsPlaybackSubtitle =>
      'Lejátszó, minőség, hang, feliratok, átugrás és közös megtekintés';

  @override
  String get settingsStorageSubtitle =>
      'Letöltések, tárolási hely és képgyorsítótár';

  @override
  String get settingsServicesSubtitle => 'Seerr és eredményjelvények';

  @override
  String get settingsSignInSection => 'Bejelentkezés';

  @override
  String get settingsFamilySection => 'Család';

  @override
  String get settingsServersSection => 'Szerverek';

  @override
  String get settingsLanguageSection => 'Nyelv';

  @override
  String get settingsInputSection => 'Bevitel';

  @override
  String get settingsMotionSection => 'Mozgás';

  @override
  String get settingsContentsSection => 'Tartalom';

  @override
  String get settingsLooksSection => 'Megjelenés';

  @override
  String get settingsAudioAndSubtitlesSection => 'Hang és feliratok';

  @override
  String get settingsSkippingAndQueueSection => 'Átugrás és lejátszási sor';

  @override
  String get settingsWatchTogetherSection => 'SyncPlay engedélyezve';

  @override
  String get settingsAdvancedSection => 'Speciális';

  @override
  String get settingsDecodingAndRenderingSection => 'Dekódolás és megjelenítés';

  @override
  String get settingsAudioStreamSection => 'Hangfolyam';

  @override
  String get settingsAudioOutputSection => 'Hangkimenet';

  @override
  String get settingsPassthroughSettingsSection => 'Átengedési beállítások';

  @override
  String get settingsSeerrHomePageRowsSection => 'Seerr-sorok a főoldalon';

  @override
  String get settingsSavedCustomHomeRowsSection =>
      'Mentett egyéni főoldali sorok';

  @override
  String get settingsRewatchSection => 'Újranézés';

  @override
  String get favoritesSwitchViewSection => 'Nézetváltás';

  @override
  String get playerSettingsSubtitle =>
      'Vezérlők, tekerés, lejátszógombok és előnézeti képek';

  @override
  String get siloPasswordChangeTitle => 'Új jelszó megadása';

  @override
  String get siloPasswordChangeMessage =>
      'Ehhez a fiókhoz ideiglenes jelszó tartozik. A bejelentkezés befejezéséhez adj meg egy újat.';

  @override
  String get siloPasswordChangeNew => 'Új jelszó';

  @override
  String get siloPasswordChangeConfirm => 'Új jelszó megerősítése';

  @override
  String get siloPasswordChangeSubmit => 'Jelszó módosítása';

  @override
  String siloPasswordChangeTooShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Használj legalább $count karaktert',
      one: 'Használj legalább 1 karaktert',
    );
    return '$_temp0';
  }

  @override
  String get siloPasswordChangeTooLong => 'Ez a jelszó túl hosszú';

  @override
  String get siloPasswordChangeMismatch => 'A jelszavak nem egyeznek';

  @override
  String get siloPasswordChangeSameAsTemporary =>
      'Válassz az ideiglenestől eltérő jelszót';

  @override
  String get siloPasswordChangeFailed =>
      'Nem sikerült módosítani a jelszót. Próbáld újra.';

  @override
  String get siloPasswordChangeUnavailable =>
      'Ehhez a fiókhoz ideiglenes jelszó tartozik, és a szerver itt nem engedélyezi a módosítását. Változtasd meg a Silo webes alkalmazásában, majd jelentkezz be újra.';

  @override
  String get siloPasswordChangedSignInAgain =>
      'A jelszavad megváltozott. Jelentkezz be az új jelszóval.';

  @override
  String get siloServerRowSubtitle => 'A szerveredről';

  @override
  String get playlistSortReleaseDate => 'Megjelenés dátuma';

  @override
  String get playlistSortCriticRating => 'Kritikusi értékelés';

  @override
  String get playlistSortRuntime => 'Játékidő';

  @override
  String get playlistSortLastPlayed => 'Utoljára játszott';

  @override
  String get playlistSortPlayCount => 'Lejátszások száma';

  @override
  String get playlistSortRandom => 'Véletlenszerű';

  @override
  String playlistFilterActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aktív',
      one: '1 aktív',
    );
    return '$_temp0';
  }

  @override
  String get playlistNoMatchingTracks =>
      'Egyik szám sem felel meg az aktív szűrőknek';

  @override
  String get librarySortPlaylistOrder => 'Lejátszási lista sorrend';

  @override
  String get librarySortDateAdded => 'Hozzáadás dátuma';

  @override
  String get librarySortDateEpisodeAdded => 'Epizód hozzáadásának dátuma';

  @override
  String get librarySortParentalRating => 'Korhatárbesorolás';

  @override
  String get librarySortMyRating => 'Saját értékelés';

  @override
  String get librarySortAlbumArtist => 'Album előadója';

  @override
  String get librarySortAlbum => 'Album';

  @override
  String get librarySortArtist => 'Előadó';

  @override
  String get librarySortTrackNumber => 'Sávszám';

  @override
  String get librarySortGenre => 'Műfaj';

  @override
  String get librarySortFoldersFirst => 'Mappák elöl';

  @override
  String get librarySortLength => 'Hossz';

  @override
  String get homeScreenBackdrop => 'Főoldali háttérkép';

  @override
  String get homeScreenBackdropFullScreen => 'Teljesképernyő';

  @override
  String get homeScreenBackdropCorner => 'Sarok';

  @override
  String get homeScreenBackdropTop => 'Felső rész';

  @override
  String get detailsScreenBackdrop => 'Adatlap háttérképe';

  @override
  String get shuffleBackdrops => 'Háttérképek keverése';

  @override
  String get shuffleBackdropsDescription =>
      'Háttérképek megjelenítése a szerver sorrendjében vagy véletlenszerűen';

  @override
  String get backdropDuration => 'Háttérkép megjelenítési ideje';

  @override
  String get detailsBackdropSize => 'Háttérkép mérete';

  @override
  String get detailsBackdropFullScreen => 'Teljesképernyő';

  @override
  String get detailsBackdropFit => 'Illesztés';

  @override
  String get libraryBackdrops => 'Könyvtári háttérképek';

  @override
  String get playbackInfoChannel => 'Csatorna';

  @override
  String get playbackInfoProgram => 'Műsor';

  @override
  String get playbackInfoWhy => 'Indok';

  @override
  String get playbackInfoServerCompatibilityCheck =>
      'Szerver kompatibilitási ellenőrzése';

  @override
  String get playbackInfoBitrateUnavailable => 'Bitráta nem elérhető';

  @override
  String get playbackInfoQualityLimit => 'Minőségi korlát';

  @override
  String get playbackInfoFrameRate => 'Képkockasebesség';

  @override
  String get playbackInfoDelivery => 'Átvitel';

  @override
  String get playbackInfoFile => 'Fájl';

  @override
  String get playbackInfoTechnical => 'Technikai adatok';

  @override
  String get playbackInfoDevice => 'Eszköz';

  @override
  String get playbackInfoAudioRoute => 'Hangkimenet';

  @override
  String get playbackInfoSurround51 => '5.1 térhangzás';

  @override
  String get playbackInfoSurround71 => '7.1 térhangzás';

  @override
  String playbackInfoChannelCount(int count) {
    return '$count csatorna';
  }

  @override
  String get playbackInfoBurnedIn => 'A szerver által beleégetve';

  @override
  String playbackInfoOriginal(String value, String original) {
    return '$value (eredeti: $original)';
  }

  @override
  String playbackInfoConvertedFrom(String value, String source) {
    return '$value ($source forrásból átalakítva)';
  }

  @override
  String playbackInfoResolutionConverted(
    String name,
    String size,
    String source,
  ) {
    return '$name ($size, $source forrásból átalakítva)';
  }

  @override
  String get playbackInfoNoteDirectPlay =>
      'Az eredeti fájl változtatás nélküli lejátszása.';

  @override
  String get playbackInfoNoteDirectStream =>
      'A szerver átkódolás nélkül újracsomagolja a fájlt.';

  @override
  String get playbackInfoNoteLiveRelay =>
      'A szerver átkódolás nélkül továbbítja a csatornát.';

  @override
  String playbackInfoFrameRateFrom(String rate, String source) {
    return '$rate fps ($source)';
  }

  @override
  String get playbackInfoRateSourceHeader => 'adatfolyam fejléce';

  @override
  String get playbackInfoRateSourceMeasured => 'mért';

  @override
  String get playbackInfoRateSourceServer => 'szerver';

  @override
  String get playbackInfoServerFrameRate => 'Szerver képkockasebessége';

  @override
  String get playbackInfoScan => 'Pásztázás';

  @override
  String get playbackInfoProgressive => 'Progresszív';

  @override
  String get playbackInfoInterlaced => 'Váltott soros';

  @override
  String get playbackInfoRepeatedFields => 'Telecine (ismételt félképek)';

  @override
  String get playbackInfoHdmiOutput => 'HDMI-kimenet';

  @override
  String playbackInfoDisplayMode(String width, String height, String rate) {
    return '$width×$height @ $rate Hz';
  }

  @override
  String get playbackInfoRateCorrections => 'Képfrissítési korrekciók';

  @override
  String get playbackInfoAudioOutput => 'Kimenet';

  @override
  String playbackInfoPassthroughOf(String codec) {
    return 'Átengedés ($codec)';
  }

  @override
  String playbackInfoDecodedTo(String channels) {
    return 'Dekódolva ($channels)';
  }

  @override
  String get playbackInfoNoteTranscodeVideo =>
      'A szerver átkódolja a videót, hogy ez az eszköz le tudja játszani.';

  @override
  String get playbackInfoNoteTranscodeAudio =>
      'A szerver átkódolja a hangot, hogy ez az eszköz le tudja játszani.';

  @override
  String get playbackInfoNoteTranscodeBoth =>
      'A szerver átkódolja a videót és a hangot, hogy ez az eszköz le tudja játszani.';

  @override
  String get playbackInfoNoteTranscodeUnknown =>
      'A szerver átkódolja ezt a fájlt, hogy ez az eszköz le tudja játszani.';

  @override
  String get playbackInfoNoteTranscodeVideoBitrate =>
      'A szerver átalakítja a videót, hogy a streamelési korláton belül maradjon.';

  @override
  String get playbackInfoNoteTranscodeAudioBitrate =>
      'A szerver átalakítja a hangot, hogy a streamelési korláton belül maradjon.';

  @override
  String get playbackInfoNoteTranscodeBothBitrate =>
      'A szerver átalakítja a videót és a hangot, hogy a streamelési korláton belül maradjon.';

  @override
  String get playbackInfoNoteTranscodeUnknownBitrate =>
      'A szerver átalakítja ezt a fájlt, hogy a streamelési korláton belül maradjon.';

  @override
  String get playbackInfoNoteOffline => 'Letöltött példány lejátszása.';

  @override
  String get playbackInfoWhyForced =>
      'Az átkódolás kényszerítve van a beállításokban';

  @override
  String get playbackInfoWhyBitrate =>
      'A bitráta meghaladja a streamelési korlátot';

  @override
  String get playbackInfoWhyContainer =>
      'Ez az eszköz nem tudja lejátszani ezt a fájltípust';

  @override
  String get playbackInfoWhyVideo =>
      'Ez az eszköz nem tudja lejátszani ezt a videóformátumot';

  @override
  String get playbackInfoWhyHdr =>
      'Ez az eszköz nem tudja megjeleníteni ezt a HDR-formátumot';

  @override
  String get playbackInfoWhyAudio =>
      'Ez az eszköz nem tudja lejátszani ezt a hangformátumot';

  @override
  String get playbackInfoWhySubtitles =>
      'A szerver beégeti a feliratot a videóba';

  @override
  String get playbackInfoWhyOther =>
      'A fájlt nem sikerült közvetlenül lejátszani';

  @override
  String playbackInfoWhyBitrateLimit(String bitrate, String limit) {
    return 'A bitráta ($bitrate) meghaladja a streamelési korlátot ($limit)';
  }

  @override
  String playbackInfoWhyContainerName(String container) {
    return 'Ez az eszköz nem tudja megnyitni a következő formátumú fájlokat: $container';
  }

  @override
  String playbackInfoWhyVideoCodec(String codec) {
    return 'Ez az eszköz nem tudja lejátszani ezt a videóformátumot: $codec';
  }

  @override
  String playbackInfoWhyVideoProfileUnknown(String codec) {
    return 'A szerver nem tudta ellenőrizni az adatfolyam profilját ($codec).';
  }

  @override
  String playbackInfoWhyVideoProfile(String codec, String profile) {
    return 'Ez az eszköz nem tudja lejátszani ezt a videóformátumot: $codec $profile';
  }

  @override
  String playbackInfoWhyVideoLevel(String codec, String level) {
    return 'Ez az eszköz nem tudja lejátszani ezt a videóformátumot: $codec (szint: $level)';
  }

  @override
  String playbackInfoWhyVideoBitDepth(int bits) {
    return 'Ez az eszköz nem tudja lejátszani a $bits bites videót';
  }

  @override
  String playbackInfoWhyVideoResolution(String resolution) {
    return 'Ez az eszköz nem tud $resolution felbontású videót lejátszani';
  }

  @override
  String playbackInfoWhyVideoFrameRate(String fps) {
    return 'Ez az eszköz nem tudja lejátszani ezt a videót: $fps FPS';
  }

  @override
  String get playbackInfoWhyInterlaced =>
      'Ez az eszköz nem tudja lejátszani a váltottsoros videót';

  @override
  String get playbackInfoWhyAnamorphic =>
      'Ez az eszköz nem tudja lejátszani az anamorf videót';

  @override
  String playbackInfoWhyHdrName(String range) {
    return 'Ez az eszköz nem tudja megjeleníteni ezt a formátumot: $range';
  }

  @override
  String playbackInfoWhyAudioCodec(String format) {
    return 'Ez az eszköz nem tudja lejátszani ezt a hangformátumot: $format';
  }

  @override
  String playbackInfoWhyAudioProfile(String fullFormat) {
    return 'Ez az eszköz nem tudja lejátszani ezt a hangformátumot: $fullFormat';
  }

  @override
  String playbackInfoWhyAudioChannels(String channels) {
    return 'Ez az eszköz nem tudja lejátszani a következő csatornakiosztású hangot: $channels';
  }

  @override
  String playbackInfoWhyAudioSampleRate(String rate) {
    return 'Ez az eszköz nem tud $rate kHz-es hangot lejátszani';
  }

  @override
  String playbackInfoWhyAudioBitDepth(int bits) {
    return 'Ez az eszköz nem tudja lejátszani a $bits bites hangot';
  }

  @override
  String get playbackInfoWhyAudioExternal =>
      'A hangsáv külön fájlban található';

  @override
  String get playbackInfoWhySecondaryAudio =>
      'Ez az eszköz csak az első hangsávot tudja lejátszani';

  @override
  String playbackInfoWhySubtitleFormat(String format) {
    return '$format feliratok a videóba égetve';
  }

  @override
  String get playbackInfoDroppedFrames => 'Eldobott képkockák';

  @override
  String get playFromServer => 'Lejátszás a szerverről';

  @override
  String get settingsApplePlayerUi => 'Videólejátszó';

  @override
  String get settingsApplePlayerUiStandard => 'Normál';

  @override
  String get settingsApplePlayerUiNative => 'Natív Apple-stílus';

  @override
  String get playerTransportPosition => 'Lejátszási gombok';

  @override
  String get playerTransportPositionDescription =>
      'A lejátszási, ugrási és tekerési gombok megjelenítése a videó közepén vagy az alsó sávban rögzítve';

  @override
  String get playerTransportOnScreen => 'Képernyőn';

  @override
  String get playerTransportDocked => 'Rögzített';

  @override
  String get incompleteRecording => 'Hiányos';

  @override
  String incompleteRecordingMinutes(int recorded, int expected) {
    return '$recorded / $expected perc';
  }

  @override
  String completeShowingScheduled(String dateTime) {
    return 'Teljes adás ütemezve: $dateTime';
  }

  @override
  String completeCopyRecorded(String dateTime) {
    return 'Teljes másolat rögzítve: $dateTime';
  }

  @override
  String get noCompleteShowingFound => 'Nem található teljes adás';

  @override
  String get keepAsComplete => 'Megtartás teljesként';

  @override
  String get keptAsComplete => 'Megjelölve befejezettként';

  @override
  String get unableToKeepAsComplete => 'Nem sikerült befejezettként megjelölni';

  @override
  String recordPromptTitle(String name) {
    return 'Felvétel: $name';
  }

  @override
  String recordPromptStarted(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other:
          'Ez a műsor $minutes perce kezdődött, így az eleje lemarad a felvételről.',
      one: 'Ez a műsor 1 perce kezdődött, így az eleje lemarad a felvételről.',
    );
    return '$_temp0';
  }

  @override
  String get recordPromptAlsoRecordLater =>
      'Rögzítse a későbbi adást is, hogy teljes legyen a felvétel?';

  @override
  String get recordPromptSearchLater =>
      'Rögzítsen automatikusan egy későbbi adást is, amint talál egyet, hogy teljes legyen a felvétel?';

  @override
  String get recordPromptNow => 'Most';

  @override
  String get recordPromptLater => 'Későbbi adás';

  @override
  String recordPromptAired(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes perc már lement',
      one: '1 perc már lement',
    );
    return '$_temp0';
  }

  @override
  String get recordPromptUncertainMatch =>
      'Csak cím és leírás alapján egyezett. Ellenőrizd, hogy ugyanarról a műsorról van-e szó.';

  @override
  String get recordPromptDescriptionsDiffer =>
      'A leírások eltérnek, így lehet, hogy egy másik műsorról van szó.';

  @override
  String recordPromptSameEpisode(int season, int episode) {
    return 'Ugyanaz az epizód (S$season:E$episode)';
  }

  @override
  String get recordPromptAlreadyScheduled => 'Már felvételre van ütemezve';

  @override
  String get recordPromptTomorrow => 'Holnap';

  @override
  String get recordNowOnly => 'Csak a mostani adás felvétele';

  @override
  String recordNowAnd(String when) {
    return 'Felvétel most és ekkor: $when';
  }

  @override
  String get recordNowAndLater => 'Mostani és későbbi adás felvétele';

  @override
  String recordOnlyLater(String when) {
    return 'Felvétel csak ekkor: $when';
  }

  @override
  String get recordLaterShowingOnly => 'Csak későbbi adás felvétele';

  @override
  String get laterShowingOnlyRequested => 'A későbbi adást rögzítjük.';

  @override
  String get unableToRequestLaterShowingOnly =>
      'Nem sikerült kérni a későbbi adást, így semmi sem kerül felvételre.';

  @override
  String get laterShowingRequested =>
      'A felvétel elindult. Egy későbbi adásról is készül felvétel.';

  @override
  String get unableToRequestLaterShowing =>
      'A felvétel elindult, de a későbbi adásra nem sikerült felvételt kérni.';

  @override
  String get siloCodeSignIn => 'Bejelentkezés kóddal';

  @override
  String siloCodeSignInInstruction(String address) {
    return 'Olvasd be a QR-kódot a telefonoddal, vagy nyisd meg ezt a címet ($address) bármelyik bejelentkezett eszközön, és add meg ezt a kódot:';
  }

  @override
  String get siloCodeSignInInstructionNoLink =>
      'Add meg ezt a kódot a Silo alkalmazásban egy bejelentkezett eszközön:';

  @override
  String get siloCodeSignInOpened =>
      'A kód megtalálva. Hagyd jóvá a bejelentkezést a másik eszközödön.';

  @override
  String get siloCodeSignInDenied => 'Ezt a bejelentkezést elutasították.';

  @override
  String get siloCodeSignInNewCode => 'Új kód kérése';

  @override
  String get siloCodeSignInOff =>
      'A kóddal történő bejelentkezés ki van kapcsolva ezen a szerveren.';

  @override
  String get siloCodeSignInPasswordChangeRequired =>
      'Ehhez a fiókhoz ideiglenes jelszó tartozik. A cseréjéhez jelentkezz be egyszer a jelszóval.';

  @override
  String get siloApproveSignIn => 'Bejelentkezés jóváhagyása';

  @override
  String get siloApproveSignInHint => 'A másik eszközön megjelenő kód';

  @override
  String get siloApproveSignInApprove => 'Jóváhagyás';

  @override
  String get siloApproveSignInDone =>
      'Jóváhagyva. A másik eszköz most jelentkezik be.';

  @override
  String get siloApproveSignInNoRequest =>
      'Nincs ilyen kóddal várakozó bejelentkezés. Ellenőrizd a kódot, vagy kérj újat a másik eszközön.';

  @override
  String get siloNativeOfferTitle => 'Közvetlen csatlakozás a Silo-szerverhez?';

  @override
  String siloNativeOfferMessage(String serverName, String address) {
    return 'Ez a cím a következő szerver Jellyfin-kompatibilis szolgáltatása: $serverName. A Moonfin közvetlenül is csatlakozhat a Silo-szerverhez ezen a címen ($address), a Silo saját funkcióival.';
  }

  @override
  String get siloNativeOfferUse => 'Silo használata';

  @override
  String get siloNativeOfferKeep => 'Jellyfin megtartása';

  @override
  String get siloAppUpdateRequired =>
      'Ehhez a Silo-szerverhez a Moonfin újabb verziója szükséges. A használathoz frissítsd a Moonfin alkalmazást.';

  @override
  String get siloServerUpdateRequired =>
      'Ez a Silo-szerver túl régi a Moonfin jelenlegi verziójához. A használathoz frissítsd a Silo-szervert.';

  @override
  String get siloTooManyAttempts => 'Túl sok próbálkozás. Próbáld újra később.';

  @override
  String siloTooManyAttemptsWait(String wait) {
    return 'Túl sok próbálkozás. Próbáld újra ennyi idő múlva: $wait.';
  }

  @override
  String get siloServerBusy =>
      'A szerver foglalt vagy még indul. Próbáld újra később.';

  @override
  String siloServerBusyWait(String wait) {
    return 'A szerver foglalt vagy még indul. Próbáld újra $wait múlva.';
  }

  @override
  String siloWaitSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count másodperc',
      one: '1 másodperc',
    );
    return '$_temp0';
  }

  @override
  String siloWaitMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count perc',
      one: '1 perc',
    );
    return '$_temp0';
  }

  @override
  String get siloPlaybackUnavailable =>
      'A lejátszás nem elérhető ezen a Silo-szerveren.';

  @override
  String get siloPlaybackUpdateRequired =>
      'A lejátszáshoz ezen a Silo-szerveren a Moonfin újabb verziója szükséges.';

  @override
  String get siloPlaybackEndedOnServer =>
      'A lejátszást leállították a Silo-szerveren.';

  @override
  String get siloPlaybackStoppedOnServer =>
      'A lejátszást leállították a Silo-szerveren.';

  @override
  String siloPinTitle(String name) {
    return 'PIN-kód: $name';
  }

  @override
  String get siloPinHint => 'PIN';

  @override
  String get siloPinUnlock => 'Feloldás';

  @override
  String get siloPinRemember => 'PIN megjegyzése ezen az eszközön';

  @override
  String get siloPinWrong => 'Ez a PIN-kód hibás.';

  @override
  String get siloPinLocked => 'Túl sok hibás PIN-kód. Próbáld újra később.';

  @override
  String siloPinLockedWait(String wait) {
    return 'Túl sok hibás PIN-kód. Próbáld újra ennyi idő múlva: $wait.';
  }

  @override
  String get siloPinFailed =>
      'Nem sikerült ellenőrizni a PIN-kódot. Próbáld újra.';

  @override
  String trailerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count előzetes',
      one: '1 előzetes',
    );
    return '$_temp0';
  }

  @override
  String trailerNumber(int number) {
    return '$number. előzetes';
  }

  @override
  String get subtitled => 'Feliratos';

  @override
  String get rommAccount => 'RomM-fiók';

  @override
  String get rommAccountIntro =>
      'Kapcsold össze a RomM-fiókodat, hogy a saját RomM-könyvtáradból játszhass, és a mentéseidet is ott őrizd meg.';

  @override
  String get rommLinkAccount => 'RomM-fiók összekapcsolása';

  @override
  String get rommLinkInstructions =>
      'Jelentkezz be a RomM felületén, és add meg ezt a kódot a fiókod összekapcsolásához.';

  @override
  String rommLinkScanOrVisit(String url) {
    return 'Olvasd be a QR-kódot a telefonoddal, vagy nyisd meg ezt a címet: $url';
  }

  @override
  String get rommOpen => 'RomM megnyitása';

  @override
  String get rommWaitingForApproval =>
      'Várakozás a kód jóváhagyására a RomM felületén...';

  @override
  String rommLinkedAs(String username) {
    return 'Összekapcsolva: $username';
  }

  @override
  String get rommLinked => 'A RomM-fiókod össze van kapcsolva.';

  @override
  String get rommUnlinkNote =>
      'A szétkapcsolás után a Moonfin nem használja tovább a RomM-kulcsodat. A kulcs megmarad a RomM-fiókodban, amíg el nem távolítod onnan az API-tokenek közül.';

  @override
  String get rommUnlink => 'Leválasztás';

  @override
  String get rommLinkExpired =>
      'A kód a jóváhagyás előtt lejárt. Új kód kéréséhez indítsd újra az összekapcsolást.';

  @override
  String get rommLinkDenied =>
      'Az összekapcsolást elutasították a RomM felületén.';

  @override
  String get rommUnreachable =>
      'A Moonfin nem érte el a RomM-szervert. Próbáld újra egy pillanat múlva.';

  @override
  String get rommNotAvailable => 'Ezen a szerveren nincs RomM-könyvtár.';

  @override
  String get rommAccountLoadFailed => 'Nem sikerült betölteni a RomM-fiókodat.';

  @override
  String get reviews => 'Vélemények';

  @override
  String get detailSectionReviews => 'Vélemények';

  @override
  String spotlightReviewsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vélemény',
      one: '1 vélemény',
    );
    return '$_temp0';
  }

  @override
  String get readOnTmdb => 'Olvasás a TMDB oldalán';

  @override
  String get addServerButtonSubtitle =>
      'Cím alapján, vagy Plex- vagy Emby Connect-fiókkal';

  @override
  String get addServerChooseHow => 'Válaszd ki, hogyan szeretnél csatlakozni.';

  @override
  String get addServerAddressChoice =>
      'Jellyfin-, Emby- vagy Silo-szerver a helyi hálózaton vagy online';

  @override
  String get addServerPlexChoice =>
      'A Plex-fiókod használata a hozzá tartozó szerverek megkereséséhez';

  @override
  String get addServerAddressHelp =>
      'Ugyanaz a cím, amit böngészőben is megnyitsz, a porttal együtt.';

  @override
  String get addServerDetectNote =>
      'Jellyfin-, Emby- és Silo-szerverekkel működik. Plex-cím esetén a Plex-bejelentkezés nyílik meg.';

  @override
  String addServerChecking(String address) {
    return 'Ellenőrzés: $address';
  }

  @override
  String get addServerUnreachableDetail =>
      'Ellenőrizd a címet és a portot, valamint hogy fut-e a szerver.';

  @override
  String get addServerFound => 'Szerver megtalálva';

  @override
  String get addServerFoundNote =>
      'Lépj tovább, és válaszd ki, ki jelentkezik be.';

  @override
  String get addServerUseDifferentAddress => 'Másik cím használata';

  @override
  String musicArtistCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count előadó',
      one: '1 előadó',
    );
    return '$_temp0';
  }

  @override
  String musicSongCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dal',
      one: '1 dal',
    );
    return '$_temp0';
  }

  @override
  String musicPlaylistCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lejátszási lista',
      one: '1 lejátszási lista',
    );
    return '$_temp0';
  }

  @override
  String musicPlayCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lejátszás',
      one: '1 lejátszás',
    );
    return '$_temp0';
  }

  @override
  String get allArtists => 'Minden előadó';

  @override
  String get libraryZToA => 'Z-től A-ig';

  @override
  String get musicSortYear => 'Év';

  @override
  String get musicFilter => 'Szűrő';

  @override
  String get musicGenreFilterTitle => 'Szűrés műfaj szerint';

  @override
  String get openAlbum => 'Album megnyitása';

  @override
  String get openPlaylist => 'Lejátszási lista megnyitása';

  @override
  String get allSongsAToZ => 'Minden dal A–Z';

  @override
  String get musicMix => 'Mix';

  @override
  String get musicMixEverything => 'Minden';

  @override
  String get musicMixEverythingSubtitle => '300 véletlenszerű dal';

  @override
  String get mostPlayed => 'Legtöbbször lejátszott';

  @override
  String get musicMixMostPlayedSubtitle => 'A top 100-as listád';

  @override
  String get musicMixFreshArrivals => 'Friss újdonságok';

  @override
  String get musicMixFreshArrivalsSubtitle => 'A legújabb 100 dal';

  @override
  String get musicMixRediscover => 'Újrafelfedezés';

  @override
  String get musicMixRediscoverSubtitle =>
      'Kedvenceid, amelyeket régóta nem hallgattál';

  @override
  String get musicSortMostAlbums => 'Legtöbb album';

  @override
  String bookSeriesPosition(int index, int total) {
    return '$index. könyv (összesen $total)';
  }

  @override
  String bookFavoriteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kedvenc',
      one: '1 kedvenc',
    );
    return '$_temp0';
  }

  @override
  String get bookSortZToA => 'Z-től A-ig';

  @override
  String get bookSortMostTitles => 'Legtöbb cím';

  @override
  String get bookSurpriseMe => 'Lepj meg';

  @override
  String get bookShuffleAudiobooks => 'Hangoskönyvek keverése';

  @override
  String get bookStartReading => 'Olvasás megkezdése';

  @override
  String get bookOtherBooks => 'Egyéb könyvek';

  @override
  String get bookDiscoverSearchBooks => 'Keresés itt: Open Library';

  @override
  String get bookDiscoverSearchAudiobooks => 'Keresés itt: LibriVox';

  @override
  String get bookDiscoverFeatured => 'Kiemelt';

  @override
  String get bookReaderControlsAutoHide =>
      'A vezérlők automatikusan elrejtődnek';

  @override
  String get bookReaderControlsStayVisible => 'A vezérlők láthatók maradnak';

  @override
  String get settingsLivePreview => 'Élő előnézet';

  @override
  String get settingsHide => 'Hide settings';

  @override
  String get settingsShow => 'Show settings';

  @override
  String settingsPreviewShowsOn(String screen) {
    return 'Megjelenik ezen az előnézeten: $screen';
  }

  @override
  String get settingsPreviewNotShown => 'Nem jelenik meg az előnézetben';

  @override
  String settingsPreviewAudioRowsOffInHomeRows(String group, String disabled) {
    return 'Az Albumok, az Előadók és a Hanglejátszási listák mind ki vannak kapcsolva. Ha szeretnél megjeleníteni egyet, lépj a Sorok oldalra, majd ebben a részben ($disabled) nyisd meg ezt a csoportot ($group), és kapcsold be.';
  }

  @override
  String settingsPreviewAudioRowsOffInHomeRowsSwitchOff(
    String setting,
    String group,
    String disabled,
  ) {
    return 'Ha látni szeretnéd az Albumok, az Előadók vagy a Hanglejátszási listák valamelyikét a Főoldalon, először kapcsold be ezt a beállítást: $setting. Ezután lépj a Sorok oldalra, majd ebben a részben ($disabled) nyisd meg ezt a csoportot ($group), és kapcsold be az egyiket.';
  }

  @override
  String settingsPreviewCollectionsOffInHomeRows(
    String group,
    String disabled,
  ) {
    return 'A Gyűjtemények sor ki van kapcsolva. A megjelenítéséhez lépj a Sorok menübe, nyisd meg ezt: $group (itt: $disabled), és kapcsold be.';
  }

  @override
  String settingsPreviewCollectionsOffInHomeRowsSwitchOff(
    String setting,
    String group,
    String disabled,
  ) {
    return 'Ha a Főoldalon szeretnéd látni a Gyűjtemények sort, előbb kapcsold be ezt: $setting. Ezután lépj a Sorok menübe, nyisd meg ezt: $group (itt: $disabled), és kapcsold be.';
  }

  @override
  String get settingsPreviewRowsOffInKidsMode =>
      'A Gyerek mód elrejti ezeket a sorokat a Főoldalon, ezért ezek a beállítások nem módosítják a megjelenését.';

  @override
  String settingsPreviewNeedsRowInRows(String disabled) {
    return 'Kapcsold be valamelyik sort a Sorok menüben (itt: $disabled)';
  }

  @override
  String settingsPreviewNeedsSwitchAndRow(String setting) {
    return 'Kapcsold be ezt: $setting, majd kapcsolj be egy sort a Sorok menüben';
  }

  @override
  String get settingsPreviewKeptOffByKidsMode =>
      'A Gyerek mód ezt elrejti a Főoldalon';

  @override
  String get settingsPreviewAudioRowsEmpty =>
      'Nincs megjeleníthető zene, ezért a Főoldal kihagyja ezeket a sorokat.';

  @override
  String get settingsPreviewRowsEmpty =>
      'Ezekben a sorokban nincs megjeleníthető tartalom, ezért a Főoldal kihagyja őket.';

  @override
  String get settingsPreviewCollectionsEmpty =>
      'Nincs megjeleníthető gyűjtemény, ezért a Főoldal kihagyja ezt a sort.';

  @override
  String get settingsPreviewShowEpisodesNote =>
      'Ez csak a Sorok menüben hozzáadott különálló gyűjtemények sorait módosítja. A Gyűjtemények sor változatlan marad.';

  @override
  String get settingsPreviewSaved => 'Mentve';

  @override
  String get smartSearch => 'Intelligens keresés';

  @override
  String smartSearchOnSeerr(String seerr) {
    return 'Okos keresés itt: $seerr';
  }

  @override
  String get calendar => 'Naptár';

  @override
  String get showCalendarButton => 'Naptár gomb megjelenítése';

  @override
  String get showCalendarButtonSubtitle =>
      'A közelgő epizódok és filmek naptárának megjelenítése a navigációs sávon';

  @override
  String get calendarFullCalendar => 'Teljes naptár';

  @override
  String get calendarUpcoming => 'Közelgő';

  @override
  String get calendarRecentlyAired => 'Nemrég sugárzott';

  @override
  String get calendarRemindMe => 'Emlékeztess';

  @override
  String get calendarReminderSet => 'Emlékeztető beállítva';

  @override
  String get calendarReminderFailed => 'Nem sikerült menteni az emlékeztetőt';

  @override
  String get calendarReadyToWatch => 'Megtekintésre kész';

  @override
  String get calendarComingUpThisWeek => 'A héten várható';

  @override
  String get calendarNothingUpcoming => 'Nincs közelgő tartalom';

  @override
  String get calendarNothingRecent => 'Mostanában nem került adásba semmi';

  @override
  String get calendarEmptyDay => 'Ezen a napon nincs semmi';

  @override
  String get calendarStartsIn => 'Kezdésig';

  @override
  String get calendarUnitDays => 'nap';

  @override
  String get calendarUnitHours => 'óra';

  @override
  String get calendarUnitMinutes => 'perc';

  @override
  String calendarDayAtTime(String day, String time) {
    return '$day, $time';
  }

  @override
  String get calendarAllDay => 'Egész nap';

  @override
  String get calendarBadgeSeriesPremiere => 'Sorozatpremier';

  @override
  String get calendarBadgeSeasonPremiere => 'Új évad';

  @override
  String get calendarBadgeSeasonFinale => 'Évadzáró';

  @override
  String get calendarBadgeMidseasonFinale => 'Évadközi finálé';

  @override
  String get calendarBadgeSeriesFinale => 'Sorozatfinálé';

  @override
  String get calendarBadgeNew => 'ÚJ';

  @override
  String get calendarStatusInLibrary => 'Könyvtárban';

  @override
  String get calendarNotMonitored => 'Nem figyelt';

  @override
  String get calendarMovieDetails => 'Film részletei';

  @override
  String get calendarProblemAdminsOnly =>
      'Ezen a szerveren a naptár csak adminisztrátoroknak érhető el.';

  @override
  String get calendarProblemNeedsSeerr =>
      'A naptár betöltéséhez egy rendszergazdának be kell jelentkeznie a Seerrbe a Moonfinban.';

  @override
  String get calendarProblemNotConfigured =>
      'Még nincs összekapcsolt Sonarr- vagy Radarr-szerver.';

  @override
  String get calendarProblemFailed => 'Nem sikerült betölteni a naptárat.';

  @override
  String get calendarSettingsSubtitle =>
      'A naptár stílusa, szűrői és műveletei';

  @override
  String get calendarSettingsView => 'Megtekintés';

  @override
  String get calendarSettingsStyle => 'Naptár stílusa';

  @override
  String get calendarSettingsStyleDescription =>
      'Mit nyisson meg a Naptár gomb. A teljes hónap mindkét esetben egy gombnyomásra van.';

  @override
  String get calendarSettingsStyleAgenda => 'Ütemterv';

  @override
  String get calendarSettingsStyleCountdown => 'Visszaszámlálás';

  @override
  String get calendarSettingsWeekStart => 'A hét első napja';

  @override
  String get calendarSettingsWhatShows => 'Megjelenített tartalmak';

  @override
  String get calendarSettingsScope => 'Megjelenítés';

  @override
  String get calendarSettingsScopeDescription =>
      'A Saját sorozatok opció csak a kedvencnek jelölt vagy elkezdett sorozatokat mutatja';

  @override
  String get calendarSettingsScopeEverything => 'Minden';

  @override
  String get calendarSettingsScopeMyShows => 'Saját sorozatok';

  @override
  String get calendarSettingsUnmonitored => 'Nem figyelt elemek megjelenítése';

  @override
  String get calendarSettingsUnmonitoredSubtitle =>
      'Azokat az epizódokat és filmeket is listázza, amelyeket a Sonarr és a Radarr nem jelölt ki letöltésre';

  @override
  String get calendarSettingsSpecials => 'Különlegességek';

  @override
  String get calendarSettingsSpecialsSubtitle =>
      '0. évad epizódjai, például extrák és ünnepi különkiadások';

  @override
  String get calendarSettingsBadges => 'Premier- és finálécímkék';

  @override
  String get calendarSettingsBadgesSubtitle =>
      'Premierek, finálék és új évadok jelölése';

  @override
  String get calendarSettingsColorBy => 'Színezés alapja';

  @override
  String get calendarSettingsColorByDescription =>
      'A típus megkülönbözteti az epizódokat a filmektől. Az állapot azt mutatja, mi van a könyvtáradban, mi következik, és mi hiányzik.';

  @override
  String get calendarSettingsColorByType => 'Típus';

  @override
  String get calendarSettingsImageType => 'Kártyakép';

  @override
  String get calendarSettingsImageTypeDescription =>
      'A visszaszámláló sorok grafikája';

  @override
  String get calendarSettingsSpoilerSafe => 'Spoilermentes';

  @override
  String get calendarSettingsSpoilerSafeSubtitle =>
      'Elrejti az epizódcímeket és jelenetképeket azoknál a sorozatoknál, amelyeknél lemaradásban vagy';

  @override
  String get calendarSettingsActions => 'Műveletek';

  @override
  String get calendarSettingsSelectAction => 'Elem kiválasztása';

  @override
  String get calendarSettingsSelectActionDescription =>
      'Mit tegyen az OK gomb vagy egy koppintás a könyvtáradban már meglévő tartalmaknál';

  @override
  String get calendarSettingsSelectDetails => 'Részletek megnyitása';

  @override
  String get calendarSettingsSelectPlay => 'Lejátszás, ha a könyvtárban van';

  @override
  String get calendarSettingsRequestButton => 'Kérés gomb';

  @override
  String get calendarSettingsRequestButtonSubtitle =>
      'A Seerr-kérés gomb megjelenítése a hiányzó filmeknél és évadoknál';

  @override
  String get calendarSettingsReminders => 'Emlékeztetők';

  @override
  String get calendarSettingsRemindersSubtitle =>
      'Az „Emlékeztess” gomb megjelenítése, amely értesítést küld, amikor egy tartalom bekerül a könyvtáradba';

  @override
  String get calendarRowSeeAll => '„Összes megtekintése” kártya';

  @override
  String get calendarRowSeeAllSubtitle =>
      'A közelgő sorok lezárása a naptárat megnyitó kártyával';

  @override
  String get showNextAirDate => 'Következő adás dátuma a végén';

  @override
  String get showNextAirDateSubtitle =>
      'Ha a következő epizód még nincs a könyvtáradban, az epizód végi kártyán látszik a vetítés ideje';

  @override
  String get afterHoursTitle => 'After Hours';

  @override
  String get afterHoursUnlocked => 'After Hours feloldva';

  @override
  String afterHoursPressesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Még $count gombnyomás',
      one: 'Még 1 gombnyomás',
    );
    return '$_temp0';
  }

  @override
  String afterHoursTapsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Még $count koppintás',
      one: 'Még 1 koppintás',
    );
    return '$_temp0';
  }

  @override
  String get afterHoursPlay => 'Lejátszás';

  @override
  String get afterHoursLeaderboards => 'Ranglisták';

  @override
  String get afterHoursTop3 => 'Top 3';

  @override
  String afterHoursScoresFrom(String server) {
    return 'Pontszámok a szerverről: $server';
  }

  @override
  String get afterHoursScoresOnDevice => 'Pontszámok ezen az eszközön';

  @override
  String get afterHoursGameOver => 'Vége a játéknak';

  @override
  String afterHoursNewRank(int rank) {
    return 'Új $rank. hely a ranglistán';
  }

  @override
  String get afterHoursPlayAgain => 'Újrajátszás';

  @override
  String get afterHoursBackToArcade => 'Vissza a játékterembe';

  @override
  String get afterHoursArcade => 'Játékterem';

  @override
  String get afterHoursLandscapeNote => 'Játék közben fekvő tájolásra vált';

  @override
  String get afterHoursTouch => 'Érintés';

  @override
  String get afterHoursNewTag => 'ÚJ';

  @override
  String get afterHoursNoScores => 'Még nincsenek pontszámok';

  @override
  String get afterHoursPerfect => 'TÖKÉLETES';

  @override
  String get afterHoursBoxSet => 'DÍSZDOBOZ';

  @override
  String get afterHoursBufferRun => 'Pufferfutam';

  @override
  String get afterHoursBufferRunGenre =>
      'Végtelen futójáték gravitációváltással';

  @override
  String get afterHoursBufferRunPitch =>
      'A betöltőképernyő futója végre tényleg elindul valahová. Dupla ugrásnál megfordul a gravitáció, és a plafonon fut tovább.';

  @override
  String get afterHoursBufferRunRemote =>
      'OK: ugrás, levegőben újra: átfordulás. Le: csúszás. A plafonon a Fel és Le felcserélődik.';

  @override
  String get afterHoursBufferRunTouch =>
      'Koppints: ugrás, levegőben újra: átfordulás. Legyints a futóoldal felé a becsúszáshoz.';

  @override
  String get afterHoursFastForward => 'Gyorstekerés';

  @override
  String get afterHoursFastForwardGenre => 'Háromsávos futójáték';

  @override
  String get afterHoursFastForwardPitch =>
      'Sprint végig a mozi előterének három folyosóján. Ugord át az alacsony akadályokat, és ne feledd: a popcornkocsik senki elől nem térnek ki.';

  @override
  String get afterHoursFastForwardRemote => 'Fel és Le: sávváltás. OK: ugrás.';

  @override
  String get afterHoursFastForwardTouch =>
      'Legyints fel vagy le a sávváltáshoz. Koppints az ugráshoz.';

  @override
  String get afterHoursCableCrawl => 'Kábelkúszás';

  @override
  String get afterHoursCableCrawlGenre => 'Rácsos kígyójáték';

  @override
  String get afterHoursCableCrawlPitch =>
      'Irányíts egy HDMI-kábelt a TV-szekrény mögött, és csatlakoztasd a jelhez. Minden jelcsík hosszabbá teszi.';

  @override
  String get afterHoursCableCrawlRemote =>
      'A nyilakkal kanyarodsz. A kábel soha nem áll meg.';

  @override
  String get afterHoursCableCrawlTouch => 'Legyints a kanyarodáshoz.';

  @override
  String get afterHoursCaseStack => 'Toktorony';

  @override
  String get afterHoursCaseStackGenre => 'Egygombos toronyépítő';

  @override
  String get afterHoursCaseStackPitch =>
      'Építs polcmagas tornyot a saját könyvtárad címeit rejtő Blu-ray-tokokból. Ami túllóg a szélén, azt levágja, ezért tedd le őket hajszálpontosan.';

  @override
  String get afterHoursCaseStackRemote => 'OK: tok leejtése.';

  @override
  String get afterHoursCaseStackTouch => 'Koppints bárhová a leejtéshez.';

  @override
  String get afterHoursPixelPurge => 'Pixelirtás';

  @override
  String get afterHoursPixelPurgeGenre => 'Ütős téglatörő';

  @override
  String get afterHoursPixelPurgePitch =>
      'Egy rossz kódolás kockás képhibákkal töltötte meg a képet, amelyek másodpercenként lejjebb kúsznak. Pattogtasd a lejátszás gombot a folyamatjelző sávon, hogy eltüntesd őket, mielőtt elérik.';

  @override
  String get afterHoursPixelPurgeRemote =>
      'A bal és jobb gombbal csúsztathatod a folyamatjelzőt. A labda magától indul.';

  @override
  String get afterHoursPixelPurgeTouch =>
      'Húzd az ujjad a folyamatjelző mozgatásához.';

  @override
  String get afterHoursHowToPlay => 'Hogyan kell játszani';

  @override
  String get afterHoursStart => 'Kezdés';

  @override
  String get afterHoursBackToGame => 'Vissza a játékhoz';

  @override
  String get afterHoursEnemies => 'Ellenségek';

  @override
  String get afterHoursObstacles => 'Akadályok';

  @override
  String get afterHoursPowerups => 'Erősítők';

  @override
  String get afterHoursCastShieldLine => 'Pajzs, amely egy találatot felfog.';

  @override
  String get afterHoursCastPointsLine => '25 pont darabja.';

  @override
  String get afterHoursCastLagBat => 'Lagdenevér';

  @override
  String get afterHoursCastLagBatLine =>
      'Fejmagasságban csap le. Csússz át alatta.';

  @override
  String get afterHoursCastGremlin => 'Zajgremlin';

  @override
  String get afterHoursCastGremlinLine =>
      'A padlón vagy a plafonon ugrál feléd. Ugord át.';

  @override
  String get afterHoursCastCable => 'Kábeltekercs';

  @override
  String get afterHoursCastCableLine =>
      'Alacsony, a padlón vagy a plafonon van. Ugord át.';

  @override
  String get afterHoursCastBanner => 'Pufferelő banner';

  @override
  String get afterHoursCastBannerLine =>
      'Csússz át a tábla alatt. A rúdja a túloldalon fal.';

  @override
  String get afterHoursCastSkipIntro => 'Bevezető átugrása';

  @override
  String get afterHoursCastSkipIntroLine =>
      'Három másodperc száguldás, ami mindent szétzúz.';

  @override
  String get afterHoursCastPopcorn => 'Popcorn';

  @override
  String get afterHoursCastRollingReel => 'Elszabadult tekercs';

  @override
  String get afterHoursCastRollingReelLine =>
      'Gyorsabban gurul a sávodban, mint ahogy futsz. Ugord át.';

  @override
  String get afterHoursCastUsher => 'Jegyszedő';

  @override
  String get afterHoursCastUsherLine => 'Feléd sétál, és egyszer sávot vált.';

  @override
  String get afterHoursCastVelvetRope => 'Bársonykötél';

  @override
  String get afterHoursCastVelvetRopeLine =>
      'Alacsony. Ugord át, vagy válts sávot.';

  @override
  String get afterHoursCastPopcornCart => 'Popcornkocsi';

  @override
  String get afterHoursCastPopcornCartLine =>
      'Túl magas az ugráshoz. Válts sávot.';

  @override
  String get afterHoursCastFrontRowPass => 'Első soros belépő';

  @override
  String get afterHoursCastMagnet => 'Mágnes';

  @override
  String get afterHoursCastMagnetLine =>
      'Nyolc másodpercig minden sávból vonzza a jegyeket.';

  @override
  String get afterHoursCastTicket => 'Mozijegy';

  @override
  String get afterHoursCastBug => 'Zavarbogár';

  @override
  String get afterHoursCastBugLine => 'Véletlenszerűen bóklászik.';

  @override
  String get afterHoursCastTangle => 'Gubanc';

  @override
  String get afterHoursCastTangleLine => 'Lassan üldözi a csatlakozódat.';

  @override
  String get afterHoursCastStatic => 'Statikus';

  @override
  String get afterHoursCastStaticLine =>
      'Halott mező. Minden harmadik jelnél jelenik meg egy.';

  @override
  String get afterHoursCastBrick => 'Tápkocka';

  @override
  String get afterHoursCastBrickLine =>
      'Egy 2×2-es blokk minden ötödik jelnél.';

  @override
  String get afterHoursCastGhost => 'Szellem';

  @override
  String get afterHoursCastGhostLine =>
      'Öt másodpercig mindenen átmész, csak a szélén nem.';

  @override
  String get afterHoursCastSnip => 'Nyissz';

  @override
  String get afterHoursCastSnipLine => 'Félbevágja a kábelt bónuszpontokért.';

  @override
  String get afterHoursCastSignal => 'Jel';

  @override
  String get afterHoursCastSignalLine => 'Pontok és még két szakasz.';

  @override
  String get afterHoursCastShelfCat => 'Polcmacska';

  @override
  String get afterHoursCastShelfCatLine =>
      'Rácsap a beérkező tokra, így az gyorsabban csúszik.';

  @override
  String get afterHoursCastBluCase => 'Blu-ray-tok';

  @override
  String get afterHoursCastBluCaseLine =>
      'Egy cím a könyvtáradból. A kilógó szélét levágjuk.';

  @override
  String get afterHoursCastSteelbook => 'Steelbook';

  @override
  String get afterHoursCastSteelbookLine =>
      'Minden tizedik tok. Sokkal gyorsabban csúszik.';

  @override
  String get afterHoursCastPerfect => 'Tökéletes leejtés';

  @override
  String get afterHoursCastPerfectLine =>
      'Pontos leejtéssel a torony kicsit szélesebb lesz.';

  @override
  String get afterHoursCastBoxSet => 'Díszdoboz';

  @override
  String get afterHoursCastBoxSetLine =>
      'Három tökéletes leejtés egymás után jócskán kiszélesíti.';

  @override
  String get afterHoursCastDeadPixel => 'Halott pixel';

  @override
  String get afterHoursCastDeadPixelLine =>
      'Kiütött blokkból hullik. Elkapva rövidül a keresősáv.';

  @override
  String get afterHoursCastMacroblock => 'Makroblokk';

  @override
  String get afterHoursCastMacroblockLine => 'Egy találat eltünteti.';

  @override
  String get afterHoursCastKeyframe => 'Kulcskocka';

  @override
  String get afterHoursCastKeyframeLine =>
      'Három találatot bír, és erősítőt dob.';

  @override
  String get afterHoursCastHdrLine =>
      'Nyolc másodpercig dupla széles keresősáv.';

  @override
  String get afterHoursCastBufferNet => 'Puffer';

  @override
  String get afterHoursCastBufferNetLine =>
      'Háló a keresősáv alatt, egy hibát kivéd.';

  @override
  String get afterHoursBufferRunCardTouch =>
      'Koppints: ugrás, levegőben újra: átfordulás. Legyints az oldalad felé: becsúszás.';

  @override
  String get afterHoursPixelPurgeCardRemote =>
      'Balra és Jobbra: a keresősáv mozgatása.';

  @override
  String get remoteMediaNotificationTitle => 'Értesítés távoli lejátszásról';

  @override
  String get remoteMediaNotificationSubtitle =>
      'Rendszerszintű médiavezérlők megjelenítése, ha egy másik eszközön nézel tartalmat';

  @override
  String get remoteActivityWatching => 'Megtekintés a Moonfinban';

  @override
  String get remoteActivityListening => 'Hallgatás a Moonfinban';

  @override
  String get clickpadSeeking => 'Tekerés engedélyezése a kattintófelületen';

  @override
  String get clickpadSeekingDescription =>
      'Mikor tekerhetsz a bal és jobb gombbal, illetve az érintőfelületen történő legyintéssel. Egyébként az első csak megjeleníti a vezérlőket.';

  @override
  String get clickpadSeekingControlsVisible => 'Ha a vezérlők látszanak';

  @override
  String get clickpadSeekingPausedOnly => 'Csak szüneteltetéskor';

  @override
  String get topNavbarStyle => 'Felső sáv stílusa';

  @override
  String get topNavbarStyleClassic => 'Klasszikus';

  @override
  String get topNavbarStyleTabline => 'Lapvonal';

  @override
  String get topNavbarStyleAtlas => 'Atlasz';

  @override
  String get topNavbarStyleClassicHint => 'A hagyományos sáv';

  @override
  String get topNavbarStyleTablineHint =>
      'Aláhúzott szöveges lapok, háttér nélkül';

  @override
  String get topNavbarStyleAtlasHint =>
      'A lapok parancsikonokat és borítóképeket mutató panelt nyitnak meg';

  @override
  String get sidebarStyle => 'Oldalsáv stílusa';

  @override
  String get sidebarStyleClassic => 'Klasszikus';

  @override
  String get sidebarStyleReel => 'Tekercs';

  @override
  String get sidebarStyleMosaic => 'Mozaik';

  @override
  String get sidebarStyleClassicHint => 'A hagyományos oldalsáv';

  @override
  String get sidebarStyleReelHint => 'A menüpontok között forgó kerék';

  @override
  String get sidebarStyleMosaicHint => 'Csempepanel a könyvtárak képeivel';

  @override
  String navContinueIn(String section) {
    return 'Folytatás: $section';
  }

  @override
  String navFeatured(String title) {
    return 'Kiemelt: $title';
  }

  @override
  String get navOpenMenu => 'Menü megnyitása';

  @override
  String get navReelSwipeHint =>
      'Legyints a forgatáshoz, koppints a közepére a megnyitáshoz';

  @override
  String siloSectionBecauseYouEnjoy(String genres) {
    return 'Kedvelt műfajaid alapján: $genres';
  }

  @override
  String get siloSectionBecauseYouWatched => 'Mert megnézted';

  @override
  String siloSectionBecauseYouWatchedTitle(String title) {
    return 'Mert megnézted ezt: $title';
  }

  @override
  String get siloSectionForYou => 'Neked';

  @override
  String get siloSectionHiddenGems => 'Rejtett gyöngyszemek';

  @override
  String get siloSectionHighlyRatedInLibrary =>
      'Magas értékelésű címek a könyvtáradban';

  @override
  String get siloSectionNextInYourSeries => 'Következő a sorozataidban';

  @override
  String get siloSectionPickedFromYourHistory => 'Az előzményeid alapján';

  @override
  String get siloSectionPopularOnServer => 'Népszerű ezen a szerveren';

  @override
  String get siloSectionProfilesLikeYouEnjoyed =>
      'A hozzád hasonló profiloknak tetszett';

  @override
  String get siloSectionRandomPicks => 'Véletlenszerű válogatás';

  @override
  String get siloSectionRecentlyAddedAudiobooks =>
      'Nemrég hozzáadott hangoskönyvek';

  @override
  String get siloSectionRecentlyAddedEbooks => 'Nemrég hozzáadott e-könyvek';

  @override
  String siloSectionRecentlyAddedIn(String library) {
    return 'Nemrég hozzáadott: $library';
  }

  @override
  String get siloSectionRecentlyAddedManga => 'Nemrég hozzáadott mangák';

  @override
  String get siloSectionRecentlyAddedMovies => 'Nemrég hozzáadott filmek';

  @override
  String get siloSectionRecentlyAddedTv => 'Nemrég hozzáadott sorozatok';

  @override
  String get siloSectionRecentlyReleasedAudiobooks =>
      'Nemrég megjelent hangoskönyvek';

  @override
  String get siloSectionRecentlyReleasedEbooks => 'Nemrég megjelent e-könyvek';

  @override
  String siloSectionRecentlyReleasedEpisodesIn(String library) {
    return 'Nemrég megjelent epizódok: $library';
  }

  @override
  String siloSectionRecentlyReleasedIn(String library) {
    return 'Nemrég megjelent: $library';
  }

  @override
  String get siloSectionRecentlyReleasedManga => 'Nemrég megjelent mangák';

  @override
  String get siloSectionRecentlyReleasedMovies => 'Nemrég megjelent filmek';

  @override
  String get siloSectionRecommendedForYou => 'Neked ajánlott';

  @override
  String get siloSectionReturningShows => 'Visszatérő sorozatok';

  @override
  String get siloSectionSeasonalChristmasClassics => 'Karácsonyi klasszikusok';

  @override
  String get siloSectionSeasonalChristmasComedies => 'Karácsonyi vígjátékok';

  @override
  String get siloSectionSeasonalChristmasFamily => 'Családi karácsony';

  @override
  String get siloSectionSeasonalChristmasFavorites => 'Karácsonyi kedvencek';

  @override
  String get siloSectionSeasonalChristmasHallmark => 'Hallmark-karácsony';

  @override
  String get siloSectionSeasonalChristmasRomcoms =>
      'Karácsonyi romantikus vígjátékok';

  @override
  String get siloSectionSeasonalEasterFaith => 'Húsvéti történetek';

  @override
  String get siloSectionSeasonalEasterFamily => 'Húsvéti filmek';

  @override
  String get siloSectionSeasonalFamilyMovieNightFavorites =>
      'Családi kedvencek';

  @override
  String get siloSectionSeasonalFamilyMovieNight => 'Családi filmest';

  @override
  String get siloSectionSeasonalHalloweenAnimated => 'Animációs halloween';

  @override
  String get siloSectionSeasonalHalloweenFamily => 'Családi halloween';

  @override
  String get siloSectionSeasonalHalloweenFavorites => 'Halloweeni kedvencek';

  @override
  String get siloSectionSeasonalHalloweenHorror => 'Halloweeni horror';

  @override
  String get siloSectionSeasonalHalloweenTv => 'Halloweeni TV-műsorok';

  @override
  String get siloSectionSeasonalNewYearFavorites => 'Újévi filmek';

  @override
  String get siloSectionSeasonalSaturdayMorningCartoons =>
      'Szombat reggeli rajzfilmek';

  @override
  String get siloSectionSeasonalSaturdayMorningModern =>
      'Szombat reggeli kedvencek';

  @override
  String get siloSectionSeasonalSaturdayMorningNineties =>
      '90-es évek szombat reggelei';

  @override
  String get siloSectionSeasonalStPatricksIrishFilm => 'Ír filmek';

  @override
  String get siloSectionSeasonalStPatricksIrishTv => 'Ír sorozatok';

  @override
  String get siloSectionSeasonalSummerBlockbusters => 'Nyári kasszasikerek';

  @override
  String get siloSectionSeasonalSummerClassicSummer =>
      'Klasszikus nyári filmek';

  @override
  String get siloSectionSeasonalSummerNostalgia => 'Nyári nosztalgia';

  @override
  String get siloSectionSeasonalThanksgivingFavorites => 'Hálaadási filmek';

  @override
  String get siloSectionSeasonalThanksgivingFeelGood =>
      'Szívhez szóló kedvencek';

  @override
  String get siloSectionSeasonalValentinesFavorites =>
      'Valentin-napi kedvencek';

  @override
  String get siloSectionSeasonalValentinesLoveStories =>
      'Klasszikus szerelmes történetek';

  @override
  String get siloSectionSeasonalValentinesRomanticDramas => 'Romantikus drámák';

  @override
  String get siloSectionSeasonalValentinesRomcoms =>
      'Valentin-napi romantikus vígjátékok';

  @override
  String get siloSectionSeasonalPicks => 'Szezonális válogatás';

  @override
  String siloSectionTopGenre(String genre) {
    return 'Legjobb: $genre';
  }

  @override
  String get siloSectionTopPicksToday => 'A nap ajánlatai';

  @override
  String get siloSectionTopRated => 'Legjobbra értékelt';

  @override
  String get siloSectionTopRatedMovies => 'Legjobbra értékelt filmek';

  @override
  String get siloSectionTopRatedTv => 'Legjobbra értékelt sorozatok';

  @override
  String get siloSectionTrendingOnServer => 'Felkapott a szerveren';

  @override
  String get siloSectionTrendingThisWeek => 'A hét felkapottjai';

  @override
  String get recordingsScopeMine => 'Saját';

  @override
  String get recordingsScopeEveryone => 'Mindenkié';

  @override
  String get myRecordings => 'Saját felvételek';

  @override
  String get myRecordingsEmpty => 'Az ütemezett felvételeid itt jelennek meg.';

  @override
  String get addToMyRecordings => 'Hozzáadás a saját felvételeimhez';

  @override
  String get addedToMyRecordings => 'Hozzáadva a saját felvételeimhez';

  @override
  String get addSeriesToMyRecordings =>
      'Sorozat hozzáadása a saját felvételeimhez';

  @override
  String ownerRecordingOne(String name) {
    return '$name rögzíti ezt';
  }

  @override
  String ownerRecordingTwo(String first, String second) {
    return '$first és $second rögzítik ezt';
  }

  @override
  String ownerRecordingMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'További $count felhasználó rögzíti ezt',
    );
    return '$_temp0';
  }

  @override
  String ownerWaitingOne(String name) {
    return '$name szintén erre vár';
  }

  @override
  String ownerWaitingTwo(String first, String second) {
    return '$first és $second szintén erre várnak';
  }

  @override
  String ownerWaitingMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'További $count felhasználó is vár erre',
    );
    return '$_temp0';
  }

  @override
  String sharedCancelOne(String name) {
    return 'Másnál is szerepel a Saját felvételek között ($name). A megszakítás mindenkinél leállítja.';
  }

  @override
  String sharedCancelTwo(String first, String second) {
    return 'Másoknál is szerepel a Saját felvételek között ($first és $second). A megszakítás mindenkinél leállítja.';
  }

  @override
  String sharedCancelMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'További $count felhasználónál is szerepel a Saját felvételek között. A lemondás mindenkinél leállítja.',
    );
    return '$_temp0';
  }

  @override
  String sharedDeleteOne(String name) {
    return 'Ez $name saját felvételei között is szerepel. A törlés mindenkinél eltávolítja.';
  }

  @override
  String sharedDeleteTwo(String first, String second) {
    return 'Ez $first és $second saját felvételei között is szerepel. A törlés mindenkinél eltávolítja.';
  }

  @override
  String sharedDeleteMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'További $count felhasználónál is szerepel a Saját felvételek között. A törlés mindenkinél eltávolítja.',
    );
    return '$_temp0';
  }

  @override
  String get sharedKeep => 'Megtartás';

  @override
  String get sharedCancelForEveryone => 'Megszakítás mindenkinél';

  @override
  String get sharedDeleteForEveryone => 'Törlés mindenkinél';

  @override
  String get sharedSeriesChange =>
      'Más felhasználók is rögzítik ezt a sorozatot. A módosítások mindenkire érvényesek.';

  @override
  String get sharedKeepAsIs => 'Maradjon változatlan';

  @override
  String get sharedChangeForEveryone => 'Módosítás mindenkinél';

  @override
  String get showOriginalTitle => 'Eredeti cím megjelenítése';

  @override
  String get showOriginalTitleDetailsDescription =>
      'Az eredeti cím megjelenítése a részletoldalakon, ha eltér a honosított címtől';

  @override
  String get showOriginalTitleLibraryDescription =>
      'Az eredeti cím megjelenítése a könyvtár elemeinél, ha eltér a honosított címtől';

  @override
  String get originalTitleModeOff => 'Ki';

  @override
  String get originalTitleModeReplace => 'Eredeti cím megjelenítése';

  @override
  String get originalTitleModeSubtitle => 'Megjelenítés alcímként';

  @override
  String get originalTitleModeParentheses => 'Megjelenítés zárójelben';

  @override
  String get readerLayoutSingle => 'Egyoldalas';

  @override
  String get readerLayoutTwoPage => 'Kétoldalas';

  @override
  String get readerLayoutVertical => 'Függőleges';

  @override
  String get readerRightToLeft => 'Jobbról balra (manga)';

  @override
  String get readerLeftToRight => 'Balról jobbra';

  @override
  String get readerThumbnails => 'Bélyegképek';

  @override
  String get readerHighlight => 'Kiemelés';

  @override
  String get readerHighlightSaved => 'Kiemelés elmentve';

  @override
  String get readerTextSelected => 'Szöveg kijelölve';

  @override
  String get readerSearchInDocument => 'Keresés a dokumentumban';

  @override
  String get readerContents => 'Tartalom';

  @override
  String get readerHighlights => 'Kiemelések';

  @override
  String get readerNoHighlights => 'Még nincsenek kiemelések';

  @override
  String get readerSettings => 'Olvasási beállítások';

  @override
  String get readerThemeOriginal => 'Eredeti';

  @override
  String get readerThemePaper => 'Papír';

  @override
  String get readerThemeQuiet => 'Nyugodt';

  @override
  String get readerThemeCalm => 'Nyugodt';

  @override
  String get readerThemeNight => 'Éjszakai';

  @override
  String get readerFontSystem => 'Rendszer';

  @override
  String get readerFontSerif => 'Talpas';

  @override
  String get readerFontSans => 'Talpatlan';

  @override
  String get readerFontMono => 'Monó';

  @override
  String get readerJustify => 'Sorkizárt';

  @override
  String get readerBold => 'Félkövér';

  @override
  String get readerScroll => 'Görgetés';

  @override
  String get readerInvertColors => 'Színek invertálása';

  @override
  String get readerMarkRead => 'Megjelölés olvasottként';

  @override
  String get readerReload => 'Újratöltés';

  @override
  String get readerFontBook => 'Könyv';

  @override
  String get readerLinkFailed => 'Nem sikerült megnyitni ezt a hivatkozást';

  @override
  String get readerFitPage => 'Oldalhoz igazítás';

  @override
  String get readerFitWidth => 'Szélességhez igazítás';

  @override
  String get readerFitHeight => 'Magassághoz igazítás';

  @override
  String get readerZoom => 'Nagyítás';

  @override
  String get readerReadNextIssue => 'Következő szám olvasása';

  @override
  String get readerPdfWrongPassword =>
      'Ezzel a jelszóval nem nyitható meg ez a PDF';

  @override
  String get shufflePickBadge => 'SEGÍTS VÁLASZTANI';

  @override
  String shufflePickProgress(int current, int total) {
    return 'Kérdés: $current/$total';
  }

  @override
  String shufflePickProgressShort(int current, int total) {
    return '$current/$total';
  }

  @override
  String get shufflePickYourAnswers => 'A VÁLASZAID';

  @override
  String get shufflePickChange => 'Módosítás';

  @override
  String shufflePickQuestionCaption(int number) {
    return '$number. KÉRDÉS';
  }

  @override
  String get shufflePickTypeTitle => 'Film vagy sorozat?';

  @override
  String get shufflePickTypeSub => 'Válassz egyet, vagy legyen bármelyik.';

  @override
  String get shufflePickMovie => 'Film';

  @override
  String get shufflePickShow => 'Sorozat';

  @override
  String get shufflePickEither => 'Bármelyik';

  @override
  String get shufflePickAnythingGoes => 'Bármi jöhet';

  @override
  String get shufflePickMovieOrShow => 'Film vagy sorozat';

  @override
  String shufflePickMovieCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString film',
      one: '1 film',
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
      other: '$countString sorozat',
      one: '1 sorozat',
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
      other: '$countString cím',
      one: '1 cím',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickLibraryTitle => 'Melyik könyvtár?';

  @override
  String get shufflePickLibrarySubMovies =>
      'Csak a filmeket tartalmazó könyvtárak jelennek meg.';

  @override
  String get shufflePickLibrarySubShows =>
      'Csak a sorozatokat tartalmazó könyvtárak jelennek meg.';

  @override
  String get shufflePickLibrarySubBoth =>
      'Csak a filmeket vagy sorozatokat tartalmazó könyvtárak jelennek meg.';

  @override
  String get shufflePickAllLibraries => 'Minden könyvtár';

  @override
  String get shufflePickGenreTitle => 'Milyen műfaj legyen?';

  @override
  String get shufflePickGenreSub => 'Válassz egyet, vagy hagyd nyitva.';

  @override
  String get shufflePickAnyGenre => 'Bármilyen műfaj';

  @override
  String get shufflePickTimeTitle => 'Mennyi időd van?';

  @override
  String get shufflePickTimeSub =>
      'Csak olyan filmekből válogatunk, amelyek beleférnek.';

  @override
  String get shufflePickTimeShort => '90 perc alatt';

  @override
  String get shufflePickTimeShortHint => 'Valami rövid';

  @override
  String get shufflePickTimeNormal => 'Kb. 2 óra';

  @override
  String get shufflePickTimeNormalHint => 'Egy átlagos filmeste';

  @override
  String get shufflePickTimeLong => 'Egy eposz';

  @override
  String get shufflePickTimeLongHint => 'Jöhetnek a hosszúak';

  @override
  String get shufflePickDoesntMatter => 'Mindegy';

  @override
  String get shufflePickAnyLength => 'Bármilyen hossz';

  @override
  String get shufflePickSeenTitle => 'Láttad már?';

  @override
  String get shufflePickSeenSub =>
      'Maradj az újdonságoknál, vagy nézz meg újra egy régi kedvencet.';

  @override
  String get shufflePickSomethingNew => 'Valami új';

  @override
  String get shufflePickSomethingNewHint => 'Még nem láttam';

  @override
  String get shufflePickRewatch => 'Újranézés';

  @override
  String get shufflePickRewatchHint => 'Egy régi kedvenc';

  @override
  String get shufflePickSeenOrNot => 'Látott vagy sem';

  @override
  String get shufflePickProgressTitle => 'Valami új vagy folytatás?';

  @override
  String get shufflePickProgressSub =>
      'Kezdj új sorozatot, vagy folytass egy megkezdettet.';

  @override
  String get shufflePickStartNew => 'Valami új kezdése';

  @override
  String get shufflePickStartNewHint => 'Még el nem kezdett sorozatok';

  @override
  String get shufflePickKeepWatching => 'Folytatás';

  @override
  String get shufflePickKeepWatchingHint => 'Folytasd ott, ahol abbahagytad';

  @override
  String get shufflePickNewOrStarted => 'Új vagy megkezdett';

  @override
  String get shufflePickSurprise => 'Lepj meg';

  @override
  String get shufflePickPicked => 'NEKED VÁLASZTOTTUK';

  @override
  String get shufflePickClosest => 'LEGKÖZELEBBI TALÁLAT';

  @override
  String shufflePickRelaxed(int count, String answers) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Semmi sem felelt meg minden válasznak, ezért ez az ajánlás figyelmen kívül hagyja ezeket a válaszaidat: $answers.',
      one:
          'Semmi sem felelt meg minden válasznak, ezért ez az ajánlás figyelmen kívül hagyja ezt a válaszodat: $answers.',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickRelaxSeen => 'láttad-e';

  @override
  String get shufflePickRelaxProgress => 'új vagy megkezdett';

  @override
  String get shufflePickRelaxTime => 'idő';

  @override
  String get shufflePickRelaxGenre => 'műfaj';

  @override
  String get shufflePickRelaxLibrary => 'könyvtár';

  @override
  String shufflePickAnd(String first, String second) {
    return '$first és $second';
  }

  @override
  String get shufflePickMoreInfo => 'További információ';

  @override
  String get shufflePickNotThisOne => 'Ne ezt';

  @override
  String get shufflePickShuffleAgain => 'Újrakeverés';

  @override
  String get shufflePickStartOver => 'Újrakezdés';

  @override
  String shufflePickCount(int current, int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$current. ajánlás ($totalString találatból)',
      one: '$current. ajánlás (1 találatból)',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickAlsoFits => 'EZ IS PASSZOL';

  @override
  String get shufflePickInProgress => 'Folyamatban';

  @override
  String get shufflePickNothing => 'Nincs miből választani';

  @override
  String get shufflePickLoadFailed => 'Nem sikerült betölteni a szerverről.';

  @override
  String get subtitleSyncTitle => 'Szinkronizálás a hanghoz';

  @override
  String get subtitleSyncAction => 'Szinkronizálás';

  @override
  String get subtitleSyncReset => 'Időzítés visszaállítása';

  @override
  String get subtitleSyncOriginalTiming => 'Eredeti időzítés';

  @override
  String get subtitleSyncHint =>
      'A szerver meghallgatja a hangot, és hozzáigazítja a feliratokat. Hosszabb videóknál ez néhány percig eltarthat.';

  @override
  String get subtitleSyncQueued => 'Várakozás a szerverre';

  @override
  String get subtitleSyncAnalyzing => 'Hang elemzése';

  @override
  String get subtitleSyncMatching => 'Feliratok illesztése';

  @override
  String get subtitleSyncAlreadySynced =>
      'A feliratok már illeszkednek a hanghoz.';

  @override
  String get subtitleSyncNoMatch =>
      'Ezek a feliratok nem illeszkednek a hanghoz. Valószínűleg egy másik kiadáshoz készültek.';

  @override
  String get subtitleSyncNoAudio =>
      'A szerver nem tudja beolvasni a videó hangját.';

  @override
  String get subtitleSyncUnavailable =>
      'A szerver jelenleg nem tudja szinkronizálni a feliratokat. Próbáld meg később.';

  @override
  String get subtitleSyncChanged =>
      'A feliratok szinkronizálás közben megváltoztak. Próbáld újra.';

  @override
  String get subtitleSyncFailed => 'Nem sikerült szinkronizálni a feliratokat.';

  @override
  String get subtitleSyncResetDone => 'Eredeti időzítés visszaállítva.';

  @override
  String get subtitleSyncError =>
      'Nem sikerült elérni a szerver feliratszinkronizálását.';

  @override
  String get subtitleSyncForbidden =>
      'Ez a fiók nem tud feliratokat szinkronizálni.';

  @override
  String subtitleSyncSynced(String offset) {
    return 'Szinkronizálva ($offset)';
  }

  @override
  String get subtitleSyncStillRunning =>
      'A szerver még szinkronizál. Az új időzítés a felirat következő betöltésekor jelenik meg.';

  @override
  String get favoriteMoviesRow => 'Kedvenc filmek';

  @override
  String get favoriteSeriesRow => 'Kedvenc sorozatok';

  @override
  String get favoriteEpisodesRow => 'Kedvenc epizódok';

  @override
  String get favoritePeopleRow => 'Kedvenc személyek';

  @override
  String get favoriteArtistsRow => 'Kedvenc előadók';

  @override
  String get favoriteMusicVideosRow => 'Kedvenc zenei videók';

  @override
  String get favoriteAlbumsRow => 'Kedvenc albumok';

  @override
  String get favoriteSongsRow => 'Kedvenc dalok';

  @override
  String get imdbListsTitle => 'IMDb-listák';

  @override
  String get imdbListsSubtitle => 'Az IMDb-toplisták sorainak rendezése.';

  @override
  String get tmdbListsTitle => 'TMDB-listák';

  @override
  String get tmdbListsSubtitle => 'A TMDB-toplisták sorainak rendezése.';

  @override
  String get tmdbListsNeedsKey =>
      'A funkció használatához TMDB API-kulcsot kell beállítani a Moonbase beállításaiban.';

  @override
  String get seerrRowsTitle => 'Seerr-sorok';

  @override
  String get seerrRowsSubtitle => 'A Seerr felfedezési sorainak beállítása.';

  @override
  String get customRowsTitle => 'Egyéni sorok';

  @override
  String get customRowsSubtitle =>
      'HALADÓ: Egyéni főoldali sorok beállítása különböző forrásokból.';

  @override
  String get mediaTypeBadgesTitle => 'Médiatípus-jelvények';

  @override
  String get mediaTypeBadgesSubtitle =>
      'FILM / SOROZAT címkék megjelenítése a külső főoldali sorok kártyáin';

  @override
  String get refreshCustomRowsTitle => 'Egyéni sorok frissítése';

  @override
  String get refreshCustomRowsSubtitle =>
      'Az egyéni sorok gyorsítótárainak teljes frissítése.';

  @override
  String get refreshCustomRowsProgressTitle => 'Egyéni sorok frissítése';

  @override
  String get refreshCustomRowsProgressBody =>
      'Az egyéni sorok és gyorsítótáraik frissítése folyamatban...';

  @override
  String get refreshCustomRowsDone => 'Az egyéni sorok frissültek.';

  @override
  String refreshCustomRowsFailed(String detail) {
    return 'Nem sikerült frissíteni az egyéni sorokat: $detail';
  }

  @override
  String get rewatchRowTitle => 'Újranézés';

  @override
  String get displayRewatchRow => 'Újranézés sor megjelenítése';

  @override
  String get displayRewatchRowSubtitle =>
      'Az Újranézés sor megjelenítése a Főoldal szakaszaiban.';

  @override
  String get rewatchSortDescription =>
      'Válaszd ki a befejezett elemek rendezési módját';

  @override
  String get rewatchSortRecentlyWatched => 'Nemrég megtekintett';

  @override
  String get rewatchSortRandom => 'Véletlenszerű';

  @override
  String get rewatchIncludeMovies => 'Filmek bevonása';

  @override
  String get rewatchIncludeMoviesSubtitle =>
      'Megtekintett filmek megjelenítése az Újranézés sorban';

  @override
  String get rewatchIncludeShows => 'Sorozatok bevonása';

  @override
  String get rewatchIncludeShowsSubtitle =>
      'Megtekintett sorozatok megjelenítése az Újranézés sorban';

  @override
  String get rewatchIncludeCollections => 'Gyűjtemények bevonása';

  @override
  String get rewatchIncludeCollectionsSubtitle =>
      'Megtekintett gyűjtemények megjelenítése az Újranézés sorban';

  @override
  String get homeRowKindCollections => 'Gyűjteménysor';

  @override
  String homeRowKindCollectionsFrom(String server) {
    return 'Gyűjteménysor erről a szerverről: $server';
  }

  @override
  String get homeRowKindGenres => 'Műfajsor';

  @override
  String get homeRowKindPlaylists => 'Lejátszási lista sor';

  @override
  String get homeRowKindAudio => 'Hangalapú sor';

  @override
  String get stillWatchingPromptDescription =>
      'Rákérdezés a megtekintés folytatására X egymást követő epizód után.';

  @override
  String get audioRedetectTitle => 'Újrafelismerés és ajánlott beállítások';

  @override
  String get audioRedetectSubtitle =>
      'A hangbeállítások újbóli felismerése és visszaállítása az ajánlott értékekre.';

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
