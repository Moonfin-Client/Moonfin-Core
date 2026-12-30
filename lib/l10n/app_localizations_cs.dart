// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Czech (`cs`).
class AppLocalizationsCs extends AppLocalizations {
  AppLocalizationsCs([String locale = 'cs']) : super(locale);

  @override
  String get appTitle => 'Moonfin';

  @override
  String get animeMarkerFiller => 'Filler';

  @override
  String get animeMarkerMixed => 'Smíšený';

  @override
  String get animeMarkerAnimeCanon => 'Anime kánon';

  @override
  String get animeMarkerMangaCanon => 'Manga kánon';

  @override
  String get animeMarkerSubbed => 'S titulky';

  @override
  String get animeMarkerDubbed => 'S dabingem';

  @override
  String get animeMarkerSubbedAndDubbed => 'Titulky/dabing';

  @override
  String get animeMarkerSubbedShort => 'TIT';

  @override
  String get animeMarkerDubbedShort => 'DAB';

  @override
  String get animeMarkerSubbedAndDubbedShort => 'TIT/DAB';

  @override
  String get animeMarkerPending => 'Čeká na vyřízení';

  @override
  String get animeMarkerRecap => 'Rekapitulace';

  @override
  String get interfaceLanguage => 'Jazyk rozhraní';

  @override
  String get systemLanguageDefault => 'Výchozí nastavení systému';

  @override
  String get signIn => 'Přihlaste se';

  @override
  String get signingIn => 'Přihlašování...';

  @override
  String get empty => 'Prázdné';

  @override
  String connectingToServer(String serverName) {
    return 'Připojování k $serverName';
  }

  @override
  String get quickConnect => 'Quick Connect';

  @override
  String get password => 'Heslo';

  @override
  String get username => 'Uživatelské jméno';

  @override
  String get email => 'E-mail';

  @override
  String get quickConnectInstruction =>
      'Zadejte tento kód na webový panel vašeho serveru:';

  @override
  String get quickConnectScanHint =>
      'Nebo tento kód naskenujte telefonem přihlášeným k vašemu serveru';

  @override
  String get quickConnectTapOrScanHint =>
      'Klepnutím schválíte v prohlížeči, nebo kód naskenujte jiným zařízením';

  @override
  String get timesUpTitle => 'Čas vypršel';

  @override
  String get timesUpMessage => 'Tento účet není momentálně k dispozici.';

  @override
  String timesUpMessageNamed(String name) {
    return 'Účet uživatele $name momentálně není k dispozici.';
  }

  @override
  String timesUpBackIn(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Zpět za $minutes minut',
      many: 'Zpět za $minutes minuty',
      few: 'Zpět za $minutes minuty',
      one: 'Zpět za $minutes minutu',
    );
    return '$_temp0';
  }

  @override
  String timesUpResumesToday(String time) {
    return 'Znovu budete mít přístup dnes v $time.';
  }

  @override
  String timesUpResumesTomorrow(String time) {
    return 'Znovu budete mít přístup zítra v $time.';
  }

  @override
  String timesUpResumesOn(String day, String time) {
    return 'Znovu budete mít přístup: $day v $time.';
  }

  @override
  String get waitingForAuthorization => 'Čekání na autorizaci...';

  @override
  String get back => 'Zpět';

  @override
  String get serverUnavailable => 'Server je nedostupný';

  @override
  String get loginFailed => 'Přihlášení se nezdařilo';

  @override
  String get loginForbidden =>
      'Do tohoto účtu se teď nelze přihlásit. Může být mimo povolenou dobu přístupu, uzamčený nebo zakázaný. Zkuste to později nebo se obraťte na správce.';

  @override
  String quickConnectUnavailable(String detail) {
    return 'QuickConnect není k dispozici: $detail';
  }

  @override
  String quickConnectUnavailableWithStatus(String status, String detail) {
    return 'QuickConnect není k dispozici ($status): $detail';
  }

  @override
  String get whosWatching => 'kdo se dívá?';

  @override
  String get signedInOnThisDevice => 'Přihlášeno na tomto zařízení';

  @override
  String get pinRequired => 'Vyžaduje se PIN';

  @override
  String get passwordRequired => 'Vyžaduje se heslo';

  @override
  String continueAsUser(String name) {
    return 'Pokračovat jako $name';
  }

  @override
  String switchToUser(String name) {
    return 'Přepnout na účet $name';
  }

  @override
  String signedInAsOnServer(String user, String server) {
    return 'Přihlášeno jako $user na serveru $server';
  }

  @override
  String get accountActive => 'Aktivní';

  @override
  String get profilePictureChange => 'Změnit obrázek';

  @override
  String get profilePictureRemove => 'Odebrat obrázek';

  @override
  String get profilePictureEditHint => 'Změnit profilový obrázek';

  @override
  String profilePictureUnsupported(String server) {
    return 'Tento obrázek nelze na serveru $server použít jako profilový';
  }

  @override
  String get profilePictureFailed =>
      'Profilový obrázek se nepodařilo aktualizovat';

  @override
  String get avatarPickerTitle => 'Vybrat avatar';

  @override
  String get avatarPickerSubtitle =>
      'Tento obrázek se nastaví jako váš profilový obrázek na tomto serveru.';

  @override
  String get avatarPickerPeople => 'Lidé';

  @override
  String get avatarPickerAnimals => 'Zvířata';

  @override
  String get avatarPickerUse => 'Použít tento avatar';

  @override
  String get avatarPickerUpdated => 'Profilový obrázek aktualizován';

  @override
  String get avatarPickerUploadPhoto => 'Nahrát fotku';

  @override
  String get avatarPickerNow => 'Teď';

  @override
  String get avatarPickerNew => 'Nový';

  @override
  String get avatarPickerYourPicture => 'Váš aktuální obrázek';

  @override
  String get avatarPickerKeepCurrent => 'Ponechat stávající obrázek';

  @override
  String get addUser => 'Přidat uživatele';

  @override
  String get selectServer => 'Vyberte Server';

  @override
  String appVersionFooter(String version) {
    return 'Moonfin verze $version';
  }

  @override
  String get savedServers => 'Uložené servery';

  @override
  String get discoveredServers => 'Objevené servery';

  @override
  String get noneFound => 'Nebyl nalezen žádný';

  @override
  String get unableToConnectToServer => 'Nelze se připojit k serveru';

  @override
  String get addServer => 'Přidat server';

  @override
  String get embyConnect => 'Emby Připojit';

  @override
  String get removeServer => 'Odebrat server';

  @override
  String removeServerConfirmation(String serverName) {
    return 'Odebrat \"$serverName\" ze svých serverů?';
  }

  @override
  String get cancel => 'Zrušit';

  @override
  String get remove => 'Odebrat';

  @override
  String get connectToServer => 'Připojte se k serveru';

  @override
  String get serverAddress => 'Adresa serveru';

  @override
  String get serverAddressHint => 'https://vas-server.example.com';

  @override
  String get connect => 'Připojit';

  @override
  String get secureStorageUnavailable =>
      'Zabezpečené úložiště není k dispozici';

  @override
  String get secureStorageUnavailableMessage =>
      'Moonfin nemá přístup k vaší systémové klíčence. Přihlášení může pokračovat, ale bezpečné úložiště tokenů nemusí být dostupné, dokud nebude klíčenka odemčena.';

  @override
  String get ok => 'OK';

  @override
  String get settingsAppearanceTheme => 'Téma aplikace';

  @override
  String get detailScreenStyle => 'Styl obrazovky s detaily';

  @override
  String get detailScreenStyleSubtitle =>
      'Klasický je původní vystředěné rozvržení Moonfinu. Moderní je responzivní filmové rozvržení.';

  @override
  String detailScreenStyleTreeDescription(String themeName) {
    return 'Používá se pro hudbu, knihy a playlisty, když je zapnuté rozvržení motivu $themeName';
  }

  @override
  String get detailScreenStyleMoonfin => 'Klasický';

  @override
  String get detailScreenStyleModern => 'Moderní';

  @override
  String get detailScreenStyleSpotlight => 'Reflektor';

  @override
  String get spotlightMoreActions => 'Další akce';

  @override
  String get spotlightCastCrewStudios => 'Obsazení, štáb a studia';

  @override
  String get spotlightChaptersExtras => 'Kapitoly a bonusy';

  @override
  String get spotlightFileDetails => 'Podrobnosti souboru';

  @override
  String get spotlightSimilarRecommendations => 'Similar and Recommendations';

  @override
  String get spotlightSeasonsEpisodes => 'Seasons and Episodes';

  @override
  String get spotlightMoreEpisodes => 'Další díly';

  @override
  String get spotlightFilmography => 'Filmografie';

  @override
  String get spotlightCollectionsCard => 'Kolekce';

  @override
  String get spotlightPlaylistOrder => 'Pořadí v playlistu';

  @override
  String get spotlightMoviesAndShows => 'Filmy a seriály';

  @override
  String get spotlightSimilarSeerr => 'Podobné (Seerr)';

  @override
  String get spotlightRecommendationsSeerr => 'Doporučené (Seerr)';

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
      other: '$count údajů',
      many: '$count údaje',
      few: '$count údaje',
      one: '$count údaj',
    );
    return '$_temp0';
  }

  @override
  String spotlightTagsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count štítků',
      many: '$count štítku',
      few: '$count štítky',
      one: '$count štítek',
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
  String get detailScreenStyleMinimalist => 'Minimalistický';

  @override
  String get detailScreenStyleStage => 'Scéna';

  @override
  String get detailScreenStylePremiere => 'Premiéra';

  @override
  String get detailScreenStyleQuickLook => 'Rychlý náhled';

  @override
  String get detailScreenStyleFrost => 'Matné sklo';

  @override
  String get detailScreenStyleMarquee => 'Marquee';

  @override
  String get quickLookOpenFullPage => 'Otevřít celou stránku';

  @override
  String get quickLookBackToClose => 'Zpět pro zavření';

  @override
  String quickLookSeasonPlayed(int played, int total) {
    return '$played z $total';
  }

  @override
  String get expandedTabs => 'Rozbalené karty';

  @override
  String get expandedTabsSubtitle =>
      'Automaticky zobrazovat obsah karty při procházení. Vypněte, pokud chcete každou kartu otevírat a zavírat ručně.';

  @override
  String get showTechnicalDetails => 'Zobrazit technické údaje?';

  @override
  String get showTechnicalDetailsSubtitle =>
      'Zobrazit v souhrnu banneru kodek, rozlišení a informace o streamu';

  @override
  String get detailShowFullDate => 'Zobrazit celé datum';

  @override
  String get detailShowFullDateSubtitle =>
      'Na stránkách s podrobnostmi zobrazí celé datum vydání nebo vysílání místo pouhého roku';

  @override
  String get recommendationSystem => 'Systém doporučení';

  @override
  String get recommendationSystemSubtitle =>
      'Použijte algoritmus Moonfin doporučuje pro místní knihovnu, nebo online metriky podobnosti z TMDb. Poznámka: Online doporučení vyžadují integraci Seerr.';

  @override
  String get recommendationSystemMoonfin => 'Moonfin doporučuje';

  @override
  String get recommendationSystemJellyfin => 'Doporučení serveru';

  @override
  String get recommendationSystemTmdb => 'Podobnost podle TMDb';

  @override
  String get recommendationSystemHybrid => 'Hybridní';

  @override
  String get recommendationsApplyParentalRatingCap =>
      'Použít limit rodičovského hodnocení?';

  @override
  String get recommendationsApplyParentalRatingCapSubtitle =>
      'Omezit návrhy Moonfin doporučuje podle rodičovského hodnocení cílového média';

  @override
  String get interfaceStyle => 'Styl rozhraní';

  @override
  String get interfaceStyleSubtitle =>
      'Automatický se přizpůsobí vašemu zařízení. Zvolte Apple nebo Material pro vynucení vzhledu.';

  @override
  String get appIcon => 'Ikona aplikace';

  @override
  String get appIconClassic => 'Klasický';

  @override
  String get appIconDeepSea => 'Hluboké moře';

  @override
  String get appIconPearl => 'Perla';

  @override
  String get appIconAurora => 'Aurora';

  @override
  String get appIconDusk => 'Soumrak';

  @override
  String get appIconEmber => 'Žár';

  @override
  String get appIconLagoon => 'Laguna';

  @override
  String get appIconGilded => 'Pozlacená';

  @override
  String get appIconNeon => 'Neon';

  @override
  String get appIconGraphite => 'Grafit';

  @override
  String get appIconBlossom => 'Květ';

  @override
  String get appIconStarlight => 'Hvězdný svit';

  @override
  String get appIconAndroidCloses =>
      'Aplikace Moonfin se zavře, aby se mohla změnit ikona. Poté ji znovu otevřete pomocí nové ikony.';

  @override
  String get interfaceStyleAutomatic => 'Automatický';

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
  String get interfaceLayoutAutomatic => 'Automaticky';

  @override
  String get interfaceLayoutTv => 'TV';

  @override
  String get interfaceLayoutDesktop => 'Desktop';

  @override
  String get interfaceLayoutPhone => 'Telefon';

  @override
  String get glassQuality => 'Kvalita skla';

  @override
  String get oledMode => 'OLED mód';

  @override
  String get oledModeSubtitle =>
      'Prohloubí černou a zvýrazní grafiku. Nejlépe vynikne na displejích OLED.';

  @override
  String get oledModeSubtle => 'Jemné';

  @override
  String get oledModeVivid => 'Živý';

  @override
  String get glassQualitySubtitle =>
      'Automaticky vybere nejlepší efekt skla pro toto zařízení. Plná vynutí skutečné rozostření; Snížená používá odlehčené sklo, které šetří výkon GPU.';

  @override
  String get glassQualityAuto => 'Automaticky';

  @override
  String get glassQualityFull => 'Plná';

  @override
  String get glassQualityReduced => 'Snížená';

  @override
  String get performanceMode => 'Výkon';

  @override
  String get performanceModeSubtitle =>
      'Automatický režim vyhodnotí toto zařízení a u modelů s menší pamětí omezí nároky: v paměti uchová méně obrázků a upoutávky nechá jako statické obrázky. Plně se projeví po příštím spuštění.';

  @override
  String get performanceModeAuto => 'Automaticky';

  @override
  String get performanceModeStandard => 'Standardní';

  @override
  String get performanceModeReduced => 'Snížená';

  @override
  String get rendererMode => 'Vykreslovač';

  @override
  String get rendererModeSubtitle =>
      'Automatický režim používá Impeller na zařízeních, kde běží grafika plynule, a všude jinde Skia. Pokud se animace nebo video zobrazují nesprávně, zvolte Skia. Změna se projeví po příštím spuštění.';

  @override
  String get rendererModeAuto => 'Automaticky';

  @override
  String get rendererModeSkia => 'Skia';

  @override
  String get trailerPreviewHeldBack =>
      'Vypnuto, protože je u tohoto zařízení nastaven snížený výkon';

  @override
  String get settingsAppearanceThemeSubtitle =>
      'Přepínejte mezi Moonfin a Neon Pulse bez restartování aplikace';

  @override
  String get customThemeTitle => 'Vlastní motiv';

  @override
  String get customThemeSubtitle =>
      'Vlastní motivy mění vzhled napříč celým Moonfinem. Vyberte si možnost, která vyhovuje vašemu stylu.';

  @override
  String get keyboardStyle => 'Styl klávesnice';

  @override
  String get keyboardStyleDescription =>
      'Nativní používá vlastní klávesnici vaší TV. Klasická je původní klávesnice Moonfin. Skleněná je matný panel s většími klávesami. Ukotvená vyplní spodní část obrazovky a nad klávesami zobrazuje psaný text.';

  @override
  String get keyboardStyleNative => 'Nativní';

  @override
  String get keyboardStyleClassic => 'Klasický';

  @override
  String get keyboardStyleGlass => 'Glass';

  @override
  String get keyboardStyleDocked => 'Ukotvená';

  @override
  String get keyboardSpace => 'mezerník';

  @override
  String get keyboardHoldForAccents => 'podržet pro diakritiku';

  @override
  String get keyboardClose => 'zavřít';

  @override
  String get controller => 'Herní ovladač';

  @override
  String get gamepadNavigation => 'Ovládání herním ovladačem';

  @override
  String get gamepadNavigationDescription =>
      'Měnit zaměření a vybírat položky připojeným herním ovladačem';

  @override
  String get themeMoonfin => 'Moonfin';

  @override
  String get themeMoonfinSubtitle =>
      'Současný vzhled Moonfin, který jste si všichni zamilovali';

  @override
  String get themeNeonPulse => 'Neonový puls';

  @override
  String get themeNeonPulseSubtitle =>
      'Styl Synthwave s purpurovou září, azurovým textem a silnějším kontrastem chromu';

  @override
  String get themeGlass => 'Glass';

  @override
  String get themeGlassSubtitle =>
      'Styl tekutého skla s plynoucím přechodem na pozadí, matnými plochami a modrým akcentem ve stylu Apple';

  @override
  String get theme8BitHero => '8-bit Hero';

  @override
  String get theme8BitHeroSubtitle =>
      'Retro pixel-art styl s hrubou paletou, hranatými okraji, ostrými stíny a pixelovým písmem';

  @override
  String get embyConnectSignInSubtitle =>
      'Přihlaste se pomocí svého účtu Emby Connect';

  @override
  String get emailOrUsername => 'Email nebo Uživatelské jméno';

  @override
  String get selectAServer => 'Vyberte server';

  @override
  String get tryAgain => 'Zkuste to znovu';

  @override
  String get noLinkedServers =>
      'K tomuto účtu Emby Connect nejsou připojeny žádné servery';

  @override
  String get invalidEmbyConnectCredentials =>
      'Neplatné přihlašovací údaje Emby Connect';

  @override
  String get invalidEmbyConnectLogin =>
      'Neplatné uživatelské jméno nebo heslo Emby Connect';

  @override
  String get embyConnectExchangeNotSupported =>
      'Server nepodporuje výměnu Emby Connect';

  @override
  String get embyConnectNetworkError =>
      'Chyba sítě při kontaktování Emby Connect nebo vybraného serveru';

  @override
  String get signInWithPlex => 'Přihlásit se přes Plex';

  @override
  String get plexLinkInstructions =>
      'Na libovolném zařízení přejděte na plex.tv/link a zadejte tento kód';

  @override
  String get plexOpenLink => 'Otevřít plex.tv/link';

  @override
  String get plexWaitingForApproval => 'Čekání na schválení kódu...';

  @override
  String get plexSignInWithPassword => 'Přihlásit se heslem';

  @override
  String get plexVerificationCode => 'Ověřovací kód';

  @override
  String get plexNoServers =>
      'Na tomto účtu nebyly nalezeny žádné servery Plex';

  @override
  String get loadingLinkedServers => 'Načítání propojených serverů...';

  @override
  String get connectingToServerEllipsis => 'Připojování k serveru...';

  @override
  String get noReachableAddress => 'Nebyla zadána žádná dostupná adresa';

  @override
  String get invalidServerExchangeResponse =>
      'Neplatná odpověď z koncového bodu serveru Exchange';

  @override
  String unableToConnectTo(String target) {
    return 'Nelze se připojit k $target';
  }

  @override
  String get exitApp => 'Ukončit Moonfin?';

  @override
  String get exitAppConfirmation => 'Opravdu chcete ukončit?';

  @override
  String get exit => 'Výstup';

  @override
  String get gameMenu => 'Nabídka';

  @override
  String get gamePaused => 'Pozastaveno';

  @override
  String get gameSaveState => 'Uložit stav';

  @override
  String get games => 'Hry';

  @override
  String get gameLoadState => 'Načíst stav';

  @override
  String get gameFastForward => 'Zrychlit';

  @override
  String get gameOrientation => 'Orientace hry';

  @override
  String get gameOrientationSubtitle => 'Orientace obrazovky při hraní her';

  @override
  String get landscape => 'Na šířku';

  @override
  String get portrait => 'Na výšku';

  @override
  String get gameEmulatorSettings => 'Nastavení emulátoru';

  @override
  String get gameNoCoreOptions =>
      'Toto jádro nemá žádné nastavitelné možnosti.';

  @override
  String get gameHoldToOpenMenu => 'Podržením otevřete nabídku';

  @override
  String get gameKeepPlaying => 'Pokračovat ve hře';

  @override
  String get gameSaveAndExit => 'Uložit a ukončit';

  @override
  String get gameExitGame => 'Ukončit hru';

  @override
  String get gameSavingBeforeExit => 'Ukládání…';

  @override
  String get gameSaveFailedStillPlaying =>
      'Stav se nepodařilo uložit. Hra pokračuje.';

  @override
  String get gamePlaybackUnsupported =>
      'Spouštění her zatím není na tomto zařízení podporováno.';

  @override
  String get noHomeRowsLoaded => 'Nepodařilo se načíst žádné domácí řádky';

  @override
  String get noHomeRowsHint =>
      'Zkuste obnovit nebo omezit aktivní domácí sekce.';

  @override
  String get retryHomeRows => 'Opakovat domovské řádky';

  @override
  String get guide => 'Průvodce';

  @override
  String get recordings => 'Nahrávky';

  @override
  String get schedule => 'Naplánovat';

  @override
  String get series => 'Seriály';

  @override
  String get noItemsFound => 'Nebyly nalezeny žádné položky';

  @override
  String get home => 'Domů';

  @override
  String get browseAll => 'Procházet vše';

  @override
  String get genres => 'Žánry';

  @override
  String get collectionPlaceholder => 'Zde se objeví sbírkové předměty';

  @override
  String get browseByLetter => 'Procházet podle písmen';

  @override
  String get alphabeticalBrowsePlaceholder =>
      'Zde se zobrazí abecední procházení';

  @override
  String get suggestions => 'Návrhy';

  @override
  String get suggestionsPlaceholder => 'Zde se zobrazí navrhované položky';

  @override
  String get failedToLoadLibraries => 'Načtení knihoven se nezdařilo';

  @override
  String get noLibrariesFound => 'Nebyly nalezeny žádné knihovny';

  @override
  String get library => 'Knihovna';

  @override
  String get displaySettings => 'Nastavení zobrazení';

  @override
  String get allGenres => 'Všechny žánry';

  @override
  String get noGenresFound => 'Nebyly nalezeny žádné žánry';

  @override
  String failedToLoadFolderError(String error) {
    return 'Nepodařilo se načíst složku: $error';
  }

  @override
  String get thisFolderIsEmpty => 'Tato složka je prázdná';

  @override
  String itemCountLabel(int count) {
    return '$count položky';
  }

  @override
  String get failedToLoadFavorites => 'Oblíbené položky se nepodařilo načíst';

  @override
  String get retry => 'Zkuste to znovu';

  @override
  String get noFavoritesYet => 'Zatím žádné oblíbené';

  @override
  String get favorites => 'Oblíbené';

  @override
  String totalCountItems(int count) {
    return '$count Položky';
  }

  @override
  String get continuing => 'Pokračování';

  @override
  String get ended => 'Skončilo';

  @override
  String get seriesStatusUnreleased => 'Nevydáno';

  @override
  String get sortAndFilter => 'Řadit a filtrovat';

  @override
  String get type => 'Typ';

  @override
  String get sortBy => 'Seřadit podle';

  @override
  String get display => 'Zobrazit';

  @override
  String get imageType => 'Typ obrázku';

  @override
  String get posterSize => 'Velikost plakátu';

  @override
  String get small => 'Malý';

  @override
  String get medium => 'Střední';

  @override
  String get large => 'Velký';

  @override
  String get extraLarge => 'Extra velké';

  @override
  String get uiScaleGrandparents => 'Prarodiče';

  @override
  String get uiScaleGreatGrandparents => 'Praprarodiče';

  @override
  String get scrollDirection => 'Směr posouvání';

  @override
  String get scrollDirectionVertical => 'Svislé';

  @override
  String get scrollDirectionHorizontal => 'Horizontální';

  @override
  String libraryGenresTitle(String name) {
    return '$name — Žánry';
  }

  @override
  String get views => 'Pohledy';

  @override
  String get albums => 'alba';

  @override
  String get albumArtists => 'Umělci alb';

  @override
  String get artists => 'Interpreti';

  @override
  String get bookmarks => 'Záložky';

  @override
  String get noSavedBookmarks =>
      'Pro tento titul zatím nejsou uložené žádné záložky.';

  @override
  String get openBook => 'Otevřená kniha';

  @override
  String get chapter => 'Kapitola';

  @override
  String get page => 'Strana';

  @override
  String get bookmark => 'Záložka';

  @override
  String get justNow => 'Právě teď';

  @override
  String minutesAgo(int count) {
    return 'Před ${count}m';
  }

  @override
  String hoursAgo(int count) {
    return 'Před $count h';
  }

  @override
  String daysAgo(int count) {
    return 'Před ${count}d';
  }

  @override
  String get discoverySubjects => 'Předměty objevování';

  @override
  String get apply => 'Použít';

  @override
  String get openLink => 'Otevřete odkaz';

  @override
  String get scanWithYourPhone => 'Skenujte pomocí telefonu';

  @override
  String get audiobookGenres => 'Žánry audioknih';

  @override
  String get scrollLeft => 'Přejděte doleva';

  @override
  String get scrollRight => 'Přejděte doprava';

  @override
  String get scrollToTop => 'Scroll to top';

  @override
  String get couldNotLoadGenre => 'Tento žánr se momentálně nepodařilo načíst.';

  @override
  String get continueReading => 'Pokračovat ve čtení';

  @override
  String get savedHighlights => 'Uložené zvýraznění';

  @override
  String get continueListening => 'Pokračovat v poslechu';

  @override
  String get listen => 'Poslouchat';

  @override
  String get resume => 'Pokračovat';

  @override
  String get failedToLoadLibrary => 'Načtení knihovny se nezdařilo';

  @override
  String get popularNow => 'Populární nyní';

  @override
  String get savedForLater => 'Uloženo na později';

  @override
  String get topListens => 'Top Poslouchá';

  @override
  String get unreadDiscoveries => 'Nepřečtené objevy';

  @override
  String get pickUpAgain => 'Vyzvednout znovu';

  @override
  String get bookHighlightsDescription =>
      'Vaše knihy s zvýrazněním, oblíbenými položkami nebo pokrokem ve čtení.';

  @override
  String get handPickedFromLibrary => 'Ručně vybrané z vaší knihovny.';

  @override
  String get handPickedFromListeningQueue =>
      'Ručně vybrané z vaší poslechové fronty.';

  @override
  String get booksWithHighlights =>
      'Knihy se zvýrazněním, oblíbenými knihami nebo pokrokem ve čtení.';

  @override
  String get jumpBackNarration =>
      'Skočte zpět do vyprávění, aniž byste hledali své místo.';

  @override
  String get unreadBooksReady =>
      'Nepřečtené knihy připravené na další klidnou hodinu.';

  @override
  String get quickAccessFavorites =>
      'Rychlý přístup ke knihám, ke kterým se stále vracíte.';

  @override
  String get searchAudiobooks => 'Hledat audioknihy';

  @override
  String get searchYourLibrary => 'Prohledejte svou knihovnu';

  @override
  String get pickUpStory => 'Pokračujte v příběhu tam, kde jste skončili';

  @override
  String get savedPlacesChapters => 'Vaše uložená místa a nedokončené kapitoly';

  @override
  String authorsCount(int count) {
    return '$count autoři';
  }

  @override
  String genresCount(int count) {
    return '$count žánry';
  }

  @override
  String percentCompleted(int percent) {
    return '$percent% dokončeno';
  }

  @override
  String get readyWhenYouAre => 'Připraveni, až budete';

  @override
  String get details => 'Podrobnosti';

  @override
  String get listeningRoom => 'Poslechová místnost';

  @override
  String get bookmarksAndProgress => 'Záložky a pokrok';

  @override
  String titlesArrangedForBrowsing(int count) {
    return '$count tituly uspořádané pro procházení jako první čtení.';
  }

  @override
  String get titles => 'Tituly';

  @override
  String get allTitles => 'Všechny tituly';

  @override
  String get authors => 'Autoři';

  @override
  String get browseByAuthor => 'Procházet podle autora';

  @override
  String get browseByGenre => 'Procházet podle žánru';

  @override
  String get discover => 'Objevit';

  @override
  String get noBookmarkedItems => 'Zatím žádné položky v záložkách';

  @override
  String get nothingMatchesSection =>
      'Této sekci zatím nic neodpovídá. Zkuste jinou kartu nebo se vraťte po dokončení synchronizace knihovny.';

  @override
  String get audiobooks => 'Audioknihy';

  @override
  String noLabelFound(String label) {
    return 'Nebylo nalezeno žádné $label';
  }

  @override
  String get folder => 'Složka';

  @override
  String get filters => 'Filtry';

  @override
  String get readingStatus => 'Stav čtení';

  @override
  String get playedStatus => 'Stav přehrání';

  @override
  String get readStatus => 'Číst';

  @override
  String get watched => 'Zhlédnuto';

  @override
  String get unread => 'Nepřečtený';

  @override
  String get unwatched => 'Nezhlédnuto';

  @override
  String get seriesStatus => 'Stav série';

  @override
  String get allLibraries => 'Všechny knihovny';

  @override
  String get books => 'knihy';

  @override
  String get latestBooks => 'Nejnovější knihy';

  @override
  String get latestAudiobooks => 'Nejnovější audioknihy';

  @override
  String get latestComics => 'Nejnovější komiksy';

  @override
  String get comics => 'Komiksy';

  @override
  String bookSeriesItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count knih',
      many: '$count knihy',
      few: '$count knihy',
      one: '1 kniha',
    );
    return '$_temp0';
  }

  @override
  String get bookFormatBook => 'Kniha';

  @override
  String get bookFormatAudiobook => 'Audiokniha';

  @override
  String get bookFormatComic => 'Komiks';

  @override
  String get noBooksFound => 'Pro tohoto autora nebyly nalezeny žádné knihy.';

  @override
  String get noBooksFoundDescription =>
      'Tato knihovna zatím neobsahuje žádné knihy, audioknihy ani komiksy.';

  @override
  String bookPercentRead(int percent) {
    return 'Přečteno $percent %';
  }

  @override
  String bookTimeLeft(String time) {
    return 'Zbývá $time';
  }

  @override
  String get bookHeroRead => 'Číst';

  @override
  String get bookHeroListen => 'Poslouchat';

  @override
  String get author => 'Autor';

  @override
  String get unknownAuthor => 'Neznámý autor';

  @override
  String get uncategorized => 'Nezařazené';

  @override
  String get overview => 'Přehled';

  @override
  String get noLibrivoxDescription =>
      'LibriVox zatím pro tento titul neposkytl žádný popis.';

  @override
  String get readers => 'Čtenáři';

  @override
  String get openLinks => 'Otevřete Odkazy';

  @override
  String get librivoxPage => 'Stránka LibriVox';

  @override
  String get internetArchive => 'Internetový archiv';

  @override
  String get rssFeed => 'RSS kanál';

  @override
  String get downloadZip => 'Stáhnout Zip';

  @override
  String sectionCountLabel(int count) {
    return '$count sekce';
  }

  @override
  String firstPublished(int year) {
    return 'Poprvé zveřejněno $year';
  }

  @override
  String get noOpenLibraryOverview =>
      'Pro tento titul zatím není v Open Library dostupný žádný přehled.';

  @override
  String get subjects => 'Předměty';

  @override
  String get all => 'Vše';

  @override
  String booksCount(int count) {
    return '$count knih';
  }

  @override
  String get couldNotLoadSubject => 'Toto téma se teď nepodařilo načíst.';

  @override
  String get audiobookDetails => 'Podrobnosti audioknihy';

  @override
  String authorsCountTitle(int count) {
    return '$count Autoři';
  }

  @override
  String audiobookCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count audioknih',
      many: '$count audioknihy',
      few: '$count audioknihy',
      one: '1 audiokniha',
    );
    return '$_temp0';
  }

  @override
  String get trackList => 'Seznam skladeb';

  @override
  String get itemListPlaceholder => 'Zde se zobrazí seznam položek';

  @override
  String get failedToLoad => 'Načtení se nezdařilo';

  @override
  String get delete => 'Smazat';

  @override
  String get save => 'Uložit';

  @override
  String get moreLikeThis => 'Více podobných';

  @override
  String get castAndCrew => 'Obsazení a štáb';

  @override
  String get collection => 'Sbírka';

  @override
  String get episodes => 'Epizody';

  @override
  String get nextUp => 'Další Nahoru';

  @override
  String get seasons => 'Sezóny';

  @override
  String get chapters => 'Kapitoly';

  @override
  String get features => 'Vlastnosti';

  @override
  String get movies => 'Filmy';

  @override
  String get musicVideos => 'Hudební videa';

  @override
  String get other => 'Ostatní';

  @override
  String get discography => 'Diskografie';

  @override
  String get similarArtists => 'Podobní umělci';

  @override
  String get tableOfContents => 'Obsah';

  @override
  String get tracklist => 'Seznam skladeb';

  @override
  String discNumber(int number) {
    return 'Disk $number';
  }

  @override
  String get biography => 'Životopis';

  @override
  String get authorDetails => 'Podrobnosti o autorovi';

  @override
  String get noOverviewAvailable =>
      'Pro tento titul zatím není k dispozici žádný přehled.';

  @override
  String get noBiographyAvailable =>
      'Pro tohoto autora není k dispozici žádná biografie.';

  @override
  String get unableToLoadAuthorDetails =>
      'Momentálně nelze načíst podrobnosti o autorovi.';

  @override
  String published(int year) {
    return 'Publikováno $year';
  }

  @override
  String get publicationDateUnknown => 'Datum vydání neznámé';

  @override
  String seasonCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sezón',
      many: '$count sezóny',
      few: '$count sezóny',
      one: '1 sezóna',
    );
    return '$_temp0';
  }

  @override
  String endsAt(String time) {
    return 'Končí na $time';
  }

  @override
  String get items => 'Položky';

  @override
  String get extras => 'Bonusy';

  @override
  String get additionalParts => 'Další části';

  @override
  String get behindTheScenes => 'Ze zákulisí';

  @override
  String get deletedScenes => 'Vystřižené scény';

  @override
  String get featurettes => 'Featurettes';

  @override
  String get interviews => 'Rozhovory';

  @override
  String get scenes => 'Scény';

  @override
  String get shorts => 'Krátké filmy';

  @override
  String get trailers => 'Upoutávky';

  @override
  String timeRemaining(String time) {
    return 'Zbývá $time';
  }

  @override
  String endsIn(String time) {
    return 'Končí za $time';
  }

  @override
  String get view => 'Pohled';

  @override
  String get resumeReading => 'Pokračovat ve čtení';

  @override
  String get read => 'Číst';

  @override
  String resumeFrom(String position) {
    return 'Obnovit z $position';
  }

  @override
  String get play => 'Přehrát';

  @override
  String get startOver => 'Začít znovu';

  @override
  String get restart => 'Restartujte';

  @override
  String get readOffline => 'Číst offline';

  @override
  String get playOffline => 'Hrát offline';

  @override
  String get audio => 'Zvuk';

  @override
  String get subtitles => 'titulky';

  @override
  String get version => 'Verze';

  @override
  String get cast => 'Odeslat';

  @override
  String get castMembers => 'Obsazení';

  @override
  String get trailer => 'Upoutávka';

  @override
  String get finished => 'Hotovo';

  @override
  String get favorited => 'Oblíbené';

  @override
  String get favorite => 'Oblíbený';

  @override
  String get playlist => 'Seznam skladeb';

  @override
  String get downloaded => 'Staženo';

  @override
  String get finalizingDownload => 'Dokončování…';

  @override
  String get queuedDownload => 'Ve frontě';

  @override
  String queuedMoreCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Dalších $count ve frontě',
      many: 'Dalších $count ve frontě',
      few: 'Další $count ve frontě',
      one: 'Další $count ve frontě',
    );
    return '$_temp0';
  }

  @override
  String get downloadAll => 'Stáhnout vše';

  @override
  String get download => 'Stáhnout';

  @override
  String get deleteDownloaded => 'Smazat staženo';

  @override
  String get goToSeries => 'Přejděte na Série';

  @override
  String get goToAlbum => 'Přejděte do alba';

  @override
  String get goToArtist => 'Přejděte na Umělce';

  @override
  String get goToAlbumOrArtist => 'Přejít na album nebo interpreta';

  @override
  String get editMetadata => 'Upravit metadata';

  @override
  String get less => 'Méně';

  @override
  String get more => 'Více';

  @override
  String get deleteItem => 'Smazat položku';

  @override
  String get deletePlaylist => 'Smazat seznam skladeb';

  @override
  String get deletePlaylistMessage => 'Smazat tento seznam skladeb ze serveru?';

  @override
  String get deleteItemMessage => 'Smazat tuto položku ze serveru?';

  @override
  String get failedToDeletePlaylist => 'Seznam skladeb se nepodařilo smazat';

  @override
  String get failedToDeleteItem => 'Položku se nepodařilo smazat';

  @override
  String failedToDeleteItemWithError(String error) {
    return 'Mazání selhalo s následující chybou: $error';
  }

  @override
  String get renamePlaylist => 'Přejmenovat seznam skladeb';

  @override
  String get playlistName => 'Název seznamu skladeb';

  @override
  String get deleteDownloadedAlbum => 'Smazat stažené album';

  @override
  String deleteDownloadedTracksMessage(String title) {
    return 'Smazat stažené skladby pro \"$title\"?';
  }

  @override
  String get downloadedTracksDeleted => 'Stažené skladby byly smazány';

  @override
  String get downloadedTracksDeleteFailed =>
      'Některé stažené skladby nebylo možné smazat';

  @override
  String get noTracksLoaded => 'Nejsou načteny žádné stopy';

  @override
  String noItemsLoaded(String itemLabel) {
    return 'Nebylo načteno žádné $itemLabel';
  }

  @override
  String downloadingTitle(String title, int count) {
    return 'Stahování $title ($count položek)...';
  }

  @override
  String deleteConfirmMessage(String name) {
    return 'Opravdu chcete smazat \"$name\" ze serveru? Tuto akci nelze vrátit zpět.';
  }

  @override
  String get itemDeleted => 'Položka byla smazána';

  @override
  String get noPlayableTrailerFound => 'Nebyl nalezen žádný hratelný trailer.';

  @override
  String unsupportedBookFormat(String extension) {
    return 'Nepodporovaný formát knihy: .$extension';
  }

  @override
  String get audioTrack => 'Zvuková stopa';

  @override
  String get noOtherAudioTracks => 'Žádné další zvukové stopy';

  @override
  String get subtitleTrack => 'Titulková stopa';

  @override
  String get none => 'Žádné';

  @override
  String get downloadSubtitlesLabel => 'Stáhnout titulky...';

  @override
  String get searchOpenSubtitlesPlugin =>
      'Hledejte pomocí pluginu OpenSubtitles';

  @override
  String get downloadSubtitles => 'Stáhnout titulky';

  @override
  String get searchingSubtitles => 'Hledání titulků…';

  @override
  String get fetchingSubtitles => 'Načítání titulků';

  @override
  String get downloadingSubtitle => 'Stahování titulků…';

  @override
  String get selectedSubtitleInvalid => 'Vybrané titulky jsou neplatné.';

  @override
  String subtitleDownloadedSelected(String name) {
    return 'Titulky staženy a vybrány: $name';
  }

  @override
  String get subtitleDownloadedPending =>
      'Titulky staženy. Než Jellyfin obnoví položku, může chvíli trvat, než se objeví.';

  @override
  String noRemoteSubtitlesFound(String language) {
    return 'Pro $language nebyly nalezeny žádné vzdálené titulky.';
  }

  @override
  String get selectVersion => 'Vyberte verzi';

  @override
  String versionNumber(int number) {
    return 'Verze $number';
  }

  @override
  String get downloadAllQuality => 'Stáhnout vše — Kvalita';

  @override
  String get downloadQuality => 'Kvalita ke stažení';

  @override
  String get downloadQualityHigh => 'Vysoký';

  @override
  String get downloadQualityMedium => 'Střední';

  @override
  String get downloadQualityLow => 'Nízký';

  @override
  String get downloadQualityMobile => 'Mobilní';

  @override
  String get originalFileNoReencoding => 'Původní soubor, žádné překódování';

  @override
  String get originalFilesNoReencoding => 'Původní soubory, žádné překódování';

  @override
  String get noEpisodesLoaded => 'Nebyly načteny žádné epizody';

  @override
  String get downloadScopeTitle => 'Ke stažení';

  @override
  String get downloadAllEpisodes => 'Všechny epizody';

  @override
  String get downloadUnwatchedEpisodes => 'Všechny nezhlédnuté epizody';

  @override
  String get downloadAllMovies => 'Všechny filmy';

  @override
  String get downloadUnwatchedMovies => 'Všechny nezhlédnuté filmy';

  @override
  String get downloadAllItems => 'Všechny položky';

  @override
  String get downloadUnwatchedItems => 'Všechny nezhlédnuté položky';

  @override
  String get downloadScopeLoading => 'Načítání položek...';

  @override
  String get downloadScopeLoadFailed =>
      'Nezdařilo se načíst položky ke stažení';

  @override
  String downloadEstimateTotal(String size) {
    return '~$size celkem';
  }

  @override
  String downloadBytesOfTotal(String received, String total) {
    return '$received z $total';
  }

  @override
  String downloadSpeed(String speed) {
    return '$speed/s';
  }

  @override
  String downloadSizeTotal(String size) {
    return '$size celkem';
  }

  @override
  String downloadEstimateUnknownCount(int count) {
    return 'neznámých: $count';
  }

  @override
  String downloadingItem(String name, String quality) {
    return 'Stahování $name ($quality)...';
  }

  @override
  String get deleteDownloadedFiles => 'Smazat stažené soubory';

  @override
  String deleteLocalFilesMessage(String typeLabel) {
    return 'Smazat místní soubory pro $typeLabel?\n\nTím se uvolní úložný prostor. Později můžete znovu stáhnout.';
  }

  @override
  String get downloadedFilesDeleted => 'Stažené soubory smazány';

  @override
  String get failedToDeleteFiles => 'Smazání souborů se nezdařilo';

  @override
  String get deleteFiles => 'Smazat soubory';

  @override
  String get director => 'ŘEDITEL';

  @override
  String get starring => 'HRAJÍ';

  @override
  String get directors => 'REŽIE';

  @override
  String get writer => 'SCÉNÁŘ';

  @override
  String get writers => 'SCENÁRISTÉ';

  @override
  String get episodeDirector => 'Režisér dílu';

  @override
  String episodeDirectorWithRole(String role) {
    return '$role (režisér dílu)';
  }

  @override
  String get episodeWriter => 'Scenárista dílu';

  @override
  String episodeWriterWithRole(String role) {
    return '$role (scenárista dílu)';
  }

  @override
  String get guestStar => 'Hostující hvězda';

  @override
  String guestStarWithRole(String role) {
    return '$role (hostující hvězda)';
  }

  @override
  String get studio => 'STUDIO';

  @override
  String studioMoreCount(int count) {
    return '+$count další';
  }

  @override
  String totalEpisodes(int count) {
    return '$count Epizody';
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
    return 'Kapitola $number';
  }

  @override
  String trackCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count stop',
      many: '$count stopy',
      few: '$count stopy',
      one: '1 stopa',
    );
    return '$_temp0';
  }

  @override
  String chapterCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kapitol',
      many: '$count kapitoly',
      few: '$count kapitoly',
      one: '1 kapitola',
    );
    return '$_temp0';
  }

  @override
  String born(String date) {
    return 'Narozen $date';
  }

  @override
  String died(String date) {
    return 'Zemřel $date';
  }

  @override
  String age(int age) {
    return 'Věk $age';
  }

  @override
  String get showLess => 'Zobrazit méně';

  @override
  String get readMore => 'Přečtěte si více';

  @override
  String get shuffle => 'Náhodně';

  @override
  String get shuffleAll => 'Přehrát vše náhodně';

  @override
  String get shuffleAllMusic => 'Zamíchat veškerou hudbu';

  @override
  String get carSignInPrompt => 'Přihlaste se do Moonfinu na telefonu';

  @override
  String get carServerUnreachable => 'Nelze se připojit k serveru';

  @override
  String get carListenNow => 'Poslouchat hned';

  @override
  String get carRecentlyPlayed => 'Nedávno přehrané';

  @override
  String get carInstantMix => 'Okamžitý mix';

  @override
  String downloadsCount(int count) {
    return '$count stahování';
  }

  @override
  String get perfectMatch => 'Perfektní shoda';

  @override
  String get aiTranslated => 'Přeloženo pomocí AI';

  @override
  String get machineTranslated => 'Strojově přeloženo';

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
    return 'Vzdálené titulky $action vyžaduje od tohoto uživatele oprávnění ke správě titulků Jellyfin.';
  }

  @override
  String remoteSubtitleNotFoundError(String action) {
    return 'Tato položka nebyla nalezena na serveru pro vzdálené titulky $action.';
  }

  @override
  String remoteSubtitleDetailError(String action, String detail) {
    return 'Vzdálené titulky $action se nezdařily: $detail';
  }

  @override
  String remoteSubtitleHttpError(String action, int status) {
    return 'Vzdálené titulky $action se nezdařily (HTTP $status).';
  }

  @override
  String remoteSubtitleGenericError(String action) {
    return 'Nepodařilo se vytvořit vzdálené titulky $action.';
  }

  @override
  String deleteSeriesFiles(String name) {
    return 'všechny stažené epizody pro \"$name\"';
  }

  @override
  String get deleteSeasonFiles => 'všechny stažené epizody v této sezóně';

  @override
  String get stillWatching => 'Stále se díváte?';

  @override
  String get unableToLoadTrailerStream => 'Nelze načíst stream upoutávky.';

  @override
  String get trailerTimedOut => 'Při načítání vypršel časový limit upoutávky.';

  @override
  String get playbackFailedForTrailer =>
      'Přehrávání této upoutávky se nezdařilo.';

  @override
  String photoCountOf(int current, int total) {
    return '$current / $total';
  }

  @override
  String get castingUnavailableOffline =>
      'Odesílání je během přehrávání offline nedostupné.';

  @override
  String castActionFailed(String label, String error) {
    return 'Akce $label selhala: $error';
  }

  @override
  String failedToSetCastVolume(String error) {
    return 'Nepodařilo se nastavit hlasitost odesílání: $error';
  }

  @override
  String castControlsTitle(String label) {
    return '$label Ovládací prvky';
  }

  @override
  String get deviceVolume => 'Hlasitost zařízení';

  @override
  String get unavailable => 'Není k dispozici';

  @override
  String get pause => 'Pozastavit';

  @override
  String get syncPosition => 'Synchronizovat pozici';

  @override
  String stopCast(String label) {
    return 'Zastavit $label';
  }

  @override
  String get playerQueue => 'Fronta přehrávání';

  @override
  String get playerPreviousQueueItem => 'Předchozí položka ve frontě';

  @override
  String get playerNextQueueItem => 'Další položka ve frontě';

  @override
  String get queueIsEmpty => 'Fronta je prázdná';

  @override
  String trackNumber(int number) {
    return 'Sledovat $number';
  }

  @override
  String get remotePlayback => 'Vzdálené přehrávání';

  @override
  String get castingToGoogleCast => 'Odesílání do Google Cast';

  @override
  String get castingViaAirPlay => 'Odesílání přes AirPlay';

  @override
  String get castingViaDlna => 'Casting přes DLNA';

  @override
  String secondsCount(int seconds) {
    return '$seconds sekund';
  }

  @override
  String get longPressToUnlock => 'Dlouhým stisknutím odemknete';

  @override
  String get off => 'Vypnuto';

  @override
  String streamTypeFallback(String streamType, int number) {
    return '$streamType $number';
  }

  @override
  String get auto => 'Automaticky';

  @override
  String bitrateValueMbps(int mbps) {
    return '$mbps Mb/s';
  }

  @override
  String bitrateValueKbps(int kbps) {
    return '$kbps kbps';
  }

  @override
  String get audioDelay => 'Zpoždění zvuku';

  @override
  String delayMinusMs(int value) {
    return '-$value ms';
  }

  @override
  String delayPlusMs(int value) {
    return '+$value ms';
  }

  @override
  String get subtitleDelay => 'Zpoždění titulků';

  @override
  String get reset => 'Resetovat';

  @override
  String get unknown => 'Neznámý';

  @override
  String get unknownSize => 'Neznámá velikost';

  @override
  String get unknownCodec => 'Neznámý kodek';

  @override
  String get playbackInformation => 'Informace o přehrávání';

  @override
  String get showMpvStats => 'Zobrazit mpv statistiky (Shift+I)';

  @override
  String get hideMpvStats => 'Skrýt mpv statistiky (Shift+I)';

  @override
  String get showPlaybackStats => 'Zobrazit statistiky přehrávání';

  @override
  String get hidePlaybackStats => 'Skrýt statistiky přehrávání';

  @override
  String get playbackStatsNetworkActivity => 'Síťová aktivita';

  @override
  String get playbackStatsBufferHealth => 'Stav vyrovnávací paměti';

  @override
  String get playbackStatsBufferMemory => 'Vyrovnávací paměť';

  @override
  String get playbackStatsRebuffers => 'Opětovné načtení';

  @override
  String get keyboardShortcutsTitle => 'Klávesové zkratky';

  @override
  String get keyboardShortcutsSubtitle =>
      'Klávesové zkratky pro aplikaci, přehrávač videa a čtečku';

  @override
  String get keyboardShortcutsPlayerHint =>
      'Stiskněte ? nebo F1 během přehrávání videa a zobrazíte tento seznam, aniž byste přehrávač opustili.';

  @override
  String get keyboardShortcutsSectionApp => 'Všude';

  @override
  String get keyboardShortcutsSectionAppScope => 'Na jakékoli obrazovce';

  @override
  String get keyboardShortcutsSectionPlayer => 'Přehrávač videa';

  @override
  String get keyboardShortcutsSectionPlayerScope =>
      'Když je video otevřené, přehrává se nebo je pozastavené';

  @override
  String get keyboardShortcutsSectionReader => 'Čtečka knih a komiksů';

  @override
  String get keyboardShortcutsSectionReaderScope =>
      'Při čtení knihy nebo komiksu';

  @override
  String get keyNameArrowKeys => 'Šipky';

  @override
  String get keyNameSpace => 'Mezerník';

  @override
  String get keyNameEnter => 'Enter';

  @override
  String get keyNameEsc => 'Esc';

  @override
  String get keyNameBackspace => 'Backspace';

  @override
  String get keyNameDelete => 'Smazat';

  @override
  String get keyNamePageUp => 'Page Up';

  @override
  String get keyNamePageDown => 'Page Down';

  @override
  String get keyNameHome => 'Domů';

  @override
  String get keyNameEnd => 'Konec';

  @override
  String get keyNameShift => 'Shift';

  @override
  String get keyNameCtrl => 'Ctrl';

  @override
  String get keyNameAlt => 'Alt';

  @override
  String get keyNameScrollWheel => 'Kolečko myši';

  @override
  String get shortcutMoveFocus => 'Přecházet mezi položkami';

  @override
  String get shortcutActivate => 'Otevřít vybranou položku';

  @override
  String get shortcutGoBack => 'Vrátit se zpět';

  @override
  String get shortcutToggleFullscreen => 'Zapnout nebo vypnout celou obrazovku';

  @override
  String get shortcutQuit => 'Ukončit Moonfin';

  @override
  String get shortcutPlayPause => 'Přehrát nebo pozastavit';

  @override
  String get shortcutShowControlsOrPlayPause =>
      'Zobrazit ovládání, nebo přehrát/pozastavit, pokud je zobrazené';

  @override
  String get shortcutSeekBack => 'Posunout zpět (podržte pro větší skoky)';

  @override
  String get shortcutSeekForward => 'Posunout vpřed (podržte pro větší skoky)';

  @override
  String get shortcutVolumeUp => 'Zvýšit hlasitost';

  @override
  String get shortcutVolumeDown => 'Snížit hlasitost';

  @override
  String get shortcutMute => 'Ztlumit nebo zapnout zvuk';

  @override
  String get shortcutToggleSubtitles => 'Zapnout nebo vypnout titulky';

  @override
  String get shortcutSlower => 'Zpomalit';

  @override
  String get shortcutFaster => 'Zrychlit';

  @override
  String get shortcutPlaybackInfo => 'Zobrazit informace o přehrávání';

  @override
  String get shortcutMpvStats => 'Zapnout nebo vypnout statistiky mpv';

  @override
  String get shortcutRecropBlackBars => 'Znovu oříznout černé pruhy';

  @override
  String get shortcutLeaveFullscreenOrStop =>
      'Ukončit celou obrazovku, nebo zastavit, pokud není zapnutá';

  @override
  String get shortcutHideControls => 'Skrýt ovládání';

  @override
  String get shortcutStopPlayback => 'Zastavit přehrávání';

  @override
  String get shortcutNextItem => 'Další položka';

  @override
  String get shortcutPreviousItem => 'Předchozí položka';

  @override
  String get shortcutSkipSegment =>
      'Přeskočit úvod nebo závěrečné titulky, když se zobrazí možnost';

  @override
  String get shortcutShowShortcuts => 'Zobrazit tento seznam';

  @override
  String get shortcutNextPage => 'Další stránka';

  @override
  String get shortcutPreviousPage => 'Předchozí stránka';

  @override
  String get shortcutScrollPage => 'Posouvat stránku (e-knihy)';

  @override
  String get shortcutFirstPage => 'První stránka nebo začátek kapitoly';

  @override
  String get shortcutLastPage => 'Poslední stránka nebo konec kapitoly';

  @override
  String get shortcutZoom => 'Přiblížit nebo oddálit (komiksy)';

  @override
  String get shortcutResetZoom => 'Resetovat přiblížení (komiksy)';

  @override
  String get playback => 'Přehrávání';

  @override
  String get playMethod => 'Metoda hraní';

  @override
  String get directPlay => 'Přímé přehrávání';

  @override
  String get directStream => 'Přímý proud';

  @override
  String get transcoding => 'Překódování';

  @override
  String get transcodeReasons => 'Důvody překódování';

  @override
  String get player => 'Přehrávač';

  @override
  String get container => 'Kontejner';

  @override
  String get bitrate => 'Bitová rychlost';

  @override
  String get video => 'Video';

  @override
  String get resolution => 'Rezoluce';

  @override
  String get hdr => 'HDR';

  @override
  String get videoRenderer => 'Vykreslovač videa';

  @override
  String get videoRendererDescription =>
      'Nativní okno zajišťuje nejplynulejší pohyb a posílá HDR na displej beze změny. Pokud video nefunguje správně, zkuste jinou možnost.';

  @override
  String get videoRendererNativeWindow => 'Nativní okno (doporučeno)';

  @override
  String get videoRendererNativeHdrOnly => 'Nativní okno pouze pro HDR';

  @override
  String get videoRendererInApp => 'V aplikaci (starší)';

  @override
  String get track => 'Stopa';

  @override
  String get channels => 'Kanály';

  @override
  String get format => 'Formát';

  @override
  String get external => 'Externí';

  @override
  String get embedded => 'Vložené';

  @override
  String castSessionError(String protocol) {
    return 'Chyba relace $protocol';
  }

  @override
  String failedToLoadBookDetails(String error) {
    return 'Nepodařilo se načíst podrobnosti o knize: $error';
  }

  @override
  String get epubUnavailableOnPlatform =>
      'Vykreslování EPUB v aplikaci zatím není na této platformě dostupné.';

  @override
  String get bookReadingUnavailableTitle => 'Na Apple TV nelze číst knihy';

  @override
  String get bookReadingUnavailableMessage =>
      'Otevřete tento titul ke čtení v aplikaci Moonfin na telefonu, tabletu nebo počítači. Audioknihy se zde stále přehrávají.';

  @override
  String formatCannotRenderInApp(String extension) {
    return 'Tento formát (.$extension) zatím nelze v aplikaci vykreslit.';
  }

  @override
  String get embeddedRenderingUnavailable =>
      'Vykreslování vložených dokumentů není na této platformě k dispozici.';

  @override
  String get couldNotOpenExternalViewer => 'Nelze otevřít externí prohlížeč.';

  @override
  String failedToOpenInAppReader(String error) {
    return 'Nepodařilo se otevřít čtečku v aplikaci: $error';
  }

  @override
  String bookmarkAlreadySaved(String label) {
    return 'Záložka je již uložena na adrese $label.';
  }

  @override
  String bookmarkAdded(String label) {
    return 'Přidána záložka: $label';
  }

  @override
  String get noBookmarksYet =>
      'Zatím žádné záložky.\nKlepnutím na ikonu záložky při čtení uložíte svou pozici.';

  @override
  String get noTableOfContentsAvailable => 'Není k dispozici žádný obsah';

  @override
  String pageLabel(int number) {
    return 'Stránka $number';
  }

  @override
  String get position => 'Pozice';

  @override
  String get bookReader => 'Čtečka knih';

  @override
  String formatExtension(String extension) {
    return 'Formát: .$extension';
  }

  @override
  String percentRead(String percent) {
    return '$percent% přečteno';
  }

  @override
  String get updating => 'Aktualizace...';

  @override
  String get markUnread => 'Označit jako nepřečtené';

  @override
  String get markAsRead => 'Označit jako přečtené';

  @override
  String get reloadReader => 'Znovu načíst čtečku';

  @override
  String get noPagesFound => 'Nebyly nalezeny žádné stránky.';

  @override
  String get failedToDecodePageImage =>
      'Nepodařilo se dekódovat obrázek stránky.';

  @override
  String resetZoom(String zoom) {
    return 'Obnovit přiblížení (${zoom}x)';
  }

  @override
  String get singlePage => 'Jedna stránka';

  @override
  String get twoPageSpread => 'Šíření na dvě stránky';

  @override
  String get addBookmark => 'Přidat záložku';

  @override
  String get bookmarksEllipsis => 'Záložky...';

  @override
  String get markedAsRead => 'Označeno jako přečtené';

  @override
  String get markedAsUnread => 'Označeno jako nepřečtené';

  @override
  String failedToUpdateReadState(String error) {
    return 'Aktualizace stavu čtení se nezdařila: $error';
  }

  @override
  String get themeSystem => 'Téma: Systém';

  @override
  String get themeLight => 'Téma: Světlo';

  @override
  String get themeDark => 'Téma: Tmavý';

  @override
  String get themeSepia => 'Téma: Sépie';

  @override
  String get invertColorsFixedLayout => 'Invertovat barvy (pevné rozvržení)';

  @override
  String get invertColorsPdf => 'Invertovat barvy (PDF)';

  @override
  String get preparingInAppReader => 'Příprava čtečky v aplikaci...';

  @override
  String get pdfDataNotAvailable => 'Data PDF nejsou k dispozici.';

  @override
  String get readerFallbackModeActive => 'Záložní režim čtečky je aktivní';

  @override
  String platformCannotHostDocumentEngine(String extension) {
    return 'Tato platforma nemůže hostit vložený dokumentový stroj pro soubory $extension.';
  }

  @override
  String get reloadReaderPlatformHint =>
      'Po přepnutí na podporovanou cílovou platformu použijte Reload Reader (Android, iOS, macOS).';

  @override
  String get openExternally => 'Otevřít externě';

  @override
  String get noEpubChaptersFound => 'Nebyly nalezeny žádné kapitoly EPUB.';

  @override
  String get readerNotReady => 'Čtenář není připraven.';

  @override
  String get seriesRecordings => 'Seriálové nahrávky';

  @override
  String get now => 'Teď';

  @override
  String get sports => 'Sportovní';

  @override
  String get news => 'Zprávy';

  @override
  String get kids => 'Děti';

  @override
  String get premiere => 'Premiéra';

  @override
  String get guideRepeatBadge => 'Opakovat';

  @override
  String get guideTimeline => 'Průvodce časovou osou';

  @override
  String failedToLoadGuide(String error) {
    return 'Nepodařilo se načíst průvodce: $error';
  }

  @override
  String get noChannelsFound => 'Nebyly nalezeny žádné kanály';

  @override
  String get noProgramData => 'Žádná programová data';

  @override
  String get liveBadge => 'ŽÍT';

  @override
  String get liveTvJumpToLive => 'Přejít na živé vysílání';

  @override
  String guideNextProgram(String time, String title) {
    return 'Následuje: $time  $title';
  }

  @override
  String guideMinutesLeft(int minutes) {
    return 'Zbývá $minutes min';
  }

  @override
  String guideHoursLeft(int hours) {
    return 'Zbývá $hours h';
  }

  @override
  String guideHoursMinutesLeft(int hours, int minutes) {
    return 'Zbývá $hours h $minutes min';
  }

  @override
  String get movie => 'Film';

  @override
  String get removedFromFavoriteChannels => 'Odebráno z oblíbených kanálů';

  @override
  String get addedToFavoriteChannels => 'Přidáno do oblíbených kanálů';

  @override
  String get failedToUpdateFavoriteChannel =>
      'Aktualizace oblíbeného kanálu se nezdařila';

  @override
  String get unfavoriteChannel => 'Neoblíbený kanál';

  @override
  String get favoriteChannel => 'Oblíbený kanál';

  @override
  String get record => 'Nahrát';

  @override
  String nextSeriesRecording(String dateTime) {
    return 'Další nahrávání seriálu: $dateTime';
  }

  @override
  String get noUpcomingSeriesRecording =>
      'Nahrávání seriálu je naplánováno, ale v programu nejsou žádné nadcházející díly';

  @override
  String get seriesRecordingSkipsShowing =>
      'Nahrávání seriálu toto vysílání přeskočí';

  @override
  String get seriesRecordingEpisodesQuestion => 'Které díly se mají nahrávat?';

  @override
  String get seriesRecordingAllEpisodes => 'Všechny epizody';

  @override
  String get seriesRecordingAllEpisodesDescription =>
      'Každé vysílání včetně repríz';

  @override
  String get seriesRecordingNotRecordedEpisodes => 'Dosud nenahrané díly';

  @override
  String get seriesRecordingNotRecordedEpisodesDescription =>
      'Přeskočí díly, které už máte v knihovně, a každý díl nahraje pouze jednou';

  @override
  String get seriesRecordingNewEpisodesOnly => 'Pouze nové díly';

  @override
  String get seriesRecordingNewEpisodesOnlyDescription =>
      'Pouze premiéry, bez repríz';

  @override
  String get seriesRecordingSettings => 'Nastavení seriálu';

  @override
  String get seriesRecordingUpdated => 'Nahrávání seriálu aktualizováno';

  @override
  String get failedToUpdateSeriesRecording =>
      'Nepodařilo se aktualizovat nahrávání seriálu';

  @override
  String get recordCurrentEpisode => 'Nahrát tento díl';

  @override
  String get recordCurrentProgram => 'Nahrát tento pořad';

  @override
  String get cancelCurrentRecording => 'Zrušit toto nahrávání';

  @override
  String get cancelRecordingAction => 'Zrušit nahrávání';

  @override
  String get programSetToRecord => 'Program nastaven k nahrávání';

  @override
  String get recordingCancelled => 'Nahrávání zrušeno';

  @override
  String get unableToCreateRecording => 'Nelze vytvořit záznam';

  @override
  String get recordSeries => 'Nahrávat seriál';

  @override
  String get seriesSetToRecord => 'Nahrávání seriálu naplánováno';

  @override
  String get seriesRecordingCancelled => 'Nahrávání seriálu zrušeno';

  @override
  String get unableToCreateSeriesRecording =>
      'Nepodařilo se vytvořit nahrávání seriálu';

  @override
  String get watch => 'Sledovat';

  @override
  String get watchChannelLive => 'Sledovat kanál živě';

  @override
  String get liveTvWatchFromStart => 'Sledovat od začátku';

  @override
  String get liveTvRecordingFromStartPrompt =>
      'Tento pořad se právě nahrává, takže ho můžete sledovat od začátku.';

  @override
  String get close => 'Zavřít';

  @override
  String failedToPlayChannel(String name) {
    return 'Nepodařilo se přehrát $name';
  }

  @override
  String get playbackStreamLost =>
      'Přehrávání se zastavilo a nepodařilo se jej obnovit.';

  @override
  String get playbackVideoUnsupported =>
      'Toto zařízení nedokáže přehrát tento formát videa. Zkuste externí přehrávač.';

  @override
  String liveReconnecting(int attempt, int total) {
    return 'Opětovné připojování… ($attempt z $total)';
  }

  @override
  String playerMatchingDisplayRate(String fps) {
    return 'Přizpůsobování obrazovky na $fps fps…';
  }

  @override
  String get playerLoadingStream => 'Načítání streamu...';

  @override
  String get playerStoppingPrevious => 'Zastavování předchozího přehrávání...';

  @override
  String get playerRestoringPosition => 'Obnovování pozice...';

  @override
  String get failedToLoadRecordings => 'Nahrání se nezdařilo';

  @override
  String get scheduledInNext24Hours => 'Naplánováno na příštích 24 hodin';

  @override
  String get recentRecordings => 'Nedávné nahrávky';

  @override
  String get tvSeries => 'TV seriál';

  @override
  String get failedToLoadSchedule => 'Plán se nepodařilo načíst';

  @override
  String get noScheduledRecordings => 'Žádné naplánované nahrávky';

  @override
  String get cancelRecording => 'Zrušit nahrávání?';

  @override
  String cancelScheduledRecordingOf(String name) {
    return 'Zrušit naplánované nahrávání „$name“?';
  }

  @override
  String get no => 'Ne';

  @override
  String get yesCancel => 'Ano, zrušit';

  @override
  String get failedToCancelRecording => 'Záznam se nepodařilo zrušit';

  @override
  String get failedToLoadSeriesRecordings =>
      'Nepodařilo se načíst nahrávky série';

  @override
  String get noSeriesRecordings => 'Žádné nahrávky seriálu';

  @override
  String get cancelSeriesRecording => 'Zrušit nahrávání seriálu';

  @override
  String get cancelSeriesRecordingQuestion => 'Zrušit nahrávání seriálu?';

  @override
  String stopRecordingName(String name) {
    return 'Zastavit nahrávání „$name“?';
  }

  @override
  String get failedToCancelSeriesRecording =>
      'Nahrávání série se nepodařilo zrušit';

  @override
  String get searchThisLibrary => 'Prohledat tuto knihovnu...';

  @override
  String get searchEllipsis => 'Vyhledávání...';

  @override
  String noResultsForQuery(String query) {
    return 'Žádné výsledky pro \"$query\"';
  }

  @override
  String searchFailedError(String error) {
    return 'Hledání se nezdařilo: $error';
  }

  @override
  String searchStillSearching(String sources) {
    return 'Stále se prohledává: $sources';
  }

  @override
  String get seerr => 'Seerr';

  @override
  String get seerrAccountType => 'Typ účtu Seerr';

  @override
  String get jellyfinAccount => 'Jellyfin';

  @override
  String get localAccount => 'Místní';

  @override
  String get savedMedia => 'Uložená média';

  @override
  String get tvShows => 'TV pořady';

  @override
  String get music => 'Hudba';

  @override
  String get musicAlbums => 'Hudební alba';

  @override
  String get noMediaInFilter => 'V tomto filtru nejsou žádná média';

  @override
  String get noDownloadedMediaYet => 'Zatím žádná stažená média';

  @override
  String get browseLibrary => 'Procházet knihovnu';

  @override
  String get deleteDownload => 'Smazat stahování';

  @override
  String removeItemAndFiles(String name) {
    return 'Odstranit \"$name\" a jeho soubory?';
  }

  @override
  String tracksCount(int count) {
    return '$count skladeb';
  }

  @override
  String get album => 'Album';

  @override
  String get playAlbum => 'Přehrát album';

  @override
  String failedToLoadAlbum(String error) {
    return 'Nepodařilo se načíst album: $error';
  }

  @override
  String noDownloadedTracksForAlbum(String name) {
    return 'Pro $name nebyly nalezeny žádné stažené skladby.';
  }

  @override
  String get season => 'Sezóna';

  @override
  String get errorLoadingEpisodes => 'Chyba při načítání epizod';

  @override
  String get noDownloadedEpisodes => 'Žádné stažené epizody';

  @override
  String get deleteEpisode => 'Smazat epizodu';

  @override
  String removeName(String name) {
    return 'Odebrat \"$name\"?';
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
    return 'Díly $first-$last';
  }

  @override
  String get seriesNotFound => 'Série nenalezena';

  @override
  String get errorLoadingSeries => 'Chyba při načítání série';

  @override
  String get downloadedEpisodes => 'Stažené epizody';

  @override
  String seasonNumber(int number) {
    return 'Řada $number';
  }

  @override
  String seasonChip(int number) {
    return 'S$number';
  }

  @override
  String get specials => 'Speciality';

  @override
  String get deleteSeason => 'Smazat sezónu';

  @override
  String deleteAllEpisodesInSeason(String season) {
    return 'Smazat všechny stažené epizody v $season?';
  }

  @override
  String episodeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count epizod',
      many: '$count epizody',
      few: '$count epizody',
      one: '1 epizoda',
    );
    return '$_temp0';
  }

  @override
  String get storageManagement => 'Správa úložiště';

  @override
  String get storageBreakdown => 'Rozdělení úložiště';

  @override
  String get downloadedItems => 'Stažené položky';

  @override
  String get activeDownloads => 'Aktivní stahování';

  @override
  String savedMediaCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count položek',
      many: '$count položky',
      few: '$count položky',
      one: '$count položka',
    );
    return '$_temp0';
  }

  @override
  String savedMediaOfLimit(String used, String limit) {
    return '$used z $limit';
  }

  @override
  String get savedMediaSelectItems => 'Vybrat položky';

  @override
  String get savedMediaNoDownloads => 'Zatím není nic uloženo';

  @override
  String get savedMediaNoDownloadsDetail =>
      'Zahájená stahování se zobrazí zde a můžete je přehrávat i bez připojení.';

  @override
  String get savedMediaNoActiveDownloads => 'Momentálně se nic nestahuje';

  @override
  String get savedMediaNoResults =>
      'Žádná stahování neodpovídají tomuto vyhledávání';

  @override
  String get savedMediaPlayFromStart => 'Přehrát od začátku';

  @override
  String get savedMediaGoToDetails => 'Přejít na podrobnosti';

  @override
  String get savedMediaDeleteDownload => 'Smazat staženou položku';

  @override
  String savedMediaDeleteSeason(String season) {
    return 'Smazat: $season';
  }

  @override
  String savedMediaDeleteEpisodes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Smazat $count dílů',
      many: 'Smazat $count dílu',
      few: 'Smazat $count díly',
      one: 'Smazat $count díl',
    );
    return '$_temp0';
  }

  @override
  String get savedMediaOpenShow => 'Otevřít seriál';

  @override
  String get savedMediaPlayNextUnwatched => 'Přehrát další nezhlédnutý díl';

  @override
  String get savedMediaRead => 'Číst';

  @override
  String get savedMediaCancelDownload => 'Zrušit stahování';

  @override
  String get sortBySize => 'Velikost';

  @override
  String get sortByName => 'Jméno';

  @override
  String get sortByDateAdded => 'Datum přidání';

  @override
  String get storageLimit => 'Limit úložiště';

  @override
  String get noLimit => 'Bez omezení';

  @override
  String get deleteAllDownloads => 'Smazat všechny stažené soubory';

  @override
  String get deleteAllDownloadsWarning =>
      'Tím se odstraní všechny stažené mediální soubory a nelze to vrátit.';

  @override
  String get deleteAll => 'Smazat vše';

  @override
  String get deleteSelected => 'Smazat vybrané';

  @override
  String deleteSelectedCount(int count) {
    return 'Smazat $count stažené položky?';
  }

  @override
  String get musicAndAudiobooks => 'Hudba a audioknihy';

  @override
  String get images => 'Obrázky';

  @override
  String get database => 'Databáze';

  @override
  String ofStorageLimit(String limit) {
    return 'limitu $limit';
  }

  @override
  String get settings => 'Nastavení';

  @override
  String get settingsSearchHint => 'Hledat v nastavení';

  @override
  String get authentication => 'Autentizace';

  @override
  String get autoLoginServerManagement =>
      'Automatické přihlášení, správa serveru';

  @override
  String get pinCode => 'PIN kód';

  @override
  String get setUpPinCodeProtection => 'Nastavte ochranu PIN kódem';

  @override
  String get parentalControls => 'Rodičovská kontrola';

  @override
  String get contentRatingRestrictions => 'Omezení hodnocení obsahu';

  @override
  String get bitRateResolutionBehavior => 'Bitrate, rozlišení, chování';

  @override
  String get languageSizeAppearance => 'Jazyk, velikost, vzhled';

  @override
  String get qualityStorage => 'Kvalita, skladnost';

  @override
  String get mediaRequestIntegration => 'Integrace mediálních požadavků';

  @override
  String get switchServer => 'Přepnout server';

  @override
  String get signOut => 'Odhlásit se';

  @override
  String get versionLicenses => 'Verze, licence';

  @override
  String get account => 'Účet';

  @override
  String get signInAndSecurity => 'Přihlášení a zabezpečení';

  @override
  String get administration => 'Správa';

  @override
  String get serverSettingsUsersLibraries =>
      'Nastavení serveru, uživatelé, knihovny';

  @override
  String get customization => 'Přizpůsobení';

  @override
  String get themeAndLayout => 'Téma a rozvržení';

  @override
  String get videoAndSubtitles => 'Video a titulky';

  @override
  String get pluginAndRequests => 'Plugin a požadavky';

  @override
  String get customizeAccountPlaybackInterface =>
      'Přizpůsobte si účet, přehrávání a chování rozhraní';

  @override
  String optionsCount(int count) {
    return '$count možnosti';
  }

  @override
  String get themeAndAppearance => 'Téma a vzhled';

  @override
  String get focusBorderColor => 'Barva ohraničení zaměření';

  @override
  String get focusColorThemeDefault => 'Výchozí barva motivu';

  @override
  String get watchedIndicators => 'Sledované indikátory';

  @override
  String get showPosterLabels => 'Štítky na plakátech';

  @override
  String get showPosterLabelsSubtitle =>
      'Zobrazit na plakátech štítky, například 4K nebo HDR.';

  @override
  String get always => 'Vždy';

  @override
  String get mixedRowsOnly => 'Pouze smíšené řádky';

  @override
  String get hideUnwatched => 'Skrýt Nesledované';

  @override
  String get episodesOnly => 'Pouze epizody';

  @override
  String get never => 'Nikdy';

  @override
  String get focusExpansionAnimation => 'Animace rozšíření zaostření';

  @override
  String get desktopUiScale => 'Desktop UI Scale';

  @override
  String get scaleFocusedCards =>
      'Měřítko zaměřené nebo vznášené karty a dlaždice';

  @override
  String get seriesThumbnails => 'Miniatury seriálu';

  @override
  String get seriesThumbnailsDescription =>
      'Pouze epizody: použijte kresbu série, která odpovídá každému typu obrazu řádku';

  @override
  String get homeRowInfoOverlay => 'Překryvné informace o domovském řádku';

  @override
  String get showTitleMetadataOnHomeRows =>
      'Při procházení domovských řádků zobrazit název a metadata';

  @override
  String get clockDisplay => 'Zobrazení hodin';

  @override
  String get inMenus => 'V Menu';

  @override
  String get inVideo => 'Ve videu';

  @override
  String get seasonalEffects => 'Sezónní efekty';

  @override
  String get seasonalEffectsDescription => 'Vizuální efekty a sezónní dekorace';

  @override
  String get loadingAnimation => 'Animace načítání';

  @override
  String get loadingAnimationDescription =>
      'Upravte animace načítání používané v aplikaci Moonfin';

  @override
  String get loadingAnimationConfiguration => 'Nastavení animace načítání';

  @override
  String get loadingAnimationImage => 'Obrázek';

  @override
  String get loadingAnimationImageMoonfinLogo => 'Logo Moonfin';

  @override
  String get loadingAnimationImageSpinner => 'Otočné kolečko';

  @override
  String get loadingAnimationImageRunner => 'Běžec';

  @override
  String get loadingAnimationImageMoonPhases => 'Fáze Měsíce';

  @override
  String get loadingAnimationImageMoonfinPhases => 'Fáze Moonfin';

  @override
  String get loadingAnimationImageNeonfinPhases => 'Fáze Neonfin';

  @override
  String get loadingAnimationSize => 'Velikost animace';

  @override
  String get loadingAnimationSizeThumbnail => 'Náhled';

  @override
  String get loadingAnimationSizeSmall => 'Malý';

  @override
  String get loadingAnimationSizeMedium => 'Střední';

  @override
  String get loadingAnimationSizeLarge => 'Velký';

  @override
  String get loadingAnimationPosition => 'Pozice animace';

  @override
  String get loadingAnimationPositionTopLeft => 'Nahoře vlevo';

  @override
  String get loadingAnimationPositionTopCenter => 'Nahoře uprostřed';

  @override
  String get loadingAnimationPositionTopRight => 'Nahoře vpravo';

  @override
  String get loadingAnimationPositionMiddleLeft => 'Uprostřed vlevo';

  @override
  String get loadingAnimationPositionMiddle => 'Uprostřed';

  @override
  String get loadingAnimationPositionMiddleRight => 'Uprostřed vpravo';

  @override
  String get loadingAnimationPositionBottomLeft => 'Dole vlevo';

  @override
  String get loadingAnimationPositionBottomCenter => 'Dole uprostřed';

  @override
  String get loadingAnimationPositionBottomRight => 'Dole vpravo';

  @override
  String get loadingAnimationPositionBouncing => 'Poskakující';

  @override
  String get loadingAnimationSpeed => 'Rychlost animace';

  @override
  String get loadingAnimationSpeedSlow => 'Pomalá';

  @override
  String get loadingAnimationSpeedModerate => 'Střední';

  @override
  String get loadingAnimationSpeedFast => 'Rychlá';

  @override
  String get loadingAnimationSpeedUltra => 'Ultra';

  @override
  String get showLoadingAnimationText => 'Zobrazit text';

  @override
  String get loadingAnimationPreview => 'Náhled';

  @override
  String get snow => 'Sněžení';

  @override
  String get fireworks => 'Ohňostroj';

  @override
  String get confetti => 'Konfety';

  @override
  String get fallingLeaves => 'Padající listí';

  @override
  String get seasonalChristmas => 'Vánoce';

  @override
  String get seasonalPetals => 'Jarní květy';

  @override
  String get seasonalFireflies => 'Světlušky';

  @override
  String get seasonalHalloween => 'Halloween';

  @override
  String get seasonalDensity => 'Hustota';

  @override
  String get seasonalDensityLight => 'Nízká';

  @override
  String get seasonalDensityNormal => 'Normální';

  @override
  String get seasonalDensityHeavy => 'Vysoká';

  @override
  String get seasonalFollower => 'Prvek sledující výběr';

  @override
  String get seasonalFollowerDescription =>
      'Sváteční prvek, například halloweenský ukazatel, sleduje položku vybranou na domovské obrazovce';

  @override
  String get seasonalFollowerPointerDescription =>
      'Sváteční prvek, například halloweenská planžeta, nahradí na obrazovce Domů kurzor myši';

  @override
  String get seasonalRow => 'Sezónní řádek';

  @override
  String get seasonalRowDescription =>
      'Zobrazit řádek svátečních filmů z vaší knihovny a tipy ze služby Seerr, pokud jsou k dispozici.';

  @override
  String get seasonalRowSubtitle => 'Sezónní';

  @override
  String get seasonalRowCountry => 'Země';

  @override
  String get seasonalRowCountryAuto => 'Automatický';

  @override
  String get countryUnitedStates => 'Spojené státy';

  @override
  String get countryCanada => 'Kanada';

  @override
  String get seasonalRowCountryOther => 'Ostatní';

  @override
  String get seasonalRowHolidays => 'Svátky';

  @override
  String get seasonalRowHolidaysHint =>
      'Zrušením zaškrtnutí svátku skryjete jeho řádek.';

  @override
  String get seasonalRowAllYear => 'Zobrazovat celý rok';

  @override
  String get seasonalRowAllYearDescription =>
      'Zobrazovat řádek se svátkem i mimo sváteční období – každý den jiný zaškrtnutý svátek.';

  @override
  String get holidayNewYear => 'Nový rok';

  @override
  String get holidayValentines => 'Valentýn';

  @override
  String get holidayEaster => 'Velikonoce';

  @override
  String get holidayPride => 'Pride';

  @override
  String get holidayHalloween => 'Halloween';

  @override
  String get holidayThanksgiving => 'Den díkůvzdání';

  @override
  String get holidayChristmas => 'Vánoční filmy';

  @override
  String get holidayLunarNewYear => 'Lunární nový rok';

  @override
  String get holidayDiwali => 'Díválí';

  @override
  String get themeMusic => 'Téma Hudba';

  @override
  String get playThemeMusicOnDetailPages =>
      'Přehrávejte tematickou hudbu na stránkách s podrobnostmi';

  @override
  String get themeMusicVolume => 'Téma Hudba Volume';

  @override
  String percentValue(int value) {
    return '$value %';
  }

  @override
  String get themeMusicOnHomeRows => 'Tématická hudba na domácích řádcích';

  @override
  String get playWhenBrowsingHomeScreen =>
      'Přehrát při procházení domovské obrazovky';

  @override
  String get loopThemeMusic => 'Opakovat úvodní hudbu';

  @override
  String get loopThemeMusicSubtitle =>
      'Přehrávat skladbu dokola místo jednoho přehrání';

  @override
  String get detailsBackgroundBlur => 'Podrobnosti Rozostření pozadí';

  @override
  String get detailsBackgroundOpacity => 'Neprůhlednost pozadí';

  @override
  String pixelValue(int value) {
    return '$value px';
  }

  @override
  String get browsingBackgroundBlur => 'Rozostření pozadí procházení';

  @override
  String get maxStreamingBitrate => 'Maximální datový tok streamování';

  @override
  String get maxResolution => 'Maximální rozlišení';

  @override
  String get playerZoomMode => 'Režim zvětšení přehrávače';

  @override
  String get settingsScrollWheelAction => 'Kolečko myši';

  @override
  String get settingsScrollWheelActionDescription =>
      'Zvolte, co má během přehrávání dělat rolování kolečkem myši nad videem.';

  @override
  String get scrollWheelActionOff => 'Vypnuto';

  @override
  String get scrollWheelActionSeek => 'Převíjení (vpřed / zpět)';

  @override
  String get scrollWheelActionVolume => 'Hlasitost';

  @override
  String get playerTooltipVolume => 'Hlasitost';

  @override
  String get fit => 'Fit';

  @override
  String get autoCrop => 'Automatické oříznutí';

  @override
  String get cropBlackBars => 'Oříznout černé pruhy';

  @override
  String get settingsCropBlackBarsDescription =>
      'Po spuštění přehrávání rozpozná zakódované černé pruhy (letterbox), ořízne je a vyplní obrazovku. Znovu je oříznete tlačítkem přiblížení v přehrávači.';

  @override
  String get cropBlackBarsRecropInterval => 'Interval opakovaného oříznutí';

  @override
  String get cropBlackBarsOnce => 'Jednou na začátku';

  @override
  String get cropBlackBarsEverySecond => 'Každou sekundu';

  @override
  String get settingsCropBlackBarsIntervalDescription =>
      'Sledovat změny poměru stran během přehrávání.';

  @override
  String get playerRecroppingBlackBars => 'Opětovné ořezávání černých pruhů';

  @override
  String get playerBlackBarsCropped => 'Černé pruhy oříznuty';

  @override
  String get playerNoBlackBarsFound => 'Nebyly nalezeny žádné černé pruhy';

  @override
  String get playerBlackBarsNotDetected =>
      'Černé pruhy se nepodařilo rozpoznat. Zkuste to znovu ve světlejší scéně';

  @override
  String get stretch => 'Úsek';

  @override
  String get refreshRateSwitching => 'Přepínání obnovovací frekvence';

  @override
  String get disabled => 'Vypnuto';

  @override
  String get manual => 'Ručně';

  @override
  String get autoDetect => 'Automatická detekce';

  @override
  String get scaleOnTv => 'Měřítko v televizi';

  @override
  String get scaleOnDevice => 'Měřítko na zařízení';

  @override
  String get trickPlay => 'Trik Play';

  @override
  String get showPreviewThumbnailsWhenSeeking =>
      'Při hledání zobrazovat náhledy';

  @override
  String get trickplayDisplayStyleSingle => 'Jeden náhled';

  @override
  String get trickplayDisplayStyleStrip => 'Filmový pás';

  @override
  String get trickplayModeFull => 'Celá obrazovka';

  @override
  String get trickplaySettingsPreviewHint =>
      'Tažením posuvníku zobrazíte náhled přetáčení';

  @override
  String get trickplayPreviewScale => 'Velikost náhledu';

  @override
  String get trickplayVerticalOffset => 'Vzdálenost od lišty průběhu';

  @override
  String get trickplayFollowScrubPosition => 'Sledovat pozici přetáčení';

  @override
  String get trickplayFollowScrubPositionSubtitle =>
      'Náhled se při přetáčení posouvá podél lišty průběhu, místo aby zůstával uprostřed';

  @override
  String get trickplayPauseWhileScrubbing => 'Pozastavit při posouvání';

  @override
  String get trickplayPauseWhileScrubbingSubtitle =>
      'Při posouvání se přehrávání pozastaví a obnoví se po stisknutí tlačítka Přehrát. Vypněte tuto volbu, pokud chcete pokračovat v přehrávání a přeskočit rovnou na nové místo';

  @override
  String get showDescriptionOnPause => 'Zobrazit popis při pauze';

  @override
  String get dimVideoShowOverview =>
      'Ztlumit video a zobrazit text přehledu při pozastavení';

  @override
  String get showChapterMarkers => 'Značky kapitol';

  @override
  String get showChapterMarkersDescription =>
      'Označit na časové ose začátek každé kapitoly';

  @override
  String get osdLockButton => 'Tlačítko zámku OSD';

  @override
  String get osdLockButtonDescription =>
      'Zobrazit zamykací tlačítko, které blokuje dotykový vstup, dokud jej dlouho nestisknete';

  @override
  String get playerSwipeGestures => 'Gesta pro hlasitost a jas';

  @override
  String get playerSwipeGesturesDescription =>
      'Přejetím nahoru nebo dolů v přehrávači změníte vlevo jas a vpravo hlasitost';

  @override
  String get playerSwipeSeek => 'Přetáčení přejetím';

  @override
  String get playerSwipeSeekDescription =>
      'Když jsou ovládací prvky skryté, přejetím doleva nebo doprava v přehrávači přeskočíte zpět nebo vpřed';

  @override
  String get invertGestureIndicators => 'Obrátit ukazatele gest';

  @override
  String get invertGestureIndicatorsDescription =>
      'Zobrazí ukazatele jasu a hlasitosti na stejné nebo opačné straně obrazovky než samotné gesto';

  @override
  String get gestureIndicatorSame => 'Stejná strana';

  @override
  String get gestureIndicatorInverted => 'Opačná strana';

  @override
  String get osdButtons => 'Tlačítka přehrávače';

  @override
  String get osdButtonsDescription =>
      'Vyberte tlačítka zobrazovaná v přehrávači';

  @override
  String get osdButtonsSectionDescription =>
      'Ovládací prvky přehrávání jsou zobrazeny vždy. Vše ostatní níže je na vás a každý typ zařízení má vlastní seznam.';

  @override
  String get detailButtons => 'Tlačítka akcí';

  @override
  String get detailButtonsDescription =>
      'Vyberte tlačítka zobrazovaná na obrazovce s podrobnostmi';

  @override
  String get detailButtonsSectionDescription =>
      'Tlačítko Přehrát je vždy první a zamčená tlačítka zůstávají stále zobrazena. Vše ostatní je na vás a každý typ zařízení má vlastní seznam.';

  @override
  String get actionButtonsOnScreen => 'Tlačítka akcí na obrazovce';

  @override
  String get actionButtonsOnScreenDescription =>
      'Nastavte, kolik tlačítek akcí se zobrazí, než se ostatní skryjí do nabídky Další akce.';

  @override
  String get actionButtonsOnScreenCappedDescription =>
      'Styl Stage zobrazuje nejvýše 5 tlačítek, Quick Look 6 a Frost 5 nebo 6 podle velikosti obrazovky. Ostatní najdete pod položkou Více.';

  @override
  String get actionButtonsOnScreenAuto => 'Automaticky (výchozí pro motiv)';

  @override
  String get actionButtonsOnScreenPlayOnly => '1 (pouze Přehrát)';

  @override
  String get actionButtonsOnScreenAll => 'Vše (vodorovné posouvání)';

  @override
  String get detailMetadata => 'Řádek metadat';

  @override
  String get detailMetadataDescription =>
      'Vyberte a uspořádejte metadata zobrazovaná na obrazovce s podrobnostmi';

  @override
  String get detailMetadataSectionDescription =>
      'Zapněte nebo vypněte jednotlivá metadata a uspořádejte pořadí, v jakém se zobrazují na obrazovce podrobností. Každý typ zařízení má vlastní seznam.';

  @override
  String get detailMetadataYear => 'Rok vydání';

  @override
  String get detailMetadataParentalRating => 'Věkové hodnocení';

  @override
  String get detailMetadataRuntimeAndSeasons => 'Délka a řady';

  @override
  String get detailMetadataStatus => 'Stav série';

  @override
  String get detailMetadataStatusSubtitle =>
      'Zobrazuje, zda seriál pokračuje, skončil nebo se vrací';

  @override
  String get detailMetadataGenres => 'Žánry';

  @override
  String get detailMetadataSeerrAvailability => 'Dostupnost v Seerr';

  @override
  String get detailMetadataSeerrAvailabilitySubtitle =>
      'Zobrazuje stav požadavků a dostupnosti médií ze služby Seerr';

  @override
  String get detailMetadataUpcomingEpisodeDate => 'Nadcházející díly';

  @override
  String get detailMetadataUpcomingEpisodeDateSubtitle =>
      'Používá Sonarr a TMDB k zobrazení nadcházejících dat vydání';

  @override
  String get detailSections => 'Sekce';

  @override
  String get detailSectionsDescription =>
      'Vyberte, které části obrazovky s podrobnostmi se mají zobrazovat';

  @override
  String get detailSectionsScreenDescription =>
      'Zobrazeny jsou pouze sekce podporované aktuálním stylem stránky podrobností. Pokud některou skryjete, skryje se v každém stylu, který ji obsahuje.';

  @override
  String get detailSectionGroupHeader => 'Záhlaví';

  @override
  String get detailSectionGroupSections => 'Sekce';

  @override
  String get detailSectionGroupPerson => 'Stránky osob';

  @override
  String get detailSectionGroupCollection => 'Stránky kolekcí';

  @override
  String get detailSectionGroupOther => 'Ostatní';

  @override
  String get detailSectionLogo => 'Logo';

  @override
  String get detailSectionLogoSubtitle => 'Při vypnutí zobrazí název jako text';

  @override
  String get detailSectionTagline => 'Slogan';

  @override
  String get detailSectionPoster => 'Plakát';

  @override
  String get detailSectionVersionBadge => 'Odznak verze';

  @override
  String get detailSectionUpNext => 'Další Nahoru';

  @override
  String get detailSectionLyrics => 'Text';

  @override
  String get detailSectionCast => 'Odeslat';

  @override
  String get detailSectionCastSubtitle => 'Také na stránkách kolekcí';

  @override
  String get detailSectionCrew => 'Režie a scénář';

  @override
  String get detailSectionStudios => 'Studia';

  @override
  String get detailSectionChapters => 'Kapitoly';

  @override
  String get detailSectionExtras => 'Bonusy';

  @override
  String get detailSectionCollections => 'Sbírky';

  @override
  String get detailSectionMoreLikeThis => 'Více podobných';

  @override
  String get detailSectionMoreLikeThisSubtitle =>
      'Také podobná alba a interpreti';

  @override
  String get detailSectionMoreEpisodes => 'Další díly';

  @override
  String get detailSectionMoreEpisodesSubtitle => 'Na stránkách dílů';

  @override
  String get detailSectionMediaInfo => 'Informace o médiu';

  @override
  String get detailSectionMediaInfoSubtitle =>
      'Soubor, streamy a kontrola přímého přehrávání';

  @override
  String get detailSectionSeerrGenresTags => 'Žánry a štítky';

  @override
  String get detailSectionSeerrStats => 'Statistiky';

  @override
  String get detailSectionSeerrStreaming => 'Streamovací služby';

  @override
  String get seerrStreamingOn => 'K dispozici na';

  @override
  String get detailSectionSeerrRecommendations => 'Doporučení';

  @override
  String get detailSectionSeerrSimilar => 'Podobné tituly';

  @override
  String get detailSectionSeerrCollection => 'Banner kolekce';

  @override
  String get detailSectionSeerrPersonAppearances => 'Účinkování';

  @override
  String get detailSectionSeerrPersonCrew => 'Ve štábu';

  @override
  String get detailSectionPersonPagesSubtitle => 'Na stránkách osob';

  @override
  String get detailSectionBiography => 'Životopis';

  @override
  String get detailSectionBirthplace => 'Místo narození';

  @override
  String get detailSectionPersonLinks => 'Odkazy';

  @override
  String get detailSectionPersonLinksSubtitle => 'IMDb, TMDB a sociální sítě';

  @override
  String get detailSectionMinimalistFallbackSubtitle =>
      'Zobrazuje se na stránkách, které styl Minimalist přenechává stylu Spotlight';

  @override
  String get detailSectionGuestAppearances => 'Hostující role';

  @override
  String get detailSectionMusicVideos => 'Hudební videa';

  @override
  String get detailSectionPlaylistOrder => 'Pořadí v playlistu';

  @override
  String get detailSectionBookGenres => 'Žánry knih';

  @override
  String get detailSectionPhotoExif => 'Podrobnosti fotografie';

  @override
  String upcomingEpisodeNext(String date, int season, int episode) {
    return 'Další: $date (S$season:E$episode)';
  }

  @override
  String get upcomingEpisodeToday => 'Dnes';

  @override
  String get upcomingEpisodeTomorrow => 'Zítra';

  @override
  String get radarrCalendarRow => 'Nadcházející filmy (Radarr)';

  @override
  String get sonarrCalendarRow => 'Nadcházející seriály (Sonarr)';

  @override
  String get mergedCalendarRow => 'Nadcházející premiéry';

  @override
  String get arrCalendarsRowSubtitle => 'Kalendáře Radarr a Sonarr';

  @override
  String get radarrCalendarRowSubtitle => 'Kalendář Radarr';

  @override
  String get sonarrCalendarRowSubtitle => 'Kalendář Sonarr';

  @override
  String calendarReleaseIn(int days, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Za $days dní',
      many: 'Za $days dne',
      few: 'Za $days dny',
      one: 'Za $days den',
      zero: 'Dnes',
    );
    return '$_temp0 ($date)';
  }

  @override
  String get calendarReleaseCinema => 'Kino';

  @override
  String get calendarReleaseDigital => 'Digitálně';

  @override
  String get calendarReleasePhysical => 'Fyzické vydání';

  @override
  String get upcomingCalendars => 'Kalendáře premiér';

  @override
  String get upcomingCalendarsDescription =>
      'Vyberte, co se zobrazí v řádcích Radarr a Sonarr.';

  @override
  String get radarrCalendarShowCinema =>
      'Zobrazit nadcházející premiéry v kinech';

  @override
  String get radarrCalendarShowDigital =>
      'Zobrazit nadcházející digitální vydání';

  @override
  String get radarrCalendarShowPhysical =>
      'Zobrazit nadcházející vydání na fyzických nosičích';

  @override
  String get calendarShowReleaseDate =>
      'Zobrazit datum vydání na obrazovce Domů';

  @override
  String get radarrCalendarHideDownloaded =>
      'Skrýt filmy, které už jsou na serveru';

  @override
  String get sonarrCalendarShowEpisodeInfo => 'Zobrazit informace o díle';

  @override
  String get sonarrCalendarHideDownloaded =>
      'Skrýt díly, které už jsou na serveru';

  @override
  String get mergeRadarrSonarrCalendars => 'Sloučit kalendáře Sonarr a Radarr';

  @override
  String get moveUp => 'Posunout nahoru';

  @override
  String get moveDown => 'Přesunout dolů';

  @override
  String get buttonOrderHint =>
      'Pořadí změníte pomocí šipek. Na dálkovém ovladači přesunete zvýrazněné tlačítko šipkami doleva a doprava. Vypnuté tlačítko se přesune na konec pod ostatní.';

  @override
  String get buttonShownInSyncPlayGroup =>
      'Zobrazuje se pouze během společného sledování';

  @override
  String get orientationLock => 'Zámek orientace';

  @override
  String get fullscreen => 'Celá obrazovka';

  @override
  String get audioBehavior => 'Zvukové chování';

  @override
  String get downmixToStereo => 'Downmix do Sterea';

  @override
  String get defaultAudioLanguage => 'Výchozí jazyk zvuku';

  @override
  String get fallbackAudioLanguage => 'Záložní jazyk zvuku';

  @override
  String get preferDefaultAudioTrack => 'Upřednostnit výchozí zvukovou stopu';

  @override
  String get preferFileDefaultAudioTrackDescription =>
      'Upřednostnit stopu označenou v souboru jako výchozí před porovnáváním jazyků.';

  @override
  String get preferAudioDescription => 'Upřednostnit stopy s audiopopisem';

  @override
  String get preferAudioDescriptionDescription =>
      'Upřednostnit stopy s audiopopisem před běžnými stopami.';

  @override
  String get autoServerDefault => 'Auto (výchozí nastavení serveru)';

  @override
  String get english => 'angličtina';

  @override
  String get spanish => 'španělština';

  @override
  String get french => 'francouzština';

  @override
  String get german => 'Němec';

  @override
  String get italian => 'italština';

  @override
  String get portuguese => 'portugalština';

  @override
  String get japanese => 'japonský';

  @override
  String get korean => 'korejština';

  @override
  String get chinese => 'čínština';

  @override
  String get russian => 'ruština';

  @override
  String get arabic => 'arabština';

  @override
  String get hindi => 'hindština';

  @override
  String get dutch => 'holandský';

  @override
  String get swedish => 'švédský';

  @override
  String get norwegian => 'norský';

  @override
  String get danish => 'dánština';

  @override
  String get finnish => 'finština';

  @override
  String get polish => 'polština';

  @override
  String get ac3Passthrough => 'Průchod AC3';

  @override
  String get dtsPassthrough => 'Průchod DTS';

  @override
  String get trueHdSupport => 'Podpora TrueHD';

  @override
  String get enableDtsPassthrough =>
      'Bitstream DTS audio pouze do AVR; vyžaduje podporu přijímače a zdrojovou stopu DTS';

  @override
  String get settingsAudioFallbackCodec => 'Zvukový záložní kodek';

  @override
  String get settingsAudioFallbackCodecDescription =>
      'Vyberte cílový formát pro překódování vícekanálového zvuku, když zdrojový stream nelze přehrát přímo ani poslat v původní podobě.';

  @override
  String get transcodeAudioCodecs => 'Zvukové kodeky k překódování';

  @override
  String get transcodeAudioCodecsDescription =>
      'Server převede zvuk v těchto formátech, místo aby ho posílal beze změny.';

  @override
  String get settingsAudioFallbackCodecAuto =>
      'Automatická detekce\n(doporučeno)';

  @override
  String get settingsAudioFallbackCodecAac => 'AAC\n(výchozí)';

  @override
  String get settingsAudioFallbackCodecAc3 => 'AC3\n(Dolby Digital)';

  @override
  String get settingsAudioFallbackCodecEac3 => 'EAC3\n(Dolby Digital Plus)';

  @override
  String get settingsAudioFallbackCodecMp3 => 'MP3\n(pouze stereo)';

  @override
  String get settingsAudioFallbackCodecOpus => 'Opus\n(úsporný)';

  @override
  String get settingsAudioFallbackCodecFlac => 'FLAC\n(bezztrátový)';

  @override
  String get settingsMaxAudioChannels => 'Maximální počet zvukových kanálů';

  @override
  String get settingsMaxAudioChannelsDescription =>
      'Nastavte maximální počet kanálů vaší zvukové sestavy. Vícekanálové streamy nad tímto limitem se smíchají do menšího počtu kanálů nebo překódují.';

  @override
  String get settingsMaxAudioChannelsAuto =>
      'Automatická detekce\n(výchozí podle hardwaru)';

  @override
  String get settingsMaxAudioChannelsMono => '1.0 Mono';

  @override
  String get settingsMaxAudioChannelsStereo => '2.0 Stereo';

  @override
  String get settingsMaxAudioChannels3_0 => '3.0 / 2.1 Surround';

  @override
  String get settingsMaxAudioChannels4_0 => '4.0 / 3.1 Kvadrofonní';

  @override
  String get settingsMaxAudioChannels5_0 => '5.0 / 4.1 Surround';

  @override
  String get settingsMaxAudioChannels5_1 => '5.1 Surround';

  @override
  String get settingsMaxAudioChannels6_1 => '6.1 Surround';

  @override
  String get settingsMaxAudioChannels7_1 => '7.1 Surround';

  @override
  String get settingsAudioPassthroughAdvanced => 'Průchod (pokročilé)';

  @override
  String get settingsAudioCodecPassthrough => 'Průchod kodekem';

  @override
  String get settingsAudioCodecPassthroughDescription =>
      'Povolte pouze formáty, které váš AVR nebo HDMI umyvadlo podporuje.';

  @override
  String get settingsAudioEac3Passthrough => 'Průchod EAC3';

  @override
  String get settingsAudioDtsCorePassthrough => 'DTS Core Passthrough';

  @override
  String get settingsAudioDtsHdPassthrough => 'Průchod DTS-HD MA';

  @override
  String get settingsAudioPassthroughMode => 'Průchod';

  @override
  String get settingsAudioPassthroughModeDescription =>
      'Způsob přenosu komprimovaného prostorového zvuku do TV nebo receiveru.';

  @override
  String get settingsAudioDelayDecoded => 'Zpoždění zvuku (dekódovaný)';

  @override
  String get settingsAudioDelayDecodedDescription =>
      'Použije se u každého videa, když zvuk dekóduje toto zařízení. Záporná hodnota přehraje zvuk dříve.';

  @override
  String get settingsAudioDelayPassthrough => 'Zpoždění zvuku (přímý průchod)';

  @override
  String get settingsAudioDelayPassthroughDescription =>
      'Použije se u každého videa při přímém průchodu zvuku do televizoru nebo receiveru. Záporná hodnota přehraje zvuk dříve.';

  @override
  String get settingsAudioPassthroughModeDisabled =>
      'Vypnuto (vždy dekódovat na tomto zařízení)';

  @override
  String get settingsAudioPassthroughModeAuto =>
      'Automaticky (podle zjištěné podpory zařízení)';

  @override
  String get settingsAudioPassthroughModeManual =>
      'Ručně (vyberte formáty níže)';

  @override
  String get settingsAudioPassthroughSystemNote =>
      'Vaše zařízení Apple samo rozhoduje, který zvuk projde do receiveru beze změny. Formáty DTS a TrueHD se vždy nejprve dekódují přímo v zařízení.';

  @override
  String get settingsAudioPassthroughOutput => 'Výstup přímého průchodu zvuku';

  @override
  String get settingsAudioPassthroughOutputDescription =>
      'Určuje, kdo balí datový tok pro rozhraní HDMI. Pokud je přímý průchod zvuku na tomto zařízení tichý nebo se zadrhává, zkuste balení aplikací.';

  @override
  String get settingsAudioPassthroughOutputPlatform =>
      'Automaticky, systémové balení (AudioTrack RAW)';

  @override
  String get settingsAudioPassthroughOutputIec =>
      'Balení aplikací (AudioTrack IEC)';

  @override
  String get settingsAudioPassthroughOutputIecLabel => 'Aplikace (IEC)';

  @override
  String get settingsAudioPassthroughOutputIecTrueHd =>
      'Balení aplikací pouze pro TrueHD';

  @override
  String get settingsAudioPassthroughOutputIecTrueHdLabel =>
      'Aplikace (pouze TrueHD)';

  @override
  String get settingsAudioPassthroughOutputPlatformHint =>
      'Funguje s většinou televizorů a receiverů. Doporučujeme začít zde.';

  @override
  String get settingsAudioPassthroughOutputIecHint =>
      'Zkuste tuto možnost, pokud je přímý průchod zvuku v režimu Automaticky tichý nebo se zadrhává.';

  @override
  String get settingsAudioPassthroughOutputIecTrueHdHint =>
      'Zkuste tuto možnost, pokud se TrueHD v režimu Automaticky přehrává bez zvuku Atmos, ale ostatní formáty se s balením aplikací nespustí.';

  @override
  String get settingsAudioPassthroughFallback =>
      'Dekódovat tichý přímý průchod';

  @override
  String get settingsAudioPassthroughFallbackDescription =>
      'Pokud výstup nedokáže přehrát stopu přímého průchodu a zůstane tichý, dekóduje ji přímo toto zařízení.';

  @override
  String get settingsDownmixToStereoDescription =>
      'Smíchá veškerý dekódovaný zvuk do dvou kanálů.';

  @override
  String get settingsAudioEac3IncludesAtmos =>
      'Přímý průchod zvuku E-AC-3 včetně Dolby Atmos (JOC).';

  @override
  String get settingsAudioDtsHdIncludesDtsX =>
      'Přímý průchod zvuku DTS-HD včetně DTS:X.';

  @override
  String get settingsAudioTrueHdIncludesAtmos =>
      'Přímý průchod zvuku TrueHD včetně Dolby Atmos.';

  @override
  String get settingsAudioTrueHdPassthrough => 'TrueHD Passthrough';

  @override
  String get settingsDetectedAudioCapabilities => 'Zjištěné zvukové schopnosti';

  @override
  String get settingsDetectedAudioCapabilitiesUnavailable =>
      'Zatím není k dispozici žádný snímek schopnosti běhu.';

  @override
  String get settingsAudioRouteLabel => 'Trasa';

  @override
  String get settingsAudioDecodeLabel => 'Dekódovat';

  @override
  String get settingsAudioPassthroughLabel => 'Průchod';

  @override
  String get settingsAudioHdRoute => 'HD audio trasa';

  @override
  String get settingsAudioRouteHdmi => 'HDMI';

  @override
  String get settingsAudioRouteArc => 'ARC';

  @override
  String get settingsAudioRouteEarc => 'eARC';

  @override
  String get settingsAudioRouteBluetooth => 'Bluetooth';

  @override
  String get settingsAudioRouteSpeaker => 'Reproduktor';

  @override
  String get settingsAudioRouteHeadphones => 'Sluchátka';

  @override
  String settingsAudioPcmChannels(int count) {
    return '${count}k PCM';
  }

  @override
  String get nightMode => 'Noční režim';

  @override
  String get compressDynamicRange => 'Komprimujte dynamický rozsah';

  @override
  String get advancedMpv => 'Pokročilé mpv';

  @override
  String get enableCustomMpvConf => 'Povolit vlastní mpv.conf';

  @override
  String get applyMpvConfBeforePlayback =>
      'Před zahájením přehrávání použijte uživatelsky specifikovaný soubor mpv.conf';

  @override
  String get unsafeAdvancedMpvOptions => 'Nebezpečné pokročilé možnosti mpv';

  @override
  String get unsafeMpvOptionsDescription =>
      'Povolit širší sadu možností mpv. Může narušit chování přehrávání.';

  @override
  String get hardwareDecoding => 'Hardwarové dekódování';

  @override
  String get hardwareDecodingSubtitle =>
      'Může zlepšit výkon, ale na některých zařízeních může způsobit problémy s přehráváním.';

  @override
  String get nextUpAndQueuing => 'Další nahoru a řazení do fronty';

  @override
  String get nextUpDisplay => 'Další Nahoru Zobrazení';

  @override
  String get extended => 'Rozšířené';

  @override
  String get minimal => 'Minimální';

  @override
  String get nextUpTimeout => 'Další Up Timeout';

  @override
  String secondsValue(int value) {
    return '$value s';
  }

  @override
  String get mediaQueuing => 'Zařazení médií do fronty';

  @override
  String get autoQueueNextEpisodes =>
      'Automaticky zařadit další epizody do fronty';

  @override
  String get stillWatchingPrompt => 'Stále sleduje výzvu';

  @override
  String afterEpisodesAndHours(int episodes, double hours) {
    return 'Po $episodes epizodách / ${hours}h';
  }

  @override
  String get resumeAndSkip => 'Obnovit a přeskočit';

  @override
  String get resumeRewind => 'Převinutí při navázání';

  @override
  String get unpauseRewind => 'Zrušit pozastavení přetáčení';

  @override
  String get fiveSeconds => '5 sekund';

  @override
  String get tenSeconds => '10 sekund';

  @override
  String get fifteenSeconds => '15 sekund';

  @override
  String get thirtySeconds => '30 sekund';

  @override
  String get skipBackLength => 'Přeskočit zpět délku';

  @override
  String get skipForwardLength => 'Přeskočit délku vpřed';

  @override
  String get customMpvConfPath => 'Vlastní cesta mpv.conf';

  @override
  String get notSetMpvConf =>
      'Není nastaveno. Moonfin zkusí výchozí mpv.conf ve složkách app/data.';

  @override
  String get selectMpvConf => 'Vyberte mpv.conf';

  @override
  String get pathToMpvConf => '/cesta/k/mpv.conf';

  @override
  String get subtitleStyleDescription =>
      'Nastavení stylu (velikost, barva, offset) platí pro textové titulky (SRT, VTT, TTML). Titulky ASS/SSA používají svůj vlastní vložený styl, pokud není vypnuto „přímé přehrávání ASS/SSA“. Bitmapové titulky (PGS, DVB, VobSub) nelze změnit.';

  @override
  String get defaultSubtitleLanguage => 'Výchozí jazyk titulků';

  @override
  String get subtitleDownloadLanguages => 'Jazyky pro stahování titulků';

  @override
  String get subtitleDownloadLanguagesDescription =>
      'Jazyky, ve kterých se budou hledat titulky ke stažení (nejvýše 5). Volba Automaticky hledá jeden jazyk podle výchozího jazyka titulků nebo videa.';

  @override
  String get preferredSecondarySubtitleLanguage =>
      'Upřednostňovaný jazyk sekundárních titulků';

  @override
  String get secondarySubtitlesEnabledSubtitle =>
      'Zobrazit současně druhou stopu titulků. Nabídka titulků se pak nejprve zeptá na výběr primární nebo sekundární stopy';

  @override
  String get defaultToNoSubtitles => 'Výchozí nastavení je Bez titulků';

  @override
  String get turnOffSubtitlesByDefault =>
      'Ve výchozím nastavení titulky vypnout';

  @override
  String get subtitleSize => 'Velikost titulků';

  @override
  String get primarySubtitleSlot => 'Primární stopa';

  @override
  String get secondarySubtitleSlot => 'Sekundární stopa';

  @override
  String get secondarySubtitleTrack => 'Sekundární titulky';

  @override
  String get secondaryDelayAdjustment => 'Úprava sekundárního zpoždění';

  @override
  String decreaseValue(String setting) {
    return 'Snížit hodnotu: $setting';
  }

  @override
  String increaseValue(String setting) {
    return 'Zvýšit hodnotu: $setting';
  }

  @override
  String get textFillColor => 'Barva výplně textu';

  @override
  String get backgroundColor => 'Barva pozadí';

  @override
  String get textStrokeColor => 'Barva tahu textu';

  @override
  String get subtitleCustomization => 'Přizpůsobení titulků';

  @override
  String get subtitleCustomizationDescription => 'Přizpůsobte vzhled titulků';

  @override
  String get subtitleMode => 'Režim titulků';

  @override
  String get subtitleModeFlagged => 'Označené';

  @override
  String get subtitleModeAlways => 'Vždy';

  @override
  String get subtitleModeForeign => 'Cizojazyčné';

  @override
  String get subtitleModeForced => 'Vynucené';

  @override
  String get subtitleModeFlaggedDescription =>
      'Přehrává stopy, které jsou v metadatech mediálního souboru interně označené jako „výchozí“ nebo „vynucené“.';

  @override
  String get subtitleModeAlwaysDescription =>
      'Automaticky načte a zobrazí titulky při každém spuštění videa.';

  @override
  String get subtitleModeForeignDescription =>
      'Automaticky zapne titulky, pokud je výchozí zvuková stopa v cizím jazyce.';

  @override
  String get subtitleModeForcedDescription =>
      'Načte pouze titulky výslovně označené příznakem „vynucené“.';

  @override
  String get subtitleModeNoneDescription =>
      'Zcela vypne automatické načítání titulků.';

  @override
  String get fallbackSubtitleLanguage => 'Záložní jazyk titulků';

  @override
  String get subtitleStream => 'Stream titulků';

  @override
  String get subtitlePreviewText => 'Příliš žluťoučký kůň úpěl ďábelské ódy';

  @override
  String get verticalOffset => 'Vertikální posun';

  @override
  String get pgsDirectPlay => 'Přímá hra PGS';

  @override
  String get directPlayPgsSubtitles => 'Přímé přehrávání titulků PGS';

  @override
  String get assSsaDirectPlay => 'Přímé přehrávání ASS/SSA';

  @override
  String get directPlayAssSsaSubtitles => 'Přímé přehrávání titulků ASS/SSA';

  @override
  String get white => 'Bílý';

  @override
  String get black => 'Černý';

  @override
  String get yellow => 'Žluť';

  @override
  String get green => 'Zelený';

  @override
  String get cyan => 'azurová';

  @override
  String get red => 'Červený';

  @override
  String get transparent => 'Průhledný';

  @override
  String get semiTransparentBlack => 'Poloprůhledná černá';

  @override
  String get semiTransparentWhite => 'Poloprůhledná bílá';

  @override
  String get lightGray => 'Světle šedá';

  @override
  String get darkGray => 'Tmavě šedá';

  @override
  String get blue => 'Modrá';

  @override
  String get magenta => 'Purpurová';

  @override
  String get global => 'Globální';

  @override
  String get desktop => 'Počítač';

  @override
  String get mobile => 'Mobilní';

  @override
  String get tv => 'televize';

  @override
  String loadedProfileSettings(String profile) {
    return 'Načteno nastavení profilu $profile.';
  }

  @override
  String failedToLoadProfileSettings(String profile) {
    return 'Nepodařilo se načíst nastavení profilu $profile.';
  }

  @override
  String syncedSettingsToProfile(String profile) {
    return 'Synchronizováno místní nastavení s profilem $profile.';
  }

  @override
  String get syncing => 'Synchronizace...';

  @override
  String resetProfileTitle(String profile) {
    return 'Resetovat profil $profile?';
  }

  @override
  String resetProfileDescription(String profile) {
    return 'Tímto smažete profil $profile ze serveru a obnovíte všechna synchronizovaná nastavení na tomto zařízení na výchozí hodnoty.';
  }

  @override
  String get resetGlobalProfileDescription =>
      'Tímto smažete všechny uložené profily ze serveru a obnovíte všechna synchronizovaná nastavení na tomto zařízení na výchozí hodnoty.';

  @override
  String profileReset(String profile) {
    return 'Profil $profile byl resetován na výchozí hodnoty.';
  }

  @override
  String get resetRatingsTitle => 'Resetovat hodnocení?';

  @override
  String get resetRatingsDescription =>
      'Tímto vrátíte všechna nastavení hodnocení na výchozí hodnoty, včetně zobrazovaných zdrojů a jejich pořadí.';

  @override
  String get ratingsReset => 'Hodnocení bylo resetováno na výchozí hodnoty.';

  @override
  String failedToResetProfile(String profile) {
    return 'Nepodařilo se resetovat profil $profile.';
  }

  @override
  String get profileSyncHidden => 'Synchronizace profilu skryta';

  @override
  String get enablePluginSyncDescription =>
      'Chcete-li zde zobrazit ovládací prvky profilu, povolte v nastavení pluginu synchronizaci serverového pluginu.';

  @override
  String get quality => 'Kvalitní';

  @override
  String get defaultDownloadQuality => 'Výchozí kvalita stahování';

  @override
  String get network => 'Síť';

  @override
  String get wifiOnlyDownloads => 'Stahování pouze pro WiFi';

  @override
  String get tvOfflineDownloads => 'Povolit offline stahování';

  @override
  String get tvOfflineDownloadsSubtitle =>
      'Zobrazit možnosti stahování na stránkách položek';

  @override
  String get reportDownloadsActivity => 'Zobrazovat stahování na serveru';

  @override
  String get reportDownloadsActivitySubtitle =>
      'Umožní správci serveru vidět vaše překódovaná stahování na nástěnce';

  @override
  String get onlyDownloadOnWifi => 'Stahujte pouze při připojení k WiFi';

  @override
  String get storage => 'Skladování';

  @override
  String get storageUsed => 'Použité úložiště';

  @override
  String get manage => 'Spravovat';

  @override
  String get calculating => 'Počítání...';

  @override
  String get downloadLocation => 'Umístění ke stažení';

  @override
  String get defaultLabel => 'Výchozí';

  @override
  String get sdCard => 'SD karta';

  @override
  String get downloadLocationLimitedByAndroid =>
      'Systém Android umožňuje aplikaci Moonfin zapisovat pouze do jejích vlastních složek a toto zařízení nemá žádné vyměnitelné úložiště. Chcete-li, aby k uloženým souborům měly přístup i jiné aplikace, zapněte výše volbu Uložit do složky Stažené soubory.';

  @override
  String get saveToDownloadsFolder => 'Uložit do složky Stažené soubory';

  @override
  String get downloadsVisibleToOtherApps =>
      'Downloads/Moonfin — viditelné pro ostatní aplikace';

  @override
  String get dangerZone => 'Nebezpečná zóna';

  @override
  String get clearAllDownloads => 'Vymazat všechna stažená data';

  @override
  String get original => 'Originál';

  @override
  String get changeDownloadLocation => 'Změnit umístění stahování';

  @override
  String get changeDownloadLocationDescription =>
      'Nové stažené soubory budou uloženy do vybrané složky. Stávající stažené soubory zůstanou na svém aktuálním místě a lze je spravovat v nastavení úložiště.';

  @override
  String get confirm => 'Potvrdit';

  @override
  String get cannotWriteToFolder =>
      'Nelze zapisovat do vybrané složky. Vyberte prosím jiné umístění nebo udělte oprávnění k úložišti.';

  @override
  String get saveToDownloadsFolderQuestion =>
      'Uložit do složky Stažené soubory?';

  @override
  String get saveToDownloadsFolderDescription =>
      'Stažená média se uloží do složky Downloads/Moonfin na vašem zařízení. Tyto soubory budou viditelné pro ostatní aplikace, jako je vaše galerie nebo hudební přehrávač.\n\nStávající stažené soubory zůstanou na svém aktuálním místě.';

  @override
  String get transcodingTimeRemainingUnavailable =>
      'Překódování: zbývající čas není k dispozici';

  @override
  String get enable => 'Umožnit';

  @override
  String get clearAllDownloadsWarning =>
      'Touto akcí smažete všechna stažená média a nelze ji vrátit zpět.';

  @override
  String get clearAll => 'Vymazat vše';

  @override
  String get navigationStyle => 'Styl navigace';

  @override
  String get topBar => 'Horní lišta';

  @override
  String get leftSidebar => 'Levý postranní panel';

  @override
  String get showShuffleButton => 'Zobrazit tlačítko Shuffle';

  @override
  String get showGenresButton => 'Zobrazit tlačítko žánrů';

  @override
  String get showFavoritesButton => 'Zobrazit tlačítko Oblíbené';

  @override
  String get showLiveTvButton => 'Zobrazit tlačítko Živé vysílání';

  @override
  String get showDownloadsButton => 'Zobrazit tlačítko Stahování';

  @override
  String get showLibrariesInButton => 'Zobrazit knihovny na liště Toolbar';

  @override
  String get showLibrariesIndividually => 'Zobrazit knihovny jednotlivě';

  @override
  String get showLibrariesIndividuallySubtitle =>
      'Zobrazit každou knihovnu jako samostatné tlačítko v navigačním panelu namísto nabídky Knihovny';

  @override
  String get navbarAlwaysExpanded => 'Vždy zobrazovat popisky navigační lišty';

  @override
  String get showSeerrButton => 'Zobrazit tlačítko Seerr';

  @override
  String get navbarOpacity => 'Neprůhlednost navigační lišty';

  @override
  String get navbarColor => 'Barva navigační lišty';

  @override
  String get mediaBarOverlayColor => 'Barva překryvu';

  @override
  String get mediaBarOverlayOpacity => 'Krytí překryvu';

  @override
  String get gray => 'Šedá';

  @override
  String get darkBlue => 'Tmavě modrá';

  @override
  String get purple => 'Fialová';

  @override
  String get teal => 'Modrozelená';

  @override
  String get navy => 'námořnictvo';

  @override
  String get charcoal => 'Dřevěné uhlí';

  @override
  String get brown => 'Hnědý';

  @override
  String get darkRed => 'Tmavě červená';

  @override
  String get darkGreen => 'Tmavě zelená';

  @override
  String get slate => 'Břidlice';

  @override
  String get indigo => 'Indigová';

  @override
  String get libraryDisplay => 'Zobrazení knihovny';

  @override
  String get posterLabel => 'Plakát';

  @override
  String get thumbnailLabel => 'Náhled';

  @override
  String get bannerLabel => 'Prapor';

  @override
  String get overridePerLibrarySettings => 'Přepsat nastavení podle knihovny';

  @override
  String get applyImageTypeToAllLibraries =>
      'Použijte typ obrázku na všechny knihovny';

  @override
  String get multiServerLibraries => 'Multiserverové knihovny';

  @override
  String get showLibrariesFromAllServers =>
      'Zobrazit knihovny ze všech připojených serverů';

  @override
  String get mergeLibrariesByType => 'Sloučit knihovny filmů a seriálů';

  @override
  String get mergeLibrariesByTypeDescription =>
      'Pokud jsou zapnuté knihovny z více serverů, zobrazí se jedna knihovna Filmy a jedna knihovna Seriály pro všechny servery. Titul dostupný na více serverech bude uveden pouze jednou.';

  @override
  String mergedServerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Na $count serverech',
      many: 'Na $count serveru',
      few: 'Na $count serverech',
      one: 'Na $count serveru',
    );
    return '$_temp0';
  }

  @override
  String mergedCopiesNotChanged(String servers) {
    return 'Nezměněno na: $servers';
  }

  @override
  String get recentlyAddedAndReleased => 'Nedávno přidané a vydané';

  @override
  String get hideWatchedInRecentRows => 'Skrýt zhlédnuté';

  @override
  String get hideWatchedInRecentRowsDescription =>
      'Skryje zhlédnutý obsah z řádků Nedávno přidané a Nedávno vydané na domovské obrazovce.';

  @override
  String get mergeRecentRowsByType => 'Sloučit nedávné řady podle typu';

  @override
  String get mergeRecentRowsByTypeDescription =>
      'Sloučí samostatné knihovny stejného typu pro řady Nedávno přidané a Nedávno vydané na obrazovce Domů.';

  @override
  String get libraryView => 'Zobrazení knihovny';

  @override
  String get libraryStyle => 'Styl knihovny videí';

  @override
  String get libraryStyleDescription =>
      'Klasický styl nabízí původní záhlaví s ikonovými tlačítky. Moderní styl umístí vyhledávání a popsaná tlačítka pro řazení, seskupování a filtrování do jedné lišty. Ukotvený styl přesune ovládací prvky a písmena do postranního panelu.';

  @override
  String get libraryStyleDescriptionPhone =>
      'Klasický styl nabízí původní záhlaví s ikonovými tlačítky. Moderní styl přidává pod vyhledávání popsané štítky pro řazení, seskupování a filtrování. Ukotvený styl ponechává ovládací prvky v liště ve spodní části obrazovky.';

  @override
  String get libraryStyleClassic => 'Klasický';

  @override
  String get libraryStyleModern => 'Moderní';

  @override
  String get libraryStyleDocked => 'Ukotvená';

  @override
  String get bookLibraryStyle => 'Styl knihovny pro knihy';

  @override
  String get bookLibraryStyleDescription =>
      'Klasické nabízí původní police pod doporučeným titulem. Čítárna na velkých kartách zobrazuje to, co právě čtete. Knihkupectví umožňuje procházet celou knihovnu v mřížce.';

  @override
  String get bookLibraryStyleClassic => 'Klasický';

  @override
  String get bookLibraryStyleReadingRoom => 'Čítárna';

  @override
  String get bookLibraryStyleBookstore => 'Knihkupectví';

  @override
  String get musicLibraryStyle => 'Styl hudební knihovny';

  @override
  String get musicLibraryStyleDescription =>
      'Klasické nabízí původní řady pod kartou Rychlý návrat. Rychlý přístup začíná mřížkou vašich nedávných alb a playlistů. Pohlcující staví do popředí album, které právě posloucháte.';

  @override
  String get musicLibraryStyleClassic => 'Klasický';

  @override
  String get musicLibraryStyleQuickAccess => 'Rychlý přístup';

  @override
  String get musicLibraryStyleImmersive => 'Pohlcující';

  @override
  String get jumpBackIn => 'Pokračovat v poslechu';

  @override
  String get yourPlaylists => 'Vaše playlisty';

  @override
  String get fromThisAlbum => 'Z tohoto alba';

  @override
  String get searchMusic => 'Hledat hudbu';

  @override
  String bookSeriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sérií',
      many: '$count série',
      few: '$count série',
      one: '$count série',
    );
    return '$_temp0';
  }

  @override
  String bookInProgressCount(int count) {
    return 'V průběhu: $count';
  }

  @override
  String bookBrowseAllTitles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Procházet všech $count titulů',
      many: 'Procházet $count titulu',
      few: 'Procházet všechny $count tituly',
      one: 'Procházet $count titul',
    );
    return '$_temp0';
  }

  @override
  String get searchBooks => 'Hledat knihy';

  @override
  String get libraryShowLabel => 'Zobrazit';

  @override
  String get libraryAToZ => 'A–Z';

  @override
  String get libraryJumpToLetter => 'Přejít na písmeno';

  @override
  String get groupItemsIntoCollections => 'Seskupovat položky do kolekcí';

  @override
  String get hideCollectionAssociatedItems =>
      'Skrýt při procházení knihoven položky patřící do kolekcí';

  @override
  String get groupItemsIntoCollectionsDialogTitle =>
      'Upozornění k seskupování knihovny';

  @override
  String get groupItemsIntoCollectionsDialogMessage =>
      'Chcete-li toto nastavení použít, ujistěte se, že máte v nastavení zobrazení dané knihovny na serveru Jellyfin nebo Emby zapnuté možnosti „Seskupovat filmy do kolekcí“ a/nebo „Seskupovat seriály do kolekcí“.';

  @override
  String get libraryVisibility => 'Viditelnost knihovny';

  @override
  String get libraryVisibilityDescription =>
      'Přepnout viditelnost domovské stránky podle knihovny. Restartujte Moonfin, aby se změny projevily.';

  @override
  String get showInNavigation => 'Zobrazit v navigaci';

  @override
  String get showInLatestMedia => 'Zobrazit v nejnovějších médiích';

  @override
  String get libraryOrder => 'Pořadí knihoven';

  @override
  String get libraryOrderSubtitle => 'Vyberte pořadí svých knihoven';

  @override
  String get libraryOrderDescription =>
      'Vaše knihovny se v tomto pořadí zobrazují v sekci Moje média, v řádcích naposledy přidaných položek a v navigační liště. Pořadí se ukládá k vašemu účtu na serveru, takže ho použijí i ostatní aplikace, do kterých se přihlásíte.';

  @override
  String get libraryOrderTvHint =>
      'Stisknutím vlevo nebo vpravo přesunete zvýrazněnou knihovnu.';

  @override
  String get libraryOrderSaveFailed => 'Pořadí knihoven se nepodařilo uložit';

  @override
  String get sourceLibraries => 'Zdrojové knihovny';

  @override
  String get sourceCollections => 'Zdrojové sbírky';

  @override
  String get excludedGenres => 'Vyloučené žánry';

  @override
  String get selectAll => 'Vyberte Vše';

  @override
  String itemsSelected(int count) {
    return 'Vybráno $count';
  }

  @override
  String get mediaBar => 'Mediální lišta';

  @override
  String get mediaSources => 'Mediální zdroje';

  @override
  String get behavior => 'Chování';

  @override
  String get seconds => 'sekundy';

  @override
  String get mediaBarMode => 'Styl Media Bar';

  @override
  String get mediaBarModeDescription =>
      'Vyberte si mezi různými styly mediálního panelu nebo mediální panel vypněte';

  @override
  String get peekHomeRows => 'Náhled řádků obrazovky Domů';

  @override
  String get peekHomeRowsDescription =>
      'Zobrazit horní polovinu prvního řádku podél spodního okraje lišty médií';

  @override
  String get mediaBarModeMoonfin => 'Moonfin';

  @override
  String get mediaBarModeMakd => 'MakD';

  @override
  String get mediaBarModeOff => 'Vypnuto';

  @override
  String get mediaBarModeBookshelf => 'Knižní police';

  @override
  String get mediaBarModeGallery => 'Galerie';

  @override
  String get mediaBarModeBanner => 'Prapor';

  @override
  String get mediaBarModeAya => 'Aya';

  @override
  String get enableMediaBar => 'Povolit panel médií';

  @override
  String get showFeaturedContentSlideshow =>
      'Zobrazit prezentaci doporučeného obsahu na domovské stránce';

  @override
  String get contentType => 'Typ obsahu';

  @override
  String get mediaBarSourceType => 'Zdroj';

  @override
  String get mediaBarSourceRandom => 'Náhodný výběr';

  @override
  String get mediaBarSortOrder => 'Řazení';

  @override
  String get mediaBarSortOrderDescription =>
      'Pořadí zobrazení vybraných snímků panelu médií';

  @override
  String get mediaBarSortDefault => 'Výchozí pořadí zdroje';

  @override
  String get mediaBarSortRandom => 'Náhodný výběr';

  @override
  String get mediaBarSortDateAddedNewest => 'Datum přidání (od nejnovějších)';

  @override
  String get mediaBarSortDateAddedOldest => 'Datum přidání (od nejstarších)';

  @override
  String get mediaBarSortReleaseDateNewest => 'Datum vydání (od nejnovějších)';

  @override
  String get mediaBarSortReleaseDateOldest => 'Datum vydání (od nejstarších)';

  @override
  String get mediaBarNewReleaseBanner => 'Banner novinek';

  @override
  String get mediaBarNewReleaseDaysDescription =>
      'Jak dlouho po odvysílání dílu se ještě počítá jako nový.';

  @override
  String get mediaBarNewSeries => 'Nový seriál';

  @override
  String get mediaBarNewSeason => 'Nová řada';

  @override
  String get mediaBarNewEpisode => 'Nový díl';

  @override
  String get mediaBarNewEpisodes => 'Nové díly';

  @override
  String get mediaBarNewMovie => 'Nový film';

  @override
  String get mediaBarNewReleasesSection => 'Novinky';

  @override
  String get mediaBarSourceNewReleasesAll => 'Novinky';

  @override
  String get mediaBarNewReleaseBannerAllDescription =>
      'Označovat nové seriály, řady, díly a filmy.';

  @override
  String get mediaBarNewReleaseKinds => 'Štítky';

  @override
  String get mediaBarNewEpisodeDays => 'Období pro nový díl';

  @override
  String get mediaBarNewMovieDays => 'Období pro nový film';

  @override
  String get mediaBarNewMovieDaysDescription =>
      'Jak dlouho zůstane film po vydání označen jako nový. Filmy z kin se na servery často dostanou až později, proto zde nastavte delší dobu než u dílů.';

  @override
  String get mediaBarNewMovieDetail => 'Zobrazit slogan';

  @override
  String get mediaBarNewMovieDetailDescription =>
      'Pod štítkem Nový film zobrazí slogan filmu. Pokud žádný nemá, zobrazí se jen samotný štítek.';

  @override
  String get mediaBarFollowedFirst => 'Sledované seriály jako první';

  @override
  String get mediaBarFollowedFirstDescription =>
      'Seriály, které jste začali sledovat nebo označili jako oblíbené, se zobrazí jako první.';

  @override
  String get moviesAndTvShows => 'Filmy a televizní pořady';

  @override
  String get moviesOnly => 'Pouze filmy';

  @override
  String get tvShowsOnly => 'Pouze televizní pořady';

  @override
  String get itemCount => 'Počet položek';

  @override
  String get noneSelected => 'Nebyl vybrán žádný';

  @override
  String get noneExcluded => 'Žádná vyloučena';

  @override
  String get autoAdvance => 'Automatický přechod';

  @override
  String get autoAdvanceSlides => 'Automaticky přejít na další snímek';

  @override
  String get autoAdvanceInterval => 'Interval automatického posunu';

  @override
  String get trailerPreview => 'Náhled traileru';

  @override
  String get autoPlayTrailers =>
      'Automatické přehrávání upoutávek na liště médií po 3 sekundách';

  @override
  String get trailerAudio => 'Zvuk upoutávek';

  @override
  String get enableTrailerAudio => 'Zapnout zvuk upoutávek v mediální liště';

  @override
  String get trailerVolume => 'Hlasitost upoutávek';

  @override
  String get trailerVolumeDescription =>
      'Hlasitost přehrávání upoutávek v mediální liště';

  @override
  String get trailerCaptions => 'Titulky upoutávek';

  @override
  String get trailerCaptionsDescription =>
      'Zobrazit titulky u upoutávek na YouTube';

  @override
  String get episodePreview => 'Náhled epizody';

  @override
  String get mediaPreview => 'Náhled médií';

  @override
  String get episodePreviewDescription =>
      'Zahrajte si 30sekundový vložený náhled na kartách zaměřených, položených nebo dlouze stisknutých';

  @override
  String get mediaPreviewDescription =>
      'Zahrajte si 30sekundový vložený náhled na zaostřených, položených nebo dlouze stisknutých kartách';

  @override
  String get previewAudio => 'Náhled zvuku';

  @override
  String get enablePreviewAudio => 'Povolit zvuk pro ukázky upoutávek a epizod';

  @override
  String get previewVolume => 'Hlasitost náhledů';

  @override
  String get previewVolumeDescription =>
      'Jak hlasitě se přehrávají náhledy médií na kartách';

  @override
  String get latestMedia => 'Nejnovější média';

  @override
  String get recentlyReleased => 'Nedávno vydáno';

  @override
  String get recentlyReleasedSeriesType => 'Řazení nedávno vydaných seriálů';

  @override
  String get recentlyReleasedSeriesTypeDescription =>
      'Seřadit řádky Nedávno vydané seriály podle data vysílání seriálu, nejnovější řady nebo nejnovějšího dílu';

  @override
  String get myMedia => 'Moje média';

  @override
  String get myMediaSmall => 'Moje média (malé)';

  @override
  String get continueWatching => 'Pokračovat ve sledování';

  @override
  String get resumeAudio => 'Obnovit zvuk';

  @override
  String get resumeBooks => 'Obnovit knihy';

  @override
  String get activeRecordings => 'Aktivní nahrávky';

  @override
  String get playlists => 'Playlisty';

  @override
  String get liveTV => 'Živá televize';

  @override
  String get favoriteChannels => 'Oblíbené kanály';

  @override
  String get resetToDefaults => 'Obnovit výchozí nastavení';

  @override
  String get homeRowPosterSize => 'Velikost plakátu domácí řady';

  @override
  String get configureImageTypeForEachRow =>
      'Nakonfigurujte typ obrázku pro každý povolený domovský řádek';

  @override
  String get mergeContinueWatchingAndNextUp =>
      'Sloučit Pokračovat ve sledování a Další';

  @override
  String get combineBothRows => 'Spojte oba řádky do jedné domovské sekce';

  @override
  String get continueWatchingDefaultAction => 'Výchozí akce';

  @override
  String get continueWatchingDefaultActionDescription =>
      'Určuje, co se stane po výběru položky v sekci Pokračovat ve sledování nebo Další na řadě';

  @override
  String get goToDetailsScreen => 'Přejít na podrobnosti';

  @override
  String get playImmediately => 'Přehrát ihned';

  @override
  String get nextUpMaxDays => 'Maximální počet dní v sekci Další na řadě';

  @override
  String get nextUpMaxDaysDescription =>
      'Jak dlouho zůstane seriál v sekci Další na řadě od posledního zhlédnutí';

  @override
  String daysValue(int days) {
    return '$days dní';
  }

  @override
  String get fullScreenRows => 'Rozšířené domovské řádky';

  @override
  String get fullScreenRowsDescription =>
      'Omezit domovské řádky na 1 řádek na obrazovku';

  @override
  String get homeRowsPadding => 'Odsazení řádků';

  @override
  String get homeRowsPaddingDescription =>
      'Upravte rozestupy mezi řadami na obrazovce Domů';

  @override
  String get homeRowsPaddingClassic => 'Odsazení klasických řádků';

  @override
  String get homeRowsPaddingModern => 'Odsazení moderních řádků';

  @override
  String get homeRowsGenresAndStudios => 'Žánry a studia';

  @override
  String get homeRowsExternalLists => 'Externí seznamy';

  @override
  String get homeRowsStreamingServices => 'Streamovací služby';

  @override
  String get perRowSettings => 'Nastavení po řádcích';

  @override
  String get autoLogin => 'Automatické přihlášení';

  @override
  String get lastUser => 'Poslední uživatel';

  @override
  String get currentUser => 'Aktuální uživatel';

  @override
  String get alwaysAuthenticate => 'Vždy ověřit';

  @override
  String get requirePasswordWithToken => 'Vyžadovat heslo i s uloženým tokenem';

  @override
  String get confirmExit => 'Potvrďte Konec';

  @override
  String get showConfirmationBeforeExiting => 'Před ukončením ukažte potvrzení';

  @override
  String get blockContentWithRatings =>
      'Blokovat obsah s následujícím hodnocením:';

  @override
  String get noContentRatingsFound =>
      'Na tomto serveru zatím nebyla nalezena žádná hodnocení obsahu.';

  @override
  String get couldNotLoadServerRatings =>
      'Hodnocení serveru se nepodařilo načíst. Zobrazují se pouze uložená hodnocení.';

  @override
  String get couldNotRefreshRatings =>
      'Nelze obnovit hodnocení ze serveru. Zobrazují se uložená hodnocení.';

  @override
  String get enablePinCode => 'Povolit PIN kód';

  @override
  String get pinSynced => 'PIN synchronizován';

  @override
  String get pinResetFailed =>
      'PIN na serveru se nepodařilo vymazat. Pokud je stále nastavený, požádejte správce serveru o jeho odstranění.';

  @override
  String get requirePinToAccess => 'Vyžadovat PIN pro přístup k vašemu účtu';

  @override
  String get changePin => 'Změňte PIN';

  @override
  String get setNewPinCode => 'Nastavte nový PIN kód';

  @override
  String get removePin => 'Odstraňte PIN';

  @override
  String get removePinProtection => 'Odstraňte ochranu PIN kódem';

  @override
  String get screensaver => 'Spořič obrazovky';

  @override
  String get inAppScreensaver => 'Spořič obrazovky v aplikaci';

  @override
  String get enableBuiltInScreensaver => 'Povolit vestavěný spořič obrazovky';

  @override
  String get mode => 'Režim';

  @override
  String get libraryArt => 'Umění knihovny';

  @override
  String get logo => 'Logo';

  @override
  String get clock => 'Hodiny';

  @override
  String get timeout => 'Časový limit';

  @override
  String minutesShort(int minutes) {
    return '$minutes min';
  }

  @override
  String get dimmingLevel => 'Úroveň stmívání';

  @override
  String get screensaverDuringAudio => 'Zobrazovat při hudbě a audioknihách';

  @override
  String get screensaverDuringAudioDescription =>
      'Umožní spuštění spořiče obrazovky během přehrávání zvuku, aby obal nezůstával na obrazovce celé hodiny.';

  @override
  String get sleepAfterIdle => 'Povolit uspání TV po';

  @override
  String get sleepAfterIdleDescriptionAndroid =>
      'Zavře Moonfin po této době bez stisknutí tlačítka a přenechá řízení spořiči obrazovky a časovači vypnutí TV. Pozastavené přehrávání se nejprve zastaví, aby zůstala uložená pozice pro pokračování.';

  @override
  String get sleepAfterIdleDescriptionAppleTv =>
      'Po této době bez stisknutí tlačítka se obrazovka předá spořiči obrazovky a nastavení uspání zařízení Apple TV. Moonfin zůstane otevřený, takže navážete přesně tam, kde jste skončili.';

  @override
  String get maxAgeRating => 'Maximální věkové hodnocení';

  @override
  String get any => 'Žádný';

  @override
  String agePlusValue(int age) {
    return '$age+';
  }

  @override
  String get requireAgeRating => 'Vyžadovat věkové hodnocení';

  @override
  String get onlyShowRatedContent => 'Zobrazit pouze hodnocený obsah';

  @override
  String get displayClockDuringScreensaver =>
      'Zobrazení hodin během spořiče obrazovky';

  @override
  String get clockModeStatic => 'Statické';

  @override
  String get clockModeBouncing => 'Poskakující';

  @override
  String get screensaverGeneralSettings => 'Obecná nastavení';

  @override
  String get screensaverVisualComponents => 'Vizuální prvky';

  @override
  String get screensaverLibraryContent => 'Obsah knihovny';

  @override
  String get screensaverBackdrop => 'Pozadí';

  @override
  String get screensaverBackdropBlack => 'Černý';

  @override
  String get screensaverBackdropMoonfin => 'Moonfin';

  @override
  String get screensaverBackdropCalm => 'Klidné';

  @override
  String get screensaverBackdropNeonPulse => 'Neonový puls';

  @override
  String get screensaverBackdropAurora => 'Aurora';

  @override
  String get screensaverAdditionalComponent => 'Doplňková komponenta';

  @override
  String get screensaverComponentMoonfinLogo => 'Logo Moonfin';

  @override
  String get screensaverComponentRunner => 'Běžec';

  @override
  String get screensaverComponentMovement => 'Pohyb prvků';

  @override
  String get screensaverComponentPosition => 'Pozice prvků';

  @override
  String get screensaverComponentSize => 'Velikost prvků';

  @override
  String get screensaverSourceLibrariesDefault => 'Vše (výchozí)';

  @override
  String get rottenTomatoesCritics => 'Rotten Tomatoes (Kritici)';

  @override
  String get rottenTomatoesAudience => 'Rotten Tomatoes (publikum)';

  @override
  String get imdb => 'IMDb';

  @override
  String get tmdb => 'TMDB';

  @override
  String get metacritic => 'Metakritický';

  @override
  String get metacriticUser => 'Metacritic (uživatel)';

  @override
  String get trakt => 'Trakt';

  @override
  String get letterboxd => 'Letterboxd';

  @override
  String get myAnimeList => 'MyAnimeList';

  @override
  String get aniList => 'AniList';

  @override
  String get communityRating => 'Hodnocení komunity';

  @override
  String get ratings => 'Hodnocení';

  @override
  String get additionalRatings => 'Další hodnocení';

  @override
  String get mdblistWatchingNow => 'Sleduje se na MDBList';

  @override
  String watchingNowWatchersCount(int count) {
    return '$count sleduje';
  }

  @override
  String watchingNowLiveSummary(String users, String movies, String shows) {
    return '$users právě sleduje · $movies filmů · $shows seriálů';
  }

  @override
  String watchingNowLiveSummaryToday(
    String users,
    String movies,
    String shows,
  ) {
    return '$users dnes sledovalo · $movies filmů · $shows seriálů';
  }

  @override
  String get showMdbListAndTmdbRatings => 'Zobrazit hodnocení MDBList a TMDB';

  @override
  String get ratingLabels => 'Hodnotící štítky';

  @override
  String get showLabelsNextToIcons => 'Zobrazit štítky vedle ikon hodnocení';

  @override
  String get ratingBadges => 'Hodnotící odznaky';

  @override
  String get showDecorativeBadges =>
      'Zobrazit dekorativní odznaky za hodnocením';

  @override
  String get episodeRatings => 'Hodnocení epizod';

  @override
  String get showRatingsOnEpisodes => 'Zobrazit hodnocení jednotlivých epizod';

  @override
  String get ratingSources => 'Zdroje hodnocení';

  @override
  String get ratingSourcesDescription =>
      'Povolte a změňte pořadí zdrojů hodnocení zobrazovaných v aplikaci';

  @override
  String get pluginDetected => 'Plugin detekován';

  @override
  String get pluginNotDetected => 'Plugin nebyl detekován';

  @override
  String get pluginNotDetectedDescription =>
      'Serverový plugin není aktuálně detekován. Místní nastavení stále používají své uložené hodnoty nebo vestavěné výchozí hodnoty.';

  @override
  String get moonbaseAddress => 'Adresa Moonbase';

  @override
  String get pluginConnected => 'Připojeno';

  @override
  String pluginConnectedVersion(String version) {
    return 'Připojeno, verze $version';
  }

  @override
  String get pluginSyncOn => 'Synchronizace zapnuta';

  @override
  String get pluginSyncOff => 'Synchronizace vypnuta';

  @override
  String get syncProfileDescription =>
      'Toto zařízení se bude synchronizovat s vybraným profilem, dokud nevyberete jiný.';

  @override
  String get profileAppliesEverywhere => 'Platí všude';

  @override
  String get profileOverridesGlobal => 'Přepisuje globální nastavení';

  @override
  String get profileThisDevice => 'Toto zařízení';

  @override
  String get profileLoad => 'Načíst';

  @override
  String get profileLoadSubtitle => 'Ze serveru do tohoto zařízení';

  @override
  String get profileSaveSubtitle => 'Z tohoto zařízení na server';

  @override
  String resetNamedProfile(String profile) {
    return 'Resetovat profil $profile';
  }

  @override
  String get recentRequests => 'Nedávné požadavky';

  @override
  String get recentlyAdded => 'Nedávno přidané';

  @override
  String get trending => 'Trendy';

  @override
  String get popularMovies => 'Populární filmy';

  @override
  String get movieGenres => 'Filmové žánry';

  @override
  String get upcomingMovies => 'Připravované filmy';

  @override
  String get studios => 'Studia';

  @override
  String get popularSeries => 'Populární seriál';

  @override
  String get seriesGenres => 'Žánry seriálu';

  @override
  String get upcomingSeries => 'Nadcházející série';

  @override
  String get networks => 'sítě';

  @override
  String get tags => 'Tagy';

  @override
  String get genresAndTags => 'Žánry a štítky';

  @override
  String get seerrDiscoveryRows => 'Objevovací řádky Seerr';

  @override
  String get seerrDiscoverSliders => 'Posuvníky Objevovat v Seerr';

  @override
  String get yourWatchlist => 'Váš seznam ke zhlédnutí';

  @override
  String get resetRowsToDefaults => 'Resetovat řádky na výchozí hodnoty';

  @override
  String get enableSeerr => 'Povolit Seerr';

  @override
  String get showSeerrInNavigation =>
      'Zobrazit Seerr v navigaci (vyžaduje plugin serveru)';

  @override
  String get seerrUnavailable =>
      'Nedostupné, protože je zakázána podpora serverového pluginu Seerr.';

  @override
  String get nsfwFilter => 'Filtr NSFW';

  @override
  String get hideAdultContent => 'Skrýt ve výsledcích obsah pouze pro dospělé';

  @override
  String get showMissingCollectionItems => 'Zobrazit chybějící položky kolekcí';

  @override
  String get showMissingCollectionItemsDesc =>
      'Zahrnout chybějící položky na stránkách kolekcí';

  @override
  String get showSeerrAvailabilityBadges =>
      'Zobrazit odznaky dostupnosti Seerr';

  @override
  String get showSeerrAvailabilityBadgesDescription =>
      'Zobrazit stav Seerr na plakátech a řadách v celé aplikaci';

  @override
  String get seerrBadgeStyle => 'Styl odznaku';

  @override
  String get seerrBadgeStyleDescription =>
      'Odznak umístí tečku Seerr do rohu. Banner zobrazí stav v horní části plakátu.';

  @override
  String get seerrBadgeStyleBadge => 'Odznak';

  @override
  String get seerrNotificationsSection => 'Oznámení';

  @override
  String get seerrNotifyNewRequestsTitle => 'Oznámení o nových žádostech';

  @override
  String get seerrNotifyNewRequestsSubtitle =>
      'Upozornit mě, když někdo odešle žádost';

  @override
  String get seerrNotifyLibraryAddedTitle => 'Aktualizace žádostí';

  @override
  String get seerrNotifyLibraryAddedSubtitle =>
      'Schváleno, zamítnuto a přidáno do vaší knihovny';

  @override
  String get seerrNotifyIssuesTitle => 'Aktualizace problémů';

  @override
  String get seerrNotifyIssuesSubtitle => 'Nové problémy, odpovědi a řešení';

  @override
  String get seerrNotifyNewMediaTitle => 'Přidán nový obsah';

  @override
  String get seerrNotifyNewMediaSubtitle =>
      'Cokoli nového přidaného do knihovny serveru';

  @override
  String get seerrTestNotification => 'Odeslat testovací oznámení';

  @override
  String get seerrTestNotificationDesc =>
      'Ověřit doručování push oznámení v aplikaci i na pozadí';

  @override
  String seerrTestNotificationSentBody(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString zařízení',
      many: '$countString zařízení',
      few: '$countString zařízení',
      one: '$countString zařízení',
    );
    return 'Odesláno na $_temp0.';
  }

  @override
  String get seerrTestNotificationPushDisabled =>
      'Oznámení v aplikaci bylo odesláno. Push oznámení na serveru nejsou povolena.';

  @override
  String get seerrTestNotificationFailed =>
      'Testovací oznámení se nepodařilo odeslat';

  @override
  String get seerrPushServerStatus => 'Push ze serveru';

  @override
  String get seerrPushDeviceStatus => 'Push na zařízení';

  @override
  String get seerrPushDeviceRegistered => 'Zaregistrováno';

  @override
  String get seerrPushDeviceNotRegistered => 'Nezaregistrováno';

  @override
  String get notificationsTitle => 'Oznámení';

  @override
  String get notificationsSettingsSubtitle =>
      'Upozornění ze serveru, doba klidu a historie';

  @override
  String get notificationsSeerrLink =>
      'Vyberte, která upozornění na požadavky, problémy a knihovnu budete dostávat';

  @override
  String get notificationsLibrarySection => 'Knihovna';

  @override
  String get notificationsNewEpisodes => 'Nové díly';

  @override
  String get notificationsNewEpisodesDescription =>
      'U filmů se oznámení odesílají vždy. Sledované seriály jsou ty, které jste si přidali do oblíbených nebo začali sledovat.';

  @override
  String get notificationsNewEpisodesAll => 'Všechny seriály';

  @override
  String get notificationsNewEpisodesWatching => 'Pouze sledované seriály';

  @override
  String get notificationsRecordings => 'Nahrávky';

  @override
  String get notificationsRecordingsSubtitle =>
      'Když se naplánované nahrávání dokončí nebo selže';

  @override
  String get notificationsOtherSection => 'Ostatní';

  @override
  String get quietHours => 'Doba klidu';

  @override
  String get quietHoursSubtitle =>
      'Pozdrží oznámení v telefonu a po jejím skončení odešle jeden souhrn';

  @override
  String get quietHoursStart => 'Začátek';

  @override
  String get quietHoursEnd => 'Konec';

  @override
  String get notificationHistory => 'Historie oznámení';

  @override
  String notificationHistoryUnread(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString nepřečtených',
      many: '$countString nepřečteného',
      few: '$countString nepřečtená',
      one: '$countString nepřečtené',
      zero: 'Žádné nepřečtené',
    );
    return '$_temp0';
  }

  @override
  String get notificationHistoryEmpty => 'Zatím žádná oznámení';

  @override
  String testNotificationSent(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString zařízení',
      many: '$countString zařízení',
      few: '$countString zařízení',
      one: '$countString zařízení',
    );
    return 'Odesláno na $_temp0.';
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
      other: '$countString zařízení již není zaregistrováno a bylo odebráno.',
      many: '$countString zařízení již není zaregistrováno a bylo odebráno.',
      few: '$countString zařízení již nejsou zaregistrována a byla odebrána.',
      one: '$countString zařízení již není zaregistrováno a bylo odebráno.',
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
      other: '$countString zařízení nebylo dostupných.',
      many: '$countString zařízení nebylo dostupného.',
      few: '$countString zařízení nebyla dostupná.',
      one: '$countString zařízení nebylo dostupné.',
    );
    return '$_temp0';
  }

  @override
  String get testNotificationNoDevices =>
      'Oznámení v aplikaci bylo odesláno. Pro push oznámení nejsou zaregistrována žádná zařízení.';

  @override
  String get notificationChannelGeneral => 'Obecné';

  @override
  String get notificationChannelRequests => 'Nové požadavky';

  @override
  String get notificationChannelRequestUpdates => 'Aktualizace požadavků';

  @override
  String get notificationChannelIssues => 'Problémy';

  @override
  String get notificationChannelNewMedia => 'Nová média';

  @override
  String get notificationChannelReminders => 'Připomínky';

  @override
  String get notificationChannelMessages => 'Zprávy ze serveru';

  @override
  String get notificationChannelWatchParty => 'Společné sledování';

  @override
  String get notificationChannelRecordings => 'Nahrávky';

  @override
  String loggedInAs(String username) {
    return 'Přihlášen jako: $username';
  }

  @override
  String get discoverRows => 'Stránka objevování Seerr';

  @override
  String get discoverRowsDescriptionPlugin =>
      'Povolte řádky, které chcete vidět na hlavní stránce Seerr. Přetažením změníte pořadí. Vlastní pořadí se synchronizuje s pluginem Moonbase.';

  @override
  String get discoverRowsDescription =>
      'Povolte řádky, které chcete vidět na hlavní stránce Seerr. Přetažením změníte pořadí. Vlastní pořadí se synchronizuje s pluginem Moonbase.';

  @override
  String get enabled => 'Zapnuto';

  @override
  String get hidden => 'Skrytý';

  @override
  String get aboutTitle => 'O';

  @override
  String versionValue(String version) {
    return 'Verze $version';
  }

  @override
  String get openSourceLicenses => 'Open Source licence';

  @override
  String get sourceCode => 'Zdrojový kód';

  @override
  String get sourceCodeUrl => 'https://github.com/Moonfin-Client/Moonfin-Core';

  @override
  String get checkForUpdatesNow => 'Zkontrolujte aktualizace';

  @override
  String get checksLatestDesktopRelease =>
      'Kontroluje nejnovější desktopovou verzi pro tuto platformu';

  @override
  String get youAreUpToDate => 'Jste aktuální.';

  @override
  String get couldNotCheckForUpdates =>
      'Momentálně nelze zkontrolovat aktualizace.';

  @override
  String get noCompatibleUpdate =>
      'Pro tuto platformu nebyl nalezen žádný kompatibilní aktualizační balíček.';

  @override
  String get updateChecksNotSupported =>
      'Na této platformě nejsou podporovány kontroly aktualizací.';

  @override
  String get updateNotificationsDisabled =>
      'Upozornění na aktualizace jsou zakázána.';

  @override
  String get pleaseWaitBeforeChecking =>
      'Před další kontrolou prosím počkejte.';

  @override
  String get latestUpdateAlreadyShown =>
      'Nejnovější aktualizace již byla zobrazena.';

  @override
  String get updateAvailable => 'Aktualizace k dispozici.';

  @override
  String updateAvailableVersion(String version) {
    return 'Dostupná aktualizace: v$version';
  }

  @override
  String get updateNotifications => 'Aktualizovat oznámení';

  @override
  String get showWhenUpdatesAvailable =>
      'Zobrazit, kdy jsou dostupné aktualizace';

  @override
  String updateAvailableTitle(String version) {
    return 'v$version K dispozici';
  }

  @override
  String get readReleaseNotes => 'Přečtěte si poznámky k vydání';

  @override
  String get downloadingUpdate => 'Stahování aktualizace...';

  @override
  String get updateDownloadFailed =>
      'Stažení aktualizace se nezdařilo. Zkuste to prosím znovu.';

  @override
  String get openReleasesPage => 'Otevřete stránku vydání';

  @override
  String get navigation => 'Navigace';

  @override
  String get watchedIndicatorsBackdrops => 'Sledované ukazatele, kulisy';

  @override
  String get focusColorWatchedIndicatorsBackdrops =>
      'Barva ostření, sledované indikátory, pozadí';

  @override
  String get navbarStyleToolbarAppearance =>
      'Styl navigační lišty, tlačítka na nástrojové liště, vzhled';

  @override
  String get featuredContentAppearance => 'Doporučený obsah, vzhled';

  @override
  String gbValue(String value) {
    return '$value GB';
  }

  @override
  String mbValue(int value) {
    return '$value MB';
  }

  @override
  String get imageCacheLimit => 'Limit mezipaměti obrázků';

  @override
  String get clearImageCache => 'Vymazat mezipaměť obrázků';

  @override
  String get imageCacheCleared => 'Mezipaměť obrázků byla vymazána';

  @override
  String get clear => 'Vymazat';

  @override
  String get browse => 'Prohlížet';

  @override
  String get noResults => 'Žádné výsledky';

  @override
  String get seerrAvailableStatus => 'K dispozici';

  @override
  String get seerrRequestedStatus => 'Vyžádáno';

  @override
  String get seerrDownloading => 'Stahování';

  @override
  String seerrDownloadingSize(String done, String total) {
    return 'Stahování · $done / $total';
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
    return 'Stahování · $percent %';
  }

  @override
  String get seerrImportingStatus => 'Importuje se';

  @override
  String get seerrWaitingForImport => 'Staženo, čeká na import';

  @override
  String get seerrDownloadStalled => 'Bez postupu';

  @override
  String get seerrDownloadFailed => 'Stahování selhalo';

  @override
  String get seerrImportBlocked => 'Import zablokován';

  @override
  String get seerrNotFoundYet => 'Zatím nenalezeno';

  @override
  String get seerrSearchingIndexers => 'Prohledávání indexerů';

  @override
  String seerrNotFoundYetSearched(String when) {
    return 'Zatím nenalezeno · hledáno $when';
  }

  @override
  String get seerrNotAvailableYet => 'Zatím není k dispozici';

  @override
  String seerrAvailableOn(String date) {
    return 'K dispozici $date';
  }

  @override
  String seerrNextEpisodeOn(String date) {
    return 'Další díl $date';
  }

  @override
  String get seerrGetDifferentRelease => 'Získat jiné vydání';

  @override
  String seerrGetDifferentReleaseConfirm(String service, String release) {
    return '$service odebere $release ze stahovacího klienta, zablokuje toto vydání, aby se znovu nestáhlo, a vyhledá jiné.';
  }

  @override
  String seerrGetDifferentReleaseDone(String service) {
    return 'Odebráno. $service hledá jiné vydání.';
  }

  @override
  String get seerrGetDifferentReleaseFailed =>
      'Stahování se nepodařilo odebrat';

  @override
  String itemsCount(int count) {
    return '$count Položky';
  }

  @override
  String get seerrSettings => 'Nastavení Seerr';

  @override
  String get requestMore => 'Vyžádejte si více';

  @override
  String get requestMore4k => 'Požádat o další ve 4K';

  @override
  String get request => 'Žádost';

  @override
  String get request4k => 'Požádat o 4K';

  @override
  String get requested4k => 'Požádáno o 4K';

  @override
  String get cancelRequest => 'Zrušit požadavek';

  @override
  String get cancelRequest4k => 'Zrušit požadavek na 4K';

  @override
  String get playInMoonfin => 'Hrajte v Moonfin';

  @override
  String get requestedByLabel => 'Žadatel';

  @override
  String requestedByName(String name) {
    return 'Požadováno $name';
  }

  @override
  String get manageRequests => 'Spravovat požadavky';

  @override
  String get watchlist => 'Seznam ke zhlédnutí';

  @override
  String get onWatchlist => 'V seznamu ke zhlédnutí';

  @override
  String get approve => 'Schvalovat';

  @override
  String get declineAction => 'Pokles';

  @override
  String get similar => 'Podobný';

  @override
  String get recommendations => 'Doporučení';

  @override
  String cancelRequestForTitle(String title) {
    return 'Zrušit požadavek na \"$title\"?';
  }

  @override
  String cancelCountRequestsForTitle(int count, String title) {
    return 'Zrušit $count požadavky na \"$title\"?';
  }

  @override
  String get keep => 'Nechat';

  @override
  String get removeRequest => 'Odebrat požadavek';

  @override
  String removeFailedRequestForTitle(String title) {
    return 'Váš neúspěšný požadavek na „$title“ bude smazán. Později o něj můžete požádat znovu.';
  }

  @override
  String get removeFailedRequestRefused =>
      'Požadavek nebyl odstraněn. Byl spuštěn znovu, nebo už část dorazila.';

  @override
  String removeOthersFailedRequestForTitle(String title, String name) {
    return 'Neúspěšný požadavek na „$title“ od uživatele $name bude smazán. Později o něj může požádat znovu.';
  }

  @override
  String get removeFailedRequestError =>
      'Požadavek se nepodařilo odstranit. Zkuste to znovu.';

  @override
  String get itemNotFoundInLibrary =>
      'Položka nebyla nalezena ve vaší knihovně Moonfin';

  @override
  String get errorSearchingLibrary => 'Chyba při hledání knihovny';

  @override
  String budgetAmount(String amount) {
    return 'Rozpočet: \$$amount';
  }

  @override
  String revenueAmount(String amount) {
    return 'Příjmy: \$$amount';
  }

  @override
  String seasonsCount(int count, String label) {
    return '$count $label';
  }

  @override
  String requestSeriesOrMovie(String type) {
    return 'Žádost $type';
  }

  @override
  String requestSeriesOrMovie4k(String type) {
    return 'Požádat o $type ve 4K';
  }

  @override
  String get submitRequest => 'Odeslat žádost';

  @override
  String get allSeasons => 'Všechna roční období';

  @override
  String get seerrSeriesContinuing =>
      'Seriál pokračuje · O budoucí řady lze požádat';

  @override
  String get seerrSeriesMatchDescription =>
      'Tento seriál se nepodařilo spárovat automaticky. Vyberte níže ten správný.';

  @override
  String get seerrSeriesNoMatch =>
      'Pro tento seriál se nepodařilo najít shodu, takže o něj nelze požádat.';

  @override
  String get seerrSeriesMatchFailed =>
      'Sonarr nenašel shodu pro tento seriál nebo nebyl dostupný. Zkuste to znovu nebo seriál zkontrolujte ve službě Seerr.';

  @override
  String get advancedOptions => 'Pokročilé možnosti';

  @override
  String get noServiceServersConfigured =>
      'Nejsou nakonfigurovány žádné servisní servery';

  @override
  String get server => 'Server';

  @override
  String get qualityProfile => 'Profil kvality';

  @override
  String get rootFolder => 'Kořenová složka';

  @override
  String get showMore => 'Zobrazit více';

  @override
  String get appearances => 'Účinkování';

  @override
  String get crewSection => 'Posádka';

  @override
  String get noRequests => 'Žádné žádosti';

  @override
  String get pendingStatus => 'Čeká na vyřízení';

  @override
  String get declinedStatus => 'Odmítnuto';

  @override
  String get partiallyAvailable => 'Částečně k dispozici';

  @override
  String get downloadingStatus => 'Stahování';

  @override
  String get approvedStatus => 'Schválený';

  @override
  String get notRequestedStatus => 'Nevyžadováno';

  @override
  String get blocklistedStatus => 'Blokováno';

  @override
  String get deletedStatus => 'Smazáno';

  @override
  String get failedStatus => 'Selhalo';

  @override
  String get processingStatus => 'Zpracovává se';

  @override
  String modifiedByName(String name) {
    return 'Upravil(a) $name';
  }

  @override
  String get completedStatus => 'Dokončeno';

  @override
  String get requestErrorDuplicate => 'Tento titul už byl vyžádán';

  @override
  String get requestErrorQuota => 'Byl dosažen limit žádostí';

  @override
  String get requestErrorBlocklisted => 'Tento titul je na seznamu blokovaných';

  @override
  String get requestErrorNoSeasons => 'Nezbývají žádné sezóny k vyžádání';

  @override
  String get requestErrorPermission => 'Nemáte oprávnění vytvořit tuto žádost';

  @override
  String get seerrRequestsTitle => 'Žádosti';

  @override
  String get seerrIssuesTitle => 'Problémy';

  @override
  String get sortNewest => 'Nejnovější';

  @override
  String get sortLastModified => 'Naposledy upravené';

  @override
  String get noIssues => 'Žádné problémy';

  @override
  String movieQuotaRemaining(int remaining, int limit) {
    return 'Zbývá $remaining z $limit žádostí o filmy';
  }

  @override
  String seasonQuotaRemaining(int remaining, int limit) {
    return 'Zbývá $remaining z $limit žádostí o sezóny';
  }

  @override
  String partOfCollectionName(String name) {
    return 'Součást kolekce $name';
  }

  @override
  String get viewCollection => 'Zobrazit kolekci';

  @override
  String get requestCollection => 'Vyžádat kolekci';

  @override
  String requestMoviesCount(int count) {
    return 'Vyžádat $count filmů';
  }

  @override
  String requestingProgress(int current, int total) {
    return 'Odesílá se žádost $current z $total...';
  }

  @override
  String requestedMoviesCount(int count) {
    return 'Vyžádáno $count filmů';
  }

  @override
  String requestedMoviesPartial(int ok, int total) {
    return 'Vyžádáno $ok z $total filmů';
  }

  @override
  String get reportIssue => 'Nahlásit problém';

  @override
  String get issueTypeVideo => 'Video';

  @override
  String get issueTypeAudio => 'Zvuk';

  @override
  String get issueTypeMetadata => 'Podrobnosti nebo obrázky';

  @override
  String get issueTypeVersion => 'Nesprávná verze nebo edice';

  @override
  String get issueDetailsOptional => 'Podrobnosti (volitelné)';

  @override
  String get issueDetailsRequiredHint =>
      'Pro nahlášení v kategorii Jiné popište problém.';

  @override
  String issueDetailsTooLong(int max) {
    return 'Zadejte nejvýše $max znaků.';
  }

  @override
  String get issueReportPrivate => 'Vaše nahlášení uvidíte jen vy a správci.';

  @override
  String get issueReportSharedWithTracker =>
      'Vaše nahlášení v Silo uvidíte jen vy a správci. Spolu s vaším jménem se odešle také do systému pro sledování problémů, který správci používají.';

  @override
  String get issueReported => 'Problém byl nahlášen';

  @override
  String get issueStatusDismissed => 'Zamítnuto';

  @override
  String issueReportCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nahlášení',
      many: '$count nahlášení',
      few: '$count nahlášení',
      one: '$count nahlášení',
    );
    return '$_temp0';
  }

  @override
  String reportedByNameAndOthers(String name, int count) {
    return 'Nahlášeno: $name a další ($count)';
  }

  @override
  String get issueCommentSharedWithTracker =>
      'Komentáře se odesílají také do systému pro sledování problémů, který používají správci serveru.';

  @override
  String get withdrawIssueAction => 'Zrušit nahlášení';

  @override
  String get withdrawIssueConfirm =>
      'Zrušit nahlášení tohoto problému? Vaše hlášení a komentáře budou smazány.';

  @override
  String get deleteSiloIssueConfirm =>
      'Smazat tento problém? Jeho hlášení a časová osa budou smazány. Případná kopie ve sledování problémů zůstane zachována.';

  @override
  String get issueReportDisabled =>
      'Nahlašování problémů je na tomto serveru vypnuto.';

  @override
  String get issueReportUnavailable =>
      'Tento titul pro vás již není k dispozici.';

  @override
  String get issueReportQuota =>
      'Máte příliš mnoho otevřených problémů. Další můžete nahlásit, jakmile budou některé vyřešeny.';

  @override
  String get issueReportLater =>
      'Momentálně nemůžete nahlašovat další problémy. Zkuste to znovu později.';

  @override
  String get issueReportFailed =>
      'Problém se nepodařilo nahlásit. Zkuste to znovu.';

  @override
  String get issueActionFailed =>
      'Problém se nepodařilo aktualizovat. Zkuste to znovu.';

  @override
  String get whatsWrong => 'Co je špatně?';

  @override
  String get allEpisodes => 'Všechny epizody';

  @override
  String get episode => 'Epizoda';

  @override
  String get openStatus => 'Otevřeno';

  @override
  String get resolvedStatus => 'Vyřešený';

  @override
  String get resolveAction => 'Vyřešit';

  @override
  String get reopenAction => 'Znovu otevřít';

  @override
  String reportedByName(String name) {
    return 'Nahlásil(a) $name';
  }

  @override
  String commentsCount(int count) {
    return '$count komentářů';
  }

  @override
  String get addComment => 'Přidat komentář';

  @override
  String get deleteIssueConfirm => 'Smazat tento problém?';

  @override
  String get submitReport => 'Odeslat hlášení';

  @override
  String get tmdbScore => 'Skóre TMDB';

  @override
  String get releaseDateLabel => 'Datum vydání';

  @override
  String get firstAirDateLabel => 'Datum prvního vysílání';

  @override
  String get revenueLabel => 'Příjmy';

  @override
  String get runtimeLabel => 'Doba běhu';

  @override
  String get budgetLabel => 'Rozpočet';

  @override
  String get originalLanguageLabel => 'Původní jazyk';

  @override
  String get seasonsLabel => 'Sezóny';

  @override
  String get episodesLabel => 'Epizody';

  @override
  String get access => 'Přístup';

  @override
  String get add => 'Přidat';

  @override
  String get address => 'Adresa';

  @override
  String get analytics => 'Analytika';

  @override
  String get catalog => 'Katalog';

  @override
  String get content => 'Obsah';

  @override
  String get copy => 'Kopie';

  @override
  String get create => 'Vytvořit';

  @override
  String get disable => 'Zakázat';

  @override
  String get done => 'Hotovo';

  @override
  String get edit => 'Upravit';

  @override
  String get encoding => 'Kódování';

  @override
  String get error => 'Chyba';

  @override
  String get forward => 'Vpřed';

  @override
  String get general => 'Obecné';

  @override
  String get go => 'Jít';

  @override
  String get install => 'Instalovat';

  @override
  String get installed => 'Instalováno';

  @override
  String get interval => 'Interval';

  @override
  String get name => 'Jméno';

  @override
  String get networking => 'vytváření sítí';

  @override
  String get next => 'Další';

  @override
  String get path => 'Cesta';

  @override
  String get paused => 'Pozastaveno';

  @override
  String get permissions => 'Oprávnění';

  @override
  String get processing => 'Zpracování';

  @override
  String get profile => 'Profil';

  @override
  String get provider => 'Poskytovatel';

  @override
  String get refresh => 'Obnovit';

  @override
  String get remote => 'Dálkové ovládání';

  @override
  String get rename => 'Přejmenovat';

  @override
  String get revoke => 'Zrušit';

  @override
  String get role => 'Role';

  @override
  String get root => 'Vykořenit';

  @override
  String get run => 'Běh';

  @override
  String get search => 'Hledat';

  @override
  String get select => 'Vybrat';

  @override
  String get send => 'Poslat';

  @override
  String get sessions => 'Relace';

  @override
  String get set => 'Soubor';

  @override
  String get status => 'Postavení';

  @override
  String get stop => 'Zastavit';

  @override
  String get streaming => 'Streamování';

  @override
  String get time => 'Čas';

  @override
  String get trickplay => 'Trickplay';

  @override
  String get uninstall => 'Odinstalovat';

  @override
  String get up => 'Nahoru';

  @override
  String get update => 'Aktualizovat';

  @override
  String get upload => 'Nahrát';

  @override
  String get unmute => 'Zapnout zvuk';

  @override
  String get mute => 'Ztlumit';

  @override
  String get branding => 'Vzhled značky';

  @override
  String get adminDrawerDashboard => 'Nástěnka';

  @override
  String get adminDrawerAnalytics => 'Analytika';

  @override
  String get adminDrawerSettings => 'Nastavení';

  @override
  String get adminDrawerBranding => 'Vzhled značky';

  @override
  String get adminDrawerUsers => 'Uživatelé';

  @override
  String get adminDrawerLibraries => 'Knihovny';

  @override
  String get adminDrawerDisplay => 'Zobrazení';

  @override
  String get adminDrawerMetadata => 'Metadata';

  @override
  String get adminDrawerNfo => 'Nastavení NFO';

  @override
  String get adminDrawerTranscoding => 'Překódování';

  @override
  String get adminDrawerResume => 'Pokračovat';

  @override
  String get adminDrawerStreaming => 'Streamování';

  @override
  String get adminDrawerTrickplay => 'Trickplay';

  @override
  String get adminDrawerDevices => 'Zařízení';

  @override
  String get adminDrawerActivity => 'Aktivita';

  @override
  String get adminDrawerNetworking => 'vytváření sítí';

  @override
  String get adminDrawerApiKeys => 'Klíče API';

  @override
  String get adminDrawerBackups => 'Zálohy';

  @override
  String get adminDrawerLogs => 'Protokoly';

  @override
  String get adminDrawerScheduledTasks => 'Naplánované úkoly';

  @override
  String get adminDrawerPlugins => 'Pluginy';

  @override
  String get adminDrawerRepositories => 'Úložiště';

  @override
  String get adminDrawerLiveTv => 'Živá televize';

  @override
  String get adminExitTooltip => 'Ukončete Správce';

  @override
  String get adminPremiereNoteLiveTv =>
      'Živé vysílání vyžaduje Emby Premiere. Bez něj server nenaimportuje kanály ani nebude nic nahrávat.';

  @override
  String get adminPremiereNoteBackups =>
      'Zálohování a obnova vyžaduje po skončení zkušební doby Emby Premiere.';

  @override
  String get adminGeneralRunAtStartup => 'Spustit server při startu';

  @override
  String get adminGeneralLaunchWebApp =>
      'Otevřít webovou aplikaci v prohlížeči po spuštění serveru';

  @override
  String get adminGeneralBannerText => 'Text banneru na domovské obrazovce';

  @override
  String get adminGeneralBannerTextHelp =>
      'Zobrazuje se každému uživateli na domovské obrazovce';

  @override
  String get adminGeneralSectionMaintenance => 'Režim údržby';

  @override
  String get adminGeneralMaintenanceMode => 'Přepnout server do režimu údržby';

  @override
  String get adminGeneralMaintenanceModeHelp =>
      'Uživatelé uvidí pouze zprávu o údržbě.';

  @override
  String get adminGeneralMaintenanceMessage => 'Zpráva o údržbě';

  @override
  String get adminGeneralMaintenanceMessageHelp =>
      'Ponechte prázdné pro zobrazení obecné zprávy v jazyce každého uživatele.';

  @override
  String get adminGeneralSectionUpdates => 'Automatické aktualizace';

  @override
  String get adminGeneralAutoUpdate => 'Aktualizovat server automaticky';

  @override
  String get adminGeneralAutoRestart =>
      'Automaticky restartovat, aby se aktualizace použily';

  @override
  String get adminGeneralAutoRestartHelp =>
      'Server se restartuje pouze tehdy, když nejsou aktivní žádní uživatelé.';

  @override
  String adminTaskTriggerSystemEvent(String event) {
    return 'Po systémové události ($event)';
  }

  @override
  String get adminPluginNeedsPremiere =>
      'Vyžaduje Emby Premiere po 14denní bezplatné zkušební době';

  @override
  String get adminEmbyBackupsHelp =>
      'Emby provádí zálohy prostřednictvím pluginu Zálohování a obnova.';

  @override
  String get adminEmbyBackupsNoPlugin =>
      'Plugin Zálohování a obnova není nainstalován. Chcete-li tento server zálohovat, nainstalujte ho z katalogu pluginů.';

  @override
  String get adminEmbyBackupNow => 'Zálohovat nyní';

  @override
  String get adminEmbyFullBackup => 'Úplná záloha';

  @override
  String get adminEmbyLightBackups => 'Zálohy databáze';

  @override
  String adminEmbyBackupServerVersion(String version) {
    return 'Emby $version';
  }

  @override
  String adminEmbyRestoreConfirm(String name) {
    return 'Obnovit $name? Nahradí to knihovny, nastavení, uživatele a hesla tohoto serveru a po dokončení se server vypne. Možná ho budete muset znovu spustit sami.';
  }

  @override
  String get adminEmbyRestoreServerId => 'Obnovit ID serveru';

  @override
  String get adminEmbyRestoreServerIdHelp =>
      'Vypněte tuto možnost, pokud obnovujete stejnou zálohu na více než jeden server.';

  @override
  String get adminEmbyRestoreShuttingDown =>
      'Obnovení je dokončeno a server se vypíná. Pokud se sám nerestartuje, spusťte ho znovu.';

  @override
  String get adminHiddenRemotely =>
      'Skrýt na přihlašovacích obrazovkách při vzdáleném připojení';

  @override
  String get adminHiddenFromUnusedDevices =>
      'Skrýt na přihlašovacích obrazovkách na zařízeních, kde se uživatel ještě nepřihlásil';

  @override
  String get adminSimultaneousStreamLimitHelp =>
      'Omezuje počet videí, která může tento uživatel přehrávat současně.';

  @override
  String get adminUnlimited => 'Neomezeno';

  @override
  String get adminAutoRemoteQuality => 'Automatická vzdálená kvalita (Mbps)';

  @override
  String get adminAutoRemoteQualityHelp =>
      'Používá se při vzdáleném připojení, když je přehrávač nastaven na automatickou kvalitu. Pro automatické zjištění ponechte pole prázdné.';

  @override
  String get adminAllowCameraUpload => 'Povolit nahrávání z fotoaparátu';

  @override
  String get adminAllowSubtitleDownloading => 'Povolit stahování titulků';

  @override
  String get adminAllowMediaConversion => 'Povolit převod médií';

  @override
  String get adminAllowSyncTranscoding =>
      'Povolit stahování vyžadující překódování';

  @override
  String get adminAllowSharingPersonalItems =>
      'Povolit sdílení playlistů s ostatními uživateli';

  @override
  String get adminAllowPreferenceAccess =>
      'Povolit změnu vlastního hesla a profilového obrázku';

  @override
  String get adminTagMode => 'Režim štítků';

  @override
  String get adminEmbyConnect => 'Emby Připojit';

  @override
  String get adminEmbyConnectUser =>
      'Uživatelské jméno nebo e-mail Emby Connect';

  @override
  String get adminEmbyConnectHelp =>
      'Umožní tomuto uživateli přihlásit se z jakékoli aplikace Emby bez znalosti adresy serveru.';

  @override
  String get adminEmbyConnectLink => 'Propojit';

  @override
  String get adminEmbyConnectUnlink => 'Odpojit';

  @override
  String get adminEmbyConnectLinked => 'Propojeno s Emby Connect';

  @override
  String get adminEmbyConnectPending =>
      'Pozvánka byla odeslána. Propojení se dokončí, jakmile ji uživatel přijme.';

  @override
  String get adminEmbyConnectUnlinked =>
      'Propojení s Emby Connect bylo odebráno';

  @override
  String get adminEmbyConnectNotFound =>
      'Žádný účet Emby Connect nemá toto uživatelské jméno ani e-mail.';

  @override
  String get adminLibImportPlaylists => 'Importovat soubory playlistů';

  @override
  String get adminLibExcludeFromSearch => 'Vyloučit z globálního vyhledávání';

  @override
  String get adminLibForcedSubtitlesOnly => 'Stahovat pouze vynucené titulky';

  @override
  String get adminLibImportCollections =>
      'Importovat kolekce z poskytovatelů metadat';

  @override
  String get adminLibThumbnailInterval => 'Interval náhledů';

  @override
  String adminLibThumbnailEverySeconds(int count) {
    return 'Každých $count sekund';
  }

  @override
  String get adminLibThumbnailAtChapters => 'U značek kapitol';

  @override
  String get adminLibSaveThumbnailsWithMedia =>
      'Ukládat náhledy do složek s médii';

  @override
  String get adminLibrarySectionMarkers => 'Značky úvodů';

  @override
  String get adminLibIntroDetection => 'Detekovat úvody';

  @override
  String get adminLibIntroDetectionDuringScan =>
      'Detekovat úvody při prohledávání knihovny';

  @override
  String get adminProviderEmbyGuide => 'Programová data Emby';

  @override
  String get adminLiveTvEmbyGuideSelectLineup =>
      'Vyberte nabídku kanálů. Pokud žádná není uvedena, zkontrolujte PSČ. Nabídky kanálů vyžadují Emby Premiere.';

  @override
  String get adminLiveTvWakeServer => 'Probudit server pro nahrávání';

  @override
  String get adminDrawerLiveTvChannels => 'Kanály živého vysílání';

  @override
  String get adminPageDescLiveTvChannels =>
      'Zapínat a vypínat kanály a nastavovat jejich pořadí';

  @override
  String get adminLiveTvChannelsEmpty =>
      'Zatím žádné kanály. Objeví se zde, jakmile nastavíte tuner a server naimportuje jeho kanály.';

  @override
  String get adminTranscodingHwaAdvanced => 'Moderní';

  @override
  String get adminTranscodingHwaHelp =>
      'Pokročilé nastavení umožňuje vybrat a seřadit hardwarové kodeky.';

  @override
  String get adminTranscodingHwDecoders =>
      'Upřednostňované hardwarové dekodéry';

  @override
  String get adminTranscodingHwEncoders => 'Upřednostňované hardwarové kodéry';

  @override
  String get adminTranscodingTempPathHelp =>
      'Kam transkodér ukládá své pracovní soubory. Ponechte prázdné pro použití datové složky serveru.';

  @override
  String get adminTranscodingThrottleHelp =>
      'Po naplnění vyrovnávací paměti zpomalí překódování, aby se snížilo zatížení CPU.';

  @override
  String get adminTranscodingDownmixHelp =>
      'Zvýší hlasitost při downmixu zvuku. Hodnota 1 zachová původní hlasitost.';

  @override
  String get adminTranscodingFontExtraction =>
      'Povolit extrakci písem za chodu';

  @override
  String get adminTranscodingMaxResolution => 'Maximální rozlišení překódování';

  @override
  String get adminTranscodingMaxResolutionHelp =>
      'Limit pro každé překódování bez ohledu na kvalitu, kterou aplikace požaduje.';

  @override
  String get adminTranscodingToneMapSoftware =>
      'Mapování tónů při softwarovém překódování';

  @override
  String get adminTranscodingToneMapHardware =>
      'Mapování tónů při hardwarovém překódování';

  @override
  String get adminTranscodingToneMapHelp =>
      'Zabraňuje tmavému a vybledlému obrazu HDR videa při překódování.';

  @override
  String get adminNetworkingLocalAddress => 'Místní IP adresa';

  @override
  String get adminNetworkingLocalAddressHelp =>
      'Místní adresa, kterou server poskytuje aplikacím. Ponechte prázdné pro automatické zjištění.';

  @override
  String get adminNetworkingBehindProxy => 'HTTPS zpracovává reverzní proxy';

  @override
  String get adminNetworkingExternalDomain => 'Externí doména';

  @override
  String get adminNetworkingExternalDomainHelp =>
      'Doména nebo název dynamického DNS pro vzdálená připojení bez protokolu a portu. Vlastní certifikát tento údaj vyžaduje.';

  @override
  String get adminNetworkingUpnp => 'Povolit automatické mapování portů';

  @override
  String get adminNetworkingUpnpHelp =>
      'Pokusí se namapovat veřejný port na místní pomocí UPnP. Některé routery to nepodporují.';

  @override
  String get adminNetworkingProxyHeaders =>
      'Číst hlavičky proxy pro adresy klientů';

  @override
  String get adminNetworkingProxyHeadersHelp =>
      'Ke zjištění adresy každého klienta používá hlavičky jako X-Forwarded-For. Zapněte pouze za reverzní proxy.';

  @override
  String get adminNetworkingProxyHeadersRemote =>
      'Pouze pokud obsahují vzdálené adresy';

  @override
  String get adminNetworkingIpv4Only => 'Používat IPv4 pro odchozí požadavky';

  @override
  String get adminNetworkingIpv4OnlyHelp =>
      'Pokud poskytovatelé metadat a další služby nejsou dostupní přes IPv6.';

  @override
  String get adminOnePerLine => 'Jedna položka na řádek';

  @override
  String get adminStreamingStreamLimit => 'Max. počet souběžných streamů videa';

  @override
  String get adminStreamingStreamLimitHelp =>
      'Kolik videí lze na serveru přehrávat současně. 0 znamená bez omezení.';

  @override
  String get adminSyncJobsConversions => 'Úlohy převodu';

  @override
  String get adminSyncJobsDownloads => 'Úlohy stahování';

  @override
  String get adminSyncJobsEmpty => 'Žádné úlohy';

  @override
  String get adminSyncJobCancel => 'Zrušit úlohu';

  @override
  String adminSyncJobCancelConfirm(String name) {
    return 'Zrušit úlohu $name a odebrat ji ze seznamu?';
  }

  @override
  String get adminSyncJobConverting => 'Převádí se';

  @override
  String get adminSyncJobReady => 'Připraveno k přenosu';

  @override
  String get adminSyncJobTransferring => 'Přenáší se';

  @override
  String get adminSyncJobCompletedWithError => 'Dokončeno s chybami';

  @override
  String adminSyncJobItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count položek',
      many: '$count položky',
      few: '$count položky',
      one: '$count položka',
    );
    return '$_temp0';
  }

  @override
  String get adminDrawerDatabase => 'Databáze';

  @override
  String get adminPageDescDatabase => 'Velikost a údržba mezipaměti';

  @override
  String get adminDatabaseWarning =>
      'Toto jsou pokročilé možnosti. Ponechte výchozí hodnoty, pokud nemáte důvod je měnit.';

  @override
  String get adminDatabaseCacheSize => 'Velikost mezipaměti databáze (MB)';

  @override
  String get adminDatabaseCacheSizeHelp =>
      'Jakou část každého souboru databáze server uchovává v paměti. Vyšší hodnota může server zrychlit. Projeví se po restartu.';

  @override
  String get adminDatabaseOptimize =>
      'Optimalizovat databázi při vypnutí serveru';

  @override
  String get adminDatabaseOptimizeHelp =>
      'Obvykle nic neudělá, ale občas spustí analýzu, která zlepší dotazy serveru. Vypínání může trvat déle.';

  @override
  String get adminDatabaseAnalysisLimit => 'Limit řádků pro analýzu';

  @override
  String get adminDatabaseAnalysisLimitHelp =>
      'Přibližně kolik řádků každého indexu optimalizace přečte. Více řádků přináší lepší výsledek, ale může zpomalit vypínání.';

  @override
  String get adminDatabaseVacuum =>
      'Pročistit databázi (VACUUM) při příštím spuštění';

  @override
  String get adminDatabaseVacuumHelp =>
      'Znovu sestaví soubor databáze, aby zabíral co nejméně místa, což může zlepšit výkon. Během operace nelze server používat a nezobrazuje se průběh, proto ho násilně neukončujte. Po tomto spuštění se možnost sama vypne.';

  @override
  String get adminDrawerCinemaIntros => 'Filmové úvody';

  @override
  String get adminPageDescCinemaIntros => 'Upoutávky a úvody před přehráváním';

  @override
  String get adminCinemaIntrosPlayBefore => 'Přehrávat úvody před';

  @override
  String get adminCinemaIntrosUpcoming =>
      'Zahrnout upoutávky na nové a připravované filmy';

  @override
  String get adminCinemaIntrosOlder => 'Zahrnout upoutávky na starší filmy';

  @override
  String get adminCinemaIntrosLibrary =>
      'Zahrnout upoutávky na filmy v mých knihovnách';

  @override
  String get adminCinemaIntrosLibraryHelp =>
      'Vyžaduje nastavené místní upoutávky.';

  @override
  String get adminCinemaIntrosCount => 'Počet upoutávek k přehrání';

  @override
  String get adminCinemaIntrosParental => 'Chytrá rodičovská kontrola';

  @override
  String get adminCinemaIntrosParentalHelp =>
      'Vybírá jen upoutávky se stejným nebo nižším věkovým hodnocením, než má sledovaný obsah.';

  @override
  String get adminCinemaIntrosUnwatchedOnly =>
      'Přehrávat úvody pouze před nezhlédnutým obsahem';

  @override
  String get adminCinemaIntrosSimilarOnly =>
      'Přehrávat pouze upoutávky podobné sledovanému obsahu';

  @override
  String get adminCinemaIntrosSimilarOnlyHelp =>
      'Podle společných žánrů, štítků, studií a podobně.';

  @override
  String get adminCinemaIntrosCustom => 'Vlastní úvody';

  @override
  String get adminCinemaIntrosCustomPath => 'Složka s vlastními úvody';

  @override
  String get adminCinemaIntrosCustomPathHelp =>
      'Složka s videi. Jedno se vybere náhodně a přehraje po upoutávkách.';

  @override
  String get adminCinemaIntrosCodecPath => 'Složka s úvody podle kodeku';

  @override
  String get adminCinemaIntrosCodecPathHelp =>
      'Složka s videi. Před hlavním filmem se přehraje video, jehož název souboru odpovídá videokodeku, audiokodeku, zvukovému profilu nebo štítku.';

  @override
  String get adminDrawerDlna => 'DLNA';

  @override
  String get adminPageDescDlna => 'Play To a DLNA server';

  @override
  String get adminDlnaPlayTo => 'Povolit DLNA Play To';

  @override
  String get adminDlnaPlayToHelp =>
      'Emby dokáže najít zařízení ve vaší síti a vzdáleně je ovládat.';

  @override
  String get adminDlnaServer => 'Povolit DLNA server';

  @override
  String get adminDlnaServerHelp =>
      'Umožní serveru streamovat média do zařízení DLNA.';

  @override
  String get adminDlnaDefaultUser => 'Výchozí uživatel';

  @override
  String get adminDlnaDefaultUserHelp =>
      'Určuje, čí knihovny uvidí připojená zařízení. Profil zařízení toto nastavení může přepsat.';

  @override
  String get adminDlnaDebugLog => 'Povolit ladicí protokolování DLNA';

  @override
  String get adminDlnaDebugLogHelp =>
      'Vytváří velké soubory protokolů. Zapínejte pouze při řešení problémů.';

  @override
  String get adminDrawerCameraUpload => 'Nahrávání z fotoaparátu';

  @override
  String get adminPageDescCameraUpload =>
      'Kam se ukládají fotografie z telefonů';

  @override
  String get adminCameraUploadPath => 'Složka pro nahrávání z fotoaparátu';

  @override
  String get adminCameraUploadPathHelp =>
      'Ponechte prázdné pro použití výchozí složky. Vlastní složku je také nutné přidat jako knihovnu.';

  @override
  String get adminCameraUploadSubfolders =>
      'Vytvářet podsložku pro každé zařízení';

  @override
  String get adminDrawerConversions => 'Převody';

  @override
  String get adminPageDescConversions => 'Převedená média a stahování';

  @override
  String get adminConversionsTempPath => 'Složka pro dočasné soubory';

  @override
  String get adminConversionsTempPathHelp =>
      'Kde se ukládají média během převodu.';

  @override
  String get adminConversionsFullSpeed => 'Převádět plnou rychlostí';

  @override
  String get adminConversionsFullSpeedHelp =>
      'Převody ve výchozím nastavení běží pomaleji kvůli nižší zátěži.';

  @override
  String get adminDrawerPremiere => 'Emby Premiere';

  @override
  String get adminPageDescPremiere => 'Stav licence a klíč';

  @override
  String get adminPremiereActive => 'Premiere je na tomto serveru aktivní.';

  @override
  String get adminPremiereInactive => 'Tento server nemá žádný klíč Premiere.';

  @override
  String get adminPremiereKeyInvalid =>
      'Klíč je nastaven, ale není aktivní. Možná obsahuje překlep nebo vypršela jeho platnost.';

  @override
  String get adminPremiereCurrentKey => 'Aktuální klíč';

  @override
  String get adminPremiereNewKey => 'Nový klíč';

  @override
  String get adminPremiereNewKeyHint =>
      'Vložte klíč z e-mailu k Emby Premiere.';

  @override
  String get adminPremiereSaveKey => 'Uložit klíč';

  @override
  String get adminPremiereRemoveKey => 'Odebrat klíč';

  @override
  String get adminPremiereKeyRejected =>
      'Server Emby klíč uložil, ale nepřijal ho.';

  @override
  String get adminPremiereLoadFailed => 'Stav Premiere se nepodařilo načíst';

  @override
  String get embyPremiereRequiredTitle => 'Vyžaduje Emby Premiere';

  @override
  String get embyPremiereRequiredBody =>
      'Tato funkce vyžaduje aktivní předplatné Emby Premiere na serveru.';

  @override
  String get embyPremiereRequiredSaveBody =>
      'Tato funkce vyžaduje aktivní předplatné Emby Premiere. Server Emby toto nastavení zachová, ale nepoužije ho, dokud nebude Premiere aktivní.';

  @override
  String get embyPremiereLearnMore => 'Zjistit více';

  @override
  String get embyPremiereSaveAnyway => 'Přesto uložit';

  @override
  String get embyPremiereEnterKey => 'Zadat klíč';

  @override
  String get adminPremiereNote =>
      'Vyžaduje Emby Premiere. Server toto nastavení zachová, ale použije ho až po aktivaci Premiere.';

  @override
  String adminExternalIdLabel(String name) {
    return 'ID $name';
  }

  @override
  String get adminExternalIdTypePerson => 'Osoba';

  @override
  String get adminExternalIdTypeArtist => 'Interpret';

  @override
  String get adminExternalIdTypeAlbumArtist => 'Interpret alba';

  @override
  String get adminExternalIdTypeOtherArtist => 'Jiný interpret';

  @override
  String get adminExternalIdTypeReleaseGroup => 'Skupina vydání';

  @override
  String get adminExternalIdTypeBook => 'Kniha';

  @override
  String get adminPlaybackHwAccelWarning =>
      'Hardwarová akcelerace může být na některých systémech nestabilní. Udržujte operační systém a ovladače grafické karty aktuální, a pokud se video přestane přehrávat, nastavte tuto možnost zpět na „Žádné“.';

  @override
  String get adminLibMetadataChangeHelp =>
      'Změny nastavení metadat se projeví u nového obsahu. Stávající obsah aktualizujete obnovením z jeho stránky s podrobnostmi nebo obnovením celé knihovny.';

  @override
  String get adminLibFetcherSettings => 'Nastavení načítání';

  @override
  String adminLibImageOptionsTitle(String type) {
    return 'Možnosti obrázků: $type';
  }

  @override
  String get adminLibFetchImages => 'Načítat obrázky';

  @override
  String get adminLibMaxBackdrops => 'Maximální počet pozadí na položku';

  @override
  String get adminLibMinBackdropWidth => 'Minimální šířka stahovaného pozadí';

  @override
  String get adminImageTypeArt => 'Clearart';

  @override
  String get adminImageTypeBox => 'Krabička';

  @override
  String get adminImageTypeBoxRear => 'Krabička (zadní strana)';

  @override
  String get adminImageTypeDisc => 'Disk';

  @override
  String get adminImageTypeMenu => 'Nabídka';

  @override
  String get adminActivityMediaDetails => 'Podrobnosti o médiu';

  @override
  String get adminNetworkingOtherPublishedUriHint =>
      'např. 192.168.1.0/24=http://192.168.1.5:8096';

  @override
  String get adminMetadataFieldOriginalLanguage => 'Původní jazyk';

  @override
  String get adminMetadataFieldDateAdded => 'Datum přidání';

  @override
  String get adminMetadataFieldArtists => 'Interpreti';

  @override
  String get adminMetadataFieldAlbumArtists => 'Interpreti alba';

  @override
  String get adminMetadataFieldAlbum => 'Album';

  @override
  String get adminMetadataFieldSeriesName => 'Název seriálu';

  @override
  String get adminMetadataFieldEpisodeNumber => 'Číslo dílu';

  @override
  String get adminMetadataFieldSeasonNumber => 'Číslo řady';

  @override
  String get adminMetadataFieldTrackNumber => 'Číslo skladby';

  @override
  String get adminMetadataFieldDiscNumber => 'Číslo disku';

  @override
  String get adminMetadataFieldAirTime => 'Čas vysílání';

  @override
  String get adminMetadataFieldRuntime => 'Délka v minutách';

  @override
  String get adminMetadataFieldPlaceOfBirth => 'Místo narození';

  @override
  String get adminMetadataFieldBirthDate => 'Datum narození';

  @override
  String get adminMetadataFieldBirthYear => 'Rok narození';

  @override
  String get adminMetadataFieldDeathDate => 'Datum úmrtí';

  @override
  String get adminMetadataFieldAspectRatio => 'Původní poměr stran';

  @override
  String get adminMetadataFieldAirsBeforeSeason => 'Vysílá se před řadou';

  @override
  String get adminMetadataFieldAirsAfterSeason => 'Vysílá se po řadě';

  @override
  String get adminMetadataFieldAirsBeforeEpisode => 'Vysílá se před dílem';

  @override
  String get adminMetadataNamesHelp => 'Více jmen oddělte středníkem.';

  @override
  String get adminMetadataSectionRatings => 'Hodnocení';

  @override
  String get adminMetadataItemLocked =>
      'Metadata této položky jsou uzamčena. Před identifikací je odemkněte.';

  @override
  String get adminMetadataNameOrIdRequired => 'Zadejte název nebo externí ID.';

  @override
  String get adminLibMetadataReaders => 'Čtečky metadat';

  @override
  String adminLibSimilarProvidersFor(String type) {
    return 'Poskytovatelé podobných položek: $type';
  }

  @override
  String get adminLibMediaSegmentProviders => 'Poskytovatelé segmentů médií';

  @override
  String get adminLibEnableLibrary => 'Povolit knihovnu';

  @override
  String get adminLibEnableLibraryHelp =>
      'Zakázáním knihovny ji skryjete ze všech uživatelských zobrazení.';

  @override
  String get adminLibSaveLyricsWithMedia =>
      'Ukládat texty skladeb do složek s médii';

  @override
  String get adminLibUseCustomTagDelimiters =>
      'Použít vlastní oddělovač štítků';

  @override
  String get adminLibCustomTagDelimiters => 'Vlastní oddělovač štítků';

  @override
  String get adminLibCustomTagDelimitersHelp =>
      'Znaky, které slouží jako oddělovače štítků.';

  @override
  String get adminLibDelimiterWhitelist => 'Výjimky pro oddělovače';

  @override
  String get adminLibDelimiterWhitelistHelp =>
      'Položky vynechané z dělení štítků, jedna na řádek.';

  @override
  String get adminLibDownloadLanguages => 'Jazyky pro stahování';

  @override
  String get adminLibraryFolderRequired =>
      'Přidejte do této knihovny alespoň jednu složku.';

  @override
  String get adminRenameLibraryWarning =>
      'Přejmenováním knihovny dojde ke ztrátě všech jejích metadat. Postupujte opatrně.';

  @override
  String adminDeleteLibraryConfirm(String name) {
    return 'Odebrat knihovnu „$name“? Soubory na disku nebudou smazány.';
  }

  @override
  String get adminDeleteLibraryLocations =>
      'Z knihovny budou odebrána tato umístění médií:';

  @override
  String get adminRefreshMode => 'Režim obnovení';

  @override
  String get adminRefreshModeScan => 'Vyhledat nové a aktualizované soubory';

  @override
  String get adminRefreshModeMissing => 'Vyhledat chybějící metadata';

  @override
  String get adminReplaceTrickplayImages =>
      'Nahradit stávající obrázky trickplay';

  @override
  String get adminRefreshDialogHelp =>
      'Metadata se obnovují podle nastavení a internetových služeb povolených v ovládacím panelu.';

  @override
  String adminActivityCount(String shown, String total) {
    return '$shown z $total';
  }

  @override
  String get adminLiveTvTabSources => 'Tunery a program';

  @override
  String get adminLiveTvTabRecordings => 'Nahrávky';

  @override
  String get adminLiveTvAddTuner => 'Přidat tuner';

  @override
  String get adminLiveTvEditTuner => 'Upravit tuner';

  @override
  String get adminLiveTvTunerType => 'Typ tuneru';

  @override
  String get adminLiveTvDetectDevices => 'Vyhledat zařízení';

  @override
  String get adminLiveTvNoNewDevices => 'Nebyla nalezena žádná nová zařízení';

  @override
  String get adminLiveTvDrmNote => 'Kanály s ochranou DRM nebudou importovány.';

  @override
  String get adminLiveTvTunerSaved => 'Tuner uložen';

  @override
  String get adminLiveTvDeleteTuner => 'Smazat tuner';

  @override
  String get adminLiveTvDeleteTunerConfirm =>
      'Opravdu chcete smazat tento tuner?';

  @override
  String get adminLiveTvDeleteProvider => 'Smazat poskytovatele programu';

  @override
  String get adminLiveTvDeleteProviderConfirm =>
      'Opravdu chcete smazat tohoto poskytovatele programu?';

  @override
  String get adminLiveTvProviderSaved => 'Poskytovatel programu uložen';

  @override
  String get adminLiveTvAddProvider => 'Přidat poskytovatele';

  @override
  String get adminLiveTvRefreshGuide => 'Obnovit data programu';

  @override
  String get adminLiveTvMapChannels => 'Přiřadit kanály';

  @override
  String get adminLiveTvNoTunerChannels =>
      'Nebyly nalezeny žádné kanály tuneru';

  @override
  String get adminLiveTvXmltvPathHelp =>
      'Cesta nebo URL adresa souboru XMLTV. Server jej čte a kontroluje aktualizace. Za vytvoření a aktualizaci souboru zodpovídáte vy.';

  @override
  String adminLiveTvSdCreateAccount(String url) {
    return 'Vytvořte si účet na $url';
  }

  @override
  String get adminLiveTvSdSignIn => 'Přihlaste se';

  @override
  String get adminLiveTvSdLineup => 'Nabídka kanálů';

  @override
  String get adminLiveTvSdSelectLineup =>
      'Vyberte nabídku kanálů. Pokud žádná není v seznamu, zkontrolujte uživatelské jméno, heslo a PSČ.';

  @override
  String get adminLiveTvGuideDays => 'Počet dní programu ke stažení';

  @override
  String get adminLiveTvGuideDaysHelp =>
      'Více dní umožní plánovat dále dopředu a zobrazit více pořadů, ale stahování trvá déle. Automatický režim vybere hodnotu podle počtu kanálů.';

  @override
  String get adminLiveTvRecordingPath => 'Výchozí cesta pro nahrávky';

  @override
  String get adminLiveTvRecordingPathHelp =>
      'Kam se ukládají nahrávky. Pokud je pole prázdné, použije se složka programových dat serveru.';

  @override
  String get adminLiveTvStartWhenPossible => 'Spustit, pokud je to možné';

  @override
  String get adminLiveTvStopWhenPossible => 'Zastavit, pokud je to možné';

  @override
  String get adminLiveTvMinutesBefore => 'minut předem';

  @override
  String get adminLiveTvMinutesAfter => 'minut poté';

  @override
  String get adminLiveTvSectionGuide => 'Data programu';

  @override
  String get adminLiveTvSectionDefaultRecording =>
      'Výchozí nastavení nahrávání';

  @override
  String get adminLiveTvSectionMetadata => 'Metadata nahrávek';

  @override
  String adminUserLastActivity(String time) {
    return 'Poslední aktivita $time';
  }

  @override
  String get adminCurrentPassword => 'Současné heslo';

  @override
  String get adminChannelAccess => 'Přístup ke kanálům';

  @override
  String get adminDeviceAccess => 'Přístup k zařízením';

  @override
  String get adminDeleteFromAllLibraries => 'Všechny knihovny';

  @override
  String get adminUserDisabledBanner =>
      'Tento uživatel je zakázán. Chcete-li mu znovu umožnit přihlášení, vypněte volbu Zakázáno v části Oprávnění.';

  @override
  String get adminNewPasswordEmpty => 'Nové heslo nesmí být prázdné';

  @override
  String get adminScheduleStartBeforeEnd =>
      'Čas začátku musí být před časem konce';

  @override
  String get adminDashboardAlerts => 'Upozornění';

  @override
  String get adminSessionGoHome => 'Přejít na domovskou obrazovku';

  @override
  String get adminPlayMethodRemux => 'Remuxování';

  @override
  String get adminPlayMethodDirectStream => 'Přímé streamování';

  @override
  String get adminPlayMethodDirectPlay => 'Přímé přehrávání';

  @override
  String get adminLogLevelTrace => 'Trasování';

  @override
  String get adminLogLevelDebug => 'Ladění';

  @override
  String get adminLogLevelInformation => 'Informace';

  @override
  String get adminLogLevelWarning => 'Varování';

  @override
  String get adminLogLevelError => 'Chyba';

  @override
  String get adminLogLevelCritical => 'Kritické';

  @override
  String get adminLogLevelNone => 'Žádné';

  @override
  String get adminActivityAllUsers => 'Všichni uživatelé';

  @override
  String adminTaskLastRan(String time, String duration) {
    return 'Naposledy spuštěno $time, trvání $duration.';
  }

  @override
  String get adminTaskResultFailed => 'Selhalo';

  @override
  String get adminTaskResultCancelled => 'Zrušeno';

  @override
  String get adminTaskResultAborted => 'Přerušeno vypnutím serveru';

  @override
  String adminDurationSecondsShort(String seconds) {
    return '$seconds s';
  }

  @override
  String get adminDeleteTaskTrigger => 'Smazat spouštěč úlohy';

  @override
  String get adminDeleteTaskTriggerConfirm =>
      'Opravdu chcete smazat tento spouštěč úlohy?';

  @override
  String adminTaskTriggerEveryMinutes(String minutes) {
    return 'Jednou za $minutes min';
  }

  @override
  String adminTaskTriggerEveryHours(String hours) {
    return 'Jednou za $hours h';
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
  String get adminTimeLimitHours => 'Časový limit (hodiny)';

  @override
  String get adminTranscodingDecodingFor => 'Povolit hardwarové dekódování pro';

  @override
  String get adminTranscodingThreadCountHelp =>
      'Maximální počet vláken pro překódování. Méně vláken snižuje zatížení CPU, ale nemusí stačit pro plynulé přehrávání.';

  @override
  String get adminTranscodingThreadMax => 'Max';

  @override
  String get adminTranscodingFfmpegPath => 'Cesta k FFmpeg';

  @override
  String get adminTranscodingFfmpegPathHelp =>
      'FFmpeg, který server spouští. Nastavuje se na serveru, nikoli zde.';

  @override
  String get adminTranscodingAudioSeek => 'Strategie posunu zvuku';

  @override
  String get adminTranscodingAudioSeekHelp =>
      'Jak server zpracuje zvuk při posunu ve streamu HLS.';

  @override
  String get adminTranscodingTrimCopiedAudio => 'Oříznout kopírovaný zvuk';

  @override
  String get adminTranscodingTranscodeAudio => 'Překódovat zvuk';

  @override
  String get adminResumeMinAudiobookMinutes =>
      'Minimální doba pro pokračování audioknihy (minuty)';

  @override
  String get adminResumeMinAudiobookHelp =>
      'Audioknihy zastavené před tímto časem se počítají jako nepřehrané.';

  @override
  String get adminResumeAudiobookRemaining =>
      'Zbývající minuty pro pokračování audioknihy';

  @override
  String get adminResumeAudiobookRemainingHelp =>
      'Audioknihy zastavené s méně než tímto počtem zbývajících minut se počítají jako přehrané.';

  @override
  String get adminBrandingSplashSection => 'Úvodní obrazovka';

  @override
  String get adminBrandingSectionWebClient => 'Webový klient';

  @override
  String get adminBrandingSplashSizeHint =>
      'Vlastní obrázky by měly mít poměr stran 16x9 a minimální rozlišení 1920x1080.';

  @override
  String get adminNetworkingSectionServerAddress => 'Nastavení adresy serveru';

  @override
  String get adminNetworkingSectionHttps => 'Nastavení HTTPS';

  @override
  String get adminNetworkingSectionRemoteAccess =>
      'Nastavení vzdáleného přístupu';

  @override
  String get adminNetworkingSectionIpProtocols => 'IP protokoly';

  @override
  String get adminNetworkingSectionDiscovery => 'Zjišťování v síti';

  @override
  String get adminNetworkingSectionFirewall =>
      'Nastavení brány firewall a proxy';

  @override
  String get adminNetworkingLocalHttpPort => 'Číslo místního portu HTTP';

  @override
  String get adminNetworkingLocalHttpPortHelp =>
      'Číslo portu TCP pro server HTTP.';

  @override
  String get adminNetworkingEnableHttpsHelp =>
      'Naslouchat na portu HTTPS. Aby se toto nastavení projevilo, musí být také nastaven platný certifikát.';

  @override
  String get adminNetworkingLocalHttpsPort => 'Číslo místního portu HTTPS';

  @override
  String get adminNetworkingLocalHttpsPortHelp =>
      'Číslo portu TCP pro server HTTPS.';

  @override
  String get adminNetworkingBaseUrlHelp =>
      'Přidá podadresář do URL adresy serveru, například https://example.com/jellyfin.';

  @override
  String get adminNetworkingBindAddress => 'Navázat na místní síťovou adresu';

  @override
  String get adminNetworkingBindAddressHelp =>
      'Přepíše místní IP adresu HTTP serveru. Ponechte pole prázdné, aby se navázal na všechny adresy. Změna vyžaduje restart.';

  @override
  String get adminNetworkingLanNetworksHelp =>
      'IP adresy nebo záznamy ve formátu IP/maska sítě považované za místní pro omezení šířky pásma a vzdáleného přístupu. Ponechte pole prázdné, aby se za místní považovaly všechny adresy RFC1918.';

  @override
  String get adminNetworkingKnownProxiesHelp =>
      'IP adresy nebo názvy hostitelů proxy serverů před tímto serverem. Nutné pro čtení hlaviček X-Forwarded-For. Změna vyžaduje restart.';

  @override
  String get adminNetworkingCustomCertPath =>
      'Cesta k vlastnímu SSL certifikátu';

  @override
  String get adminNetworkingCertPathHelp =>
      'Cesta k souboru PKCS #12 s certifikátem a soukromým klíčem pro TLS na vlastní doméně.';

  @override
  String get adminNetworkingCertPasswordHelp =>
      'Zadejte heslo, pokud jej váš certifikát vyžaduje.';

  @override
  String get adminNetworkingAllowRemote =>
      'Povolit vzdálená připojení k tomuto serveru';

  @override
  String get adminNetworkingAllowRemoteHelp =>
      'Pokud je tato možnost vypnutá, všechna vzdálená připojení jsou blokována.';

  @override
  String get adminNetworkingRemoteIpFilterHelp =>
      'IP adresy nebo záznamy ve formátu IP/maska pro vzdálené sítě. Ponechte pole prázdné, aby byly povoleny všechny vzdálené adresy.';

  @override
  String get adminNetworkingRemoteIpFilterMode =>
      'Režim filtru vzdálených IP adres';

  @override
  String get adminNetworkingPublicHttpPortHelp =>
      'Veřejný port namapovaný na místní HTTP port.';

  @override
  String get adminNetworkingPublicHttpsPortHelp =>
      'Veřejný port namapovaný na místní HTTPS port.';

  @override
  String get adminNetworkingAutoDiscoveryLabel =>
      'Povolit automatické zjišťování';

  @override
  String get adminNetworkingAutoDiscoveryHelp =>
      'Umožňuje aplikacím najít tento server na UDP portu 7359.';

  @override
  String get adminNetworkingSamePublishedUri =>
      'Použít stejné zveřejněné URI serveru pro interní a externí přístup';

  @override
  String get adminNetworkingPublishedUri => 'Zveřejněné URI serveru';

  @override
  String get adminNetworkingPublishedUriHelp =>
      'Přepíše URI, které server poskytuje, podle rozhraní nebo IP adresy klienta.';

  @override
  String get adminNetworkingInternalUri => 'Interní URI';

  @override
  String get adminNetworkingInternalUriHelp =>
      'Zveřejněné URI serveru pro interní přístup.';

  @override
  String get adminNetworkingExternalUri => 'Externí URI';

  @override
  String get adminNetworkingExternalUriHelp =>
      'Zveřejněné URI serveru pro externí přístup.';

  @override
  String get adminNetworkingOtherPublishedUris => 'Další zveřejněná URI';

  @override
  String get adminNetworkingOtherPublishedUrisHelp =>
      'URI pro jednu podsíť nebo rozhraní ve formátu podsíť=URI.';

  @override
  String get adminBackupsHelp =>
      'Vytvářejte a obnovujte snímky svého serveru. Mohou obsahovat databázi, metadata, titulky a náhledy trickplay.';

  @override
  String get adminBackupDisclaimer =>
      'V závislosti na velikosti knihovny může zálohování chvíli trvat.';

  @override
  String get adminBackupTasksWarningTitle => 'Probíhají plánované úlohy';

  @override
  String get adminBackupTasksWarning =>
      'Před vytvořením zálohy tyto úlohy zastavte nebo počkejte na jejich dokončení.';

  @override
  String get adminBackupArchiveNotFound =>
      'Server tento záložní archiv nenašel.';

  @override
  String get adminRestoreInProgress => 'Probíhá obnovení';

  @override
  String get adminRestoreWaitingForServer =>
      'Čeká se, až bude server znovu dostupný.';

  @override
  String get adminRestoreSucceeded => 'Obnovení dokončeno';

  @override
  String get adminLogWatch => 'Sledovat';

  @override
  String get adminLogStopWatching => 'Přestat sledovat';

  @override
  String get adminPluginInstallConfirmTitle => 'Potvrdit instalaci pluginu';

  @override
  String get adminPluginInstallDisclaimer =>
      'Instalace pluginu třetí strany s sebou nese rizika. Může obsahovat nestabilní nebo škodlivý kód a kdykoli se změnit. Instalujte pouze pluginy od důvěryhodných autorů a ujistěte se, že víte, co dělají – například zda se dotazují externích služeb, zpomalují prohledávání knihoven nebo přidávají úlohy na pozadí.';

  @override
  String get adminGroupOverview => 'Přehled';

  @override
  String get adminGroupLibrary => 'Knihovna';

  @override
  String get adminGroupPlayback => 'Přehrávání';

  @override
  String get adminGroupPeople => 'Lidé';

  @override
  String get adminGroupSystem => 'Systémové';

  @override
  String get adminAreasLabel => 'Sekce správy';

  @override
  String get adminPagesLabel => 'Stránky';

  @override
  String get adminPageDescDashboard =>
      'Stav serveru, relace a nedávná aktivita';

  @override
  String get adminPageDescAnalytics => 'Velikosti knihoven, kodeky a formáty';

  @override
  String get adminPageDescActivity => 'Vše, co se na serveru stalo';

  @override
  String get adminPageDescTasks => 'Prohledávání, čištění a jejich spouštěče';

  @override
  String get adminPageDescLibraries => 'Složky, skenery a načítání metadat';

  @override
  String get adminPageDescDisplay => 'Jak se knihovny zobrazují uživatelům';

  @override
  String get adminPageDescMetadata => 'Výchozí jazyk, země a obrázky';

  @override
  String get adminPageDescNfo => 'Čtení a ukládání souborů NFO pro Kodi';

  @override
  String get adminPageDescLiveTv => 'Tunery, data programu a nahrávky';

  @override
  String get adminPageDescTranscoding =>
      'Hardwarová akcelerace, kodéry, mapování tónů';

  @override
  String get adminPageDescResume =>
      'Kdy se položky počítají jako spuštěné nebo zhlédnuté';

  @override
  String get adminPageDescStreaming => 'Limit vzdáleného datového toku';

  @override
  String get adminPageDescTrickplay => 'Náhledy při přetáčení';

  @override
  String get adminPageDescUsers => 'Účty, přístup a rodičovská kontrola';

  @override
  String get adminPageDescDevices => 'Přihlášená zařízení a jejich názvy';

  @override
  String get adminPageDescApiKeys => 'Klíče pro aplikace a skripty';

  @override
  String get adminPageDescSettings => 'Název serveru, jazyk, cesty, výkon';

  @override
  String get adminPageDescBranding =>
      'Přihlašovací zpráva, vlastní CSS, úvodní obrazovka';

  @override
  String get adminPageDescNetworking => 'Porty, HTTPS, LAN a vzdálený přístup';

  @override
  String get adminPageDescPlugins => 'Nainstalované pluginy a katalog';

  @override
  String get adminPageDescRepositories => 'Zdroje pluginů';

  @override
  String get adminPageDescBackups => 'Vytváření a obnovení záloh serveru';

  @override
  String get adminPageDescLogs => 'Soubory protokolu serveru';

  @override
  String adminSearchSettingsHint(int count) {
    return 'Hledat v nastavení ($count)';
  }

  @override
  String get adminSearchNoResults => 'Žádná odpovídající nastavení';

  @override
  String get adminSearchClear => 'Vymazat vyhledávání';

  @override
  String get adminUnsavedChanges => 'Neuložené změny';

  @override
  String get adminDiscard => 'Zahodit';

  @override
  String get adminLeaveTitle => 'Zahodit neuložené změny?';

  @override
  String get adminLeaveMessage => 'Změny na této stránce ještě nebyly uloženy.';

  @override
  String get adminKeepEditing => 'Pokračovat v úpravách';

  @override
  String get adminDashboardLoadFailed => 'Načtení řídicího panelu se nezdařilo';

  @override
  String get adminMediaOverview => 'Přehled médií';

  @override
  String get adminMediaTotalsError => 'Nelze načíst součty médií serveru.';

  @override
  String get adminMediaOverviewSubtitle =>
      'Rychlý přehled o tom, kolik obsahu je na tomto serveru.';

  @override
  String adminPluginUpdatesAvailable(int count) {
    return 'Dostupné aktualizace pluginů: $count';
  }

  @override
  String adminPluginsRequiringRestart(int count) {
    return 'Pluginy vyžadující restart: $count';
  }

  @override
  String adminFailedScheduledTasks(int count) {
    return 'Neúspěšné naplánované úlohy: $count';
  }

  @override
  String get analyticsMediaDistribution => 'Distribuce médií';

  @override
  String get analyticsVideoCodecs => 'Video kodeky';

  @override
  String get analyticsAudioCodecs => 'Audio kodeky';

  @override
  String get analyticsContainers => 'Kontejnery';

  @override
  String get analyticsTopGenres => 'Nejlepší žánry';

  @override
  String get analyticsReleaseYears => 'Roky vydání';

  @override
  String get analyticsContentRatings => 'Hodnocení obsahu';

  @override
  String get analyticsRuntimeBuckets => 'Runtime buckety';

  @override
  String get analyticsFileFormats => 'Formáty souborů';

  @override
  String get analyticsNoData => 'Nejsou k dispozici žádná data.';

  @override
  String get adminServerInfo => 'Informace o serveru';

  @override
  String get adminRestartPending => 'Restartovat čeká na vyřízení';

  @override
  String get adminServerPaths => 'Serverové cesty';

  @override
  String get adminServerActions => 'Akce serveru';

  @override
  String get adminRestartServer => 'Restartujte server';

  @override
  String get adminShutdownServer => 'Vypnutí serveru';

  @override
  String get adminLibraryScanStarted => 'Bylo zahájeno skenování knihovny';

  @override
  String errorGeneric(String error) {
    return 'Chyba: $error';
  }

  @override
  String get adminServerRebootInProgress => 'Probíhá restart serveru';

  @override
  String get adminServerRebootMessage =>
      'Probíhá restart serveru, restartujte prosím Moonfin';

  @override
  String get adminActiveSessions => 'Aktivní relace';

  @override
  String get adminSessionsLoadFailed => 'Načtení relací se nezdařilo';

  @override
  String get adminNoActiveSessions => 'Žádné aktivní relace';

  @override
  String get adminRecentActivity => 'Nedávná aktivita';

  @override
  String get adminNoRecentActivity => 'Žádná nedávná aktivita';

  @override
  String adminCommandFailed(String error) {
    return 'Příkaz se nezdařil: $error';
  }

  @override
  String get adminSendMessage => 'Odeslat zprávu';

  @override
  String get adminMessageTextHint => 'Text zprávy';

  @override
  String get adminSetVolume => 'Nastavte hlasitost';

  @override
  String get sessionPrev => 'Předchozí';

  @override
  String get sessionRewind => 'Přetočit zpět';

  @override
  String get sessionForward => 'Vpřed';

  @override
  String get sessionNext => 'Další';

  @override
  String get sessionVolumeDown => 'Hlas. –';

  @override
  String get sessionVolumeUp => 'Hlas. +';

  @override
  String get uhd4k => '4K';

  @override
  String get nowPlaying => 'Právě se přehrává';

  @override
  String get volume => 'Hlasitost';

  @override
  String get actions => 'Akce';

  @override
  String get videoCodec => 'Video kodek';

  @override
  String get audioCodec => 'Audio kodek';

  @override
  String get hwAccel => 'HW akcelerace';

  @override
  String get completion => 'Dokončení';

  @override
  String get adminClearDates => 'Vymazat data';

  @override
  String get adminActivitySeverityAll => 'Všechny závažnosti';

  @override
  String get adminActivityDateRange => 'Časové období';

  @override
  String adminActivityLoadFailed(String error) {
    return 'Nepodařilo se načíst protokol aktivit: $error';
  }

  @override
  String get adminNoActivityEntries => 'Žádné záznamy o aktivitě';

  @override
  String get adminEditDeviceName => 'Upravit název zařízení';

  @override
  String get adminCustomName => 'Vlastní název';

  @override
  String get adminDeviceNameUpdated => 'Název zařízení byl aktualizován';

  @override
  String adminDeviceUpdateFailed(String error) {
    return 'Aktualizace zařízení se nezdařila: $error';
  }

  @override
  String get adminDeleteDevice => 'Smazat zařízení';

  @override
  String get adminDeviceDeleted => 'Zařízení bylo smazáno';

  @override
  String adminDeviceDeleteFailed(String error) {
    return 'Smazání zařízení se nezdařilo: $error';
  }

  @override
  String adminRemoveDeviceConfirm(String name) {
    return 'Odebrat zařízení „$name“? Uživatel se na něm bude muset znovu přihlásit.';
  }

  @override
  String get adminDeleteAllDevices => 'Smazat všechna zařízení';

  @override
  String adminDeleteAllDevicesConfirm(int count) {
    return 'Odebrat $count zařízení? Dotčení uživatelé se budou muset znovu přihlásit. Vaše aktuální zařízení to neovlivní.';
  }

  @override
  String get adminDevicesDeletedAll => 'Zařízení byla odebrána';

  @override
  String adminDevicesDeletedPartial(int count) {
    return 'Některá zařízení byla odebrána; $count se odebrat nepodařilo.';
  }

  @override
  String get adminDevicesLoadFailed => 'Zařízení se nepodařilo načíst';

  @override
  String get adminSearchDevices => 'Vyhledejte zařízení';

  @override
  String get adminThisDevice => 'Toto zařízení';

  @override
  String get adminEditName => 'Upravit jméno';

  @override
  String get adminLibrariesLoadFailed => 'Načtení knihoven se nezdařilo';

  @override
  String get adminNoLibraries => 'Nejsou nakonfigurovány žádné knihovny';

  @override
  String get adminScanAllLibraries => 'Skenovat všechny knihovny';

  @override
  String get adminAddLibrary => 'Přidat knihovnu';

  @override
  String adminScanFailed(String error) {
    return 'Skenování se nezdařilo: $error';
  }

  @override
  String get adminRenameLibrary => 'Přejmenovat knihovnu';

  @override
  String get adminNewName => 'Nové jméno';

  @override
  String adminLibraryRenamed(String name) {
    return 'Knihovna přejmenována na \"$name\"';
  }

  @override
  String adminRenameFailed(String error) {
    return 'Nepodařilo se přejmenovat: $error';
  }

  @override
  String get adminDeleteLibrary => 'Smazat knihovnu';

  @override
  String adminLibraryDeleted(String name) {
    return 'Knihovna \"$name\" byla smazána';
  }

  @override
  String adminLibraryDeleteFailed(String error) {
    return 'Smazání knihovny se nezdařilo: $error';
  }

  @override
  String adminAddPathFailed(String error) {
    return 'Nepodařilo se přidat cestu: $error';
  }

  @override
  String get adminRemovePath => 'Odebrat cestu';

  @override
  String adminRemovePathConfirm(String path) {
    return 'Odebrat \"$path\" z této knihovny?';
  }

  @override
  String adminRemovePathFailed(String error) {
    return 'Nepodařilo se odstranit cestu: $error';
  }

  @override
  String get adminLibraryLoadFailed => 'Načtení knihovny se nezdařilo';

  @override
  String get adminNoMediaPaths => 'Nejsou nakonfigurovány žádné cesty médií';

  @override
  String get adminAddPath => 'Přidat cestu';

  @override
  String get adminBrowseFilesystem => 'Procházet souborový systém serveru:';

  @override
  String get adminPreferredMetadataLanguage => 'Preferovaný jazyk metadat';

  @override
  String get adminMetadataLanguageHint => 'např. en, de, fr';

  @override
  String get adminMetadataCountryCode => 'Kód země metadat';

  @override
  String get adminMetadataCountryHint => 'např. USA, DE, FR';

  @override
  String get adminLibraryTabPaths => 'Cesty';

  @override
  String get adminLibraryTabOptions => 'Možnosti';

  @override
  String get adminLibraryTabDownloaders => 'Stahovače';

  @override
  String get adminLibMetadataSavers => 'Ukládání metadat';

  @override
  String get adminLibSubtitleDownloaders => 'Stahovače titulků';

  @override
  String get adminLibLyricDownloaders => 'Stahovače textů písní';

  @override
  String adminLibMetadataDownloadersFor(String type) {
    return 'Stahovače metadat: $type';
  }

  @override
  String adminLibImageFetchersFor(String type) {
    return 'Zdroje obrázků: $type';
  }

  @override
  String get adminLibNoDownloaders =>
      'Tento server nenabízí pro tento typ knihovny žádné stahovače.';

  @override
  String get adminLibrarySectionGeneral => 'Obecné';

  @override
  String get adminLibrarySectionMetadata => 'Metadata';

  @override
  String get adminLibrarySectionEmbedded => 'Vložené informace';

  @override
  String get adminLibrarySectionSubtitles => 'Titulky';

  @override
  String get adminLibrarySectionImages => 'Obrázky';

  @override
  String get adminLibrarySectionSeries => 'Seriály';

  @override
  String get adminLibrarySectionMusic => 'Hudba';

  @override
  String get adminLibrarySectionMovies => 'Filmy';

  @override
  String get adminLibRealtimeMonitor => 'Zapnout sledování v reálném čase';

  @override
  String get adminLibRealtimeMonitorHint =>
      'Rozpoznávat změny souborů a automaticky je zpracovávat.';

  @override
  String get adminLibEnablePhotos => 'Zobrazovat fotky';

  @override
  String get adminLibSaveLocalMetadata => 'Ukládat grafiku do složek s médii';

  @override
  String get adminLibRefreshInterval => 'Automatická obnova metadat';

  @override
  String get adminLibRefreshNever => 'Nikdy';

  @override
  String get adminLibDefault => 'Výchozí';

  @override
  String get adminLibDisplayTitle => 'Zobrazení';

  @override
  String get adminLibDisplaySection => 'Zobrazení knihovny';

  @override
  String get adminLibFolderView =>
      'Zobrazovat složkové zobrazení s prostými složkami médií';

  @override
  String get adminLibSpecialsInSeasons =>
      'Zobrazovat speciály v sezónách, ve kterých se vysílaly';

  @override
  String get adminLibGroupMovies => 'Seskupovat filmy do kolekcí';

  @override
  String get adminLibGroupShows => 'Seskupovat seriály do kolekcí';

  @override
  String get adminLibExternalSuggestions =>
      'Zobrazovat v návrzích externí obsah';

  @override
  String get adminLibDateAddedSection => 'Chování data přidání';

  @override
  String get adminLibDateAddedLabel => 'Použít datum přidání z';

  @override
  String get adminLibDateAddedImport => 'Datum načtení do knihovny';

  @override
  String get adminLibDateAddedFile => 'Datum vytvoření souboru';

  @override
  String get adminLibMetadataTitle => 'Metadata a obrázky';

  @override
  String get adminLibMetadataLangSection => 'Preferovaný jazyk metadat';

  @override
  String get adminLibChaptersSection => 'Kapitoly';

  @override
  String get adminLibDummyChapterDuration =>
      'Délka náhradních kapitol (sekundy)';

  @override
  String get adminLibDummyChapterDurationHint =>
      'Délka kapitol generovaných pro média, která žádné nemají. Nastavením na 0 funkci vypnete.';

  @override
  String get adminLibChapterImageResolution => 'Rozlišení obrázků kapitol';

  @override
  String get adminLibNfoTitle => 'Nastavení NFO';

  @override
  String get adminLibNfoHelp =>
      'Metadata NFO jsou kompatibilní s Kodi a podobnými klienty. Nastavení platí pro všechny knihovny, které ukládají metadata NFO.';

  @override
  String get adminLibKodiUser =>
      'Uživatel, jehož data o sledování se ukládají do souborů NFO';

  @override
  String get adminLibSaveImagePaths =>
      'Ukládat cesty k obrázkům do souborů NFO';

  @override
  String get adminLibPathSubstitution =>
      'Zapnout nahrazování cest u obrázků v NFO';

  @override
  String get adminLibExtraThumbs =>
      'Kopírovat obrázky extrafanart do složky extrathumbs';

  @override
  String get adminLibNone => 'Žádné';

  @override
  String adminLibRefreshDays(int days) {
    return '$days dní';
  }

  @override
  String get adminLibEmbeddedTitles => 'Používat vložené názvy';

  @override
  String get adminLibEmbeddedExtrasTitles => 'Používat vložené názvy u bonusů';

  @override
  String get adminLibEmbeddedEpisodeInfos =>
      'Používat vložené informace o epizodách';

  @override
  String get adminLibAllowEmbeddedSubtitles => 'Povolit vložené titulky';

  @override
  String get adminLibEmbeddedAllowAll => 'Povolit vše';

  @override
  String get adminLibEmbeddedAllowText => 'Pouze textové';

  @override
  String get adminLibEmbeddedAllowImage => 'Pouze obrazové';

  @override
  String get adminLibEmbeddedAllowNone => 'Žádné';

  @override
  String get adminLibSkipIfEmbeddedSubs =>
      'Přeskočit stahování, pokud jsou k dispozici vložené titulky';

  @override
  String get adminLibSkipIfAudioMatches =>
      'Přeskočit stahování, pokud zvuková stopa odpovídá jazyku stahování';

  @override
  String get adminLibRequirePerfectMatch => 'Vyžadovat přesnou shodu titulků';

  @override
  String get adminLibSaveSubtitlesWithMedia =>
      'Ukládat titulky do složek s médii';

  @override
  String get adminLibChapterImageExtraction => 'Extrahovat obrázky kapitol';

  @override
  String get adminLibChapterImagesDuringScan =>
      'Extrahovat obrázky kapitol při skenování knihovny';

  @override
  String get adminLibTrickplayExtraction =>
      'Zapnout extrakci obrázků trickplay';

  @override
  String get adminLibTrickplayDuringScan =>
      'Extrahovat obrázky trickplay při skenování knihovny';

  @override
  String get adminLibSaveTrickplayWithMedia =>
      'Ukládat obrázky trickplay do složek s médii';

  @override
  String get adminLibAutomaticSeriesGrouping =>
      'Automaticky slučovat seriály rozdělené do více složek';

  @override
  String get adminLibSeasonZeroName => 'Zobrazovaný název nulté sezóny';

  @override
  String get adminLibLufsScan =>
      'Zapnout skenování LUFS pro normalizaci hlasitosti';

  @override
  String get adminLibPreferNonstandardArtist =>
      'Upřednostnit nestandardní tag interpretů';

  @override
  String get adminLibAutoAddToCollection =>
      'Automaticky přidávat filmy do kolekcí';

  @override
  String get adminLibraryNameRequired => 'Název knihovny je povinný';

  @override
  String adminLibraryCreateFailed(String error) {
    return 'Nepodařilo se vytvořit knihovnu: $error';
  }

  @override
  String get adminLibraryName => 'Název knihovny';

  @override
  String get adminSelectedPaths => 'Vybrané cesty:';

  @override
  String get adminCreateLibrary => 'Vytvořit knihovnu';

  @override
  String get paths => 'Cesty:';

  @override
  String get adminDisableUser => 'Zakázat uživatele';

  @override
  String get adminEnableUser => 'Povolit uživatele';

  @override
  String adminDisableUserConfirm(String name) {
    return 'Zakázat $name? Nebudou se moci přihlásit.';
  }

  @override
  String adminEnableUserConfirm(String name) {
    return 'Povolit $name? Budou se moci znovu přihlásit.';
  }

  @override
  String adminUserDisabled(String name) {
    return 'Uživatel \"$name\" zakázán';
  }

  @override
  String adminUserEnabled(String name) {
    return 'Uživatel \"$name\" povolen';
  }

  @override
  String adminUserPolicyUpdateFailed(String error) {
    return 'Aktualizace zásad pro uživatele se nezdařila: $error';
  }

  @override
  String get adminUsersLoadFailed => 'Uživatele se nepodařilo načíst';

  @override
  String get adminSearchUsers => 'Hledat uživatele';

  @override
  String get adminEditUser => 'Upravit uživatele';

  @override
  String get adminAddUser => 'Přidat uživatele';

  @override
  String adminUserCreateFailed(String error) {
    return 'Nepodařilo se vytvořit uživatele: $error';
  }

  @override
  String get adminCreateUser => 'Vytvořit uživatele';

  @override
  String get adminPasswordOptional => 'Heslo (volitelné)';

  @override
  String get adminUsernameRequired => 'Uživatelské jméno nemůže být prázdné';

  @override
  String adminSaveFailed(String error) {
    return 'Nepodařilo se uložit: $error';
  }

  @override
  String get adminPasswordsMismatch => 'Hesla se neshodují';

  @override
  String adminFailed(String error) {
    return 'Selhalo: $error';
  }

  @override
  String get adminUserLoadFailed => 'Uživatele se nepodařilo načíst';

  @override
  String get adminDeleteUser => 'Smazat uživatele';

  @override
  String get admin => 'Správce';

  @override
  String get adminFullAccessWarning =>
      'Administrátoři mají úplný přístup k serveru. Udělujte opatrně.';

  @override
  String get administrator => 'Správce';

  @override
  String get adminHiddenUser => 'Skrytý uživatel';

  @override
  String get adminAllowMediaPlayback => 'Povolit přehrávání médií';

  @override
  String get adminAllowAudioTranscoding => 'Povolit překódování zvuku';

  @override
  String get adminAllowVideoTranscoding => 'Povolit překódování videa';

  @override
  String get adminAllowRemuxing => 'Povolit remuxování';

  @override
  String get adminForceRemoteTranscoding =>
      'Vynutit překódování vzdáleného zdroje';

  @override
  String get adminAllowContentDownloading => 'Povolit stahování obsahu';

  @override
  String get adminAllowPublicSharing => 'Povolit veřejné sdílení';

  @override
  String get adminAllowRemoteControl =>
      'Povolit vzdálené ovládání ostatních uživatelů';

  @override
  String get adminAllowSharedDeviceControl =>
      'Povolit ovládání sdíleného zařízení';

  @override
  String get adminAllowRemoteAccess => 'Povolit vzdálený přístup';

  @override
  String get adminLeaveEmptyNoLimit => 'Nechte prázdné bez omezení';

  @override
  String get adminMaxActiveSessions => 'Maximální počet aktivních relací';

  @override
  String get adminAllowLiveTvAccess => 'Povolit přístup k živé televizi';

  @override
  String get adminAllowLiveTvManagement =>
      'Povolit správu živého televizního vysílání';

  @override
  String get adminAllowCollectionManagement => 'Povolit správu sbírky';

  @override
  String get adminAllowSubtitleManagement => 'Povolit správu titulků';

  @override
  String get adminAllowLyricManagement => 'Povolit správu textů';

  @override
  String get adminEnableAllLibraryAccess => 'Povolit přístup do všech knihoven';

  @override
  String get adminChangePassword => 'Změnit heslo';

  @override
  String get adminNewPassword => 'Nové heslo';

  @override
  String get adminConfirmPassword => 'Potvrďte heslo';

  @override
  String get adminSetPassword => 'Nastavit heslo';

  @override
  String get adminResetPassword => 'Obnovit heslo';

  @override
  String get adminPasswordReset => 'Obnovení hesla';

  @override
  String get adminPasswordUpdated => 'Heslo aktualizováno';

  @override
  String get adminUserSettings => 'Uživatelská nastavení';

  @override
  String get adminLibraryAccess => 'Přístup do knihovny';

  @override
  String get adminEnableAllDevices => 'Povolit přístup ke všem zařízením';

  @override
  String get adminEnableAllChannels => 'Povolit přístup ke všem kanálům';

  @override
  String get adminParentalControl => 'Rodičovská kontrola';

  @override
  String get adminMaxParentalRating =>
      'Maximální povolené rodičovské hodnocení';

  @override
  String get adminMaxParentalRatingHint =>
      'Obsah s vyšším hodnocením bude tomuto uživateli skrytý.';

  @override
  String get adminParentalRatingNone => 'Žádné';

  @override
  String get adminBlockUnratedItems =>
      'Blokovat položky bez hodnocení nebo s nerozpoznaným hodnocením';

  @override
  String get adminUnratedBook => 'Knihy';

  @override
  String get adminUnratedChannelContent => 'Kanály';

  @override
  String get adminUnratedLiveTvChannel => 'Živá televize';

  @override
  String get adminUnratedMovie => 'Filmy';

  @override
  String get adminUnratedMusic => 'Hudba';

  @override
  String get adminUnratedTrailer => 'Upoutávky';

  @override
  String get adminUnratedSeries => 'Seriály';

  @override
  String get adminAccessSchedules => 'Časové plány přístupu';

  @override
  String get adminAccessSchedulesHint =>
      'Povolit přístup pouze v níže naplánovaných časech. Pokud není nastaven žádný plán, je přístup povolen po celý den.';

  @override
  String get adminAddSchedule => 'Přidat plán';

  @override
  String get adminScheduleDay => 'Den';

  @override
  String get adminScheduleStart => 'Začátek';

  @override
  String get adminScheduleEnd => 'Konec';

  @override
  String get adminDayEveryday => 'Každý den';

  @override
  String get adminDayWeekday => 'Všední den';

  @override
  String get adminDayWeekend => 'Víkend';

  @override
  String get adminDaySunday => 'Neděle';

  @override
  String get adminDayMonday => 'Pondělí';

  @override
  String get adminDayTuesday => 'Úterý';

  @override
  String get adminDayWednesday => 'Středa';

  @override
  String get adminDayThursday => 'Čtvrtek';

  @override
  String get adminDayFriday => 'Pátek';

  @override
  String get adminDaySaturday => 'Sobota';

  @override
  String get adminAllowedTags => 'Povolené štítky';

  @override
  String get adminAllowedTagsHint =>
      'Zobrazí se pouze obsah s těmito štítky. Ponechte prázdné pro povolení všeho.';

  @override
  String get adminBlockedTags => 'Blokované štítky';

  @override
  String get adminBlockedTagsHint =>
      'Obsah s těmito štítky bude tomuto uživateli skrytý.';

  @override
  String get adminAddTag => 'Přidat štítek';

  @override
  String get adminAuthProvider => 'Poskytovatel ověření';

  @override
  String get adminPasswordResetProvider => 'Poskytovatel obnovy hesla';

  @override
  String get adminLoginAttemptsBeforeLockout =>
      'Maximální počet neúspěšných přihlášení před zablokováním';

  @override
  String get adminLoginAttemptsHint =>
      'Zadejte 0 pro výchozí hodnotu, nebo -1 pro vypnutí blokování.';

  @override
  String get adminSyncPlayAccess => 'Přístup k SyncPlay';

  @override
  String get adminSyncPlayCreateAndJoin =>
      'Povolit vytváření skupin a připojování k nim';

  @override
  String get adminSyncPlayJoin => 'Povolit připojování ke skupinám';

  @override
  String get adminSyncPlayNone => 'Bez přístupu';

  @override
  String get adminContentDeletionFolders => 'Povolit mazání obsahu z';

  @override
  String get adminResetPasswordWarning =>
      'Tím se heslo odstraní. Uživatel se bude moci přihlásit bez hesla.';

  @override
  String adminServerReturnedHttp(int status) {
    return 'Server vrátil HTTP $status';
  }

  @override
  String adminDeleteUserConfirm(String name) {
    return 'Opravdu chcete smazat $name?';
  }

  @override
  String adminUserDeleted(String name) {
    return 'Uživatel \"$name\" byl smazán';
  }

  @override
  String adminUserDeleteFailed(String error) {
    return 'Smazání uživatele se nezdařilo: $error';
  }

  @override
  String get adminCreateApiKey => 'Vytvořit klíč API';

  @override
  String get adminAppName => 'Název aplikace';

  @override
  String get adminApiKeyCreated => 'Klíč API vytvořen';

  @override
  String get adminApiKeyCreatedNoToken =>
      'Klíč byl úspěšně vytvořen. Server nevrátil token. Zkontrolujte klíče API serveru.';

  @override
  String get adminKeyCopied => 'Klíč zkopírován do schránky';

  @override
  String adminApiKeyCreateFailed(String error) {
    return 'Nepodařilo se vytvořit klíč: $error';
  }

  @override
  String get adminKeyTokenMissing => 'V odpovědi serveru chybí klíčový token';

  @override
  String get adminRevokeApiKey => 'Zrušit klíč API';

  @override
  String adminRevokeKeyConfirm(String name) {
    return 'Zrušit klíč pro $name?';
  }

  @override
  String get adminApiKeyRevoked => 'Klíč API byl zrušen';

  @override
  String adminApiKeyRevokeFailed(String error) {
    return 'Nepodařilo se odvolat klíč: $error';
  }

  @override
  String get adminApiKeysLoadFailed => 'Klíče API se nepodařilo načíst';

  @override
  String get adminApiKeysTitle => 'Klíče API';

  @override
  String get adminCreateKey => 'Vytvořit klíč';

  @override
  String get adminNoApiKeys => 'Nebyly nalezeny žádné klíče API';

  @override
  String get adminUnknownApp => 'Neznámá aplikace';

  @override
  String adminApiKeyTokenCreated(String token, String created) {
    return 'Token: $token\\nVytvořeno: $created';
  }

  @override
  String get adminBackupOptionsTitle => 'Vytvořit zálohu';

  @override
  String get adminBackupDatabase => 'Databáze';

  @override
  String get adminBackupDatabaseAlways => 'Vždy zahrnuto';

  @override
  String get adminBackupMetadata => 'Metadata';

  @override
  String get adminBackupSubtitles => 'Titulky';

  @override
  String get adminBackupTrickplay => 'Obrázky trickplay';

  @override
  String get adminCreatingBackup => 'Vytváření zálohy...';

  @override
  String get adminBackupCreated => 'Záloha byla úspěšně vytvořena';

  @override
  String adminBackupCreateFailed(String error) {
    return 'Vytvoření zálohy se nezdařilo: $error';
  }

  @override
  String get adminBackupPathMissing => 'V odpovědi serveru chybí záložní cesta';

  @override
  String adminBackupManifest(String name) {
    return 'Manifest: $name';
  }

  @override
  String adminManifestLoadFailed(String error) {
    return 'Nepodařilo se načíst manifest: $error';
  }

  @override
  String get adminConfirmRestore => 'Potvrďte obnovení';

  @override
  String get adminRestoringBackup => 'Obnovování zálohy...';

  @override
  String adminRestoreFailed(String error) {
    return 'Obnovení zálohy se nezdařilo: $error';
  }

  @override
  String get adminBackupsLoadFailed => 'Nepodařilo se načíst zálohy';

  @override
  String get adminCreateBackup => 'Vytvořit zálohu';

  @override
  String get adminNoBackups => 'Nebyly nalezeny žádné zálohy';

  @override
  String get adminViewDetails => 'Zobrazit podrobnosti';

  @override
  String get restore => 'Obnovit';

  @override
  String get adminLogsLoadFailed => 'Načtení protokolů serveru se nezdařilo';

  @override
  String get adminNoLogFiles => 'Nebyly nalezeny žádné soubory protokolu';

  @override
  String get adminLogCopied => 'Protokol zkopírován do schránky';

  @override
  String get adminSaveLogFile => 'Uložit soubor protokolu';

  @override
  String adminSavedTo(String path) {
    return 'Uloženo do $path';
  }

  @override
  String adminFileSaveFailed(String error) {
    return 'Nepodařilo se uložit soubor: $error';
  }

  @override
  String adminLogFileLoadFailed(String fileName) {
    return 'Nepodařilo se načíst $fileName';
  }

  @override
  String get adminSearchInLog => 'Hledat v logu';

  @override
  String get adminNoMatchingLines => 'Žádné odpovídající řádky';

  @override
  String adminTasksLoadFailed(String error) {
    return 'Nepodařilo se načíst úkoly: $error';
  }

  @override
  String get adminNoScheduledTasks => 'Nebyly nalezeny žádné naplánované úkoly';

  @override
  String get adminNoTasksMatchFilter =>
      'Žádné úkoly neodpovídají aktuálnímu filtru';

  @override
  String adminTaskStartFailed(String error) {
    return 'Spuštění úlohy se nezdařilo: $error';
  }

  @override
  String adminTaskStopFailed(String error) {
    return 'Úlohu se nepodařilo zastavit: $error';
  }

  @override
  String adminTaskLoadFailed(String error) {
    return 'Nepodařilo se načíst úlohu: $error';
  }

  @override
  String get adminRunNow => 'Spustit hned';

  @override
  String adminTriggerRemoveFailed(String error) {
    return 'Selhalo odstranění spouštěče: $error';
  }

  @override
  String adminTriggerAddFailed(String error) {
    return 'Nepodařilo se přidat spouštěč: $error';
  }

  @override
  String get adminLastExecution => 'Poslední exekuce';

  @override
  String get adminTriggers => 'Spouštěče';

  @override
  String get adminAddTrigger => 'Přidat spouštěč';

  @override
  String get adminNoTriggers => 'Nejsou nakonfigurovány žádné spouštěče';

  @override
  String get adminTriggerType => 'Typ spouště';

  @override
  String get adminNoLimit => 'Bez omezení';

  @override
  String adminHours(String hours) {
    return '$hours hodin';
  }

  @override
  String get adminDayOfWeek => 'Den v týdnu';

  @override
  String get adminSearchPlugins => 'Hledat pluginy...';

  @override
  String adminPluginToggleFailed(String error) {
    return 'Selhalo přepnutí pluginu: $error';
  }

  @override
  String get adminUninstallPlugin => 'Odinstalujte plugin';

  @override
  String adminUninstallPluginConfirm(String name) {
    return 'Opravdu chcete odinstalovat \"$name\"?';
  }

  @override
  String adminPluginUninstallFailed(String error) {
    return 'Selhalo odinstalování pluginu: $error';
  }

  @override
  String adminPackageInstallFailed(String error) {
    return 'Nepodařilo se nainstalovat balíček: $error';
  }

  @override
  String adminPluginUpdateFailed(String error) {
    return 'Aktualizace se nezdařila: $error';
  }

  @override
  String adminPluginsLoadFailed(String error) {
    return 'Nepodařilo se načíst pluginy: $error';
  }

  @override
  String get adminNoPluginsMatchSearch =>
      'Vašemu vyhledávání neodpovídají žádné pluginy';

  @override
  String get adminNoPluginsInstalled => 'Nejsou nainstalovány žádné pluginy';

  @override
  String adminInstallUpdate(String version) {
    return 'Nainstalovat aktualizaci (v$version)';
  }

  @override
  String adminCatalogLoadFailed(String error) {
    return 'Nepodařilo se načíst katalog: $error';
  }

  @override
  String get adminNoPackagesMatchSearch =>
      'Vašemu hledání neodpovídají žádné balíčky';

  @override
  String get adminNoPackagesAvailable => 'Nejsou k dispozici žádné balíčky';

  @override
  String get adminExperimentalIntegration => 'Experimentální integrace';

  @override
  String get adminExperimentalWarning =>
      'Integrace nastavení pluginu je stále experimentální. Některé stránky nastavení se nemusí vykreslit správně.';

  @override
  String get continueAction => 'Pokračovat';

  @override
  String adminPluginRemoveAfterRestart(String name) {
    return '\"$name\" bude odstraněn po restartu serveru';
  }

  @override
  String adminUninstallFailed(String error) {
    return 'Odinstalace se nezdařila: $error';
  }

  @override
  String adminPluginUpdating(String name, String version) {
    return 'Aktualizace \"$name\" na v$version...';
  }

  @override
  String adminPluginLoadFailed(String error) {
    return 'Selhalo načtení pluginu: $error';
  }

  @override
  String get adminPluginNotFound => 'Plugin nenalezen';

  @override
  String adminPluginVersion(String version) {
    return 'Verze $version';
  }

  @override
  String get adminEnablePlugin => 'Povolit plugin';

  @override
  String get adminPluginSettingsPage => 'Stránka nastavení pluginu';

  @override
  String get adminRevisionHistory => 'Historie revizí';

  @override
  String get adminNoChangelog => 'Není k dispozici žádný seznam změn.';

  @override
  String get adminRemoveRepository => 'Odebrat úložiště';

  @override
  String adminRemoveRepositoryConfirm(String name) {
    return 'Opravdu chcete odstranit \"$name\"?';
  }

  @override
  String adminRepositoriesSaveFailed(String error) {
    return 'Nepodařilo se uložit úložiště: $error';
  }

  @override
  String adminRepositoriesLoadFailed(String error) {
    return 'Nepodařilo se načíst úložiště: $error';
  }

  @override
  String get adminRepositoryNameHint => 'např. Jellyfin Stabilní';

  @override
  String get adminRepositoryUrl => 'Adresa URL úložiště';

  @override
  String get adminAddEntry => 'Přidat záznam';

  @override
  String get adminInvalidUrl => 'Neplatná adresa URL';

  @override
  String adminPluginSettingsLoadFailed(String error) {
    return 'Nelze načíst nastavení pluginu: $error';
  }

  @override
  String adminCouldNotOpenUrl(String uri) {
    return 'Nelze otevřít $uri';
  }

  @override
  String get adminOpenInBrowser => 'Otevřít v prohlížeči';

  @override
  String get adminOpenExternally => 'Otevřít externě';

  @override
  String get adminGeneralSettings => 'Obecná nastavení';

  @override
  String get adminServerName => 'Název serveru';

  @override
  String get adminPreferredMetadataCountry => 'Preferovaná země metadat';

  @override
  String get adminCachePath => 'Cesta keš';

  @override
  String get adminMetadataPath => 'Cesta metadat';

  @override
  String get adminLibraryScanConcurrency => 'Souběžnost skenování knihovny';

  @override
  String get adminParallelImageEncodingLimit =>
      'Limit paralelního kódování obrazu';

  @override
  String get adminSlowResponseThreshold => 'Práh pomalé odezvy (ms)';

  @override
  String get adminBrandingLoadFailed =>
      'Nastavení brandingu se nepodařilo načíst';

  @override
  String get adminLoginDisclaimer => 'Zřeknutí se odpovědnosti za přihlášení';

  @override
  String get adminLoginDisclaimerHint =>
      'HTML zobrazené pod přihlašovacím formulářem';

  @override
  String get adminCustomCss => 'Vlastní CSS';

  @override
  String get adminCustomCssHint => 'Vlastní CSS aplikované na webové rozhraní';

  @override
  String get adminEnableSplashScreen => 'Povolit úvodní obrazovku';

  @override
  String get adminStreamingLoadFailed =>
      'Nastavení streamování se nepodařilo načíst';

  @override
  String get adminStreamingDescription =>
      'Nastavte globální limity datového toku pro vzdálená připojení.';

  @override
  String get adminRemoteBitrateLimitMbps =>
      'Limit datového toku vzdáleného klienta (Mb/s)';

  @override
  String get adminLeaveEmptyForUnlimited =>
      'Ponechte prázdné nebo 0 pro neomezené';

  @override
  String get adminPlaybackLoadFailed =>
      'Nepodařilo se načíst nastavení přehrávání';

  @override
  String get adminHardwareAcceleration => 'Hardwarová akcelerace';

  @override
  String get adminVaapiDevice => 'zařízení VA-API';

  @override
  String get adminEnableHardwareEncoding => 'Povolit hardwarové kódování';

  @override
  String get adminEnableHardwareDecoding =>
      'Povolit hardwarové dekódování pro:';

  @override
  String get adminEncodingThreads => 'Kódování vláken';

  @override
  String get adminAutomatic => '0 = automaticky';

  @override
  String get adminTranscodingTempPath => 'Překódovací temp cesta';

  @override
  String get adminEnableFallbackFont => 'Povolit záložní písmo';

  @override
  String get adminFallbackFontPath => 'Cesta záložního písma';

  @override
  String get adminAllowSegmentDeletion => 'Povolit smazání segmentu';

  @override
  String get adminSegmentKeepSeconds => 'Uchování segmentu (v sekundách)';

  @override
  String get adminThrottleBuffering => 'Vyrovnávací paměť plynu';

  @override
  String get adminTrickplayLoadFailed =>
      'Nepodařilo se načíst nastavení trickplay';

  @override
  String get adminEnableHardwareAcceleration =>
      'Povolit hardwarovou akceleraci';

  @override
  String get adminEnableKeyFrameExtraction =>
      'Povolit pouze extrakci klíčového snímku';

  @override
  String get adminKeyFrameSubtitle => 'Rychlejší, ale nižší přesnost';

  @override
  String get adminScanBehavior => 'Chování skenování';

  @override
  String get adminProcessPriority => 'Priorita procesu';

  @override
  String get adminImageSettings => 'Nastavení obrazu';

  @override
  String get adminIntervalMs => 'Interval (ms)';

  @override
  String get adminCaptureFrameSubtitle => 'Jak často snímat snímky';

  @override
  String get adminWidthResolutions => 'Rozlišení šířky';

  @override
  String get adminTileWidth => 'Šířka dlaždice';

  @override
  String get adminTileHeight => 'Výška dlaždice';

  @override
  String get adminQualitySubtitle =>
      'Nižší hodnoty = lepší kvalita, větší soubory';

  @override
  String get adminProcessThreads => 'Procesní vlákna';

  @override
  String get adminResumeLoadFailed => 'Nepodařilo se načíst nastavení obnovení';

  @override
  String get adminResumeDescription =>
      'Nakonfigurujte, kdy má být obsah označen jako částečně přehraný nebo plně přehraný.';

  @override
  String get adminMinResumePercentage => 'Minimální procento obnovení';

  @override
  String get adminMinResumeSubtitle =>
      'Obsah musí být přehrán přes toto procento, aby se uložil postup';

  @override
  String get adminMaxResumePercentage => 'Maximální procento obnovení';

  @override
  String get adminMaxResumeSubtitle =>
      'Po tomto procentu se obsah považuje za plně přehraný';

  @override
  String get adminMinResumeDuration => 'Minimální doba obnovení (sekundy)';

  @override
  String get adminMinResumeDurationSubtitle =>
      'Položky kratší než toto nelze obnovit';

  @override
  String get adminMinAudiobookResume =>
      'Minimální procento obnovení audioknihy';

  @override
  String get adminMaxAudiobookResume =>
      'Maximální procento obnovení audioknihy';

  @override
  String get adminNetworkingLoadFailed => 'Nepodařilo se načíst nastavení sítě';

  @override
  String get adminNetworkingWarning =>
      'Změny nastavení sítě mohou vyžadovat restart serveru.';

  @override
  String get adminEnableRemoteAccess => 'Povolit vzdálený přístup';

  @override
  String get ports => 'Porty';

  @override
  String get adminHttpPort => 'Port HTTP';

  @override
  String get adminHttpsPort => 'Port HTTPS';

  @override
  String get adminPublicHttpsPort => 'Veřejný port HTTPS';

  @override
  String get adminBaseUrl => 'Základní URL';

  @override
  String get adminBaseUrlHint => 'např. /jellyfin';

  @override
  String get https => 'HTTPS';

  @override
  String get adminEnableHttps => 'Povolit HTTPS';

  @override
  String get adminLocalNetwork => 'Místní síť';

  @override
  String get adminLocalNetworkAddresses => 'Lokální síťové adresy';

  @override
  String get adminKnownProxies => 'Známí proxy';

  @override
  String get adminRemoteIpFilter => 'Vzdálený IP filtr';

  @override
  String get adminRemoteIpFilterEntries => 'Vzdálený IP filtr';

  @override
  String get adminCertificatePath => 'Cesta k certifikátu';

  @override
  String get whitelist => 'Seznam povolených';

  @override
  String get blacklist => 'Černá listina';

  @override
  String get notSet => 'Není nastaveno';

  @override
  String adminMetadataLoadFailed(String error) {
    return 'Nepodařilo se načíst metadata: $error';
  }

  @override
  String get adminRefreshMetadata => 'Obnovit metadata';

  @override
  String get recursive => 'Rekurzivní';

  @override
  String get adminReplaceAllMetadata => 'Nahradit všechna metadata';

  @override
  String get adminMetadataRefreshRequested =>
      'Bylo požadováno obnovení metadat';

  @override
  String adminMetadataRefreshFailed(String error) {
    return 'Obnovení metadat se nezdařilo: $error';
  }

  @override
  String get adminNoRemoteMatches => 'Nebyly nalezeny žádné vzdálené shody';

  @override
  String get adminRemoteResults => 'Vzdálené výsledky';

  @override
  String get adminRemoteMetadataApplied => 'Byla použita vzdálená metadata';

  @override
  String adminRemoteSearchFailed(String error) {
    return 'Vzdálené vyhledávání se nezdařilo: $error';
  }

  @override
  String get adminUpdateContentType => 'Aktualizujte typ obsahu';

  @override
  String get adminContentType => 'Typ obsahu';

  @override
  String get adminContentTypeUpdated => 'Typ obsahu byl aktualizován';

  @override
  String adminContentTypeUpdateFailed(String error) {
    return 'Nepodařilo se aktualizovat typ obsahu: $error';
  }

  @override
  String get adminMetadataEditorLoadFailed =>
      'Nepodařilo se načíst editor metadat';

  @override
  String get adminNoPeopleEntries => 'Žádné záznamy lidí';

  @override
  String get adminNoExternalIds => 'Nejsou k dispozici žádná externí ID';

  @override
  String adminImageUpdated(String imageType) {
    return 'Obrázek $imageType byl aktualizován';
  }

  @override
  String adminImageDownloadFailed(String error) {
    return 'Nepodařilo se stáhnout obrázek: $error';
  }

  @override
  String get adminUnsupportedImageFormat => 'Nepodporovaný formát obrázku';

  @override
  String get adminImageReadFailed => 'Vybraný obrázek se nepodařilo přečíst';

  @override
  String adminImageUploaded(String imageType) {
    return 'Obrázek $imageType nahrán';
  }

  @override
  String adminImageUploadFailed(String error) {
    return 'Nepodařilo se nahrát obrázek: $error';
  }

  @override
  String adminDeleteImage(String imageType) {
    return 'Smazat obrázek $imageType';
  }

  @override
  String adminImageDeleted(String imageType) {
    return 'Obrázek $imageType byl smazán';
  }

  @override
  String adminImageDeleteFailed(String error) {
    return 'Nepodařilo se smazat obrázek: $error';
  }

  @override
  String get adminAllProviders => 'Všichni poskytovatelé';

  @override
  String get adminNoRemoteImages => 'Nebyly nalezeny žádné vzdálené obrázky';

  @override
  String adminTunerDiscoveryFailed(String error) {
    return 'Zjištění tuneru se nezdařilo: $error';
  }

  @override
  String get adminTunerTypeM3u => 'M3U tuner';

  @override
  String get adminTunerTypeHdHomerun => 'HDHomeRun';

  @override
  String get adminTunerFileOrUrl => 'Soubor nebo URL';

  @override
  String get adminTunerIpAddress => 'IP adresa tuneru';

  @override
  String get adminTunerFriendlyName => 'Popisný název';

  @override
  String get adminTunerUserAgent => 'User agent';

  @override
  String get adminTunerCount => 'Limit souběžných připojení';

  @override
  String get adminTunerCountHelp =>
      'Maximální počet streamů, které tuner zvládne najednou. Zadejte 0 pro neomezený počet.';

  @override
  String get adminTunerFallbackBitrate =>
      'Záložní maximální datový tok streamu';

  @override
  String get adminTunerImportFavoritesOnly =>
      'Importovat pouze oblíbené kanály';

  @override
  String get adminTunerAllowHwTranscoding => 'Povolit hardwarové překódování';

  @override
  String get adminTunerAllowFmp4 => 'Povolit kontejner fMP4 pro překódování';

  @override
  String get adminTunerAllowStreamSharing => 'Povolit sdílení streamu';

  @override
  String get adminTunerEnableStreamLooping => 'Zapnout smyčkování streamu';

  @override
  String get adminTunerIgnoreDts => 'Ignorovat DTS';

  @override
  String get adminTunerReadAtNativeFramerate =>
      'Číst vstup v nativní snímkové frekvenci';

  @override
  String get adminProviderXmltv => 'XMLTV';

  @override
  String get adminProviderSchedulesDirect => 'Schedules Direct';

  @override
  String get adminXmltvPath => 'Soubor nebo URL';

  @override
  String get adminXmltvMoviePrefix => 'Předpona filmů';

  @override
  String get adminXmltvMovieCategories => 'Kategorie filmů';

  @override
  String get adminXmltvCategoriesHelp =>
      'Více kategorií oddělte svislou čarou.';

  @override
  String get adminXmltvKidsCategories => 'Kategorie pro děti';

  @override
  String get adminXmltvNewsCategories => 'Kategorie zpravodajství';

  @override
  String get adminXmltvSportsCategories => 'Kategorie sportu';

  @override
  String get adminSdUsername => 'Uživatelské jméno';

  @override
  String get adminSdPassword => 'Heslo';

  @override
  String get adminSdCountry => 'Země';

  @override
  String get adminSdCountrySelect => 'Vyberte zemi';

  @override
  String get adminSdPostalCode => 'PSČ';

  @override
  String get adminEnableAllTuners => 'Zapnout všechny tunery';

  @override
  String adminTunerRemoveFailed(String error) {
    return 'Nepodařilo se odebrat tuner: $error';
  }

  @override
  String adminProviderRemoveFailed(String error) {
    return 'Nepodařilo se odebrat poskytovatele: $error';
  }

  @override
  String get adminSeriesRecordingPath => 'Cesta záznamu série';

  @override
  String get adminMovieRecordingPath => 'Cesta pro nahrávání filmů';

  @override
  String get adminGuideDaysAuto => 'Automaticky';

  @override
  String get adminRecordingPostProcessor =>
      'Cesta k aplikaci pro následné zpracování';

  @override
  String get adminRecordingPostProcessorArgs =>
      'Argumenty následného zpracování';

  @override
  String get adminSaveRecordingNfo => 'Ukládat metadata NFO k nahrávkám';

  @override
  String get adminSaveRecordingImages => 'Ukládat obrázky k nahrávkám';

  @override
  String get adminLiveTvSectionPaths => 'Cesty pro nahrávání';

  @override
  String get adminLiveTvSectionPostProcessing => 'Následné zpracování';

  @override
  String adminSettingsSaveFailed(String error) {
    return 'Nepodařilo se uložit nastavení: $error';
  }

  @override
  String get adminLiveTvLoadFailed =>
      'Nepodařilo se načíst administraci živého televizního vysílání';

  @override
  String get adminTunerDevices => 'Tunerová zařízení';

  @override
  String get adminNoTunerHosts =>
      'Nejsou nakonfigurováni žádní hostitelé tuneru';

  @override
  String get adminGuideProviders => 'Poskytovatelé průvodců';

  @override
  String get adminGuideRefreshStarted => 'Obnova dat programu byla zahájena';

  @override
  String get adminGuideRefreshUnavailable =>
      'Úloha obnovy programu není na tomto serveru k dispozici.';

  @override
  String get adminNoListingProviders =>
      'Nejsou nakonfigurováni žádní poskytovatelé záznamů';

  @override
  String get adminSettingsSaved => 'Nastavení uloženo';

  @override
  String get adminBackupsNotAvailable =>
      'V tomto sestavení serveru nejsou k dispozici zálohy.';

  @override
  String get adminRestoreWarning1 =>
      'Obnovení nahradí VŠECHNA aktuální data serveru daty zálohy.';

  @override
  String get adminRestoreWarning2 =>
      'Aktuální nastavení serveru, uživatelé a data knihovny budou přepsána.';

  @override
  String get adminRestoreWarning3 => 'Server se po obnovení restartuje.';

  @override
  String adminRestoreConfirmMessage(String name) {
    return 'Obnovit zálohu $name nyní?';
  }

  @override
  String get adminBackupsTitle => 'Zálohy';

  @override
  String get adminUnknownDate => 'Neznámé datum';

  @override
  String get adminUnnamedBackup => 'Bezejmenná záloha';

  @override
  String get adminApply => 'Použít';

  @override
  String get adminLogsTitle => 'Protokoly serveru';

  @override
  String get adminLogsNewestFirst => 'Nejnovější první';

  @override
  String get adminLogsOldestFirst => 'Nejstarší první';

  @override
  String get adminLogsJustNow => 'Právě teď';

  @override
  String adminLogsMinutesAgo(int minutes) {
    return 'Před ${minutes}m';
  }

  @override
  String adminLogsHoursAgo(int hours) {
    return 'Před $hours h';
  }

  @override
  String adminLogsDaysAgo(int days) {
    return 'Před ${days}d';
  }

  @override
  String adminLogViewerLoadFailed(String fileName) {
    return 'Nepodařilo se načíst $fileName';
  }

  @override
  String adminLogViewerMatches(int count) {
    return '$count odpovídá';
  }

  @override
  String get adminLogViewerNoMatches => 'Žádné odpovídající řádky';

  @override
  String get adminMetadataEditorTitle => 'Editor metadat';

  @override
  String get adminMetadataIdentify => 'Identifikovat';

  @override
  String get adminMetadataType => 'Typ';

  @override
  String get adminMetadataDetails => 'Podrobnosti';

  @override
  String get adminMetadataExternalIds => 'Externí ID';

  @override
  String get adminMetadataImages => 'Obrázky';

  @override
  String get adminMetadataFieldTitle => 'Název';

  @override
  String get adminMetadataFieldSortTitle => 'Seřadit název';

  @override
  String get adminMetadataFieldOriginalTitle => 'Původní název';

  @override
  String get adminMetadataFieldPremiereDate => 'Datum premiéry (RRRR-MM-DD)';

  @override
  String get adminMetadataFieldEndDate => 'Datum ukončení (RRRR-MM-DD)';

  @override
  String get adminMetadataFieldProductionYear => 'Rok výroby';

  @override
  String get adminMetadataFieldOfficialRating => 'Oficiální hodnocení';

  @override
  String get adminMetadataFieldCommunityRating => 'Hodnocení komunity';

  @override
  String get adminMetadataFieldCriticRating => 'Kritické hodnocení';

  @override
  String get adminMetadataFieldCustomRating => 'Vlastní hodnocení';

  @override
  String get adminMetadataFieldTagline => 'Slogan';

  @override
  String get adminMetadataFieldOverview => 'Přehled';

  @override
  String get adminMetadataFieldDisplayOrder => 'Pořadí zobrazení';

  @override
  String get adminMetadataDisplayOrderAired => 'Podle vysílání';

  @override
  String get adminMetadataDisplayOrderOriginalAirDate =>
      'Původní datum vysílání';

  @override
  String get adminMetadataDisplayOrderAbsolute => 'Absolutní';

  @override
  String get adminMetadataDisplayOrderDvd => 'DVD';

  @override
  String get adminMetadataDisplayOrderDigital => 'Digitálně';

  @override
  String get adminMetadataDisplayOrderStoryArc => 'Dějová linka';

  @override
  String get adminMetadataDisplayOrderProduction => 'Produkční';

  @override
  String get adminMetadataDisplayOrderTv => 'televize';

  @override
  String get adminMetadataDisplayOrderAlternate => 'Alternativní';

  @override
  String get adminMetadataDisplayOrderRegional => 'Regionální';

  @override
  String get adminMetadataDisplayOrderAlternateDvd => 'Alternativní DVD';

  @override
  String get adminMetadataDisplayOrderDateModified => 'Datum úpravy';

  @override
  String get adminMetadataDisplayOrderSortName => 'Název pro řazení';

  @override
  String get adminMetadataDisplayOrderReleaseDate => 'Datum vydání';

  @override
  String get adminMetadataSettings => 'Nastavení metadat';

  @override
  String get adminMetadataDownloadLanguage => 'Preferovaný jazyk pro stahování';

  @override
  String get adminMetadataCountryRegion => 'Země/region';

  @override
  String get adminMetadataInheritHelp =>
      'Ponechte hodnotu Výchozí, aby se nastavení převzalo z nadřazené položky nebo z výchozího nastavení serveru.';

  @override
  String get adminMetadataField3DFormat => '3D formát';

  @override
  String get adminMetadataPersonKindActor => 'Herec';

  @override
  String get adminMetadataPersonKindDirector => 'Režisér';

  @override
  String get adminMetadataPersonKindComposer => 'Skladatel';

  @override
  String get adminMetadataPersonKindWriter => 'Scenárista';

  @override
  String get adminMetadataPersonKindGuestStar => 'Hostující hvězda';

  @override
  String get adminMetadataPersonKindProducer => 'Producent';

  @override
  String get adminMetadataPersonKindConductor => 'Dirigent';

  @override
  String get adminMetadataPersonKindLyricist => 'Textař';

  @override
  String get adminMetadataPersonKindArranger => 'Aranžér';

  @override
  String get adminMetadataPersonKindEngineer => 'Zvukový technik';

  @override
  String get adminMetadataPersonKindMixer => 'Mistr zvuku';

  @override
  String get adminMetadataPersonKindRemixer => 'Autor remixu';

  @override
  String get adminMetadataPersonKindCreator => 'Tvůrce';

  @override
  String get adminMetadataPersonKindArtist => 'Interpret';

  @override
  String get adminMetadataPersonKindAlbumArtist => 'Interpret alba';

  @override
  String get adminMetadataPersonKindAuthor => 'Autor';

  @override
  String get adminMetadataPersonKindIllustrator => 'Ilustrátor';

  @override
  String get adminMetadataPersonKindPenciller => 'Kreslíř';

  @override
  String get adminMetadataPersonKindInker => 'Tušér';

  @override
  String get adminMetadataPersonKindColorist => 'Kolorista';

  @override
  String get adminMetadataPersonKindLetterer => 'Autor letteringu';

  @override
  String get adminMetadataPersonKindCoverArtist => 'Autor obálky';

  @override
  String get adminMetadataPersonKindEditor => 'Editor';

  @override
  String get adminMetadataPersonKindTranslator => 'Překladatel';

  @override
  String get adminMetadataPersonKindNarrator => 'Vypravěč';

  @override
  String get adminMetadataAirDays => 'Dny vysílání';

  @override
  String get adminMetadataLockItem =>
      'Uzamknout tuto položku, aby nedocházelo k dalším změnám metadat';

  @override
  String get adminMetadataEnabledFields => 'Povolená pole';

  @override
  String get adminMetadataEnabledFieldsHelp =>
      'Zrušte zaškrtnutí pole, pokud jej chcete uzamknout a zabránit změně jeho dat.';

  @override
  String get adminMetadataLockFieldName => 'Jméno';

  @override
  String get adminMetadataLockFieldOverview => 'Přehled';

  @override
  String get adminMetadataLockFieldGenres => 'Žánry';

  @override
  String get adminMetadataLockFieldOfficialRating => 'Věkové hodnocení';

  @override
  String get adminMetadataLockFieldCast => 'Lidé';

  @override
  String get adminMetadataLockFieldProductionLocations => 'Místa produkce';

  @override
  String get adminMetadataLockFieldBirthLocation => 'Místo narození';

  @override
  String get adminMetadataLockFieldRuntime => 'Doba běhu';

  @override
  String get adminMetadataLockFieldStudios => 'Studia';

  @override
  String get adminMetadataLockFieldTags => 'Tagy';

  @override
  String get adminMetadataGenres => 'Žánry';

  @override
  String get adminMetadataTags => 'Tagy';

  @override
  String get adminMetadataStudios => 'Studia';

  @override
  String get adminMetadataPeople => 'Lidé';

  @override
  String get adminMetadataAddGenre => 'Přidat žánr';

  @override
  String get adminMetadataAddTag => 'Přidat značku';

  @override
  String get adminMetadataAddStudio => 'Přidat studio';

  @override
  String get adminMetadataAddPerson => 'Přidat osobu';

  @override
  String get adminMetadataEditPerson => 'Upravit osobu';

  @override
  String get adminMetadataRole => 'Role';

  @override
  String get adminMetadataImagePrimary => 'Primární';

  @override
  String get adminMetadataImageBackdrop => 'Pozadí';

  @override
  String get adminMetadataImageLogo => 'Logo';

  @override
  String get adminMetadataImageBanner => 'Prapor';

  @override
  String get adminMetadataImageThumb => 'Palec';

  @override
  String get adminMetadataProvider => 'Poskytovatel';

  @override
  String adminMetadataImageUpdated(String imageType) {
    return 'Obrázek $imageType byl aktualizován';
  }

  @override
  String adminMetadataImageUploaded(String imageType) {
    return 'Obrázek $imageType nahrán';
  }

  @override
  String adminMetadataImageDeleted(String imageType) {
    return 'Obrázek $imageType byl smazán';
  }

  @override
  String adminMetadataImageDownloadFailed(String error) {
    return 'Nepodařilo se stáhnout obrázek: $error';
  }

  @override
  String get adminMetadataImageReadFailed =>
      'Vybraný obrázek se nepodařilo přečíst';

  @override
  String adminMetadataImageUploadFailed(String error) {
    return 'Nepodařilo se nahrát obrázek: $error';
  }

  @override
  String adminMetadataDeleteImageTitle(String imageType) {
    return 'Smazat obrázek $imageType';
  }

  @override
  String get adminMetadataDeleteImageContent =>
      'Tím se odstraní aktuální obrázek z položky.';

  @override
  String adminMetadataImageDeleteFailed(String error) {
    return 'Nepodařilo se smazat obrázek: $error';
  }

  @override
  String adminMetadataChooseImage(String imageType) {
    return 'Vyberte obrázek $imageType';
  }

  @override
  String get adminMetadataUpload => 'Nahrát';

  @override
  String get adminMetadataUpdate => 'Aktualizovat';

  @override
  String get adminMetadataRemoteImage => 'Vzdálený obraz';

  @override
  String get adminPluginsInstalled => 'Instalováno';

  @override
  String get adminPluginsCatalog => 'Katalog';

  @override
  String get adminPluginsActive => 'Aktivní';

  @override
  String get adminPluginsRestart => 'Restartujte';

  @override
  String get adminPluginsRestartRequired => 'Vyžaduje restart';

  @override
  String get adminPluginsNoSearchResults =>
      'Vašemu vyhledávání neodpovídají žádné pluginy';

  @override
  String get adminPluginsNoneInstalled => 'Nejsou nainstalovány žádné pluginy';

  @override
  String get adminPluginsNoneActive => 'Žádné aktivní pluginy';

  @override
  String get adminPluginsNoneRequireRestart =>
      'Žádné pluginy nevyžadují restart serveru';

  @override
  String adminPluginsUpdateAvailable(String version) {
    return 'Dostupná aktualizace: v$version';
  }

  @override
  String get adminPluginsUpdateAvailableGeneric => 'Aktualizace k dispozici';

  @override
  String get adminPluginsPendingRemoval => 'Čeká na odstranění po restartu';

  @override
  String get adminPluginsChangesPending => 'Změny čekající na restart';

  @override
  String get adminPluginsEnable => 'Umožnit';

  @override
  String get adminPluginsDisable => 'Zakázat';

  @override
  String get adminPluginsInstallUpdate => 'Nainstalujte aktualizaci';

  @override
  String adminPluginsInstallUpdateVersioned(String version) {
    return 'Nainstalovat aktualizaci (v$version)';
  }

  @override
  String get adminPluginsCatalogNoSearchResults =>
      'Vašemu hledání neodpovídají žádné balíčky';

  @override
  String get adminPluginsCatalogEmpty => 'Nejsou k dispozici žádné balíčky';

  @override
  String adminPluginsInstalling(String name) {
    return '\"$name\" se instaluje...';
  }

  @override
  String get adminPluginDetailExperimental => 'Experimentální integrace';

  @override
  String get adminPluginDetailExperimentalContent =>
      'Integrace nastavení pluginu je stále experimentální. Některá pole nebo rozvržení se ještě nemusí správně vykreslit.';

  @override
  String get adminPluginDetailToggle404 =>
      'Plugin se nepodařilo přepnout. Server nemohl najít tuto verzi pluginu. Zkuste aktualizovat pluginy a zkuste to znovu.';

  @override
  String get adminPluginDetailToggleDioError =>
      'Plugin se nepodařilo přepnout. Podrobnosti naleznete v protokolech serveru.';

  @override
  String adminPluginDetailSettingsTitle(String name) {
    return '$name Nastavení';
  }

  @override
  String get adminPluginDetailDetails => 'Podrobnosti';

  @override
  String get adminPluginDetailDeveloper => 'Vývojář';

  @override
  String get adminPluginDetailRepository => 'Úložiště';

  @override
  String get adminPluginDetailBundled => 'Sbalený';

  @override
  String get adminPluginDetailEnablePlugin => 'Povolit plugin';

  @override
  String get adminPluginDetailRestartRequired =>
      'Změny se projeví až po restartování serveru.';

  @override
  String get adminPluginDetailRemovalPending =>
      'Tento plugin bude odstraněn po restartu serveru.';

  @override
  String get adminPluginDetailMalfunctioned =>
      'Tento plugin nefunguje správně a nemusí fungovat správně.';

  @override
  String get adminPluginDetailNotSupported =>
      'Tento plugin není podporován aktuální verzí serveru.';

  @override
  String get adminPluginDetailSuperseded =>
      'Tento plugin byl nahrazen novější verzí.';

  @override
  String adminReposLoadFailed(String error) {
    return 'Nepodařilo se načíst úložiště: $error';
  }

  @override
  String get adminReposRemoveTitle => 'Odebrat úložiště';

  @override
  String adminReposRemoveConfirm(String name) {
    return 'Opravdu chcete odstranit \"$name\"?';
  }

  @override
  String get adminReposRemove => 'Odebrat';

  @override
  String adminReposSaveFailed(String error) {
    return 'Nepodařilo se uložit úložiště: $error';
  }

  @override
  String get adminReposEmpty => 'Nejsou nakonfigurována žádná úložiště';

  @override
  String get adminReposEmptySubtitle =>
      'Chcete-li procházet dostupné pluginy, přidejte úložiště';

  @override
  String get adminReposUnnamed => '(nejmenovaný)';

  @override
  String get adminReposEditTitle => 'Upravit úložiště';

  @override
  String get adminReposAddTitle => 'Přidat úložiště';

  @override
  String get adminReposUrl => 'Adresa URL úložiště';

  @override
  String get adminReposNameHint => 'např. Jellyfin Stabilní';

  @override
  String get adminPluginSettingsInvalidUrl => 'Neplatná adresa URL';

  @override
  String get adminGeneralSettingsTitle => 'Obecná nastavení';

  @override
  String get adminGeneralMetadataLanguage => 'Preferovaný jazyk metadat';

  @override
  String get adminGeneralMetadataLanguageHint => 'např. en, de, fr';

  @override
  String get adminGeneralMetadataCountry => 'Preferovaná země metadat';

  @override
  String get adminGeneralMetadataCountryHint => 'např. USA, DE, FR';

  @override
  String get adminGeneralLibraryScanConcurrency =>
      'Souběžnost skenování knihovny';

  @override
  String get adminGeneralImageEncodingLimit =>
      'Limit paralelního kódování obrazu';

  @override
  String get adminUnknownError => 'Neznámá chyba';

  @override
  String get adminBrowse => 'Prohlížet';

  @override
  String get adminCloseBrowser => 'Zavřete prohlížeč';

  @override
  String get adminNetworkingTitle => 'vytváření sítí';

  @override
  String get adminNetworkingRestartWarning =>
      'Změny nastavení sítě mohou vyžadovat restart serveru.';

  @override
  String get adminNetworkingEnableHttps => 'Povolit HTTPS';

  @override
  String get adminNetworkingAddressHint => 'např. 192.168.1.0/24';

  @override
  String get adminNetworkingKnownProxies => 'Známí proxy';

  @override
  String get adminNetworkingProxyHint => 'např. 10.0.0.1';

  @override
  String get adminNetworkingWhitelist => 'Seznam povolených';

  @override
  String get adminNetworkingBlacklist => 'Černá listina';

  @override
  String get adminNetworkingAddEntry => 'Přidat záznam';

  @override
  String get adminBrandingTitle => 'Vzhled značky';

  @override
  String get adminBrandingLoginDisclaimer =>
      'Zřeknutí se odpovědnosti za přihlášení';

  @override
  String get adminBrandingLoginDisclaimerHint =>
      'HTML zobrazené pod přihlašovacím formulářem';

  @override
  String get adminBrandingCustomCss => 'Vlastní CSS';

  @override
  String get adminBrandingCustomCssHint =>
      'Vlastní CSS aplikované na webové rozhraní';

  @override
  String get adminBrandingEnableSplash => 'Povolit úvodní obrazovku';

  @override
  String get adminBrandingSplashUpload => 'Nahrát obrázek';

  @override
  String get adminBrandingSplashUploaded =>
      'Úvodní obrazovka byla aktualizována';

  @override
  String get adminBrandingSplashUploadFailed =>
      'Nahrání úvodní obrazovky se nezdařilo';

  @override
  String get adminBrandingSplashDeleted => 'Úvodní obrazovka byla odebrána';

  @override
  String get adminBrandingNoSplash => 'Žádná vlastní úvodní obrazovka';

  @override
  String get adminPlaybackHwAccel => 'Hardwarová akcelerace';

  @override
  String get adminPlaybackHwAccelLabel => 'Hardwarová akcelerace';

  @override
  String get adminPlaybackEnableHwEncoding => 'Povolit hardwarové kódování';

  @override
  String get adminPlaybackQsvDevice => 'Zařízení QSV';

  @override
  String get adminPlaybackEnhancedNvdec => 'Zapnout vylepšený dekodér NVDEC';

  @override
  String get adminPlaybackPreferNativeDecoder =>
      'Upřednostnit nativní hardwarový dekodér systému';

  @override
  String get adminPlaybackColorDepth10Hevc => '10bitové dekódování HEVC';

  @override
  String get adminPlaybackColorDepth10Vp9 => '10bitové dekódování VP9';

  @override
  String get adminPlaybackColorDepth10HevcRext =>
      '8/10bitové dekódování HEVC RExt';

  @override
  String get adminPlaybackColorDepth12HevcRext =>
      '12bitové dekódování HEVC RExt';

  @override
  String get adminPlaybackHwEncodingSection => 'Hardwarové kódování';

  @override
  String get adminPlaybackAllowHevcEncoding => 'Povolit kódování HEVC';

  @override
  String get adminPlaybackAllowAv1Encoding => 'Povolit kódování AV1';

  @override
  String get adminPlaybackIntelLowPowerH264 =>
      'Zapnout nízkopříkonový kodér Intel H.264';

  @override
  String get adminPlaybackIntelLowPowerHevc =>
      'Zapnout nízkopříkonový kodér Intel HEVC';

  @override
  String get adminPlaybackToneMapping => 'Mapování tónů';

  @override
  String get adminPlaybackEnableTonemapping => 'Zapnout mapování tónů';

  @override
  String get adminPlaybackEnableVppTonemapping => 'Zapnout mapování tónů VPP';

  @override
  String get adminPlaybackEnableVtTonemapping =>
      'Zapnout mapování tónů VideoToolbox';

  @override
  String get adminPlaybackTonemappingAlgorithm => 'Algoritmus mapování tónů';

  @override
  String get adminPlaybackTonemappingMode => 'Režim mapování tónů';

  @override
  String get adminPlaybackTonemappingRange => 'Rozsah mapování tónů';

  @override
  String get adminPlaybackTonemappingDesat => 'Desaturace mapování tónů';

  @override
  String get adminPlaybackTonemappingPeak => 'Špička mapování tónů';

  @override
  String get adminPlaybackTonemappingParam => 'Parametr mapování tónů';

  @override
  String get adminPlaybackVppTonemappingBrightness => 'Jas mapování tónů VPP';

  @override
  String get adminPlaybackVppTonemappingContrast =>
      'Kontrast mapování tónů VPP';

  @override
  String get adminPlaybackEncoderPreset => 'Předvolba kodéru';

  @override
  String get adminPlaybackH264Crf => 'CRF kódování H.264';

  @override
  String get adminPlaybackH265Crf => 'CRF kódování H.265 (HEVC)';

  @override
  String get adminPlaybackDeinterlaceMethod => 'Metoda odstranění prokládání';

  @override
  String get adminPlaybackDeinterlaceDoubleRate =>
      'Zdvojnásobit snímkovou frekvenci při odstranění prokládání';

  @override
  String get adminPlaybackAudioSection => 'Zvuk';

  @override
  String get adminPlaybackEnableAudioVbr => 'Zapnout kódování zvuku s VBR';

  @override
  String get adminPlaybackDownmixBoost => 'Zesílení při downmixu zvuku';

  @override
  String get adminPlaybackDownmixAlgorithm => 'Algoritmus downmixu do sterea';

  @override
  String get adminPlaybackMaxMuxingQueue =>
      'Maximální velikost fronty muxování';

  @override
  String get adminPlaybackAutoOption => 'Automaticky';

  @override
  String get adminPlaybackEncoding => 'Kódování';

  @override
  String get adminPlaybackEncodingThreads => 'Kódování vláken';

  @override
  String get adminPlaybackFallbackFont => 'Povolit záložní písmo';

  @override
  String get adminPlaybackFallbackFontPath => 'Cesta záložního písma';

  @override
  String get adminPlaybackStreaming => 'Streamování';

  @override
  String get adminResumeVideo => 'Video';

  @override
  String get adminResumeAudiobooks => 'Audioknihy';

  @override
  String get adminStreamingBitrateLimit =>
      'Limit datového toku vzdáleného klienta (Mb/s)';

  @override
  String get adminStreamingBitrateLimitHint =>
      'Ponechte prázdné nebo 0 pro neomezené';

  @override
  String get adminTrickplayHwAccel => 'Povolit hardwarovou akceleraci';

  @override
  String get adminTrickplayHwEncoding => 'Povolit hardwarové kódování';

  @override
  String get adminTrickplayKeyFrameOnly =>
      'Povolit pouze extrakci klíčového snímku';

  @override
  String get adminTrickplayKeyFrameOnlySubtitle =>
      'Rychlejší, ale nižší přesnost';

  @override
  String get adminTrickplayNonBlocking => 'Neblokování';

  @override
  String get adminTrickplayBlocking => 'Blokování';

  @override
  String get adminTrickplayPriorityHigh => 'Vysoký';

  @override
  String get adminTrickplayPriorityAboveNormal => 'Nad normálem';

  @override
  String get adminTrickplayPriorityNormal => 'Normální';

  @override
  String get adminTrickplayPriorityBelowNormal => 'Pod normální';

  @override
  String get adminTrickplayPriorityIdle => 'Líný';

  @override
  String get adminTrickplayImageSettings => 'Nastavení obrazu';

  @override
  String get adminTrickplayInterval => 'Interval (ms)';

  @override
  String get adminTrickplayIntervalSubtitle => 'Jak často snímat snímky';

  @override
  String get adminTrickplayWidthResolutionsHint =>
      'Šířky pixelů oddělené čárkami (např. 320)';

  @override
  String get adminTrickplayQuality => 'Kvalitní';

  @override
  String get adminTrickplayQScale => 'Stupnice kvality';

  @override
  String get adminTrickplayQScaleSubtitle =>
      'Nižší hodnoty = lepší kvalita, větší soubory';

  @override
  String get adminTrickplayJpegQuality => 'JPEG kvalita';

  @override
  String get adminTrickplayProcessing => 'Zpracování';

  @override
  String get adminTasksEmpty => 'Nebyly nalezeny žádné naplánované úkoly';

  @override
  String get adminTasksNoFilterMatch =>
      'Žádné úkoly neodpovídají aktuálnímu filtru';

  @override
  String get adminTaskCancelling => 'Rušení...';

  @override
  String get adminTaskRunning => 'Běh...';

  @override
  String get adminTaskNeverRun => 'Nikdy neutíkej';

  @override
  String get adminTaskStop => 'Zastavit';

  @override
  String get adminRunningTasks => 'Běžící úlohy';

  @override
  String get adminTaskRun => 'Běh';

  @override
  String get adminTaskDetailLastExecution => 'Poslední exekuce';

  @override
  String get adminTaskDetailStarted => 'Zahájeno';

  @override
  String get adminTaskDetailEnded => 'Skončilo';

  @override
  String get adminTaskDetailDuration => 'Trvání';

  @override
  String get adminTaskDetailErrorLabel => 'Chyba:';

  @override
  String adminTaskTriggerDaily(String time) {
    return 'Denně na $time';
  }

  @override
  String adminTaskTriggerWeekly(String day, String time) {
    return 'Každý $day na $time';
  }

  @override
  String get adminTaskTriggerStartup => 'Při spuštění aplikace';

  @override
  String get adminTaskTriggerTypeDaily => 'Denní';

  @override
  String get adminTaskTriggerTypeWeekly => 'Týdně';

  @override
  String get adminTaskTriggerTypeInterval => 'V intervalu';

  @override
  String get adminTaskTriggerIntervalLabel => 'Interval';

  @override
  String get adminTaskTriggerEveryHour => 'Každou hodinu';

  @override
  String adminTaskTriggerHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hodin',
      many: '$count hodiny',
      few: '$count hodiny',
      one: '1 hodina',
    );
    return '$_temp0';
  }

  @override
  String get adminTaskTriggerTime => 'Čas';

  @override
  String get adminActivityJustNow => 'Právě teď';

  @override
  String get adminActivityLastHour => 'Poslední hodina';

  @override
  String get adminActivityToday => 'Dnes';

  @override
  String get adminActivityYesterday => 'Včera';

  @override
  String get adminActivityOlder => 'Starší';

  @override
  String adminActivityDaysAgo(int days) {
    return 'Před ${days}d';
  }

  @override
  String adminActivityHoursAgo(int hours) {
    return 'Před $hours h';
  }

  @override
  String adminActivityMinutesAgo(int minutes) {
    return 'Před ${minutes}m';
  }

  @override
  String get adminActivityNow => 'teď';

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
      'Nakonfigurujte generování obrázků trickplay pro náhledy náhledů.';

  @override
  String get adminNetworkingPublicHttpsPort => 'Veřejný port HTTPS';

  @override
  String get adminNetworkingBaseUrl => 'Základní URL';

  @override
  String get adminNetworkingBaseUrlHint => 'např. /jellyfin';

  @override
  String get adminNetworkingPublicHttpPort => 'Veřejný port HTTP';

  @override
  String get adminNetworkingRequireHttps => 'Vyžadovat HTTPS';

  @override
  String get adminNetworkingRequireHttpsHint =>
      'Přesměrovat všechny vzdálené požadavky na HTTPS. Nemá účinek, pokud server nemá platný certifikát.';

  @override
  String get adminNetworkingCertPassword => 'Heslo certifikátu';

  @override
  String get adminNetworkingEnableIpv4 => 'Zapnout IPv4';

  @override
  String get adminNetworkingEnableIpv6 => 'Zapnout IPv6';

  @override
  String get adminNetworkingLocalSubnets => 'Sítě LAN';

  @override
  String get adminNetworkingRemoteIpFilterLabel => 'Vzdálený IP filtr';

  @override
  String get adminPlaybackVaapiDevice => 'zařízení VA-API';

  @override
  String get adminPlaybackAutomatic => '0 = automaticky';

  @override
  String get adminPlaybackTranscodeTempPath => 'Překódovací temp cesta';

  @override
  String get adminPlaybackSegmentDeletion => 'Povolit smazání segmentu';

  @override
  String get adminPlaybackSegmentKeep => 'Uchování segmentu (v sekundách)';

  @override
  String get adminPlaybackThrottleBuffering => 'Vyrovnávací paměť plynu';

  @override
  String get adminPlaybackThrottleDelay => 'Prodleva omezení (sekundy)';

  @override
  String get adminPlaybackEnableSubtitleExtraction =>
      'Povolit průběžnou extrakci titulků';

  @override
  String get adminResumeMinPct => 'Minimální procento obnovení';

  @override
  String get adminResumeMinPctSubtitle =>
      'Obsah musí být přehrán přes toto procento, aby se uložil postup';

  @override
  String get adminResumeMaxPct => 'Maximální procento obnovení';

  @override
  String get adminResumeMaxPctSubtitle =>
      'Po tomto procentu se obsah považuje za plně přehraný';

  @override
  String get adminResumeMinDuration => 'Minimální doba obnovení (sekundy)';

  @override
  String get adminResumeMinDurationSubtitle =>
      'Položky kratší než toto nelze obnovit';

  @override
  String get adminTrickplayScanBehavior => 'Chování skenování';

  @override
  String get adminTrickplayProcessPriority => 'Priorita procesu';

  @override
  String get adminTrickplayTileWidth => 'Šířka dlaždice';

  @override
  String get adminTrickplayTileHeight => 'Výška dlaždice';

  @override
  String get adminTrickplayProcessThreads => 'Procesní vlákna';

  @override
  String get adminTrickplayWidthResolutions => 'Rozlišení šířky';

  @override
  String get adminMetadataDefault => 'Výchozí';

  @override
  String get adminMetadataContentTypeUpdated => 'Typ obsahu byl aktualizován';

  @override
  String adminMetadataContentTypeFailed(String error) {
    return 'Nepodařilo se aktualizovat typ obsahu: $error';
  }

  @override
  String get adminGeneralSlowResponseThreshold => 'Práh pomalé odezvy (ms)';

  @override
  String get adminGeneralEnableSlowResponse =>
      'Zapnout upozornění na pomalé odezvy';

  @override
  String get adminGeneralQuickConnect => 'Zapnout Quick Connect';

  @override
  String get adminGeneralSectionServer => 'Server';

  @override
  String get adminGeneralSectionMetadata => 'Metadata';

  @override
  String get adminGeneralSectionPaths => 'Cesty';

  @override
  String get adminGeneralSectionPerformance => 'Výkon';

  @override
  String get adminGeneralCachePath => 'Cesta keš';

  @override
  String get adminGeneralMetadataPath => 'Cesta metadat';

  @override
  String get adminGeneralServerName => 'Název serveru';

  @override
  String get adminGeneralDisplayLanguage => 'Preferovaný jazyk zobrazení';

  @override
  String get adminSettingsLoadFailed => 'Nastavení se nepodařilo načíst';

  @override
  String adminChannelMappingsUpdateFailed(String error) {
    return 'Aktualizace mapování se nezdařila: $error';
  }

  @override
  String adminTimeLimitDuration(String duration) {
    return 'Časový limit: $duration';
  }

  @override
  String get folders => 'Složky';

  @override
  String get libraries => 'Knihovny';

  @override
  String get syncPlay => 'SyncPlay';

  @override
  String get syncPlayDisabledTitle => 'SyncPlay zakázáno';

  @override
  String get syncPlayDisabledMessage =>
      'Chcete-li používat synchronizované přehrávání, povolte v Nastavení SyncPlay.';

  @override
  String get syncPlayServerUnsupportedTitle => 'Server není podporován';

  @override
  String get syncPlayServerUnsupportedMessage =>
      'SyncPlay vyžaduje server Jellyfin. Aktuální server to nepodporuje.';

  @override
  String get syncPlayGroupFallbackName => 'Skupina SyncPlay';

  @override
  String get syncPlayGroupTooltip => 'skupina SyncPlay';

  @override
  String syncPlayParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# účastníků',
      many: '# účastníka',
      few: '# účastníci',
      one: '# účastník',
    );
    return '$_temp0';
  }

  @override
  String get syncPlayIgnoreWait => 'Ignorujte čekání';

  @override
  String get syncPlayIgnoreWaitSubtitle =>
      'Během načítání tohoto zařízení do vyrovnávací paměti nezdržujte skupinu';

  @override
  String get syncPlayContinueLocallyNoWait =>
      'Pokračujte lokálně bez čekání na pomalé členy';

  @override
  String get syncPlayRepeat => 'Opakovat';

  @override
  String get syncPlayRepeatSubtitle =>
      'Opakovat jednu položku nebo celou frontu';

  @override
  String get syncPlayRepeatOne => 'Jeden';

  @override
  String get syncPlayShuffleSubtitle => 'Přehrát frontu v pořadí nebo náhodně';

  @override
  String get syncPlayShuffleModeShuffled => 'Zamícháno';

  @override
  String get syncPlayShuffleModeSorted => 'Seřazeno';

  @override
  String get syncPlayParticipantYou => 'Vy';

  @override
  String syncPlayGroupSubtitle(String participants, String detail) {
    return '$participants · $detail';
  }

  @override
  String get syncPlayNothingQueued => 'zatím nic ve frontě';

  @override
  String get syncPlayOthersCanJoinHint =>
      'Ostatní se mohou připojit ze své obrazovky SyncPlay, dokud tato skupina existuje.';

  @override
  String get syncPlaySyncCurrentQueue =>
      'Synchronizovat aktuální frontu přehrávání';

  @override
  String get syncPlaySyncCurrentQueueSubtitle =>
      'Nahraďte skupinovou frontu tím, co se přehrává lokálně';

  @override
  String get syncPlayLeaveGroup => 'Opustit skupinu';

  @override
  String get syncPlayGroupQueue => 'Skupinová fronta';

  @override
  String syncPlayQueueItemFallback(int index) {
    return 'Položka $index';
  }

  @override
  String get syncPlayPlayNow => 'Hrajte nyní';

  @override
  String get syncPlayCreateNewGroup => 'Vytvořte novou skupinu';

  @override
  String get syncPlayCreateGroupSubtitle =>
      'Sledujte společně se všemi, kdo se připojí';

  @override
  String get syncPlayGroupName => 'Název skupiny';

  @override
  String get syncPlayDefaultGroupName => 'Moje skupina SyncPlay';

  @override
  String get syncPlayCreateGroup => 'Vytvořit skupinu';

  @override
  String get syncPlayAvailableGroups => 'Dostupné skupiny';

  @override
  String syncPlayAvailableGroupsCount(int count) {
    return 'Dostupné skupiny · $count';
  }

  @override
  String get syncPlayNoGroupsAvailable => 'Nejsou k dispozici žádné skupiny';

  @override
  String get syncPlayNoGroupsAvailableHint =>
      'Skupiny, které na tomto serveru vytvoří ostatní, se zobrazí zde.';

  @override
  String get syncPlayJoinGroupQuestion => 'Připojit se ke skupině SyncPlay?';

  @override
  String get syncPlayJoinGroupWarning =>
      'Připojení ke skupině SyncPlay může nahradit vaši aktuální frontu přehrávání. Pokračovat?';

  @override
  String get syncPlayJoinReplacesQueueNote =>
      'Připojení ke skupině může nahradit vaši aktuální frontu přehrávání.';

  @override
  String get syncPlayJoin => 'Připojte se';

  @override
  String get syncPlayStateIdle => 'Líný';

  @override
  String get syncPlayStateWaiting => 'Čekání';

  @override
  String get syncPlayStatePaused => 'Pozastaveno';

  @override
  String get syncPlayStatePlaying => 'Hraní';

  @override
  String syncPlayUserJoinedGroup(String userName) {
    return '$userName se připojil ke skupině SyncPlay';
  }

  @override
  String syncPlayUserLeftGroup(String userName) {
    return '$userName opustila skupina SyncPlay';
  }

  @override
  String get syncPlayAccessDeniedTitle => 'Přístup k SyncPlay odepřen';

  @override
  String get syncPlayAccessDeniedMessage =>
      'Nemáte přístup k jedné nebo více položkám v této skupině SyncPlay. Požádejte vlastníka skupiny, aby ověřil oprávnění knihovny nebo zvolil jinou frontu.';

  @override
  String syncPlaySyncingPlaybackToGroup(String groupName) {
    return 'Synchronizace přehrávání s $groupName';
  }

  @override
  String get voiceSearchUnavailable => 'Hlasové vyhledávání není k dispozici.';

  @override
  String get dolbyVisionDirectPlayFailedTitle =>
      'Přímé přehrávání Dolby Vision se nezdařilo';

  @override
  String get dolbyVisionDirectPlayFailedMessage =>
      'Přímé přehrávání tohoto streamu Dolby Vision se nepodařilo spustit. Zkusit znovu pomocí překódování serveru?';

  @override
  String get retryWithTranscode => 'Zkuste to znovu s překódováním';

  @override
  String get dolbyVisionNotSupportedTitle => 'Dolby Vision není podporováno';

  @override
  String get dolbyVisionNotSupportedMessage =>
      'Toto zařízení nedokáže přímo dekódovat obsah Dolby Vision. Použijte záložní HDR10 nebo požádejte o překódování serveru.';

  @override
  String get rememberMyChoice => 'Zapamatuj si mou volbu';

  @override
  String get playHdr10Fallback => 'Přehrajte záložní verzi HDR10';

  @override
  String get requestTranscode => 'Požádat o překódování';

  @override
  String integrationRowsDiscoveredCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'nalezeno # řádků',
      many: 'nalezeno # řádku',
      few: 'nalezeny # řádky',
      one: 'nalezen # řádek',
    );
    return '$_temp0';
  }

  @override
  String get seeAll => 'Zobrazit vše';

  @override
  String get noItems => 'Žádné položky';

  @override
  String get switchUser => 'Přepnout uživatele';

  @override
  String get remoteControl => 'Dálkové ovládání';

  @override
  String get mediaBarLoading => 'Načítání lišty médií...';

  @override
  String get mediaBarError => 'Panel médií se nepodařilo načíst';

  @override
  String get offlineServerUnavailable =>
      'Připojeno k internetu, ale aktuální server je nedostupný.';

  @override
  String get offlineNoInternet =>
      'Jste offline. K dispozici je pouze stažený obsah.';

  @override
  String get offlineFileNotAvailable => 'Soubor není k dispozici';

  @override
  String get offlineSwitchServer => 'Přepnout server';

  @override
  String get offlineSavedMedia => 'Uložená média';

  @override
  String get offlineBannerTitle => 'Jste offline';

  @override
  String get offlineBannerSubtitle => 'Zobrazujeme vaše stažené položky';

  @override
  String get serverUnreachableBannerTitle => 'Nelze se připojit k serveru';

  @override
  String get serverUnreachableBannerSubtitle =>
      'Do jeho obnovení se přehrává ze stažených položek';

  @override
  String get castGoogleCast => 'Google Cast';

  @override
  String get castAirPlay => 'AirPlay';

  @override
  String get castDlna => 'DLNA';

  @override
  String get castRemotePlayback => 'Vzdálené přehrávání';

  @override
  String castControlFailed(String error) {
    return 'Kontrola odesílání selhala: $error';
  }

  @override
  String castKindControls(String kind) {
    return '$kind Ovládací prvky';
  }

  @override
  String get castDeviceVolume => 'Hlasitost zařízení';

  @override
  String get castVolumeUnavailable => 'Není k dispozici';

  @override
  String castStopKind(String kind) {
    return 'Zastavit $kind';
  }

  @override
  String get audioLabel => 'Zvuk';

  @override
  String get subtitlesLabel => 'titulky';

  @override
  String get pinConfirmTitle => 'Potvrďte PIN';

  @override
  String get pinSetTitle => 'Nastavte PIN';

  @override
  String get pinEnterTitle => 'Zadejte PIN';

  @override
  String get pinReenterToConfirm => 'Pro potvrzení znovu zadejte svůj PIN';

  @override
  String pinEnterNDigit(int length) {
    return 'Zadejte $length-místný PIN';
  }

  @override
  String pinEnterYourNDigit(int length) {
    return 'Zadejte svůj $length-místný PIN';
  }

  @override
  String get kidsMode => 'Dětský režim';

  @override
  String get kidsModeSubtitle =>
      'Zjednodušit aplikaci a uzamknout její opuštění pomocí PIN';

  @override
  String get kidsModeExit => 'Ukončit dětský režim';

  @override
  String get kidsModeExitSubtitle =>
      'Zadejte PIN pro obnovení plné verze aplikace';

  @override
  String get kidsModeNoPin =>
      'Na tomto zařízení není nastaven žádný PIN pro dětský režim, takže dětský režim zůstává zapnutý. Vypnete ho vymazáním dat aplikace.';

  @override
  String get kidsShowsTitle => 'Moje seriály';

  @override
  String get kidsShowsSayIt => 'Říct to';

  @override
  String get kidsShowsSpellIt => 'Vyhláskovat';

  @override
  String get kidsShowsEmpty => 'Zatím tu nejsou žádné seriály';

  @override
  String get kidsSpellPickLetter => 'Vybrat písmeno';

  @override
  String kidsSpellNoMatch(String letters) {
    return 'Nic s názvem „$letters“';
  }

  @override
  String get kidsSpellTryAnother =>
      'Zkusit jiné písmeno nebo si vybrat z těchto';

  @override
  String get kidsMoviesTitle => 'Moje filmy';

  @override
  String get kidsMoviesEmpty => 'Zatím tu nejsou žádné filmy';

  @override
  String get kidsGamesTitle => 'Moje hry';

  @override
  String get kidsGamesEmpty => 'Zatím tu nejsou žádné hry';

  @override
  String kidsHomeGreeting(String name) {
    return 'Ahoj, $name!';
  }

  @override
  String kidsModeAsk(String names) {
    return 'Zeptat se: $names';
  }

  @override
  String get kidsModeAskSubtitle =>
      'Pošle jim žádost o vypnutí dětského režimu';

  @override
  String kidsModeAskOr(String first, String last) {
    return '$first nebo $last';
  }

  @override
  String kidsModeAskWaiting(String names) {
    return 'Čekáme na odpověď ($names)';
  }

  @override
  String kidsModeAskYes(String title) {
    return '$title říká ano';
  }

  @override
  String kidsModeAskNo(String title) {
    return '$title říká, že teď ne';
  }

  @override
  String get kidsModeAskEnded =>
      'Nikdo neodpověděl. Můžete se zeptat znovu později.';

  @override
  String get kidsModeAskFailed =>
      'Zprávu se nepodařilo odeslat. Zkuste to znovu.';

  @override
  String kidsAskTitle(String name) {
    return '$name chce ukončit dětský režim';
  }

  @override
  String kidsAskBody(String name) {
    return 'Schválením vypnete dětský režim na zařízení, které používá $name.';
  }

  @override
  String kidsAskApproved(String name) {
    return 'Dětský režim se pro uživatele $name vypíná';
  }

  @override
  String kidsAskDenied(String name) {
    return 'Dětský režim zůstává pro uživatele $name zapnutý';
  }

  @override
  String kidsAskAlreadyAnswered(String title) {
    return '$title: žádost už byla vyřízena';
  }

  @override
  String get kidsAskGone => 'Tato žádost už skončila';

  @override
  String get kidsAskInKidsMode =>
      'Toto zařízení je v dětském režimu, takže dospělý musí odpovědět na svém zařízení.';

  @override
  String kidsModePinToSwitchUser(String name) {
    return 'Zadejte PIN dětského režimu pro přepnutí na uživatele $name';
  }

  @override
  String get kidsPlayerWords => 'Slova na obrazovce';

  @override
  String get kidsPlayerAlmostDone => 'Skoro hotovo!';

  @override
  String get pinIncorrect => 'Nesprávný PIN';

  @override
  String pinTryAgainIn(String wait) {
    return 'Příliš mnoho pokusů. Zkuste to znovu za $wait.';
  }

  @override
  String get pinMismatch => 'Kódy PIN se neshodují';

  @override
  String get pinForgot => 'Zapomněli jste PIN?';

  @override
  String get pinClear => 'Vymazat';

  @override
  String get pinBackspace => 'Backspace';

  @override
  String get quickConnectAuthorized => 'Požadavek Quick Connect byl schválen.';

  @override
  String get quickConnectInvalidOrExpired =>
      'Kód Quick Connect je neplatný nebo jeho platnost vypršela.';

  @override
  String get quickConnectNotSupported =>
      'Quick Connect není na tomto serveru podporován.';

  @override
  String get quickConnectAuthorizeFailed =>
      'Nepodařilo se autorizovat kód Quick Connect.';

  @override
  String get quickConnectDisabled =>
      'Quick Connect je na tomto serveru zakázán.';

  @override
  String get quickConnectForbidden =>
      'Váš účet nemůže autorizovat tento požadavek Quick Connect.';

  @override
  String get quickConnectNotFound =>
      'Kód Quick Connect nebyl nalezen. Zkuste nový kód.';

  @override
  String quickConnectFailedWithMessage(String message) {
    return 'Quick Connect se nezdařil: $message';
  }

  @override
  String get quickConnectEnterCode => 'Zadejte kód';

  @override
  String get quickConnectAuthorize => 'Povolit';

  @override
  String remoteCommandFailed(String error) {
    return 'Příkaz se nezdařil: $error';
  }

  @override
  String get remoteControlTitle => 'Dálkové ovládání';

  @override
  String get remoteFailedToLoadSessions => 'Načtení relací se nezdařilo';

  @override
  String get remoteNoSessions => 'Žádné ovladatelné relace';

  @override
  String get remoteStartPlayback => 'Spusťte přehrávání na jiném zařízení';

  @override
  String get unknownUser => 'Neznámý';

  @override
  String get unknownItem => 'Neznámý';

  @override
  String get remoteNothingPlaying => 'V této relaci se nic nehraje';

  @override
  String get castingStarted => 'Odesílání bylo zahájeno na vybraném zařízení';

  @override
  String castingFailed(String error) {
    return 'Nepodařilo se zahájit odesílání: $error';
  }

  @override
  String get noRemoteDevices =>
      'Nejsou k dispozici žádná zařízení pro vzdálené přehrávání.';

  @override
  String get noRemoteDevicesIos =>
      'Nejsou k dispozici žádná zařízení pro vzdálené přehrávání.\n\nNa iOS mohou být cíle AirPlay v simulátoru nedostupné.';

  @override
  String get trackActionPlayNext => 'Přehrát jako další';

  @override
  String get trackActionViewDetails => 'Zobrazit podrobnosti';

  @override
  String get trackActionAddToQueue => 'Přidat do fronty';

  @override
  String get trackActionAddToPlaylist => 'Přidat do seznamu skladeb';

  @override
  String get trackActionCancelDownload => 'Zrušit stahování';

  @override
  String get trackActionDeleteFromPlaylist => 'Smazat ze seznamu skladeb';

  @override
  String get trackActionMoveUp => 'Posunout nahoru';

  @override
  String get trackActionMoveDown => 'Přesunout dolů';

  @override
  String get trackActionRemoveFromFavorites => 'Odebrat z oblíbených';

  @override
  String get trackActionAddToFavorites => 'Přidat k oblíbeným';

  @override
  String get trackActionGoToAlbum => 'Přejděte do alba';

  @override
  String get trackActionGoToArtist => 'Přejděte na Umělce';

  @override
  String trackActionDownloading(String name) {
    return 'Stahování $name...';
  }

  @override
  String get trackActionDeletedFile => 'Smazaný stažený soubor';

  @override
  String get trackActionDeleteFileFailed => 'Stažený soubor nelze smazat';

  @override
  String get shuffleBy => 'Zamíchat podle';

  @override
  String get shuffleLibrary => 'Knihovna';

  @override
  String get shuffleGenre => 'Žánr';

  @override
  String get posterDisplayTitle => 'Zobrazit';

  @override
  String get posterImageType => 'Typ obrázku';

  @override
  String get imageTypePoster => 'Plakát';

  @override
  String get imageTypeThumbnail => 'Náhled';

  @override
  String get imageTypeBanner => 'Prapor';

  @override
  String get playlistAddFailed => 'Přidání do seznamu videí se nezdařilo';

  @override
  String get playlistCreateFailed => 'Vytvoření seznamu videí se nezdařilo';

  @override
  String get playlistNew => 'Nový seznam skladeb';

  @override
  String get playlistCreate => 'Vytvořit';

  @override
  String get playlistCreateNew => 'Vytvořit nový seznam skladeb';

  @override
  String get playlistNoneFound => 'Nebyly nalezeny žádné seznamy skladeb';

  @override
  String get addToPlaylist => 'Přidat do seznamu skladeb';

  @override
  String get removeFromPlaylist => 'Odebrat z playlistu';

  @override
  String removeFromPlaylistConfirm(String item, String playlist) {
    return 'Odebrat položku $item z playlistu $playlist?';
  }

  @override
  String get removeFromPlaylistFailed => 'Nepodařilo se odebrat z playlistu';

  @override
  String get lyricsNotAvailable => 'Nejsou k dispozici žádné texty';

  @override
  String get upNext => 'Nahoru Další';

  @override
  String get playNext => 'Přehrát jako další';

  @override
  String get stillWatchingContent =>
      'Přehrávání bylo pozastaveno. Pořád se díváš?';

  @override
  String get stillWatchingStop => 'Zastavit';

  @override
  String get stillWatchingContinue => 'Pokračovat';

  @override
  String skipSegment(String segment) {
    return 'Přeskočit $segment';
  }

  @override
  String get liveTv => 'Živá televize';

  @override
  String get continueWatchingAndNextUp => 'Pokračovat ve sledování a další';

  @override
  String downloadingBatchProgress(int current, int total, String fileName) {
    return 'Stahování $current/$total — $fileName';
  }

  @override
  String downloadingFile(String fileName) {
    return 'Stahování $fileName';
  }

  @override
  String get nextEpisode => 'Další epizoda';

  @override
  String get moreFromThisSeason => 'Více z této sezóny';

  @override
  String get playerTooltipPlaybackSpeed => 'Rychlost přehrávání';

  @override
  String get playerTooltipCastControls => 'Ovládání Cast';

  @override
  String get playerTooltipPlaybackQuality => 'Bitová rychlost';

  @override
  String get playerTooltipEnterFullscreen => 'Vstupte na celou obrazovku';

  @override
  String get playerTooltipExitFullscreen => 'Ukončete celou obrazovku';

  @override
  String get playerTooltipFloatOnTop => 'Plavat nahoře';

  @override
  String get playerTooltipExitFloatOnTop => 'Zakázat plovoucí nahoře';

  @override
  String get playerTooltipPictureInPicture => 'Obraz v obraze';

  @override
  String get playerTooltipExitPictureInPicture => 'Ukončit obraz v obraze';

  @override
  String get playerPlayingInPictureInPicture =>
      'Přehrává se v režimu obraz v obraze';

  @override
  String get playerTooltipLockLandscape => 'Zamknout krajinu';

  @override
  String get playerTooltipUnlockOrientation => 'Povolit otáčení';

  @override
  String get playerTooltipPrevious => 'Předchozí';

  @override
  String get playerTooltipSeekBack => 'Hledejte zpět';

  @override
  String get playerTooltipSeekForward => 'Hledejte dopředu';

  @override
  String get playerTooltipMinimize => 'Minimalizovat přehrávač';

  @override
  String get miniPlayerOpenPlayer => 'Otevřít přehrávač';

  @override
  String get contextMenuMarkWatched => 'Označit jako sledované';

  @override
  String get contextMenuMarkUnwatched => 'Označit jako nesledované';

  @override
  String get contextMenuAddToFavorites => 'Přidat k oblíbeným';

  @override
  String get contextMenuRemoveFromFavorites => 'Odebrat z oblíbených';

  @override
  String get contextMenuGoToSeason => 'Přejít na řadu';

  @override
  String get contextMenuGoToSeries => 'Přejděte na Série';

  @override
  String get contextMenuHideFromContinueWatching =>
      'Skrýt z Pokračovat ve sledování';

  @override
  String get contextMenuHideFromNextUp => 'Skrýt z Další na řadě';

  @override
  String get contextMenuAddToCollection => 'Přidat do kolekce';

  @override
  String get contextMenuRemoveFromCollection => 'Odebrat z kolekce';

  @override
  String removeFromCollectionConfirm(String item, String collection) {
    return 'Odebrat $item z kolekce $collection? Položka zůstane ve vaší knihovně.';
  }

  @override
  String get removeFromCollectionFailed => 'Nepodařilo se odebrat z kolekce';

  @override
  String get settingsAdministrationSubtitle =>
      'Přístup k panelu správy serveru';

  @override
  String get settingsDynamicContent => 'Dynamický obsah';

  @override
  String get settingsDynamicContentSubtitle =>
      'Panel médií a vizuální překryvy';

  @override
  String get settingsAboutSubtitle =>
      'Verze aplikace, právní informace a kredity';

  @override
  String get settingsSortServersBy => 'Seřadit servery podle';

  @override
  String get settingsLastUsed => 'Naposledy použité';

  @override
  String get settingsAlphabetical => 'Abecední';

  @override
  String get settingsAllowSelfSignedCerts =>
      'Povolit certifikáty podepsané svým vydavatelem';

  @override
  String get settingsAllowSelfSignedCertsSubtitle =>
      'Důvěřovat serverům s certifikáty TLS podepsanými svým vydavatelem nebo privátní certifikační autoritou. Zapínejte pouze u serverů, které máte pod kontrolou. Vypne to ověřování certifikátů pro všechna připojení.';

  @override
  String get untrustedServerCertificate =>
      'Certifikát tohoto serveru není důvěryhodný. Pokud jde o váš vlastní server a používá certifikát s vlastním podpisem nebo soukromý certifikát, můžete ho zde povolit.';

  @override
  String get clientCertTitle => 'Klientský certifikát';

  @override
  String clientCertHost(String host) {
    return 'Certifikát pro $host';
  }

  @override
  String get clientCertChooseFile => 'Vybrat soubor';

  @override
  String get clientCertPassword => 'Heslo certifikátu';

  @override
  String get clientCertStartUpload => 'Odeslat z telefonu';

  @override
  String get clientCertUploadHint =>
      'Naskenujte tento kód telefonem nebo otevřete adresu v jeho prohlížeči, poté vyberte soubor a zadejte jeho heslo.';

  @override
  String get clientCertStopUpload => 'Ukončit čekání';

  @override
  String get clientCertNoFileData =>
      'Soubor se nepodařilo přečíst. Zkuste to znovu.';

  @override
  String get clientCertPickFailed => 'Nepodařilo se otevřít výběr souborů.';

  @override
  String get clientCertUploadFailed =>
      'Nepodařilo se spustit stránku pro nahrání. Zkuste to znovu.';

  @override
  String get clientCertNoSecureStorage =>
      'Toto zařízení nemá zabezpečené úložiště, takže certifikát nelze uložit. V systému Linux nainstalujte balíček libsecret a zkuste to znovu.';

  @override
  String get clientCertDecodeFailed =>
      'Tento soubor se nepodařilo načíst jako certifikát. Ujistěte se, že jde o soubor .p12 nebo .pfx.';

  @override
  String get clientCertWrongPassword =>
      'Zadané heslo tento certifikát neodemkne.';

  @override
  String get clientCertRequired =>
      'Tento server vyžaduje klientský certifikát (mTLS). Chcete-li pokračovat, přidejte ho pro tohoto hostitele.';

  @override
  String clientCertExpired(String date) {
    return 'Platnost certifikátu pro tento server vypršela $date. Chcete-li pokračovat, nahraďte ho.';
  }

  @override
  String get clientCertAddButton => 'Přidat klientský certifikát';

  @override
  String get settingsClientCertificates => 'Klientské certifikáty';

  @override
  String get settingsClientCertificatesSubtitle =>
      'Certifikáty, které tato aplikace předkládá serverům vyžadujícím mTLS';

  @override
  String get clientCertSubject => 'Subjekt';

  @override
  String clientCertExpires(String date) {
    return 'Platnost do $date';
  }

  @override
  String get clientCertReplace => 'Nahradit';

  @override
  String get clientCertAdd => 'Přidat certifikát';

  @override
  String get clientCertAddHostPrompt =>
      'Který hostitel serveru vyžaduje certifikát?';

  @override
  String get itemBlockedByParentalControls => 'Toto není k dispozici';

  @override
  String get blockedRatingsCeilingHint =>
      'Zablokováním hodnocení se zablokuje i vše přísnější.';

  @override
  String get blockedRatingsUnrankedSection => 'Blokuje pouze samo sebe';

  @override
  String get settingsHomePage => 'Domovská stránka';

  @override
  String get settingsTwentyFourHourClock => '24hodinové hodiny';

  @override
  String get settingsTwentyFourHourClockSubtitle =>
      'Používejte 24hodinové formátování času všude tam, kde jsou zobrazeny hodiny';

  @override
  String get settingsDateFormat => 'Formát data';

  @override
  String get settingsDateFormatDescription =>
      'Vyberte zobrazení měsíc/den, den/měsíc nebo výchozí nastavení podle regionu pro kalendář a data vydání';

  @override
  String get dateFormatSystem => 'Výchozí podle regionu';

  @override
  String get dateFormatMonthDay => 'Měsíc / den (lis 10)';

  @override
  String get dateFormatDayMonth => 'Den / měsíc (10. lis)';

  @override
  String get settingsShowShuffleButtonInNavigation =>
      'Zobrazit tlačítko náhodného přehrávání na navigační liště';

  @override
  String get settingsShowGenresButtonInNavigation =>
      'Zobrazit tlačítko žánry v navigační liště';

  @override
  String get settingsShowFavoritesButtonInNavigation =>
      'Zobrazit tlačítko oblíbených v navigační liště';

  @override
  String get settingsShowLiveTvButtonInNavigation =>
      'Zobrazit tlačítko Živé vysílání v navigačním panelu, pokud má server knihovnu živého vysílání';

  @override
  String get settingsShowLibrariesButtonInNavigation =>
      'Zobrazit tlačítko knihoven v navigační liště';

  @override
  String get settingsShowSeerrButtonInNavigation =>
      'Zobrazit tlačítko Seerr v navigační liště';

  @override
  String get settingsAlwaysExpandNavbarLabels =>
      'Vždy zobrazovat textové popisky v horní navigační liště';

  @override
  String get settingsLibraryVisibilitySubtitle =>
      'Přepnout viditelnost domovské stránky podle knihovny. Restartujte Moonfin, aby se změny projevily.';

  @override
  String get settingsMediaBarAndLocalPreviews => 'Panel médií a místní náhledy';

  @override
  String get settingsVisualOverlays => 'Vizuální překryvy';

  @override
  String get settingsSeasonalSurprise => 'Sezónní překvapení';

  @override
  String get useNativeEmulator => 'Nativní emulace';

  @override
  String get useNativeEmulatorSubtitle =>
      'Hrajte hry pomocí nativních jader místo webového přehrávače EmulatorJS';

  @override
  String get emulatorCores => 'Jádra emulátoru';

  @override
  String get emulatorCoresSubtitle =>
      'Stáhněte si systémy pro nativní hraní her';

  @override
  String get emulatorCoresDescription =>
      'Vyberte, které systémy chcete nainstalovat. Jádra poskytuje projekt libretro a umožňují spouštět hry nativně místo v prohlížeči.';

  @override
  String get emulatorCoreDownloading => 'Stahování';

  @override
  String get emulatorCoreUnavailable => 'Not available for this device';

  @override
  String get emulatorCoreDownloadFailed =>
      'Jádro se nepodařilo stáhnout. Zkontrolujte připojení a zkuste to znovu.';

  @override
  String emulatorCoreResetSettings(String system) {
    return 'Obnovit výchozí nastavení pro $system';
  }

  @override
  String get emulatorCoreSettingsReset =>
      'Nastavení bylo obnoveno na výchozí hodnoty.';

  @override
  String get emulatorCoreResetSettingsFailed =>
      'Nastavení se nepodařilo resetovat. Zkontrolujte připojení a zkuste to znovu.';

  @override
  String get downloadedGames => 'Stažené hry';

  @override
  String get downloadedGamesSubtitle =>
      'Uvolněte místo zabrané herními soubory';

  @override
  String get downloadedGamesDescription =>
      'Hry se před spuštěním zkopírují do tohoto zařízení. Chcete-li uvolnit místo, odeberte ty, které jste už dohráli. Uložené pozice zůstávají na serveru a nemažou se.';

  @override
  String get downloadedGamesEmpty =>
      'Do tohoto zařízení zatím nebyly staženy žádné hry.';

  @override
  String downloadedGamesTotal(int count, String size) {
    return 'Počet her: $count, $size';
  }

  @override
  String get removeAllDownloadedGames => 'Odebrat vše';

  @override
  String removeDownloadedGameConfirm(String title) {
    return 'Odebrat hru $title z tohoto zařízení? Při příštím spuštění se znovu stáhne.';
  }

  @override
  String get removeAllDownloadedGamesConfirm =>
      'Odebrat všechny stažené hry z tohoto zařízení? Při příštím spuštění se znovu stáhnou.';

  @override
  String get settingsHigh => 'Vysoký';

  @override
  String get settingsLow => 'Nízký';

  @override
  String get settingsCustomPath => 'Vlastní cesta';

  @override
  String get settingsEnterDownloadFolderPath =>
      'Zadejte cestu ke složce pro stahování';

  @override
  String get settingsConcurrentDownloads => 'Souběžné stahování';

  @override
  String get settingsConcurrentDownloadsDescription =>
      'Maximální počet položek ke stažení najednou.';

  @override
  String get settingsAppInfo => 'INFORMACE O APLIKACI';

  @override
  String get settingsReportAnIssue => 'Nahlásit problém';

  @override
  String get settingsReportAnIssueSubtitle =>
      'Otevřete nástroj pro sledování problémů na GitHubu';

  @override
  String get settingsJoinDiscord => 'Připojte se k Discordu';

  @override
  String get settingsJoinDiscordSubtitle => 'Chatujte s komunitou';

  @override
  String get settingsJoinTheDiscord => 'Připojte se k Discordu';

  @override
  String get settingsSupportMoonfin => 'Podpořte Moonfina';

  @override
  String get settingsSupportMoonfinSubtitle => 'Darujte kávu vývojáři';

  @override
  String get settingsLegal => 'PRÁVNÍ';

  @override
  String get settingsLicenses => 'licence';

  @override
  String get settingsOpenSourceLicenseNotices =>
      'Oznámení o licenci s otevřeným zdrojovým kódem';

  @override
  String get settingsPrivacyPolicy => 'Zásady ochrany osobních údajů';

  @override
  String get settingsPrivacyPolicySubtitle =>
      'Jak Moonfin nakládá s vašimi daty';

  @override
  String get settingsCheckForUpdates => 'Zkontrolujte aktualizace';

  @override
  String get settingsCheckForUpdatesSubtitle =>
      'Podívejte se na nejnovější vydání Moonfin';

  @override
  String get settingsBoth => 'Obě';

  @override
  String get settingsShuffleContentTypeFilter => 'Náhodně filtr typu obsahu';

  @override
  String get settingsAudioPreferencesSubtitle =>
      'Zvukové stopy, zpracování a možnosti průchodu';

  @override
  String get settingsAutomationAndQueueSubtitle =>
      'Automatické přehrávání a řazení';

  @override
  String get settingsSyncplaySubtitle =>
      'Logika synchronizace pro skupinové relace';

  @override
  String get settingsSkipIntrosAndOutros => 'Přeskočit úvody a závěry?';

  @override
  String settingsMediaSegmentTypeAction(String segment) {
    return 'Segmenty: $segment';
  }

  @override
  String get settingsMediaSegmentCountdown => 'Odpočet mediálních segmentů';

  @override
  String get settingsProgressBar => 'Ukazatel průběhu';

  @override
  String get settingsTimer => 'Odpočet';

  @override
  String get settingsNone => 'Žádné';

  @override
  String get settingsSkipButtonAutoHide =>
      'Automaticky skrýt tlačítko přeskočení';

  @override
  String get settingsSkipButtonAutoHideDescription =>
      'Po několika sekundách automaticky skrýt tlačítko pro přeskočení úvodu a závěrečných titulků.';

  @override
  String get settingsPromptUser => 'Vyzvat uživatele';

  @override
  String get settingsSkip => 'Přeskočit';

  @override
  String get settingsDoNothing => 'Nedělat nic';

  @override
  String get settingsMaxBitrateDescription =>
      'Omezení datového toku streamování. Obsah nad touto hranicí bude překódován tak, aby se vešel.';

  @override
  String get settingsMaxResolutionDescription =>
      'Omezte maximální rozlišení, které bude přehrávač požadovat. Obsah ve vyšším rozlišení bude překódován.';

  @override
  String get settingsPlayerZoomDescription =>
      'Jak by mělo být video zmenšeno, aby se vešlo na obrazovku.';

  @override
  String get settingsPlaybackEngineAndroidTv => 'Přehrávací jádro (Android TV)';

  @override
  String get settingsPlaybackEngineAndroidTvDescription =>
      'Vyberte výchozí modul přehrávání na zařízeních Android TV. Změny se použijí na další relaci přehrávání.';

  @override
  String get settingsPlaybackEngineMedia3Recommended => 'Media3 (doporučeno)';

  @override
  String get settingsPlaybackEngineMpvLegacy => 'mpv (starší)';

  @override
  String get settingsRedetectDisplay => 'Znovu rozpoznat displej';

  @override
  String get settingsRedetectDisplayDescription =>
      'Znovu zjistí, jaké formáty HDR televizor podporuje. Použijte, pokud se tituly s Dolby Vision nebo HDR10 překódovávají poté, co byl televizor nebo receiver zapnut později.';

  @override
  String get settingsDisplayIsSdr => 'Můj televizor nepodporuje HDR';

  @override
  String get settingsDisplayIsSdrDescription =>
      'Přestane u tohoto displeje uvádět podporu HDR. Použijte pouze v případě, že detekce stále hlásí HDR, které váš televizor ve skutečnosti neumí zobrazit.';

  @override
  String settingsDisplayRedetected(String formats) {
    return 'Displej znovu rozpoznán: $formats';
  }

  @override
  String get settingsDisplayNoHdrDetected =>
      'Nebyly rozpoznány žádné formáty HDR';

  @override
  String get settingsDisplayMarkedSdr => 'Displej uložen jako SDR';

  @override
  String get settingsDolbyVisionFallback => 'Dolby Vision Záložní';

  @override
  String get settingsDolbyVisionFallbackDescription =>
      'Chování pro tituly Dolby Vision na zařízeních bez dekódování Dolby Vision.';

  @override
  String get settingsAskEachTime => 'Pokaždé se ptejte';

  @override
  String get settingsPreferHdr10Fallback => 'Preferujte záložní HDR10';

  @override
  String get settingsPreferServerTranscode => 'Preferuji překódování serveru';

  @override
  String get settingsDolbyVisionProfile7DirectPlay =>
      'Přímé přehrávání Dolby Vision Profile 7';

  @override
  String get settingsDolbyVisionProfile7DirectPlayDescription =>
      'Určuje, zda by streamy vrstvy vylepšení Dolby Vision profilu 7 měly řídit přehrávání.';

  @override
  String get settingsAutoAftkrtEnabled => 'Automaticky';

  @override
  String get settingsEnabledOnThisDevice => 'Zapnuto';

  @override
  String get settingsDisabledPreferTranscode => 'Vypnuto';

  @override
  String get settingsResumeRewindDescription =>
      'O kolik sekund by se mělo při obnovení přehrávání (ze stránky Pokračovat ve sledování nebo ze stránky mediální položky) vrátit zpět?';

  @override
  String get settingsUnpauseRewindDescription =>
      'Při obnovení přehrávání po stisknutí tlačítka pauzy, o kolik sekund by se mělo převinout zpět?';

  @override
  String get settingsSkipBackLengthDescription =>
      'O kolik sekund skočit zpět po stisknutí tlačítka převíjení zpět.';

  @override
  String get settingsOneSecond => '1 sekunda';

  @override
  String get settingsThreeSeconds => '3 sekundy';

  @override
  String get settingsFortyFiveSeconds => '45 sekund';

  @override
  String get settingsSixtySeconds => '60 sekund';

  @override
  String get settingsSkipForwardLengthDescription =>
      'O kolik sekund skočit vpřed po stisknutí tlačítka rychlého posunu vpřed.';

  @override
  String get settingsHideControlsAfter => 'Skrýt ovládání po';

  @override
  String get settingsHideControlsAfterDescription =>
      'Jak dlouho zůstanou ovládací prvky přehrávače na obrazovce po posledním stisknutí tlačítka, klepnutí nebo pohybu myši.';

  @override
  String get settingsHdrControlsDimming => 'Ztmavit ovládání v HDR';

  @override
  String get settingsHdrControlsDimmingDescription =>
      'Bílá působí vedle HDR videa mnohem jasněji, takže se ovládací prvky během přehrávání o tolik ztmaví.';

  @override
  String get settingsBitstreamAc3ToExternalDecoder =>
      'Bitstream AC3 do externího dekodéru';

  @override
  String get settingsCinemaMode => 'Režim Kino';

  @override
  String get settingsCinemaModeSubtitle =>
      'Přehrajte si upoutávky/prerolly před hlavním prvkem';

  @override
  String get settingsCinemaModeEpisodes => 'Režim kina pro díly';

  @override
  String get settingsCinemaModeEpisodesSubtitle =>
      'Přehrávat úvodní klipy i před díly seriálů';

  @override
  String get settingsNextUpDisplayDescription =>
      'Rozšířená zobrazuje celou kartu s kresbou a popisem epizody. Minimal zobrazuje kompaktní překrytí odpočítávání. Zakázáno zcela skryje výzvu.';

  @override
  String get settingsShort => 'Krátký';

  @override
  String get settingsLong => 'Dlouho';

  @override
  String get settingsVeryLong => 'Velmi dlouhé';

  @override
  String get settingsVideoStartDelay => 'Zpoždění spuštění videa';

  @override
  String settingsMillisecondsValue(int value) {
    return '$value ms';
  }

  @override
  String get settingsLiveTvDirect => 'Přímé živé televizní vysílání';

  @override
  String get settingsLiveTvDirectSubtitle =>
      'Povolit přímé přehrávání pro živé televizní vysílání';

  @override
  String get settingsOpenGroups => 'Otevřete Skupiny';

  @override
  String get settingsOpenGroupsSubtitle =>
      'Vytvářejte, připojujte se nebo spravujte skupiny SyncPlay';

  @override
  String get settingsSyncplayEnabled => 'SyncPlay povoleno';

  @override
  String get settingsSyncplayEnabledSubtitle =>
      'Povolit funkce skupinového sledování';

  @override
  String get settingsSyncplayButton => 'Tlačítko SyncPlay';

  @override
  String get settingsSyncplayButtonSubtitle =>
      'Zobrazte tlačítko SyncPlay na navigační liště';

  @override
  String get settingsSyncplayAdvancedCorrection => 'Pokročilá korekce';

  @override
  String get settingsSyncplayAdvancedCorrectionSubtitle =>
      'Povolit jemnou synchronizační logiku';

  @override
  String get settingsSyncplaySyncCorrection => 'Korekce synchronizace';

  @override
  String get settingsSyncplaySyncCorrectionSubtitle =>
      'Automaticky upravte přehrávání, aby zůstalo synchronizované';

  @override
  String get settingsSyncplaySpeedToSync => 'Rychlost synchronizace';

  @override
  String get settingsSyncplaySpeedToSyncSubtitle =>
      'K synchronizaci použijte nastavení rychlosti přehrávání';

  @override
  String get settingsSyncplaySkipToSync => 'Přejít na synchronizaci';

  @override
  String get settingsSyncplaySkipToSyncSubtitle =>
      'K synchronizaci použijte vyhledávání';

  @override
  String get settingsSyncplayMinimumSpeedDelay =>
      'Zpoždění minimální rychlosti';

  @override
  String get settingsSyncplayMaximumSpeedDelay =>
      'Zpoždění maximální rychlosti';

  @override
  String get settingsSyncplaySpeedDuration => 'Rychlost Trvání';

  @override
  String get settingsSyncplayMinimumSkipDelay =>
      'Minimální zpoždění přeskočení';

  @override
  String get settingsSyncplayExtraOffset => 'SyncPlay Extra offset';

  @override
  String get onNow => 'Na Nyní';

  @override
  String get collections => 'Sbírky';

  @override
  String get lastPlayed => 'Naposledy hráno';

  @override
  String libraryNameWithServer(String libraryName, String serverName) {
    return '$libraryName ($serverName)';
  }

  @override
  String latestLibraryName(String libraryName) {
    return 'Nejnovější $libraryName';
  }

  @override
  String recentlyReleasedLibraryName(String libraryName) {
    return 'Nedávno vydané – $libraryName';
  }

  @override
  String get autoplayNextEpisode => 'Automaticky přehrát další epizodu';

  @override
  String get autoplayNextEpisodeSubtitle =>
      'Automaticky přehrát další epizodu, až bude k dispozici.';

  @override
  String get skipSilenceTitle => 'Přeskočte ticho';

  @override
  String get skipSilenceSubtitle =>
      'Automaticky přeskakovat tiché zvukové segmenty, pokud to stream podporuje.';

  @override
  String get allowExternalAudioEffectsTitle => 'Povolit externí zvukové efekty';

  @override
  String get allowExternalAudioEffectsSubtitle =>
      'Povolit aplikacím ekvalizéru a efektů (např. Wavelet) připojení k Media3 relacím přehrávání.';

  @override
  String get disableTunnelingTitle => 'Zakázat tunelování';

  @override
  String get disableTunnelingSubtitle =>
      'Vynutit netunelované přehrávání. Užitečné na zařízeních s tunelováním audio/video diskontinuit.';

  @override
  String get enableTunnelingTitle => 'Zapnout tunelování';

  @override
  String get enableTunnelingSubtitle =>
      'Pokročilé. Vede zvuk i video propojenou hardwarovou cestou. Ve výchozím stavu vypnuto, protože na některých zařízeních způsobuje výpadky zvuku a obrazu.';

  @override
  String get mapDolbyVisionP7Title => 'Namapujte Dolby Vision profil 7 na HEVC';

  @override
  String get mapDolbyVisionP7Subtitle =>
      'Přehrávejte streamy Dolby Vision profilu 7 jako HEVC kompatibilní s HDR10 na zařízeních bez DV.';

  @override
  String get stripDolbyVisionHdr10PlusTitle =>
      'Přehrávat Dolby Vision s HDR10+ jako HDR10+';

  @override
  String get stripDolbyVisionHdr10PlusSubtitle =>
      'Odstraní vrstvu Dolby Vision z videí, která obsahují také HDR10+. Zapněte, pokud u těchto videí hraje zvuk, ale obrazovka zůstává černá.';

  @override
  String get subtitlesUseEmbeddedStyles => 'Použijte vložené styly titulků';

  @override
  String get subtitlesUseEmbeddedStylesSubtitle =>
      'Použijte barvy, fonty a umístění vložené do stopy titulků. Chcete-li místo toho používat předvolby stylu titulků, zakažte.';

  @override
  String get subtitlesUseEmbeddedFontSizes =>
      'Použijte vložené velikosti písma titulků';

  @override
  String get subtitlesUseEmbeddedFontSizesSubtitle =>
      'Použijte rady pro velikost písma vložené do stopy titulků. Zakažte použití velikosti titulků z vašich předvoleb stylu.';

  @override
  String get showMediaDetailsOnLibraryPage => 'Zobrazit detaily média';

  @override
  String get showMediaDetailsOnLibraryPageDescription =>
      'Zobrazovat detaily vybrané položky v horní části stránek knihovny.';

  @override
  String get libraryCardTitles => 'Názvy pod plakáty';

  @override
  String get libraryCardTitlesDescription =>
      'Zobrazit název a podrobnosti každé položky pod jejím obrázkem v mřížkách knihoven.';

  @override
  String get useDetailedSubHeadings => 'Použijte podrobné podnadpisy';

  @override
  String get useDetailedSubHeadingsDescription =>
      'Zobrazit podrobný nebo minimální podřádek na stránkách knihovny.';

  @override
  String get savedThemesDeleteDialogTitle => 'Smazat uložený motiv?';

  @override
  String savedThemesDeleteDialogMessage(String themeName) {
    return 'Odebrat \"$themeName\" z mezipaměti tohoto zařízení?';
  }

  @override
  String get themeStore => 'Obchod s motivy';

  @override
  String get themeStoreSubtitle => 'Procházejte a ukládejte komunitní motivy';

  @override
  String get themeStoreDescription =>
      'Uložte si motiv, abyste ho mohli používat jako ostatní uložené motivy.';

  @override
  String get themeStoreEmpty => 'Momentálně nejsou k dispozici žádné motivy.';

  @override
  String get themeStoreLoadFailed =>
      'Obchod s motivy se nepodařilo načíst. Zkontrolujte připojení a zkuste to znovu.';

  @override
  String get themeStoreSave => 'Uložit';

  @override
  String get themeStoreSaveAndApply => 'Uložit a použít';

  @override
  String get themeStoreSaved => 'Uloženo';

  @override
  String get themeStoreInvalidMessage => 'Tento motiv se nepodařilo načíst.';

  @override
  String get themeStoreNetworkErrorMessage =>
      'Tento motiv se nepodařilo stáhnout. Zkontrolujte připojení a zkuste to znovu.';

  @override
  String themeStoreSavedMessage(String themeName) {
    return 'Motiv „$themeName“ byl uložen.';
  }

  @override
  String savedThemesDeletedMessage(String themeName) {
    return 'Z tohoto zařízení bylo smazáno „$themeName“.';
  }

  @override
  String savedThemesDeleteFailedMessage(String themeName) {
    return 'Nelze smazat \"$themeName\".';
  }

  @override
  String get savedThemesTitle => 'Uložená témata';

  @override
  String get savedThemesEmpty =>
      'Pro tento server nebyly nalezeny žádné uložené motivy.';

  @override
  String get savedThemesListDescription =>
      'Motivy z vašeho serveru a motivy uložené z Obchodu s motivy. Smazat zde lze pouze motivy z Obchodu s motivy.';

  @override
  String savedThemesCurrentThemeId(String themeId) {
    return '$themeId • Aktuálně aktivní';
  }

  @override
  String get savedThemesDeleteTooltip => 'Smazat uložené téma';

  @override
  String get savedThemesManageSubtitle =>
      'Spravujte stažená témata pluginů na tomto zařízení';

  @override
  String get themePreview => 'Náhled';

  @override
  String get themePreviewKeep => 'Nechat';

  @override
  String get themePreviewRevert => 'Vrátit zpět';

  @override
  String themeLayoutPromptTitle(String themeName) {
    return 'Motiv $themeName má vlastní rozvržení';
  }

  @override
  String themeLayoutPromptMessage(String settings) {
    return 'Použít jeho rozvržení i na tomto zařízení? Změní se: $settings.';
  }

  @override
  String get themeLayoutUse => 'Použít jeho rozvržení';

  @override
  String get themeLayoutKeepMine => 'Ponechat moje';

  @override
  String get themeLayoutRestore => 'Obnovit předchozí rozložení';

  @override
  String get themeLayoutScreens => 'Rozvržení stránky s podrobnostmi';

  @override
  String get themeLayoutMediaBar => 'Rozvržení lišty médií';

  @override
  String get themeScreenLayouts => 'Použít rozvržení motivu';

  @override
  String themeMediaBarLayoutSubtitle(String themeName) {
    return 'Motiv $themeName zobrazuje lištu médií ve vlastním rozvržení místo režimu výše';
  }

  @override
  String themeScreenLayoutsSubtitle(String themeName) {
    return 'Motiv $themeName zobrazuje tuto stránku ve vlastním rozvržení místo stylu výše';
  }

  @override
  String get themeEditor => 'Editor motivů';

  @override
  String get themeEditorSubtitle =>
      'Otevřete ve svém prohlížeči editor motivů Moonfin';

  @override
  String get homeScreen => 'Domovská obrazovka';

  @override
  String get bottomBar => 'Spodní lišta';

  @override
  String get homeRowsStyleClassic => 'Klasický';

  @override
  String get homeRowsStyleModern => 'Moderní';

  @override
  String get homeRowsStyleCarousel => 'Karusel';

  @override
  String get homeRowsSection => 'Domácí řádky';

  @override
  String get rowsType => 'Typ řádků';

  @override
  String get rowsTypeDescription =>
      'Classic zachovává typ obrázku na řádku a překryvné informace. Moderní používá řady na výšku na pozadí.';

  @override
  String get modernCardsOnMyMediaRow => 'Moderní karty v řádku Moje média';

  @override
  String get modernCardsOnMyMediaRowDescription =>
      'Zobrazí přizpůsobitelné plakáty, které se po označení zvětší. Vypnutím vždy zobrazíte náhled na šířku.';

  @override
  String get homeRowsAllRows => 'Všechny řádky';

  @override
  String get homeRowsAllRowsTypeDescription =>
      'Řádky nastavené na „Podle všech řádků“ použijí toto nastavení';

  @override
  String get homeRowsAllRowsImageTypeDescription =>
      'Obrázek karty pro řádky nastavené na „Podle všech řádků“';

  @override
  String get homeRowTypeCarouselDescription =>
      'Panel s podrobnostmi pod řádkem';

  @override
  String get homeRowTypeModernDescription =>
      'Krátký řádek s informacemi pod kartou';

  @override
  String get homeRowTypeClassicDescription =>
      'Výběr typu obrázku, podrobnosti nahoře na obrazovce Domů';

  @override
  String get homeRowTypeClassicPlainDescription =>
      'Karty si zachovají tvar, bez podrobností';

  @override
  String get homeRowFollowAllRows => 'Podle nastavení Všechny řádky';

  @override
  String homeRowFollowAllRowsNow(String type) {
    return 'Aktuálně: $type';
  }

  @override
  String homeRowFollowAllRowsLine(String type) {
    return 'Podle nastavení Všechny řádky ($type)';
  }

  @override
  String get homeRowDetailsOn => 'Podrobnosti zapnuty';

  @override
  String get homeRowDetailsOff => 'Podrobnosti vypnuty';

  @override
  String get homeRowDetailsCarouselDescription =>
      'Zobrazit podrobnosti vybrané položky v panelu pod řádkem';

  @override
  String get homeRowDetailsModernDescription =>
      'Zobrazit hodnocení a popis vybrané položky pod její kartou';

  @override
  String get homeRowDetailsClassicDescription =>
      'Zobrazit podrobnosti vybrané položky v horní části obrazovky Domů';

  @override
  String get homeRowImageTypeDescription => 'Obrázek karty pro tento řádek';

  @override
  String get homeRowOptions => 'Možnosti';

  @override
  String get homeRowShowOnHome => 'Zobrazit na obrazovce Domů';

  @override
  String get homeRowMusicNote =>
      'Hudební řádky si zachovávají čtvercové obaly a nikdy nezobrazují podrobnosti, takže volby Karusel, Typ obrázku a Podrobnosti zde nejsou k dispozici.';

  @override
  String get homeRowMyMediaNote =>
      'Sekce Moje média si zachovává dlaždice knihoven a nikdy nezobrazuje podrobnosti, takže volby Karusel, Typ obrázku a Podrobnosti zde nejsou k dispozici.';

  @override
  String get homeRowMergedNextUpNote =>
      'Sloučeno s řádkem Pokračovat ve sledování, který určuje vzhled tohoto řádku.';

  @override
  String get sortOrder => 'Řazení';

  @override
  String get ascending => 'Vzestupně';

  @override
  String get descending => 'Sestupně';

  @override
  String get displayFavoritesRows => 'Zobrazit oblíbené řádky';

  @override
  String get displayFavoritesRowsSubtitle =>
      'Zobrazit oblíbené filmy, seriály a další oblíbené řádky v sekcích Domů.';

  @override
  String get favoritesRowSorting => 'Řazení oblíbených řádků';

  @override
  String get favoritesRowSortingDescription =>
      'Seřadit řádky oblíbených položek podle data přidání, data vydání, abecedně a podobně.';

  @override
  String get favoritesRowSortOrderDescription =>
      'Seřadí řádky sekce Oblíbené vzestupně nebo sestupně.';

  @override
  String get displayCollectionsRows => 'Zobrazit řádky kolekcí';

  @override
  String get displayCollectionsRowsSubtitle =>
      'Zobrazit řádky kolekcí v domovských sekcích.';

  @override
  String get collectionsRowSorting => 'Kolekce Řazení řádků';

  @override
  String get collectionsRowSortingDescription =>
      'Seřadit řádky kolekcí podle data přidání, data vydání, abecedně a dalších.';

  @override
  String get collectionsRowSortOrderDescription =>
      'Seřadí řádky sekce Kolekce vzestupně nebo sestupně.';

  @override
  String get collectionsRowShowEpisodes => 'Zobrazit jednotlivé díly';

  @override
  String get collectionsRowShowEpisodesSubtitle =>
      'Rozbalí seriály tak, aby se každý díl zobrazil samostatně.';

  @override
  String get displayGenresRows => 'Zobrazit řádky žánrů';

  @override
  String get displayGenresRowsSubtitle =>
      'Zobrazit řádky žánrů v domovských sekcích.';

  @override
  String get genresRowSorting => 'Žánry Řazení řádků';

  @override
  String get genresRowSortingDescription =>
      'Řazení řádků žánrů podle data přidání, data vydání, abecedně a dalších.';

  @override
  String get genresRowSortOrderDescription =>
      'Seřadí řádky sekce Žánry vzestupně nebo sestupně.';

  @override
  String get genresRowItems => 'Žánry řádkové položky';

  @override
  String get genresRowItemsDescription =>
      'Zobrazit filmy, seriály nebo obojí v řádcích Žánry.';

  @override
  String get displayStudiosRows => 'Zobrazovat řádek studií';

  @override
  String get displayStudiosRowsSubtitle =>
      'Zobrazit řádek Studia v sekcích domovské obrazovky.';

  @override
  String get sinceYouWatched => 'Protože jste zhlédli';

  @override
  String get sinceYouWatchedRowTitle => 'Protože jste zhlédli';

  @override
  String sinceYouWatchedItemRowTitle(String title) {
    return 'Protože jste zhlédli „$title“';
  }

  @override
  String sinceYouWatchedRowNumber(int number) {
    return 'Protože jste zhlédli – řádek $number';
  }

  @override
  String get displaySinceYouWatchedRows =>
      'Zobrazovat řádky Protože jste zhlédli';

  @override
  String get displaySinceYouWatchedRowsSubtitle =>
      'Zobrazte a přizpůsobte řádky Protože jste zhlédli v sekcích domovské obrazovky.';

  @override
  String get sinceYouWatchedSource => 'Zdroj doporučení';

  @override
  String get sinceYouWatchedSourceDescription =>
      'Vyberte zdroj doporučení (vlastní lokální algoritmus „Moonfin doporučuje“, „Server doporučuje“ z vašeho mediálního serveru nebo metriky podobnosti TMDb. Poznámka: Online doporučení vyžadují integraci se službou Seerr).';

  @override
  String get sinceYouWatchedSourceLocal => 'Moonfin doporučuje';

  @override
  String get sinceYouWatchedSourceServer => 'Doporučení serveru';

  @override
  String get sinceYouWatchedSourceOnline => 'Podobnost podle TMDb';

  @override
  String get sinceYouWatchedSourceType => 'Typ zdroje';

  @override
  String get sinceYouWatchedSourceTypeDescription =>
      'Vyberte typ doporučovaných položek';

  @override
  String get sinceYouWatchedSourceItem => 'Zdrojová položka';

  @override
  String get sinceYouWatchedSourceItemDescription =>
      'Vyberte zdrojovou položku, ze které mají doporučení vycházet';

  @override
  String get sinceYouWatchedRecentlyWatched => 'Naposledy zhlédnuté';

  @override
  String get sinceYouWatchedNumRows => 'Počet řádků k přidání';

  @override
  String get sinceYouWatchedNumRowsDescription =>
      'Vyberte, kolik řádků Protože jste zhlédli se má zobrazit (1–5)';

  @override
  String get sinceYouWatchedIncludeWatched => 'Zahrnout dříve zhlédnuté';

  @override
  String get sinceYouWatchedIncludeWatchedSubtitle =>
      'Zahrnout zhlédnuté položky do doporučení';

  @override
  String get studiosRowSorting => 'Řazení řádku Studia';

  @override
  String get studiosRowSortingDescription =>
      'Řádek studií podle názvu, nedávno přidaných položek a další.';

  @override
  String get studiosRowSortOrderDescription =>
      'Vyberte vzestupné nebo sestupné řazení.';

  @override
  String get selectStudiosToInclude => 'Vybrat studia k zahrnutí';

  @override
  String get selectStudiosToIncludeDescription =>
      'Vyberte, která studia mají být zobrazena v řádku na domovské obrazovce.';

  @override
  String get selectAllStudios => 'Vyberte Vše';

  @override
  String get deselectAllStudios => 'Zrušit výběr všech';

  @override
  String get tvStudiosFilter => 'TV studia';

  @override
  String get movieStudiosFilter => 'Filmová studia';

  @override
  String get selectedStudiosFilter => 'Vybraná studia';

  @override
  String get unselectedStudiosFilter => 'Nevybraná studia';

  @override
  String get filtersHeader => 'Filtry';

  @override
  String get showHeader => 'Zobrazit';

  @override
  String get displayPlaylistsRows => 'Zobrazovat řádky playlistů';

  @override
  String get displayPlaylistsRowsSubtitle =>
      'Zobrazovat řádky playlistů v domovských sekcích.';

  @override
  String get playlistsRowSorting => 'Řazení řádků playlistů';

  @override
  String get playlistsRowSortingDescription =>
      'Řaďte řádky playlistů podle data přidání, data vydání, abecedy a dalších kritérií.';

  @override
  String get playlistsRowSortOrderDescription =>
      'Seřadí řádky sekce Playlist vzestupně nebo sestupně.';

  @override
  String get playlistsRowShowEpisodes => 'Zobrazit jednotlivé díly';

  @override
  String get playlistsRowShowEpisodesSubtitle =>
      'Rozbalí seriály tak, aby se každý díl zobrazil samostatně.';

  @override
  String get displayAudioRows => 'Zobrazovat řádky se zvukem';

  @override
  String get displayAudioRowsSubtitle =>
      'Zobrazovat řádky se zvukem v domovských sekcích.';

  @override
  String get audioRowsSorting => 'Řazení řádků se zvukem';

  @override
  String get audioRowsSortingDescription =>
      'Řaďte řádky se zvukem podle data přidání, data vydání, abecedy a dalších kritérií.';

  @override
  String get audioRowsSortOrderDescription =>
      'Seřadí řádky sekce Zvuk vzestupně nebo sestupně.';

  @override
  String get sorting => 'Řazení';

  @override
  String get imdbRowsSorting => 'Řazení řádků IMDb';

  @override
  String get imdbRowsSortingDescription =>
      'Řadit řádky IMDb podle názvu, data vydání, hodnocení a dalších kritérií.';

  @override
  String get imdbRowsSortOrderDescription =>
      'Řadit řádky IMDb vzestupně nebo sestupně.';

  @override
  String get tmdbRowsSorting => 'Řazení řádků TMDB';

  @override
  String get tmdbRowsSortingDescription =>
      'Řadit řádky TMDB podle názvu, data vydání, hodnocení a dalších kritérií.';

  @override
  String get tmdbRowsSortOrderDescription =>
      'Řadit řádky TMDB vzestupně nebo sestupně.';

  @override
  String get seerrRowsSorting => 'Řazení řádků Seerr';

  @override
  String get seerrRowsSortingDescription =>
      'Řadit řádky Seerr podle názvu, data vydání, hodnocení a dalších kritérií.';

  @override
  String get seerrRowsSortOrderDescription =>
      'Řadit řádky Seerr vzestupně nebo sestupně.';

  @override
  String get externalRowSortDefault => 'Výchozí (pořadí v seznamu)';

  @override
  String get externalRowSortName => 'Jméno';

  @override
  String get externalRowSortReleaseDate => 'Datum vydání';

  @override
  String get externalRowSortRating => 'Hodnocení';

  @override
  String get externalRowSortPopularity => 'Popularita';

  @override
  String get externalRowSortShuffle => 'Náhodně';

  @override
  String get audioPlaylists => 'Zvukové playlisty';

  @override
  String get appearance => 'Vzhled';

  @override
  String get layout => 'Rozvržení';

  @override
  String get theme => 'Motiv';

  @override
  String get keyboard => 'Klávesnice';

  @override
  String get navButtons => 'Tlačítka';

  @override
  String get rendering => 'Vykreslování';

  @override
  String get mpvConfiguration => 'Konfigurace MPV';

  @override
  String get cardSize => 'Velikost karty';

  @override
  String get externalPlayerApp => 'Aplikace pro externí přehrávač';

  @override
  String get externalPlayerAppDescription =>
      'Nastavte externí přehrávač pro zapnutí přehrávání dlouhým stiskem';

  @override
  String get externalPlayerAskEachTimeSubtitle =>
      'Při spuštění přehrávání zobrazit výběr aplikací.';

  @override
  String get loadingInstalledPlayers =>
      'Načítání nainstalovaných přehrávačů...';

  @override
  String get connection => 'Spojení';

  @override
  String get locallyDecodedCodecs => 'Lokálně dekódované kodeky';

  @override
  String get transcodeTargetCodecs => 'Cílové kodeky pro překódování';

  @override
  String get passthrough => 'Průchod';

  @override
  String get supportedOnThisDevice => 'Podporováno na tomto zařízení';

  @override
  String get notSupportedOnThisDevice => 'Na tomto zařízení není podporováno';

  @override
  String get mediaPlayerBehavior => 'Chování přehrávače médií';

  @override
  String get playbackEnhancements => 'Vylepšení přehrávání';

  @override
  String get alwaysOn => 'Vždy zapnuto.';

  @override
  String get replaceSkipOutroWithNextUpDisplay =>
      'Nahraďte Skip Outro displejem Next Up';

  @override
  String get replaceSkipOutroWithNextUpDisplaySubtitle =>
      'Zobrazte překryvnou vrstvu Next Up namísto tlačítka Skip Outro.';

  @override
  String get playerRouting => 'Směrování hráčů';

  @override
  String get preferSoftwareDecoders => 'Preferujte softwarové dekodéry';

  @override
  String get preferSoftwareDecodersSubtitle =>
      'Před hardwarovými dekodéry použijte FFmpeg (audio) a libgav1 (AV1). Deaktivujte, pokud se přeruší průchod zvuku HDMI.';

  @override
  String get hevcSoftwareDirectPlay =>
      'Přímé přehrávání HEVC (softwarové dekódování)';

  @override
  String get hevcSoftwareDirectPlaySubtitle =>
      'Přehrává HEVC až do rozlišení 1080p z původního souboru místo překódování na serveru. Tato Apple TV ho dekóduje softwarově, takže náročné 10bitové soubory nebo soubory s vysokým datovým tokem se mohou zasekávat.';

  @override
  String get av1SoftwareUhdDirectPlay =>
      'Přímé přehrávání 4K AV1 (softwarové dekódování)';

  @override
  String get av1SoftwareUhdDirectPlaySubtitle =>
      'Přehrává AV1 nad 1080p včetně HDR10 z původního souboru místo překódování na serveru. Toto zařízení dekóduje AV1 softwarově, takže náročné 4K soubory nebo soubory s vysokým datovým tokem se mohou zasekávat.';

  @override
  String get cadenceSlowdown => 'Plynulých 24 fps na 60Hz televizoru';

  @override
  String get cadenceSlowdownSubtitle =>
      'Když je vypnuté přizpůsobení snímkové frekvence, přehraje video s 24 fps o 0,1 % pomaleji, aby se na televizoru zobrazovalo bez vynechávání snímků. Nepoužívá se při přímém průchodu zvuku do receiveru.';

  @override
  String get upscaleLowResolutionVideo => 'Zvýšit rozlišení videa pod 1080p';

  @override
  String get upscaleLowResolutionVideoSubtitle =>
      'Doostří video v SD a 720p na rozlišení vaší obrazovky. Vyžaduje iOS, tvOS nebo macOS 26 a spotřebovává více energie. HDR a Dolby Vision se přehrávají jako obvykle.';

  @override
  String get upscaleFullHdVideo => 'Zvýšit rozlišení videa 1080p';

  @override
  String get upscaleFullHdVideoSubtitle =>
      'Doostří video 1080p na obrazovkách s vyšším rozlišením než 1080p, například na 4K televizoru. Vyžaduje iOS, tvOS nebo macOS 26 a spotřebovává více energie. Na Apple TV se Dolby Atmos v Dolby Digital Plus přehrává jako běžný prostorový zvuk.';

  @override
  String get upscaleAnimationLineArt =>
      'Zvýšit rozlišení anime (čárová grafika)';

  @override
  String get upscaleAnimationLineArtSubtitle =>
      'U animovaných seriálů a obsahu v žánru Anime až do 1080p používá algoritmus pro kreslenou animaci. Vyžaduje iOS, tvOS nebo macOS 26 a spotřebovává více energie.';

  @override
  String get hdrToneMapping => 'Mapování tónů HDR';

  @override
  String get hdrToneMappingDescription =>
      'Nastavte maximální jas vaší obrazovky a tituly v HDR10 s vyšším jasem projdou mapováním tónů přímo v aplikaci Moonfin místo na obrazovce. Vyžaduje tvOS nebo macOS 26. Dolby Vision a HDR10+ se přehrávají jako obvykle. Na Apple TV se Dolby Atmos v Dolby Digital Plus přehrává jako běžný prostorový zvuk.';

  @override
  String get binauralHeadphones => 'Binaurální zvuk pro sluchátka';

  @override
  String get binauralHeadphonesSubtitle =>
      'Přehrává zvuk 5.1 a 7.1 jako 3D stereo, takže vás prostorový zvuk obklopuje. Používá se pouze při připojených sluchátkách.';

  @override
  String get atmosSpeakerLayout => 'Rozložení reproduktorů Atmos';

  @override
  String get atmosSpeakerLayoutDescription =>
      'Zachová Dolby Atmos u videí, která Apple TV dekóduje sama, například AV1. Vyberte rozložení reproduktorů svého receiveru nebo soundbaru, nebo nastavení nechte vypnuté, pokud Atmos nepodporuje.';

  @override
  String get loudnessTarget => 'Cílová hlasitost';

  @override
  String get loudnessTargetDescription =>
      'Zesílí tiše namixované filmy a seriály na vyrovnanou hlasitost. Nikdy nic neztlumuje. Když je tato funkce zapnutá, Atmos se přehrává jako běžný prostorový zvuk a přímý průchod zvuku je vypnutý.';

  @override
  String get loudnessTargetStandard => 'Standardní (-24 LUFS)';

  @override
  String get loudnessTargetLoud => 'Hlasitá (-16 LUFS)';

  @override
  String get bufferAhead => 'Načítání dopředu';

  @override
  String get bufferAheadDescription =>
      'Jak daleko dopředu se video během přehrávání načítá. Vyšší hodnota pomůže při slabém připojení, ale zabírá více úložiště. Živého vysílání a překódovaných videí se to netýká.';

  @override
  String get bufferAheadWholeVideo => 'Celé video';

  @override
  String get cadenceTipTitle => 'Zapnout přizpůsobení snímkové frekvence';

  @override
  String get cadenceTipMessage =>
      'Toto video nelze přehrát plynule při aktuální obnovovací frekvenci vašeho televizoru. Na Apple TV otevřete Nastavení > Obraz a zvuk > Přizpůsobit obsah a zapněte Přizpůsobit snímkovou frekvenci.';

  @override
  String get cadenceTipSlowdownHint =>
      'Nebo v aplikaci Moonfin zapněte Plynulých 24 fps na 60 Hz TV v části Přehrávání > Kvalita a dekódování.';

  @override
  String get useExternalPlayer => 'Použijte externí přehrávač';

  @override
  String get useExternalPlayerSubtitle =>
      'Otevřete přehrávání videa ve vybrané externí aplikaci na Android TV.';

  @override
  String get externalPlayerLiveTvOnly => 'Pouze živé vysílání';

  @override
  String get externalPlayerLiveTvOnlySubtitle =>
      'Používat externí přehrávač pro živé vysílání a vše ostatní přehrávat ve vestavěném přehrávači.';

  @override
  String get automaticQueuing => 'Automatické řazení do fronty';

  @override
  String get preferSdhSubtitles => 'Preferujte titulky SDH';

  @override
  String get preferSdhSubtitlesSubtitle =>
      'Při automatickém výběru upřednostněte stopy titulků SDH/CC.';

  @override
  String get preferTextSubtitles => 'Preferovat textové titulky';

  @override
  String get preferTextSubtitlesSubtitle =>
      'Upřednostňovat textové titulky (SRT, VTT) před obrazovými formáty (PGS, VobSub).';

  @override
  String get preferExternalSubtitles => 'Preferovat externí titulky';

  @override
  String get preferExternalSubtitlesSubtitle =>
      'Upřednostňovat externí soubory s titulky před vloženými stopami.';

  @override
  String get rewindSubtitles => 'Titulky při krátkém přetočení';

  @override
  String get rewindSubtitlesDescription =>
      'Pokud jsou titulky vypnuté, přetočení zpět o 30 sekund nebo méně je zobrazí, dokud se přehrávání nevrátí na původní místo.';

  @override
  String get quickSubtitleToggle => 'Rychlé přepínání titulků';

  @override
  String get quickSubtitleToggleDescriptionTv =>
      'Pro zapnutí či vypnutí titulků stiskněte při skrytém ovládání šipku nahoru nebo krátce stiskněte tlačítko CC na ovladači. Dlouhým stisknutím CC vyberete stopu.';

  @override
  String get quickSubtitleToggleDescriptionMobile =>
      'Klepnutím na tlačítko titulků je zapnete nebo vypnete. Dlouhým podržením vyberete stopu.';

  @override
  String get quickSubtitleToggleDescriptionDesktop =>
      'Stisknutím klávesy C nebo kliknutím na tlačítko titulků je zapnete nebo vypnete. Dlouhým podržením tlačítka vyberete stopu.';

  @override
  String get quickSubtitleToggleToast => 'Oznámení o přepnutí titulků';

  @override
  String get quickSubtitleToggleToastDescription =>
      'Zobrazit krátké oznámení při rychlém přepnutí titulků.';

  @override
  String get playerSubtitlesOff => 'Titulky: vypnuto';

  @override
  String playerSubtitlesOn(String track) {
    return 'Titulky: $track';
  }

  @override
  String get playerNoSubtitlesAvailable => 'Žádné titulky nejsou k dispozici';

  @override
  String get webDiagnostics => 'Webová diagnostika';

  @override
  String get webDiagnosticsTitle => 'Moonfin Webová diagnostika';

  @override
  String get webDiagnosticsIntro =>
      'Tato stránka slouží k diagnostice problémů s připojením prohlížeče (CORS, smíšený obsah a nastavení zjišťování).';

  @override
  String get webDiagnosticsDetectedMixedContentFailure =>
      'Zjištěno selhání smíšeného obsahu';

  @override
  String get webDiagnosticsDetectedCorsPreflightFailure =>
      'Zjištěno selhání CORS/předletové kontroly';

  @override
  String get webDiagnosticsMixedContentFailureBody =>
      'Moonfin zjistil HTTPS stránku, která se pokouší volat URL HTTP serveru. Prohlížeče zablokují tento požadavek dříve, než se dostane na váš server.';

  @override
  String get webDiagnosticsCorsFailureBody =>
      'Moonfin zjistil selhání požadavku na úrovni prohlížeče, které je běžně způsobeno chybějícími hlavičkami CORS nebo preflight na serveru médií.';

  @override
  String webDiagnosticsTargetUrl(String url) {
    return 'Cílová adresa URL: $url';
  }

  @override
  String webDiagnosticsDetail(String detail) {
    return 'Podrobnosti: $detail';
  }

  @override
  String get webDiagnosticsCurrentRuntimeContext => 'Aktuální kontext běhu';

  @override
  String get webDiagnosticsOrigin => 'Původ';

  @override
  String get webDiagnosticsScheme => 'Systém';

  @override
  String get webDiagnosticsPluginMode => 'Režim pluginu';

  @override
  String get webDiagnosticsWebRtcScan => 'Skenování WebRTC';

  @override
  String get webDiagnosticsForcedServerUrl => 'Vynucená adresa URL serveru';

  @override
  String get webDiagnosticsDefaultServerUrl => 'Výchozí adresa URL serveru';

  @override
  String get webDiagnosticsDiscoveryProxyUrl => 'Discovery URL proxy';

  @override
  String get notConfigured => 'není nakonfigurováno';

  @override
  String get webDiagnosticsMixedContent => 'Smíšený obsah';

  @override
  String get webDiagnosticsMixedContentDetected =>
      'Tato stránka se načítá přes HTTPS, ale jedna nebo více nakonfigurovaných adres URL je HTTP. Prohlížeče blokují stránky HTTPS ve volání rozhraní API HTTP.';

  @override
  String get webDiagnosticsMixedContentFix =>
      'Oprava: obsluhovat váš mediální server nebo proxy koncový bod přes HTTPS nebo načíst Moonfin přes HTTP pouze v důvěryhodných místních sítích.';

  @override
  String get webDiagnosticsNoMixedContentDetected =>
      'Z aktuálního nastavení runtime nebyla zjištěna žádná zjevná konfigurace se smíšeným obsahem.';

  @override
  String get webDiagnosticsCorsChecklist => 'Kontrolní seznam CORS';

  @override
  String get webDiagnosticsCorsChecklistItem1 =>
      '• Povolit původ prohlížeče v Access-Control-Allow-Origin.';

  @override
  String get webDiagnosticsCorsChecklistItem2 =>
      '• Zahrňte autorizaci, X-Emby-Authorization a X-Emby-Token do Access-Control-Allow-Headers.';

  @override
  String get webDiagnosticsCorsChecklistItem3 =>
      '• Vystavit rozsah obsahu a přijmout rozsahy pro streamování a vyhledávání.';

  @override
  String get webDiagnosticsCorsChecklistItem4 =>
      '• Vraťte 204 do OPTIONS předletových požadavků.';

  @override
  String get webDiagnosticsHeaderSnippetTitle =>
      'Příklad úryvku záhlaví (styl nginx)';

  @override
  String get note => 'Poznámka';

  @override
  String get webDiagnosticsNonWebNote =>
      'Tato diagnostická cesta je určena pro webové sestavení. Pokud to vidíte na jiné platformě, tyto kontroly nemusí platit.';

  @override
  String get backToServerSelect => 'Zpět na server Vyberte';

  @override
  String get signOutAllUsers => 'Odhlásit všechny uživatele';

  @override
  String get voiceSearchPermissionPermanentlyDenied =>
      'Oprávnění k mikrofonu je trvale odepřeno. Povolte jej v nastavení systému.';

  @override
  String get voiceSearchPermissionRequired =>
      'Hlasové vyhledávání vyžaduje povolení mikrofonu.';

  @override
  String get voiceSearchNoMatch => 'To jsem nezachytil. Zkuste to znovu.';

  @override
  String get voiceSearchNoSpeechDetected => 'Nebyla zjištěna žádná řeč.';

  @override
  String get voiceSearchMicrophoneError => 'Chyba mikrofonu.';

  @override
  String get voiceSearchNeedsInternet =>
      'Hlasové vyhledávání potřebuje internet.';

  @override
  String get voiceSearchServiceBusy =>
      'Hlasová služba je zaneprázdněna. Zkuste to znovu.';

  @override
  String get microphonePermissionPermanentlyDenied =>
      'Oprávnění k mikrofonu je trvale odepřeno.';

  @override
  String get microphonePermissionDenied => 'Povolení mikrofonu je odepřeno.';

  @override
  String get speechRecognitionUnavailable =>
      'Na tomto zařízení není rozpoznávání řeči k dispozici.';

  @override
  String get openIosRoutePicker => 'Otevřete výběr trasy pro iOS';

  @override
  String get airPlayRoutePickerUnavailable =>
      'Výběr trasy AirPlay není na tomto zařízení k dispozici.';

  @override
  String get videos => 'videa';

  @override
  String get programs => 'Programy';

  @override
  String get songs => 'Písně';

  @override
  String get photoAlbums => 'Fotoalba';

  @override
  String get photos => 'Fotografie';

  @override
  String get people => 'Lidé';

  @override
  String get recentlyReleasedEpisodes => 'Nedávno vydané epizody';

  @override
  String get watchAgain => 'Podívejte se znovu';

  @override
  String get guestAppearances => 'Vystoupení hostů';

  @override
  String get appearancesSeerr => 'Vzhled (Seerr)';

  @override
  String get crewContributionsSeerr => 'Příspěvky štábu (Seerr)';

  @override
  String get personWebsite => 'Oficiální web';

  @override
  String get watchWithGroup => 'Sledujte se skupinou';

  @override
  String get watchPartyGroupSubtitles => 'Titulky pro všechny';

  @override
  String get watchPartyOwnSubtitles => 'Podle volby každého';

  @override
  String get watchPartyLobby => 'V lobby';

  @override
  String get watchPartyUpNextLabel => 'Další na řadě';

  @override
  String get watchPartyRoomSettings => 'Nastavení místnosti';

  @override
  String get watchPartyCodeOrLink => 'Kód místnosti nebo odkaz s pozvánkou';

  @override
  String get watchPartyCopyInvite => 'Kopírovat odkaz s pozvánkou';

  @override
  String get watchPartyInviteCopied => 'Odkaz s pozvánkou zkopírován';

  @override
  String get watchPartyLetEveryoneVote => 'Povolit všem hlasovat o filmech';

  @override
  String get watchPartyVoteHelp =>
      'Přidejte filmy, o kterých mohou všichni hlasovat, a pak přehrajte ten, který chcete. Díly seriálů dál vybíráte vy.';

  @override
  String get watchPartyGuestVoteHelp =>
      'Hlasujte pro to, co chcete sledovat. Hostitel pak jeden přehraje.';

  @override
  String get watchPartySearchMovies => 'Hledat filmy';

  @override
  String get watchPartyNoSuggestions =>
      'Zatím tu nejsou žádné filmy k hlasování.';

  @override
  String get watchPartySuggested => 'Přidáno do hlasování společného sledování';

  @override
  String watchPartyVoteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hlasů',
      many: '$count hlasu',
      few: '$count hlasy',
      one: '$count hlas',
    );
    return '$_temp0';
  }

  @override
  String get watchParty => 'Společné sledování';

  @override
  String get watchPartyUnavailable =>
      'Tento server nenabízí společné sledování.';

  @override
  String get watchPartyRoomCode => 'Kód místnosti';

  @override
  String get watchPartyStart => 'Zahájit společné sledování';

  @override
  String get watchPartyPickTitle =>
      'Otevřete titul a vyberte Sledovat ve skupině, abyste zvolili, co budou všichni sledovat.';

  @override
  String get watchPartyWaitingForHost => 'Čeká se, až hostitel něco vybere.';

  @override
  String get watchPartyShareCode =>
      'Ostatní se připojí pomocí tohoto kódu ze své obrazovky Společné sledování.';

  @override
  String get watchPartyReconnecting => 'Opětovné připojování...';

  @override
  String get watchPartyOffline => 'offline';

  @override
  String get watchPartyStartForEveryone => 'Spustit pro všechny';

  @override
  String watchPartyResumeAt(String time) {
    return 'Pokračovat od $time';
  }

  @override
  String get watchPartyStartFromBeginning => 'Spustit od začátku';

  @override
  String watchPartyResumeWhere(String name) {
    return 'Uložená pozice uživatele $name – nejméně pokročilé místo ze všech.';
  }

  @override
  String get watchPartyResumeEarliest =>
      'Nejdřívější místo, ke kterému se tu kdokoli dostal.';

  @override
  String get watchPartyResumeYours =>
      'Kde jste přestali. Všichni začnou odtud.';

  @override
  String watchPartyResumeNotStarted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lidí to ještě nezačalo sledovat.',
      many: '$count člověka to ještě nezačalo sledovat.',
      few: '$count lidé to ještě nezačali sledovat.',
      one: '$count člověk to ještě nezačal sledovat.',
    );
    return '$_temp0';
  }

  @override
  String get watchPartyBackToLobby => 'Zpět do lobby';

  @override
  String get watchPartyGuestsCanPause => 'Hosté mohou spouštět a pozastavovat';

  @override
  String get watchPartyEnd => 'Ukončit pro všechny';

  @override
  String get watchPartyEnded => 'Společné sledování skončilo.';

  @override
  String get watchPartyStaged => 'Vybráno pro společné sledování';

  @override
  String watchPartyUpNext(String title) {
    return 'Další na řadě: $title';
  }

  @override
  String get watchParties => 'SyncPlay povoleno';

  @override
  String get watchPartyStartWith => 'Spouštět společné sledování přes';

  @override
  String get watchPartyServiceMoonbaseHint =>
      'Chat, reakce a hlasování. Běží na Moonbase.';

  @override
  String get watchPartyServiceSyncPlayHint =>
      'Vlastní řešení Jellyfin. Přátelé v jiných aplikacích Jellyfin se mohou připojit.';

  @override
  String get watchPartyServiceNote =>
      'Připojit se můžete do místností obou typů. Tato volba určuje jen to, jaký typ spustíte.';

  @override
  String get watchPartyDuringParty => 'Během společného sledování';

  @override
  String get watchPartyChatOverlay => 'Zobrazit chat přes video';

  @override
  String get watchPartyChatOverlaySubtitle =>
      'Nové zprávy se zobrazí na několik sekund';

  @override
  String get watchPartyAlerts => 'Upozornění na společné sledování';

  @override
  String get watchPartyAlertsSubtitle =>
      'Upozornit mě, když někdo na tomto serveru spustí společné sledování';

  @override
  String get watchPartyJoinWithCode => 'Připojit se pomocí kódu';

  @override
  String get watchPartyOnThisServer => 'Na tomto serveru';

  @override
  String watchPartyCountOnServer(int count) {
    return 'Na tomto serveru: $count';
  }

  @override
  String get watchPartyRoomsHint =>
      'Pro připojení musíte mít k položce přístup. Místnost se uzavře, jakmile ji opustí poslední účastník.';

  @override
  String get watchPartyRoomsEmpty =>
      'Zde se zobrazí společná sledování, ke kterým se můžete připojit. Máte od někoho kód? Zvolte Připojit se pomocí kódu.';

  @override
  String get watchPartyPasteHint =>
      'Funguje i vložení odkazu s pozvánkou. Na telefonu odkaz otevře Moonfin přímo ve společném sledování.';

  @override
  String watchPartyWatchingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count se dívá',
      many: '$count se dívá',
      few: '$count se dívají',
      one: '$count se dívá',
    );
    return '$_temp0';
  }

  @override
  String watchPartyHostsParty(String name) {
    return 'Společné sledování: $name';
  }

  @override
  String get watchPartyEveryoneControlsShort => 'Ovládají všichni';

  @override
  String get watchPartyVotingNow => 'Hlasování o tom, co sledovat';

  @override
  String get watchPartyNeedsMoonbase =>
      'Společné sledování vyžaduje na tomto serveru Moonbase';

  @override
  String get watchPartyNeedsMoonbaseHint =>
      'Požádejte správce serveru, aby nainstaloval plugin Moonbase. Na serveru Jellyfin funguje SyncPlay i bez něj.';

  @override
  String get watchPartyWrongPin => 'Nesprávný PIN. Zkuste to znovu.';

  @override
  String get watchPartyTooManyTries => 'Příliš mnoho pokusů. Počkejte minutu.';

  @override
  String get watchPartyFull => 'Toto společné sledování je plné.';

  @override
  String get watchPartyNoSuchCode => 'Místnost s tímto kódem neexistuje.';

  @override
  String get watchPartyNoAccess => 'Nemáte přístup k tomu, co ostatní sledují.';

  @override
  String get watchPartyRemoved =>
      'Hostitel vás ze společného sledování odebral.';

  @override
  String get watchPartyYours => 'Vaše společné sledování';

  @override
  String get watchPartyInviteHint =>
      'Vložte ho do jakéhokoli chatu. Otevře na tomto serveru stránku s tlačítkem Otevřít v aplikaci Moonfin.';

  @override
  String get watchPartySendInvite => 'Pošlete pozvánku';

  @override
  String get watchPartyScanInvite =>
      'Naskenujte telefonem, získejte odkaz s pozvánkou a odešlete ho. Nebo jen sdílejte kód.';

  @override
  String get watchPartyStartsTogether =>
      'Přehrávání počká na přehrávače všech účastníků, maximálně 10 sekund, a poté odpočítá 3, 2, 1.';

  @override
  String get watchPartyStatusInSync => 'Synchronizováno';

  @override
  String get watchPartyStatusCatchingUp => 'Dohání přehrávání';

  @override
  String get watchPartyStatusBuffering => 'Načítání';

  @override
  String get watchPartyStatusNotWatching => 'Nesleduje';

  @override
  String get watchPartyStatusReady => 'Připraveno';

  @override
  String get watchPartyStatusJoining => 'Připojuje se';

  @override
  String get watchPartyHost => 'Hostitel';

  @override
  String watchPartyWaitingFor(String name) {
    return 'Čekání na přehrávač uživatele $name';
  }

  @override
  String watchPartyWaitingForCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Čekání na $count přehrávačů',
      many: 'Čekání na $count přehrávače',
      few: 'Čekání na $count přehrávače',
      one: 'Čekání na $count přehrávač',
    );
    return '$_temp0';
  }

  @override
  String watchPartyStartingAnyway(int seconds) {
    return 'Přesto začínáme za $seconds s';
  }

  @override
  String get watchPartyStartingTogether => 'Začínáme společně';

  @override
  String watchPartyToastPaused(String name) {
    return 'Uživatel $name pozastavil přehrávání';
  }

  @override
  String watchPartyToastResumed(String name) {
    return 'Uživatel $name obnovil přehrávání';
  }

  @override
  String watchPartyToastSkipped(String name, String time) {
    return 'Uživatel $name přeskočil na $time';
  }

  @override
  String watchPartyToastJoined(String name) {
    return 'Uživatel $name se připojil';
  }

  @override
  String watchPartyToastLeft(String name) {
    return 'Uživatel $name odešel';
  }

  @override
  String watchPartyToastSwitched(String name, String title) {
    return 'Uživatel $name přepnul na $title';
  }

  @override
  String get watchPartyToastYouAreHost => 'Nyní jste hostitelem';

  @override
  String watchPartyToastNewHost(String name) {
    return 'Hostitelem je nyní $name';
  }

  @override
  String get watchPartyToastEveryoneControls =>
      'Přehrávání nyní může ovládat kdokoli';

  @override
  String get watchPartyToastHostControls =>
      'Přehrávání nyní ovládá pouze hostitel';

  @override
  String get watchPartyOnlyHostControls =>
      'Přehrávání může ovládat pouze hostitel.';

  @override
  String get watchPartyToastReconnecting =>
      'Obnovování připojení ke společnému sledování...';

  @override
  String get watchPartyToastReconnected => 'Zpět ve společném sledování';

  @override
  String watchPartyToastEnded(String name) {
    return '$name ukončil/a společné sledování';
  }

  @override
  String get watchPartyChat => 'Chat';

  @override
  String get watchPartySendToParty => 'Poslat do společného sledování';

  @override
  String get watchPartyBackToClose => 'Zpět pro zavření';

  @override
  String get watchPartyType => 'Typ';

  @override
  String get watchPartyReplyHaha => 'Haha';

  @override
  String get watchPartyReplyNoWay => 'To snad ne';

  @override
  String get watchPartyReplyPausePlease => 'Prosím pauzu';

  @override
  String get watchPartyReplyBrb => 'Hned jsem zpět';

  @override
  String get watchPartyReplyAgain => 'Ještě jednou!';

  @override
  String get watchPartyReactionLove => 'Láska';

  @override
  String get watchPartyReactionHaha => 'Haha';

  @override
  String get watchPartyReactionWow => 'Páni';

  @override
  String get watchPartyReactionSad => 'Smutek';

  @override
  String get watchPartyReactionFire => 'Oheň';

  @override
  String get watchPartyReactionPopcorn => 'Popcorn';

  @override
  String get watchPartyMakeHost => 'Nastavit jako hostitele';

  @override
  String get watchPartyEveryoneControls => 'Přehrávání může ovládat kdokoli';

  @override
  String get watchPartyEveryoneControlsHint =>
      'Kdokoli může přehrávat, pozastavovat a přeskakovat';

  @override
  String get watchPartyRoomPin => 'PIN místnosti';

  @override
  String get watchPartyRoomPinHint => 'Před připojením vyžadovat PIN';

  @override
  String get watchPartyPinDigits => '4 až 8 číslic';

  @override
  String get watchPartyLeave => 'Odejít';

  @override
  String watchPartyLeaveHandsOver(String name) {
    return 'Odejít · hostuje $name';
  }

  @override
  String watchPartyStartedBy(String name) {
    return 'Uživatel $name spustil společné sledování';
  }

  @override
  String watchPartyInLobbyCount(String title, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$title · $count v lobby',
      many: '$title · $count v lobby',
      few: '$title · $count v lobby',
      one: '$title · $count v lobby',
    );
    return '$_temp0';
  }

  @override
  String get watchPartyFirstOnHome =>
      'Je jako první v sekci Společné sledování na obrazovce Domů';

  @override
  String watchPartyAddServerQuestion(String address) {
    return 'Tato pozvánka je pro server, který ještě nemáte přidaný: $address. Chcete-li se připojit, přidejte ho a přihlaste se.';
  }

  @override
  String get disk => 'Disk';

  @override
  String get openInBrowser => 'Otevřít v prohlížeči';

  @override
  String get achievementBadges => 'Odznaky za úspěchy';

  @override
  String get achievementBadgesSubtitle =>
      'Odznaky, hodnosti a úkoly získané za sledování';

  @override
  String get achievementsBadges => 'Odznaky';

  @override
  String achievementsBadgeCount(int unlocked, int total) {
    return '$unlocked z $total odznaků';
  }

  @override
  String get achievementsUnlockToasts => 'Oznámení o odemčení';

  @override
  String get achievementsUnlockToastsSubtitle =>
      'Zobrazit oznámení při odemknutí odznaku';

  @override
  String get achievementsUnlockedNotification => 'Úspěch odemčen';

  @override
  String achievementsUnlockedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Odemčeno $count úspěchů',
      many: 'Odemčeno $count úspěchu',
      few: 'Odemčeny $count úspěchy',
      one: 'Odemčen $count úspěch',
    );
    return '$_temp0';
  }

  @override
  String achievementsUnlockedMore(int count) {
    return '+$count další';
  }

  @override
  String get achievementsQuests => 'Úkoly';

  @override
  String achievementsQuestCount(int count) {
    return 'Dokončeno: $count';
  }

  @override
  String get achievementsLeaderboard => 'Žebříček';

  @override
  String get achievementsLeaderboardSubtitle =>
      'Jak si stojíte ve srovnání s ostatními uživateli na tomto serveru';

  @override
  String get achievementsRecap => 'Rekapitulace';

  @override
  String get achievementsRecapSubtitle => 'Co jste nedávno zhlédli';

  @override
  String get achievementsLibraryCompletion => 'Dokončení knihovny';

  @override
  String achievementsLibraryCount(int count) {
    return 'Knihovny: $count';
  }

  @override
  String achievementsScore(int score) {
    return '$score bodů';
  }

  @override
  String get achievementsScoreLabel => 'Skóre';

  @override
  String get achievementsTopRank => 'Dosažena nejvyšší hodnost';

  @override
  String achievementsPointsToNextRank(int points, String tier) {
    return '$points b. do hodnosti $tier';
  }

  @override
  String achievementsCurrentStreak(int days) {
    return 'Denní série: $days';
  }

  @override
  String achievementsBestStreak(int days) {
    return 'Nejlepší: $days dní';
  }

  @override
  String get achievementsShowcase => 'Vitrína';

  @override
  String get achievementsUnlocked => 'Odemčeno';

  @override
  String get achievementsLocked => 'Uzamčené';

  @override
  String get achievementsNothingHere => 'Zatím tu nic není.';

  @override
  String get achievementsHiddenBadge => 'Skrytý úspěch';

  @override
  String achievementsUnlockedOn(String date) {
    return 'Odemčeno $date';
  }

  @override
  String achievementsPoints(int points) {
    return 'Body: $points';
  }

  @override
  String get achievementsDailyQuests => 'Denní';

  @override
  String get achievementsWeeklyQuests => 'Týdně';

  @override
  String achievementsQuestReward(int points) {
    return '+$points';
  }

  @override
  String get achievementsRerollDaily => 'Vyměnit denní úkoly';

  @override
  String get achievementsRerollWeekly => 'Vyměnit týdenní úkoly';

  @override
  String get achievementsRerollOffer => 'Vyměnit tuto sadu za jinou';

  @override
  String get achievementsRerollSpentDaily =>
      'Dnes využito, obnoví se o půlnoci (UTC)';

  @override
  String get achievementsRerollSpentWeekly =>
      'Tento týden využito, obnoví se v pondělí (UTC)';

  @override
  String get achievementsRerollConfirm => 'Vyměnit tyto úkoly?';

  @override
  String get achievementsRerollConfirmBody =>
      'Máte jednu denní a jednu týdenní výměnu a tato akce ji spotřebuje.';

  @override
  String get achievementsRerollFailed => 'Úkoly se nepodařilo obměnit.';

  @override
  String get achievementsSuggested => 'Doporučené tituly ke zhlédnutí';

  @override
  String get achievementsNoSuggestions => 'Pro tento odznak není co doporučit.';

  @override
  String get achievementsProgressLabel => 'Postup';

  @override
  String get achievementsLoadout => 'Vybavení';

  @override
  String get achievementsLoadoutSubtitle => 'Skóre k útratě a vaše bonusy';

  @override
  String get achievementsAppearance => 'Vzhled';

  @override
  String get achievementsAppearanceSubtitle =>
      'Avatar a titul na vašem profilu';

  @override
  String get achievementsAvatars => 'Avatary';

  @override
  String get achievementsTitles => 'Tituly';

  @override
  String get achievementsEquipped => 'Používá se';

  @override
  String get achievementsOwned => 'Vlastněno';

  @override
  String achievementsEarnedAt(int score) {
    return 'Získáte při celkovém skóre $score';
  }

  @override
  String get achievementsAppearanceEmpty =>
      'Tento server nenabízí žádné avatary ani tituly.';

  @override
  String get achievementsAppearanceFailed =>
      'Vzhled profilu se nepodařilo změnit.';

  @override
  String get achievementsPowerUps => 'Bonusy';

  @override
  String get achievementsStats => 'Statistiky';

  @override
  String get achievementsStatsSubtitle => 'Vaše rekordy a jak si server vede';

  @override
  String get achievementsStatsWatched => 'Zhlédnuto';

  @override
  String get achievementsStatsBests => 'Rekordy';

  @override
  String get achievementsStatsHabits => 'Návyky';

  @override
  String get achievementsStatsVariety => 'Rozmanitost';

  @override
  String get achievementsStatsServer => 'Tento server';

  @override
  String get achievementsStatsClock => 'Kdy se díváte';

  @override
  String get achievementsStatItems => 'Zhlédnuté položky';

  @override
  String get achievementsStatMovies => 'Zhlédnuté filmy';

  @override
  String get achievementsStatSeries => 'Dokončené seriály';

  @override
  String get achievementsStatHours => 'Hodiny sledování';

  @override
  String get achievementsStatDays => 'Dny sledování';

  @override
  String get achievementsStatRewatches => 'Opakovaná zhlédnutí';

  @override
  String get achievementsStatBestWatchStreak => 'Nejdelší série sledování';

  @override
  String get achievementsStatBestLoginStreak => 'Nejlepší série přihlášení';

  @override
  String get achievementsStatMostEpisodes => 'Nejvíce dílů za den';

  @override
  String get achievementsStatMostMovies => 'Nejvíce filmů za den';

  @override
  String get achievementsStatLongestItem => 'Nejdelší jednotlivá položka';

  @override
  String get achievementsStatBestCombo => 'Nejlepší kombo';

  @override
  String get achievementsStatLateNight => 'Pozdní noční sledování';

  @override
  String get achievementsStatEarlyMorning => 'Brzké ranní relace';

  @override
  String get achievementsStatWeekend => 'Víkendové relace';

  @override
  String get achievementsStatDaysSignedIn => 'Dny s přihlášením';

  @override
  String get achievementsStatLibraries => 'Navštívené knihovny';

  @override
  String get achievementsStatGenres => 'Zhlédnuté žánry';

  @override
  String get achievementsStatDecades => 'Zhlédnutá desetiletí';

  @override
  String get achievementsStatCountries => 'Zhlédnuté země';

  @override
  String get achievementsStatLanguages => 'Sledované jazyky';

  @override
  String get achievementsStatUsers => 'Uživatelé';

  @override
  String get achievementsStatBadgesUnlocked => 'Odemčené odznaky';

  @override
  String get achievementsStatScoreEarned => 'Získané skóre';

  @override
  String get achievementsStatCommonBadge => 'Nejčastější odznak';

  @override
  String get achievementsActivity => 'Aktivita';

  @override
  String get achievementsActivitySubtitle => 'Co server v poslední době odemkl';

  @override
  String achievementsActivityUnlocked(String user, String badge) {
    return '$user má odemčený odznak $badge';
  }

  @override
  String get achievementsShop => 'Obchod';

  @override
  String get achievementsShopSubtitle => 'Utratit skóre za další bonusy';

  @override
  String achievementsShopPack(String name, int count) {
    return '$name ×$count';
  }

  @override
  String get achievementsShopEmpty => 'Momentálně není nic k prodeji.';

  @override
  String get achievementsBuyConfirm => 'Koupit tuto položku?';

  @override
  String get achievementsBuyConfirmBody =>
      'Odečte se přímo z vašeho bodového konta.';

  @override
  String get achievementsBuyFailed => 'Nákup se nepodařilo dokončit.';

  @override
  String get achievementsScoreBank => 'Zůstatek skóre';

  @override
  String get achievementsBoost => 'Bonus XP';

  @override
  String get achievementsBoostBody =>
      'Zdvojnásobí skóre na hodinu. Dalším použitím se odpočet hodiny spustí znovu.';

  @override
  String get achievementsDoubleCredit => 'Dvojité započítání';

  @override
  String get achievementsDoubleCreditBody =>
      'Příští dokončený titul se do odznaků započítá dvakrát.';

  @override
  String get achievementsStreakFreeze => 'Zmrazení série';

  @override
  String get achievementsStreakFreezeBody =>
      'Pokryje jeden vynechaný den. V zásobě lze mít jen jeden kus.';

  @override
  String achievementsPowerUpHeld(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Vlastníte $count',
      many: 'Vlastníte $count',
      few: 'Vlastníte $count',
      one: 'Vlastníte $count',
      zero: 'Nevlastníte žádné',
    );
    return '$_temp0';
  }

  @override
  String get achievementsPowerUpActive => 'Právě aktivní';

  @override
  String get achievementsUsePowerUp => 'Použít toto vylepšení?';

  @override
  String get achievementsUsePowerUpBody => 'Spotřebuje se hned po potvrzení.';

  @override
  String get achievementsPowerUpFailed =>
      'Toto vylepšení se nepodařilo použít.';

  @override
  String get achievementsHours => 'Hodiny';

  @override
  String get achievementsStreak => 'Série';

  @override
  String get achievementsPeriodWeek => 'Týden';

  @override
  String get achievementsPeriodMonth => 'Měsíc';

  @override
  String get achievementsPeriodYear => 'Rok';

  @override
  String achievementsDaysWatched(int count) {
    return 'Dny sledování: $count';
  }

  @override
  String achievementsBadgesEarned(int count) {
    return 'Získané odznaky: $count';
  }

  @override
  String get achievementsTopDirectors => 'Nejsledovanější režiséři';

  @override
  String get achievementsTopActors => 'Nejsledovanější herci';

  @override
  String get achievementsLoadFailed => 'Vaše úspěchy se nepodařilo načíst.';

  @override
  String get friends => 'Přátelé';

  @override
  String get friendsSubtitle =>
      'Zjistěte, kdo je online, a chatujte s lidmi na tomto serveru';

  @override
  String get friendsShowButton => 'Zobrazit tlačítko Přátelé';

  @override
  String get friendsShowButtonSubtitle =>
      'Přátelé a chat z pluginu Achievement Badges';

  @override
  String get friendsMessages => 'Zprávy';

  @override
  String friendsUnreadCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nepřečtených zpráv',
      many: '$count nepřečtené zprávy',
      few: '$count nepřečtené zprávy',
      one: '$count nepřečtená zpráva',
      zero: 'Žádné nepřečtené zprávy',
    );
    return '$_temp0';
  }

  @override
  String get friendsRequests => 'Žádosti o přátelství';

  @override
  String friendsRequestCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count na vás čeká',
      many: '$count na vás čeká',
      few: '$count na vás čekají',
      one: '$count na vás čeká',
      zero: 'Nic nečeká',
    );
    return '$_temp0';
  }

  @override
  String get friendsAdd => 'Přidat přátele';

  @override
  String get friendsAddSubtitle => 'Najděte lidi na tomto serveru';

  @override
  String get friendsPrivacy => 'Soukromí';

  @override
  String get friendsPrivacySubtitle => 'Co mohou vidět vaši přátelé';

  @override
  String get friendsOnline => 'Online';

  @override
  String get friendsOffline => 'Offline';

  @override
  String get friendsNone =>
      'Zatím žádní přátelé. Přidejte lidi z tohoto serveru, aby se zde zobrazili.';

  @override
  String friendsWatching(String title) {
    return 'Sleduje: $title';
  }

  @override
  String friendsLastWatched(String title) {
    return 'Naposledy zhlédnuto: $title';
  }

  @override
  String friendsLastSeen(String time) {
    return 'Naposledy online $time';
  }

  @override
  String get friendsLoadFailed =>
      'Obsah se nepodařilo načíst. Zkontrolujte připojení a zkuste to znovu.';

  @override
  String get friendsActionFailed =>
      'To se nepovedlo. Zkuste to za chvíli znovu.';

  @override
  String get friendsIncoming => 'Čekají na vás';

  @override
  String get friendsOutgoing => 'Vámi odeslané';

  @override
  String get friendsNoRequests => 'Žádné žádosti o přátelství.';

  @override
  String get friendsAccept => 'Přijmout';

  @override
  String get friendsDecline => 'Pokles';

  @override
  String get friendsCancelRequest => 'Zrušit žádost';

  @override
  String friendsRequestFrom(String name) {
    return '$name si vás chce přidat mezi přátele';
  }

  @override
  String friendsCancelRequestBody(String name) {
    return 'Zrušit žádost o přátelství odeslanou uživateli $name?';
  }

  @override
  String get friendsSearchHint => 'Hledat lidi';

  @override
  String get friendsNoMatches => 'Tomuto jménu nikdo neodpovídá.';

  @override
  String friendsRequestSent(String name) {
    return 'Žádost odeslána uživateli $name';
  }

  @override
  String get friendsSendRequest => 'Přidat mezi přátele';

  @override
  String get friendsSendMessage => 'Poslat zprávu';

  @override
  String friendsOpenItem(String title) {
    return 'Otevřít $title';
  }

  @override
  String get friendsRemove => 'Odebrat z přátel';

  @override
  String friendsRemoveBody(String name) {
    return 'Odebrat uživatele $name z přátel? Později si ho můžete znovu přidat.';
  }

  @override
  String get friendsBlock => 'Zablokovat';

  @override
  String get friendsUnblock => 'Odblokovat';

  @override
  String friendsBlockBody(String name) {
    return 'Zablokovat uživatele $name? Nebudete si moci navzájem posílat přímé zprávy. Společné skupinové chaty zůstanou otevřené.';
  }

  @override
  String friendsUnblockBody(String name) {
    return 'Odblokovat uživatele $name?';
  }

  @override
  String get friendsBlocked => 'Zablokovaní uživatelé';

  @override
  String friendsProfileHidden(String name) {
    return '$name má soukromý profil.';
  }

  @override
  String get friendsAppearOffline => 'Zobrazovat se jako offline';

  @override
  String get friendsAppearOfflineSubtitle =>
      'Přátelé vás vždy uvidí jako offline';

  @override
  String get friendsHideNowPlaying => 'Skrýt, co sleduji';

  @override
  String get friendsHideNowPlayingSubtitle =>
      'Přátelé vás stále uvidí online, ale neuvidí, co právě přehráváte';

  @override
  String get friendsHideLastWatched => 'Skrýt naposledy zhlédnuté';

  @override
  String get friendsHideLastWatchedSubtitle =>
      'Když jste offline, přátelé neuvidí, co jste naposledy zhlédli';

  @override
  String get friendsMessageNotifications => 'Oznámení o zprávách';

  @override
  String get friendsMessageNotificationsSubtitle =>
      'Zobrazit banner, když vám přítel pošle zprávu';

  @override
  String get friendsMuteDuringPlayback => 'Ztlumit během přehrávání';

  @override
  String get friendsMuteDuringPlaybackSubtitle =>
      'Žádné bannery zpráv během přehrávání videa nebo hry';

  @override
  String get friendsSaveFailed => 'Vaše nastavení se nepodařilo uložit.';

  @override
  String get chatNew => 'Nová zpráva';

  @override
  String get chatNewSubtitle => 'Zahájit chat s přítelem';

  @override
  String get chatNewGroup => 'Nová skupina';

  @override
  String get chatNewGroupSubtitle => 'Chatujte s několika přáteli najednou';

  @override
  String get chatNone => 'Zatím žádné zprávy.';

  @override
  String get chatYou => 'Vy';

  @override
  String chatYouSaid(String text) {
    return 'Vy: $text';
  }

  @override
  String get chatPhoto => 'Fotografie';

  @override
  String get chatEmoji => 'Emoji';

  @override
  String get chatEmojiSearch => 'Hledat emoji';

  @override
  String get chatNoRecentEmoji => 'Žádná nedávno použitá emoji';

  @override
  String get chatViewPhoto => 'Zobrazit fotku';

  @override
  String get chatHint => 'Napsat zprávu';

  @override
  String get chatAttach => 'Odeslat fotku';

  @override
  String get chatEdited => 'upraveno';

  @override
  String get chatSeen => 'Zobrazeno';

  @override
  String get chatSent => 'Odesláno';

  @override
  String get chatEditing => 'Úprava zprávy';

  @override
  String get chatMessageOptions => 'Možnosti zprávy';

  @override
  String get chatDeleteBody => 'Smazat tuto zprávu pro všechny?';

  @override
  String get chatClear => 'Vymazat konverzaci';

  @override
  String get chatClearBody =>
      'Smazat všechny zprávy v tomto chatu pro všechny účastníky?';

  @override
  String get chatGroupInfo => 'Informace o skupině';

  @override
  String get chatGroupName => 'Název skupiny';

  @override
  String chatMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count členů',
      many: '$count člena',
      few: '$count členové',
      one: '$count člen',
    );
    return '$_temp0';
  }

  @override
  String get chatOwner => 'Vlastník';

  @override
  String get chatAdmin => 'Správce';

  @override
  String get chatMakeAdmin => 'Nastavit jako správce';

  @override
  String get chatRemoveAdmin => 'Odebrat oprávnění správce';

  @override
  String get chatRemoveMember => 'Odebrat ze skupiny';

  @override
  String get chatAddMember => 'Přidat lidi';

  @override
  String get chatNobodyToAdd => 'Není už koho přidat.';

  @override
  String get chatLeave => 'Opustit skupinu';

  @override
  String get chatLeaveBody =>
      'Chcete opustit tuto skupinu? Pro opětovné připojení vás bude muset někdo znovu přidat.';

  @override
  String get chatCreate => 'Vytvořit skupinu';

  @override
  String get chatPickMembers => 'Vyberte alespoň dva přátele';

  @override
  String chatNewMessageFrom(String name) {
    return 'Nová zpráva od uživatele $name';
  }

  @override
  String get chatImageTooLarge => 'Tento obrázek přesahuje 8 MB.';

  @override
  String get chatImageUnsupported =>
      'Odesílat lze pouze obrázky ve formátu PNG, JPEG, GIF a WebP.';

  @override
  String get embeddedBrowserNotAvailable =>
      'Vestavěný prohlížeč není na této platformě k dispozici.';

  @override
  String get adminRestartServerConfirmation =>
      'Opravdu chcete restartovat server?';

  @override
  String get adminShutdownServerConfirmation =>
      'Opravdu chcete server vypnout? Budete jej muset restartovat ručně.';

  @override
  String get internal => 'Vnitřní';

  @override
  String get idle => 'Líný';

  @override
  String get os => 'OS';

  @override
  String get adminNoUsersFound => 'Nebyli nalezeni žádní uživatelé';

  @override
  String get adminNoUsersMatchSearch =>
      'Vašemu vyhledávání neodpovídají žádní uživatelé';

  @override
  String get adminNoDevicesFound => 'Nebyla nalezena žádná zařízení';

  @override
  String get adminNoDevicesMatchCurrentFilters =>
      'Aktuálním filtrům neodpovídá žádná zařízení';

  @override
  String get remoteAccess => 'Vzdálený přístup';

  @override
  String get localOnly => 'Pouze místní';

  @override
  String get adminMediaAnalyticsLoadFailed =>
      'Načtení analýzy médií se nezdařilo';

  @override
  String get analyticsCombinedAcrossLibraries =>
      'Kombinovaná analýza napříč všemi knihovnami médií.';

  @override
  String get analyticsTopArtists => 'Nejlepší umělci';

  @override
  String get analyticsTopAuthors => 'Nejlepší autoři';

  @override
  String get analyticsTopContributors => 'Hlavní přispěvatelé';

  @override
  String analyticsLibrariesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count knihoven',
      many: '$count knihovny',
      few: '$count knihovny',
      one: '1 knihovna',
    );
    return '$_temp0';
  }

  @override
  String get analyticsNoIndexedMediaTotals =>
      'Pro tento výběr zatím nejsou k dispozici žádné součty indexovaných médií.';

  @override
  String get analyticsLibraryDetails => 'Podrobnosti o knihovně';

  @override
  String get analyticsLibraryBreakdown => 'Členění knihovny';

  @override
  String get analyticsNoLibrariesAvailable =>
      'Nejsou k dispozici žádné knihovny.';

  @override
  String get analyticsLibraryShare => 'Podíl položek podle knihovny';

  @override
  String get analyticsTopRating => 'Nejčastější hodnocení';

  @override
  String get analyticsTypicalRuntime => 'Obvyklá délka';

  @override
  String analyticsShareOfItems(String percent) {
    return '$percent % položek';
  }

  @override
  String get adminServerAdministrationTitle => 'Správa serveru';

  @override
  String get adminServerPathData => 'Data';

  @override
  String get adminServerPathImageCache => 'Mezipaměť obrázků';

  @override
  String get adminServerPathCache => 'Mezipaměť';

  @override
  String get adminServerPathLogs => 'Protokoly';

  @override
  String get adminServerPathMetadata => 'Metadata';

  @override
  String get adminServerPathTranscode => 'Překódovat';

  @override
  String get adminServerPathWeb => 'Web';

  @override
  String get adminNoServerPathsReturned =>
      'Tento server nevrátil žádné cesty k serveru.';

  @override
  String adminPercentUsed(int percent) {
    return '$percent% využito';
  }

  @override
  String get userActivity => 'Aktivita uživatele';

  @override
  String get systemEvents => 'Systémové události';

  @override
  String get needsAttention => 'Vyžaduje pozornost';

  @override
  String get homeVideos => 'Domácí videa';

  @override
  String get mixedContent => 'Smíšený obsah';

  @override
  String get homeVideosAndPhotos => 'Domácí videa a fotografie';

  @override
  String get mixedMoviesAndShows => 'Smíšené filmy a pořady';

  @override
  String get dolbyVision => 'Dolby Vision';

  @override
  String get noRecordingsFound => 'Nebyly nalezeny žádné nahrávky';

  @override
  String noImagePagesFoundInArchive(String extension) {
    return 'V archivu .$extension nebyly nalezeny žádné stránky s obrázky.';
  }

  @override
  String embeddedRendererFailed(int code, String description) {
    return 'Vestavěný renderer selhal ($code): $description';
  }

  @override
  String epubRendererFailed(int code, String description) {
    return 'Vykreslování EPUB se nezdařilo ($code): $description';
  }

  @override
  String missingLocalFileForReader(String uri) {
    return 'Chybí místní soubor pro čtečku: $uri';
  }

  @override
  String httpStatusWhileOpeningBookData(int status, String uri) {
    return 'HTTP $status při otevírání dat knihy z $uri';
  }

  @override
  String get noReadableBookEndpointAvailable =>
      'Není k dispozici žádný čitelný koncový bod knihy';

  @override
  String unsupportedComicArchiveFormat(String extension) {
    return 'Nepodporovaný formát archivu komiksu: .$extension';
  }

  @override
  String get cbrExtractionPluginUnavailable =>
      'Plugin pro extrakci CBR není na této platformě dostupný.';

  @override
  String get failedToExtractCbrArchive =>
      'Nepodařilo se extrahovat archiv .cbr.';

  @override
  String get cb7ExtractionUnavailable =>
      'Extrakce CB7 není na této platformě k dispozici.';

  @override
  String get cb7ExtractionPluginUnavailable =>
      'Zásuvný modul pro extrakci CB7 není na této platformě dostupný.';

  @override
  String get autoHdrSwitching => 'Automatické přepínání HDR';

  @override
  String get autoHdrSwitchingDescription =>
      'Automaticky povolte HDR pro přehrávání videa HDR a obnovte režim zobrazení při ukončení.';

  @override
  String get whenFullscreen => 'Při zobrazení na celou obrazovku';

  @override
  String get changeArtwork => 'Změnit grafiku';

  @override
  String get missing => 'Chybí';

  @override
  String get clearAllArtworkButton => 'Odstranit veškerou grafiku?';

  @override
  String get clearAllArtworkWarning =>
      'Opravdu chcete odstranit veškerou staženou grafiku?';

  @override
  String get confirmClear => 'Potvrdit odstranění';

  @override
  String confirmClearMessage(String itemType) {
    return 'Opravdu chcete odstranit tuto položku: $itemType?';
  }

  @override
  String get uploadButton => 'Nahrát?';

  @override
  String get resolutionLabel => 'Rozlišení: ';

  @override
  String get onlyShowInterfaceLanguage =>
      'Zobrazovat pouze grafiku v jazyce rozhraní';

  @override
  String get confirmClearAll => 'Potvrdit odstranění všeho';

  @override
  String get imageUploadSuccess => 'Obrázek byl úspěšně nahrán!';

  @override
  String imageUploadFailed(String error) {
    return 'Nahrání obrázku se nezdařilo: $error';
  }

  @override
  String imageDownloadFailed(String error) {
    return 'Nastavení obrázku se nezdařilo: $error';
  }

  @override
  String imageDeleteFailed(String error) {
    return 'Smazání obrázku se nezdařilo: $error';
  }

  @override
  String clearAllArtworkFailed(String error) {
    return 'Odstranění veškeré grafiky se nezdařilo: $error';
  }

  @override
  String get yes => 'Ano';

  @override
  String get posterCategory => 'Plakát';

  @override
  String get backdropsCategory => 'Pozadí';

  @override
  String get bannerCategory => 'Banner';

  @override
  String get logoCategory => 'Logo';

  @override
  String get thumbnailCategory => 'Náhled';

  @override
  String get artCategory => 'Grafika';

  @override
  String get discArtCategory => 'Grafika disku';

  @override
  String get screenshotCategory => 'Snímek obrazovky';

  @override
  String get boxCoverCategory => 'Přední obal';

  @override
  String get boxRearCoverCategory => 'Zadní obal';

  @override
  String get menuArtCategory => 'Grafika nabídky';

  @override
  String get confirmItemPoster => 'plakát';

  @override
  String get confirmItemBackdrop => 'pozadí';

  @override
  String get confirmItemBanner => 'banner';

  @override
  String get confirmItemLogo => 'logo';

  @override
  String get confirmItemThumbnail => 'náhled';

  @override
  String get confirmItemArt => 'grafika';

  @override
  String get confirmItemDiscArt => 'grafika disku';

  @override
  String get confirmItemScreenshot => 'snímek obrazovky';

  @override
  String get confirmItemBoxCover => 'přední obal';

  @override
  String get confirmItemBoxRearCover => 'zadní obal';

  @override
  String get confirmItemMenuArt => 'grafika nabídky';

  @override
  String get resolutionAll => 'Vše';

  @override
  String get resolutionHigh => 'Vysoké (1080p+)';

  @override
  String get resolutionMedium => 'Střední (720p)';

  @override
  String get resolutionLow => 'Nízké (<720p)';

  @override
  String get sources => 'Zdroje';

  @override
  String get audiobookChapters => 'Kapitoly';

  @override
  String get audiobookBookmarks => 'Záložky';

  @override
  String get audiobookNotes => 'Poznámky';

  @override
  String get audiobookQueue => 'Fronta';

  @override
  String get audiobookTimeline => 'Časová osa';

  @override
  String get audiobookTimelineEmpty => 'Časová osa je prázdná';

  @override
  String get audiobookFocusedTimeline => 'Přiblížená časová osa';

  @override
  String get audiobookFullTimeline => 'Celá časová osa';

  @override
  String get audiobookExportBookmarks => 'Exportovat záložky';

  @override
  String get audiobookExportNotes => 'Exportovat poznámky';

  @override
  String get audiobookExportAll => 'Exportovat vše';

  @override
  String audiobookExportSuccess(String path) {
    return 'Exportováno do $path';
  }

  @override
  String audiobookExportFailed(String error) {
    return 'Export se nezdařil: $error';
  }

  @override
  String get audiobookLyrics => 'Text';

  @override
  String get audiobookAddBookmark => 'Přidat záložku';

  @override
  String get audiobookAddNote => 'Přidat poznámku';

  @override
  String get audiobookEditNote => 'Upravit poznámku';

  @override
  String get audiobookNoteHint => 'Napište si poznámku k tomuto místu';

  @override
  String get audiobookSleepTimer => 'Časovač vypnutí';

  @override
  String get audiobookSleepOff => 'Vypnuto';

  @override
  String get audiobookSleepEndOfChapter => 'Konec kapitoly';

  @override
  String get audiobookSleepCustom => 'Vlastní';

  @override
  String audiobookSleepRemaining(String remaining) {
    return 'Zbývá $remaining';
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
  String get audiobookPlaybackSpeed => 'Rychlost přehrávání';

  @override
  String get audiobookRemainingTime => 'Zbývá';

  @override
  String get audiobookElapsedTime => 'Uplynulo';

  @override
  String audiobookSkipBackSeconds(int seconds) {
    return 'Zpět o $seconds s';
  }

  @override
  String audiobookSkipForwardSeconds(int seconds) {
    return 'Vpřed o $seconds s';
  }

  @override
  String get audiobookPreviousChapter => 'Předchozí kapitola';

  @override
  String get audiobookNextChapter => 'Další kapitola';

  @override
  String audiobookChapterIndicator(int current, int total) {
    return 'Kapitola $current z $total';
  }

  @override
  String get audiobookNoChapters => 'Žádné kapitoly';

  @override
  String get audiobookNoBookmarks => 'Zatím žádné záložky';

  @override
  String get audiobookNoNotes => 'Zatím žádné poznámky';

  @override
  String audiobookBookmarkAdded(String position) {
    return 'Záložka přidána na $position';
  }

  @override
  String get audiobookSpeedReset => 'Obnovit na 1,0×';

  @override
  String audiobookSpeedCustomLabel(String value) {
    return '$value×';
  }

  @override
  String get audiobookSave => 'Uložit';

  @override
  String get audiobookCancel => 'Zrušit';

  @override
  String get audiobookDelete => 'Smazat';

  @override
  String get subtitlePreferencesDescription =>
      'Změňte režimy titulků, výchozí jazyky, vzhled a možnosti vykreslování.';

  @override
  String get subtitleRendering => 'Vykreslování titulků';

  @override
  String get displayOptions => 'Možnosti zobrazení';

  @override
  String get releaseDateAscending => 'Datum vydání (vzestupně)';

  @override
  String get releaseDateDescending => 'Datum vydání (sestupně)';

  @override
  String get groupContributions => 'Seskupit příspěvky';

  @override
  String get groupMultipleRoles => 'Seskupit více rolí';

  @override
  String get libraryWriteAccessWarningTitle =>
      'Upozornění na přístup pro zápis do knihovny';

  @override
  String get libraryWriteAccessHowToFix => 'Jak to napravit:';

  @override
  String get libraryWriteAccessFixSteps =>
      '1. Udělte uživateli služby Jellyfin (např. jellyfin nebo Docker PUID/PGID) oprávnění k zápisu do složek vaší mediální knihovny na serveru.\n\n2. Nebo přejděte na nástěnce Jellyfin do sekce Knihovny, upravte tuto knihovnu a vypněte možnost „Ukládat grafiku do složek s médii“, aby se grafika ukládala do interní databáze Jellyfinu.';

  @override
  String get dismiss => 'Zavřít';

  @override
  String libraryWriteAccessProactiveBody(
    String libraryName,
    String failedPath,
  ) {
    return 'Vaše knihovna „$libraryName“ je nastavena tak, aby ukládala grafiku přímo do složek s médii (je zapnutá možnost „Ukládat grafiku do složek s médii“). Jellyfin však otestoval přístup pro zápis a nemá oprávnění zapisovat soubory do tohoto adresáře:\n\n$failedPath';
  }

  @override
  String get libraryWriteAccessReactiveBody =>
      'Vypadá to, že se Jellyfinu nepodařilo aktualizovat grafiku. Vaše knihovna je nastavena tak, aby ukládala grafiku přímo do složek s médii (je zapnutá možnost „Ukládat grafiku do složek s médii“). Tato chyba obvykle nastává, když proces serveru Jellyfin nemá oprávnění zapisovat soubory do vašich adresářů s médii.';

  @override
  String get replay => 'Přehrát znovu';

  @override
  String get fileInformation => 'Informace o souboru';

  @override
  String fileSizeFormat(Object size, Object format) {
    return 'Velikost: $size  •  Formát: $format';
  }

  @override
  String dateCreatedFormat(Object date) {
    return 'Datum přidání: $date';
  }

  @override
  String showAllAudioTracks(int count) {
    return 'Zobrazit všechny zvukové stopy ($count)';
  }

  @override
  String showAllSubtitleTracks(int count) {
    return 'Zobrazit všechny titulkové stopy ($count)';
  }

  @override
  String get checkingDirectPlay =>
      'Kontroluje se možnost přímého přehrávání...';

  @override
  String get directPlayCapabilityLabel => 'Možnost přímého přehrávání: ';

  @override
  String get forced => 'Vynucené';

  @override
  String get transcodeContainerNotSupported =>
      'Formát kontejneru přehrávač nepodporuje.';

  @override
  String get transcodeVideoCodecNotSupported => 'Video kodek není podporován.';

  @override
  String get transcodeAudioCodecNotSupported =>
      'Zvukový kodek není podporován.';

  @override
  String get transcodeSubtitleCodecNotSupported =>
      'Formát titulků není podporován (vyžaduje vypálení do obrazu).';

  @override
  String get transcodeAudioProfileNotSupported =>
      'Zvukový profil není podporován.';

  @override
  String get transcodeVideoProfileNotSupported =>
      'Video profil není podporován.';

  @override
  String get transcodeVideoLevelNotSupported =>
      'Úroveň videa není podporována.';

  @override
  String get transcodeVideoResolutionNotSupported =>
      'Rozlišení videa toto zařízení nepodporuje.';

  @override
  String get transcodeVideoBitDepthNotSupported =>
      'Bitová hloubka videa není podporována.';

  @override
  String get transcodeVideoFramerateNotSupported =>
      'Snímková frekvence videa není podporována.';

  @override
  String get transcodeContainerBitrateExceedsLimit =>
      'Datový tok souboru překračuje limit přehrávače pro streamování.';

  @override
  String get transcodeVideoBitrateExceedsLimit =>
      'Datový tok videa překračuje limit pro streamování.';

  @override
  String get transcodeAudioBitrateExceedsLimit =>
      'Datový tok zvuku překračuje limit pro streamování.';

  @override
  String get transcodeAudioChannelsNotSupported =>
      'Počet zvukových kanálů není podporován.';

  @override
  String transcodeAudioCodecWithCodec(String codec) {
    return 'Zvukový kodek ($codec) není přímo podporován.';
  }

  @override
  String transcodeAudioCodecHintPassthrough(String codec) {
    return 'Tip: Pokud váš AV přijímač nebo soundbar podporuje kodek $codec, zapněte v nastavení zvuku volbu „Přímý průchod zvuku“.';
  }

  @override
  String transcodeAudioChannelsExceeded(int channels) {
    return 'Počet zvukových kanálů ($channels kan.) překračuje limit přehrávače.';
  }

  @override
  String get transcodeAudioChannelsHint =>
      'Tip: Upravte v nastavení zvuku volbu „Maximální počet zvukových kanálů“ nebo vícekanálový downmix.';

  @override
  String get transcodeSubtitleBurnInAssDisabled =>
      'Titulky ASS/SSA vyžadují překódování, protože je přímé přehrávání vypnuté.';

  @override
  String get transcodeSubtitleBurnInAssHint =>
      'Tip: Pro přímé přehrávání bez překódování zapněte v nastavení přehrávání volbu „Přímé přehrávání ASS/SSA“.';

  @override
  String get transcodeSubtitleBurnInPgsDisabled =>
      'Titulky PGS vyžadují překódování, protože je přímé přehrávání vypnuté.';

  @override
  String get transcodeSubtitleBurnInPgsHint =>
      'Tip: Pro přímé přehrávání bez překódování zapněte v nastavení přehrávání volbu „Přímé přehrávání PGS“.';

  @override
  String transcodeSubtitleNotSupportedWithCodec(String codec) {
    return 'Formát titulků ($codec) není přímo podporován a musí se vypálit do obrazu.';
  }

  @override
  String transcodeBitrateExceededWithValues(
    String fileBitrate,
    String maxBitrate,
  ) {
    return 'Datový tok souboru ($fileBitrate) překračuje nastavený limit pro streamování ($maxBitrate).';
  }

  @override
  String transcodeServerBitrateExceededWithValues(
    String fileBitrate,
    String maxBitrate,
  ) {
    return 'Datový tok souboru ($fileBitrate) překračuje limit streamování nastavený na serveru ($maxBitrate).';
  }

  @override
  String get transcodeBitrateHint =>
      'Tip: Pro povolení přímého streamování zvyšte v nastavení přehrávání volbu „Maximální datový tok streamování“.';

  @override
  String get transcodeResolutionHint =>
      'Tip: Pro povolení přímého streamování zvyšte v nastavení přehrávání volbu „Maximální rozlišení“.';

  @override
  String get transcodeVideoRangeNotSupported =>
      'Tento displej nepodporuje dynamický rozsah videa (např. Dolby Vision / HDR).';

  @override
  String get transcodeDolbyVisionProfile7ElDisabled =>
      'Přímé přehrávání rozšiřující vrstvy Dolby Vision Profile 7 je vypnuto.';

  @override
  String get transcodeDolbyVisionProfile7ElHint =>
      'Tip: Pokud to váš displej podporuje, zapněte v nastavení přehrávání volbu „Přímé přehrávání Dolby Vision Profile 7“.';

  @override
  String get transcodeDolbyVisionFallbackPreferenceTranscode =>
      'Podle uživatelského nastavení se pro záložní režim Dolby Vision upřednostňuje překódování.';

  @override
  String get transcodeDolbyVisionFallbackHint =>
      'Tip: Chcete-li se vyhnout překódování, nastavte v nastavení přehrávání volbu „Záložní režim Dolby Vision“ na „Přehrát jako HDR10“.';

  @override
  String get transcodeDisplayReportsNoHdr =>
      'Připojený displej nehlásí podporu HDR ani Dolby Vision.';

  @override
  String get transcodeDisplayLacksHdr10ForFallback =>
      'Připojenému displeji chybí podpora HDR10 potřebná pro záložní režim Dolby Vision.';

  @override
  String get transcodeAudioSampleRateNotSupported =>
      'Vzorkovací frekvence zvuku není podporována.';

  @override
  String get transcodeAudioBitDepthNotSupported =>
      'Bitová hloubka zvuku není podporována.';

  @override
  String get transcodeRefFramesNotSupported =>
      'Počet referenčních snímků videa překračuje limity přehrávače.';

  @override
  String get transcodeAnamorphicVideoNotSupported =>
      'Anamorfní video není podporováno.';

  @override
  String get transcodeInterlacedVideoNotSupported =>
      'Prokládané video není podporováno.';

  @override
  String get transcodeSecondaryAudioNotSupported =>
      'Sekundární zvuková stopa vyžaduje překódování.';

  @override
  String get transcodeDirectPlayError =>
      'Přímé přehrávání není pro tento formát médií podporováno.';

  @override
  String get sortServerOrder => 'Pořadí serverů';

  @override
  String get sortAlphabetical => 'Abecedně';

  @override
  String get sortReleaseAscending => 'Pořadí vydání (vzestupně)';

  @override
  String get sortReleaseDescending => 'Pořadí vydání (sestupně)';

  @override
  String get sortCustomDragDrop => 'Vlastní (přetažením)';

  @override
  String sortCurrent(String option) {
    return 'Řazení: $option';
  }

  @override
  String get playlistSortOptions => 'Možnosti řazení playlistu';

  @override
  String playlistSortPill(String sort) {
    return 'Řazení: $sort';
  }

  @override
  String playlistFilterPill(String filter) {
    return 'Filtr: $filter';
  }

  @override
  String get resetSort => 'Obnovit řazení';

  @override
  String rewatchSeasonEpisode(int season, int episode) {
    return 'Znovu přehrát S$season:E$episode';
  }

  @override
  String get rewatchPlaylist => 'Znovu přehrát playlist';

  @override
  String get noSubtitlesFound => 'Nebyly nalezeny žádné titulky.';

  @override
  String get adminControls => 'Ovládání pro správce';

  @override
  String get impellerRendering => 'Vykreslovací jádro (Impeller)';

  @override
  String get impellerRenderingSubtitle =>
      'Impeller je moderní GPU renderer Flutteru pro plynulejší animace a méně zadrhávání. Na některých TV boxech a starších GPU může způsobovat grafické chyby nebo černé video; v takovém případě jej vypněte. Automaticky zvolí nejlepší výchozí nastavení pro vaše zařízení. Změna se projeví po restartu Moonfinu.';

  @override
  String get impellerAuto => 'Automaticky';

  @override
  String get impellerOn => 'Zapnuto';

  @override
  String get impellerOff => 'Vypnuto';

  @override
  String get impellerRestartTitle => 'Vyžaduje restart';

  @override
  String get impellerRestartMessage =>
      'Ke změně vykreslovacího jádra je nutné Moonfin restartovat. Zavřete aplikaci a znovu ji otevřete, aby se změna projevila.';

  @override
  String get impellerCloseNow => 'Zavřít aplikaci';

  @override
  String get adminRefreshLibrary => 'Obnovit knihovnu';

  @override
  String get adminRefreshAllLibraries => 'Obnovit všechny knihovny';

  @override
  String get adminRepoSortDateOldest => 'Datum přidání (od nejstarších)';

  @override
  String get adminRepoSortDateNewest => 'Datum přidání (od nejnovějších)';

  @override
  String get adminRepoSortNameAsc => 'Abecedně (A–Z)';

  @override
  String get adminRepoSortNameDesc => 'Abecedně (Z–A)';

  @override
  String adminAnalyticsLoadingProgress(int percentage) {
    return 'Načítání analytiky serveru... $percentage %';
  }

  @override
  String get adminLibChapterImageResolutionMatchSource => 'Podle zdroje';

  @override
  String get imdbTop250Movies => 'IMDb Top 250 filmů';

  @override
  String get imdbTop250TvShows => 'IMDb Top 250 seriálů';

  @override
  String get imdbMostPopularMovies => 'Nejpopulárnější filmy podle IMDb';

  @override
  String get imdbMostPopularTvShows => 'Nejpopulárnější seriály podle IMDb';

  @override
  String get imdbLowestRatedMovies => 'Nejhůře hodnocené filmy podle IMDb';

  @override
  String get imdbTopEnglishMovies =>
      'Nejlépe hodnocené anglické filmy podle IMDb';

  @override
  String get addToWatchlist => 'Přidat do seznamu ke zhlédnutí';

  @override
  String get removeFromWatchlist => 'Odebrat ze seznamu ke zhlédnutí';

  @override
  String get watchlistUpdateFailed =>
      'Seznam ke zhlédnutí se nepodařilo aktualizovat';

  @override
  String get adminSearchParameters => 'Parametry vyhledávání';

  @override
  String get adminCurrentMetadata => 'Aktuální metadata';

  @override
  String get adminLabelYear => 'Rok';

  @override
  String get adminReplaceImages => 'Nahradit stávající obrázky';

  @override
  String get adminBackToSearch => 'Zpět ke kritériím vyhledávání';

  @override
  String get grouping => 'Seskupování';

  @override
  String get groupByType => 'Seskupit podle typu';

  @override
  String get playlistTypes => 'Typy playlistů';

  @override
  String get playlistTypeVideo => 'Video';

  @override
  String get playlistTypeMusicVideo => 'Hudební video';

  @override
  String get playlistTypeAudio => 'Zvuk (hudba)';

  @override
  String get playlistTypeAudiobook => 'Audiokniha';

  @override
  String get playlistTypeBook => 'Kniha';

  @override
  String get playlistTypePhoto => 'Fotografie';

  @override
  String get playlistTypeMixed => 'Smíšený';

  @override
  String get videoPlaylistsSection => 'Playlisty videí';

  @override
  String get musicVideoPlaylistsSection => 'Playlisty hudebních videí';

  @override
  String get audioPlaylistsSection => 'Zvukové playlisty';

  @override
  String get audiobookPlaylistsSection => 'Playlisty audioknih';

  @override
  String get bookPlaylistsSection => 'Playlisty knih';

  @override
  String get photoPlaylistsSection => 'Playlisty fotografií';

  @override
  String get mixedPlaylistsSection => 'Smíšené playlisty';

  @override
  String get currentTime => 'Aktuální čas';

  @override
  String get playbackTimeDisplay => 'Čas u ukazatele průběhu';

  @override
  String get settingsPlaybackTimeDisplayDescription =>
      'Vyberte, které časové údaje se zobrazí kolem ukazatele průběhu přehrávání.';

  @override
  String get playbackTimeTotal => 'Celková délka';

  @override
  String get playbackTimeRemaining => 'Zbývající čas';

  @override
  String get playbackTimeEndsAt => 'Končí v';

  @override
  String get playbackTimeElapsed => 'Uplynulý čas';

  @override
  String get playbackTimeVideoSection => 'Přehrávač videa';

  @override
  String get playbackTimeMusicSection => 'Hudební přehrávač';

  @override
  String get playbackTimeSlotDescription =>
      'Vyberte, co se zde zobrazí, nebo to skryjte.';

  @override
  String get playbackTimeAboveBarLeft => 'Nad lištou, vlevo';

  @override
  String get playbackTimeAboveBarCenter => 'Nad lištou, uprostřed';

  @override
  String get playbackTimeAboveBarRight => 'Nad lištou, vpravo';

  @override
  String get playbackTimeBelowBarLeft => 'Pod lištou, vlevo';

  @override
  String get playbackTimeBelowBarCenter => 'Pod lištou, uprostřed';

  @override
  String get playbackTimeBelowBarRight => 'Pod lištou, vpravo';

  @override
  String get settingsMusicPlaybackTimeDescription =>
      'Vyberte, co se má zobrazovat na pravé straně ukazatele průběhu hudby.';

  @override
  String get groupByTitle => 'Seskupit podle';

  @override
  String get groupByDecade => 'Desetiletí (rok)';

  @override
  String get groupByParentalRating => 'Věkové hodnocení';

  @override
  String get groupByStudio => 'Studio';

  @override
  String get showAlphabeticalFilters => 'Zobrazit abecedu';

  @override
  String get libraryFolderView => 'Zobrazení složek';

  @override
  String get personalRatingStyle => 'Styl osobního hodnocení';

  @override
  String get personalRatingThumbs => 'Líbí se / nelíbí se';

  @override
  String get personalRatingStars => '5 hvězdiček';

  @override
  String get personalRatingNumeric => 'Číselné hodnocení z 10';

  @override
  String get personalRatingIntervals => 'Kroky hodnocení';

  @override
  String get personalRatingIntervalWhole => 'Celé (1)';

  @override
  String get personalRatingIntervalHalf => 'Poloviční (0,5)';

  @override
  String get personalRatingIntervalQuarter => 'Čtvrtinové (0,25)';

  @override
  String get rate => 'Ohodnotit';

  @override
  String get like => 'Líbí se';

  @override
  String get dislike => 'Nelíbí se';

  @override
  String get personalRatingClear => 'Vymazat hodnocení';

  @override
  String get personalRatingRated => 'Ohodnoceno';

  @override
  String get personalRatingMine => 'Moje hodnocení';

  @override
  String get personalRatingSaveFailed => 'Hodnocení se nepodařilo uložit';

  @override
  String get increase => 'Zvýšit';

  @override
  String get decrease => 'Snížit';

  @override
  String personalRatingOutOfTen(String rating) {
    return '$rating / 10';
  }

  @override
  String personalRatingOutOfFive(String rating) {
    return '$rating / 5';
  }

  @override
  String get filterInProgress => 'Nedokončené';

  @override
  String get filterUnreleased => 'Nevydáno';

  @override
  String get filterTrailers => 'Upoutávky';

  @override
  String get filterExtras => 'Bonusy';

  @override
  String get filterThemeSongs => 'Úvodní znělky';

  @override
  String get filterThemeVideos => 'Videa na pozadí';

  @override
  String get source => 'Zdroj';

  @override
  String get years => 'Roky';

  @override
  String get audioLanguage => 'Jazyk zvuku';

  @override
  String get subtitleLanguage => 'Jazyk titulků';

  @override
  String get clearFilters => 'Zrušit filtry';

  @override
  String get seerrShortcutsRow => 'Procházení Seerr';

  @override
  String get seerrReleased => 'Vydáno';

  @override
  String get seerrMinRating => 'Minimální hodnocení';

  @override
  String get seerrMinVotes => 'Minimální počet hlasů';

  @override
  String get seerrOriginalLanguage => 'Původní jazyk';

  @override
  String get seerrRuntime => 'Doba běhu';

  @override
  String get seerrStatusReturning => 'Vrací se';

  @override
  String get seerrStatusPlanned => 'Plánováno';

  @override
  String get seerrStatusInProduction => 'Ve výrobě';

  @override
  String get seerrStatusCanceled => 'Zrušeno';

  @override
  String get seerrStatusPilot => 'Pilotní díl';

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
  String get subtitleHdrSeparate => 'Samostatný styl pro HDR';

  @override
  String get subtitleHdrSeparateSubtitle =>
      'Bílá je v HDR mnohem jasnější než v SDR, takže tlumenější styl zde zabrání oslnění';

  @override
  String get subtitleBold => 'Tučný text';

  @override
  String get subtitleStrokeWidth => 'Tloušťka obrysu textu';

  @override
  String get subtitleFont => 'Písmo';

  @override
  String get subtitleFontDescription =>
      'Písma se stáhnou z Google Fonts při prvním výběru';

  @override
  String subtitleFontDownloadFailed(String font) {
    return 'Písmo $font se nepodařilo stáhnout';
  }

  @override
  String get subtitleShadow => 'Stín textu';

  @override
  String get subtitleShadowIntensity => 'Intenzita stínu';

  @override
  String get subtitleShadowOffset => 'Odsazení stínu';

  @override
  String get subtitleShadowBlur => 'Rozmazání stínu';

  @override
  String get scrollSensitivity => 'Citlivost posouvání';

  @override
  String get scrollSensitivitySubtitle =>
      'O kolik se obsah posune při jednom kroku kolečka myši';

  @override
  String get mediaDetailsAndSpoilers => 'Podrobnosti o médiích a spoilery';

  @override
  String get openTrailersExternally => 'Otevírat upoutávky v externí aplikaci';

  @override
  String get openTrailersExternallySubtitle =>
      'Upoutávky se otevřou v aplikaci YouTube nebo v prohlížeči místo ve vestavěném přehrávači';

  @override
  String get hideDetailsMediaDescription => 'Skrýt popis média';

  @override
  String get hideDetailsMediaDescriptionSubtitle =>
      'Skryje popis filmu nebo dílu.';

  @override
  String get toggleMediaDescriptionVisibility =>
      'Přepnout viditelnost popisů médií';

  @override
  String get toggleMediaDescriptionVisibilityDescription =>
      'Skryje popisy médií na vybraných stránkách s podrobnostmi.';

  @override
  String get mediaDescriptionVisibilityTitle => 'Viditelnost popisů médií';

  @override
  String get hideMediaDescriptionMovie => 'Stránky filmů';

  @override
  String get hideMediaDescriptionMovieSubtitle =>
      'Skryje popisy na stránkách s podrobnostmi filmů';

  @override
  String get hideMediaDescriptionShow => 'Stránky seriálů';

  @override
  String get hideMediaDescriptionShowSubtitle =>
      'Skryje popisy na stránkách s podrobnostmi seriálů';

  @override
  String get hideMediaDescriptionSeason => 'Stránky řad';

  @override
  String get hideMediaDescriptionSeasonSubtitle =>
      'Skryje popisy na stránkách s podrobnostmi řad';

  @override
  String get hideMediaDescriptionEpisode => 'Stránky dílů';

  @override
  String get hideMediaDescriptionEpisodeSubtitle =>
      'Skryje popisy na stránkách s podrobnostmi dílů, v seznamech dílů řad a v panelu přehrávače';

  @override
  String get hideMediaDescriptionBoxSet => 'Stránky kolekcí';

  @override
  String get hideMediaDescriptionBoxSetSubtitle =>
      'Skryje popisy na stránkách kolekcí a sad';

  @override
  String get detailUseSeriesThumbnails => 'Použít náhledy seriálů';

  @override
  String get detailUseSeriesThumbnailsSubtitle =>
      'Nahradit na klasické stránce detailů všechny náhledy náhledem seriálu';

  @override
  String get minimalistEpisodeDetails =>
      'Podrobnosti dílů v minimalistickém stylu';

  @override
  String get minimalistEpisodeDetailsSubtitle =>
      'Zobrazí popis, délku a postup přehrávání každého dílu na kartách dílů ve stylu Minimalistický.';

  @override
  String get hideHomeMediaDescription => 'Skrýt popis média';

  @override
  String get hideHomeMediaDescriptionSubtitle =>
      'Skryje popis filmu nebo dílu.';

  @override
  String get hideHomeWatchProgress => 'Skrýt průběh sledování';

  @override
  String get hideHomeWatchProgressSubtitle =>
      'Skryje ukazatel průběhu na plakátech titulů, které jste začali sledovat.';

  @override
  String get hideHomeUnwatchedCount => 'Skrýt počet nezhlédnutých';

  @override
  String get hideHomeUnwatchedCountSubtitle =>
      'Skryje odznak s počtem dílů, které zbývá zhlédnout.';

  @override
  String get continueWatchingAndNextUpHeader =>
      'Pokračovat ve sledování a Další na řadě';

  @override
  String get setupSkip => 'Přeskočit nastavení';

  @override
  String get setupNavbarQuestion => 'Kam umístit navigaci?';

  @override
  String get setupMediaBarQuestion =>
      'Jak má vypadat horní část domovské obrazovky?';

  @override
  String get setupHomeRowsQuestion => 'Jak mají vypadat řádky?';

  @override
  String get setupDetailQuestion =>
      'Jak má vypadat film nebo seriál po otevření?';

  @override
  String get setupTourQuestion =>
      'Máte hotovo. Podívejte se, co dalšího tu najdete.';

  @override
  String get setupPlaybackLanguages => 'Jazyky přehrávání';

  @override
  String get setupOptional => 'Volitelné';

  @override
  String get setupStyleClassic => 'Klasický';

  @override
  String get setupStyleModern => 'Moderní';

  @override
  String get setupRowsClassicHint =>
      'Kompaktní. Více řad na obrazovce najednou.';

  @override
  String get setupRowsModernHint => 'Větší karty s názvy pod nimi.';

  @override
  String get setupRowsCarouselHint =>
      'Plakáty s velkým panelem podrobností pod nimi.';

  @override
  String get setupDetailClassicHint =>
      'Vše zarovnáno na střed v jednom sloupci.';

  @override
  String get setupDetailModernHint =>
      'Filmový styl se záložkami pro obsazení a bonusy.';

  @override
  String get setupStyleSpotlight => 'Reflektor';

  @override
  String get setupDetailSpotlightHint =>
      'Velký úvodní obrázek s vyskakovacími kartami pro obsazení a bonusy.';

  @override
  String get setupStyleNouveau => 'Nouveau';

  @override
  String get setupDetailNouveauHint =>
      'Na celou obrazovku se sekcemi pod sebou místo záložek.';

  @override
  String get setupStyleMinimalist => 'Minimalistický';

  @override
  String get setupDetailMinimalistHint =>
      'Grafika, jedno tlačítko Přehrát a díly.';

  @override
  String get setupStyleStage => 'Scéna';

  @override
  String get setupDetailStageHint =>
      'Plakát v popředí, pod ním tlačítko Přehrát a vedle něj podrobnosti.';

  @override
  String get setupStylePremiere => 'Premiéra';

  @override
  String get setupDetailPremiereHint =>
      'Název uprostřed přes pozadí na celou obrazovku a vše ostatní níže na stránce.';

  @override
  String get setupStyleQuickLook => 'Rychlý náhled';

  @override
  String get setupDetailQuickLookHint =>
      'Výsuvný panel přes aktuální obrazovku s tlačítkem Přehrát a základními informacemi – celou stránku otevřete jedním stisknutím.';

  @override
  String get setupStyleFrost => 'Matné sklo';

  @override
  String get setupDetailFrostHint =>
      'Název ve skleněném okně přes rozmazaný obrázek se záložkami pod tlačítky.';

  @override
  String get setupStyleMarquee => 'Marquee';

  @override
  String get setupDetailMarqueeHint =>
      'Osvětlené záložky nad názvem, tlačítko Přehrát ve tvaru vstupenky a každá část stránky na vlastní záložce.';

  @override
  String get marqueeNowShowing => 'Právě hrajeme';

  @override
  String get marqueeDirectorsWriters => 'Režiséři a scenáristé';

  @override
  String get marqueePartOf => 'Součást kolekcí';

  @override
  String marqueeEpisodeNumber(int episode) {
    return 'E$episode';
  }

  @override
  String marqueeEpisodeRange(int first, int last) {
    return 'E$first-$last';
  }

  @override
  String get marqueeDirectPlayYes => 'Přímé přehrávání na tomto zařízení';

  @override
  String get marqueeEpisodeDetails => 'Podrobnosti o dílu';

  @override
  String get marqueeOpenSeason => 'Otevřít řadu';

  @override
  String get marqueeNowReading => 'Právě čteme';

  @override
  String marqueeSeriesBook(String series, int number) {
    return '$series, kniha $number';
  }

  @override
  String marqueeChapterOf(int number, int count) {
    return 'Kapitola $number z $count';
  }

  @override
  String get marqueePerson => 'Osoba';

  @override
  String marqueeInTitles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'V $count titulech',
      many: 'V $count titulu',
      few: 'Ve $count titulech',
      one: 'V $count titulu',
    );
    return '$_temp0';
  }

  @override
  String get marqueeComingSoon => 'Již brzy';

  @override
  String get marqueeNotInLibrary => 'Není ve vaší knihovně';

  @override
  String marqueeRequestedOn(String date) {
    return 'Vyžádáno $date';
  }

  @override
  String get marqueeArtist => 'Interpret';

  @override
  String marqueeItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count položek',
      many: '$count položky',
      few: '$count položky',
      one: '$count položka',
    );
    return '$_temp0';
  }

  @override
  String marqueeFilmCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count filmů',
      many: '$count filmu',
      few: '$count filmy',
      one: '$count film',
    );
    return '$_temp0';
  }

  @override
  String marqueeFilmOf(int position, int count) {
    return '$position z $count';
  }

  @override
  String marqueeInLibrary(int count) {
    return '$count ve vaší knihovně';
  }

  @override
  String get marqueeDirectPlayNo => 'Překódování na tomto zařízení';

  @override
  String get setupNavbarStyleQuestion => 'Jak má vypadat spodní lišta?';

  @override
  String get setupTopNavbarStyleQuestion => 'Jak má vypadat horní lišta?';

  @override
  String get setupSidebarStyleQuestion => 'Jak má vypadat boční panel?';

  @override
  String get setupNavbarStyleDockHint =>
      'Plovoucí oválná lišta s popisky pod každou kartou.';

  @override
  String get setupNavbarStyleSplitHint =>
      'Vyhledávání má vlastní tlačítko a lišta se při posouvání zmenšuje.';

  @override
  String get setupNavbarStyleStripHint =>
      'Lišta přes celou šířku podél spodního okraje.';

  @override
  String get setupPickALook => 'Vyberte si vzhled';

  @override
  String get setupTourMoreHeader => 'Další možnosti čekají v Nastavení';

  @override
  String get setupTourBulletRequests => 'Požadavky Seerr';

  @override
  String get setupTourBulletThemes => 'Vlastní motivy';

  @override
  String get setupTourBulletDownloads => 'Offline stahování';

  @override
  String get setupTourBulletMore => 'A mnoho dalšího';

  @override
  String setupStepOf(int current, int total) {
    return 'Krok $current z $total';
  }

  @override
  String get setupCurrent => 'Aktuální';

  @override
  String get setupMoonbaseTitle => 'Přidat Moonbase na server';

  @override
  String get setupMoonbaseHint =>
      'Bezplatný doplněk serveru, který v aplikaci Moonfin odemkne další funkce';

  @override
  String get setupMoonbaseIntro =>
      'Moonbase je zdarma a běží na vašem serveru. Díky němu získá Moonfin:';

  @override
  String get setupMoonbaseAskAdmin =>
      'Nainstalovat jej může pouze správce serveru. Pošlete mu tento odkaz.';

  @override
  String get setupMoonbaseManualSteps =>
      'Instalace vyžaduje několik kroků na vašem serveru. Všechny najdete na tomto odkazu.';

  @override
  String get setupMoonbaseInstalling => 'Instaluje se Moonbase...';

  @override
  String get setupMoonbaseInstalled =>
      'Plugin Moonbase je nainstalovaný. Zapne se po restartu serveru, čímž se zastaví vše, co se právě přehrává.';

  @override
  String get setupMoonbaseRestarting =>
      'Server se restartuje. Moonbase se zapne, jakmile bude opět k dispozici.';

  @override
  String get moonbaseFeatureSync =>
      'Nastavení synchronizovaná mezi vašimi zařízeními';

  @override
  String get moonbaseFeatureRatings => 'Další hodnocení a recenze z TMDB';

  @override
  String get moonbaseFeatureRows => 'Vlastní řady z vašich oblíbených seznamů';

  @override
  String get moonbaseFeatureGames =>
      'Retro hry se synchronizací uložených pozic';

  @override
  String get moonbaseFeatureCalendar => 'Kalendář nadcházejících novinek';

  @override
  String get moonbaseFeatureCollections => 'Vlastní řazení pro každou kolekci';

  @override
  String get moonbaseFeatureMessages => 'Zprávy od správce vašeho serveru';

  @override
  String setupMoonbaseInstallFailed(String error) {
    return 'Plugin Moonbase se nepodařilo nainstalovat. $error';
  }

  @override
  String get setupTvHint =>
      'Nahoru a dolů pro náhled · OK pro výběr · Dvakrát Zpět pro přeskočení';

  @override
  String get setupNavbarTopHint => 'Záložky v horní části obrazovky.';

  @override
  String get setupNavbarLeftHint => 'Úzká lišta s ikonami podél levého okraje.';

  @override
  String get setupNavbarBottomHint =>
      'Karty podél spodního okraje, pohodlně v dosahu palce.';

  @override
  String get setupMediaBarMoonfinHint =>
      'Velký obrázek s překryvným názvem, podrobnostmi a popisem.';

  @override
  String get setupMediaBarMakdHint => 'Velký obrázek s výrazným logem názvu.';

  @override
  String get setupMediaBarBookshelfHint =>
      'Tituly seřazené v polici jako hřbety knih s vybraným titulem otočeným čelem.';

  @override
  String get setupMediaBarGalleryHint =>
      'Vybraný titul zvětšený do popředí s několika dalšími seřazenými vedle něj.';

  @override
  String get setupMediaBarBannerHint =>
      'Nižší banner nad řadami, takže se jich na obrazovku vejde více.';

  @override
  String get setupMediaBarAyaHint =>
      'Grafika na prvním místě v zarámovaném panelu, vaše řádky hned pod ní.';

  @override
  String get setupMediaBarOffHint =>
      'Žádná doporučená sekce. Obrazovka Domů se otevře rovnou na vašich řádcích.';

  @override
  String get runSetupAgain => 'Spustit nastavení znovu';

  @override
  String get serverMessages => 'Zprávy';

  @override
  String get serverMessagesEmpty => 'Zatím nemáte žádné zprávy ze serveru';

  @override
  String get serverMessagesMarkAllRead => 'Označit vše jako přečtené';

  @override
  String get serverMessagesShowButton => 'Zobrazit tlačítko Zprávy';

  @override
  String get serverMessagesShowButtonSubtitle =>
      'Přidá do nabídky tlačítko pro zprávy od správce serveru';

  @override
  String get showBookDiscoverTab => 'Zobrazit objevování v knižní knihovně';

  @override
  String get showBookDiscoverTabDescription =>
      'Procházejte tituly ze služeb Open Library a LibriVox v knihovnách s knihami a audioknihami';

  @override
  String get bookFoldersAsSeries => 'Považovat složky knih za série';

  @override
  String get bookFoldersAsSeriesDescription =>
      'Určovat knižní série podle složek s knihami namísto metadat jednotlivých knih';

  @override
  String get autoDownloadNewEpisodes => 'Automaticky stahovat nové díly';

  @override
  String get autoDownloadStop => 'Zastavit automatické stahování';

  @override
  String autoDownloadKeepUnwatchedSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Stahuje nové díly, maximálně $count nezhlédnutých najednou',
      many: 'Stahuje nové díly, maximálně $count nezhlédnutého najednou',
      few: 'Stahuje nové díly, maximálně $count nezhlédnuté najednou',
      one: 'Stahuje nové díly, maximálně $count nezhlédnutý najednou',
      zero: 'Stahuje každý nový díl',
    );
    return '$_temp0';
  }

  @override
  String autoDownloadStopSubtitle(String quality) {
    return 'Zapnuto • $quality';
  }

  @override
  String get autoDownloadTranscodedForegroundNote =>
      'Překódované kvality se stahují pouze tehdy, když je aplikace Moonfin otevřená. Původní kvalita se stahuje i na pozadí.';

  @override
  String get autoDownloadTranscodedRunningNote =>
      'Překódovaná stahování nelze po přerušení obnovit a začnou znovu od začátku. Stahování v původní kvalitě lze obnovit.';

  @override
  String get autoDownloadForegroundOnly =>
      'Stahuje se pouze při otevřené aplikaci Moonfin';

  @override
  String get autoDownloadQualityTitle => 'Kvalita automatického stahování';

  @override
  String autoDownloadEnabledFor(String title) {
    return 'Automatické stahování zapnuto: $title';
  }

  @override
  String autoDownloadStoppedFor(String title) {
    return 'Automatické stahování zastaveno: $title';
  }

  @override
  String get smartDownloadsSection => 'Chytré stahování';

  @override
  String get smartDownloadsEnable => 'Stahovat další díly';

  @override
  String get smartDownloadsEnableDescription =>
      'Jakmile na libovolném zařízení díl zhlédnete, aplikace Moonfin stáhne další. Takto stažené díly se po zhlédnutí smažou.';

  @override
  String get smartDownloadsKeepReady => 'Počet dílů k uchování';

  @override
  String smartDownloadsKeepReadySubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Udržuje stažených $count dalších dílů',
      many: 'Udržuje staženého $count dalšího dílu',
      few: 'Udržuje stažené $count další díly',
      one: 'Udržuje stažený $count další díl',
    );
    return '$_temp0';
  }

  @override
  String get smartDownloadsKeepReadyLowered =>
      'Již stažené díly zůstanou v zařízení. Nový počet se použije pro budoucí stahování.';

  @override
  String get autoDownloadSection => 'Automatické stahování';

  @override
  String get autoDownloadEnable => 'Zapnout automatické stahování';

  @override
  String get autoDownloadEnableSubtitle =>
      'Stahuje nové díly sledovaných seriálů. Stávající díly můžete i nadále stahovat ručně.';

  @override
  String get autoDownloadKeepUnwatched => 'Počet nezhlédnutých dílů k uchování';

  @override
  String get autoDownloadKeepAll => 'Vše';

  @override
  String get autoDownloadDelete => 'Mazání stažených dílů';

  @override
  String get autoDownloadDeleteFollowedSubtitle =>
      'Kdy odstranit díly stažené pro sledované seriály po jejich zhlédnutí';

  @override
  String get removeWatchedDownloads => 'Odstranit zhlédnuté stažené položky';

  @override
  String get removeWatchedDownloadsSubtitle =>
      'Kdy odstranit díly a filmy, které jste si stáhli. Odstraní se pouze ty, které zhlédnete po zapnutí této volby';

  @override
  String get removeWatchedAsk => 'Zeptat se';

  @override
  String get deleteFinishedDownloadTitle => 'Smazat staženou položku?';

  @override
  String deleteFinishedDownloadMessage(String title) {
    return 'Dokončili jste sledování titulu $title. Staženou kopii můžete smazat a uvolnit místo, nebo ji ponechat a už se neptat.';
  }

  @override
  String get notNow => 'Teď ne';

  @override
  String get keepDownloaded => 'Ponechat stažené';

  @override
  String get keepDownloadedSubtitle =>
      'Po zhlédnutí nikdy automaticky neodstraňovat';

  @override
  String get autoDownloadDeleteNever => 'Nikdy';

  @override
  String get autoDownloadDeleteImmediately => 'Hned po zhlédnutí';

  @override
  String get autoDownloadDeleteAfterDay => '1 den po zhlédnutí';

  @override
  String get autoDownloadDeleteAfterWeek => '1 týden po zhlédnutí';

  @override
  String get autoDownloadBackgroundRefresh => 'Kontrola na pozadí';

  @override
  String get autoDownloadBackgroundRefreshSubtitle =>
      'Povolit systému pravidelně kontrolovat nové díly, když je aplikace Moonfin zavřená';

  @override
  String get autoDownloadBackgroundRefreshDenied =>
      'Aktualizace na pozadí jsou pro aplikaci Moonfin vypnuté. Zapněte je v Nastavení systému iOS.';

  @override
  String get autoDownloadBackgroundRestrictedAndroid =>
      'Používání aplikace Moonfin na pozadí je v Nastavení systému Android omezeno.';

  @override
  String get autoDownloadCheckNow => 'Zkontrolovat nyní';

  @override
  String get autoDownloadChecking => 'Kontrola...';

  @override
  String get autoDownloadNeverChecked => 'Zatím nezkontrolováno';

  @override
  String autoDownloadLastCheck(String when, int queued) {
    String _temp0 = intl.Intl.pluralLogic(
      queued,
      locale: localeName,
      other: '$queued dílů ve frontě',
      many: '$queued dílu ve frontě',
      few: '$queued díly ve frontě',
      one: '$queued díl ve frontě',
      zero: 'nic nového',
    );
    return 'Poslední kontrola $when: $_temp0';
  }

  @override
  String autoDownloadLastCheckFailed(String when, String error) {
    return 'Poslední kontrola ($when) selhala: $error';
  }

  @override
  String get autoDownloadFollowedSeries => 'Sledované seriály';

  @override
  String get autoDownloadNoSubscriptions =>
      'Otevřete seriál a v nabídce stahování vyberte „Automaticky stahovat nové díly“';

  @override
  String get autoDownloadRemove => 'Přestat sledovat';

  @override
  String get autoDownloadStorageFull => 'Nedostatek místa';

  @override
  String get autoDownloadWaitingForWifi => 'Čeká se na Wi-Fi';

  @override
  String get downloadNotificationRunning => 'Stahování';

  @override
  String downloadNotificationRunningBatch(int done, int total) {
    return 'Stahování ($done/$total)';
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
      other: 'Stahování dokončena',
      many: 'Stahování dokončeno',
      few: 'Stahování dokončena',
      one: 'Stahování dokončeno',
    );
    return '$_temp0';
  }

  @override
  String downloadNotificationSaved(String name) {
    return '$name — uloženo pro offline sledování';
  }

  @override
  String downloadNotificationSavedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count položek uloženo offline',
      many: '$count položky uloženo offline',
      few: '$count položky uloženy offline',
      one: '$count položka uložena offline',
    );
    return '$_temp0';
  }

  @override
  String downloadNotificationSeriesEpisodes(String series, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dílů',
      many: '$count dílu',
      few: '$count díly',
      one: '$count díl',
    );
    return '$series: $_temp0';
  }

  @override
  String get downloadNotificationFailedTitle => 'Stahování selhalo';

  @override
  String downloadNotificationFailedBody(String name, String error) {
    return '$name: $error';
  }

  @override
  String get serverMessagesNotificationTitle => 'Vzdálená zpráva';

  @override
  String get serverMessagesNotificationReceived => 'Zpráva přijata';

  @override
  String get downloadStorageLimitReached =>
      'Dosažen limit úložiště. Uvolněte místo, nebo limit zvyšte.';

  @override
  String downloadNotEnoughStorage(String needed, String free) {
    return 'Nedostatek místa v úložišti: potřeba $needed, k dispozici $free';
  }

  @override
  String get autoDownloadStorageFullTitle => 'Nedostatek místa pro nové díly';

  @override
  String autoDownloadStorageFullBody(int count, String name, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dílů čeká na místo.',
      many: '$count dílu čeká na místo.',
      few: '$count díly čekají na místo.',
      one: '$name vyžaduje $size.',
    );
    return '$_temp0 Uvolněte místo nebo zvyšte limit stahování.';
  }

  @override
  String get pageTransitions => 'Přechody mezi stránkami';

  @override
  String get pageTransitionsSubtitle =>
      'Upravuje dobu prolínání při přechodu mezi stránkami';

  @override
  String get navigationSpeed => 'Rychlost navigace';

  @override
  String get navigationSpeedSubtitle =>
      'Upravuje, jak rychle se zvýraznění výběru přesouvá mezi položkami a řádky';

  @override
  String get modernCardsTransitionSpeed => 'Rychlost přechodu moderních karet';

  @override
  String get modernCardsTransitionSpeedSubtitle =>
      'Upravuje rychlost animace při rozbalování zvýrazněných moderních karet';

  @override
  String get animationSpeedExtraSlow => 'Extra pomalá';

  @override
  String get animationSpeedSlow => 'Pomalá';

  @override
  String get animationSpeedMedium => 'Střední';

  @override
  String get animationSpeedFast => 'Rychlá';

  @override
  String get animationSpeedOff => 'Vypnuto';

  @override
  String get pageTransitionFadeNone => 'Bez prolínání';

  @override
  String get pageTransitionFadeShort => 'Krátké prolínání';

  @override
  String get pageTransitionFadeMedium => 'Střední prolínání';

  @override
  String get pageTransitionFadeLong => 'Dlouhé prolínání';

  @override
  String get siriRemoteSwipeSensitivity => 'Citlivost přejetí na touchpadu';

  @override
  String get siriRemoteSwipeSensitivityDescription =>
      'Jak daleko se výběr posune při každém přejetí po touchpadu ovladače Siri Remote';

  @override
  String get appleTvHomeScreen => 'Domovská obrazovka Apple TV';

  @override
  String get topShelf => 'Top Shelf';

  @override
  String get topShelfDescription =>
      'Co domovská obrazovka Apple TV zobrazí nad ikonou Moonfin, když je vybraná. Toto nastavení platí jen pro toto zařízení.';

  @override
  String get topShelfLatestMedia => 'Nejnovější obsah';

  @override
  String get topShelfAppBanner => 'Banner Moonfin';

  @override
  String get keepVideoClearOfDynamicIsland =>
      'Zobrazovat video mimo Dynamic Island';

  @override
  String get keepVideoClearOfDynamicIslandDescription =>
      'V režimu na šířku zakrývá jeden okraj obrazovky výřez kamery. Tato volba udrží obraz mimo něj a projeví se jen u dostatečně širokých videí.';

  @override
  String get bottomNavbarStyle => 'Styl spodní lišty';

  @override
  String get bottomNavbarStyleDock => 'Dock';

  @override
  String get bottomNavbarStyleSplit => 'Rozdělený';

  @override
  String get bottomNavbarStyleStrip => 'Pruh';

  @override
  String get bottomNavbarTabs => 'Karty spodní lišty';

  @override
  String get bottomNavbarTabsDescription =>
      'Připněte až 3 karty mezi Domů a Vy. Vše ostatní najdete v nabídce spodní lišty.';

  @override
  String get bottomNavbarTabsAutomatic => 'Automatický';

  @override
  String get bottomNavbarTabsPinned => 'Připnuté';

  @override
  String get bottomNavbarTabsAvailable => 'K dispozici';

  @override
  String get bottomNavbarTabsReset => 'Obnovit automatický výběr';

  @override
  String get bottomNavbarTabsLimit =>
      'Můžete připnout až 3 karty. Pro připnutí další nejdříve jednu odeberte.';

  @override
  String get bottomNavbarTabTurnedOff => 'Vypnuto v části Tlačítka';

  @override
  String get bottomNavbarSplitSearchNote =>
      'Ve stylu Rozdělený má Hledat vždy vlastní tlačítko.';

  @override
  String get bottomNavbarButtonsNote =>
      'Tyto volby určují, co se zobrazí v nabídce spodní lišty a které karty na ni můžete připnout. Karty, které už na liště jsou, se zde nezobrazují.';

  @override
  String get navYou => 'Vy';

  @override
  String get cinemaSkipPrerolls => 'Tlačítko přeskočení v režimu kina';

  @override
  String get cinemaSkipPrerollsDescription =>
      'Zobrazit tlačítko Přeskočit během upoutávek, reklam a dalších úvodních videí v režimu kino.';

  @override
  String get detailsPage => 'Stránka detailů';

  @override
  String get storageAndDownloads => 'Úložiště a stahování';

  @override
  String get integrations => 'Integrace';

  @override
  String get settingsSync => 'Synchronizace nastavení';

  @override
  String get settingsSyncSubtitle =>
      'Synchronizace pluginu Moonbase a profily přizpůsobení';

  @override
  String get navigationBar => 'Navigační lišta';

  @override
  String get homeRows => 'Řádky';

  @override
  String get arrangeRows => 'Uspořádat řádky';

  @override
  String get arrangeRowsSubtitle =>
      'Zapínejte a vypínejte řádky a přesouvejte je tlačítky doleva a doprava';

  @override
  String get homeRowsSubtitle =>
      'Zapněte nebo vypněte řádky a změňte jejich pořadí';

  @override
  String get rowOptions => 'Možnosti řádků';

  @override
  String get rowOptionsSubtitle => 'Řazení a obsah pro každý řádek';

  @override
  String get imageTypePerRow => 'Typ obrázku pro každý řádek';

  @override
  String get externalSources => 'Externí zdroje';

  @override
  String get qualityAndDecoding => 'Kvalita a dekódování';

  @override
  String get qualityAndDecodingSubtitle =>
      'Datový tok, rozlišení, dekódování, HDR a Dolby Vision';

  @override
  String get skippingAndAutoplay => 'Přeskakování a automatické přehrávání';

  @override
  String get advancedPlayback => 'Pokročilé přehrávání';

  @override
  String get advancedPlaybackSubtitle =>
      'Směrování přehrávače, externí přehrávače a mpv';

  @override
  String get advancedPlaybackOpenInExternalPlayer =>
      'Otevřít v externím přehrávači';

  @override
  String get advancedPlaybackTranscodeHigh =>
      'Překódovat stream: vysoká kvalita (1080p)';

  @override
  String get advancedPlaybackTranscodeMedium =>
      'Překódovat stream: střední kvalita (720p)';

  @override
  String get advancedPlaybackTranscodeLow =>
      'Překódovat stream: nízká kvalita (480p)';

  @override
  String get settingsAccountSubtitle =>
      'Přihlášení, kód PIN, dětský režim, rodičovská kontrola a synchronizace nastavení';

  @override
  String get settingsGeneralSubtitle => 'Jazyk, hodiny, ovládání a výkon';

  @override
  String get settingsAppearanceSubtitle =>
      'Navigace, domovská obrazovka, knihovny, stránka podrobností a motivy';

  @override
  String get settingsHomeScreenSubtitle =>
      'Řádky, mediální lišta, vzhled a externí zdroje';

  @override
  String get settingsLibrariesEntrySubtitle =>
      'Viditelnost, pořadí a stránky knihoven';

  @override
  String get settingsDetailsPageSubtitle =>
      'Rozvržení, tlačítka, sekce, hodnocení a úvodní hudba';

  @override
  String get settingsPlaybackSubtitle =>
      'Přehrávač, kvalita, zvuk, titulky, přeskakování a společné sledování';

  @override
  String get settingsStorageSubtitle =>
      'Stahování, umístění úložiště a mezipaměť obrázků';

  @override
  String get settingsServicesSubtitle => 'Seerr a odznaky za úspěchy';

  @override
  String get settingsSignInSection => 'Přihlášení';

  @override
  String get settingsFamilySection => 'Rodina';

  @override
  String get settingsServersSection => 'Servery';

  @override
  String get settingsLanguageSection => 'Jazyk';

  @override
  String get settingsInputSection => 'Ovládání';

  @override
  String get settingsMotionSection => 'Pohyb';

  @override
  String get settingsContentsSection => 'Obsah';

  @override
  String get settingsLooksSection => 'Vzhled';

  @override
  String get settingsAudioAndSubtitlesSection => 'Zvuk a titulky';

  @override
  String get settingsSkippingAndQueueSection => 'Přeskakování a fronta';

  @override
  String get settingsWatchTogetherSection => 'SyncPlay povoleno';

  @override
  String get settingsAdvancedSection => 'Moderní';

  @override
  String get settingsDecodingAndRenderingSection => 'Dekódování a vykreslování';

  @override
  String get settingsAudioStreamSection => 'Zvuková stopa';

  @override
  String get settingsAudioOutputSection => 'Zvukový výstup';

  @override
  String get settingsPassthroughSettingsSection =>
      'Nastavení přímého průchodu zvuku';

  @override
  String get settingsSeerrHomePageRowsSection =>
      'Řádky Seerr na domovské obrazovce';

  @override
  String get settingsSavedCustomHomeRowsSection =>
      'Uložené vlastní řádky domovské obrazovky';

  @override
  String get settingsRewatchSection => 'Zhlédnout znovu';

  @override
  String get favoritesSwitchViewSection => 'Přepnout zobrazení';

  @override
  String get playerSettingsSubtitle =>
      'Ovládání, posouvání, tlačítka přehrávače a náhledy při přetáčení';

  @override
  String get siloPasswordChangeTitle => 'Zvolte nové heslo';

  @override
  String get siloPasswordChangeMessage =>
      'Tento účet má dočasné heslo. Pro dokončení přihlášení zvolte nové.';

  @override
  String get siloPasswordChangeNew => 'Nové heslo';

  @override
  String get siloPasswordChangeConfirm => 'Potvrzení nového hesla';

  @override
  String get siloPasswordChangeSubmit => 'Změnit heslo';

  @override
  String siloPasswordChangeTooShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Použijte alespoň $count znaků',
      many: 'Použijte alespoň $count znaku',
      few: 'Použijte alespoň $count znaky',
      one: 'Použijte alespoň $count znak',
    );
    return '$_temp0';
  }

  @override
  String get siloPasswordChangeTooLong => 'Toto heslo je příliš dlouhé';

  @override
  String get siloPasswordChangeMismatch => 'Hesla se neshodují';

  @override
  String get siloPasswordChangeSameAsTemporary =>
      'Zvolte jiné heslo než dočasné';

  @override
  String get siloPasswordChangeFailed =>
      'Heslo se nepodařilo změnit. Zkuste to znovu.';

  @override
  String get siloPasswordChangeUnavailable =>
      'Tento účet má dočasné heslo a tento server jeho změnu zde neumožňuje. Změňte ho ve webové aplikaci Silo a pak se znovu přihlaste.';

  @override
  String get siloPasswordChangedSignInAgain =>
      'Vaše heslo bylo změněno. Přihlaste se novým heslem.';

  @override
  String get siloServerRowSubtitle => 'Z vašeho serveru';

  @override
  String get playlistSortReleaseDate => 'Datum vydání';

  @override
  String get playlistSortCriticRating => 'Hodnocení kritiků';

  @override
  String get playlistSortRuntime => 'Doba běhu';

  @override
  String get playlistSortLastPlayed => 'Naposledy hráno';

  @override
  String get playlistSortPlayCount => 'Počet přehrání';

  @override
  String get playlistSortRandom => 'Náhodný výběr';

  @override
  String playlistFilterActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aktivních',
      many: '$count aktivního',
      few: '$count aktivní',
      one: '$count aktivní',
    );
    return '$_temp0';
  }

  @override
  String get playlistNoMatchingTracks =>
      'Aktivním filtrům neodpovídají žádné stopy';

  @override
  String get librarySortPlaylistOrder => 'Pořadí v playlistu';

  @override
  String get librarySortDateAdded => 'Datum přidání';

  @override
  String get librarySortDateEpisodeAdded => 'Datum přidání dílu';

  @override
  String get librarySortParentalRating => 'Věkové hodnocení';

  @override
  String get librarySortMyRating => 'Moje hodnocení';

  @override
  String get librarySortAlbumArtist => 'Interpret alba';

  @override
  String get librarySortAlbum => 'Album';

  @override
  String get librarySortArtist => 'Interpret';

  @override
  String get librarySortTrackNumber => 'Číslo skladby';

  @override
  String get librarySortGenre => 'Žánr';

  @override
  String get librarySortFoldersFirst => 'Nejdříve složky';

  @override
  String get librarySortLength => 'Délka';

  @override
  String get homeScreenBackdrop => 'Pozadí domovské obrazovky';

  @override
  String get homeScreenBackdropFullScreen => 'Celá obrazovka';

  @override
  String get homeScreenBackdropCorner => 'V rohu';

  @override
  String get homeScreenBackdropTop => 'Nahoře';

  @override
  String get detailsScreenBackdrop => 'Pozadí na obrazovce podrobností';

  @override
  String get shuffleBackdrops => 'Náhodné střídání pozadí';

  @override
  String get shuffleBackdropsDescription =>
      'Zobrazovat pozadí v pořadí ze serveru nebo náhodně';

  @override
  String get backdropDuration => 'Doba zobrazení pozadí';

  @override
  String get detailsBackdropSize => 'Velikost pozadí';

  @override
  String get detailsBackdropFullScreen => 'Celá obrazovka';

  @override
  String get detailsBackdropFit => 'Fit';

  @override
  String get libraryBackdrops => 'Pozadí knihoven';

  @override
  String get playbackInfoChannel => 'Kanál';

  @override
  String get playbackInfoProgram => 'Pořad';

  @override
  String get playbackInfoWhy => 'Důvod';

  @override
  String get playbackInfoServerCompatibilityCheck =>
      'Kontrola kompatibility serveru';

  @override
  String get playbackInfoBitrateUnavailable => 'Datový tok není k dispozici';

  @override
  String get playbackInfoQualityLimit => 'Limit kvality';

  @override
  String get playbackInfoFrameRate => 'Snímková frekvence';

  @override
  String get playbackInfoDelivery => 'Způsob přenosu';

  @override
  String get playbackInfoFile => 'Soubor';

  @override
  String get playbackInfoTechnical => 'Technické údaje';

  @override
  String get playbackInfoDevice => 'Zařízení';

  @override
  String get playbackInfoAudioRoute => 'Zvukový výstup';

  @override
  String get playbackInfoSurround51 => '5.1 prostorový zvuk';

  @override
  String get playbackInfoSurround71 => '7.1 prostorový zvuk';

  @override
  String playbackInfoChannelCount(int count) {
    return '$count kanálů';
  }

  @override
  String get playbackInfoBurnedIn => 'Vypálené serverem';

  @override
  String playbackInfoOriginal(String value, String original) {
    return '$value (původně $original)';
  }

  @override
  String playbackInfoConvertedFrom(String value, String source) {
    return '$value (převedeno z $source)';
  }

  @override
  String playbackInfoResolutionConverted(
    String name,
    String size,
    String source,
  ) {
    return '$name ($size, převedeno z $source)';
  }

  @override
  String get playbackInfoNoteDirectPlay =>
      'Přehrává se původní soubor bez úprav.';

  @override
  String get playbackInfoNoteDirectStream =>
      'Server přebaluje soubor bez převodu.';

  @override
  String get playbackInfoNoteLiveRelay => 'Server předává kanál bez převodu.';

  @override
  String playbackInfoFrameRateFrom(String rate, String source) {
    return '$rate fps ($source)';
  }

  @override
  String get playbackInfoRateSourceHeader => 'hlavička streamu';

  @override
  String get playbackInfoRateSourceMeasured => 'naměřeno';

  @override
  String get playbackInfoRateSourceServer => 'server';

  @override
  String get playbackInfoServerFrameRate => 'Snímková frekvence serveru';

  @override
  String get playbackInfoScan => 'Řádkování';

  @override
  String get playbackInfoProgressive => 'Progresivní';

  @override
  String get playbackInfoInterlaced => 'Prokládané';

  @override
  String get playbackInfoRepeatedFields => 'Telecine (opakované půlsnímky)';

  @override
  String get playbackInfoHdmiOutput => 'Výstup HDMI';

  @override
  String playbackInfoDisplayMode(String width, String height, String rate) {
    return '$width×$height @ $rate Hz';
  }

  @override
  String get playbackInfoRateCorrections => 'Korekce obnovovací frekvence';

  @override
  String get playbackInfoAudioOutput => 'Výstup';

  @override
  String playbackInfoPassthroughOf(String codec) {
    return 'Passthrough ($codec)';
  }

  @override
  String playbackInfoDecodedTo(String channels) {
    return 'Dekódováno ($channels)';
  }

  @override
  String get playbackInfoNoteTranscodeVideo =>
      'Server převádí video, aby ho toto zařízení mohlo přehrát.';

  @override
  String get playbackInfoNoteTranscodeAudio =>
      'Server převádí zvuk, aby ho toto zařízení mohlo přehrát.';

  @override
  String get playbackInfoNoteTranscodeBoth =>
      'Server převádí video i zvuk, aby je toto zařízení mohlo přehrát.';

  @override
  String get playbackInfoNoteTranscodeUnknown =>
      'Server převádí tento soubor, aby ho toto zařízení mohlo přehrát.';

  @override
  String get playbackInfoNoteTranscodeVideoBitrate =>
      'Server převádí video, aby nepřekročil limit streamování.';

  @override
  String get playbackInfoNoteTranscodeAudioBitrate =>
      'Server převádí zvuk, aby nepřekročil limit streamování.';

  @override
  String get playbackInfoNoteTranscodeBothBitrate =>
      'Server převádí video i zvuk, aby nepřekročil limit streamování.';

  @override
  String get playbackInfoNoteTranscodeUnknownBitrate =>
      'Server převádí tento soubor, aby nepřekročil limit streamování.';

  @override
  String get playbackInfoNoteOffline => 'Přehrává se stažená kopie.';

  @override
  String get playbackInfoWhyForced => 'Překódování je vynuceno v nastavení';

  @override
  String get playbackInfoWhyBitrate =>
      'Datový tok překračuje limit streamování';

  @override
  String get playbackInfoWhyContainer =>
      'Toto zařízení nedokáže přehrát tento typ souboru';

  @override
  String get playbackInfoWhyVideo =>
      'Toto zařízení nedokáže přehrát tento formát videa';

  @override
  String get playbackInfoWhyHdr =>
      'Toto zařízení nedokáže zobrazit tento formát HDR';

  @override
  String get playbackInfoWhyAudio =>
      'Toto zařízení nedokáže přehrát tento formát zvuku';

  @override
  String get playbackInfoWhySubtitles => 'Titulky se vpalují do videa';

  @override
  String get playbackInfoWhyOther => 'Soubor nebylo možné přehrát přímo';

  @override
  String playbackInfoWhyBitrateLimit(String bitrate, String limit) {
    return 'Datový tok $bitrate přesahuje limit pro streamování ($limit)';
  }

  @override
  String playbackInfoWhyContainerName(String container) {
    return 'Toto zařízení nedokáže otevřít soubory $container';
  }

  @override
  String playbackInfoWhyVideoCodec(String codec) {
    return 'Toto zařízení nedokáže přehrát video $codec';
  }

  @override
  String playbackInfoWhyVideoProfileUnknown(String codec) {
    return 'Server nedokázal ověřit profil kodeku $codec tohoto streamu.';
  }

  @override
  String playbackInfoWhyVideoProfile(String codec, String profile) {
    return 'Toto zařízení nedokáže přehrát video $codec $profile';
  }

  @override
  String playbackInfoWhyVideoLevel(String codec, String level) {
    return 'Toto zařízení nedokáže přehrát video $codec úrovně $level';
  }

  @override
  String playbackInfoWhyVideoBitDepth(int bits) {
    return 'Toto zařízení nedokáže přehrát ${bits}bitové video';
  }

  @override
  String playbackInfoWhyVideoResolution(String resolution) {
    return 'Toto zařízení nedokáže přehrát video v rozlišení $resolution';
  }

  @override
  String playbackInfoWhyVideoFrameRate(String fps) {
    return 'Toto zařízení nedokáže přehrát video $fps fps';
  }

  @override
  String get playbackInfoWhyInterlaced =>
      'Toto zařízení nedokáže přehrát prokládané video';

  @override
  String get playbackInfoWhyAnamorphic =>
      'Toto zařízení nedokáže přehrát anamorfní video';

  @override
  String playbackInfoWhyHdrName(String range) {
    return 'Toto zařízení nedokáže zobrazit $range';
  }

  @override
  String playbackInfoWhyAudioCodec(String format) {
    return 'Toto zařízení nedokáže přehrát zvuk $format';
  }

  @override
  String playbackInfoWhyAudioProfile(String fullFormat) {
    return 'Toto zařízení nedokáže přehrát formát $fullFormat';
  }

  @override
  String playbackInfoWhyAudioChannels(String channels) {
    return 'Toto zařízení nedokáže přehrát zvuk $channels';
  }

  @override
  String playbackInfoWhyAudioSampleRate(String rate) {
    return 'Toto zařízení nedokáže přehrát zvuk $rate kHz';
  }

  @override
  String playbackInfoWhyAudioBitDepth(int bits) {
    return 'Toto zařízení nedokáže přehrát ${bits}bitový zvuk';
  }

  @override
  String get playbackInfoWhyAudioExternal =>
      'Zvuková stopa je v samostatném souboru';

  @override
  String get playbackInfoWhySecondaryAudio =>
      'Toto zařízení dokáže přehrát pouze první zvukovou stopu';

  @override
  String playbackInfoWhySubtitleFormat(String format) {
    return 'Titulky $format se vypalují do videa';
  }

  @override
  String get playbackInfoDroppedFrames => 'Zahozené snímky';

  @override
  String get playFromServer => 'Přehrát ze serveru';

  @override
  String get settingsApplePlayerUi => 'Přehrávač videa';

  @override
  String get settingsApplePlayerUiStandard => 'Standardní';

  @override
  String get settingsApplePlayerUiNative => 'Nativní styl Apple';

  @override
  String get playerTransportPosition => 'Tlačítka přehrávání';

  @override
  String get playerTransportPositionDescription =>
      'Zobrazit ovládání přehrávání, přeskakování a posunu uprostřed videa nebo ukotvené ve spodní liště';

  @override
  String get playerTransportOnScreen => 'Na obrazovce';

  @override
  String get playerTransportDocked => 'Ukotvená';

  @override
  String get incompleteRecording => 'Neúplné';

  @override
  String incompleteRecordingMinutes(int recorded, int expected) {
    return '$recorded z $expected min';
  }

  @override
  String completeShowingScheduled(String dateTime) {
    return 'Kompletní vysílání naplánováno: $dateTime';
  }

  @override
  String completeCopyRecorded(String dateTime) {
    return 'Kompletní kopie nahrána: $dateTime';
  }

  @override
  String get noCompleteShowingFound => 'Nenalezeno žádné úplné vysílání';

  @override
  String get keepAsComplete => 'Ponechat jako úplné';

  @override
  String get keptAsComplete => 'Označeno jako dokončené';

  @override
  String get unableToKeepAsComplete => 'Nepodařilo se označit jako dokončené';

  @override
  String recordPromptTitle(String name) {
    return 'Nahrát pořad $name';
  }

  @override
  String recordPromptStarted(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other:
          'Tento pořad začal před $minutes minutami, takže začátek nahrávky bude chybět.',
      many:
          'Tento pořad začal před $minutes minuty, takže začátek nahrávky bude chybět.',
      few:
          'Tento pořad začal před $minutes minutami, takže začátek nahrávky bude chybět.',
      one:
          'Tento pořad začal před $minutes minutou, takže začátek nahrávky bude chybět.',
    );
    return '$_temp0';
  }

  @override
  String get recordPromptAlsoRecordLater =>
      'Nahrát i toto další vysílání, aby byla nahrávka kompletní?';

  @override
  String get recordPromptSearchLater =>
      'Nahrát automaticky i další vysílání, jakmile se najde, aby byla nahrávka kompletní?';

  @override
  String get recordPromptNow => 'Teď';

  @override
  String get recordPromptLater => 'Budoucí vysílání';

  @override
  String recordPromptAired(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes min již odvysíláno',
      many: '$minutes min již odvysíláno',
      few: '$minutes min již odvysílány',
      one: '$minutes min již odvysílána',
    );
    return '$_temp0';
  }

  @override
  String get recordPromptUncertainMatch =>
      'Spárováno pouze podle názvu a popisu. Zkontrolujte, zda jde o stejný pořad.';

  @override
  String get recordPromptDescriptionsDiffer =>
      'Popisy se liší, takže může jít o jiný pořad.';

  @override
  String recordPromptSameEpisode(int season, int episode) {
    return 'Stejný díl (S$season:E$episode)';
  }

  @override
  String get recordPromptAlreadyScheduled => 'Nahrávání je už naplánováno';

  @override
  String get recordPromptTomorrow => 'Zítra';

  @override
  String get recordNowOnly => 'Nahrát pouze nyní';

  @override
  String recordNowAnd(String when) {
    return 'Nahrát nyní i $when';
  }

  @override
  String get recordNowAndLater => 'Nahrát nyní i budoucí vysílání';

  @override
  String recordOnlyLater(String when) {
    return 'Nahrát pouze $when';
  }

  @override
  String get recordLaterShowingOnly => 'Nahrát pouze budoucí vysílání';

  @override
  String get laterShowingOnlyRequested => 'Budoucí vysílání bude nahráno.';

  @override
  String get unableToRequestLaterShowingOnly =>
      'Nahrávání budoucího vysílání se nepodařilo naplánovat, takže se nic nenahraje.';

  @override
  String get laterShowingRequested =>
      'Nahrávání bylo spuštěno. Budoucí vysílání se nahraje také.';

  @override
  String get unableToRequestLaterShowing =>
      'Nahrávání bylo spuštěno, ale nepodařilo se naplánovat budoucí vysílání.';

  @override
  String get siloCodeSignIn => 'Přihlásit se kódem';

  @override
  String siloCodeSignInInstruction(String address) {
    return 'Naskenujte QR kód telefonem, nebo na libovolném přihlášeném zařízení přejděte na $address a zadejte tento kód:';
  }

  @override
  String get siloCodeSignInInstructionNoLink =>
      'Zadejte tento kód v aplikaci Silo na zařízení, kde jste přihlášeni:';

  @override
  String get siloCodeSignInOpened =>
      'Kód nalezen. Schvalte přihlášení na druhém zařízení.';

  @override
  String get siloCodeSignInDenied => 'Toto přihlášení bylo zamítnuto.';

  @override
  String get siloCodeSignInNewCode => 'Získat nový kód';

  @override
  String get siloCodeSignInOff =>
      'Přihlášení pomocí kódu je na tomto serveru vypnuto.';

  @override
  String get siloCodeSignInPasswordChangeRequired =>
      'Tento účet má dočasné heslo. Přihlaste se jednou pomocí hesla, abyste ho nahradili.';

  @override
  String get siloApproveSignIn => 'Schválit přihlášení';

  @override
  String get siloApproveSignInHint => 'Kód zobrazený na druhém zařízení';

  @override
  String get siloApproveSignInApprove => 'Schvalovat';

  @override
  String get siloApproveSignInDone =>
      'Schváleno. Druhé zařízení se přihlašuje.';

  @override
  String get siloApproveSignInNoRequest =>
      'Na tento kód nečeká žádné přihlášení. Zkontrolujte ho, nebo si na druhém zařízení vyžádejte nový.';

  @override
  String get siloNativeOfferTitle => 'Připojit se přímo k Silo?';

  @override
  String siloNativeOfferMessage(String serverName, String address) {
    return 'Tato adresa vede ke službě serveru $serverName kompatibilní s rozhraním Jellyfin. Moonfin se může připojit přímo k Silo na adrese $address a využívat jeho vlastní funkce.';
  }

  @override
  String get siloNativeOfferUse => 'Použít Silo';

  @override
  String get siloNativeOfferKeep => 'Ponechat Jellyfin';

  @override
  String get siloAppUpdateRequired =>
      'Tento server Silo vyžaduje novější verzi aplikace Moonfin. Chcete-li jej používat, aktualizujte Moonfin.';

  @override
  String get siloServerUpdateRequired =>
      'Tento server Silo je pro tuto verzi aplikace Moonfin příliš starý. Chcete-li jej používat, aktualizujte Silo.';

  @override
  String get siloTooManyAttempts =>
      'Příliš mnoho pokusů. Zkuste to znovu později.';

  @override
  String siloTooManyAttemptsWait(String wait) {
    return 'Příliš mnoho pokusů. Zkuste to znovu za $wait.';
  }

  @override
  String get siloServerBusy =>
      'Server je zaneprázdněný nebo se stále spouští. Zkuste to znovu později.';

  @override
  String siloServerBusyWait(String wait) {
    return 'Server je zaneprázdněný nebo se stále spouští. Zkuste to znovu za $wait.';
  }

  @override
  String siloWaitSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sekund',
      many: '$count sekundy',
      few: '$count sekundy',
      one: '$count sekunda',
    );
    return '$_temp0';
  }

  @override
  String siloWaitMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minut',
      many: '$count minuty',
      few: '$count minuty',
      one: '$count minuta',
    );
    return '$_temp0';
  }

  @override
  String get siloPlaybackUnavailable =>
      'Přehrávání není na tomto serveru Silo k dispozici.';

  @override
  String get siloPlaybackUpdateRequired =>
      'Tento server Silo vyžaduje k přehrávání novější verzi aplikace Moonfin.';

  @override
  String get siloPlaybackEndedOnServer =>
      'Přehrávání bylo na serveru Silo ukončeno.';

  @override
  String get siloPlaybackStoppedOnServer =>
      'Přehrávání bylo zastaveno na serveru Silo.';

  @override
  String siloPinTitle(String name) {
    return 'PIN pro profil $name';
  }

  @override
  String get siloPinHint => 'PIN';

  @override
  String get siloPinUnlock => 'Odemknout';

  @override
  String get siloPinRemember => 'Zapamatovat si PIN na tomto zařízení';

  @override
  String get siloPinWrong => 'Zadaný PIN není správný.';

  @override
  String get siloPinLocked =>
      'Příliš mnoho nesprávných kódů PIN. Zkuste to znovu později.';

  @override
  String siloPinLockedWait(String wait) {
    return 'Příliš mnoho nesprávných kódů PIN. Zkuste to znovu za $wait.';
  }

  @override
  String get siloPinFailed => 'Kód PIN se nepodařilo ověřit. Zkuste to znovu.';

  @override
  String trailerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count upoutávek',
      many: '$count upoutávky',
      few: '$count upoutávky',
      one: '$count upoutávka',
    );
    return '$_temp0';
  }

  @override
  String trailerNumber(int number) {
    return 'Upoutávka $number';
  }

  @override
  String get subtitled => 'S titulky';

  @override
  String get rommAccount => 'Účet RomM';

  @override
  String get rommAccountIntro =>
      'Propojte svůj účet RomM, abyste mohli hrát z vlastní knihovny RomM a uchovávat v RomM svůj postup.';

  @override
  String get rommLinkAccount => 'Propojit účet RomM';

  @override
  String get rommLinkInstructions =>
      'Přihlaste se do RomM a zadejte tento kód pro propojení účtu.';

  @override
  String rommLinkScanOrVisit(String url) {
    return 'Naskenujte QR kód telefonem nebo přejděte na $url';
  }

  @override
  String get rommOpen => 'Otevřít RomM';

  @override
  String get rommWaitingForApproval => 'Čekáme na schválení kódu v RomM...';

  @override
  String rommLinkedAs(String username) {
    return 'Propojeno jako $username';
  }

  @override
  String get rommLinked => 'Váš účet RomM je propojen.';

  @override
  String get rommUnlinkNote =>
      'Odpojením přestane Moonfin používat váš klíč RomM. Klíč zůstane v RomM, dokud ho tam neodstraníte ze svých API tokenů.';

  @override
  String get rommUnlink => 'Odpojit';

  @override
  String get rommLinkExpired =>
      'Platnost kódu vypršela před jeho schválením. Propojte účet znovu a získejte nový.';

  @override
  String get rommLinkDenied => 'Propojení bylo v RomM odmítnuto.';

  @override
  String get rommUnreachable =>
      'Moonfin se nemohl připojit k RomM. Zkuste to za chvíli znovu.';

  @override
  String get rommNotAvailable => 'Tento server nemá žádnou knihovnu RomM.';

  @override
  String get rommAccountLoadFailed => 'Váš účet RomM se nepodařilo načíst.';

  @override
  String get reviews => 'Recenze';

  @override
  String get detailSectionReviews => 'Recenze';

  @override
  String spotlightReviewsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count recenzí',
      many: '$count recenze',
      few: '$count recenze',
      one: '$count recenze',
    );
    return '$_temp0';
  }

  @override
  String get readOnTmdb => 'Číst na TMDB';

  @override
  String get addServerButtonSubtitle =>
      'Podle adresy nebo pomocí účtu Plex či Emby Connect';

  @override
  String get addServerChooseHow => 'Vyberte způsob připojení.';

  @override
  String get addServerAddressChoice =>
      'Jellyfin, Emby nebo Silo ve vaší síti nebo online';

  @override
  String get addServerPlexChoice => 'Vyhledat servery pomocí účtu Plex';

  @override
  String get addServerAddressHelp =>
      'Stejná adresa, jakou byste otevřeli v prohlížeči, včetně portu.';

  @override
  String get addServerDetectNote =>
      'Funguje se servery Jellyfin, Emby a Silo. Adresa Plex otevře přihlášení k účtu Plex.';

  @override
  String addServerChecking(String address) {
    return 'Kontrola adresy $address';
  }

  @override
  String get addServerUnreachableDetail =>
      'Zkontrolujte adresu a port a ověřte, že server běží.';

  @override
  String get addServerFound => 'Server nalezen';

  @override
  String get addServerFoundNote => 'Pokračujte a vyberte, kdo se má přihlásit.';

  @override
  String get addServerUseDifferentAddress => 'Použít jinou adresu';

  @override
  String musicArtistCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count interpretů',
      many: '$count interpreta',
      few: '$count interpreti',
      one: '$count interpret',
    );
    return '$_temp0';
  }

  @override
  String musicSongCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count skladeb',
      many: '$count skladby',
      few: '$count skladby',
      one: '$count skladba',
    );
    return '$_temp0';
  }

  @override
  String musicPlaylistCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count playlistů',
      many: '$count playlistu',
      few: '$count playlisty',
      one: '$count playlist',
    );
    return '$_temp0';
  }

  @override
  String musicPlayCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count přehrání',
      many: '$count přehrání',
      few: '$count přehrání',
      one: '$count přehrání',
    );
    return '$_temp0';
  }

  @override
  String get allArtists => 'Všichni interpreti';

  @override
  String get libraryZToA => 'Od Z do A';

  @override
  String get musicSortYear => 'Rok';

  @override
  String get musicFilter => 'Filtr';

  @override
  String get musicGenreFilterTitle => 'Filtrovat podle žánru';

  @override
  String get openAlbum => 'Otevřít album';

  @override
  String get openPlaylist => 'Otevřít playlist';

  @override
  String get allSongsAToZ => 'Všechny skladby A–Z';

  @override
  String get musicMix => 'Mix';

  @override
  String get musicMixEverything => 'Vše';

  @override
  String get musicMixEverythingSubtitle => '300 náhodných skladeb';

  @override
  String get mostPlayed => 'Nejhranější';

  @override
  String get musicMixMostPlayedSubtitle => 'Vašich top 100';

  @override
  String get musicMixFreshArrivals => 'Čerstvé novinky';

  @override
  String get musicMixFreshArrivalsSubtitle => '100 nejnovějších skladeb';

  @override
  String get musicMixRediscover => 'Znovu objevit';

  @override
  String get musicMixRediscoverSubtitle =>
      'Oblíbené, které jste v poslední době nepřehrávali';

  @override
  String get musicSortMostAlbums => 'Nejvíce alb';

  @override
  String bookSeriesPosition(int index, int total) {
    return 'Kniha $index z $total';
  }

  @override
  String bookFavoriteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count oblíbených položek',
      many: '$count oblíbené položky',
      few: '$count oblíbené položky',
      one: '$count oblíbená položka',
    );
    return '$_temp0';
  }

  @override
  String get bookSortZToA => 'Od Z do A';

  @override
  String get bookSortMostTitles => 'Nejvíce titulů';

  @override
  String get bookSurpriseMe => 'Překvapte mě';

  @override
  String get bookShuffleAudiobooks => 'Přehrát audioknihy náhodně';

  @override
  String get bookStartReading => 'Začít číst';

  @override
  String get bookOtherBooks => 'Ostatní knihy';

  @override
  String get bookDiscoverSearchBooks => 'Hledat v katalogu Open Library';

  @override
  String get bookDiscoverSearchAudiobooks => 'Hledat v katalogu LibriVox';

  @override
  String get bookDiscoverFeatured => 'Doporučené';

  @override
  String get bookReaderControlsAutoHide => 'Ovládání se skrývá automaticky';

  @override
  String get bookReaderControlsStayVisible => 'Ovládání zůstává viditelné';

  @override
  String get settingsLivePreview => 'Živý náhled';

  @override
  String get settingsHide => 'Hide settings';

  @override
  String get settingsShow => 'Show settings';

  @override
  String settingsPreviewShowsOn(String screen) {
    return 'Zobrazuje se v náhledu obrazovky $screen';
  }

  @override
  String get settingsPreviewNotShown => 'V náhledu se nezobrazuje';

  @override
  String settingsPreviewAudioRowsOffInHomeRows(String group, String disabled) {
    return 'Položky Alba, umělci a zvukové playlisty jsou všechny vypnuté. Pokud chcete některou zobrazit, přejděte do sekce Řádky, otevřete $group v části $disabled a zapněte ji.';
  }

  @override
  String settingsPreviewAudioRowsOffInHomeRowsSwitchOff(
    String setting,
    String group,
    String disabled,
  ) {
    return 'Pokud chcete na domovské obrazovce zobrazit položky Alba, umělci nebo zvukové playlisty, zapněte nejprve $setting. Poté přejděte do sekce Řádky, otevřete $group v části $disabled a některou z nich zapněte.';
  }

  @override
  String settingsPreviewCollectionsOffInHomeRows(
    String group,
    String disabled,
  ) {
    return 'Řádek Kolekce je vypnutý. Chcete-li ho zobrazit, přejděte do sekce Řádky, otevřete $group v části $disabled a zapněte ho.';
  }

  @override
  String settingsPreviewCollectionsOffInHomeRowsSwitchOff(
    String setting,
    String group,
    String disabled,
  ) {
    return 'Chcete-li na obrazovce Domů zobrazit řádek Kolekce, nejprve zapněte $setting. Poté přejděte do sekce Řádky, otevřete $group v části $disabled a zapněte ho.';
  }

  @override
  String get settingsPreviewRowsOffInKidsMode =>
      'Dětský režim tyto řádky na obrazovce Domů skrývá, takže tato nastavení nic nezmění.';

  @override
  String settingsPreviewNeedsRowInRows(String disabled) {
    return 'Zapněte řádek v sekci Řádky pod položkou $disabled';
  }

  @override
  String settingsPreviewNeedsSwitchAndRow(String setting) {
    return 'Zapněte $setting a poté zapněte řádek v sekci Řádky';
  }

  @override
  String get settingsPreviewKeptOffByKidsMode =>
      'Dětský režim toto na obrazovce Domů skrývá';

  @override
  String get settingsPreviewAudioRowsEmpty =>
      'Není k dispozici žádná hudba k zobrazení, takže obrazovka Domů tyto řádky vynechá.';

  @override
  String get settingsPreviewRowsEmpty =>
      'V těchto řádcích není co zobrazit, proto se na domovské obrazovce nezobrazují.';

  @override
  String get settingsPreviewCollectionsEmpty =>
      'Nejsou k dispozici žádné kolekce k zobrazení, takže obrazovka Domů tento řádek vynechá.';

  @override
  String get settingsPreviewShowEpisodesNote =>
      'Toto nastavení mění pouze řádky pro jednotlivou kolekci přidanou v sekci Řádky. Řádek Kolekce vypadá stejně.';

  @override
  String get settingsPreviewSaved => 'Uloženo';

  @override
  String get smartSearch => 'Chytré vyhledávání';

  @override
  String smartSearchOnSeerr(String seerr) {
    return 'Chytré vyhledávání ve službě $seerr';
  }

  @override
  String get calendar => 'Kalendář';

  @override
  String get showCalendarButton => 'Zobrazit tlačítko Kalendář';

  @override
  String get showCalendarButtonSubtitle =>
      'Zobrazit kalendář nadcházejících dílů a filmů v navigační liště';

  @override
  String get calendarFullCalendar => 'Celý kalendář';

  @override
  String get calendarUpcoming => 'Nadcházející';

  @override
  String get calendarRecentlyAired => 'Nedávno odvysílané';

  @override
  String get calendarRemindMe => 'Připomenout';

  @override
  String get calendarReminderSet => 'Připomenutí nastaveno';

  @override
  String get calendarReminderFailed => 'Připomenutí se nepodařilo uložit';

  @override
  String get calendarReadyToWatch => 'Připraveno ke sledování';

  @override
  String get calendarComingUpThisWeek => 'Chystá se tento týden';

  @override
  String get calendarNothingUpcoming => 'Žádné nadcházející tituly';

  @override
  String get calendarNothingRecent => 'Nedávno se nic nevysílalo';

  @override
  String get calendarEmptyDay => 'V tento den nic není';

  @override
  String get calendarStartsIn => 'Začíná za';

  @override
  String get calendarUnitDays => 'dní';

  @override
  String get calendarUnitHours => 'h';

  @override
  String get calendarUnitMinutes => 'min';

  @override
  String calendarDayAtTime(String day, String time) {
    return '$day v $time';
  }

  @override
  String get calendarAllDay => 'Celý den';

  @override
  String get calendarBadgeSeriesPremiere => 'Premiéra seriálu';

  @override
  String get calendarBadgeSeasonPremiere => 'Nová řada';

  @override
  String get calendarBadgeSeasonFinale => 'Finále';

  @override
  String get calendarBadgeMidseasonFinale => 'Finále poloviny řady';

  @override
  String get calendarBadgeSeriesFinale => 'Finále seriálu';

  @override
  String get calendarBadgeNew => 'NOVÉ';

  @override
  String get calendarStatusInLibrary => 'V knihovně';

  @override
  String get calendarNotMonitored => 'Nemonitorováno';

  @override
  String get calendarMovieDetails => 'Podrobnosti o filmu';

  @override
  String get calendarProblemAdminsOnly =>
      'Kalendář je na tomto serveru dostupný pouze správcům.';

  @override
  String get calendarProblemNeedsSeerr =>
      'Aby se mohl kalendář načíst, musí se správce v aplikaci Moonfin nejprve přihlásit ke službě Seerr.';

  @override
  String get calendarProblemNotConfigured =>
      'Zatím není propojen žádný server Sonarr ani Radarr.';

  @override
  String get calendarProblemFailed => 'Kalendář se nepodařilo načíst.';

  @override
  String get calendarSettingsSubtitle => 'Styl, filtry a akce pro kalendář';

  @override
  String get calendarSettingsView => 'Pohled';

  @override
  String get calendarSettingsStyle => 'Styl kalendáře';

  @override
  String get calendarSettingsStyleDescription =>
      'Co otevře tlačítko Kalendář. Celý měsíc je v obou případech dostupný jedním tlačítkem.';

  @override
  String get calendarSettingsStyleAgenda => 'Agenda';

  @override
  String get calendarSettingsStyleCountdown => 'Odpočet';

  @override
  String get calendarSettingsWeekStart => 'Začátek týdne';

  @override
  String get calendarSettingsWhatShows => 'Co zobrazit';

  @override
  String get calendarSettingsScope => 'Zobrazit';

  @override
  String get calendarSettingsScopeDescription =>
      'Možnost Moje seriály zachová jen seriály, které máte v oblíbených nebo které jste začali sledovat';

  @override
  String get calendarSettingsScopeEverything => 'Vše';

  @override
  String get calendarSettingsScopeMyShows => 'Moje seriály';

  @override
  String get calendarSettingsUnmonitored => 'Zahrnout nemonitorované';

  @override
  String get calendarSettingsUnmonitoredSubtitle =>
      'Zobrazovat i díly a filmy, které Sonarr a Radarr nemají nastavené ke stažení';

  @override
  String get calendarSettingsSpecials => 'Speciality';

  @override
  String get calendarSettingsSpecialsSubtitle =>
      'Díly 0. řady, například bonusy a sváteční speciály';

  @override
  String get calendarSettingsBadges => 'Štítky premiér a finále';

  @override
  String get calendarSettingsBadgesSubtitle =>
      'Označovat premiéry, finále a nové řady';

  @override
  String get calendarSettingsColorBy => 'Obarvit podle';

  @override
  String get calendarSettingsColorByDescription =>
      'Typ odlišuje díly od filmů. Stav ukazuje, co je v knihovně, co se chystá nebo co chybí.';

  @override
  String get calendarSettingsColorByType => 'Typ';

  @override
  String get calendarSettingsImageType => 'Obrázek karty';

  @override
  String get calendarSettingsImageTypeDescription =>
      'Obrázky v řádcích Odpočet';

  @override
  String get calendarSettingsSpoilerSafe => 'Bez spoilerů';

  @override
  String get calendarSettingsSpoilerSafeSubtitle =>
      'Skryje názvy dílů a náhledy u seriálů, které ještě nemáte dokoukané';

  @override
  String get calendarSettingsActions => 'Akce';

  @override
  String get calendarSettingsSelectAction => 'Výběr položky';

  @override
  String get calendarSettingsSelectActionDescription =>
      'Co udělá tlačítko OK nebo klepnutí na položku, která už je v knihovně';

  @override
  String get calendarSettingsSelectDetails => 'Otevřít podrobnosti';

  @override
  String get calendarSettingsSelectPlay => 'Přehrát, pokud je v knihovně';

  @override
  String get calendarSettingsRequestButton => 'Tlačítko Požádat';

  @override
  String get calendarSettingsRequestButtonSubtitle =>
      'Zobrazit tlačítko pro požadavek přes Seerr u chybějících filmů a řad';

  @override
  String get calendarSettingsReminders => 'Připomínky';

  @override
  String get calendarSettingsRemindersSubtitle =>
      'Zobrazit tlačítko „Připomenout“, které odešle oznámení, jakmile se titul objeví ve vaší knihovně';

  @override
  String get calendarRowSeeAll => 'Karta Zobrazit vše';

  @override
  String get calendarRowSeeAllSubtitle =>
      'Přidá na konec řad nadcházejících titulů kartu, která otevře kalendář';

  @override
  String get showNextAirDate => 'Datum vysílání dalšího dílu na konci';

  @override
  String get showNextAirDateSubtitle =>
      'Pokud další díl ještě není v knihovně, karta na konci dílu ukáže datum jeho vysílání';

  @override
  String get afterHoursTitle => 'After Hours';

  @override
  String get afterHoursUnlocked => 'After Hours odemčeno';

  @override
  String afterHoursPressesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ještě $count stisknutí',
      many: 'Ještě $count stisknutí',
      few: 'Ještě $count stisknutí',
      one: 'Ještě $count stisknutí',
    );
    return '$_temp0';
  }

  @override
  String afterHoursTapsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ještě $count klepnutí',
      many: 'Ještě $count klepnutí',
      few: 'Ještě $count klepnutí',
      one: 'Ještě $count klepnutí',
    );
    return '$_temp0';
  }

  @override
  String get afterHoursPlay => 'Přehrát';

  @override
  String get afterHoursLeaderboards => 'Žebříčky';

  @override
  String get afterHoursTop3 => 'Top 3';

  @override
  String afterHoursScoresFrom(String server) {
    return 'Skóre ze serveru $server';
  }

  @override
  String get afterHoursScoresOnDevice => 'Skóre na tomto zařízení';

  @override
  String get afterHoursGameOver => 'Konec hry';

  @override
  String afterHoursNewRank(int rank) {
    return 'Nové $rank. místo v žebříčku';
  }

  @override
  String get afterHoursPlayAgain => 'Hrát znovu';

  @override
  String get afterHoursBackToArcade => 'Zpět do herny';

  @override
  String get afterHoursArcade => 'Arkády';

  @override
  String get afterHoursLandscapeNote => 'Během hraní se otočí na šířku';

  @override
  String get afterHoursTouch => 'Dotyk';

  @override
  String get afterHoursNewTag => 'NOVÉ';

  @override
  String get afterHoursNoScores => 'Zatím žádné skóre';

  @override
  String get afterHoursPerfect => 'PERFEKTNÍ';

  @override
  String get afterHoursBoxSet => 'KOMPLET';

  @override
  String get afterHoursBufferRun => 'Buffer Run';

  @override
  String get afterHoursBufferRunGenre =>
      'Nekonečná běhačka s přepínáním gravitace';

  @override
  String get afterHoursBufferRunPitch =>
      'Běžec z načítací obrazovky má konečně kam běžet. Dvojitý skok obrátí gravitaci a pošle ho až na strop.';

  @override
  String get afterHoursBufferRunRemote =>
      'OK skáče, ve vzduchu obrátí gravitaci. Dolů klouže. Na stropě se Nahoru a Dolů prohodí.';

  @override
  String get afterHoursBufferRunTouch =>
      'Klepnutím skočíte, druhým ve vzduchu se převrátíte. Přejetím ke své straně sklouznete.';

  @override
  String get afterHoursFastForward => 'Fast Forward';

  @override
  String get afterHoursFastForwardGenre => 'Běhačka ve třech pruzích';

  @override
  String get afterHoursFastForwardPitch =>
      'Sprint třemi uličkami ve foyer. Přeskakujte nízké překážky a pamatujte, že vozíky s popcornem nikomu neuhnou.';

  @override
  String get afterHoursFastForwardRemote =>
      'Šipky nahoru a dolů mění pruh. OK skáče.';

  @override
  String get afterHoursFastForwardTouch =>
      'Přejetím nahoru nebo dolů změníte uličku. Klepnutím skočíte.';

  @override
  String get afterHoursCableCrawl => 'Cable Crawl';

  @override
  String get afterHoursCableCrawlGenre => 'Had na mřížce';

  @override
  String get afterHoursCableCrawlPitch =>
      'Veďte kabel HDMI za televizním stolkem a připojte ho k signálu. Každá čárka ho prodlouží.';

  @override
  String get afterHoursCableCrawlRemote =>
      'Šipky zatáčejí. Kabel nikdy nezastavuje.';

  @override
  String get afterHoursCableCrawlTouch => 'Přejetím zatočíte.';

  @override
  String get afterHoursCaseStack => 'Case Stack';

  @override
  String get afterHoursCaseStackGenre => 'Stavěcí hra na jedno tlačítko';

  @override
  String get afterHoursCaseStackPitch =>
      'Postavte z krabiček Blu-ray věž až k polici, každou s titulem z vlastní knihovny. Co přečnívá přes okraj, se odřízne, takže je pokládejte úplně přesně.';

  @override
  String get afterHoursCaseStackRemote => 'OK pustí obal.';

  @override
  String get afterHoursCaseStackTouch => 'Klepnutím kamkoli krabičku pustíte.';

  @override
  String get afterHoursPixelPurge => 'Pixel Purge';

  @override
  String get afterHoursPixelPurgeGenre => 'Rozbíječ kostek s pálkou';

  @override
  String get afterHoursPixelPurgePitch =>
      'Špatná komprese zaplnila obraz kostičkami a ty každou sekundu o kousek klesají. Odrážejte tlačítko přehrávání od posuvníku a odstraňte je dřív, než k němu dorazí.';

  @override
  String get afterHoursPixelPurgeRemote =>
      'Vlevo a vpravo ovládáte posuvník. Míček vyletí sám.';

  @override
  String get afterHoursPixelPurgeTouch => 'Tažením pohybujete posuvníkem.';

  @override
  String get afterHoursHowToPlay => 'Jak hrát';

  @override
  String get afterHoursStart => 'Začátek';

  @override
  String get afterHoursBackToGame => 'Zpět do hry';

  @override
  String get afterHoursEnemies => 'Nepřátelé';

  @override
  String get afterHoursObstacles => 'Překážky';

  @override
  String get afterHoursPowerups => 'Vylepšení';

  @override
  String get afterHoursCastShieldLine => 'Štít, který vydrží jeden zásah.';

  @override
  String get afterHoursCastPointsLine => '25 bodů za kus.';

  @override
  String get afterHoursCastLagBat => 'Lagový netopýr';

  @override
  String get afterHoursCastLagBatLine =>
      'Letí ve výšce hlavy. Podklouzněte pod ním.';

  @override
  String get afterHoursCastGremlin => 'Šumový gremlin';

  @override
  String get afterHoursCastGremlinLine =>
      'Skáče po zemi nebo stropě proti vám. Přeskočte ho.';

  @override
  String get afterHoursCastCable => 'Smotaný kabel';

  @override
  String get afterHoursCastCableLine =>
      'Nízko na zemi nebo stropě. Přeskočte ho.';

  @override
  String get afterHoursCastBanner => 'Banner načítání';

  @override
  String get afterHoursCastBannerLine =>
      'Podklouzněte pod cedulí. Z druhé strany je sloupek zeď.';

  @override
  String get afterHoursCastSkipIntro => 'Přeskočit úvod';

  @override
  String get afterHoursCastSkipIntroLine =>
      'Tři sekundy sprintu, který rozbije vše.';

  @override
  String get afterHoursCastPopcorn => 'Popcorn';

  @override
  String get afterHoursCastRollingReel => 'Uvolněná cívka';

  @override
  String get afterHoursCastRollingReelLine =>
      'Valí se vaším pruhem rychleji, než běžíte. Přeskočte ji.';

  @override
  String get afterHoursCastUsher => 'Uváděč';

  @override
  String get afterHoursCastUsherLine => 'Jde proti vám a jednou změní pruh.';

  @override
  String get afterHoursCastVelvetRope => 'Sametové lano';

  @override
  String get afterHoursCastVelvetRopeLine =>
      'Nízké. Přeskočte ho nebo změňte pruh.';

  @override
  String get afterHoursCastPopcornCart => 'Vozík s popcornem';

  @override
  String get afterHoursCastPopcornCartLine =>
      'Příliš vysoký na přeskok. Změňte pruh.';

  @override
  String get afterHoursCastFrontRowPass => 'Propustka do 1. řady';

  @override
  String get afterHoursCastMagnet => 'Magnet';

  @override
  String get afterHoursCastMagnetLine =>
      'Přitahuje vstupenky ze všech pruhů na osm sekund.';

  @override
  String get afterHoursCastTicket => 'Vstupenka';

  @override
  String get afterHoursCastBug => 'Rušivý brouk';

  @override
  String get afterHoursCastBugLine => 'Náhodně se toulá.';

  @override
  String get afterHoursCastTangle => 'Spleť';

  @override
  String get afterHoursCastTangleLine => 'Pomalu pronásleduje vaši zástrčku.';

  @override
  String get afterHoursCastStatic => 'Statické';

  @override
  String get afterHoursCastStaticLine =>
      'Mrtvé pole. Objeví se při každém třetím signálu.';

  @override
  String get afterHoursCastBrick => 'Napájecí zdroj';

  @override
  String get afterHoursCastBrickLine => 'Blok 2 × 2 při každém pátém signálu.';

  @override
  String get afterHoursCastGhost => 'Duch';

  @override
  String get afterHoursCastGhostLine =>
      'Pět sekund projdete vším kromě okraje.';

  @override
  String get afterHoursCastSnip => 'Střih';

  @override
  String get afterHoursCastSnipLine =>
      'Přestřihne kabel napůl za bonusové body.';

  @override
  String get afterHoursCastSignal => 'Signál';

  @override
  String get afterHoursCastSignalLine => 'Body a dva další segmenty.';

  @override
  String get afterHoursCastShelfCat => 'Kočka na polici';

  @override
  String get afterHoursCastShelfCatLine =>
      'Když obal přijíždí, plácne do něj a ten zrychlí.';

  @override
  String get afterHoursCastBluCase => 'Obal na Blu-ray';

  @override
  String get afterHoursCastBluCaseLine =>
      'Titul z vaší knihovny. Přesahující část se ořízne.';

  @override
  String get afterHoursCastSteelbook => 'Steelbook';

  @override
  String get afterHoursCastSteelbookLine =>
      'Každý desátý obal. Klouže mnohem rychleji.';

  @override
  String get afterHoursCastPerfect => 'Perfektní dopad';

  @override
  String get afterHoursCastPerfectLine =>
      'Když ho pustíte přesně, stoh se mírně rozšíří.';

  @override
  String get afterHoursCastBoxSet => 'Sběratelský box';

  @override
  String get afterHoursCastBoxSetLine =>
      'Tři perfektní dopady za sebou stoh výrazně rozšíří.';

  @override
  String get afterHoursCastDeadPixel => 'Mrtvý pixel';

  @override
  String get afterHoursCastDeadPixelLine =>
      'Padá z rozbitých bloků. Když ho chytíte, zúží posuvník.';

  @override
  String get afterHoursCastMacroblock => 'Makroblok';

  @override
  String get afterHoursCastMacroblockLine => 'Zmizí po jednom zásahu.';

  @override
  String get afterHoursCastKeyframe => 'Klíčový snímek';

  @override
  String get afterHoursCastKeyframeLine =>
      'Vydrží tři zásahy a vypadne z něj vylepšení.';

  @override
  String get afterHoursCastHdrLine => 'Dvakrát širší posuvník na osm sekund.';

  @override
  String get afterHoursCastBufferNet => 'Buffer';

  @override
  String get afterHoursCastBufferNetLine =>
      'Záchranná síť pod posuvníkem na jedno minutí.';

  @override
  String get afterHoursBufferRunCardTouch =>
      'Klepnutím skočíte, znovu ve vzduchu změníte stranu. Přejetím ke své straně sklouznete.';

  @override
  String get afterHoursPixelPurgeCardRemote =>
      'Vlevo a Vpravo pohybují posuvníkem.';

  @override
  String get remoteMediaNotificationTitle => 'Oznámení o vzdáleném přehrávání';

  @override
  String get remoteMediaNotificationSubtitle =>
      'Zobrazit systémové ovládání médií při sledování na jiném zařízení';

  @override
  String get remoteActivityWatching => 'Sledujete v aplikaci Moonfin';

  @override
  String get remoteActivityListening => 'Posloucháte v aplikaci Moonfin';

  @override
  String get clickpadSeeking => 'Povolit posun pomocí clickpadu';

  @override
  String get clickpadSeekingDescription =>
      'Určuje, kdy lze tlačítky vlevo a vpravo a přejetím po dotykové ploše posouvat přehrávání. Jinak první z nich jen zobrazí ovládací prvky.';

  @override
  String get clickpadSeekingControlsVisible => 'Při zobrazení ovládacích prvků';

  @override
  String get clickpadSeekingPausedOnly => 'Pouze při pozastavení';

  @override
  String get topNavbarStyle => 'Styl horní lišty';

  @override
  String get topNavbarStyleClassic => 'Klasický';

  @override
  String get topNavbarStyleTabline => 'Tabline';

  @override
  String get topNavbarStyleAtlas => 'Atlas';

  @override
  String get topNavbarStyleClassicHint => 'Standardní lišta';

  @override
  String get topNavbarStyleTablineHint =>
      'Textové záložky s podtržením, bez pozadí';

  @override
  String get topNavbarStyleAtlasHint =>
      'Záložky otevírají panel se zkratkami a grafikou';

  @override
  String get sidebarStyle => 'Styl bočního panelu';

  @override
  String get sidebarStyleClassic => 'Klasický';

  @override
  String get sidebarStyleReel => 'Reel';

  @override
  String get sidebarStyleMosaic => 'Mosaic';

  @override
  String get sidebarStyleClassicHint => 'Standardní boční panel';

  @override
  String get sidebarStyleReelHint => 'Kolo, které se otáčí mezi sekcemi';

  @override
  String get sidebarStyleMosaicHint => 'Panel dlaždic s grafikou knihoven';

  @override
  String navContinueIn(String section) {
    return 'Pokračovat v sekci $section';
  }

  @override
  String navFeatured(String title) {
    return 'Doporučeno: $title';
  }

  @override
  String get navOpenMenu => 'Otevřít nabídku';

  @override
  String get navReelSwipeHint =>
      'Přejetím otočíte, klepnutím doprostřed vyberete';

  @override
  String siloSectionBecauseYouEnjoy(String genres) {
    return 'Protože vás baví $genres';
  }

  @override
  String get siloSectionBecauseYouWatched => 'Protože jste zhlédli';

  @override
  String siloSectionBecauseYouWatchedTitle(String title) {
    return 'Protože jste zhlédli $title';
  }

  @override
  String get siloSectionForYou => 'Pro vás';

  @override
  String get siloSectionHiddenGems => 'Skryté klenoty';

  @override
  String get siloSectionHighlyRatedInLibrary =>
      'Nejlépe hodnocené ve vaší knihovně';

  @override
  String get siloSectionNextInYourSeries => 'Další ve vašich seriálech';

  @override
  String get siloSectionPickedFromYourHistory => 'Vybráno z vaší historie';

  @override
  String get siloSectionPopularOnServer => 'Populární na tomto serveru';

  @override
  String get siloSectionProfilesLikeYouEnjoyed =>
      'Oblíbené u podobných profilů';

  @override
  String get siloSectionRandomPicks => 'Náhodný výběr';

  @override
  String get siloSectionRecentlyAddedAudiobooks => 'Nedávno přidané audioknihy';

  @override
  String get siloSectionRecentlyAddedEbooks => 'Nedávno přidané e-knihy';

  @override
  String siloSectionRecentlyAddedIn(String library) {
    return 'Nedávno přidané v knihovně $library';
  }

  @override
  String get siloSectionRecentlyAddedManga => 'Nedávno přidaná manga';

  @override
  String get siloSectionRecentlyAddedMovies => 'Nedávno přidané filmy';

  @override
  String get siloSectionRecentlyAddedTv => 'Nedávno přidané seriály';

  @override
  String get siloSectionRecentlyReleasedAudiobooks =>
      'Nedávno vydané audioknihy';

  @override
  String get siloSectionRecentlyReleasedEbooks => 'Nedávno vydané e-knihy';

  @override
  String siloSectionRecentlyReleasedEpisodesIn(String library) {
    return 'Nedávno vydané díly v knihovně $library';
  }

  @override
  String siloSectionRecentlyReleasedIn(String library) {
    return 'Nedávno vydané v knihovně $library';
  }

  @override
  String get siloSectionRecentlyReleasedManga => 'Nedávno vydaná manga';

  @override
  String get siloSectionRecentlyReleasedMovies => 'Nedávno vydané filmy';

  @override
  String get siloSectionRecommendedForYou => 'Doporučeno pro vás';

  @override
  String get siloSectionReturningShows => 'Vracející se seriály';

  @override
  String get siloSectionSeasonalChristmasClassics => 'Vánoční klasika';

  @override
  String get siloSectionSeasonalChristmasComedies => 'Vánoční komedie';

  @override
  String get siloSectionSeasonalChristmasFamily => 'Rodinné Vánoce';

  @override
  String get siloSectionSeasonalChristmasFavorites => 'Oblíbené vánoční tituly';

  @override
  String get siloSectionSeasonalChristmasHallmark => 'Vánoce ve stylu Hallmark';

  @override
  String get siloSectionSeasonalChristmasRomcoms =>
      'Vánoční romantické komedie';

  @override
  String get siloSectionSeasonalEasterFaith => 'Velikonoční příběhy';

  @override
  String get siloSectionSeasonalEasterFamily => 'Velikonoční filmy';

  @override
  String get siloSectionSeasonalFamilyMovieNightFavorites =>
      'Oblíbené pro celou rodinu';

  @override
  String get siloSectionSeasonalFamilyMovieNight => 'Rodinný filmový večer';

  @override
  String get siloSectionSeasonalHalloweenAnimated => 'Animovaný Halloween';

  @override
  String get siloSectionSeasonalHalloweenFamily => 'Rodinný Halloween';

  @override
  String get siloSectionSeasonalHalloweenFavorites => 'Oblíbené na Halloween';

  @override
  String get siloSectionSeasonalHalloweenHorror => 'Halloweenské horory';

  @override
  String get siloSectionSeasonalHalloweenTv => 'Halloweenské seriály';

  @override
  String get siloSectionSeasonalNewYearFavorites => 'Novoroční filmy';

  @override
  String get siloSectionSeasonalSaturdayMorningCartoons =>
      'Sobotní ranní pohádky';

  @override
  String get siloSectionSeasonalSaturdayMorningModern =>
      'Oblíbené na sobotní ráno';

  @override
  String get siloSectionSeasonalSaturdayMorningNineties =>
      'Sobotní rána 90. let';

  @override
  String get siloSectionSeasonalStPatricksIrishFilm => 'Irské filmy';

  @override
  String get siloSectionSeasonalStPatricksIrishTv => 'Irské seriály';

  @override
  String get siloSectionSeasonalSummerBlockbusters => 'Letní trháky';

  @override
  String get siloSectionSeasonalSummerClassicSummer => 'Klasické letní filmy';

  @override
  String get siloSectionSeasonalSummerNostalgia => 'Letní nostalgie';

  @override
  String get siloSectionSeasonalThanksgivingFavorites =>
      'Filmy ke Dni díkůvzdání';

  @override
  String get siloSectionSeasonalThanksgivingFeelGood =>
      'Oblíbené na dobrou náladu';

  @override
  String get siloSectionSeasonalValentinesFavorites => 'Oblíbené na Valentýna';

  @override
  String get siloSectionSeasonalValentinesLoveStories =>
      'Klasické milostné příběhy';

  @override
  String get siloSectionSeasonalValentinesRomanticDramas =>
      'Romantická dramata';

  @override
  String get siloSectionSeasonalValentinesRomcoms =>
      'Valentýnské romantické komedie';

  @override
  String get siloSectionSeasonalPicks => 'Sezónní tipy';

  @override
  String siloSectionTopGenre(String genre) {
    return 'Top $genre';
  }

  @override
  String get siloSectionTopPicksToday => 'Dnešní nejlepší tipy';

  @override
  String get siloSectionTopRated => 'Nejlépe hodnocené';

  @override
  String get siloSectionTopRatedMovies => 'Nejlépe hodnocené filmy';

  @override
  String get siloSectionTopRatedTv => 'Nejlépe hodnocené seriály';

  @override
  String get siloSectionTrendingOnServer => 'Trendy na serveru';

  @override
  String get siloSectionTrendingThisWeek => 'Trendy tento týden';

  @override
  String get recordingsScopeMine => 'Moje';

  @override
  String get recordingsScopeEveryone => 'Všichni';

  @override
  String get myRecordings => 'Moje nahrávky';

  @override
  String get myRecordingsEmpty => 'Zde se zobrazí nahrávky, které naplánujete.';

  @override
  String get addToMyRecordings => 'Přidat do mých nahrávek';

  @override
  String get addedToMyRecordings => 'Přidáno do mých nahrávek';

  @override
  String get addSeriesToMyRecordings => 'Přidat seriál do mých nahrávek';

  @override
  String ownerRecordingOne(String name) {
    return 'Toto nahrává $name';
  }

  @override
  String ownerRecordingTwo(String first, String second) {
    return 'Toto nahrávají $first a $second';
  }

  @override
  String ownerRecordingMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dalších uživatelů to nahrává',
      many: '$count dalšího uživatele to nahrává',
      few: '$count další uživatelé to nahrávají',
      one: '$count další uživatel to nahrává',
    );
    return '$_temp0';
  }

  @override
  String ownerWaitingOne(String name) {
    return 'Na toto čeká také $name';
  }

  @override
  String ownerWaitingTwo(String first, String second) {
    return 'Na toto čekají také $first a $second';
  }

  @override
  String ownerWaitingMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dalších uživatelů na to také čeká',
      many: '$count dalšího uživatele na to také čeká',
      few: '$count další uživatelé na to také čekají',
      one: '$count další uživatel na to také čeká',
    );
    return '$_temp0';
  }

  @override
  String sharedCancelOne(String name) {
    return 'Tuto nahrávku má v sekci Moje nahrávky také $name. Zrušením ji zastavíte pro všechny.';
  }

  @override
  String sharedCancelTwo(String first, String second) {
    return 'Tuto nahrávku mají v sekci Moje nahrávky také $first a $second. Zrušením ji zastavíte pro všechny.';
  }

  @override
  String sharedCancelMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count dalších uživatelů to má také v Mých nahrávkách. Zrušením se zastaví pro všechny.',
      many:
          '$count dalšího uživatele to má také v Mých nahrávkách. Zrušením se zastaví pro všechny.',
      few:
          '$count další uživatelé to mají také v Mých nahrávkách. Zrušením se zastaví pro všechny.',
      one:
          '$count další uživatel to má také v Mých nahrávkách. Zrušením se zastaví pro všechny.',
    );
    return '$_temp0';
  }

  @override
  String sharedDeleteOne(String name) {
    return '$name má tuto nahrávku také v sekci Moje nahrávky. Smazáním ji odstraníte pro všechny.';
  }

  @override
  String sharedDeleteTwo(String first, String second) {
    return '$first a $second mají tuto nahrávku také v sekci Moje nahrávky. Smazáním ji odstraníte pro všechny.';
  }

  @override
  String sharedDeleteMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count dalších uživatelů to má také v Mých nahrávkách. Smazáním se odstraní pro všechny.',
      many:
          '$count dalšího uživatele to má také v Mých nahrávkách. Smazáním se odstraní pro všechny.',
      few:
          '$count další uživatelé to mají také v Mých nahrávkách. Smazáním se odstraní pro všechny.',
      one:
          '$count další uživatel to má také v Mých nahrávkách. Smazáním se odstraní pro všechny.',
    );
    return '$_temp0';
  }

  @override
  String get sharedKeep => 'Nechat';

  @override
  String get sharedCancelForEveryone => 'Zrušit pro všechny';

  @override
  String get sharedDeleteForEveryone => 'Smazat pro všechny';

  @override
  String get sharedSeriesChange =>
      'Tento seriál nahrávají i další uživatelé. Změny se projeví u všech.';

  @override
  String get sharedKeepAsIs => 'Ponechat beze změny';

  @override
  String get sharedChangeForEveryone => 'Změnit pro všechny';

  @override
  String get showOriginalTitle => 'Zobrazit původní název';

  @override
  String get showOriginalTitleDetailsDescription =>
      'Zobrazí na stránkách s podrobnostmi původní název, pokud se liší od lokalizovaného';

  @override
  String get showOriginalTitleLibraryDescription =>
      'Zobrazí u položek v knihovně původní název, pokud se liší od lokalizovaného';

  @override
  String get originalTitleModeOff => 'Vypnuto';

  @override
  String get originalTitleModeReplace => 'Zobrazit původní název';

  @override
  String get originalTitleModeSubtitle => 'Zobrazit jako podnadpis';

  @override
  String get originalTitleModeParentheses => 'Zobrazit v závorce';

  @override
  String get readerLayoutSingle => 'Jedna stránka';

  @override
  String get readerLayoutTwoPage => 'Dvě stránky';

  @override
  String get readerLayoutVertical => 'Svislé';

  @override
  String get readerRightToLeft => 'Zprava doleva (manga)';

  @override
  String get readerLeftToRight => 'Zleva doprava';

  @override
  String get readerThumbnails => 'Náhledy';

  @override
  String get readerHighlight => 'Zvýraznit';

  @override
  String get readerHighlightSaved => 'Zvýraznění uloženo';

  @override
  String get readerTextSelected => 'Text vybrán';

  @override
  String get readerSearchInDocument => 'Hledat v dokumentu';

  @override
  String get readerContents => 'Obsah';

  @override
  String get readerHighlights => 'Zvýraznění';

  @override
  String get readerNoHighlights => 'Zatím žádná zvýraznění';

  @override
  String get readerSettings => 'Nastavení čtení';

  @override
  String get readerThemeOriginal => 'Originál';

  @override
  String get readerThemePaper => 'Papír';

  @override
  String get readerThemeQuiet => 'Tlumený';

  @override
  String get readerThemeCalm => 'Klidné';

  @override
  String get readerThemeNight => 'Noc';

  @override
  String get readerFontSystem => 'Systémové';

  @override
  String get readerFontSerif => 'Patkové';

  @override
  String get readerFontSans => 'Bezpatkové';

  @override
  String get readerFontMono => 'Mono';

  @override
  String get readerJustify => 'Zarovnat do bloku';

  @override
  String get readerBold => 'Tučné';

  @override
  String get readerScroll => 'Posouvání';

  @override
  String get readerInvertColors => 'Invertovat barvy';

  @override
  String get readerMarkRead => 'Označit jako přečtené';

  @override
  String get readerReload => 'Načíst znovu';

  @override
  String get readerFontBook => 'Kniha';

  @override
  String get readerLinkFailed => 'Tento odkaz se nepodařilo otevřít';

  @override
  String get readerFitPage => 'Přizpůsobit stránce';

  @override
  String get readerFitWidth => 'Přizpůsobit šířce';

  @override
  String get readerFitHeight => 'Přizpůsobit výšce';

  @override
  String get readerZoom => 'Přiblížit';

  @override
  String get readerReadNextIssue => 'Číst další číslo';

  @override
  String get readerPdfWrongPassword =>
      'Zadané heslo neodemkne tento soubor PDF';

  @override
  String get shufflePickBadge => 'POMOZTE MI VYBRAT';

  @override
  String shufflePickProgress(int current, int total) {
    return 'Otázka $current z $total';
  }

  @override
  String shufflePickProgressShort(int current, int total) {
    return '$current z $total';
  }

  @override
  String get shufflePickYourAnswers => 'VAŠE ODPOVĚDI';

  @override
  String get shufflePickChange => 'Změnit';

  @override
  String shufflePickQuestionCaption(int number) {
    return 'OTÁZKA $number';
  }

  @override
  String get shufflePickTypeTitle => 'Film, nebo seriál?';

  @override
  String get shufflePickTypeSub =>
      'Vyberte jednu možnost, nebo to nechte otevřené.';

  @override
  String get shufflePickMovie => 'Film';

  @override
  String get shufflePickShow => 'Seriál';

  @override
  String get shufflePickEither => 'Obojí';

  @override
  String get shufflePickAnythingGoes => 'Nechám to na náhodě';

  @override
  String get shufflePickMovieOrShow => 'Film nebo seriál';

  @override
  String shufflePickMovieCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString filmů',
      many: '$countString filmu',
      few: '$countString filmy',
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
      other: '$countString seriálů',
      many: '$countString seriálu',
      few: '$countString seriály',
      one: '$countString seriál',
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
      other: '$countString titulů',
      many: '$countString titulu',
      few: '$countString tituly',
      one: '$countString titul',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickLibraryTitle => 'Která knihovna?';

  @override
  String get shufflePickLibrarySubMovies =>
      'Zobrazeny jsou pouze knihovny s filmy.';

  @override
  String get shufflePickLibrarySubShows =>
      'Zobrazeny jsou pouze knihovny se seriály.';

  @override
  String get shufflePickLibrarySubBoth =>
      'Zobrazeny jsou pouze knihovny s filmy nebo seriály.';

  @override
  String get shufflePickAllLibraries => 'Všechny knihovny';

  @override
  String get shufflePickGenreTitle => 'Máte na mysli nějaký žánr?';

  @override
  String get shufflePickGenreSub => 'Vyberte jeden, nebo to nechte otevřené.';

  @override
  String get shufflePickAnyGenre => 'Jakýkoli žánr';

  @override
  String get shufflePickTimeTitle => 'Kolik máte času?';

  @override
  String get shufflePickTimeSub =>
      'Vybereme jen filmy, které se do něj vejdou.';

  @override
  String get shufflePickTimeShort => 'Do 90 minut';

  @override
  String get shufflePickTimeShortHint => 'Něco krátkého';

  @override
  String get shufflePickTimeNormal => 'Kolem 2 hodin';

  @override
  String get shufflePickTimeNormalHint => 'Klasický filmový večer';

  @override
  String get shufflePickTimeLong => 'Velkofilm';

  @override
  String get shufflePickTimeLongHint => 'Delší filmy nevadí';

  @override
  String get shufflePickDoesntMatter => 'Nezáleží na tom';

  @override
  String get shufflePickAnyLength => 'Jakákoli délka';

  @override
  String get shufflePickSeenTitle => 'Už jste to viděli?';

  @override
  String get shufflePickSeenSub =>
      'Zvolte něco nového, nebo se vraťte k oblíbené klasice.';

  @override
  String get shufflePickSomethingNew => 'Něco nového';

  @override
  String get shufflePickSomethingNewHint => 'Ještě nezhlédnuto';

  @override
  String get shufflePickRewatch => 'Znovu zhlédnout';

  @override
  String get shufflePickRewatchHint => 'Oblíbená klasika';

  @override
  String get shufflePickSeenOrNot => 'Zhlédnuté i nové';

  @override
  String get shufflePickProgressTitle => 'Něco nového, nebo chcete pokračovat?';

  @override
  String get shufflePickProgressSub =>
      'Začněte nový seriál, nebo se vraťte k rozkoukanému.';

  @override
  String get shufflePickStartNew => 'Začít něco nového';

  @override
  String get shufflePickStartNewHint => 'Seriály, které jste ještě nezačali';

  @override
  String get shufflePickKeepWatching => 'Pokračovat ve sledování';

  @override
  String get shufflePickKeepWatchingHint => 'Navázat tam, kde jste skončili';

  @override
  String get shufflePickNewOrStarted => 'Nové i rozkoukané';

  @override
  String get shufflePickSurprise => 'Překvapte mě';

  @override
  String get shufflePickPicked => 'VYBRÁNO PRO VÁS';

  @override
  String get shufflePickClosest => 'NEJBLIŽŠÍ SHODA';

  @override
  String shufflePickRelaxed(int count, String answers) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Žádný titul nesplnil vše, takže tento výběr ignoruje vaše odpovědi: $answers.',
      many:
          'Žádný titul nesplnil vše, takže tento výběr ignoruje vaši odpověď: $answers.',
      few:
          'Žádný titul nesplnil vše, takže tento výběr ignoruje vaše odpovědi: $answers.',
      one:
          'Žádný titul nesplnil vše, takže tento výběr ignoruje vaši odpověď: $answers.',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickRelaxSeen => 'zhlédnutí';

  @override
  String get shufflePickRelaxProgress => 'nové nebo rozkoukané';

  @override
  String get shufflePickRelaxTime => 'délka';

  @override
  String get shufflePickRelaxGenre => 'žánr';

  @override
  String get shufflePickRelaxLibrary => 'knihovna';

  @override
  String shufflePickAnd(String first, String second) {
    return '$first a $second';
  }

  @override
  String get shufflePickMoreInfo => 'Více informací';

  @override
  String get shufflePickNotThisOne => 'Tento ne';

  @override
  String get shufflePickShuffleAgain => 'Zamíchat znovu';

  @override
  String get shufflePickStartOver => 'Začít znovu';

  @override
  String shufflePickCount(int current, int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: 'Návrh $current z $totalString shod',
      many: 'Návrh $current z $totalString shody',
      few: 'Návrh $current ze $totalString shod',
      one: 'Návrh $current z $totalString shody',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickAlsoFits => 'TAKÉ ODPOVÍDÁ';

  @override
  String get shufflePickInProgress => 'Rozkoukáno';

  @override
  String get shufflePickNothing => 'Není z čeho vybírat';

  @override
  String get shufflePickLoadFailed => 'Načítání ze serveru selhalo.';

  @override
  String get subtitleSyncTitle => 'Synchronizovat se zvukem';

  @override
  String get subtitleSyncAction => 'Synchronizovat';

  @override
  String get subtitleSyncReset => 'Resetovat časování';

  @override
  String get subtitleSyncOriginalTiming => 'Původní časování';

  @override
  String get subtitleSyncHint =>
      'Server analyzuje zvuk a přizpůsobí načasování titulků. U dlouhého videa to může trvat několik minut.';

  @override
  String get subtitleSyncQueued => 'Čekání na server';

  @override
  String get subtitleSyncAnalyzing => 'Analýza zvuku';

  @override
  String get subtitleSyncMatching => 'Zarovnávání titulků';

  @override
  String get subtitleSyncAlreadySynced => 'Titulky už odpovídají zvuku.';

  @override
  String get subtitleSyncNoMatch =>
      'Tyto titulky neodpovídají zvuku. Pravděpodobně jsou určeny pro jinou verzi.';

  @override
  String get subtitleSyncNoAudio =>
      'Server nedokáže přečíst zvukovou stopu tohoto videa.';

  @override
  String get subtitleSyncUnavailable =>
      'Server teď nemůže synchronizovat titulky. Zkuste to znovu později.';

  @override
  String get subtitleSyncChanged =>
      'Titulky se během synchronizace změnily. Zkuste to znovu.';

  @override
  String get subtitleSyncFailed => 'Titulky se nepodařilo synchronizovat.';

  @override
  String get subtitleSyncResetDone => 'Původní časování obnoveno.';

  @override
  String get subtitleSyncError =>
      'Nepodařilo se spojit se synchronizací titulků na serveru.';

  @override
  String get subtitleSyncForbidden =>
      'Tento účet nemůže synchronizovat titulky.';

  @override
  String subtitleSyncSynced(String offset) {
    return 'Synchronizováno ($offset)';
  }

  @override
  String get subtitleSyncStillRunning =>
      'Server stále synchronizuje. Nové načasování se zobrazí při příštím načtení titulků.';

  @override
  String get favoriteMoviesRow => 'Oblíbené filmy';

  @override
  String get favoriteSeriesRow => 'Oblíbené seriály';

  @override
  String get favoriteEpisodesRow => 'Oblíbené díly';

  @override
  String get favoritePeopleRow => 'Oblíbené osoby';

  @override
  String get favoriteArtistsRow => 'Oblíbení interpreti';

  @override
  String get favoriteMusicVideosRow => 'Oblíbená hudební videa';

  @override
  String get favoriteAlbumsRow => 'Oblíbená alba';

  @override
  String get favoriteSongsRow => 'Oblíbené skladby';

  @override
  String get imdbListsTitle => 'Seznamy IMDb';

  @override
  String get imdbListsSubtitle => 'Seřadit řádky žebříčků IMDb.';

  @override
  String get tmdbListsTitle => 'Seznamy TMDB';

  @override
  String get tmdbListsSubtitle => 'Seřadit řádky žebříčků TMDB.';

  @override
  String get tmdbListsNeedsKey =>
      'Pro použití této funkce je potřeba v nastavení Moonbase zadat klíč TMDB API.';

  @override
  String get seerrRowsTitle => 'Řádky Seerr';

  @override
  String get seerrRowsSubtitle => 'Nastavte řady objevování ze Seerr.';

  @override
  String get customRowsTitle => 'Vlastní řady';

  @override
  String get customRowsSubtitle =>
      'POKROČILÉ: Nastavte vlastní řádky na domovské obrazovce z různých zdrojů.';

  @override
  String get mediaTypeBadgesTitle => 'Odznaky typu média';

  @override
  String get mediaTypeBadgesSubtitle =>
      'Zobrazovat štítky FILM / SERIÁL na kartách externích řad na domovské obrazovce';

  @override
  String get refreshCustomRowsTitle => 'Obnovit vlastní řádky';

  @override
  String get refreshCustomRowsSubtitle =>
      'Vynutit úplnou aktualizaci mezipaměti vlastních řádků.';

  @override
  String get refreshCustomRowsProgressTitle => 'Obnovování vlastních řádků';

  @override
  String get refreshCustomRowsProgressBody =>
      'Obnovujeme vaše vlastní řádky a aktualizujeme jejich mezipaměť...';

  @override
  String get refreshCustomRowsDone => 'Vlastní řádky byly obnoveny.';

  @override
  String refreshCustomRowsFailed(String detail) {
    return 'Vlastní řádky se nepodařilo obnovit: $detail';
  }

  @override
  String get rewatchRowTitle => 'Zhlédnout znovu';

  @override
  String get displayRewatchRow => 'Zobrazovat řádek „Zhlédnout znovu“';

  @override
  String get displayRewatchRowSubtitle =>
      'Zobrazit řádek Zhlédnout znovu v sekcích domovské obrazovky.';

  @override
  String get rewatchSortDescription =>
      'Vyberte způsob řazení dokončených položek';

  @override
  String get rewatchSortRecentlyWatched => 'Naposledy zhlédnuté';

  @override
  String get rewatchSortRandom => 'Náhodný výběr';

  @override
  String get rewatchIncludeMovies => 'Zahrnout filmy';

  @override
  String get rewatchIncludeMoviesSubtitle =>
      'Zobrazit zhlédnuté filmy v řádku Zhlédnout znovu';

  @override
  String get rewatchIncludeShows => 'Zahrnout seriály';

  @override
  String get rewatchIncludeShowsSubtitle =>
      'Zobrazit zhlédnuté seriály v řádku Zhlédnout znovu';

  @override
  String get rewatchIncludeCollections => 'Zahrnout kolekce';

  @override
  String get rewatchIncludeCollectionsSubtitle =>
      'Zobrazit zhlédnuté kolekce v řádku Zhlédnout znovu';

  @override
  String get homeRowKindCollections => 'Řada kolekcí';

  @override
  String homeRowKindCollectionsFrom(String server) {
    return 'Řada kolekcí ze serveru $server';
  }

  @override
  String get homeRowKindGenres => 'Řádek žánrů';

  @override
  String get homeRowKindPlaylists => 'Řádek playlistů';

  @override
  String get homeRowKindAudio => 'Zvukový řádek';

  @override
  String get stillWatchingPromptDescription =>
      'Po X dílech za sebou se zeptá, zda chcete pokračovat ve sledování.';

  @override
  String get audioRedetectTitle => 'Znovu rozpoznat a použít doporučené';

  @override
  String get audioRedetectSubtitle =>
      'Znovu spustit detekci zvuku a obnovit doporučená nastavení.';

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
