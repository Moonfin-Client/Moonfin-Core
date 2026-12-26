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
  String get animeMarkerPending => 'Čeká na vyřízení';

  @override
  String get animeMarkerRecap => 'Recap';

  @override
  String get interfaceLanguage => 'Jazyk rozhraní';

  @override
  String get systemLanguageDefault => 'Výchozí nastavení systému';

  @override
  String get signIn => 'Přihlaste se';

  @override
  String get signingIn => 'Signing in...';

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
  String get waitingForAuthorization => 'Čekání na autorizaci...';

  @override
  String get back => 'Zpět';

  @override
  String get serverUnavailable => 'Server je nedostupný';

  @override
  String get loginFailed => 'Přihlášení se nezdařilo';

  @override
  String get loginForbidden =>
      'This account can\'t sign in right now. It may be outside its allowed hours, locked or disabled. Try again later or ask an administrator.';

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
  String get accountActive => 'Aktivní';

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
  String get avatarPickerPeople => 'Lidé';

  @override
  String get avatarPickerAnimals => 'Animals';

  @override
  String get avatarPickerUse => 'Use this avatar';

  @override
  String get avatarPickerUpdated => 'Profile picture updated';

  @override
  String get avatarPickerUploadPhoto => 'Upload a photo';

  @override
  String get avatarPickerNow => 'Teď';

  @override
  String get avatarPickerNew => 'New';

  @override
  String get avatarPickerYourPicture => 'Your picture now';

  @override
  String get avatarPickerKeepCurrent => 'Keep your current picture';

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
    return 'Used for music, books and playlists while $themeName\'s layout is on';
  }

  @override
  String get detailScreenStyleMoonfin => 'Klasický';

  @override
  String get detailScreenStyleModern => 'Moderní';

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
  String get spotlightFilmography => 'Filmografie';

  @override
  String get spotlightCollectionsCard => 'Kolekce';

  @override
  String get spotlightPlaylistOrder => 'Playlist Order';

  @override
  String get spotlightMoviesAndShows => 'Movies & Shows';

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
  String get detailScreenStylePremiere => 'Premiéra';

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
  String get detailShowFullDate => 'Show Full Date';

  @override
  String get detailShowFullDateSubtitle =>
      'Show the full release or air date instead of only the year on details pages';

  @override
  String get recommendationSystem => 'Systém doporučení';

  @override
  String get recommendationSystemSubtitle =>
      'Použijte algoritmus Moonfin doporučuje pro místní knihovnu, nebo online metriky podobnosti z TMDb. Poznámka: Online doporučení vyžadují integraci Seerr.';

  @override
  String get recommendationSystemMoonfin => 'Moonfin doporučuje';

  @override
  String get recommendationSystemJellyfin => 'Server Recommends';

  @override
  String get recommendationSystemTmdb => 'Podobnost podle TMDb';

  @override
  String get recommendationSystemHybrid => 'Hybrid';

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
  String get appIcon => 'App Icon';

  @override
  String get appIconClassic => 'Klasický';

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
      'Deepen blacks and enrich artwork. Best on OLED displays.';

  @override
  String get oledModeSubtle => 'Subtle';

  @override
  String get oledModeVivid => 'Vivid';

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
      'Auto measures this device and holds back on the ones short on memory, which keeps fewer images in memory and leaves trailers as still images. Takes full effect on the next launch.';

  @override
  String get performanceModeAuto => 'Automaticky';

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
  String get rendererModeAuto => 'Automaticky';

  @override
  String get rendererModeSkia => 'Skia';

  @override
  String get trailerPreviewHeldBack =>
      'Off because Performance is set to Reduced for this device';

  @override
  String get settingsAppearanceThemeSubtitle =>
      'Přepínejte mezi Moonfin a Neon Pulse bez restartování aplikace';

  @override
  String get customThemeTitle => 'Vlastní motiv';

  @override
  String get customThemeSubtitle =>
      'Vlastní motivy mění vzhled napříč celým Moonfinem. Vyberte si možnost, která vyhovuje vašemu stylu.';

  @override
  String get keyboardStyle => 'Keyboard Style';

  @override
  String get keyboardStyleDescription =>
      'Native uses your TV\'s own keyboard. Classic is the original Moonfin keyboard. Glass is a frosted panel with larger keys. Docked fills the bottom of the screen and shows what you type above the keys.';

  @override
  String get keyboardStyleNative => 'Native';

  @override
  String get keyboardStyleClassic => 'Klasický';

  @override
  String get keyboardStyleGlass => 'Glass';

  @override
  String get keyboardStyleDocked => 'Docked';

  @override
  String get keyboardSpace => 'space';

  @override
  String get keyboardHoldForAccents => 'hold for accents';

  @override
  String get keyboardClose => 'close';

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
  String get gameOrientation => 'Game orientation';

  @override
  String get gameOrientationSubtitle =>
      'Screen orientation while playing games';

  @override
  String get landscape => 'Landscape';

  @override
  String get portrait => 'Portrait';

  @override
  String get gameEmulatorSettings => 'Nastavení emulátoru';

  @override
  String get gameNoCoreOptions =>
      'Toto jádro nemá žádné nastavitelné možnosti.';

  @override
  String get gameHoldToOpenMenu => 'Podržením otevřete nabídku';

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
  String get seriesStatusUnreleased => 'Unreleased';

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
  String get additionalParts => 'Additional Parts';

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
  String get goToAlbumOrArtist => 'Go to Album or Artist';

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
  String get noOtherAudioTracks => 'No other audio tracks';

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
  String get fetchingSubtitles => 'Fetching subtitles';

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
  String get downloadQualityHigh => 'High';

  @override
  String get downloadQualityMedium => 'Střední';

  @override
  String get downloadQualityLow => 'Low';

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
  String get downloadAllItems => 'All items';

  @override
  String get downloadUnwatchedItems => 'All unwatched items';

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
    return '$count unknown';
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
  String get starring => 'STARRING';

  @override
  String get directors => 'REŽIE';

  @override
  String get writer => 'SCÉNÁŘ';

  @override
  String get writers => 'SCENÁRISTÉ';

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
  String get shuffleAll => 'Shuffle All';

  @override
  String get shuffleAllMusic => 'Zamíchat veškerou hudbu';

  @override
  String get carSignInPrompt => 'Přihlaste se do Moonfinu na telefonu';

  @override
  String get carServerUnreachable => 'Nelze se připojit k serveru';

  @override
  String get carListenNow => 'Listen Now';

  @override
  String get carRecentlyPlayed => 'Recently Played';

  @override
  String get carInstantMix => 'Instant Mix';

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
  String get playerQueue => 'Playback queue';

  @override
  String get playerPreviousQueueItem => 'Previous queue item';

  @override
  String get playerNextQueueItem => 'Next queue item';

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
  String get unknownSize => 'Unknown Size';

  @override
  String get unknownCodec => 'Unknown Codec';

  @override
  String get playbackInformation => 'Informace o přehrávání';

  @override
  String get showMpvStats => 'Zobrazit mpv statistiky (Shift+I)';

  @override
  String get hideMpvStats => 'Skrýt mpv statistiky (Shift+I)';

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
  String get keyboardShortcutsTitle => 'Klávesové zkratky';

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
  String get keyNameDelete => 'Smazat';

  @override
  String get keyNamePageUp => 'Page Up';

  @override
  String get keyNamePageDown => 'Page Down';

  @override
  String get keyNameHome => 'Domů';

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
  String get bookReadingUnavailableTitle => 'Books can\'t be read on Apple TV';

  @override
  String get bookReadingUnavailableMessage =>
      'Open it in Moonfin on a phone, tablet or computer to read it. Audiobooks still play here.';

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
  String get noProgramData => 'No program data';

  @override
  String get liveBadge => 'ŽÍT';

  @override
  String get liveTvJumpToLive => 'Jump to Live';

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
  String get seriesRecordingAllEpisodes => 'Všechny epizody';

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
  String get cancelRecordingAction => 'Zrušit nahrávání';

  @override
  String get programSetToRecord => 'Program nastaven k nahrávání';

  @override
  String get recordingCancelled => 'Nahrávání zrušeno';

  @override
  String get unableToCreateRecording => 'Nelze vytvořit záznam';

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
  String get watch => 'Sledovat';

  @override
  String get watchChannelLive => 'Watch channel live';

  @override
  String get liveTvWatchFromStart => 'Watch from the start';

  @override
  String get liveTvRecordingFromStartPrompt =>
      'This program is being recorded, so you can watch it from the beginning.';

  @override
  String get close => 'Zavřít';

  @override
  String failedToPlayChannel(String name) {
    return 'Nepodařilo se přehrát $name';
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
    return 'Still searching $sources';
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
    return 'Episode $first-$last';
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
  String get savedMediaRead => 'Číst';

  @override
  String get savedMediaCancelDownload => 'Cancel download';

  @override
  String get sortBySize => 'Size';

  @override
  String get sortByName => 'Jméno';

  @override
  String get sortByDateAdded => 'Date added';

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
  String get settingsSearchHint => 'Search settings';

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
  String get focusColorThemeDefault => 'Theme Default';

  @override
  String get watchedIndicators => 'Sledované indikátory';

  @override
  String get showPosterLabels => 'Poster Labels';

  @override
  String get showPosterLabelsSubtitle =>
      'Show the labels on posters, such as 4K or HDR.';

  @override
  String get always => 'Vždy';

  @override
  String get mixedRowsOnly => 'Mixed rows only';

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
  String get loadingAnimationSizeThumbnail => 'Náhled';

  @override
  String get loadingAnimationSizeSmall => 'Malý';

  @override
  String get loadingAnimationSizeMedium => 'Střední';

  @override
  String get loadingAnimationSizeLarge => 'Velký';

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
  String get loadingAnimationPositionBouncing => 'Poskakující';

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
  String get snow => 'Sněžení';

  @override
  String get fireworks => 'Ohňostroj';

  @override
  String get confetti => 'Konfety';

  @override
  String get fallingLeaves => 'Padající listí';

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
  String get seasonalDensityNormal => 'Normální';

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
  String get seasonalRowCountry => 'Země';

  @override
  String get seasonalRowCountryAuto => 'Automatický';

  @override
  String get countryUnitedStates => 'United States';

  @override
  String get countryCanada => 'Canada';

  @override
  String get seasonalRowCountryOther => 'Ostatní';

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
  String get detailsBackgroundOpacity => 'Background Opacity';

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
  String get stretch => 'Úsek';

  @override
  String get refreshRateSwitching => 'Přepínání obnovovací frekvence';

  @override
  String get disabled => 'Vypnuto';

  @override
  String get manual => 'Manual';

  @override
  String get autoDetect => 'Auto Detect';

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
  String get showDescriptionOnPause => 'Zobrazit popis při pauze';

  @override
  String get dimVideoShowOverview =>
      'Ztlumit video a zobrazit text přehledu při pozastavení';

  @override
  String get showChapterMarkers => 'Chapter Marks';

  @override
  String get showChapterMarkersDescription =>
      'Mark where each chapter starts on the seek bar';

  @override
  String get osdLockButton => 'Tlačítko zámku OSD';

  @override
  String get osdLockButtonDescription =>
      'Zobrazit zamykací tlačítko, které blokuje dotykový vstup, dokud jej dlouho nestisknete';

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
  String get detailMetadataStatus => 'Stav série';

  @override
  String get detailMetadataStatusSubtitle =>
      'Shows whether the series is continuing, ended, or returning';

  @override
  String get detailMetadataGenres => 'Žánry';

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
  String get detailSectionGroupOther => 'Ostatní';

  @override
  String get detailSectionLogo => 'Logo';

  @override
  String get detailSectionLogoSubtitle => 'Shows the title as text when off';

  @override
  String get detailSectionTagline => 'Slogan';

  @override
  String get detailSectionPoster => 'Plakát';

  @override
  String get detailSectionVersionBadge => 'Version badge';

  @override
  String get detailSectionUpNext => 'Další Nahoru';

  @override
  String get detailSectionLyrics => 'Text';

  @override
  String get detailSectionCast => 'Odeslat';

  @override
  String get detailSectionCastSubtitle => 'Also on collection pages';

  @override
  String get detailSectionCrew => 'Directors & writers';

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
  String get detailSectionSeerrRecommendations => 'Doporučení';

  @override
  String get detailSectionSeerrSimilar => 'Similar titles';

  @override
  String get detailSectionSeerrCollection => 'Collection banner';

  @override
  String get detailSectionSeerrPersonAppearances => 'Účinkování';

  @override
  String get detailSectionSeerrPersonCrew => 'Crew credits';

  @override
  String get detailSectionPersonPagesSubtitle => 'On person pages';

  @override
  String get detailSectionBiography => 'Životopis';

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
  String get upcomingEpisodeToday => 'Dnes';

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
  String get moveUp => 'Posunout nahoru';

  @override
  String get moveDown => 'Přesunout dolů';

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
      'Pick the track the file marks as default before matching languages.';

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
  String get transcodeAudioCodecs => 'Transcode Audio Codecs';

  @override
  String get transcodeAudioCodecsDescription =>
      'The server converts audio in these formats instead of sending it as is.';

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
  String get defaultToNoSubtitles => 'Výchozí nastavení je Bez titulků';

  @override
  String get turnOffSubtitlesByDefault =>
      'Ve výchozím nastavení titulky vypnout';

  @override
  String get subtitleSize => 'Velikost titulků';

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
  String get tvOfflineDownloads => 'Enable Offline Downloads';

  @override
  String get tvOfflineDownloadsSubtitle =>
      'Show download actions on item pages';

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
  String get sdCard => 'SD card';

  @override
  String get downloadLocationLimitedByAndroid =>
      'Android only lets Moonfin write to the folders it owns, and this device has no removable storage. Turn on Save to Downloads folder above to keep downloads somewhere other apps can reach.';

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
      'Transcoding: Time Remaining Unavailable';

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
  String get showLiveTvButton => 'Show Live TV Button';

  @override
  String get showDownloadsButton => 'Show Downloads Button';

  @override
  String get showLibrariesInButton => 'Zobrazit knihovny na liště Toolbar';

  @override
  String get showLibrariesIndividually => 'Show Libraries Individually';

  @override
  String get showLibrariesIndividuallySubtitle =>
      'Show each library as its own button in the navigation bar instead of in the Libraries menu';

  @override
  String get navbarAlwaysExpanded => 'Vždy zobrazovat popisky navigační lišty';

  @override
  String get showSeerrButton => 'Zobrazit tlačítko Seerr';

  @override
  String get navbarOpacity => 'Neprůhlednost navigační lišty';

  @override
  String get navbarColor => 'Barva navigační lišty';

  @override
  String get mediaBarOverlayColor => 'Overlay Color';

  @override
  String get mediaBarOverlayOpacity => 'Overlay Opacity';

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
  String get libraryStyleClassic => 'Klasický';

  @override
  String get libraryStyleModern => 'Moderní';

  @override
  String get libraryStyleDocked => 'Docked';

  @override
  String get bookLibraryStyle => 'Book Library Style';

  @override
  String get bookLibraryStyleDescription =>
      'Classic is the original shelves under a featured title. Reading Room leads with what you\'re reading on large cards. Bookstore browses the whole library in a grid.';

  @override
  String get bookLibraryStyleClassic => 'Klasický';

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
  String get musicLibraryStyleClassic => 'Klasický';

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
  String get peekHomeRows => 'Peek Home Rows';

  @override
  String get peekHomeRowsDescription =>
      'Show the top half of the first row along the bottom of the media bar';

  @override
  String get mediaBarModeMoonfin => 'Moonfin';

  @override
  String get mediaBarModeMakd => 'MakD';

  @override
  String get mediaBarModeOff => 'Vypnuto';

  @override
  String get mediaBarModeBookshelf => 'Bookshelf';

  @override
  String get mediaBarModeGallery => 'Gallery';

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
  String get mediaBarSortDateAddedNewest => 'Datum přidání (od nejnovějších)';

  @override
  String get mediaBarSortDateAddedOldest => 'Datum přidání (od nejstarších)';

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
  String get trailerVolume => 'Trailer Volume';

  @override
  String get trailerVolumeDescription => 'How loud media bar trailers play';

  @override
  String get trailerCaptions => 'Trailer Captions';

  @override
  String get trailerCaptionsDescription => 'Show captions on YouTube trailers';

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
  String get previewVolume => 'Preview Volume';

  @override
  String get previewVolumeDescription =>
      'How loud media previews on cards play';

  @override
  String get latestMedia => 'Nejnovější média';

  @override
  String get recentlyReleased => 'Nedávno vydáno';

  @override
  String get recentlyReleasedSeriesType => 'Recently Released Series Sort By';

  @override
  String get recentlyReleasedSeriesTypeDescription =>
      'Sort Recently Released Series home rows by series, latest season, or latest episode air date';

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
  String get favoriteChannels => 'Favorite Channels';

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
  String get fullScreenRows => 'Rozšířené domovské řádky';

  @override
  String get fullScreenRowsDescription =>
      'Omezit domovské řádky na 1 řádek na obrazovku';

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
  String get homeRowsExternalLists => 'Externí seznamy';

  @override
  String get homeRowsStreamingServices => 'Streaming Services';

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
  String get pinSynced => 'PIN synced';

  @override
  String get pinResetFailed =>
      'The PIN on the server could not be cleared. If it is still set, ask a server administrator to remove it.';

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
  String get screensaverVisualComponents => 'Visual Components';

  @override
  String get screensaverLibraryContent => 'Library Content';

  @override
  String get screensaverBackdrop => 'Pozadí';

  @override
  String get screensaverBackdropBlack => 'Černý';

  @override
  String get screensaverBackdropMoonfin => 'Moonfin';

  @override
  String get screensaverBackdropCalm => 'Calm';

  @override
  String get screensaverBackdropNeonPulse => 'Neonový puls';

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
  String get genresAndTags => 'Genres and Tags';

  @override
  String get seerrDiscoveryRows => 'Objevovací řádky Seerr';

  @override
  String get seerrDiscoverSliders => 'Seerr Discover Sliders';

  @override
  String get yourWatchlist => 'Your Watchlist';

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
  String get notificationsTitle => 'Oznámení';

  @override
  String get notificationsSettingsSubtitle =>
      'Alerts from your server, quiet hours, and history';

  @override
  String get notificationsSeerrLink =>
      'Choose which request, issue, and library alerts you get';

  @override
  String get notificationsLibrarySection => 'Knihovna';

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
  String get notificationsRecordings => 'Nahrávky';

  @override
  String get notificationsRecordingsSubtitle =>
      'When a recording you scheduled finishes or fails';

  @override
  String get notificationsOtherSection => 'Ostatní';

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
  String get notificationChannelGeneral => 'Obecné';

  @override
  String get notificationChannelRequests => 'New requests';

  @override
  String get notificationChannelRequestUpdates => 'Request updates';

  @override
  String get notificationChannelIssues => 'Problémy';

  @override
  String get notificationChannelNewMedia => 'New media';

  @override
  String get notificationChannelReminders => 'Reminders';

  @override
  String get notificationChannelMessages => 'Server messages';

  @override
  String get notificationChannelWatchParty => 'Watch parties';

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
    return 'Stahování · $percent %';
  }

  @override
  String get seerrImportingStatus => 'Importuje se';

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
    return '$count Položky';
  }

  @override
  String get seerrSettings => 'Nastavení Seerr';

  @override
  String get requestMore => 'Vyžádejte si více';

  @override
  String get requestMore4k => 'Request More in 4K';

  @override
  String get request => 'Žádost';

  @override
  String get request4k => 'Request 4K';

  @override
  String get requested4k => '4K Requested';

  @override
  String get cancelRequest => 'Zrušit požadavek';

  @override
  String get cancelRequest4k => 'Cancel 4K Request';

  @override
  String get playInMoonfin => 'Hrajte v Moonfin';

  @override
  String get requestedByLabel => 'Requested by';

  @override
  String requestedByName(String name) {
    return 'Požadováno $name';
  }

  @override
  String get manageRequests => 'Manage Requests';

  @override
  String get watchlist => 'Watchlist';

  @override
  String get onWatchlist => 'On Watchlist';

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
    return 'Request 4K $type';
  }

  @override
  String get submitRequest => 'Odeslat žádost';

  @override
  String get allSeasons => 'Všechna roční období';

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
  String get adminEmbyConnect => 'Emby Připojit';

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
  String get adminTranscodingHwaAdvanced => 'Moderní';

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
  String get adminExternalIdTypeBook => 'Kniha';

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
  String get adminImageTypeMenu => 'Nabídka';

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
  String get adminMetadataFieldArtists => 'Interpreti';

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
  String get adminMetadataSectionRatings => 'Hodnocení';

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
  String get adminLiveTvTabRecordings => 'Nahrávky';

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
  String get adminLogLevelNone => 'Žádné';

  @override
  String get adminActivityAllUsers => 'All users';

  @override
  String adminTaskLastRan(String time, String duration) {
    return 'Last ran $time, taking $duration.';
  }

  @override
  String get adminTaskResultFailed => 'Selhalo';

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
  String get adminLogWatch => 'Sledovat';

  @override
  String get adminLogStopWatching => 'Stop watching';

  @override
  String get adminPluginInstallConfirmTitle => 'Confirm plugin installation';

  @override
  String get adminPluginInstallDisclaimer =>
      'Installing a third party plugin carries risks. It may contain unstable or malicious code, and it can change at any time. Only install plugins from authors you trust, and know what they can do, such as query outside services, slow down library scans or add background work.';

  @override
  String get adminGroupOverview => 'Přehled';

  @override
  String get adminGroupLibrary => 'Knihovna';

  @override
  String get adminGroupPlayback => 'Přehrávání';

  @override
  String get adminGroupPeople => 'Lidé';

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
  String get adminMetadataFieldCustomRating => 'Custom rating';

  @override
  String get adminMetadataFieldTagline => 'Slogan';

  @override
  String get adminMetadataFieldOverview => 'Přehled';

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
  String get adminMetadataDisplayOrderTv => 'televize';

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
  String get adminMetadataLockFieldName => 'Jméno';

  @override
  String get adminMetadataLockFieldOverview => 'Přehled';

  @override
  String get adminMetadataLockFieldGenres => 'Žánry';

  @override
  String get adminMetadataLockFieldOfficialRating => 'Parental rating';

  @override
  String get adminMetadataLockFieldCast => 'Lidé';

  @override
  String get adminMetadataLockFieldProductionLocations =>
      'Production locations';

  @override
  String get adminMetadataLockFieldBirthLocation => 'Birth location';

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
  String get adminPluginsRestartRequired => 'Restart required';

  @override
  String get adminPluginsNoSearchResults =>
      'Vašemu vyhledávání neodpovídají žádné pluginy';

  @override
  String get adminPluginsNoneInstalled => 'Nejsou nainstalovány žádné pluginy';

  @override
  String get adminPluginsNoneActive => 'No active plugins';

  @override
  String get adminPluginsNoneRequireRestart =>
      'No plugins require a server restart';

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
  String get syncPlayRepeatSubtitle => 'Replay one item or the whole queue';

  @override
  String get syncPlayRepeatOne => 'Jeden';

  @override
  String get syncPlayShuffleSubtitle => 'Play the queue in order or shuffled';

  @override
  String get syncPlayShuffleModeShuffled => 'Zamícháno';

  @override
  String get syncPlayShuffleModeSorted => 'Seřazeno';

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
      'Watch together with everyone who joins';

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
    return 'Available groups · $count';
  }

  @override
  String get syncPlayNoGroupsAvailable => 'Nejsou k dispozici žádné skupiny';

  @override
  String get syncPlayNoGroupsAvailableHint =>
      'Groups other people create on this server will show up here.';

  @override
  String get syncPlayJoinGroupQuestion => 'Připojit se ke skupině SyncPlay?';

  @override
  String get syncPlayJoinGroupWarning =>
      'Připojení ke skupině SyncPlay může nahradit vaši aktuální frontu přehrávání. Pokračovat?';

  @override
  String get syncPlayJoinReplacesQueueNote =>
      'Joining a group may replace your current playback queue.';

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
  String get pinIncorrect => 'Nesprávný PIN';

  @override
  String pinTryAgainIn(String wait) {
    return 'Too many attempts. Try again in $wait.';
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
  String get removeFromPlaylist => 'Remove from Playlist';

  @override
  String removeFromPlaylistConfirm(String item, String playlist) {
    return 'Remove $item from $playlist?';
  }

  @override
  String get removeFromPlaylistFailed => 'Failed to remove from playlist';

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
  String get playerTooltipPictureInPicture => 'Picture-in-picture';

  @override
  String get playerTooltipExitPictureInPicture => 'Exit picture-in-picture';

  @override
  String get playerPlayingInPictureInPicture => 'Playing in picture-in-picture';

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
  String get playerTooltipMinimize => 'Minimize player';

  @override
  String get miniPlayerOpenPlayer => 'Open player';

  @override
  String get contextMenuMarkWatched => 'Označit jako sledované';

  @override
  String get contextMenuMarkUnwatched => 'Označit jako nesledované';

  @override
  String get contextMenuAddToFavorites => 'Přidat k oblíbeným';

  @override
  String get contextMenuRemoveFromFavorites => 'Odebrat z oblíbených';

  @override
  String get contextMenuGoToSeason => 'Go to Season';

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
  String get contextMenuRemoveFromCollection => 'Remove from Collection';

  @override
  String removeFromCollectionConfirm(String item, String collection) {
    return 'Remove $item from $collection? The item stays in your library.';
  }

  @override
  String get removeFromCollectionFailed => 'Failed to remove from collection';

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
  String get settingsHomePage => 'Domovská stránka';

  @override
  String get settingsTwentyFourHourClock => '24hodinové hodiny';

  @override
  String get settingsTwentyFourHourClockSubtitle =>
      'Používejte 24hodinové formátování času všude tam, kde jsou zobrazeny hodiny';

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
      'Zobrazit tlačítko náhodného přehrávání na navigační liště';

  @override
  String get settingsShowGenresButtonInNavigation =>
      'Zobrazit tlačítko žánry v navigační liště';

  @override
  String get settingsShowFavoritesButtonInNavigation =>
      'Zobrazit tlačítko oblíbených v navigační liště';

  @override
  String get settingsShowLiveTvButtonInNavigation =>
      'Show the Live TV button in the navigation bar when the server has a Live TV library';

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
  String get emulatorCoreDownloading => 'Stahování';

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
    return '$segment Segments';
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
  String get settingsSkipButtonAutoHide => 'Auto Hide Skip Button';

  @override
  String get settingsSkipButtonAutoHideDescription =>
      'Automatically dismiss the skip intro and outro button after a few seconds.';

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
      'Bitstream AC3 do externího dekodéru';

  @override
  String get settingsCinemaMode => 'Režim Kino';

  @override
  String get settingsCinemaModeSubtitle =>
      'Přehrajte si upoutávky/prerolly před hlavním prvkem';

  @override
  String get settingsCinemaModeEpisodes => 'Cinema Mode for episodes';

  @override
  String get settingsCinemaModeEpisodesSubtitle =>
      'Also play prerolls before TV episodes';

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
      'Play Dolby Vision with HDR10+ as HDR10+';

  @override
  String get stripDolbyVisionHdr10PlusSubtitle =>
      'Drop the Dolby Vision layer from videos that also have HDR10+. Turn this on if those videos play with sound but a black screen.';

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
  String get libraryCardTitles => 'Titles Under Posters';

  @override
  String get libraryCardTitlesDescription =>
      'Show each item\'s title and details below its artwork in library grids.';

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
      'Couldn\'t download this theme. Check your connection and try again.';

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
      'Themes from your server and the ones you saved from the Theme Store. Only Theme Store themes can be deleted here.';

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
  String get themePreview => 'Preview';

  @override
  String get themePreviewKeep => 'Nechat';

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
  String get homeRowsStyleCarousel => 'Carousel';

  @override
  String get homeRowsSection => 'Domácí řádky';

  @override
  String get rowsType => 'Typ řádků';

  @override
  String get rowsTypeDescription =>
      'Classic zachovává typ obrázku na řádku a překryvné informace. Moderní používá řady na výšku na pozadí.';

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
  String get homeRowOptions => 'Možnosti';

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
      'Sort Favorites rows in ascending or descending order.';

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
      'Sort Collections rows in ascending or descending order.';

  @override
  String get collectionsRowShowEpisodes => 'Show Individual Episodes';

  @override
  String get collectionsRowShowEpisodesSubtitle =>
      'Expand TV shows to display each episode separately.';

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
      'Sort Genres rows in ascending or descending order.';

  @override
  String get genresRowItems => 'Žánry řádkové položky';

  @override
  String get genresRowItemsDescription =>
      'Zobrazit filmy, seriály nebo obojí v řádcích Žánry.';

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
  String get sinceYouWatchedSourceLocal => 'Moonfin doporučuje';

  @override
  String get sinceYouWatchedSourceServer => 'Server Recommends';

  @override
  String get sinceYouWatchedSourceOnline => 'Podobnost podle TMDb';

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
  String get selectAllStudios => 'Vyberte Vše';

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
  String get filtersHeader => 'Filtry';

  @override
  String get showHeader => 'Show';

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
      'Sort Playlist rows in ascending or descending order.';

  @override
  String get playlistsRowShowEpisodes => 'Show Individual Episodes';

  @override
  String get playlistsRowShowEpisodesSubtitle =>
      'Expand TV shows to display each episode separately.';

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
  String get externalRowSortName => 'Jméno';

  @override
  String get externalRowSortReleaseDate => 'Datum vydání';

  @override
  String get externalRowSortRating => 'Rating';

  @override
  String get externalRowSortPopularity => 'Popularity';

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
  String get locallyDecodedCodecs => 'Locally Decoded Codecs';

  @override
  String get transcodeTargetCodecs => 'Transcode Target Codecs';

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
  String get useExternalPlayer => 'Použijte externí přehrávač';

  @override
  String get useExternalPlayerSubtitle =>
      'Otevřete přehrávání videa ve vybrané externí aplikaci na Android TV.';

  @override
  String get externalPlayerLiveTvOnly => 'Live TV Only';

  @override
  String get externalPlayerLiveTvOnlySubtitle =>
      'Use the external player for Live TV and keep everything else in the built-in player.';

  @override
  String get automaticQueuing => 'Automatické řazení do fronty';

  @override
  String get preferSdhSubtitles => 'Preferujte titulky SDH';

  @override
  String get preferSdhSubtitlesSubtitle =>
      'Při automatickém výběru upřednostněte stopy titulků SDH/CC.';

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
  String get personWebsite => 'Official website';

  @override
  String get watchWithGroup => 'Sledujte se skupinou';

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
  String get watchPartyType => 'Typ';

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
  String get openInBrowser => 'Otevřít v prohlížeči';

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
    return '+$count další';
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
  String get achievementsDailyQuests => 'Denní';

  @override
  String get achievementsWeeklyQuests => 'Týdně';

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
  String get achievementsAppearance => 'Vzhled';

  @override
  String get achievementsAppearanceSubtitle =>
      'The avatar and title on your profile';

  @override
  String get achievementsAvatars => 'Avatars';

  @override
  String get achievementsTitles => 'Tituly';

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
  String get achievementsStatsWatched => 'Zhlédnuto';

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
  String get achievementsStatUsers => 'Uživatelé';

  @override
  String get achievementsStatBadgesUnlocked => 'Badges unlocked';

  @override
  String get achievementsStatScoreEarned => 'Score earned';

  @override
  String get achievementsStatCommonBadge => 'Most common badge';

  @override
  String get achievementsActivity => 'Aktivita';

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
  String get friendsDecline => 'Pokles';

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
  String get chatGroupName => 'Název skupiny';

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
  String get chatAdmin => 'Správce';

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
  String get chatLeave => 'Opustit skupinu';

  @override
  String get chatLeaveBody =>
      'Leave this group? Someone will have to add you back to rejoin.';

  @override
  String get chatCreate => 'Vytvořit skupinu';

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
  String get audiobookFullTimeline => 'Full Timeline';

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
    return 'Date Added: $date';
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
  String get sortAlphabetical => 'Abecedně';

  @override
  String get sortReleaseAscending => 'Pořadí vydání (vzestupně)';

  @override
  String get sortReleaseDescending => 'Pořadí vydání (sestupně)';

  @override
  String get sortCustomDragDrop => 'Vlastní (přetažením)';

  @override
  String sortCurrent(String option) {
    return 'Sort: $option';
  }

  @override
  String get playlistSortOptions => 'Možnosti řazení playlistu';

  @override
  String playlistSortPill(String sort) {
    return 'Sort: $sort';
  }

  @override
  String playlistFilterPill(String filter) {
    return 'Filter: $filter';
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
  String get playlistTypeAudiobook => 'Audiokniha';

  @override
  String get playlistTypeBook => 'Kniha';

  @override
  String get playlistTypePhoto => 'Photo';

  @override
  String get playlistTypeMixed => 'Mixed';

  @override
  String get videoPlaylistsSection => 'Video Playlists';

  @override
  String get musicVideoPlaylistsSection => 'Music Video Playlists';

  @override
  String get audioPlaylistsSection => 'Zvukové playlisty';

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
  String get filterTrailers => 'Upoutávky';

  @override
  String get filterExtras => 'Bonusy';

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
  String get seerrOriginalLanguage => 'Původní jazyk';

  @override
  String get seerrRuntime => 'Doba běhu';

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
  String get setupStyleClassic => 'Klasický';

  @override
  String get setupStyleModern => 'Moderní';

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
  String get setupStylePremiere => 'Premiéra';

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
  String get autoDownloadKeepAll => 'Vše';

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
  String get autoDownloadDeleteNever => 'Nikdy';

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
  String get downloadNotificationRunning => 'Stahování';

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
  String get animationSpeedMedium => 'Střední';

  @override
  String get animationSpeedFast => 'Fast';

  @override
  String get animationSpeedOff => 'Vypnuto';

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
  String get bottomNavbarTabsAutomatic => 'Automatický';

  @override
  String get bottomNavbarTabsPinned => 'Pinned';

  @override
  String get bottomNavbarTabsAvailable => 'K dispozici';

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
  String get integrations => 'Integrace';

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
  String get settingsAdvancedSection => 'Moderní';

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
  String get playlistSortReleaseDate => 'Datum vydání';

  @override
  String get playlistSortCriticRating => 'Critic Rating';

  @override
  String get playlistSortRuntime => 'Doba běhu';

  @override
  String get playlistSortLastPlayed => 'Naposledy hráno';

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
  String get librarySortGenre => 'Žánr';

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
  String get recordPromptNow => 'Teď';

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
  String get siloApproveSignInApprove => 'Schvalovat';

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
  String get calendarSettingsView => 'Pohled';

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
  String get calendarSettingsSpecials => 'Speciality';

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
  String get calendarSettingsColorByType => 'Typ';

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
  String get calendarSettingsActions => 'Akce';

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
  String get afterHoursPlay => 'Přehrát';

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
  String get afterHoursStart => 'Začátek';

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
  String get afterHoursCastStatic => 'Statické';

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
  String get topNavbarStyleClassic => 'Klasický';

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
  String get sidebarStyleClassic => 'Klasický';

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
  String get sharedKeep => 'Nechat';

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
  String get originalTitleModeOff => 'Vypnuto';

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
  String get readerThemeOriginal => 'Originál';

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
  String get readerFontBook => 'Kniha';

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
