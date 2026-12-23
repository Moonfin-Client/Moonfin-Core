// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Slovak (`sk`).
class AppLocalizationsSk extends AppLocalizations {
  AppLocalizationsSk([String locale = 'sk']) : super(locale);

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
  String get animeMarkerPending => 'Čaká na spracovanie';

  @override
  String get animeMarkerRecap => 'Recap';

  @override
  String get interfaceLanguage => 'Jazyk rozhrania';

  @override
  String get systemLanguageDefault => 'Predvolené systémom';

  @override
  String get signIn => 'Prihlásiť sa';

  @override
  String get signingIn => 'Signing in...';

  @override
  String get empty => 'Prázdne';

  @override
  String connectingToServer(String serverName) {
    return 'Pripájanie k serveru $serverName';
  }

  @override
  String get quickConnect => 'Quick Connect';

  @override
  String get password => 'heslo';

  @override
  String get username => 'Používateľské meno';

  @override
  String get email => 'E-mail';

  @override
  String get quickConnectInstruction =>
      'Zadajte tento kód na webovom paneli servera:';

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
  String get waitingForAuthorization => 'Čaká sa na autorizáciu...';

  @override
  String get back => 'Späť';

  @override
  String get serverUnavailable => 'Server je nedostupný';

  @override
  String get loginFailed => 'Prihlásenie zlyhalo';

  @override
  String get loginForbidden =>
      'This account can\'t sign in right now. It may be outside its allowed hours, locked or disabled. Try again later or ask an administrator.';

  @override
  String quickConnectUnavailable(String detail) {
    return 'QuickConnect nie je dostupný: $detail';
  }

  @override
  String quickConnectUnavailableWithStatus(String status, String detail) {
    return 'QuickConnect nie je dostupný ($status): $detail';
  }

  @override
  String get whosWatching => 'kto sa pozerá?';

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
  String get accountActive => 'Aktívne';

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
  String get avatarPickerPeople => 'Osoby';

  @override
  String get avatarPickerAnimals => 'Animals';

  @override
  String get avatarPickerUse => 'Use this avatar';

  @override
  String get avatarPickerUpdated => 'Profile picture updated';

  @override
  String get avatarPickerUploadPhoto => 'Upload a photo';

  @override
  String get avatarPickerNow => 'Teraz';

  @override
  String get avatarPickerNew => 'New';

  @override
  String get avatarPickerYourPicture => 'Your picture now';

  @override
  String get avatarPickerKeepCurrent => 'Keep your current picture';

  @override
  String get addUser => 'Pridať používateľa';

  @override
  String get selectServer => 'Vyberte Server';

  @override
  String appVersionFooter(String version) {
    return 'Moonfin verzia $version';
  }

  @override
  String get savedServers => 'Uložené servery';

  @override
  String get discoveredServers => 'Objavené servery';

  @override
  String get noneFound => 'Nenašli sa žiadne';

  @override
  String get unableToConnectToServer => 'Nedá sa pripojiť k serveru';

  @override
  String get addServer => 'Pridať server';

  @override
  String get embyConnect => 'Emby Pripojte sa';

  @override
  String get removeServer => 'Odstrániť server';

  @override
  String removeServerConfirmation(String serverName) {
    return 'Odstrániť „$serverName“ zo zoznamu serverov?';
  }

  @override
  String get cancel => 'Zrušiť';

  @override
  String get remove => 'Odstrániť';

  @override
  String get connectToServer => 'Pripojte sa k serveru';

  @override
  String get serverAddress => 'Adresa servera';

  @override
  String get serverAddressHint => 'https://vas-server.example.com';

  @override
  String get connect => 'Pripojte sa';

  @override
  String get secureStorageUnavailable =>
      'Zabezpečené úložisko nie je k dispozícii';

  @override
  String get secureStorageUnavailableMessage =>
      'Moonfin nemá prístup k vášmu systémovému zväzku kľúčov. Prihlasovanie môže pokračovať, ale bezpečné úložisko tokenov môže byť nedostupné, kým sa kľúčenka neodomkne.';

  @override
  String get ok => 'OK';

  @override
  String get settingsAppearanceTheme => 'Téma aplikácie';

  @override
  String get detailScreenStyle => 'Štýl obrazovky s detailmi';

  @override
  String get detailScreenStyleSubtitle =>
      'Klasický je pôvodné vycentrované rozloženie Moonfin. Moderný je responzívne filmové rozloženie.';

  @override
  String detailScreenStyleTreeDescription(String themeName) {
    return 'Used for music, books and playlists while $themeName\'s layout is on';
  }

  @override
  String get detailScreenStyleMoonfin => 'Klasický';

  @override
  String get detailScreenStyleModern => 'Moderný';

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
  String get spotlightCollectionsCard => 'zbierky';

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
      'Automaticky zobrazovať obsah karty pri prechádzaní kartami. Vypnite, ak chcete karty otvárať a zatvárať ručne.';

  @override
  String get showTechnicalDetails => 'Zobraziť technické podrobnosti?';

  @override
  String get showTechnicalDetailsSubtitle =>
      'Zobraziť kodek, rozlíšenie a informácie o streame v súhrne bannera';

  @override
  String get detailShowFullDate => 'Show Full Date';

  @override
  String get detailShowFullDateSubtitle =>
      'Show the full release or air date instead of only the year on details pages';

  @override
  String get recommendationSystem => 'Systém odporúčaní';

  @override
  String get recommendationSystemSubtitle =>
      'Použite algoritmus Moonfin odporúča pre lokálnu knižnicu alebo online metriky podobnosti TMDb. Poznámka: Online odporúčania vyžadujú integráciu Seerr.';

  @override
  String get recommendationSystemMoonfin => 'Moonfin odporúča';

  @override
  String get recommendationSystemJellyfin => 'Server Recommends';

  @override
  String get recommendationSystemTmdb => 'Podobnosť TMDb';

  @override
  String get recommendationSystemHybrid => 'Hybrid';

  @override
  String get recommendationsApplyParentalRatingCap =>
      'Použiť limit rodičovského hodnotenia?';

  @override
  String get recommendationsApplyParentalRatingCapSubtitle =>
      'Obmedziť návrhy funkcie Moonfin odporúča podľa rodičovského hodnotenia cieľového média';

  @override
  String get interfaceStyle => 'Štýl rozhrania';

  @override
  String get interfaceStyleSubtitle =>
      'Automatický sa prispôsobí vášmu zariadeniu. Vyberte Apple alebo Material, ak chcete vzhľad vynútiť.';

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
  String get interfaceLayoutAutomatic => 'Automatický';

  @override
  String get interfaceLayoutTv => 'TV';

  @override
  String get interfaceLayoutDesktop => 'Počítač';

  @override
  String get interfaceLayoutPhone => 'Phone';

  @override
  String get glassQuality => 'Kvalita skla';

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
      'Automatická vyberie najlepší efekt skla pre toto zariadenie. Plná vynúti skutočné rozostrenie, Znížená použije odľahčené sklo, ktoré šetrí výkon GPU.';

  @override
  String get glassQualityAuto => 'Automatická';

  @override
  String get glassQualityFull => 'Plná';

  @override
  String get glassQualityReduced => 'Znížená';

  @override
  String get performanceMode => 'Výkon';

  @override
  String get performanceModeSubtitle =>
      'Auto measures this device and holds back on the ones short on memory, which keeps fewer images in memory and leaves trailers as still images. Takes full effect on the next launch.';

  @override
  String get performanceModeAuto => 'Automatická';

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
  String get rendererModeAuto => 'Automatická';

  @override
  String get rendererModeSkia => 'Skia';

  @override
  String get trailerPreviewHeldBack =>
      'Off because Performance is set to Reduced for this device';

  @override
  String get settingsAppearanceThemeSubtitle =>
      'Prepínajte medzi Moonfin a Neon Pulse bez reštartovania aplikácie';

  @override
  String get customThemeTitle => 'Vlastná téma';

  @override
  String get customThemeSubtitle =>
      'Vlastné témy menia vizuálne prvky v celej aplikácii Moonfin. Vyberte si možnosť, ktorá vyhovuje vášmu štýlu.';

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
  String get keyboardStyleGlass => 'Sklo';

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
      'Aktuálny vzhľad Moonfin, ktorý ste si všetci obľúbili';

  @override
  String get themeNeonPulse => 'Neónový pulz';

  @override
  String get themeNeonPulseSubtitle =>
      'Synthwave štýl s purpurovou žiarou, azúrovým textom a silnejším chrómovým kontrastom';

  @override
  String get themeGlass => 'Sklo';

  @override
  String get themeGlassSubtitle =>
      'Štýl tekutého skla s plynúcim gradientovým pozadím, matnými povrchmi a modrým akcentom Apple';

  @override
  String get theme8BitHero => '8-bitový hrdina';

  @override
  String get theme8BitHeroSubtitle =>
      'Retro pixel-art štýl s výraznou paletou, hranatými okrajmi, ostrými tieňmi a pixelovým písmom';

  @override
  String get embyConnectSignInSubtitle =>
      'Prihláste sa pomocou svojho účtu Emby Connect';

  @override
  String get emailOrUsername => 'Email alebo Používateľské meno';

  @override
  String get selectAServer => 'Vyberte server';

  @override
  String get tryAgain => 'Skúste znova';

  @override
  String get noLinkedServers =>
      'S týmto účtom Emby Connect nie sú prepojené žiadne servery';

  @override
  String get invalidEmbyConnectCredentials => 'Neplatné poverenia Emby Connect';

  @override
  String get invalidEmbyConnectLogin =>
      'Neplatné používateľské meno alebo heslo Emby Connect';

  @override
  String get embyConnectExchangeNotSupported =>
      'Server nepodporuje výmenu Emby Connect';

  @override
  String get embyConnectNetworkError =>
      'Chyba siete pri kontaktovaní Emby Connect alebo vybraného servera';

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
  String get loadingLinkedServers => 'Načítavam prepojené servery...';

  @override
  String get connectingToServerEllipsis => 'Pripája sa k serveru...';

  @override
  String get noReachableAddress => 'Nebola poskytnutá žiadna dostupná adresa';

  @override
  String get invalidServerExchangeResponse =>
      'Neplatná odpoveď z koncového bodu servera Exchange';

  @override
  String unableToConnectTo(String target) {
    return 'Nepodarilo sa pripojiť k $target';
  }

  @override
  String get exitApp => 'Odísť z Moonfin?';

  @override
  String get exitAppConfirmation => 'Naozaj chcete skončiť?';

  @override
  String get exit => 'VÝCHOD';

  @override
  String get gameMenu => 'Ponuka';

  @override
  String get gamePaused => 'Pozastavené';

  @override
  String get gameSaveState => 'Uložiť stav';

  @override
  String get games => 'Hry';

  @override
  String get gameLoadState => 'Načítať stav';

  @override
  String get gameFastForward => 'Zrýchlene vpred';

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
  String get gameEmulatorSettings => 'Nastavenia emulátora';

  @override
  String get gameNoCoreOptions =>
      'Toto jadro nemá žiadne nastaviteľné možnosti.';

  @override
  String get gameHoldToOpenMenu => 'Podržaním otvoríte ponuku';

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
      'Hranie hier zatiaľ nie je na tomto zariadení podporované.';

  @override
  String get noHomeRowsLoaded => 'Nepodarilo sa načítať žiadne domáce riadky';

  @override
  String get noHomeRowsHint =>
      'Skúste obnoviť alebo zredukovať aktívne domáce sekcie.';

  @override
  String get retryHomeRows => 'Opakovať domáce riadky';

  @override
  String get guide => 'Sprievodca';

  @override
  String get recordings => 'Nahrávky';

  @override
  String get schedule => 'Rozvrh';

  @override
  String get series => 'Seriály';

  @override
  String get noItemsFound => 'Nenašli sa žiadne položky';

  @override
  String get home => 'Domov';

  @override
  String get browseAll => 'Prehľadávať všetko';

  @override
  String get genres => 'Žánre';

  @override
  String get collectionPlaceholder => 'Tu sa zobrazia zbierkové predmety';

  @override
  String get browseByLetter => 'Prehľadávať podľa písmen';

  @override
  String get alphabeticalBrowsePlaceholder =>
      'Tu sa zobrazí abecedné prehľadávanie';

  @override
  String get suggestions => 'Návrhy';

  @override
  String get suggestionsPlaceholder => 'Tu sa zobrazia navrhované položky';

  @override
  String get failedToLoadLibraries => 'Nepodarilo sa načítať knižnice';

  @override
  String get noLibrariesFound => 'Nenašli sa žiadne knižnice';

  @override
  String get library => 'Knižnica';

  @override
  String get displaySettings => 'Nastavenia displeja';

  @override
  String get allGenres => 'Všetky žánre';

  @override
  String get noGenresFound => 'Nenašli sa žiadne žánre';

  @override
  String failedToLoadFolderError(String error) {
    return 'Priečinok sa nepodarilo načítať: $error';
  }

  @override
  String get thisFolderIsEmpty => 'Tento priečinok je prázdny';

  @override
  String itemCountLabel(int count) {
    return '$count položiek';
  }

  @override
  String get failedToLoadFavorites => 'Obľúbené sa nepodarilo načítať';

  @override
  String get retry => 'Skúste to znova';

  @override
  String get noFavoritesYet => 'Zatiaľ žiadne obľúbené';

  @override
  String get favorites => 'Obľúbené';

  @override
  String totalCountItems(int count) {
    return '$count položiek';
  }

  @override
  String get continuing => 'Pokračovanie';

  @override
  String get ended => 'Ukončené';

  @override
  String get seriesStatusUnreleased => 'Unreleased';

  @override
  String get sortAndFilter => 'Triediť a filtrovať';

  @override
  String get type => 'Typ';

  @override
  String get sortBy => 'Zoradiť podľa';

  @override
  String get display => 'Displej';

  @override
  String get imageType => 'Typ obrázka';

  @override
  String get posterSize => 'Veľkosť plagátu';

  @override
  String get small => 'Malý';

  @override
  String get medium => 'Stredná';

  @override
  String get large => 'Veľký';

  @override
  String get extraLarge => 'Extra veľké';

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
    return '$name — Žánre';
  }

  @override
  String get views => 'Zobrazenia';

  @override
  String get albums => 'Albumy';

  @override
  String get albumArtists => 'Umelci albumov';

  @override
  String get artists => 'Interpreti';

  @override
  String get bookmarks => 'Záložky';

  @override
  String get noSavedBookmarks =>
      'Pre tento titul zatiaľ nie sú uložené žiadne záložky.';

  @override
  String get openBook => 'Otvorená kniha';

  @override
  String get chapter => 'kapitola';

  @override
  String get page => 'Stránka';

  @override
  String get bookmark => 'Záložka';

  @override
  String get justNow => 'Práve teraz';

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
  String get discoverySubjects => 'Predmety objavovania';

  @override
  String get apply => 'Použiť';

  @override
  String get openLink => 'Otvorte odkaz';

  @override
  String get scanWithYourPhone => 'Skenujte pomocou telefónu';

  @override
  String get audiobookGenres => 'Žánre audiokníh';

  @override
  String get scrollLeft => 'Prejdite doľava';

  @override
  String get scrollRight => 'Prejdite doprava';

  @override
  String get scrollToTop => 'Scroll to top';

  @override
  String get couldNotLoadGenre =>
      'Tento žáner sa momentálne nepodarilo načítať.';

  @override
  String get continueReading => 'Pokračovať v čítaní';

  @override
  String get savedHighlights => 'Uložené zvýraznenia';

  @override
  String get continueListening => 'Pokračovať v počúvaní';

  @override
  String get listen => 'Počúvaj';

  @override
  String get resume => 'Pokračovať';

  @override
  String get failedToLoadLibrary => 'Nepodarilo sa načítať knižnicu';

  @override
  String get popularNow => 'Populárne teraz';

  @override
  String get savedForLater => 'Uložené na neskôr';

  @override
  String get topListens => 'Najpočúvanejšie';

  @override
  String get unreadDiscoveries => 'Neprečítané objavy';

  @override
  String get pickUpAgain => 'Vyzdvihnúť znova';

  @override
  String get bookHighlightsDescription =>
      'Vaše knihy s najlepšími, obľúbenými alebo pokrokmi v čítaní.';

  @override
  String get handPickedFromLibrary => 'Ručne vybrané z vašej knižnice.';

  @override
  String get handPickedFromListeningQueue =>
      'Ručne vybrané z frontu na počúvanie.';

  @override
  String get booksWithHighlights =>
      'Knihy s najdôležitejšími bodmi, obľúbenými položkami alebo pokrokom v čítaní.';

  @override
  String get jumpBackNarration =>
      'Skočte späť do rozprávania bez toho, aby ste hľadali svoje miesto.';

  @override
  String get unreadBooksReady =>
      'Neprečítané knihy pripravené na ďalšiu pokojnú hodinu.';

  @override
  String get quickAccessFavorites =>
      'Rýchly prístup ku knihám, ku ktorým sa stále vraciate.';

  @override
  String get searchAudiobooks => 'Vyhľadajte audioknihy';

  @override
  String get searchYourLibrary => 'Vyhľadajte svoju knižnicu';

  @override
  String get pickUpStory => 'Pokračujte v príbehu tam, kde ste skončili';

  @override
  String get savedPlacesChapters =>
      'Vaše uložené miesta a nedokončené kapitoly';

  @override
  String authorsCount(int count) {
    return '$count autorov';
  }

  @override
  String genresCount(int count) {
    return '$count žánrov';
  }

  @override
  String percentCompleted(int percent) {
    return '$percent % dokončené';
  }

  @override
  String get readyWhenYouAre => 'Pripravený, keď budeš';

  @override
  String get details => 'Podrobnosti';

  @override
  String get listeningRoom => 'Miestnosť na počúvanie';

  @override
  String get bookmarksAndProgress => 'Záložky a pokrok';

  @override
  String titlesArrangedForBrowsing(int count) {
    return '$count titulov usporiadaných na prehliadanie so zameraním na čítanie.';
  }

  @override
  String get titles => 'Tituly';

  @override
  String get allTitles => 'Všetky tituly';

  @override
  String get authors => 'Autori';

  @override
  String get browseByAuthor => 'Prehľadávať podľa autora';

  @override
  String get browseByGenre => 'Prehľadávať podľa žánru';

  @override
  String get discover => 'Objavte';

  @override
  String get noBookmarkedItems => 'Zatiaľ žiadne záložky';

  @override
  String get nothingMatchesSection =>
      'Tejto sekcii zatiaľ nič nezodpovedá. Skúste inú kartu alebo sa vráťte po dokončení synchronizácie knižnice.';

  @override
  String get audiobooks => 'Audioknihy';

  @override
  String noLabelFound(String label) {
    return 'Nenašli sa žiadne $label';
  }

  @override
  String get folder => 'Priečinok';

  @override
  String get filters => 'Filtre';

  @override
  String get readingStatus => 'Stav čítania';

  @override
  String get playedStatus => 'Stav hrania';

  @override
  String get readStatus => 'Prečítajte si';

  @override
  String get watched => 'Pozreté';

  @override
  String get unread => 'Neprečítané';

  @override
  String get unwatched => 'Nepozreté';

  @override
  String get seriesStatus => 'Stav série';

  @override
  String get allLibraries => 'Všetky knižnice';

  @override
  String get books => 'knihy';

  @override
  String get latestBooks => 'Najnovšie knihy';

  @override
  String get latestAudiobooks => 'Najnovšie audioknihy';

  @override
  String get latestComics => 'Latest Comics';

  @override
  String get comics => 'Comics';

  @override
  String bookSeriesItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kníh',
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
  String get bookFormatComic => 'Comic';

  @override
  String get noBooksFound => 'Pre tohto autora sa nenašli žiadne knihy.';

  @override
  String get noBooksFoundDescription =>
      'This library does not contain any books, audiobooks, or comics yet.';

  @override
  String bookPercentRead(int percent) {
    return '$percent % prečítané';
  }

  @override
  String bookTimeLeft(String time) {
    return 'zostáva $time';
  }

  @override
  String get bookHeroRead => 'Čítať';

  @override
  String get bookHeroListen => 'Počúvať';

  @override
  String get author => 'Autor';

  @override
  String get unknownAuthor => 'Neznámy autor';

  @override
  String get uncategorized => 'Nezaradené do kategórie';

  @override
  String get overview => 'Prehľad';

  @override
  String get noLibrivoxDescription =>
      'LibriVox zatiaľ pre tento titul neposkytol žiadny popis.';

  @override
  String get readers => 'Čitatelia';

  @override
  String get openLinks => 'Otvorte Odkazy';

  @override
  String get librivoxPage => 'Stránka LibriVox';

  @override
  String get internetArchive => 'Internetový archív';

  @override
  String get rssFeed => 'RSS kanál';

  @override
  String get downloadZip => 'Stiahnite si Zip';

  @override
  String sectionCountLabel(int count) {
    return '$count častí';
  }

  @override
  String firstPublished(int year) {
    return 'Prvé vydanie $year';
  }

  @override
  String get noOpenLibraryOverview =>
      'Pre tento titul zatiaľ nie je k dispozícii žiadny prehľad od Open Library.';

  @override
  String get subjects => 'Predmety';

  @override
  String get all => 'Všetky';

  @override
  String booksCount(int count) {
    return '$count kníh';
  }

  @override
  String get couldNotLoadSubject =>
      'Túto tému sa momentálne nepodarilo načítať.';

  @override
  String get audiobookDetails => 'Podrobnosti o audioknihe';

  @override
  String authorsCountTitle(int count) {
    return '$count autorov';
  }

  @override
  String audiobookCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count audiokníh',
      many: '$count audioknihy',
      few: '$count audioknihy',
      one: '1 audiokniha',
    );
    return '$_temp0';
  }

  @override
  String get trackList => 'Zoznam skladieb';

  @override
  String get itemListPlaceholder => 'Tu sa zobrazí zoznam položiek';

  @override
  String get failedToLoad => 'Načítanie zlyhalo';

  @override
  String get delete => 'Vymazať';

  @override
  String get save => 'Uložiť';

  @override
  String get moreLikeThis => 'Viac podobných';

  @override
  String get castAndCrew => 'Obsadenie a štáb';

  @override
  String get collection => 'Zbierka';

  @override
  String get episodes => 'Epizódy';

  @override
  String get nextUp => 'Ďalej nahor';

  @override
  String get seasons => 'Série';

  @override
  String get chapters => 'kapitoly';

  @override
  String get features => 'Vlastnosti';

  @override
  String get movies => 'Filmy';

  @override
  String get musicVideos => 'Hudobné videá';

  @override
  String get other => 'Iné';

  @override
  String get discography => 'Diskografia';

  @override
  String get similarArtists => 'Podobní umelci';

  @override
  String get tableOfContents => 'Obsah';

  @override
  String get tracklist => 'Zoznam skladieb';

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
      'Pre tento titul zatiaľ nie je k dispozícii žiadny prehľad.';

  @override
  String get noBiographyAvailable =>
      'Pre tohto autora nie je k dispozícii žiadna biografia.';

  @override
  String get unableToLoadAuthorDetails =>
      'Momentálne nie je možné načítať podrobnosti o autorovi.';

  @override
  String published(int year) {
    return 'Vydané $year';
  }

  @override
  String get publicationDateUnknown => 'Dátum vydania neznámy';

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
    return 'Skončí o $time';
  }

  @override
  String get items => 'Položky';

  @override
  String get extras => 'Bonusy';

  @override
  String get additionalParts => 'Additional Parts';

  @override
  String get behindTheScenes => 'Zo zákulisia';

  @override
  String get deletedScenes => 'Vystrihnuté scény';

  @override
  String get featurettes => 'Krátke dokumenty';

  @override
  String get interviews => 'Rozhovory';

  @override
  String get scenes => 'Scény';

  @override
  String get shorts => 'Krátke filmy';

  @override
  String get trailers => 'Ukážky';

  @override
  String timeRemaining(String time) {
    return 'zostáva $time';
  }

  @override
  String endsIn(String time) {
    return 'Skončí za $time';
  }

  @override
  String get view => 'Zobraziť';

  @override
  String get resumeReading => 'Pokračovať v čítaní';

  @override
  String get read => 'Prečítajte si';

  @override
  String resumeFrom(String position) {
    return 'Pokračovať od $position';
  }

  @override
  String get play => 'Prehrať';

  @override
  String get startOver => 'Začať odznova';

  @override
  String get restart => 'Reštartujte';

  @override
  String get readOffline => 'Čítať offline';

  @override
  String get playOffline => 'Hrať offline';

  @override
  String get audio => 'Zvuk';

  @override
  String get subtitles => 'titulky';

  @override
  String get version => 'Verzia';

  @override
  String get cast => 'Preniesť';

  @override
  String get castMembers => 'Preniesť';

  @override
  String get trailer => 'Ukážka';

  @override
  String get finished => 'Dokončené';

  @override
  String get favorited => 'Obľúbené';

  @override
  String get favorite => 'Obľúbené';

  @override
  String get playlist => 'Zoznam skladieb';

  @override
  String get downloaded => 'Stiahnuté';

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
  String get downloadAll => 'Stiahnuť všetko';

  @override
  String get download => 'Stiahnuť';

  @override
  String get deleteDownloaded => 'Odstrániť stiahnuté';

  @override
  String get goToSeries => 'Prejdite na Séria';

  @override
  String get goToAlbum => 'Prejdite do albumu';

  @override
  String get goToArtist => 'Prejdite na položku Umelec';

  @override
  String get goToAlbumOrArtist => 'Go to Album or Artist';

  @override
  String get editMetadata => 'Upraviť metadáta';

  @override
  String get less => 'Menej';

  @override
  String get more => 'Viac';

  @override
  String get deleteItem => 'Odstrániť položku';

  @override
  String get deletePlaylist => 'Odstrániť zoznam skladieb';

  @override
  String get deletePlaylistMessage =>
      'Odstrániť tento zoznam skladieb zo servera?';

  @override
  String get deleteItemMessage => 'Odstrániť túto položku zo servera?';

  @override
  String get failedToDeletePlaylist =>
      'Zoznam skladieb sa nepodarilo odstrániť';

  @override
  String get failedToDeleteItem => 'Položku sa nepodarilo odstrániť';

  @override
  String failedToDeleteItemWithError(String error) {
    return 'Deletion operation failed with the following error: $error';
  }

  @override
  String get renamePlaylist => 'Premenovať zoznam skladieb';

  @override
  String get playlistName => 'Názov zoznamu skladieb';

  @override
  String get deleteDownloadedAlbum => 'Odstrániť stiahnutý album';

  @override
  String deleteDownloadedTracksMessage(String title) {
    return 'Odstrániť stiahnuté skladby pre „$title“?';
  }

  @override
  String get downloadedTracksDeleted => 'Stiahnuté skladby boli odstránené';

  @override
  String get downloadedTracksDeleteFailed =>
      'Niektoré stiahnuté skladby nebolo možné odstrániť';

  @override
  String get noTracksLoaded => 'Nie sú načítané žiadne stopy';

  @override
  String noItemsLoaded(String itemLabel) {
    return 'Nenačítali sa žiadne $itemLabel';
  }

  @override
  String downloadingTitle(String title, int count) {
    return 'Sťahuje sa $title ($count položiek)...';
  }

  @override
  String deleteConfirmMessage(String name) {
    return 'Naozaj chcete odstrániť „$name“ zo servera? Túto akciu nie je možné vrátiť späť.';
  }

  @override
  String get itemDeleted => 'Položka bola odstránená';

  @override
  String get noPlayableTrailerFound => 'Nenašla sa žiadna hrateľná upútavka.';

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
  String get none => 'Žiadne';

  @override
  String get downloadSubtitlesLabel => 'Stiahnite si titulky...';

  @override
  String get searchOpenSubtitlesPlugin =>
      'Hľadajte pomocou doplnku OpenSubtitles';

  @override
  String get downloadSubtitles => 'Stiahnite si titulky';

  @override
  String get searchingSubtitles => 'Searching for subtitles…';

  @override
  String get fetchingSubtitles => 'Fetching subtitles';

  @override
  String get downloadingSubtitle => 'Downloading subtitle…';

  @override
  String get selectedSubtitleInvalid => 'Vybraté titulky sú neplatné.';

  @override
  String subtitleDownloadedSelected(String name) {
    return 'Titulky stiahnuté a vybraté: $name';
  }

  @override
  String get subtitleDownloadedPending =>
      'Titulky stiahnuté. Kým Jellyfin obnoví položku, môže chvíľu trvať, kým sa objaví.';

  @override
  String noRemoteSubtitlesFound(String language) {
    return 'Nenašli sa žiadne vzdialené titulky pre jazyk $language.';
  }

  @override
  String get selectVersion => 'Vyberte Verzia';

  @override
  String versionNumber(int number) {
    return 'Verzia $number';
  }

  @override
  String get downloadAllQuality => 'Stiahnuť všetko – kvalita';

  @override
  String get downloadQuality => 'Kvalita sťahovania';

  @override
  String get downloadQualityHigh => 'High';

  @override
  String get downloadQualityMedium => 'Stredná';

  @override
  String get downloadQualityLow => 'Low';

  @override
  String get downloadQualityMobile => 'Mobil';

  @override
  String get originalFileNoReencoding => 'Pôvodný súbor, žiadne prekódovanie';

  @override
  String get originalFilesNoReencoding => 'Pôvodné súbory, žiadne prekódovanie';

  @override
  String get noEpisodesLoaded => 'Neboli načítané žiadne epizódy';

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
    return 'Sťahuje sa $name ($quality)...';
  }

  @override
  String get deleteDownloadedFiles => 'Odstrániť stiahnuté súbory';

  @override
  String deleteLocalFilesMessage(String typeLabel) {
    return 'Odstrániť lokálne súbory pre $typeLabel?\n\nUvoľní sa tým miesto v úložisku. Neskôr ich môžete stiahnuť znova.';
  }

  @override
  String get downloadedFilesDeleted => 'Stiahnuté súbory boli odstránené';

  @override
  String get failedToDeleteFiles => 'Súbory sa nepodarilo odstrániť';

  @override
  String get deleteFiles => 'Odstrániť súbory';

  @override
  String get director => 'RIADITEĽ';

  @override
  String get starring => 'STARRING';

  @override
  String get directors => 'REŽISÉRI';

  @override
  String get writer => 'SCENÁRISTA';

  @override
  String get writers => 'SCENÁRISTI';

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
  String get studio => 'ŠTÚDIO';

  @override
  String studioMoreCount(int count) {
    return '+$count ďalších';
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
    return 'Epizóda $number';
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
      other: '$count skladieb',
      many: '$count skladby',
      few: '$count skladby',
      one: '1 skladba',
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
    return 'Narodenie $date';
  }

  @override
  String died(String date) {
    return 'Úmrtie $date';
  }

  @override
  String age(int age) {
    return 'Vek $age';
  }

  @override
  String get showLess => 'Zobraziť menej';

  @override
  String get readMore => 'Prečítajte si viac';

  @override
  String get shuffle => 'Náhodne';

  @override
  String get shuffleAll => 'Shuffle All';

  @override
  String get shuffleAllMusic => 'Prehrať všetku hudbu náhodne';

  @override
  String get carSignInPrompt => 'Prihláste sa do Moonfin v telefóne';

  @override
  String get carServerUnreachable => 'Server je nedostupný';

  @override
  String get carListenNow => 'Listen Now';

  @override
  String get carRecentlyPlayed => 'Recently Played';

  @override
  String get carInstantMix => 'Instant Mix';

  @override
  String downloadsCount(int count) {
    return '$count stiahnutí';
  }

  @override
  String get perfectMatch => 'Perfektná zhoda';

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
    return 'Akcia vzdialených titulkov ($action) vyžaduje pre tohto používateľa oprávnenie Jellyfin na správu titulkov.';
  }

  @override
  String remoteSubtitleNotFoundError(String action) {
    return 'Táto položka sa na serveri nenašla pre akciu vzdialených titulkov ($action).';
  }

  @override
  String remoteSubtitleDetailError(String action, String detail) {
    return 'Akcia vzdialených titulkov ($action) zlyhala: $detail';
  }

  @override
  String remoteSubtitleHttpError(String action, int status) {
    return 'Akcia vzdialených titulkov ($action) zlyhala (HTTP $status).';
  }

  @override
  String remoteSubtitleGenericError(String action) {
    return 'Nepodarilo sa vykonať akciu $action pre vzdialené titulky.';
  }

  @override
  String deleteSeriesFiles(String name) {
    return 'všetky stiahnuté epizódy pre „$name“';
  }

  @override
  String get deleteSeasonFiles => 'všetky stiahnuté epizódy v tejto sezóne';

  @override
  String get stillWatching => 'Stále pozeráte?';

  @override
  String get unableToLoadTrailerStream =>
      'Nie je možné načítať stream upútavky.';

  @override
  String get trailerTimedOut =>
      'Časový limit upútavky vypršal počas načítavania.';

  @override
  String get playbackFailedForTrailer => 'Prehrávanie tejto upútavky zlyhalo.';

  @override
  String photoCountOf(int current, int total) {
    return '$current / $total';
  }

  @override
  String get castingUnavailableOffline =>
      'Prenášanie nie je počas prehrávania offline k dispozícii.';

  @override
  String castActionFailed(String label, String error) {
    return 'Akcia $label zlyhala: $error';
  }

  @override
  String failedToSetCastVolume(String error) {
    return 'Nepodarilo sa nastaviť hlasitosť odosielania: $error';
  }

  @override
  String castControlsTitle(String label) {
    return 'Ovládanie $label';
  }

  @override
  String get deviceVolume => 'Hlasitosť zariadenia';

  @override
  String get unavailable => 'nedostupné';

  @override
  String get pause => 'Pozastaviť';

  @override
  String get syncPosition => 'Synchronizovať pozíciu';

  @override
  String stopCast(String label) {
    return 'Zastaviť $label';
  }

  @override
  String get playerQueue => 'Playback queue';

  @override
  String get playerPreviousQueueItem => 'Previous queue item';

  @override
  String get playerNextQueueItem => 'Next queue item';

  @override
  String get queueIsEmpty => 'Poradie je prázdne';

  @override
  String trackNumber(int number) {
    return 'Skladba $number';
  }

  @override
  String get remotePlayback => 'Prehrávanie na diaľku';

  @override
  String get castingToGoogleCast => 'Prenáša sa do služby Google Cast';

  @override
  String get castingViaAirPlay => 'Prenášanie cez AirPlay';

  @override
  String get castingViaDlna => 'Casting cez DLNA';

  @override
  String secondsCount(int seconds) {
    return '$seconds sekúnd';
  }

  @override
  String get longPressToUnlock => 'Dlhým stlačením odomknete';

  @override
  String get off => 'Vypnuté';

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
  String get audioDelay => 'Oneskorenie zvuku';

  @override
  String delayMinusMs(int value) {
    return '-$value ms';
  }

  @override
  String delayPlusMs(int value) {
    return '+$value ms';
  }

  @override
  String get subtitleDelay => 'Oneskorenie titulkov';

  @override
  String get reset => 'Resetovať';

  @override
  String get unknown => 'Neznámy';

  @override
  String get unknownSize => 'Unknown Size';

  @override
  String get unknownCodec => 'Unknown Codec';

  @override
  String get playbackInformation => 'Informácie o prehrávaní';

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
  String get keyNameDelete => 'Vymazať';

  @override
  String get keyNamePageUp => 'Page Up';

  @override
  String get keyNamePageDown => 'Page Down';

  @override
  String get keyNameHome => 'Domov';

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
  String get playback => 'Prehrávanie';

  @override
  String get playMethod => 'Spôsob prehrávania';

  @override
  String get directPlay => 'Priame prehrávanie';

  @override
  String get directStream => 'Priamy stream';

  @override
  String get transcoding => 'Prekódovanie';

  @override
  String get transcodeReasons => 'Dôvody transkódovania';

  @override
  String get player => 'Prehrávač';

  @override
  String get container => 'Kontajner';

  @override
  String get bitrate => 'Bitová rýchlosť';

  @override
  String get video => 'Video';

  @override
  String get resolution => 'Rozlíšenie';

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
  String get format => 'Formátovať';

  @override
  String get external => 'Vonkajšie';

  @override
  String get embedded => 'Vložené';

  @override
  String castSessionError(String protocol) {
    return 'Chyba relácie $protocol';
  }

  @override
  String failedToLoadBookDetails(String error) {
    return 'Nepodarilo sa načítať podrobnosti o knihe: $error';
  }

  @override
  String get epubUnavailableOnPlatform =>
      'Vykresľovanie EPUB v aplikácii zatiaľ nie je na tejto platforme dostupné.';

  @override
  String get bookReadingUnavailableTitle => 'Books can\'t be read on Apple TV';

  @override
  String get bookReadingUnavailableMessage =>
      'Open it in Moonfin on a phone, tablet or computer to read it. Audiobooks still play here.';

  @override
  String formatCannotRenderInApp(String extension) {
    return 'Tento formát (.$extension) sa zatiaľ nedá zobraziť v aplikácii.';
  }

  @override
  String get embeddedRenderingUnavailable =>
      'Na tejto platforme nie je k dispozícii vykresľovanie vstavaných dokumentov.';

  @override
  String get couldNotOpenExternalViewer =>
      'Nepodarilo sa otvoriť externý prehliadač.';

  @override
  String failedToOpenInAppReader(String error) {
    return 'Nepodarilo sa otvoriť čítačku v aplikácii: $error';
  }

  @override
  String bookmarkAlreadySaved(String label) {
    return 'Záložka je už uložená na $label.';
  }

  @override
  String bookmarkAdded(String label) {
    return 'Záložka pridaná: $label';
  }

  @override
  String get noBookmarksYet =>
      'Zatiaľ žiadne záložky.\nKlepnutím na ikonu záložky počas čítania uložíte svoju pozíciu.';

  @override
  String get noTableOfContentsAvailable => 'Nie je k dispozícii žiadny obsah';

  @override
  String pageLabel(int number) {
    return 'Strana $number';
  }

  @override
  String get position => 'pozícia';

  @override
  String get bookReader => 'Čítačka kníh';

  @override
  String formatExtension(String extension) {
    return 'Formát: .$extension';
  }

  @override
  String percentRead(String percent) {
    return '$percent % prečítané';
  }

  @override
  String get updating => 'Aktualizuje sa...';

  @override
  String get markUnread => 'Označiť ako neprečítané';

  @override
  String get markAsRead => 'Označiť ako prečítané';

  @override
  String get reloadReader => 'Znova načítať čítačku';

  @override
  String get noPagesFound => 'Nenašli sa žiadne stránky.';

  @override
  String get failedToDecodePageImage =>
      'Nepodarilo sa dekódovať obrázok stránky.';

  @override
  String resetZoom(String zoom) {
    return 'Obnoviť priblíženie (${zoom}x)';
  }

  @override
  String get singlePage => 'Jedna strana';

  @override
  String get twoPageSpread => 'Rozšírenie na dve strany';

  @override
  String get addBookmark => 'Pridať záložku';

  @override
  String get bookmarksEllipsis => 'Záložky...';

  @override
  String get markedAsRead => 'Označené ako prečítané';

  @override
  String get markedAsUnread => 'Označené ako neprečítané';

  @override
  String failedToUpdateReadState(String error) {
    return 'Nepodarilo sa aktualizovať stav prečítania: $error';
  }

  @override
  String get themeSystem => 'Téma: Systém';

  @override
  String get themeLight => 'Téma: Svetlo';

  @override
  String get themeDark => 'Téma: Tmavá';

  @override
  String get themeSepia => 'Téma: Sépia';

  @override
  String get invertColorsFixedLayout => 'Invertovať farby (pevné rozloženie)';

  @override
  String get invertColorsPdf => 'Invertovať farby (PDF)';

  @override
  String get preparingInAppReader => 'Pripravuje sa čítačka v aplikácii...';

  @override
  String get pdfDataNotAvailable => 'Údaje PDF nie sú k dispozícii.';

  @override
  String get readerFallbackModeActive => 'Záložný režim čítačky je aktívny';

  @override
  String platformCannotHostDocumentEngine(String extension) {
    return 'Táto platforma nedokáže spustiť vstavaný dokumentový engine pre súbory $extension.';
  }

  @override
  String get reloadReaderPlatformHint =>
      'Po prepnutí na podporovanú cieľovú platformu použite Reload Reader (Android, iOS, macOS).';

  @override
  String get openExternally => 'Otvoriť externe';

  @override
  String get noEpubChaptersFound => 'Nenašli sa žiadne kapitoly EPUB.';

  @override
  String get readerNotReady => 'Čitateľ nie je pripravený.';

  @override
  String get seriesRecordings => 'Nahrávky série';

  @override
  String get now => 'Teraz';

  @override
  String get sports => 'Šport';

  @override
  String get news => 'Správy';

  @override
  String get kids => 'deti';

  @override
  String get premiere => 'Premiéra';

  @override
  String get guideRepeatBadge => 'Opakujte';

  @override
  String get guideTimeline => 'Časová os sprievodcu';

  @override
  String failedToLoadGuide(String error) {
    return 'Nepodarilo sa načítať TV program: $error';
  }

  @override
  String get noChannelsFound => 'Nenašli sa žiadne kanály';

  @override
  String get noProgramData => 'No program data';

  @override
  String get liveBadge => 'NAŽIVO';

  @override
  String get liveTvJumpToLive => 'Jump to Live';

  @override
  String guideNextProgram(String time, String title) {
    return 'Ďalej: $time  $title';
  }

  @override
  String guideMinutesLeft(int minutes) {
    return 'zostáva $minutes min';
  }

  @override
  String guideHoursLeft(int hours) {
    return 'zostáva $hours h';
  }

  @override
  String guideHoursMinutesLeft(int hours, int minutes) {
    return 'zostáva $hours h $minutes min';
  }

  @override
  String get movie => 'Film';

  @override
  String get removedFromFavoriteChannels => 'Odstránené z obľúbených kanálov';

  @override
  String get addedToFavoriteChannels => 'Pridané medzi obľúbené kanály';

  @override
  String get failedToUpdateFavoriteChannel =>
      'Aktualizácia obľúbeného kanála zlyhala';

  @override
  String get unfavoriteChannel => 'Neobľúbený kanál';

  @override
  String get favoriteChannel => 'Obľúbený kanál';

  @override
  String get record => 'Nahrať';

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
  String get seriesRecordingAllEpisodes => 'Všetky epizódy';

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
  String get cancelRecordingAction => 'Zrušiť nahrávanie';

  @override
  String get programSetToRecord => 'Nahrávanie programu je naplánované';

  @override
  String get recordingCancelled => 'Nahrávanie zrušené';

  @override
  String get unableToCreateRecording => 'Nepodarilo sa vytvoriť nahrávku';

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
  String get watch => 'Sledovať';

  @override
  String get watchChannelLive => 'Watch channel live';

  @override
  String get liveTvWatchFromStart => 'Watch from the start';

  @override
  String get liveTvRecordingFromStartPrompt =>
      'This program is being recorded, so you can watch it from the beginning.';

  @override
  String get close => 'Zavrieť';

  @override
  String failedToPlayChannel(String name) {
    return 'Nepodarilo sa prehrať $name';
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
  String get failedToLoadRecordings => 'Nepodarilo sa načítať nahrávky';

  @override
  String get scheduledInNext24Hours => 'Naplánované na nasledujúcich 24 hodín';

  @override
  String get recentRecordings => 'Nedávne nahrávky';

  @override
  String get tvSeries => 'TV seriál';

  @override
  String get failedToLoadSchedule => 'Plán sa nepodarilo načítať';

  @override
  String get noScheduledRecordings => 'Žiadne plánované nahrávky';

  @override
  String get cancelRecording => 'Zrušiť nahrávanie?';

  @override
  String cancelScheduledRecordingOf(String name) {
    return 'Zrušiť naplánované nahrávanie „$name“?';
  }

  @override
  String get no => 'Nie';

  @override
  String get yesCancel => 'Áno, zrušiť';

  @override
  String get failedToCancelRecording => 'Nepodarilo sa zrušiť nahrávanie';

  @override
  String get failedToLoadSeriesRecordings =>
      'Nepodarilo sa načítať nahrávky série';

  @override
  String get noSeriesRecordings => 'Žiadne nahrávky série';

  @override
  String get cancelSeriesRecording => 'Zrušiť nahrávanie série';

  @override
  String get cancelSeriesRecordingQuestion => 'Zrušiť nahrávanie seriálu?';

  @override
  String stopRecordingName(String name) {
    return 'Zastaviť nahrávanie „$name“?';
  }

  @override
  String get failedToCancelSeriesRecording =>
      'Nepodarilo sa zrušiť nahrávanie série';

  @override
  String get searchThisLibrary => 'Hľadať v tejto knižnici...';

  @override
  String get searchEllipsis => 'Hľadať...';

  @override
  String noResultsForQuery(String query) {
    return 'Žiadne výsledky pre „$query“';
  }

  @override
  String searchFailedError(String error) {
    return 'Vyhľadávanie zlyhalo: $error';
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
  String get localAccount => 'Miestne';

  @override
  String get savedMedia => 'Uložené médiá';

  @override
  String get tvShows => 'Televízne relácie';

  @override
  String get music => 'Hudba';

  @override
  String get musicAlbums => 'Hudobné albumy';

  @override
  String get noMediaInFilter => 'V tomto filtri nie sú žiadne médiá';

  @override
  String get noDownloadedMediaYet => 'Zatiaľ žiadne stiahnuté médiá';

  @override
  String get browseLibrary => 'Prehľadávať knižnicu';

  @override
  String get deleteDownload => 'Odstrániť stiahnutie';

  @override
  String removeItemAndFiles(String name) {
    return 'Odstrániť „$name“ a súvisiace súbory?';
  }

  @override
  String tracksCount(int count) {
    return '$count skladieb';
  }

  @override
  String get album => 'album';

  @override
  String get playAlbum => 'Prehrať album';

  @override
  String failedToLoadAlbum(String error) {
    return 'Nepodarilo sa načítať album: $error';
  }

  @override
  String noDownloadedTracksForAlbum(String name) {
    return 'Pre album $name sa nenašli žiadne stiahnuté skladby.';
  }

  @override
  String get season => 'Séria';

  @override
  String get errorLoadingEpisodes => 'Chyba pri načítavaní epizód';

  @override
  String get noDownloadedEpisodes => 'Žiadne stiahnuté epizódy';

  @override
  String get deleteEpisode => 'Odstrániť epizódu';

  @override
  String removeName(String name) {
    return 'Odstrániť „$name“?';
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
    return 'Epizóda $number';
  }

  @override
  String episodeRangeLabel(int first, int last) {
    return 'Episode $first-$last';
  }

  @override
  String get seriesNotFound => 'Séria sa nenašla';

  @override
  String get errorLoadingSeries => 'Chyba pri načítavaní série';

  @override
  String get downloadedEpisodes => 'Stiahnuté epizódy';

  @override
  String seasonNumber(int number) {
    return 'Sezóna $number';
  }

  @override
  String seasonChip(int number) {
    return 'S$number';
  }

  @override
  String get specials => 'Špeciálne ponuky';

  @override
  String get deleteSeason => 'Odstrániť sezónu';

  @override
  String deleteAllEpisodesInSeason(String season) {
    return 'Odstrániť všetky stiahnuté epizódy v $season?';
  }

  @override
  String episodeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count epizód',
      many: '$count epizódy',
      few: '$count epizódy',
      one: '1 epizóda',
    );
    return '$_temp0';
  }

  @override
  String get storageManagement => 'Správa úložiska';

  @override
  String get storageBreakdown => 'Rozdelenie úložiska';

  @override
  String get downloadedItems => 'Stiahnuté položky';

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
  String get savedMediaRead => 'Prečítajte si';

  @override
  String get savedMediaCancelDownload => 'Cancel download';

  @override
  String get sortBySize => 'Size';

  @override
  String get sortByName => 'Meno';

  @override
  String get sortByDateAdded => 'Date added';

  @override
  String get storageLimit => 'Limit úložiska';

  @override
  String get noLimit => 'Bez obmedzenia';

  @override
  String get deleteAllDownloads => 'Odstrániť všetky stiahnuté súbory';

  @override
  String get deleteAllDownloadsWarning =>
      'Týmto sa odstránia všetky stiahnuté mediálne súbory a nemožno to vrátiť späť.';

  @override
  String get deleteAll => 'Odstrániť všetko';

  @override
  String get deleteSelected => 'Odstrániť vybraté';

  @override
  String deleteSelectedCount(int count) {
    return 'Odstrániť $count stiahnutých položiek?';
  }

  @override
  String get musicAndAudiobooks => 'Hudba a audioknihy';

  @override
  String get images => 'Obrázky';

  @override
  String get database => 'Databáza';

  @override
  String ofStorageLimit(String limit) {
    return 'z limitu $limit';
  }

  @override
  String get settings => 'Nastavenia';

  @override
  String get settingsSearchHint => 'Search settings';

  @override
  String get authentication => 'Autentifikácia';

  @override
  String get autoLoginServerManagement =>
      'Automatické prihlásenie, správa servera';

  @override
  String get pinCode => 'PIN kód';

  @override
  String get setUpPinCodeProtection => 'Nastavte ochranu PIN kódom';

  @override
  String get parentalControls => 'Rodičovská kontrola';

  @override
  String get contentRatingRestrictions => 'Obmedzenia hodnotenia obsahu';

  @override
  String get bitRateResolutionBehavior => 'Bitrate, rozlíšenie, správanie';

  @override
  String get languageSizeAppearance => 'Jazyk, veľkosť, vzhľad';

  @override
  String get qualityStorage => 'Kvalita, skladnosť';

  @override
  String get mediaRequestIntegration => 'Integrácia mediálnych požiadaviek';

  @override
  String get switchServer => 'Prepnúť server';

  @override
  String get signOut => 'Odhlásiť sa';

  @override
  String get versionLicenses => 'Verzia, licencie';

  @override
  String get account => 'účtu';

  @override
  String get signInAndSecurity => 'Prihlásenie a zabezpečenie';

  @override
  String get administration => 'Administrácia';

  @override
  String get serverSettingsUsersLibraries =>
      'Nastavenia servera, používatelia, knižnice';

  @override
  String get customization => 'Prispôsobenie';

  @override
  String get themeAndLayout => 'Téma a rozloženie';

  @override
  String get videoAndSubtitles => 'Video a titulky';

  @override
  String get pluginAndRequests => 'Plugin a požiadavky';

  @override
  String get customizeAccountPlaybackInterface =>
      'Prispôsobte si účet, prehrávanie a správanie rozhrania';

  @override
  String optionsCount(int count) {
    return '$count možností';
  }

  @override
  String get themeAndAppearance => 'Téma a vzhľad';

  @override
  String get focusBorderColor => 'Farba okraja zaostrenia';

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
  String get hideUnwatched => 'Skryť nepozerané';

  @override
  String get episodesOnly => 'Iba epizódy';

  @override
  String get never => 'Nikdy';

  @override
  String get focusExpansionAnimation => 'Animácia rozšírenia zaostrenia';

  @override
  String get desktopUiScale => 'Desktop UI Scale';

  @override
  String get scaleFocusedCards =>
      'Mierka zaostrených alebo vznášajúcich sa kariet a dlaždíc';

  @override
  String get seriesThumbnails => 'Miniatúry série';

  @override
  String get seriesThumbnailsDescription =>
      'Iba epizódy: použite kresbu série, ktorá sa zhoduje s každým typom obrázka v riadku';

  @override
  String get homeRowInfoOverlay => 'Prekrytie informácií o domovskom riadku';

  @override
  String get showTitleMetadataOnHomeRows =>
      'Zobrazovať názov a metadáta pri prehliadaní domovských riadkov';

  @override
  String get clockDisplay => 'Zobrazenie hodín';

  @override
  String get inMenus => 'V Ponukách';

  @override
  String get inVideo => 'Vo videu';

  @override
  String get seasonalEffects => 'Sezónne efekty';

  @override
  String get seasonalEffectsDescription =>
      'Vizuálne efekty a sezónne dekorácie';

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
  String get loadingAnimationSizeThumbnail => 'Miniatúra';

  @override
  String get loadingAnimationSizeSmall => 'Malý';

  @override
  String get loadingAnimationSizeMedium => 'Stredná';

  @override
  String get loadingAnimationSizeLarge => 'Veľký';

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
  String get loadingAnimationPositionBouncing => 'Poskakujúce';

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
  String get snow => 'Sneh';

  @override
  String get fireworks => 'Ohňostroje';

  @override
  String get confetti => 'konfety';

  @override
  String get fallingLeaves => 'Padajúce lístie';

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
  String get seasonalDensityNormal => 'Normálne';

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
  String get seasonalRowCountry => 'Krajina';

  @override
  String get seasonalRowCountryAuto => 'Automatický';

  @override
  String get countryUnitedStates => 'United States';

  @override
  String get countryCanada => 'Canada';

  @override
  String get seasonalRowCountryOther => 'Iné';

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
      'Prehrávajte tematickú hudbu na stránkach s podrobnosťami';

  @override
  String get themeMusicVolume => 'Hlasitosť témy hudby';

  @override
  String percentValue(int value) {
    return '$value %';
  }

  @override
  String get themeMusicOnHomeRows => 'Téma Hudba na Home Rows';

  @override
  String get playWhenBrowsingHomeScreen =>
      'Prehrať pri prehliadaní domovskej obrazovky';

  @override
  String get loopThemeMusic => 'Opakovať tematickú hudbu';

  @override
  String get loopThemeMusicSubtitle =>
      'Prehrávať skladbu dokola namiesto jedného prehratia';

  @override
  String get detailsBackgroundBlur => 'Podrobnosti rozostrenie pozadia';

  @override
  String get detailsBackgroundOpacity => 'Background Opacity';

  @override
  String pixelValue(int value) {
    return '$value px';
  }

  @override
  String get browsingBackgroundBlur => 'Rozmazanie pozadia pri prehliadaní';

  @override
  String get maxStreamingBitrate => 'Maximálna prenosová rýchlosť streamovania';

  @override
  String get maxResolution => 'Maximálne rozlíšenie';

  @override
  String get playerZoomMode => 'Režim priblíženia prehrávača';

  @override
  String get settingsScrollWheelAction => 'Koliesko myši';

  @override
  String get settingsScrollWheelActionDescription =>
      'Vyberte, čo sa má diať pri rolovaní kolieskom myši nad videom počas prehrávania.';

  @override
  String get scrollWheelActionOff => 'Vypnuté';

  @override
  String get scrollWheelActionSeek => 'Posun (dopredu/dozadu)';

  @override
  String get scrollWheelActionVolume => 'Hlasitosť';

  @override
  String get playerTooltipVolume => 'Hlasitosť';

  @override
  String get fit => 'Fit';

  @override
  String get autoCrop => 'Automatické orezanie';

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
  String get stretch => 'Natiahnuť';

  @override
  String get refreshRateSwitching => 'Prepínanie obnovovacej frekvencie';

  @override
  String get disabled => 'Vypnuté';

  @override
  String get manual => 'Manual';

  @override
  String get autoDetect => 'Auto Detect';

  @override
  String get scaleOnTv => 'Mierka v televízii';

  @override
  String get scaleOnDevice => 'Mierka na zariadení';

  @override
  String get trickPlay => 'Triková hra';

  @override
  String get showPreviewThumbnailsWhenSeeking =>
      'Pri vyhľadávaní zobraziť miniatúry ukážky';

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
  String get showDescriptionOnPause => 'Zobraziť popis pri pozastavení';

  @override
  String get dimVideoShowOverview =>
      'Stlmiť video a počas pozastavenia zobraziť text prehľadu';

  @override
  String get showChapterMarkers => 'Chapter Marks';

  @override
  String get showChapterMarkersDescription =>
      'Mark where each chapter starts on the seek bar';

  @override
  String get osdLockButton => 'Tlačidlo uzamknutia OSD';

  @override
  String get osdLockButtonDescription =>
      'Ukážte tlačidlo zámku, ktoré blokuje dotykový vstup, kým ho dlho nestlačíte';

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
  String get detailMetadataGenres => 'Žánre';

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
  String get detailSectionGroupOther => 'Iné';

  @override
  String get detailSectionLogo => 'Logo';

  @override
  String get detailSectionLogoSubtitle => 'Shows the title as text when off';

  @override
  String get detailSectionTagline => 'slogan';

  @override
  String get detailSectionPoster => 'plagát';

  @override
  String get detailSectionVersionBadge => 'Version badge';

  @override
  String get detailSectionUpNext => 'Ďalej nahor';

  @override
  String get detailSectionLyrics => 'Text';

  @override
  String get detailSectionCast => 'Preniesť';

  @override
  String get detailSectionCastSubtitle => 'Also on collection pages';

  @override
  String get detailSectionCrew => 'Directors & writers';

  @override
  String get detailSectionStudios => 'Štúdiá';

  @override
  String get detailSectionChapters => 'kapitoly';

  @override
  String get detailSectionExtras => 'Bonusy';

  @override
  String get detailSectionCollections => 'zbierky';

  @override
  String get detailSectionMoreLikeThis => 'Viac podobných';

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
  String get detailSectionSeerrRecommendations => 'Odporúčania';

  @override
  String get detailSectionSeerrSimilar => 'Similar titles';

  @override
  String get detailSectionSeerrCollection => 'Collection banner';

  @override
  String get detailSectionSeerrPersonAppearances => 'Účinkovanie';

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
  String get moveUp => 'Posunúť nahor';

  @override
  String get moveDown => 'Posunúť nadol';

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
  String get audioBehavior => 'Zvukové správanie';

  @override
  String get downmixToStereo => 'Downmix do Stereo';

  @override
  String get defaultAudioLanguage => 'Predvolený jazyk zvuku';

  @override
  String get fallbackAudioLanguage => 'Záložný jazyk zvuku';

  @override
  String get preferDefaultAudioTrack => 'Uprednostniť predvolenú zvukovú stopu';

  @override
  String get preferFileDefaultAudioTrackDescription =>
      'Pick the track the file marks as default before matching languages.';

  @override
  String get preferAudioDescription => 'Uprednostniť stopy s audio popisom';

  @override
  String get preferAudioDescriptionDescription =>
      'Uprednostniť stopy s audio popisom pred bežnými stopami.';

  @override
  String get autoServerDefault => 'Auto (predvolené nastavenie servera)';

  @override
  String get english => 'angličtina';

  @override
  String get spanish => 'španielčina';

  @override
  String get french => 'francúzsky';

  @override
  String get german => 'nemecký';

  @override
  String get italian => 'taliansky';

  @override
  String get portuguese => 'portugalčina';

  @override
  String get japanese => 'japončina';

  @override
  String get korean => 'kórejský';

  @override
  String get chinese => 'čínsky';

  @override
  String get russian => 'ruský';

  @override
  String get arabic => 'arabčina';

  @override
  String get hindi => 'hindčina';

  @override
  String get dutch => 'holandský';

  @override
  String get swedish => 'švédsky';

  @override
  String get norwegian => 'nórsky';

  @override
  String get danish => 'dánčina';

  @override
  String get finnish => 'fínsky';

  @override
  String get polish => 'poľský';

  @override
  String get ac3Passthrough => 'Passthrough AC3';

  @override
  String get dtsPassthrough => 'Priechod DTS';

  @override
  String get trueHdSupport => 'Podpora TrueHD';

  @override
  String get enableDtsPassthrough =>
      'Bitstream DTS audio len do AVR; vyžaduje podporu prijímača a zdrojovú stopu DTS';

  @override
  String get settingsAudioFallbackCodec => 'Záložný zvukový kodek';

  @override
  String get settingsAudioFallbackCodecDescription =>
      'Vyberte cieľový formát na prekódovanie viackanálového zvuku, keď zdrojový stream nie je možné priamo prehrať ani preposlať.';

  @override
  String get transcodeAudioCodecs => 'Transcode Audio Codecs';

  @override
  String get transcodeAudioCodecsDescription =>
      'The server converts audio in these formats instead of sending it as is.';

  @override
  String get settingsAudioFallbackCodecAuto =>
      'Automaticky zistiť\n(odporúčané)';

  @override
  String get settingsAudioFallbackCodecAac => 'AAC\n(predvolené)';

  @override
  String get settingsAudioFallbackCodecAc3 => 'AC3\n(Dolby Digital)';

  @override
  String get settingsAudioFallbackCodecEac3 => 'EAC3\n(Dolby Digital Plus)';

  @override
  String get settingsAudioFallbackCodecMp3 => 'MP3\n(len stereo)';

  @override
  String get settingsAudioFallbackCodecOpus => 'Opus\n(efektívny)';

  @override
  String get settingsAudioFallbackCodecFlac => 'FLAC\n(bezstratový)';

  @override
  String get settingsMaxAudioChannels => 'Maximálny počet zvukových kanálov';

  @override
  String get settingsMaxAudioChannelsDescription =>
      'Nastavte maximálny počet kanálov vašej zvukovej zostavy. Viackanálové streamy, ktoré tento limit prekročia, sa zmixujú alebo prekódujú.';

  @override
  String get settingsMaxAudioChannelsAuto =>
      'Automaticky zistiť\n(predvolené hardvérom)';

  @override
  String get settingsMaxAudioChannelsMono => '1.0 Mono';

  @override
  String get settingsMaxAudioChannelsStereo => '2.0 Stereo';

  @override
  String get settingsMaxAudioChannels3_0 => '3.0 / 2.1 Surround';

  @override
  String get settingsMaxAudioChannels4_0 => '4.0 / 3.1 Kvadrofónny';

  @override
  String get settingsMaxAudioChannels5_0 => '5.0 / 4.1 Surround';

  @override
  String get settingsMaxAudioChannels5_1 => '5.1 Surround';

  @override
  String get settingsMaxAudioChannels6_1 => '6.1 Surround';

  @override
  String get settingsMaxAudioChannels7_1 => '7.1 Surround';

  @override
  String get settingsAudioPassthroughAdvanced => 'Passthrough (pokročilé)';

  @override
  String get settingsAudioCodecPassthrough => 'Passthrough kodekov';

  @override
  String get settingsAudioCodecPassthroughDescription =>
      'Povoľte iba formáty, ktoré podporuje váš AVR alebo HDMI zariadenie.';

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
  String get settingsAudioTrueHdPassthrough => 'Passthrough TrueHD';

  @override
  String get settingsDetectedAudioCapabilities => 'Zistené zvukové schopnosti';

  @override
  String get settingsDetectedAudioCapabilitiesUnavailable =>
      'Zatiaľ nie je k dispozícii žiadna snímka schopností za behu.';

  @override
  String get settingsAudioRouteLabel => 'Trasa';

  @override
  String get settingsAudioDecodeLabel => 'Dekódovanie';

  @override
  String get settingsAudioPassthroughLabel => 'Passthrough';

  @override
  String get settingsAudioHdRoute => 'Trasa pre HD zvuk';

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
  String get settingsAudioRouteHeadphones => 'Slúchadlá';

  @override
  String settingsAudioPcmChannels(int count) {
    return '$count kan. PCM';
  }

  @override
  String get nightMode => 'Nočný režim';

  @override
  String get compressDynamicRange => 'Komprimujte dynamický rozsah';

  @override
  String get advancedMpv => 'Pokročilé mpv';

  @override
  String get enableCustomMpvConf => 'Povoliť Custom mpv.conf';

  @override
  String get applyMpvConfBeforePlayback =>
      'Pred spustením prehrávania použite súbor mpv.conf určený používateľom';

  @override
  String get unsafeAdvancedMpvOptions => 'Nebezpečné pokročilé možnosti mpv';

  @override
  String get unsafeMpvOptionsDescription =>
      'Povoliť širšiu sadu možností mpv. Môže narušiť správanie prehrávania.';

  @override
  String get hardwareDecoding => 'Hardvérové ​​dekódovanie';

  @override
  String get hardwareDecodingSubtitle =>
      'Môže zlepšiť výkon, ale na niektorých zariadeniach môže spôsobiť problémy s prehrávaním.';

  @override
  String get nextUpAndQueuing => 'Ďalej a zaraďovanie do poradia';

  @override
  String get nextUpDisplay => 'Ďalej nahor Zobrazenie';

  @override
  String get extended => 'Rozšírené';

  @override
  String get minimal => 'Minimálne';

  @override
  String get nextUpTimeout => 'Časový limit nabudúce';

  @override
  String secondsValue(int value) {
    return '$value s';
  }

  @override
  String get mediaQueuing => 'Poradie médií';

  @override
  String get autoQueueNextEpisodes =>
      'Automaticky zaradiť ďalšie epizódy do poradia';

  @override
  String get stillWatchingPrompt => 'Výzva stále sleduje';

  @override
  String afterEpisodesAndHours(int episodes, double hours) {
    return 'Po $episodes epizódach / $hours h';
  }

  @override
  String get resumeAndSkip => 'Obnoviť a preskočiť';

  @override
  String get resumeRewind => 'Pretočenie pri pokračovaní';

  @override
  String get unpauseRewind => 'Zrušiť pretáčanie dozadu';

  @override
  String get fiveSeconds => '5 sekúnd';

  @override
  String get tenSeconds => '10 sekúnd';

  @override
  String get fifteenSeconds => '15 sekúnd';

  @override
  String get thirtySeconds => '30 sekúnd';

  @override
  String get skipBackLength => 'Preskočiť späť dĺžku';

  @override
  String get skipForwardLength => 'Preskočiť dĺžku dopredu';

  @override
  String get customMpvConfPath => 'Vlastná cesta mpv.conf';

  @override
  String get notSetMpvConf =>
      'Nie je nastavené. Moonfin vyskúša predvolený súbor mpv.conf v priečinkoch aplikácií/údajov.';

  @override
  String get selectMpvConf => 'Vyberte mpv.conf';

  @override
  String get pathToMpvConf => '/cesta/k/mpv.conf';

  @override
  String get subtitleStyleDescription =>
      'Nastavenia štýlu (veľkosť, farba, posun) platia pre textové titulky (SRT, VTT, TTML). Titulky ASS/SSA používajú svoj vlastný vložený štýl, pokiaľ nie je vypnuté „priame prehrávanie ASS/SSA“. Bitmapové titulky (PGS, DVB, VobSub) nie je možné preštylizovať.';

  @override
  String get defaultSubtitleLanguage => 'Predvolený jazyk titulkov';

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
  String get defaultToNoSubtitles => 'Predvolene sú žiadne titulky';

  @override
  String get turnOffSubtitlesByDefault => 'Predvolene vypnúť titulky';

  @override
  String get subtitleSize => 'Veľkosť titulkov';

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
  String get textFillColor => 'Farba výplne textu';

  @override
  String get backgroundColor => 'Farba pozadia';

  @override
  String get textStrokeColor => 'Farba ťahu textu';

  @override
  String get subtitleCustomization => 'Prispôsobenie titulkov';

  @override
  String get subtitleCustomizationDescription => 'Prispôsobte vzhľad titulkov';

  @override
  String get subtitleMode => 'Režim titulkov';

  @override
  String get subtitleModeFlagged => 'Označené';

  @override
  String get subtitleModeAlways => 'Vždy';

  @override
  String get subtitleModeForeign => 'Cudzojazyčné';

  @override
  String get subtitleModeForced => 'Vynútené';

  @override
  String get subtitleModeFlaggedDescription =>
      'Prehrá stopy, ktoré sú v metadátach mediálneho súboru interne označené ako „default“ alebo „forced“.';

  @override
  String get subtitleModeAlwaysDescription =>
      'Automaticky načíta a zobrazí titulky pri každom spustení videa.';

  @override
  String get subtitleModeForeignDescription =>
      'Automaticky zapne titulky, ak je predvolená zvuková stopa v cudzom jazyku.';

  @override
  String get subtitleModeForcedDescription =>
      'Načíta iba titulky výslovne označené príznakom „forced“.';

  @override
  String get subtitleModeNoneDescription =>
      'Úplne vypne automatické načítanie titulkov.';

  @override
  String get fallbackSubtitleLanguage => 'Záložný jazyk titulkov';

  @override
  String get subtitleStream => 'Stream titulkov';

  @override
  String get subtitlePreviewText => 'Rýchla hnedá líška preskočí lenivého psa';

  @override
  String get verticalOffset => 'Vertikálny posun';

  @override
  String get pgsDirectPlay => 'Priame prehrávanie PGS';

  @override
  String get directPlayPgsSubtitles => 'Priame prehrávanie titulkov PGS';

  @override
  String get assSsaDirectPlay => 'Priame prehrávanie ASS/SSA';

  @override
  String get directPlayAssSsaSubtitles => 'Priame prehrávanie titulkov ASS/SSA';

  @override
  String get white => 'Biela';

  @override
  String get black => 'Čierna';

  @override
  String get yellow => 'Žltá';

  @override
  String get green => 'Zelená';

  @override
  String get cyan => 'azúrová';

  @override
  String get red => 'Červená';

  @override
  String get transparent => 'Transparentné';

  @override
  String get semiTransparentBlack => 'Čierna polopriehľadná';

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
  String get global => 'globálne';

  @override
  String get desktop => 'Počítač';

  @override
  String get mobile => 'Mobil';

  @override
  String get tv => 'TV';

  @override
  String loadedProfileSettings(String profile) {
    return 'Načítali sa nastavenia profilu $profile.';
  }

  @override
  String failedToLoadProfileSettings(String profile) {
    return 'Nepodarilo sa načítať nastavenia profilu $profile.';
  }

  @override
  String syncedSettingsToProfile(String profile) {
    return 'Lokálne nastavenia sa synchronizovali s profilom $profile.';
  }

  @override
  String get syncing => 'Prebieha synchronizácia...';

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
  String get profileSyncHidden => 'Synchronizácia profilu je skrytá';

  @override
  String get enablePluginSyncDescription =>
      'Povoľte synchronizáciu doplnku servera v nastaveniach doplnku, aby sa tu zobrazovali ovládacie prvky profilu.';

  @override
  String get quality => 'Kvalita';

  @override
  String get defaultDownloadQuality => 'Predvolená kvalita sťahovania';

  @override
  String get network => 'sieť';

  @override
  String get wifiOnlyDownloads => 'Sťahovanie iba cez WiFi';

  @override
  String get tvOfflineDownloads => 'Enable Offline Downloads';

  @override
  String get tvOfflineDownloadsSubtitle =>
      'Show download actions on item pages';

  @override
  String get reportDownloadsActivity => 'Zobrazovať sťahovania na serveri';

  @override
  String get reportDownloadsActivitySubtitle =>
      'Umožniť správcovi servera vidieť vaše prekódované sťahovania na nástenke';

  @override
  String get onlyDownloadOnWifi => 'Sťahujte iba pri pripojení k sieti Wi-Fi';

  @override
  String get storage => 'Skladovanie';

  @override
  String get storageUsed => 'Použité úložisko';

  @override
  String get manage => 'Spravovať';

  @override
  String get calculating => 'Prebieha výpočet...';

  @override
  String get downloadLocation => 'Miesto sťahovania';

  @override
  String get defaultLabel => 'Predvolené';

  @override
  String get sdCard => 'SD card';

  @override
  String get downloadLocationLimitedByAndroid =>
      'Android only lets Moonfin write to the folders it owns, and this device has no removable storage. Turn on Save to Downloads folder above to keep downloads somewhere other apps can reach.';

  @override
  String get saveToDownloadsFolder => 'Uložiť do priečinka Stiahnuté súbory';

  @override
  String get downloadsVisibleToOtherApps =>
      'Downloads/Moonfin — viditeľné pre ostatné aplikácie';

  @override
  String get dangerZone => 'Nebezpečná zóna';

  @override
  String get clearAllDownloads => 'Vymazať všetky stiahnuté súbory';

  @override
  String get original => 'Originál';

  @override
  String get changeDownloadLocation => 'Zmeniť umiestnenie sťahovania';

  @override
  String get changeDownloadLocationDescription =>
      'Nové stiahnuté súbory sa uložia do vybratého priečinka. Existujúce stiahnuté súbory zostanú na svojom aktuálnom mieste a možno ich spravovať v nastaveniach úložiska.';

  @override
  String get confirm => 'Potvrďte';

  @override
  String get cannotWriteToFolder =>
      'Nedá sa zapisovať do vybratého priečinka. Vyberte iné umiestnenie alebo udeľte povolenia na ukladanie.';

  @override
  String get saveToDownloadsFolderQuestion =>
      'Uložiť do priečinka Stiahnuté súbory?';

  @override
  String get saveToDownloadsFolderDescription =>
      'Stiahnuté médiá sa uložia do priečinka Downloads/Moonfin na vašom zariadení. Tieto súbory budú viditeľné pre iné aplikácie, ako je vaša galéria alebo hudobný prehrávač.\n\nExistujúce stiahnuté súbory zostanú na svojom aktuálnom mieste.';

  @override
  String get transcodingTimeRemainingUnavailable =>
      'Transcoding: Time Remaining Unavailable';

  @override
  String get enable => 'Povoliť';

  @override
  String get clearAllDownloadsWarning =>
      'Týmto sa odstránia všetky stiahnuté médiá a nemožno to vrátiť späť.';

  @override
  String get clearAll => 'Vymazať všetko';

  @override
  String get navigationStyle => 'Štýl navigácie';

  @override
  String get topBar => 'Horná lišta';

  @override
  String get leftSidebar => 'Ľavý bočný panel';

  @override
  String get showShuffleButton => 'Zobraziť tlačidlo Shuffle';

  @override
  String get showGenresButton => 'Zobraziť tlačidlo žánrov';

  @override
  String get showFavoritesButton => 'Zobraziť tlačidlo Obľúbené';

  @override
  String get showLiveTvButton => 'Show Live TV Button';

  @override
  String get showDownloadsButton => 'Show Downloads Button';

  @override
  String get showLibrariesInButton => 'Zobraziť knižnice na paneli s nástrojmi';

  @override
  String get showLibrariesIndividually => 'Show Libraries Individually';

  @override
  String get showLibrariesIndividuallySubtitle =>
      'Show each library as its own button in the navigation bar instead of in the Libraries menu';

  @override
  String get navbarAlwaysExpanded => 'Vždy zobrazovať popisy v navigácii';

  @override
  String get showSeerrButton => 'Zobraziť tlačidlo Seerr';

  @override
  String get navbarOpacity => 'Nepriehľadnosť navigačnej lišty';

  @override
  String get navbarColor => 'Farba navigačného panela';

  @override
  String get mediaBarOverlayColor => 'Overlay Color';

  @override
  String get mediaBarOverlayOpacity => 'Overlay Opacity';

  @override
  String get gray => 'Šedá';

  @override
  String get darkBlue => 'Tmavomodrá';

  @override
  String get purple => 'Fialová';

  @override
  String get teal => 'Modrozelená';

  @override
  String get navy => 'námorníctvo';

  @override
  String get charcoal => 'Drevené uhlie';

  @override
  String get brown => 'Hnedá';

  @override
  String get darkRed => 'Tmavo červená';

  @override
  String get darkGreen => 'Tmavo zelená';

  @override
  String get slate => 'Bridlica';

  @override
  String get indigo => 'Indigová';

  @override
  String get libraryDisplay => 'Zobrazenie knižnice';

  @override
  String get posterLabel => 'plagát';

  @override
  String get thumbnailLabel => 'Miniatúra';

  @override
  String get bannerLabel => 'Banner';

  @override
  String get overridePerLibrarySettings =>
      'Prepísať nastavenia jednotlivých knižníc';

  @override
  String get applyImageTypeToAllLibraries =>
      'Použiť typ obrázka na všetky knižnice';

  @override
  String get multiServerLibraries => 'Multiserverové knižnice';

  @override
  String get showLibrariesFromAllServers =>
      'Zobraziť knižnice zo všetkých pripojených serverov';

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
  String get libraryStyleModern => 'Moderný';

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
  String get groupItemsIntoCollections => 'Zoskupiť položky do kolekcií';

  @override
  String get hideCollectionAssociatedItems =>
      'Skryť položky knižnice patriace do kolekcie pri prehliadaní knižníc';

  @override
  String get groupItemsIntoCollectionsDialogTitle =>
      'Upozornenie o zoskupovaní knižnice';

  @override
  String get groupItemsIntoCollectionsDialogMessage =>
      'Ak chcete použiť toto nastavenie, uistite sa, že sú v nastaveniach zobrazenia vašej knižnice na serveri Jellyfin alebo Emby zapnuté možnosti „Group movies into collections“ alebo „Group shows into collections“.';

  @override
  String get libraryVisibility => 'Viditeľnosť knižnice';

  @override
  String get libraryVisibilityDescription =>
      'Prepnúť viditeľnosť domovskej stránky podľa knižnice. Reštartujte Moonfin, aby sa zmeny prejavili.';

  @override
  String get showInNavigation => 'Zobraziť v navigácii';

  @override
  String get showInLatestMedia => 'Zobraziť v najnovších médiách';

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
  String get sourceLibraries => 'Zdrojové knižnice';

  @override
  String get sourceCollections => 'Zdrojové zbierky';

  @override
  String get excludedGenres => 'Vylúčené žánre';

  @override
  String get selectAll => 'Vyberte možnosť Všetky';

  @override
  String itemsSelected(int count) {
    return '$count vybratých';
  }

  @override
  String get mediaBar => 'Panel médií';

  @override
  String get mediaSources => 'Zdroje médií';

  @override
  String get behavior => 'Správanie';

  @override
  String get seconds => 'sekúnd';

  @override
  String get mediaBarMode => 'Štýl mediálneho panela';

  @override
  String get mediaBarModeDescription =>
      'Vyberte si medzi rôznymi štýlmi mediálneho panela alebo mediálny panel vypnite';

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
  String get mediaBarModeOff => 'Vypnuté';

  @override
  String get mediaBarModeBookshelf => 'Bookshelf';

  @override
  String get mediaBarModeGallery => 'Gallery';

  @override
  String get mediaBarModeBanner => 'Banner';

  @override
  String get mediaBarModeAya => 'Aya';

  @override
  String get enableMediaBar => 'Povoliť panel médií';

  @override
  String get showFeaturedContentSlideshow =>
      'Zobraziť prezentáciu odporúčaného obsahu doma';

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
  String get mediaBarSortDateAddedNewest => 'Dátum pridania (najnovšie prvé)';

  @override
  String get mediaBarSortDateAddedOldest => 'Dátum pridania (najstaršie prvé)';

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
  String get moviesAndTvShows => 'Filmy a televízne relácie';

  @override
  String get moviesOnly => 'Iba filmy';

  @override
  String get tvShowsOnly => 'Len televízne relácie';

  @override
  String get itemCount => 'Počet položiek';

  @override
  String get noneSelected => 'Nie je vybratá žiadna';

  @override
  String get noneExcluded => 'Žiadne vylúčené';

  @override
  String get autoAdvance => 'Automatický posun';

  @override
  String get autoAdvanceSlides => 'Automaticky prejsť na ďalšiu snímku';

  @override
  String get autoAdvanceInterval => 'Interval automatického posunu';

  @override
  String get trailerPreview => 'Ukážka upútavky';

  @override
  String get autoPlayTrailers =>
      'Automatické prehrávanie upútavok na paneli médií po 3 sekundách';

  @override
  String get trailerAudio => 'Zvuk ukážok';

  @override
  String get enableTrailerAudio => 'Zapnúť zvuk ukážok v mediálnom paneli';

  @override
  String get trailerVolume => 'Trailer Volume';

  @override
  String get trailerVolumeDescription => 'How loud media bar trailers play';

  @override
  String get trailerCaptions => 'Trailer Captions';

  @override
  String get trailerCaptionsDescription => 'Show captions on YouTube trailers';

  @override
  String get episodePreview => 'Ukážka epizódy';

  @override
  String get mediaPreview => 'Ukážka médií';

  @override
  String get episodePreviewDescription =>
      'Zahrajte si 30-sekundovú ukážku na zaostrených, položených alebo dlho stlačených kartách';

  @override
  String get mediaPreviewDescription =>
      'Zahrajte si 30-sekundovú ukážku na zaostrených, položených alebo dlho stlačených kartách';

  @override
  String get previewAudio => 'Ukážka zvuku';

  @override
  String get enablePreviewAudio => 'Povoliť zvuk pre ukážky upútavky a epizódy';

  @override
  String get previewVolume => 'Preview Volume';

  @override
  String get previewVolumeDescription =>
      'How loud media previews on cards play';

  @override
  String get latestMedia => 'Najnovšie médiá';

  @override
  String get recentlyReleased => 'Nedávno vydané';

  @override
  String get recentlyReleasedSeriesType => 'Recently Released Series Sort By';

  @override
  String get recentlyReleasedSeriesTypeDescription =>
      'Sort Recently Released Series home rows by series, latest season, or latest episode air date';

  @override
  String get myMedia => 'Moje médiá';

  @override
  String get myMediaSmall => 'Moje médiá (malé)';

  @override
  String get continueWatching => 'Pokračovať v sledovaní';

  @override
  String get resumeAudio => 'Obnoviť zvuk';

  @override
  String get resumeBooks => 'Pokračovať v knihách';

  @override
  String get activeRecordings => 'Aktívne nahrávky';

  @override
  String get playlists => 'Zoznamy skladieb';

  @override
  String get liveTV => 'Živá televízia';

  @override
  String get favoriteChannels => 'Favorite Channels';

  @override
  String get resetToDefaults => 'Obnoviť predvolené nastavenia';

  @override
  String get homeRowPosterSize => 'Veľkosť plagátu Home Row';

  @override
  String get configureImageTypeForEachRow =>
      'Nakonfigurujte typ obrázka pre každý povolený domovský riadok';

  @override
  String get mergeContinueWatchingAndNextUp =>
      'Zlúčiť Pokračovať v pozeraní a Ďalej';

  @override
  String get combineBothRows =>
      'Skombinujte oba riadky do jednej domácej sekcie';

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
  String get fullScreenRows => 'Rozšírené riadky na domovskej obrazovke';

  @override
  String get fullScreenRowsDescription =>
      'Obmedziť domovskú obrazovku na 1 riadok naraz';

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
  String get homeRowsExternalLists => 'Externé zoznamy';

  @override
  String get homeRowsStreamingServices => 'Streaming Services';

  @override
  String get perRowSettings => 'Nastavenia po riadkoch';

  @override
  String get autoLogin => 'Automatické prihlásenie';

  @override
  String get lastUser => 'Posledný používateľ';

  @override
  String get currentUser => 'Aktuálny používateľ';

  @override
  String get alwaysAuthenticate => 'Vždy overiť';

  @override
  String get requirePasswordWithToken =>
      'Vyžadovať heslo aj s uloženým tokenom';

  @override
  String get confirmExit => 'Potvrďte Koniec';

  @override
  String get showConfirmationBeforeExiting =>
      'Pred opustením ukážte potvrdenie';

  @override
  String get blockContentWithRatings =>
      'Blokovať obsah s nasledujúcimi hodnoteniami:';

  @override
  String get noContentRatingsFound =>
      'Na tomto serveri sa zatiaľ nenašli žiadne hodnotenia obsahu.';

  @override
  String get couldNotLoadServerRatings =>
      'Hodnotenia servera sa nepodarilo načítať. Zobrazujú sa iba uložené hodnotenia.';

  @override
  String get couldNotRefreshRatings =>
      'Nepodarilo sa obnoviť hodnotenia zo servera. Zobrazujú sa uložené hodnotenia.';

  @override
  String get enablePinCode => 'Povoliť PIN kód';

  @override
  String get pinSynced => 'PIN synced';

  @override
  String get pinResetFailed =>
      'The PIN on the server could not be cleared. If it is still set, ask a server administrator to remove it.';

  @override
  String get requirePinToAccess => 'Požadovať PIN na prístup k vášmu účtu';

  @override
  String get changePin => 'Zmeniť PIN';

  @override
  String get setNewPinCode => 'Nastavte nový PIN kód';

  @override
  String get removePin => 'Odstráňte PIN';

  @override
  String get removePinProtection => 'Odstráňte ochranu PIN kódom';

  @override
  String get screensaver => 'Šetrič obrazovky';

  @override
  String get inAppScreensaver => 'Šetrič obrazovky v aplikácii';

  @override
  String get enableBuiltInScreensaver => 'Povoliť vstavaný šetrič obrazovky';

  @override
  String get mode => 'Režim';

  @override
  String get libraryArt => 'Knižnica umenie';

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
  String get dimmingLevel => 'Úroveň stmievania';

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
  String get maxAgeRating => 'Maximálne vekové hodnotenie';

  @override
  String get any => 'Akékoľvek';

  @override
  String agePlusValue(int age) {
    return '$age+';
  }

  @override
  String get requireAgeRating => 'Vyžadovať vekové hodnotenie';

  @override
  String get onlyShowRatedContent => 'Zobraziť iba hodnotený obsah';

  @override
  String get displayClockDuringScreensaver =>
      'Zobrazenie hodín počas šetriča obrazovky';

  @override
  String get clockModeStatic => 'Statické';

  @override
  String get clockModeBouncing => 'Poskakujúce';

  @override
  String get screensaverGeneralSettings => 'Všeobecné nastavenia';

  @override
  String get screensaverVisualComponents => 'Visual Components';

  @override
  String get screensaverLibraryContent => 'Library Content';

  @override
  String get screensaverBackdrop => 'Pozadie';

  @override
  String get screensaverBackdropBlack => 'Čierna';

  @override
  String get screensaverBackdropMoonfin => 'Moonfin';

  @override
  String get screensaverBackdropCalm => 'Calm';

  @override
  String get screensaverBackdropNeonPulse => 'Neónový pulz';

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
  String get metacriticUser => 'Metacritic (používateľ)';

  @override
  String get trakt => 'Trakt';

  @override
  String get letterboxd => 'Letterboxd';

  @override
  String get myAnimeList => 'MyAnimeList';

  @override
  String get aniList => 'AniList';

  @override
  String get communityRating => 'Hodnotenie komunity';

  @override
  String get ratings => 'hodnotenia';

  @override
  String get additionalRatings => 'Ďalšie hodnotenia';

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
  String get showMdbListAndTmdbRatings => 'Zobraziť hodnotenia MDBList a TMDB';

  @override
  String get ratingLabels => 'Hodnotiace štítky';

  @override
  String get showLabelsNextToIcons => 'Zobraziť štítky vedľa ikon hodnotenia';

  @override
  String get ratingBadges => 'Hodnotiace odznaky';

  @override
  String get showDecorativeBadges =>
      'Zobraziť dekoratívne odznaky za hodnoteniami';

  @override
  String get episodeRatings => 'Hodnotenie epizód';

  @override
  String get showRatingsOnEpisodes => 'Zobraziť hodnotenia jednotlivých epizód';

  @override
  String get ratingSources => 'Zdroje hodnotenia';

  @override
  String get ratingSourcesDescription =>
      'Povoľte a zmeňte poradie zdrojov hodnotení zobrazovaných v aplikácii';

  @override
  String get pluginDetected => 'Plugin zistený';

  @override
  String get pluginNotDetected => 'Plugin nebol zistený';

  @override
  String get pluginNotDetectedDescription =>
      'Serverový plugin momentálne nie je zistený. Miestne nastavenia stále používajú svoje uložené hodnoty alebo vstavané predvolené hodnoty.';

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
  String get recentRequests => 'Nedávne žiadosti';

  @override
  String get recentlyAdded => 'Nedávno pridané';

  @override
  String get trending => 'Trendy';

  @override
  String get popularMovies => 'Populárne filmy';

  @override
  String get movieGenres => 'Filmové žánre';

  @override
  String get upcomingMovies => 'Pripravované filmy';

  @override
  String get studios => 'Štúdiá';

  @override
  String get popularSeries => 'Populárna séria';

  @override
  String get seriesGenres => 'Žánre seriálov';

  @override
  String get upcomingSeries => 'Pripravovaná séria';

  @override
  String get networks => 'siete';

  @override
  String get tags => 'Tagy';

  @override
  String get genresAndTags => 'Genres and Tags';

  @override
  String get seerrDiscoveryRows => 'Objavovacie riadky Seerr';

  @override
  String get seerrDiscoverSliders => 'Seerr Discover Sliders';

  @override
  String get yourWatchlist => 'Your Watchlist';

  @override
  String get resetRowsToDefaults => 'Obnovte predvolené hodnoty riadkov';

  @override
  String get enableSeerr => 'Povoliť Seerr';

  @override
  String get showSeerrInNavigation =>
      'Zobraziť Seerr v navigácii (vyžaduje doplnok servera)';

  @override
  String get seerrUnavailable =>
      'Nedostupné, pretože podpora serverového doplnku Seerr je zakázaná.';

  @override
  String get nsfwFilter => 'Filter NSFW';

  @override
  String get hideAdultContent => 'Skryť obsah pre dospelých vo výsledkoch';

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
  String get seerrNotificationsSection => 'Upozornenia';

  @override
  String get seerrNotifyNewRequestsTitle => 'Upozornenia na nové žiadosti';

  @override
  String get seerrNotifyNewRequestsSubtitle =>
      'Upozorniť ma, keď niekto odošle žiadosť';

  @override
  String get seerrNotifyLibraryAddedTitle => 'Aktualizácie žiadostí';

  @override
  String get seerrNotifyLibraryAddedSubtitle =>
      'Schválené, zamietnuté a pridané do vašej knižnice';

  @override
  String get seerrNotifyIssuesTitle => 'Aktualizácie problémov';

  @override
  String get seerrNotifyIssuesSubtitle => 'Nové problémy, odpovede a riešenia';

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
  String get notificationsTitle => 'Upozornenia';

  @override
  String get notificationsSettingsSubtitle =>
      'Alerts from your server, quiet hours, and history';

  @override
  String get notificationsSeerrLink =>
      'Choose which request, issue, and library alerts you get';

  @override
  String get notificationsLibrarySection => 'Knižnica';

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
  String get notificationsOtherSection => 'Iné';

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
  String get notificationChannelGeneral => 'Všeobecné';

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
    return 'Prihlásený ako: $username';
  }

  @override
  String get discoverRows => 'Stránka objavovania Seerr';

  @override
  String get discoverRowsDescriptionPlugin =>
      'Povoľte riadky, ktoré chcete vidieť na hlavnej stránke Seerr. Presunutím zmeníte poradie. Vlastné poradie sa synchronizuje s doplnkom Moonbase.';

  @override
  String get discoverRowsDescription =>
      'Povoľte riadky, ktoré chcete vidieť na hlavnej stránke Seerr. Presunutím zmeníte poradie. Vlastné poradie sa synchronizuje s doplnkom Moonbase.';

  @override
  String get enabled => 'Zapnuté';

  @override
  String get hidden => 'Skryté';

  @override
  String get aboutTitle => 'O';

  @override
  String versionValue(String version) {
    return 'Verzia $version';
  }

  @override
  String get openSourceLicenses => 'Licencie otvoreného zdroja';

  @override
  String get sourceCode => 'Zdrojový kód';

  @override
  String get sourceCodeUrl => 'https://github.com/Moonfin-Client/Moonfin-Core';

  @override
  String get checkForUpdatesNow => 'Skontrolujte aktualizácie';

  @override
  String get checksLatestDesktopRelease =>
      'Skontroluje najnovšie vydanie pre túto platformu pre počítače';

  @override
  String get youAreUpToDate => 'Ste aktuálny.';

  @override
  String get couldNotCheckForUpdates =>
      'Momentálne nie je možné skontrolovať aktualizácie.';

  @override
  String get noCompatibleUpdate =>
      'Pre túto platformu sa nenašiel žiadny kompatibilný aktualizačný balík.';

  @override
  String get updateChecksNotSupported =>
      'Na tejto platforme nie sú podporované kontroly aktualizácií.';

  @override
  String get updateNotificationsDisabled =>
      'Upozornenia na aktualizácie sú zakázané.';

  @override
  String get pleaseWaitBeforeChecking => 'Pred opätovnou kontrolou počkajte.';

  @override
  String get latestUpdateAlreadyShown =>
      'Najnovšia aktualizácia už bola zobrazená.';

  @override
  String get updateAvailable => 'K dispozícii je aktualizácia.';

  @override
  String updateAvailableVersion(String version) {
    return 'Dostupná aktualizácia: v$version';
  }

  @override
  String get updateNotifications => 'Aktualizovať upozornenia';

  @override
  String get showWhenUpdatesAvailable =>
      'Zobraziť, kedy sú dostupné aktualizácie';

  @override
  String updateAvailableTitle(String version) {
    return 'Verzia v$version je dostupná';
  }

  @override
  String get readReleaseNotes => 'Prečítajte si poznámky k vydaniu';

  @override
  String get downloadingUpdate => 'Sťahuje sa aktualizácia...';

  @override
  String get updateDownloadFailed =>
      'Sťahovanie aktualizácie zlyhalo. Skúste to znova.';

  @override
  String get openReleasesPage => 'Otvorte stránku vydaní';

  @override
  String get navigation => 'Navigácia';

  @override
  String get watchedIndicatorsBackdrops => 'Sledované ukazovatele, kulisy';

  @override
  String get focusColorWatchedIndicatorsBackdrops =>
      'Farba zaostrenia, sledované indikátory, pozadia';

  @override
  String get navbarStyleToolbarAppearance =>
      'Štýl navigačného panela, tlačidlá na paneli nástrojov, vzhľad';

  @override
  String get featuredContentAppearance => 'Odporúčaný obsah, vzhľad';

  @override
  String gbValue(String value) {
    return '$value GB';
  }

  @override
  String mbValue(int value) {
    return '$value MB';
  }

  @override
  String get imageCacheLimit => 'Limit vyrovnávacej pamäte obrázkov';

  @override
  String get clearImageCache => 'Vymazať vyrovnávaciu pamäť obrázkov';

  @override
  String get imageCacheCleared => 'Vyrovnávacia pamäť obrázkov je vymazaná';

  @override
  String get clear => 'Vymazať';

  @override
  String get browse => 'Prehľadávať';

  @override
  String get noResults => 'Žiadne výsledky';

  @override
  String get seerrAvailableStatus => 'Dostupné';

  @override
  String get seerrRequestedStatus => 'Požadované';

  @override
  String get seerrDownloading => 'Sťahovanie';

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
    return 'Sťahuje sa · $percent %';
  }

  @override
  String get seerrImportingStatus => 'Importuje sa';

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
    return '$count položiek';
  }

  @override
  String get seerrSettings => 'Nastavenia Seerr';

  @override
  String get requestMore => 'Vyžiadajte si viac';

  @override
  String get requestMore4k => 'Request More in 4K';

  @override
  String get request => 'Žiadosť';

  @override
  String get request4k => 'Request 4K';

  @override
  String get requested4k => '4K Requested';

  @override
  String get cancelRequest => 'Zrušiť žiadosť';

  @override
  String get cancelRequest4k => 'Cancel 4K Request';

  @override
  String get playInMoonfin => 'Hrajte v Moonfin';

  @override
  String get requestedByLabel => 'Requested by';

  @override
  String requestedByName(String name) {
    return 'Požiadal $name';
  }

  @override
  String get manageRequests => 'Manage Requests';

  @override
  String get watchlist => 'Watchlist';

  @override
  String get onWatchlist => 'On Watchlist';

  @override
  String get approve => 'schváliť';

  @override
  String get declineAction => 'Odmietnuť';

  @override
  String get similar => 'Podobné';

  @override
  String get recommendations => 'Odporúčania';

  @override
  String cancelRequestForTitle(String title) {
    return 'Zrušiť žiadosť o „$title“?';
  }

  @override
  String cancelCountRequestsForTitle(int count, String title) {
    return 'Zrušiť $count žiadostí o „$title“?';
  }

  @override
  String get keep => 'Udržujte';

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
      'Položka sa nenašla vo vašej knižnici Moonfin';

  @override
  String get errorSearchingLibrary => 'Chyba pri vyhľadávaní knižnice';

  @override
  String budgetAmount(String amount) {
    return 'Rozpočet: $amount \$';
  }

  @override
  String revenueAmount(String amount) {
    return 'Tržby: $amount \$';
  }

  @override
  String seasonsCount(int count, String label) {
    return '$count $label';
  }

  @override
  String requestSeriesOrMovie(String type) {
    return 'Požiadať o $type';
  }

  @override
  String requestSeriesOrMovie4k(String type) {
    return 'Request 4K $type';
  }

  @override
  String get submitRequest => 'Odoslať žiadosť';

  @override
  String get allSeasons => 'Všetky ročné obdobia';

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
  String get advancedOptions => 'Rozšírené možnosti';

  @override
  String get noServiceServersConfigured =>
      'Nie sú nakonfigurované žiadne servisné servery';

  @override
  String get server => 'Server';

  @override
  String get qualityProfile => 'Profil kvality';

  @override
  String get rootFolder => 'Koreňový priečinok';

  @override
  String get showMore => 'Zobraziť viac';

  @override
  String get appearances => 'Účinkovanie';

  @override
  String get crewSection => 'Posádka';

  @override
  String get noRequests => 'Žiadne žiadosti';

  @override
  String get pendingStatus => 'Čaká na spracovanie';

  @override
  String get declinedStatus => 'Odmietnuté';

  @override
  String get partiallyAvailable => 'Čiastočne k dispozícii';

  @override
  String get downloadingStatus => 'Sťahovanie';

  @override
  String get approvedStatus => 'Schválené';

  @override
  String get notRequestedStatus => 'Nevyžiadané';

  @override
  String get blocklistedStatus => 'Blokované';

  @override
  String get deletedStatus => 'Odstránené';

  @override
  String get failedStatus => 'Zlyhalo';

  @override
  String get processingStatus => 'Spracováva sa';

  @override
  String modifiedByName(String name) {
    return 'Upravil $name';
  }

  @override
  String get completedStatus => 'Dokončené';

  @override
  String get requestErrorDuplicate => 'O tento titul už bolo požiadané';

  @override
  String get requestErrorQuota => 'Dosiahli ste limit žiadostí';

  @override
  String get requestErrorBlocklisted => 'Tento titul je na zozname blokovaných';

  @override
  String get requestErrorNoSeasons =>
      'Nezostali žiadne sezóny, o ktoré možno požiadať';

  @override
  String get requestErrorPermission =>
      'Nemáte oprávnenie na vytvorenie tejto žiadosti';

  @override
  String get seerrRequestsTitle => 'Žiadosti';

  @override
  String get seerrIssuesTitle => 'Problémy';

  @override
  String get sortNewest => 'Najnovšie';

  @override
  String get sortLastModified => 'Naposledy upravené';

  @override
  String get noIssues => 'Žiadne problémy';

  @override
  String movieQuotaRemaining(int remaining, int limit) {
    return 'Zostáva $remaining z $limit žiadostí o filmy';
  }

  @override
  String seasonQuotaRemaining(int remaining, int limit) {
    return 'Zostáva $remaining z $limit žiadostí o sezóny';
  }

  @override
  String partOfCollectionName(String name) {
    return 'Súčasť kolekcie $name';
  }

  @override
  String get viewCollection => 'Zobraziť kolekciu';

  @override
  String get requestCollection => 'Požiadať o kolekciu';

  @override
  String requestMoviesCount(int count) {
    return 'Požiadať o $count filmov';
  }

  @override
  String requestingProgress(int current, int total) {
    return 'Odosiela sa žiadosť $current z $total...';
  }

  @override
  String requestedMoviesCount(int count) {
    return 'Požiadané o $count filmov';
  }

  @override
  String requestedMoviesPartial(int ok, int total) {
    return 'Požiadané o $ok z $total filmov';
  }

  @override
  String get reportIssue => 'Nahlásiť problém';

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
  String get whatsWrong => 'V čom je problém?';

  @override
  String get allEpisodes => 'Všetky epizódy';

  @override
  String get episode => 'Epizóda';

  @override
  String get openStatus => 'Otvorené';

  @override
  String get resolvedStatus => 'Vyriešené';

  @override
  String get resolveAction => 'Vyriešiť';

  @override
  String get reopenAction => 'Znova otvoriť';

  @override
  String reportedByName(String name) {
    return 'Nahlásil $name';
  }

  @override
  String commentsCount(int count) {
    return '$count komentárov';
  }

  @override
  String get addComment => 'Pridať komentár';

  @override
  String get deleteIssueConfirm => 'Odstrániť tento problém?';

  @override
  String get submitReport => 'Odoslať hlásenie';

  @override
  String get tmdbScore => 'Skóre TMDB';

  @override
  String get releaseDateLabel => 'Dátum vydania';

  @override
  String get firstAirDateLabel => 'Dátum prvého vysielania';

  @override
  String get revenueLabel => 'Výnosy';

  @override
  String get runtimeLabel => 'Dĺžka';

  @override
  String get budgetLabel => 'Rozpočet';

  @override
  String get originalLanguageLabel => 'Pôvodný jazyk';

  @override
  String get seasonsLabel => 'Série';

  @override
  String get episodesLabel => 'Epizódy';

  @override
  String get access => 'Prístup';

  @override
  String get add => 'Pridať';

  @override
  String get address => 'Adresa';

  @override
  String get analytics => 'Analytika';

  @override
  String get catalog => 'Katalóg';

  @override
  String get content => 'Obsah';

  @override
  String get copy => 'Kopírovať';

  @override
  String get create => 'Vytvorte';

  @override
  String get disable => 'Zakázať';

  @override
  String get done => 'Hotovo';

  @override
  String get edit => 'Upraviť';

  @override
  String get encoding => 'Kódovanie';

  @override
  String get error => 'Chyba';

  @override
  String get forward => 'Vpred';

  @override
  String get general => 'Všeobecné';

  @override
  String get go => 'Choď';

  @override
  String get install => 'Inštalovať';

  @override
  String get installed => 'Nainštalované';

  @override
  String get interval => 'Interval';

  @override
  String get name => 'Meno';

  @override
  String get networking => 'vytváranie sietí';

  @override
  String get next => 'Ďalej';

  @override
  String get path => 'Cesta';

  @override
  String get paused => 'Pozastavené';

  @override
  String get permissions => 'Povolenia';

  @override
  String get processing => 'Spracovanie';

  @override
  String get profile => 'Profil';

  @override
  String get provider => 'Poskytovateľ';

  @override
  String get refresh => 'Obnoviť';

  @override
  String get remote => 'Diaľkové ovládanie';

  @override
  String get rename => 'Premenovať';

  @override
  String get revoke => 'Odvolať';

  @override
  String get role => 'Rola';

  @override
  String get root => 'Koreň';

  @override
  String get run => 'Bežať';

  @override
  String get search => 'Hľadať';

  @override
  String get select => 'Vyberte';

  @override
  String get send => 'Odoslať';

  @override
  String get sessions => 'Relácie';

  @override
  String get set => 'Set';

  @override
  String get status => 'Stav';

  @override
  String get stop => 'Zastaviť';

  @override
  String get streaming => 'Streamovanie';

  @override
  String get time => 'Čas';

  @override
  String get trickplay => 'Trickplay';

  @override
  String get uninstall => 'Odinštalovať';

  @override
  String get up => 'Hore';

  @override
  String get update => 'Aktualizovať';

  @override
  String get upload => 'Nahrať';

  @override
  String get unmute => 'Zapnúť zvuk';

  @override
  String get mute => 'Stlmiť';

  @override
  String get branding => 'Branding';

  @override
  String get adminDrawerDashboard => 'Nástenka';

  @override
  String get adminDrawerAnalytics => 'Analytika';

  @override
  String get adminDrawerSettings => 'Nastavenia';

  @override
  String get adminDrawerBranding => 'Branding';

  @override
  String get adminDrawerUsers => 'Používatelia';

  @override
  String get adminDrawerLibraries => 'Knižnice';

  @override
  String get adminDrawerDisplay => 'Zobrazenie';

  @override
  String get adminDrawerMetadata => 'Metadáta';

  @override
  String get adminDrawerNfo => 'Nastavenia NFO';

  @override
  String get adminDrawerTranscoding => 'Prekódovanie';

  @override
  String get adminDrawerResume => 'Pokračovať';

  @override
  String get adminDrawerStreaming => 'Streamovanie';

  @override
  String get adminDrawerTrickplay => 'Trickplay';

  @override
  String get adminDrawerDevices => 'Zariadenia';

  @override
  String get adminDrawerActivity => 'Aktivita';

  @override
  String get adminDrawerNetworking => 'vytváranie sietí';

  @override
  String get adminDrawerApiKeys => 'API kľúče';

  @override
  String get adminDrawerBackups => 'Zálohy';

  @override
  String get adminDrawerLogs => 'Denníky';

  @override
  String get adminDrawerScheduledTasks => 'Naplánované úlohy';

  @override
  String get adminDrawerPlugins => 'Pluginy';

  @override
  String get adminDrawerRepositories => 'úložiská';

  @override
  String get adminDrawerLiveTv => 'Živá televízia';

  @override
  String get adminExitTooltip => 'Ukončiť správcu';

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
  String get adminEmbyConnect => 'Emby Pripojte sa';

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
  String get adminTranscodingHwaAdvanced => 'Pokročilé';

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
  String get adminImageTypeMenu => 'Ponuka';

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
  String get adminMetadataFieldAlbum => 'album';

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
  String get adminMetadataSectionRatings => 'hodnotenia';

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
  String get adminLogLevelNone => 'Žiadne';

  @override
  String get adminActivityAllUsers => 'All users';

  @override
  String adminTaskLastRan(String time, String duration) {
    return 'Last ran $time, taking $duration.';
  }

  @override
  String get adminTaskResultFailed => 'Zlyhalo';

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
  String get adminLogWatch => 'Sledovať';

  @override
  String get adminLogStopWatching => 'Stop watching';

  @override
  String get adminPluginInstallConfirmTitle => 'Confirm plugin installation';

  @override
  String get adminPluginInstallDisclaimer =>
      'Installing a third party plugin carries risks. It may contain unstable or malicious code, and it can change at any time. Only install plugins from authors you trust, and know what they can do, such as query outside services, slow down library scans or add background work.';

  @override
  String get adminGroupOverview => 'Prehľad';

  @override
  String get adminGroupLibrary => 'Knižnica';

  @override
  String get adminGroupPlayback => 'Prehrávanie';

  @override
  String get adminGroupPeople => 'Osoby';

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
      'Nepodarilo sa načítať informačný panel';

  @override
  String get adminMediaOverview => 'Prehľad médií';

  @override
  String get adminMediaTotalsError =>
      'Nepodarilo sa načítať súčty médií servera.';

  @override
  String get adminMediaOverviewSubtitle =>
      'Rýchle čítanie o tom, koľko obsahu je na tomto serveri.';

  @override
  String adminPluginUpdatesAvailable(int count) {
    return 'Dostupné aktualizácie pluginov: $count';
  }

  @override
  String adminPluginsRequiringRestart(int count) {
    return 'Pluginy vyžadujúce reštart: $count';
  }

  @override
  String adminFailedScheduledTasks(int count) {
    return 'Zlyhané naplánované úlohy: $count';
  }

  @override
  String get analyticsMediaDistribution => 'Distribúcia médií';

  @override
  String get analyticsVideoCodecs => 'Video kodeky';

  @override
  String get analyticsAudioCodecs => 'Audio kodeky';

  @override
  String get analyticsContainers => 'Kontajnery';

  @override
  String get analyticsTopGenres => 'Najlepšie žánre';

  @override
  String get analyticsReleaseYears => 'Roky vydania';

  @override
  String get analyticsContentRatings => 'Hodnotenia obsahu';

  @override
  String get analyticsRuntimeBuckets => 'Runtime buckety';

  @override
  String get analyticsFileFormats => 'Formáty súborov';

  @override
  String get analyticsNoData => 'Nie sú k dispozícii žiadne údaje.';

  @override
  String get adminServerInfo => 'Informácie o serveri';

  @override
  String get adminRestartPending => 'Čaká sa na reštart';

  @override
  String get adminServerPaths => 'Serverové cesty';

  @override
  String get adminServerActions => 'Akcie servera';

  @override
  String get adminRestartServer => 'Reštartujte server';

  @override
  String get adminShutdownServer => 'Vypnutie servera';

  @override
  String get adminLibraryScanStarted => 'Spustilo sa skenovanie knižnice';

  @override
  String errorGeneric(String error) {
    return 'Chyba: $error';
  }

  @override
  String get adminServerRebootInProgress => 'Prebieha reštart servera';

  @override
  String get adminServerRebootMessage =>
      'Prebieha reštart servera, reštartujte prosím Moonfin';

  @override
  String get adminActiveSessions => 'Aktívne relácie';

  @override
  String get adminSessionsLoadFailed => 'Nepodarilo sa načítať relácie';

  @override
  String get adminNoActiveSessions => 'Žiadne aktívne relácie';

  @override
  String get adminRecentActivity => 'Nedávna aktivita';

  @override
  String get adminNoRecentActivity => 'Žiadna nedávna aktivita';

  @override
  String adminCommandFailed(String error) {
    return 'Príkaz zlyhal: $error';
  }

  @override
  String get adminSendMessage => 'Odoslať správu';

  @override
  String get adminMessageTextHint => 'Text správy';

  @override
  String get adminSetVolume => 'Nastavte hlasitosť';

  @override
  String get sessionPrev => 'Predch';

  @override
  String get sessionRewind => 'Pretočiť späť';

  @override
  String get sessionForward => 'Vpred';

  @override
  String get sessionNext => 'Ďalšie';

  @override
  String get sessionVolumeDown => 'Hlas. –';

  @override
  String get sessionVolumeUp => 'Hlas. +';

  @override
  String get uhd4k => '4K';

  @override
  String get nowPlaying => 'Prehráva sa';

  @override
  String get volume => 'Hlasitosť';

  @override
  String get actions => 'Akcie';

  @override
  String get videoCodec => 'Video kodek';

  @override
  String get audioCodec => 'Audio kodek';

  @override
  String get hwAccel => 'HW akcelerácia';

  @override
  String get completion => 'Dokončenie';

  @override
  String get adminClearDates => 'Vymazať dátumy';

  @override
  String get adminActivitySeverityAll => 'Všetky závažnosti';

  @override
  String get adminActivityDateRange => 'Rozsah dátumov';

  @override
  String adminActivityLoadFailed(String error) {
    return 'Nepodarilo sa načítať denník aktivity: $error';
  }

  @override
  String get adminNoActivityEntries => 'Žiadne záznamy aktivity';

  @override
  String get adminEditDeviceName => 'Upravte názov zariadenia';

  @override
  String get adminCustomName => 'Vlastný názov';

  @override
  String get adminDeviceNameUpdated => 'Názov zariadenia bol aktualizovaný';

  @override
  String adminDeviceUpdateFailed(String error) {
    return 'Nepodarilo sa aktualizovať zariadenie: $error';
  }

  @override
  String get adminDeleteDevice => 'Odstrániť zariadenie';

  @override
  String get adminDeviceDeleted => 'Zariadenie bolo odstránené';

  @override
  String adminDeviceDeleteFailed(String error) {
    return 'Nepodarilo sa odstrániť zariadenie: $error';
  }

  @override
  String adminRemoveDeviceConfirm(String name) {
    return 'Odstrániť zariadenie „$name“? Používateľ sa bude musieť na tomto zariadení znova prihlásiť.';
  }

  @override
  String get adminDeleteAllDevices => 'Odstrániť všetky zariadenia';

  @override
  String adminDeleteAllDevicesConfirm(int count) {
    return 'Odstrániť $count zariadení? Dotknutí používatelia sa budú musieť znova prihlásiť. Vaše aktuálne zariadenie to neovplyvní.';
  }

  @override
  String get adminDevicesDeletedAll => 'Zariadenia odstránené';

  @override
  String adminDevicesDeletedPartial(int count) {
    return 'Niektoré zariadenia boli odstránené, $count sa odstrániť nepodarilo.';
  }

  @override
  String get adminDevicesLoadFailed => 'Nepodarilo sa načítať zariadenia';

  @override
  String get adminSearchDevices => 'Vyhľadajte zariadenia';

  @override
  String get adminThisDevice => 'Toto zariadenie';

  @override
  String get adminEditName => 'Upraviť meno';

  @override
  String get adminLibrariesLoadFailed => 'Nepodarilo sa načítať knižnice';

  @override
  String get adminNoLibraries => 'Nie sú nakonfigurované žiadne knižnice';

  @override
  String get adminScanAllLibraries => 'Skenovať všetky knižnice';

  @override
  String get adminAddLibrary => 'Pridať knižnicu';

  @override
  String adminScanFailed(String error) {
    return 'Nepodarilo sa spustiť skenovanie: $error';
  }

  @override
  String get adminRenameLibrary => 'Premenovať knižnicu';

  @override
  String get adminNewName => 'Nové meno';

  @override
  String adminLibraryRenamed(String name) {
    return 'Knižnica bola premenovaná na „$name“';
  }

  @override
  String adminRenameFailed(String error) {
    return 'Nepodarilo sa premenovať: $error';
  }

  @override
  String get adminDeleteLibrary => 'Odstrániť knižnicu';

  @override
  String adminLibraryDeleted(String name) {
    return 'Knižnica „$name“ bola odstránená';
  }

  @override
  String adminLibraryDeleteFailed(String error) {
    return 'Nepodarilo sa odstrániť knižnicu: $error';
  }

  @override
  String adminAddPathFailed(String error) {
    return 'Nepodarilo sa pridať cestu: $error';
  }

  @override
  String get adminRemovePath => 'Odstrániť cestu';

  @override
  String adminRemovePathConfirm(String path) {
    return 'Odstrániť „$path“ z tejto knižnice?';
  }

  @override
  String adminRemovePathFailed(String error) {
    return 'Nepodarilo sa odstrániť cestu: $error';
  }

  @override
  String get adminLibraryLoadFailed => 'Nepodarilo sa načítať knižnicu';

  @override
  String get adminNoMediaPaths => 'Nie sú nakonfigurované žiadne cesty médií';

  @override
  String get adminAddPath => 'Pridať cestu';

  @override
  String get adminBrowseFilesystem => 'Prehľadávať súborový systém servera:';

  @override
  String get adminPreferredMetadataLanguage => 'Preferovaný jazyk metadát';

  @override
  String get adminMetadataLanguageHint => 'napr. en, de, fr';

  @override
  String get adminMetadataCountryCode => 'Kód krajiny metadát';

  @override
  String get adminMetadataCountryHint => 'napr. USA, DE, FR';

  @override
  String get adminLibraryTabPaths => 'Cesty';

  @override
  String get adminLibraryTabOptions => 'Možnosti';

  @override
  String get adminLibraryTabDownloaders => 'Sťahovače';

  @override
  String get adminLibMetadataSavers => 'Ukladače metadát';

  @override
  String get adminLibSubtitleDownloaders => 'Sťahovače titulkov';

  @override
  String get adminLibLyricDownloaders => 'Sťahovače textov piesní';

  @override
  String adminLibMetadataDownloadersFor(String type) {
    return 'Sťahovače metadát: $type';
  }

  @override
  String adminLibImageFetchersFor(String type) {
    return 'Načítavače obrázkov: $type';
  }

  @override
  String get adminLibNoDownloaders =>
      'Tento server neponúka žiadne sťahovače pre tento typ knižnice.';

  @override
  String get adminLibrarySectionGeneral => 'Všeobecné';

  @override
  String get adminLibrarySectionMetadata => 'Metadáta';

  @override
  String get adminLibrarySectionEmbedded => 'Vložené informácie';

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
  String get adminLibRealtimeMonitor => 'Zapnúť monitorovanie v reálnom čase';

  @override
  String get adminLibRealtimeMonitorHint =>
      'Zisťovať zmeny súborov a automaticky ich spracovať.';

  @override
  String get adminLibEnablePhotos => 'Zobrazovať fotografie';

  @override
  String get adminLibSaveLocalMetadata =>
      'Ukladať obrázky do mediálnych priečinkov';

  @override
  String get adminLibRefreshInterval => 'Automatická obnova metadát';

  @override
  String get adminLibRefreshNever => 'Nikdy';

  @override
  String get adminLibDefault => 'Predvolené';

  @override
  String get adminLibDisplayTitle => 'Zobrazenie';

  @override
  String get adminLibDisplaySection => 'Zobrazenie knižnice';

  @override
  String get adminLibFolderView =>
      'Zobraziť priečinkové zobrazenie s čistými mediálnymi priečinkami';

  @override
  String get adminLibSpecialsInSeasons =>
      'Zobrazovať špeciály v sezónach, v ktorých boli odvysielané';

  @override
  String get adminLibGroupMovies => 'Zoskupiť filmy do kolekcií';

  @override
  String get adminLibGroupShows => 'Zoskupiť seriály do kolekcií';

  @override
  String get adminLibExternalSuggestions =>
      'Zobrazovať externý obsah v návrhoch';

  @override
  String get adminLibDateAddedSection => 'Správanie dátumu pridania';

  @override
  String get adminLibDateAddedLabel => 'Použiť dátum pridania z';

  @override
  String get adminLibDateAddedImport => 'Dátum naskenovania do knižnice';

  @override
  String get adminLibDateAddedFile => 'Dátum vytvorenia súboru';

  @override
  String get adminLibMetadataTitle => 'Metadáta a obrázky';

  @override
  String get adminLibMetadataLangSection => 'Preferovaný jazyk metadát';

  @override
  String get adminLibChaptersSection => 'Kapitoly';

  @override
  String get adminLibDummyChapterDuration =>
      'Dĺžka zástupných kapitol (sekundy)';

  @override
  String get adminLibDummyChapterDurationHint =>
      'Dĺžka kapitol vygenerovaných pre médiá, ktoré žiadne nemajú. Nastavením na 0 túto možnosť vypnete.';

  @override
  String get adminLibChapterImageResolution => 'Rozlíšenie obrázkov kapitol';

  @override
  String get adminLibNfoTitle => 'Nastavenia NFO';

  @override
  String get adminLibNfoHelp =>
      'Metadáta NFO sú kompatibilné s Kodi a podobnými klientmi. Nastavenia platia pre všetky knižnice, ktoré ukladajú metadáta NFO.';

  @override
  String get adminLibKodiUser =>
      'Používateľ, pre ktorého sa v súboroch NFO ukladajú údaje o sledovaní';

  @override
  String get adminLibSaveImagePaths =>
      'Ukladať cesty k obrázkom do súborov NFO';

  @override
  String get adminLibPathSubstitution =>
      'Zapnúť náhradu ciest pre cesty k obrázkom v NFO';

  @override
  String get adminLibExtraThumbs =>
      'Kopírovať obrázky extrafanart do priečinka extrathumbs';

  @override
  String get adminLibNone => 'Žiadne';

  @override
  String adminLibRefreshDays(int days) {
    return '$days dní';
  }

  @override
  String get adminLibEmbeddedTitles => 'Použiť vložené názvy';

  @override
  String get adminLibEmbeddedExtrasTitles => 'Použiť vložené názvy pre bonusy';

  @override
  String get adminLibEmbeddedEpisodeInfos =>
      'Použiť vložené informácie o epizódach';

  @override
  String get adminLibAllowEmbeddedSubtitles => 'Povoliť vložené titulky';

  @override
  String get adminLibEmbeddedAllowAll => 'Povoliť všetky';

  @override
  String get adminLibEmbeddedAllowText => 'Len textové';

  @override
  String get adminLibEmbeddedAllowImage => 'Len obrázkové';

  @override
  String get adminLibEmbeddedAllowNone => 'Žiadne';

  @override
  String get adminLibSkipIfEmbeddedSubs =>
      'Preskočiť sťahovanie, ak sú prítomné vložené titulky';

  @override
  String get adminLibSkipIfAudioMatches =>
      'Preskočiť sťahovanie, ak zvuková stopa zodpovedá jazyku sťahovania';

  @override
  String get adminLibRequirePerfectMatch => 'Vyžadovať presnú zhodu titulkov';

  @override
  String get adminLibSaveSubtitlesWithMedia =>
      'Ukladať titulky do mediálnych priečinkov';

  @override
  String get adminLibChapterImageExtraction => 'Extrahovať obrázky kapitol';

  @override
  String get adminLibChapterImagesDuringScan =>
      'Extrahovať obrázky kapitol počas skenovania knižnice';

  @override
  String get adminLibTrickplayExtraction =>
      'Zapnúť extrakciu obrázkov trickplay';

  @override
  String get adminLibTrickplayDuringScan =>
      'Extrahovať obrázky trickplay počas skenovania knižnice';

  @override
  String get adminLibSaveTrickplayWithMedia =>
      'Ukladať obrázky trickplay do mediálnych priečinkov';

  @override
  String get adminLibAutomaticSeriesGrouping =>
      'Automaticky zlúčiť seriály rozdelené do viacerých priečinkov';

  @override
  String get adminLibSeasonZeroName => 'Zobrazovaný názov nultej sezóny';

  @override
  String get adminLibLufsScan =>
      'Zapnúť skenovanie LUFS na normalizáciu hlasitosti';

  @override
  String get adminLibPreferNonstandardArtist =>
      'Uprednostniť neštandardnú značku interpretov';

  @override
  String get adminLibAutoAddToCollection =>
      'Automaticky pridávať filmy do kolekcií';

  @override
  String get adminLibraryNameRequired => 'Vyžaduje sa názov knižnice';

  @override
  String adminLibraryCreateFailed(String error) {
    return 'Nepodarilo sa vytvoriť knižnicu: $error';
  }

  @override
  String get adminLibraryName => 'Názov knižnice';

  @override
  String get adminSelectedPaths => 'Vybrané cesty:';

  @override
  String get adminCreateLibrary => 'Vytvoriť knižnicu';

  @override
  String get paths => 'Cesty:';

  @override
  String get adminDisableUser => 'Zakázať používateľa';

  @override
  String get adminEnableUser => 'Povoliť používateľa';

  @override
  String adminDisableUserConfirm(String name) {
    return 'Zakázať používateľa $name? Nebude sa môcť prihlásiť.';
  }

  @override
  String adminEnableUserConfirm(String name) {
    return 'Povoliť používateľa $name? Bude sa môcť znova prihlásiť.';
  }

  @override
  String adminUserDisabled(String name) {
    return 'Používateľ „$name“ bol zakázaný';
  }

  @override
  String adminUserEnabled(String name) {
    return 'Používateľ „$name“ bol povolený';
  }

  @override
  String adminUserPolicyUpdateFailed(String error) {
    return 'Nepodarilo sa aktualizovať pravidlá používateľa: $error';
  }

  @override
  String get adminUsersLoadFailed => 'Používateľov sa nepodarilo načítať';

  @override
  String get adminSearchUsers => 'Vyhľadajte používateľov';

  @override
  String get adminEditUser => 'Upraviť používateľa';

  @override
  String get adminAddUser => 'Pridať používateľa';

  @override
  String adminUserCreateFailed(String error) {
    return 'Nepodarilo sa vytvoriť používateľa: $error';
  }

  @override
  String get adminCreateUser => 'Vytvoriť používateľa';

  @override
  String get adminPasswordOptional => 'Heslo (voliteľné)';

  @override
  String get adminUsernameRequired => 'Používateľské meno nemôže byť prázdne';

  @override
  String adminSaveFailed(String error) {
    return 'Nepodarilo sa uložiť: $error';
  }

  @override
  String get adminPasswordsMismatch => 'Heslá sa nezhodujú';

  @override
  String adminFailed(String error) {
    return 'Zlyhalo: $error';
  }

  @override
  String get adminUserLoadFailed => 'Používateľa sa nepodarilo načítať';

  @override
  String get adminDeleteUser => 'Odstrániť používateľa';

  @override
  String get admin => 'Správca';

  @override
  String get adminFullAccessWarning =>
      'Administrátori majú úplný prístup k serveru. Udeľujte opatrne.';

  @override
  String get administrator => 'správca';

  @override
  String get adminHiddenUser => 'Skrytý používateľ';

  @override
  String get adminAllowMediaPlayback => 'Povoliť prehrávanie médií';

  @override
  String get adminAllowAudioTranscoding => 'Povoliť prekódovanie zvuku';

  @override
  String get adminAllowVideoTranscoding => 'Povoliť prekódovanie videa';

  @override
  String get adminAllowRemuxing => 'Povoliť remuxovanie';

  @override
  String get adminForceRemoteTranscoding =>
      'Vynútiť prekódovanie vzdialeného zdroja';

  @override
  String get adminAllowContentDownloading => 'Povoliť sťahovanie obsahu';

  @override
  String get adminAllowPublicSharing => 'Povoliť verejné zdieľanie';

  @override
  String get adminAllowRemoteControl =>
      'Povoliť diaľkové ovládanie iných používateľov';

  @override
  String get adminAllowSharedDeviceControl =>
      'Povoliť ovládanie zdieľaného zariadenia';

  @override
  String get adminAllowRemoteAccess => 'Povoliť vzdialený prístup';

  @override
  String get adminLeaveEmptyNoLimit => 'Nechajte prázdne bez obmedzenia';

  @override
  String get adminMaxActiveSessions => 'Maximálny počet aktívnych relácií';

  @override
  String get adminAllowLiveTvAccess => 'Povoliť prístup k živej televízii';

  @override
  String get adminAllowLiveTvManagement =>
      'Povoliť správu živého televízneho vysielania';

  @override
  String get adminAllowCollectionManagement => 'Povoliť správu zbierky';

  @override
  String get adminAllowSubtitleManagement => 'Povoliť správu titulkov';

  @override
  String get adminAllowLyricManagement => 'Povoliť správu textov';

  @override
  String get adminEnableAllLibraryAccess =>
      'Povoliť prístup do všetkých knižníc';

  @override
  String get adminChangePassword => 'Zmeniť heslo';

  @override
  String get adminNewPassword => 'Nové heslo';

  @override
  String get adminConfirmPassword => 'Potvrďte heslo';

  @override
  String get adminSetPassword => 'Nastaviť heslo';

  @override
  String get adminResetPassword => 'Obnoviť heslo';

  @override
  String get adminPasswordReset => 'Obnovenie hesla';

  @override
  String get adminPasswordUpdated => 'Heslo bolo aktualizované';

  @override
  String get adminUserSettings => 'Používateľské nastavenia';

  @override
  String get adminLibraryAccess => 'Prístup do knižnice';

  @override
  String get adminEnableAllDevices => 'Povoliť prístup ku všetkým zariadeniam';

  @override
  String get adminEnableAllChannels => 'Povoliť prístup ku všetkým kanálom';

  @override
  String get adminParentalControl => 'Rodičovská kontrola';

  @override
  String get adminMaxParentalRating =>
      'Maximálne povolené rodičovské hodnotenie';

  @override
  String get adminMaxParentalRatingHint =>
      'Obsah s vyšším hodnotením bude pred týmto používateľom skrytý.';

  @override
  String get adminParentalRatingNone => 'Žiadne';

  @override
  String get adminBlockUnratedItems =>
      'Blokovať položky bez hodnotenia alebo s nerozpoznaným hodnotením';

  @override
  String get adminUnratedBook => 'Knihy';

  @override
  String get adminUnratedChannelContent => 'Kanály';

  @override
  String get adminUnratedLiveTvChannel => 'Živá televízia';

  @override
  String get adminUnratedMovie => 'Filmy';

  @override
  String get adminUnratedMusic => 'Hudba';

  @override
  String get adminUnratedTrailer => 'Ukážky';

  @override
  String get adminUnratedSeries => 'Seriály';

  @override
  String get adminAccessSchedules => 'Plány prístupu';

  @override
  String get adminAccessSchedulesHint =>
      'Povoliť prístup len počas nižšie naplánovaných časov. Ak nie je nastavený žiadny plán, prístup je povolený celý deň.';

  @override
  String get adminAddSchedule => 'Pridať plán';

  @override
  String get adminScheduleDay => 'Deň';

  @override
  String get adminScheduleStart => 'Začiatok';

  @override
  String get adminScheduleEnd => 'Koniec';

  @override
  String get adminDayEveryday => 'Každý deň';

  @override
  String get adminDayWeekday => 'Pracovný deň';

  @override
  String get adminDayWeekend => 'Víkend';

  @override
  String get adminDaySunday => 'Nedeľa';

  @override
  String get adminDayMonday => 'Pondelok';

  @override
  String get adminDayTuesday => 'Utorok';

  @override
  String get adminDayWednesday => 'Streda';

  @override
  String get adminDayThursday => 'Štvrtok';

  @override
  String get adminDayFriday => 'Piatok';

  @override
  String get adminDaySaturday => 'Sobota';

  @override
  String get adminAllowedTags => 'Povolené značky';

  @override
  String get adminAllowedTagsHint =>
      'Zobrazí sa iba obsah s týmito značkami. Ak chcete povoliť všetko, nechajte pole prázdne.';

  @override
  String get adminBlockedTags => 'Blokované značky';

  @override
  String get adminBlockedTagsHint =>
      'Obsah s týmito značkami bude pred týmto používateľom skrytý.';

  @override
  String get adminAddTag => 'Pridať značku';

  @override
  String get adminAuthProvider => 'Poskytovateľ overenia';

  @override
  String get adminPasswordResetProvider => 'Poskytovateľ obnovenia hesla';

  @override
  String get adminLoginAttemptsBeforeLockout =>
      'Maximálny počet neúspešných prihlásení pred zamknutím';

  @override
  String get adminLoginAttemptsHint =>
      'Nastavte 0 pre predvolenú hodnotu alebo -1 na vypnutie zamykania.';

  @override
  String get adminSyncPlayAccess => 'Prístup k SyncPlay';

  @override
  String get adminSyncPlayCreateAndJoin =>
      'Povoliť vytváranie skupín a pripájanie sa k nim';

  @override
  String get adminSyncPlayJoin => 'Povoliť pripájanie sa k skupinám';

  @override
  String get adminSyncPlayNone => 'Bez prístupu';

  @override
  String get adminContentDeletionFolders => 'Povoliť odstraňovanie obsahu z';

  @override
  String get adminResetPasswordWarning =>
      'Týmto sa heslo odstráni. Používateľ sa bude môcť prihlásiť bez hesla.';

  @override
  String adminServerReturnedHttp(int status) {
    return 'Server vrátil HTTP $status';
  }

  @override
  String adminDeleteUserConfirm(String name) {
    return 'Naozaj chcete odstrániť používateľa $name?';
  }

  @override
  String adminUserDeleted(String name) {
    return 'Používateľ „$name“ bol odstránený';
  }

  @override
  String adminUserDeleteFailed(String error) {
    return 'Nepodarilo sa odstrániť používateľa: $error';
  }

  @override
  String get adminCreateApiKey => 'Vytvorte kľúč API';

  @override
  String get adminAppName => 'Názov aplikácie';

  @override
  String get adminApiKeyCreated => 'Kľúč API bol vytvorený';

  @override
  String get adminApiKeyCreatedNoToken =>
      'Kľúč bol úspešne vytvorený. Server nevrátil token. Skontrolujte kľúče API servera.';

  @override
  String get adminKeyCopied => 'Kľúč bol skopírovaný do schránky';

  @override
  String adminApiKeyCreateFailed(String error) {
    return 'Nepodarilo sa vytvoriť kľúč: $error';
  }

  @override
  String get adminKeyTokenMissing => 'V odpovedi servera chýba kľúčový token';

  @override
  String get adminRevokeApiKey => 'Odvolať kľúč API';

  @override
  String adminRevokeKeyConfirm(String name) {
    return 'Odvolať kľúč pre $name?';
  }

  @override
  String get adminApiKeyRevoked => 'Kľúč API bol odvolaný';

  @override
  String adminApiKeyRevokeFailed(String error) {
    return 'Nepodarilo sa odvolať kľúč: $error';
  }

  @override
  String get adminApiKeysLoadFailed => 'Nepodarilo sa načítať kľúče API';

  @override
  String get adminApiKeysTitle => 'API kľúče';

  @override
  String get adminCreateKey => 'Vytvoriť kľúč';

  @override
  String get adminNoApiKeys => 'Nenašli sa žiadne kľúče API';

  @override
  String get adminUnknownApp => 'Neznáma aplikácia';

  @override
  String adminApiKeyTokenCreated(String token, String created) {
    return 'Token: $token\\nVytvorené: $created';
  }

  @override
  String get adminBackupOptionsTitle => 'Vytvoriť zálohu';

  @override
  String get adminBackupDatabase => 'Databáza';

  @override
  String get adminBackupDatabaseAlways => 'Vždy zahrnuté';

  @override
  String get adminBackupMetadata => 'Metadáta';

  @override
  String get adminBackupSubtitles => 'Titulky';

  @override
  String get adminBackupTrickplay => 'Obrázky trickplay';

  @override
  String get adminCreatingBackup => 'Vytvára sa záloha...';

  @override
  String get adminBackupCreated => 'Záloha bola úspešne vytvorená';

  @override
  String adminBackupCreateFailed(String error) {
    return 'Nepodarilo sa vytvoriť zálohu: $error';
  }

  @override
  String get adminBackupPathMissing => 'V odpovedi servera chýba záložná cesta';

  @override
  String adminBackupManifest(String name) {
    return 'Manifest: $name';
  }

  @override
  String adminManifestLoadFailed(String error) {
    return 'Nepodarilo sa načítať manifest: $error';
  }

  @override
  String get adminConfirmRestore => 'Potvrďte obnovenie';

  @override
  String get adminRestoringBackup => 'Obnovuje sa záloha...';

  @override
  String adminRestoreFailed(String error) {
    return 'Nepodarilo sa obnoviť zálohu: $error';
  }

  @override
  String get adminBackupsLoadFailed => 'Nepodarilo sa načítať zálohy';

  @override
  String get adminCreateBackup => 'Vytvoriť zálohu';

  @override
  String get adminNoBackups => 'Nenašli sa žiadne zálohy';

  @override
  String get adminViewDetails => 'Zobraziť podrobnosti';

  @override
  String get restore => 'Obnoviť';

  @override
  String get adminLogsLoadFailed => 'Nepodarilo sa načítať denníky servera';

  @override
  String get adminNoLogFiles => 'Nenašli sa žiadne protokolové súbory';

  @override
  String get adminLogCopied => 'Denník bol skopírovaný do schránky';

  @override
  String get adminSaveLogFile => 'Uložiť súbor denníka';

  @override
  String adminSavedTo(String path) {
    return 'Uložené do $path';
  }

  @override
  String adminFileSaveFailed(String error) {
    return 'Nepodarilo sa uložiť súbor: $error';
  }

  @override
  String adminLogFileLoadFailed(String fileName) {
    return 'Nepodarilo sa načítať $fileName';
  }

  @override
  String get adminSearchInLog => 'Hľadaj v denníku';

  @override
  String get adminNoMatchingLines => 'Žiadne zodpovedajúce riadky';

  @override
  String adminTasksLoadFailed(String error) {
    return 'Nepodarilo sa načítať úlohy: $error';
  }

  @override
  String get adminNoScheduledTasks => 'Nenašli sa žiadne naplánované úlohy';

  @override
  String get adminNoTasksMatchFilter =>
      'Aktuálnemu filtru nezodpovedajú žiadne úlohy';

  @override
  String adminTaskStartFailed(String error) {
    return 'Nepodarilo sa spustiť úlohu: $error';
  }

  @override
  String adminTaskStopFailed(String error) {
    return 'Nepodarilo sa zastaviť úlohu: $error';
  }

  @override
  String adminTaskLoadFailed(String error) {
    return 'Nepodarilo sa načítať úlohu: $error';
  }

  @override
  String get adminRunNow => 'Spustiť teraz';

  @override
  String adminTriggerRemoveFailed(String error) {
    return 'Nepodarilo sa odstrániť spúšťač: $error';
  }

  @override
  String adminTriggerAddFailed(String error) {
    return 'Nepodarilo sa pridať spúšťač: $error';
  }

  @override
  String get adminLastExecution => 'Posledná poprava';

  @override
  String get adminTriggers => 'Spúšťače';

  @override
  String get adminAddTrigger => 'Pridať spúšťač';

  @override
  String get adminNoTriggers => 'Nie sú nakonfigurované žiadne spúšťače';

  @override
  String get adminTriggerType => 'Typ spúšťača';

  @override
  String get adminNoLimit => 'Bez obmedzenia';

  @override
  String adminHours(String hours) {
    return '$hours hod.';
  }

  @override
  String get adminDayOfWeek => 'Deň v týždni';

  @override
  String get adminSearchPlugins => 'Hľadať doplnky...';

  @override
  String adminPluginToggleFailed(String error) {
    return 'Nepodarilo sa prepnúť plugin: $error';
  }

  @override
  String get adminUninstallPlugin => 'Odinštalovať doplnok';

  @override
  String adminUninstallPluginConfirm(String name) {
    return 'Naozaj chcete odinštalovať „$name“?';
  }

  @override
  String adminPluginUninstallFailed(String error) {
    return 'Nepodarilo sa odinštalovať plugin: $error';
  }

  @override
  String adminPackageInstallFailed(String error) {
    return 'Nepodarilo sa nainštalovať balík: $error';
  }

  @override
  String adminPluginUpdateFailed(String error) {
    return 'Nepodarilo sa nainštalovať aktualizáciu: $error';
  }

  @override
  String adminPluginsLoadFailed(String error) {
    return 'Nepodarilo sa načítať pluginy: $error';
  }

  @override
  String get adminNoPluginsMatchSearch =>
      'Vášmu vyhľadávaniu nezodpovedajú žiadne doplnky';

  @override
  String get adminNoPluginsInstalled => 'Nie sú nainštalované žiadne doplnky';

  @override
  String adminInstallUpdate(String version) {
    return 'Nainštalovať aktualizáciu (v$version)';
  }

  @override
  String adminCatalogLoadFailed(String error) {
    return 'Nepodarilo sa načítať katalóg: $error';
  }

  @override
  String get adminNoPackagesMatchSearch =>
      'Vášmu vyhľadávaniu nezodpovedajú žiadne balíky';

  @override
  String get adminNoPackagesAvailable => 'Nie sú k dispozícii žiadne balíčky';

  @override
  String get adminExperimentalIntegration => 'Experimentálna integrácia';

  @override
  String get adminExperimentalWarning =>
      'Integrácia nastavení pluginu je stále experimentálna. Niektoré stránky s nastaveniami sa nemusia vykresliť správne.';

  @override
  String get continueAction => 'Pokračovať';

  @override
  String adminPluginRemoveAfterRestart(String name) {
    return '„$name“ bude odstránený po reštarte servera';
  }

  @override
  String adminUninstallFailed(String error) {
    return 'Nepodarilo sa odinštalovať: $error';
  }

  @override
  String adminPluginUpdating(String name, String version) {
    return 'Aktualizuje sa „$name“ na v$version...';
  }

  @override
  String adminPluginLoadFailed(String error) {
    return 'Nepodarilo sa načítať plugin: $error';
  }

  @override
  String get adminPluginNotFound => 'Doplnok sa nenašiel';

  @override
  String adminPluginVersion(String version) {
    return 'Verzia $version';
  }

  @override
  String get adminEnablePlugin => 'Povoliť doplnok';

  @override
  String get adminPluginSettingsPage => 'Stránka s nastaveniami pluginu';

  @override
  String get adminRevisionHistory => 'História revízií';

  @override
  String get adminNoChangelog => 'Nie je k dispozícii žiadny zoznam zmien.';

  @override
  String get adminRemoveRepository => 'Odstrániť úložisko';

  @override
  String adminRemoveRepositoryConfirm(String name) {
    return 'Naozaj chcete odstrániť „$name“?';
  }

  @override
  String adminRepositoriesSaveFailed(String error) {
    return 'Nepodarilo sa uložiť repozitáre: $error';
  }

  @override
  String adminRepositoriesLoadFailed(String error) {
    return 'Nepodarilo sa načítať repozitáre: $error';
  }

  @override
  String get adminRepositoryNameHint => 'napr. Jellyfin Stabilné';

  @override
  String get adminRepositoryUrl => 'Adresa URL úložiska';

  @override
  String get adminAddEntry => 'Pridať záznam';

  @override
  String get adminInvalidUrl => 'Neplatná adresa URL';

  @override
  String adminPluginSettingsLoadFailed(String error) {
    return 'Nepodarilo sa načítať nastavenia pluginu: $error';
  }

  @override
  String adminCouldNotOpenUrl(String uri) {
    return 'Nepodarilo sa otvoriť $uri';
  }

  @override
  String get adminOpenInBrowser => 'Otvoriť v prehliadači';

  @override
  String get adminOpenExternally => 'Otvorte zvonka';

  @override
  String get adminGeneralSettings => 'Všeobecné nastavenia';

  @override
  String get adminServerName => 'Názov servera';

  @override
  String get adminPreferredMetadataCountry => 'Preferovaná krajina metadát';

  @override
  String get adminCachePath => 'Cesta vyrovnávacej pamäte';

  @override
  String get adminMetadataPath => 'Cesta metadát';

  @override
  String get adminLibraryScanConcurrency => 'Súbežnosť skenovania knižnice';

  @override
  String get adminParallelImageEncodingLimit =>
      'Limit paralelného kódovania obrázkov';

  @override
  String get adminSlowResponseThreshold => 'Prah pomalej odozvy (ms)';

  @override
  String get adminBrandingLoadFailed =>
      'Nepodarilo sa načítať nastavenia značky';

  @override
  String get adminLoginDisclaimer => 'Vylúčenie zodpovednosti pri prihlásení';

  @override
  String get adminLoginDisclaimerHint =>
      'HTML zobrazené pod prihlasovacím formulárom';

  @override
  String get adminCustomCss => 'Vlastné CSS';

  @override
  String get adminCustomCssHint => 'Vlastné CSS aplikované na webové rozhranie';

  @override
  String get adminEnableSplashScreen => 'Povoliť úvodnú obrazovku';

  @override
  String get adminStreamingLoadFailed =>
      'Nepodarilo sa načítať nastavenia streamovania';

  @override
  String get adminStreamingDescription =>
      'Nastavte globálne limity prenosovej rýchlosti pre vzdialené pripojenia.';

  @override
  String get adminRemoteBitrateLimitMbps =>
      'Limit bitovej rýchlosti vzdialeného klienta (Mbps)';

  @override
  String get adminLeaveEmptyForUnlimited =>
      'Nechajte prázdne alebo 0 pre neobmedzené';

  @override
  String get adminPlaybackLoadFailed =>
      'Nepodarilo sa načítať nastavenia prehrávania';

  @override
  String get adminHardwareAcceleration => 'Hardvérová akcelerácia';

  @override
  String get adminVaapiDevice => 'VA-API zariadenie';

  @override
  String get adminEnableHardwareEncoding => 'Povoliť hardvérové ​​kódovanie';

  @override
  String get adminEnableHardwareDecoding =>
      'Povoliť hardvérové ​​dekódovanie pre:';

  @override
  String get adminEncodingThreads => 'Kódovanie vlákien';

  @override
  String get adminAutomatic => '0 = automaticky';

  @override
  String get adminTranscodingTempPath => 'Tempová cesta prekódovania';

  @override
  String get adminEnableFallbackFont => 'Povoliť záložné písmo';

  @override
  String get adminFallbackFontPath => 'Cesta náhradného písma';

  @override
  String get adminAllowSegmentDeletion => 'Povoliť vymazanie segmentu';

  @override
  String get adminSegmentKeepSeconds => 'Zachovanie segmentu (v sekundách)';

  @override
  String get adminThrottleBuffering => 'Tlmenie škrtiacej klapky';

  @override
  String get adminTrickplayLoadFailed =>
      'Nepodarilo sa načítať nastavenia trickplay';

  @override
  String get adminEnableHardwareAcceleration =>
      'Povoliť hardvérovú akceleráciu';

  @override
  String get adminEnableKeyFrameExtraction =>
      'Povoliť iba extrakciu kľúčového rámca';

  @override
  String get adminKeyFrameSubtitle => 'Rýchlejšie, ale s nižšou presnosťou';

  @override
  String get adminScanBehavior => 'Správanie pri skenovaní';

  @override
  String get adminProcessPriority => 'Priorita procesu';

  @override
  String get adminImageSettings => 'Nastavenia obrazu';

  @override
  String get adminIntervalMs => 'Interval (ms)';

  @override
  String get adminCaptureFrameSubtitle => 'Ako často snímať snímky';

  @override
  String get adminWidthResolutions => 'Rozlíšenia šírky';

  @override
  String get adminTileWidth => 'Šírka dlaždice';

  @override
  String get adminTileHeight => 'Výška dlaždice';

  @override
  String get adminQualitySubtitle =>
      'Nižšie hodnoty = lepšia kvalita, väčšie súbory';

  @override
  String get adminProcessThreads => 'Procesné vlákna';

  @override
  String get adminResumeLoadFailed =>
      'Nepodarilo sa načítať nastavenia obnovenia';

  @override
  String get adminResumeDescription =>
      'Nakonfigurujte, kedy má byť obsah označený ako čiastočne prehratý alebo úplne prehraný.';

  @override
  String get adminMinResumePercentage => 'Minimálne percento obnovenia';

  @override
  String get adminMinResumeSubtitle =>
      'Ak chcete uložiť postup, obsah sa musí prehrať po tomto percente';

  @override
  String get adminMaxResumePercentage => 'Maximálne percento obnovenia';

  @override
  String get adminMaxResumeSubtitle =>
      'Po tomto percente sa obsah považuje za úplne prehratý';

  @override
  String get adminMinResumeDuration => 'Minimálne trvanie obnovenia (sekundy)';

  @override
  String get adminMinResumeDurationSubtitle =>
      'Položky kratšie ako toto nie je možné obnoviť';

  @override
  String get adminMinAudiobookResume =>
      'Minimálne percento obnovenia audioknihy';

  @override
  String get adminMaxAudiobookResume =>
      'Maximálne percento obnovenia audioknihy';

  @override
  String get adminNetworkingLoadFailed =>
      'Nepodarilo sa načítať nastavenia siete';

  @override
  String get adminNetworkingWarning =>
      'Zmeny nastavení siete môžu vyžadovať reštart servera.';

  @override
  String get adminEnableRemoteAccess => 'Povoliť vzdialený prístup';

  @override
  String get ports => 'Porty';

  @override
  String get adminHttpPort => 'Port HTTP';

  @override
  String get adminHttpsPort => 'Port HTTPS';

  @override
  String get adminPublicHttpsPort => 'Verejný port HTTPS';

  @override
  String get adminBaseUrl => 'Základná adresa URL';

  @override
  String get adminBaseUrlHint => 'napr. /jellyfin';

  @override
  String get https => 'HTTPS';

  @override
  String get adminEnableHttps => 'Povoliť HTTPS';

  @override
  String get adminLocalNetwork => 'Lokálna sieť';

  @override
  String get adminLocalNetworkAddresses => 'Lokálne sieťové adresy';

  @override
  String get adminKnownProxies => 'Známe proxy';

  @override
  String get adminRemoteIpFilter => 'Vzdialený filter IP';

  @override
  String get adminRemoteIpFilterEntries => 'Vzdialený IP filter';

  @override
  String get adminCertificatePath => 'Cesta k certifikátu';

  @override
  String get whitelist => 'Zoznam povolených';

  @override
  String get blacklist => 'Čierna listina';

  @override
  String get notSet => 'Nie je nastavené';

  @override
  String adminMetadataLoadFailed(String error) {
    return 'Nepodarilo sa načítať metadáta: $error';
  }

  @override
  String get adminRefreshMetadata => 'Obnoviť metadáta';

  @override
  String get recursive => 'Rekurzívne';

  @override
  String get adminReplaceAllMetadata => 'Nahradiť všetky metadáta';

  @override
  String get adminMetadataRefreshRequested => 'Požaduje sa obnovenie metadát';

  @override
  String adminMetadataRefreshFailed(String error) {
    return 'Nepodarilo sa obnoviť metadáta: $error';
  }

  @override
  String get adminNoRemoteMatches => 'Nenašli sa žiadne vzdialené zhody';

  @override
  String get adminRemoteResults => 'Vzdialené výsledky';

  @override
  String get adminRemoteMetadataApplied => 'Použili sa vzdialené metadáta';

  @override
  String adminRemoteSearchFailed(String error) {
    return 'Vzdialené vyhľadávanie zlyhalo: $error';
  }

  @override
  String get adminUpdateContentType => 'Aktualizovať typ obsahu';

  @override
  String get adminContentType => 'Typ obsahu';

  @override
  String get adminContentTypeUpdated => 'Typ obsahu bol aktualizovaný';

  @override
  String adminContentTypeUpdateFailed(String error) {
    return 'Nepodarilo sa aktualizovať typ obsahu: $error';
  }

  @override
  String get adminMetadataEditorLoadFailed =>
      'Nepodarilo sa načítať editor metadát';

  @override
  String get adminNoPeopleEntries => 'Žiadne záznamy ľudí';

  @override
  String get adminNoExternalIds =>
      'Nie sú k dispozícii žiadne externé identifikátory';

  @override
  String adminImageUpdated(String imageType) {
    return 'Obrázok $imageType bol aktualizovaný';
  }

  @override
  String adminImageDownloadFailed(String error) {
    return 'Nepodarilo sa stiahnuť obrázok: $error';
  }

  @override
  String get adminUnsupportedImageFormat => 'Nepodporovaný formát obrázka';

  @override
  String get adminImageReadFailed => 'Nepodarilo sa prečítať vybratý obrázok';

  @override
  String adminImageUploaded(String imageType) {
    return 'Obrázok $imageType bol nahraný';
  }

  @override
  String adminImageUploadFailed(String error) {
    return 'Nepodarilo sa nahrať obrázok: $error';
  }

  @override
  String adminDeleteImage(String imageType) {
    return 'Odstrániť obrázok $imageType';
  }

  @override
  String adminImageDeleted(String imageType) {
    return 'Obrázok $imageType bol odstránený';
  }

  @override
  String adminImageDeleteFailed(String error) {
    return 'Nepodarilo sa odstrániť obrázok: $error';
  }

  @override
  String get adminAllProviders => 'Všetci poskytovatelia';

  @override
  String get adminNoRemoteImages => 'Nenašli sa žiadne vzdialené obrázky';

  @override
  String adminTunerDiscoveryFailed(String error) {
    return 'Vyhľadávanie tunerov zlyhalo: $error';
  }

  @override
  String get adminTunerTypeM3u => 'Tuner M3U';

  @override
  String get adminTunerTypeHdHomerun => 'HDHomeRun';

  @override
  String get adminTunerFileOrUrl => 'Súbor alebo URL';

  @override
  String get adminTunerIpAddress => 'IP adresa tunera';

  @override
  String get adminTunerFriendlyName => 'Zrozumiteľný názov';

  @override
  String get adminTunerUserAgent => 'User agent';

  @override
  String get adminTunerCount => 'Limit súčasných pripojení';

  @override
  String get adminTunerCountHelp =>
      'Maximálny počet streamov, ktoré tuner naraz povolí. Nastavením na 0 zrušíte obmedzenie.';

  @override
  String get adminTunerFallbackBitrate =>
      'Záložný maximálny bitový tok streamovania';

  @override
  String get adminTunerImportFavoritesOnly => 'Importovať iba obľúbené kanály';

  @override
  String get adminTunerAllowHwTranscoding => 'Povoliť hardvérové prekódovanie';

  @override
  String get adminTunerAllowFmp4 => 'Povoliť prekódovací kontajner fMP4';

  @override
  String get adminTunerAllowStreamSharing => 'Povoliť zdieľanie streamov';

  @override
  String get adminTunerEnableStreamLooping => 'Zapnúť opakovanie streamu';

  @override
  String get adminTunerIgnoreDts => 'Ignorovať DTS';

  @override
  String get adminTunerReadAtNativeFramerate =>
      'Čítať vstup v natívnej snímkovej frekvencii';

  @override
  String get adminProviderXmltv => 'XMLTV';

  @override
  String get adminProviderSchedulesDirect => 'Schedules Direct';

  @override
  String get adminXmltvPath => 'Súbor alebo URL';

  @override
  String get adminXmltvMoviePrefix => 'Predpona filmov';

  @override
  String get adminXmltvMovieCategories => 'Kategórie filmov';

  @override
  String get adminXmltvCategoriesHelp =>
      'Viacero kategórií oddeľte zvislou čiarou.';

  @override
  String get adminXmltvKidsCategories => 'Kategórie pre deti';

  @override
  String get adminXmltvNewsCategories => 'Kategórie správ';

  @override
  String get adminXmltvSportsCategories => 'Kategórie športu';

  @override
  String get adminSdUsername => 'Používateľské meno';

  @override
  String get adminSdPassword => 'Heslo';

  @override
  String get adminSdCountry => 'Krajina';

  @override
  String get adminSdCountrySelect => 'Vyberte krajinu';

  @override
  String get adminSdPostalCode => 'PSČ';

  @override
  String get adminEnableAllTuners => 'Zapnúť všetky tunery';

  @override
  String adminTunerRemoveFailed(String error) {
    return 'Nepodarilo sa odstrániť tuner: $error';
  }

  @override
  String adminProviderRemoveFailed(String error) {
    return 'Nepodarilo sa odstrániť poskytovateľa: $error';
  }

  @override
  String get adminSeriesRecordingPath => 'Cesta záznamu série';

  @override
  String get adminMovieRecordingPath => 'Cesta na nahrávanie filmov';

  @override
  String get adminGuideDaysAuto => 'Automaticky';

  @override
  String get adminRecordingPostProcessor =>
      'Cesta k aplikácii na dodatočné spracovanie';

  @override
  String get adminRecordingPostProcessorArgs =>
      'Argumenty dodatočného spracovania';

  @override
  String get adminSaveRecordingNfo => 'Ukladať metadáta NFO nahrávok';

  @override
  String get adminSaveRecordingImages => 'Ukladať obrázky nahrávok';

  @override
  String get adminLiveTvSectionPaths => 'Cesty nahrávok';

  @override
  String get adminLiveTvSectionPostProcessing => 'Dodatočné spracovanie';

  @override
  String adminSettingsSaveFailed(String error) {
    return 'Nepodarilo sa uložiť nastavenia: $error';
  }

  @override
  String get adminLiveTvLoadFailed => 'Nepodarilo sa načítať správu Live TV';

  @override
  String get adminTunerDevices => 'Tunerové zariadenia';

  @override
  String get adminNoTunerHosts =>
      'Nie sú nakonfigurovaní žiadni hostitelia tunera';

  @override
  String get adminGuideProviders => 'Poskytovatelia sprievodcov';

  @override
  String get adminGuideRefreshStarted => 'Obnova údajov programu sa spustila';

  @override
  String get adminGuideRefreshUnavailable =>
      'Úloha obnovy programu nie je na tomto serveri dostupná.';

  @override
  String get adminNoListingProviders =>
      'Nie sú nakonfigurovaní žiadni poskytovatelia záznamov';

  @override
  String get adminSettingsSaved => 'Nastavenia boli uložené';

  @override
  String get adminBackupsNotAvailable =>
      'Na tejto zostave servera nie sú k dispozícii zálohy.';

  @override
  String get adminRestoreWarning1 =>
      'Obnovenie nahradí VŠETKY aktuálne údaje servera záložnými údajmi.';

  @override
  String get adminRestoreWarning2 =>
      'Aktuálne nastavenia servera, používatelia a údaje knižnice budú prepísané.';

  @override
  String get adminRestoreWarning3 => 'Server sa po obnovení reštartuje.';

  @override
  String adminRestoreConfirmMessage(String name) {
    return 'Obnoviť zálohu $name teraz?';
  }

  @override
  String get adminBackupsTitle => 'Zálohy';

  @override
  String get adminUnknownDate => 'Neznámy dátum';

  @override
  String get adminUnnamedBackup => 'Nepomenovaná záloha';

  @override
  String get adminApply => 'Použiť';

  @override
  String get adminLogsTitle => 'Denníky servera';

  @override
  String get adminLogsNewestFirst => 'Najnovšie prvé';

  @override
  String get adminLogsOldestFirst => 'Najstaršia prvá';

  @override
  String get adminLogsJustNow => 'Práve teraz';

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
    return 'Nepodarilo sa načítať $fileName';
  }

  @override
  String adminLogViewerMatches(int count) {
    return '$count zhôd';
  }

  @override
  String get adminLogViewerNoMatches => 'Žiadne zodpovedajúce riadky';

  @override
  String get adminMetadataEditorTitle => 'Editor metadát';

  @override
  String get adminMetadataIdentify => 'Identifikovať';

  @override
  String get adminMetadataType => 'Typ';

  @override
  String get adminMetadataDetails => 'Podrobnosti';

  @override
  String get adminMetadataExternalIds => 'Externé ID';

  @override
  String get adminMetadataImages => 'Obrázky';

  @override
  String get adminMetadataFieldTitle => 'Názov';

  @override
  String get adminMetadataFieldSortTitle => 'Zoradiť názov';

  @override
  String get adminMetadataFieldOriginalTitle => 'Pôvodný názov';

  @override
  String get adminMetadataFieldPremiereDate => 'Dátum premiéry (RRRR-MM-DD)';

  @override
  String get adminMetadataFieldEndDate => 'Dátum ukončenia (RRRR-MM-DD)';

  @override
  String get adminMetadataFieldProductionYear => 'Rok výroby';

  @override
  String get adminMetadataFieldOfficialRating => 'Oficiálne hodnotenie';

  @override
  String get adminMetadataFieldCommunityRating => 'Hodnotenie komunity';

  @override
  String get adminMetadataFieldCriticRating => 'Kritické hodnotenie';

  @override
  String get adminMetadataFieldCustomRating => 'Custom rating';

  @override
  String get adminMetadataFieldTagline => 'slogan';

  @override
  String get adminMetadataFieldOverview => 'Prehľad';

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
  String get adminMetadataDisplayOrderTv => 'TV';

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
  String get adminMetadataLockFieldName => 'Meno';

  @override
  String get adminMetadataLockFieldOverview => 'Prehľad';

  @override
  String get adminMetadataLockFieldGenres => 'Žánre';

  @override
  String get adminMetadataLockFieldOfficialRating => 'Parental rating';

  @override
  String get adminMetadataLockFieldCast => 'Osoby';

  @override
  String get adminMetadataLockFieldProductionLocations =>
      'Production locations';

  @override
  String get adminMetadataLockFieldBirthLocation => 'Birth location';

  @override
  String get adminMetadataLockFieldRuntime => 'Dĺžka';

  @override
  String get adminMetadataLockFieldStudios => 'Štúdiá';

  @override
  String get adminMetadataLockFieldTags => 'Tagy';

  @override
  String get adminMetadataGenres => 'Žánre';

  @override
  String get adminMetadataTags => 'Tagy';

  @override
  String get adminMetadataStudios => 'Štúdiá';

  @override
  String get adminMetadataPeople => 'Ľudia';

  @override
  String get adminMetadataAddGenre => 'Pridajte žáner';

  @override
  String get adminMetadataAddTag => 'Pridať značku';

  @override
  String get adminMetadataAddStudio => 'Pridať štúdio';

  @override
  String get adminMetadataAddPerson => 'Pridať osobu';

  @override
  String get adminMetadataEditPerson => 'Upraviť osobu';

  @override
  String get adminMetadataRole => 'Rola';

  @override
  String get adminMetadataImagePrimary => 'Primárne';

  @override
  String get adminMetadataImageBackdrop => 'Pozadie';

  @override
  String get adminMetadataImageLogo => 'Logo';

  @override
  String get adminMetadataImageBanner => 'Banner';

  @override
  String get adminMetadataImageThumb => 'Palec';

  @override
  String get adminMetadataProvider => 'Poskytovateľ';

  @override
  String adminMetadataImageUpdated(String imageType) {
    return 'Obrázok $imageType bol aktualizovaný';
  }

  @override
  String adminMetadataImageUploaded(String imageType) {
    return 'Obrázok $imageType bol nahraný';
  }

  @override
  String adminMetadataImageDeleted(String imageType) {
    return 'Obrázok $imageType bol odstránený';
  }

  @override
  String adminMetadataImageDownloadFailed(String error) {
    return 'Nepodarilo sa stiahnuť obrázok: $error';
  }

  @override
  String get adminMetadataImageReadFailed =>
      'Nepodarilo sa prečítať vybratý obrázok';

  @override
  String adminMetadataImageUploadFailed(String error) {
    return 'Nepodarilo sa nahrať obrázok: $error';
  }

  @override
  String adminMetadataDeleteImageTitle(String imageType) {
    return 'Odstrániť obrázok $imageType';
  }

  @override
  String get adminMetadataDeleteImageContent =>
      'Týmto sa z položky odstráni aktuálny obrázok.';

  @override
  String adminMetadataImageDeleteFailed(String error) {
    return 'Nepodarilo sa odstrániť obrázok: $error';
  }

  @override
  String adminMetadataChooseImage(String imageType) {
    return 'Vybrať obrázok $imageType';
  }

  @override
  String get adminMetadataUpload => 'Nahrať';

  @override
  String get adminMetadataUpdate => 'Aktualizovať';

  @override
  String get adminMetadataRemoteImage => 'Vzdialený obraz';

  @override
  String get adminPluginsInstalled => 'Nainštalované';

  @override
  String get adminPluginsCatalog => 'Katalóg';

  @override
  String get adminPluginsActive => 'Aktívne';

  @override
  String get adminPluginsRestart => 'Reštartujte';

  @override
  String get adminPluginsRestartRequired => 'Restart required';

  @override
  String get adminPluginsNoSearchResults =>
      'Vášmu vyhľadávaniu nezodpovedajú žiadne doplnky';

  @override
  String get adminPluginsNoneInstalled => 'Nie sú nainštalované žiadne doplnky';

  @override
  String get adminPluginsNoneActive => 'No active plugins';

  @override
  String get adminPluginsNoneRequireRestart =>
      'No plugins require a server restart';

  @override
  String adminPluginsUpdateAvailable(String version) {
    return 'Dostupná aktualizácia: v$version';
  }

  @override
  String get adminPluginsUpdateAvailableGeneric =>
      'K dispozícii je aktualizácia';

  @override
  String get adminPluginsPendingRemoval => 'Čaká sa na odstránenie po reštarte';

  @override
  String get adminPluginsChangesPending => 'Zmeny čakajúce na reštart';

  @override
  String get adminPluginsEnable => 'Povoliť';

  @override
  String get adminPluginsDisable => 'Zakázať';

  @override
  String get adminPluginsInstallUpdate => 'Nainštalujte aktualizáciu';

  @override
  String adminPluginsInstallUpdateVersioned(String version) {
    return 'Nainštalovať aktualizáciu (v$version)';
  }

  @override
  String get adminPluginsCatalogNoSearchResults =>
      'Vášmu vyhľadávaniu nezodpovedajú žiadne balíky';

  @override
  String get adminPluginsCatalogEmpty => 'Nie sú k dispozícii žiadne balíčky';

  @override
  String adminPluginsInstalling(String name) {
    return 'Inštaluje sa „$name“...';
  }

  @override
  String get adminPluginDetailExperimental => 'Experimentálna integrácia';

  @override
  String get adminPluginDetailExperimentalContent =>
      'Integrácia nastavení pluginu je stále experimentálna. Niektoré polia alebo rozloženia sa ešte nemusia správne vykresliť.';

  @override
  String get adminPluginDetailToggle404 =>
      'Doplnok sa nepodarilo prepnúť. Server nemohol nájsť túto verziu doplnku. Skúste obnoviť doplnky a potom to skúste znova.';

  @override
  String get adminPluginDetailToggleDioError =>
      'Doplnok sa nepodarilo prepnúť. Podrobnosti nájdete v protokoloch servera.';

  @override
  String adminPluginDetailSettingsTitle(String name) {
    return 'Nastavenia $name';
  }

  @override
  String get adminPluginDetailDetails => 'Podrobnosti';

  @override
  String get adminPluginDetailDeveloper => 'Vývojár';

  @override
  String get adminPluginDetailRepository => 'Úložisko';

  @override
  String get adminPluginDetailBundled => 'Zbalený';

  @override
  String get adminPluginDetailEnablePlugin => 'Povoliť doplnok';

  @override
  String get adminPluginDetailRestartRequired =>
      'Aby sa zmeny prejavili, je potrebný reštart servera.';

  @override
  String get adminPluginDetailRemovalPending =>
      'Tento plugin bude odstránený po reštarte servera.';

  @override
  String get adminPluginDetailMalfunctioned =>
      'Tento doplnok nefunguje správne a nemusí fungovať správne.';

  @override
  String get adminPluginDetailNotSupported =>
      'Tento plugin nie je podporovaný aktuálnou verziou servera.';

  @override
  String get adminPluginDetailSuperseded =>
      'Tento doplnok bol nahradený novšou verziou.';

  @override
  String adminReposLoadFailed(String error) {
    return 'Nepodarilo sa načítať repozitáre: $error';
  }

  @override
  String get adminReposRemoveTitle => 'Odstrániť úložisko';

  @override
  String adminReposRemoveConfirm(String name) {
    return 'Naozaj chcete odstrániť „$name“?';
  }

  @override
  String get adminReposRemove => 'Odstrániť';

  @override
  String adminReposSaveFailed(String error) {
    return 'Nepodarilo sa uložiť repozitáre: $error';
  }

  @override
  String get adminReposEmpty => 'Nie sú nakonfigurované žiadne úložiská';

  @override
  String get adminReposEmptySubtitle =>
      'Pridajte úložisko na prehliadanie dostupných doplnkov';

  @override
  String get adminReposUnnamed => '(bez názvu)';

  @override
  String get adminReposEditTitle => 'Upraviť úložisko';

  @override
  String get adminReposAddTitle => 'Pridať úložisko';

  @override
  String get adminReposUrl => 'Adresa URL úložiska';

  @override
  String get adminReposNameHint => 'napr. Jellyfin Stabilné';

  @override
  String get adminPluginSettingsInvalidUrl => 'Neplatná adresa URL';

  @override
  String get adminGeneralSettingsTitle => 'Všeobecné nastavenia';

  @override
  String get adminGeneralMetadataLanguage => 'Preferovaný jazyk metadát';

  @override
  String get adminGeneralMetadataLanguageHint => 'napr. en, de, fr';

  @override
  String get adminGeneralMetadataCountry => 'Preferovaná krajina metadát';

  @override
  String get adminGeneralMetadataCountryHint => 'napr. USA, DE, FR';

  @override
  String get adminGeneralLibraryScanConcurrency =>
      'Súbežnosť skenovania knižnice';

  @override
  String get adminGeneralImageEncodingLimit =>
      'Limit paralelného kódovania obrázkov';

  @override
  String get adminUnknownError => 'Neznáma chyba';

  @override
  String get adminBrowse => 'Prehľadávať';

  @override
  String get adminCloseBrowser => 'Zatvorte prehliadač';

  @override
  String get adminNetworkingTitle => 'vytváranie sietí';

  @override
  String get adminNetworkingRestartWarning =>
      'Zmeny nastavení siete môžu vyžadovať reštart servera.';

  @override
  String get adminNetworkingEnableHttps => 'Povoliť HTTPS';

  @override
  String get adminNetworkingAddressHint => 'napr. 192.168.1.0/24';

  @override
  String get adminNetworkingKnownProxies => 'Známe proxy';

  @override
  String get adminNetworkingProxyHint => 'napr. 10.0.0.1';

  @override
  String get adminNetworkingWhitelist => 'Zoznam povolených';

  @override
  String get adminNetworkingBlacklist => 'Čierna listina';

  @override
  String get adminNetworkingAddEntry => 'Pridať záznam';

  @override
  String get adminBrandingTitle => 'Branding';

  @override
  String get adminBrandingLoginDisclaimer =>
      'Vylúčenie zodpovednosti pri prihlásení';

  @override
  String get adminBrandingLoginDisclaimerHint =>
      'HTML zobrazené pod prihlasovacím formulárom';

  @override
  String get adminBrandingCustomCss => 'Vlastné CSS';

  @override
  String get adminBrandingCustomCssHint =>
      'Vlastné CSS aplikované na webové rozhranie';

  @override
  String get adminBrandingEnableSplash => 'Povoliť úvodnú obrazovku';

  @override
  String get adminBrandingSplashUpload => 'Nahrať obrázok';

  @override
  String get adminBrandingSplashUploaded =>
      'Úvodná obrazovka bola aktualizovaná';

  @override
  String get adminBrandingSplashUploadFailed =>
      'Nepodarilo sa nahrať úvodnú obrazovku';

  @override
  String get adminBrandingSplashDeleted => 'Úvodná obrazovka bola odstránená';

  @override
  String get adminBrandingNoSplash => 'Žiadna vlastná úvodná obrazovka';

  @override
  String get adminPlaybackHwAccel => 'Hardvérová akcelerácia';

  @override
  String get adminPlaybackHwAccelLabel => 'Hardvérová akcelerácia';

  @override
  String get adminPlaybackEnableHwEncoding => 'Povoliť hardvérové ​​kódovanie';

  @override
  String get adminPlaybackQsvDevice => 'Zariadenie QSV';

  @override
  String get adminPlaybackEnhancedNvdec => 'Zapnúť vylepšený dekodér NVDEC';

  @override
  String get adminPlaybackPreferNativeDecoder =>
      'Uprednostniť natívny systémový hardvérový dekodér';

  @override
  String get adminPlaybackColorDepth10Hevc => '10-bitové dekódovanie HEVC';

  @override
  String get adminPlaybackColorDepth10Vp9 => '10-bitové dekódovanie VP9';

  @override
  String get adminPlaybackColorDepth10HevcRext =>
      '8/10-bitové dekódovanie HEVC RExt';

  @override
  String get adminPlaybackColorDepth12HevcRext =>
      '12-bitové dekódovanie HEVC RExt';

  @override
  String get adminPlaybackHwEncodingSection => 'Hardvérové kódovanie';

  @override
  String get adminPlaybackAllowHevcEncoding => 'Povoliť kódovanie HEVC';

  @override
  String get adminPlaybackAllowAv1Encoding => 'Povoliť kódovanie AV1';

  @override
  String get adminPlaybackIntelLowPowerH264 =>
      'Zapnúť nízkoenergetický kodér Intel H.264';

  @override
  String get adminPlaybackIntelLowPowerHevc =>
      'Zapnúť nízkoenergetický kodér Intel HEVC';

  @override
  String get adminPlaybackToneMapping => 'Mapovanie tónov';

  @override
  String get adminPlaybackEnableTonemapping => 'Zapnúť mapovanie tónov';

  @override
  String get adminPlaybackEnableVppTonemapping => 'Zapnúť mapovanie tónov VPP';

  @override
  String get adminPlaybackEnableVtTonemapping =>
      'Zapnúť mapovanie tónov VideoToolbox';

  @override
  String get adminPlaybackTonemappingAlgorithm => 'Algoritmus mapovania tónov';

  @override
  String get adminPlaybackTonemappingMode => 'Režim mapovania tónov';

  @override
  String get adminPlaybackTonemappingRange => 'Rozsah mapovania tónov';

  @override
  String get adminPlaybackTonemappingDesat => 'Desaturácia mapovania tónov';

  @override
  String get adminPlaybackTonemappingPeak => 'Špička mapovania tónov';

  @override
  String get adminPlaybackTonemappingParam => 'Parameter mapovania tónov';

  @override
  String get adminPlaybackVppTonemappingBrightness => 'Jas mapovania tónov VPP';

  @override
  String get adminPlaybackVppTonemappingContrast =>
      'Kontrast mapovania tónov VPP';

  @override
  String get adminPlaybackEncoderPreset => 'Predvoľba kodéra';

  @override
  String get adminPlaybackH264Crf => 'CRF kódovania H.264';

  @override
  String get adminPlaybackH265Crf => 'CRF kódovania H.265 (HEVC)';

  @override
  String get adminPlaybackDeinterlaceMethod => 'Metóda odstránenia prekladania';

  @override
  String get adminPlaybackDeinterlaceDoubleRate =>
      'Zdvojnásobiť snímkovú frekvenciu pri odstraňovaní prekladania';

  @override
  String get adminPlaybackAudioSection => 'Zvuk';

  @override
  String get adminPlaybackEnableAudioVbr => 'Zapnúť kódovanie zvuku VBR';

  @override
  String get adminPlaybackDownmixBoost => 'Zosilnenie zmiešaného zvuku';

  @override
  String get adminPlaybackDownmixAlgorithm => 'Algoritmus zmiešania do stereo';

  @override
  String get adminPlaybackMaxMuxingQueue =>
      'Maximálna veľkosť fronty multiplexovania';

  @override
  String get adminPlaybackAutoOption => 'Automaticky';

  @override
  String get adminPlaybackEncoding => 'Kódovanie';

  @override
  String get adminPlaybackEncodingThreads => 'Kódovanie vlákien';

  @override
  String get adminPlaybackFallbackFont => 'Povoliť záložné písmo';

  @override
  String get adminPlaybackFallbackFontPath => 'Cesta náhradného písma';

  @override
  String get adminPlaybackStreaming => 'Streamovanie';

  @override
  String get adminResumeVideo => 'Video';

  @override
  String get adminResumeAudiobooks => 'Audioknihy';

  @override
  String get adminStreamingBitrateLimit =>
      'Limit bitovej rýchlosti vzdialeného klienta (Mbps)';

  @override
  String get adminStreamingBitrateLimitHint =>
      'Nechajte prázdne alebo 0 pre neobmedzené';

  @override
  String get adminTrickplayHwAccel => 'Povoliť hardvérovú akceleráciu';

  @override
  String get adminTrickplayHwEncoding => 'Povoliť hardvérové ​​kódovanie';

  @override
  String get adminTrickplayKeyFrameOnly =>
      'Povoliť iba extrakciu kľúčového rámca';

  @override
  String get adminTrickplayKeyFrameOnlySubtitle =>
      'Rýchlejšie, ale s nižšou presnosťou';

  @override
  String get adminTrickplayNonBlocking => 'Neblokovanie';

  @override
  String get adminTrickplayBlocking => 'Blokovanie';

  @override
  String get adminTrickplayPriorityHigh => 'Vysoká';

  @override
  String get adminTrickplayPriorityAboveNormal => 'Nad normálom';

  @override
  String get adminTrickplayPriorityNormal => 'Normálne';

  @override
  String get adminTrickplayPriorityBelowNormal => 'Pod normálnou hodnotou';

  @override
  String get adminTrickplayPriorityIdle => 'Nečinný';

  @override
  String get adminTrickplayImageSettings => 'Nastavenia obrazu';

  @override
  String get adminTrickplayInterval => 'Interval (ms)';

  @override
  String get adminTrickplayIntervalSubtitle => 'Ako často snímať snímky';

  @override
  String get adminTrickplayWidthResolutionsHint =>
      'Šírka pixelov oddelená čiarkami (napr. 320)';

  @override
  String get adminTrickplayQuality => 'Kvalita';

  @override
  String get adminTrickplayQScale => 'Stupnica kvality';

  @override
  String get adminTrickplayQScaleSubtitle =>
      'Nižšie hodnoty = lepšia kvalita, väčšie súbory';

  @override
  String get adminTrickplayJpegQuality => 'kvalita JPEG';

  @override
  String get adminTrickplayProcessing => 'Spracovanie';

  @override
  String get adminTasksEmpty => 'Nenašli sa žiadne naplánované úlohy';

  @override
  String get adminTasksNoFilterMatch =>
      'Aktuálnemu filtru nezodpovedajú žiadne úlohy';

  @override
  String get adminTaskCancelling => 'Prebieha rušenie...';

  @override
  String get adminTaskRunning => 'Beží...';

  @override
  String get adminTaskNeverRun => 'Nikdy neutekaj';

  @override
  String get adminTaskStop => 'Zastaviť';

  @override
  String get adminRunningTasks => 'Spustené úlohy';

  @override
  String get adminTaskRun => 'Bežať';

  @override
  String get adminTaskDetailLastExecution => 'Posledná poprava';

  @override
  String get adminTaskDetailStarted => 'Začaté';

  @override
  String get adminTaskDetailEnded => 'Ukončené';

  @override
  String get adminTaskDetailDuration => 'Trvanie';

  @override
  String get adminTaskDetailErrorLabel => 'Chyba:';

  @override
  String adminTaskTriggerDaily(String time) {
    return 'Denne o $time';
  }

  @override
  String adminTaskTriggerWeekly(String day, String time) {
    return 'Každý $day o $time';
  }

  @override
  String get adminTaskTriggerStartup => 'Pri spustení aplikácie';

  @override
  String get adminTaskTriggerTypeDaily => 'Denne';

  @override
  String get adminTaskTriggerTypeWeekly => 'Týždenne';

  @override
  String get adminTaskTriggerTypeInterval => 'V intervale';

  @override
  String get adminTaskTriggerIntervalLabel => 'Interval';

  @override
  String get adminTaskTriggerEveryHour => 'Každú hodinu';

  @override
  String adminTaskTriggerHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hodín',
      many: '$count hodiny',
      few: '$count hodiny',
      one: '1 hodina',
    );
    return '$_temp0';
  }

  @override
  String get adminTaskTriggerTime => 'Čas';

  @override
  String get adminActivityJustNow => 'Práve teraz';

  @override
  String get adminActivityLastHour => 'Posledná hodina';

  @override
  String get adminActivityToday => 'Dnes';

  @override
  String get adminActivityYesterday => 'včera';

  @override
  String get adminActivityOlder => 'Starší';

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
  String get adminActivityNow => 'teraz';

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
      'Nakonfigurujte generovanie trickplay obrázkov pre vyhľadávanie náhľadov miniatúr.';

  @override
  String get adminNetworkingPublicHttpsPort => 'Verejný port HTTPS';

  @override
  String get adminNetworkingBaseUrl => 'Základná adresa URL';

  @override
  String get adminNetworkingBaseUrlHint => 'napr. /jellyfin';

  @override
  String get adminNetworkingPublicHttpPort => 'Verejný port HTTP';

  @override
  String get adminNetworkingRequireHttps => 'Vyžadovať HTTPS';

  @override
  String get adminNetworkingRequireHttpsHint =>
      'Presmerovať všetky vzdialené požiadavky na HTTPS. Nemá účinok, ak server nemá platný certifikát.';

  @override
  String get adminNetworkingCertPassword => 'Heslo certifikátu';

  @override
  String get adminNetworkingEnableIpv4 => 'Zapnúť IPv4';

  @override
  String get adminNetworkingEnableIpv6 => 'Zapnúť IPv6';

  @override
  String get adminNetworkingLocalSubnets => 'Siete LAN';

  @override
  String get adminNetworkingRemoteIpFilterLabel => 'Vzdialený IP filter';

  @override
  String get adminPlaybackVaapiDevice => 'VA-API zariadenie';

  @override
  String get adminPlaybackAutomatic => '0 = automaticky';

  @override
  String get adminPlaybackTranscodeTempPath => 'Tempová cesta prekódovania';

  @override
  String get adminPlaybackSegmentDeletion => 'Povoliť vymazanie segmentu';

  @override
  String get adminPlaybackSegmentKeep => 'Zachovanie segmentu (v sekundách)';

  @override
  String get adminPlaybackThrottleBuffering => 'Tlmenie škrtiacej klapky';

  @override
  String get adminPlaybackThrottleDelay => 'Oneskorenie obmedzenia (sekundy)';

  @override
  String get adminPlaybackEnableSubtitleExtraction =>
      'Povoliť extrakciu titulkov za behu';

  @override
  String get adminResumeMinPct => 'Minimálne percento obnovenia';

  @override
  String get adminResumeMinPctSubtitle =>
      'Ak chcete uložiť postup, obsah sa musí prehrať po tomto percente';

  @override
  String get adminResumeMaxPct => 'Maximálne percento obnovenia';

  @override
  String get adminResumeMaxPctSubtitle =>
      'Po tomto percente sa obsah považuje za úplne prehratý';

  @override
  String get adminResumeMinDuration => 'Minimálne trvanie obnovenia (sekundy)';

  @override
  String get adminResumeMinDurationSubtitle =>
      'Položky kratšie ako toto nie je možné obnoviť';

  @override
  String get adminTrickplayScanBehavior => 'Správanie pri skenovaní';

  @override
  String get adminTrickplayProcessPriority => 'Priorita procesu';

  @override
  String get adminTrickplayTileWidth => 'Šírka dlaždice';

  @override
  String get adminTrickplayTileHeight => 'Výška dlaždice';

  @override
  String get adminTrickplayProcessThreads => 'Procesné vlákna';

  @override
  String get adminTrickplayWidthResolutions => 'Rozlíšenia šírky';

  @override
  String get adminMetadataDefault => 'Predvolené';

  @override
  String get adminMetadataContentTypeUpdated => 'Typ obsahu bol aktualizovaný';

  @override
  String adminMetadataContentTypeFailed(String error) {
    return 'Nepodarilo sa aktualizovať typ obsahu: $error';
  }

  @override
  String get adminGeneralSlowResponseThreshold => 'Prah pomalej odozvy (ms)';

  @override
  String get adminGeneralEnableSlowResponse =>
      'Zapnúť varovania o pomalej odozve';

  @override
  String get adminGeneralQuickConnect => 'Povoliť Quick Connect';

  @override
  String get adminGeneralSectionServer => 'Server';

  @override
  String get adminGeneralSectionMetadata => 'Metadáta';

  @override
  String get adminGeneralSectionPaths => 'Cesty';

  @override
  String get adminGeneralSectionPerformance => 'Výkon';

  @override
  String get adminGeneralCachePath => 'Cesta vyrovnávacej pamäte';

  @override
  String get adminGeneralMetadataPath => 'Cesta metadát';

  @override
  String get adminGeneralServerName => 'Názov servera';

  @override
  String get adminGeneralDisplayLanguage => 'Preferovaný jazyk zobrazenia';

  @override
  String get adminSettingsLoadFailed => 'Nepodarilo sa načítať nastavenia';

  @override
  String adminChannelMappingsUpdateFailed(String error) {
    return 'Nepodarilo sa aktualizovať mapovania: $error';
  }

  @override
  String adminTimeLimitDuration(String duration) {
    return 'Časový limit: $duration';
  }

  @override
  String get folders => 'Priečinky';

  @override
  String get libraries => 'Knižnice';

  @override
  String get syncPlay => 'SyncPlay';

  @override
  String get syncPlayDisabledTitle => 'SyncPlay je vypnuté';

  @override
  String get syncPlayDisabledMessage =>
      'Ak chcete používať synchronizované prehrávanie, povoľte v Nastaveniach SyncPlay.';

  @override
  String get syncPlayServerUnsupportedTitle => 'Server nie je podporovaný';

  @override
  String get syncPlayServerUnsupportedMessage =>
      'SyncPlay vyžaduje server Jellyfin. Aktuálny server to nepodporuje.';

  @override
  String get syncPlayGroupFallbackName => 'Skupina SyncPlay';

  @override
  String get syncPlayGroupTooltip => 'skupina SyncPlay';

  @override
  String syncPlayParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# účastníkov',
      many: '# účastníka',
      few: '# účastníci',
      one: '# účastník',
    );
    return '$_temp0';
  }

  @override
  String get syncPlayIgnoreWait => 'Ignorovať čakanie';

  @override
  String get syncPlayIgnoreWaitSubtitle =>
      'Nezdržiavajte skupinu, kým sa toto zariadenie načítava do vyrovnávacej pamäte';

  @override
  String get syncPlayContinueLocallyNoWait =>
      'Pokračujte lokálne bez čakania na pomalých členov';

  @override
  String get syncPlayRepeat => 'Opakujte';

  @override
  String get syncPlayRepeatSubtitle => 'Replay one item or the whole queue';

  @override
  String get syncPlayRepeatOne => 'Jeden';

  @override
  String get syncPlayShuffleSubtitle => 'Play the queue in order or shuffled';

  @override
  String get syncPlayShuffleModeShuffled => 'Zamiešané';

  @override
  String get syncPlayShuffleModeSorted => 'Zoradené';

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
      'Synchronizácia aktuálneho poradia prehrávania';

  @override
  String get syncPlaySyncCurrentQueueSubtitle =>
      'Nahraďte skupinový front tým, čo sa prehráva lokálne';

  @override
  String get syncPlayLeaveGroup => 'Opustiť skupinu';

  @override
  String get syncPlayGroupQueue => 'Skupinový rad';

  @override
  String syncPlayQueueItemFallback(int index) {
    return 'Položka $index';
  }

  @override
  String get syncPlayPlayNow => 'Hrajte teraz';

  @override
  String get syncPlayCreateNewGroup => 'Vytvorte novú skupinu';

  @override
  String get syncPlayCreateGroupSubtitle =>
      'Watch together with everyone who joins';

  @override
  String get syncPlayGroupName => 'Názov skupiny';

  @override
  String get syncPlayDefaultGroupName => 'Moja skupina SyncPlay';

  @override
  String get syncPlayCreateGroup => 'Vytvoriť skupinu';

  @override
  String get syncPlayAvailableGroups => 'Dostupné skupiny';

  @override
  String syncPlayAvailableGroupsCount(int count) {
    return 'Available groups · $count';
  }

  @override
  String get syncPlayNoGroupsAvailable => 'Nie sú dostupné žiadne skupiny';

  @override
  String get syncPlayNoGroupsAvailableHint =>
      'Groups other people create on this server will show up here.';

  @override
  String get syncPlayJoinGroupQuestion => 'Pripojiť sa k skupine SyncPlay?';

  @override
  String get syncPlayJoinGroupWarning =>
      'Pripojenie sa k skupine SyncPlay môže nahradiť váš aktuálny zoznam prehrávania. Pokračovať?';

  @override
  String get syncPlayJoinReplacesQueueNote =>
      'Joining a group may replace your current playback queue.';

  @override
  String get syncPlayJoin => 'Pripojte sa';

  @override
  String get syncPlayStateIdle => 'Nečinný';

  @override
  String get syncPlayStateWaiting => 'Čakanie';

  @override
  String get syncPlayStatePaused => 'Pozastavené';

  @override
  String get syncPlayStatePlaying => 'Prehrávanie';

  @override
  String syncPlayUserJoinedGroup(String userName) {
    return '$userName sa pripojil do skupiny SyncPlay';
  }

  @override
  String syncPlayUserLeftGroup(String userName) {
    return '$userName opustil skupinu SyncPlay';
  }

  @override
  String get syncPlayAccessDeniedTitle =>
      'Prístup k službe SyncPlay bol odmietnutý';

  @override
  String get syncPlayAccessDeniedMessage =>
      'Nemáte prístup k jednej alebo viacerým položkám v tejto skupine SyncPlay. Požiadajte vlastníka skupiny, aby overil povolenia knižnice alebo si vybral iné poradie.';

  @override
  String syncPlaySyncingPlaybackToGroup(String groupName) {
    return 'Synchronizuje sa prehrávanie so skupinou $groupName';
  }

  @override
  String get voiceSearchUnavailable =>
      'Hlasové vyhľadávanie nie je k dispozícii.';

  @override
  String get dolbyVisionDirectPlayFailedTitle =>
      'Priame prehrávanie Dolby Vision zlyhalo';

  @override
  String get dolbyVisionDirectPlayFailedMessage =>
      'Pri tomto streame Dolby Vision sa nepodarilo spustiť priame prehrávanie. Skúsiť znova pomocou prekódovania servera?';

  @override
  String get retryWithTranscode => 'Skúste to znova s ​​prekódovaním';

  @override
  String get dolbyVisionNotSupportedTitle => 'Dolby Vision nie je podporované';

  @override
  String get dolbyVisionNotSupportedMessage =>
      'Toto zariadenie nedokáže priamo dekódovať obsah Dolby Vision. Použite záložný kód HDR10 alebo požiadajte o prekódovanie servera.';

  @override
  String get rememberMyChoice => 'Zapamätaj si moju voľbu';

  @override
  String get playHdr10Fallback => 'Prehrajte si záložnú verziu HDR10';

  @override
  String get requestTranscode => 'Vyžiadať prekódovanie';

  @override
  String integrationRowsDiscoveredCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'nájdených # riadkov',
      many: 'nájdených # riadka',
      few: 'nájdené # riadky',
      one: 'nájdený # riadok',
    );
    return '$_temp0';
  }

  @override
  String get seeAll => 'Zobraziť všetko';

  @override
  String get noItems => 'Žiadne položky';

  @override
  String get switchUser => 'Prepnúť používateľa';

  @override
  String get remoteControl => 'Diaľkové ovládanie';

  @override
  String get mediaBarLoading => 'Načítava sa panel médií...';

  @override
  String get mediaBarError => 'Panel médií sa nepodarilo načítať';

  @override
  String get offlineServerUnavailable =>
      'Pripojené k internetu, ale aktuálny server je nedostupný.';

  @override
  String get offlineNoInternet =>
      'Ste offline. K dispozícii je iba stiahnutý obsah.';

  @override
  String get offlineFileNotAvailable => 'Súbor nie je k dispozícii';

  @override
  String get offlineSwitchServer => 'Prepnúť server';

  @override
  String get offlineSavedMedia => 'Uložené médiá';

  @override
  String get offlineBannerTitle => 'Ste offline';

  @override
  String get offlineBannerSubtitle => 'Zobrazujú sa vaše stiahnuté položky';

  @override
  String get serverUnreachableBannerTitle => 'Server je nedostupný';

  @override
  String get serverUnreachableBannerSubtitle =>
      'Prehráva sa zo stiahnutých položiek, kým sa server nevráti';

  @override
  String get castGoogleCast => 'Google Cast';

  @override
  String get castAirPlay => 'AirPlay';

  @override
  String get castDlna => 'DLNA';

  @override
  String get castRemotePlayback => 'Prehrávanie na diaľku';

  @override
  String castControlFailed(String error) {
    return 'Ovládanie odosielania zlyhalo: $error';
  }

  @override
  String castKindControls(String kind) {
    return 'Ovládanie $kind';
  }

  @override
  String get castDeviceVolume => 'Hlasitosť zariadenia';

  @override
  String get castVolumeUnavailable => 'nedostupné';

  @override
  String castStopKind(String kind) {
    return 'Zastaviť $kind';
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
  String get pinEnterTitle => 'Zadajte PIN';

  @override
  String get pinReenterToConfirm => 'Znova zadajte svoj PIN na potvrdenie';

  @override
  String pinEnterNDigit(int length) {
    return 'Zadajte $length-miestny PIN';
  }

  @override
  String pinEnterYourNDigit(int length) {
    return 'Zadajte svoj $length-miestny PIN';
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
  String get pinIncorrect => 'Nesprávny PIN';

  @override
  String pinTryAgainIn(String wait) {
    return 'Too many attempts. Try again in $wait.';
  }

  @override
  String get pinMismatch => 'Kódy PIN sa nezhodujú';

  @override
  String get pinForgot => 'Zabudli ste PIN?';

  @override
  String get pinClear => 'Vymazať';

  @override
  String get pinBackspace => 'Vymazať';

  @override
  String get quickConnectAuthorized => 'Žiadosť Quick Connect bola schválená.';

  @override
  String get quickConnectInvalidOrExpired =>
      'Kód Quick Connect je neplatný alebo jeho platnosť vypršala.';

  @override
  String get quickConnectNotSupported =>
      'Quick Connect nie je na tomto serveri podporovaný.';

  @override
  String get quickConnectAuthorizeFailed =>
      'Nepodarilo sa autorizovať kód Quick Connect.';

  @override
  String get quickConnectDisabled =>
      'Quick Connect je na tomto serveri zakázaný.';

  @override
  String get quickConnectForbidden =>
      'Váš účet nemôže autorizovať túto žiadosť Quick Connect.';

  @override
  String get quickConnectNotFound =>
      'Kód Quick Connect sa nenašiel. Skúste nový kód.';

  @override
  String quickConnectFailedWithMessage(String message) {
    return 'Quick Connect zlyhal: $message';
  }

  @override
  String get quickConnectEnterCode => 'Zadajte kód';

  @override
  String get quickConnectAuthorize => 'Autorizovať';

  @override
  String remoteCommandFailed(String error) {
    return 'Príkaz zlyhal: $error';
  }

  @override
  String get remoteControlTitle => 'Diaľkové ovládanie';

  @override
  String get remoteFailedToLoadSessions => 'Nepodarilo sa načítať relácie';

  @override
  String get remoteNoSessions => 'Žiadne kontrolovateľné relácie';

  @override
  String get remoteStartPlayback => 'Spustite prehrávanie na inom zariadení';

  @override
  String get unknownUser => 'Neznámy';

  @override
  String get unknownItem => 'Neznámy';

  @override
  String get remoteNothingPlaying => 'V tejto relácii sa nič nehrá';

  @override
  String get castingStarted => 'Prenášanie sa začalo na vybranom zariadení';

  @override
  String castingFailed(String error) {
    return 'Nepodarilo sa spustiť odosielanie: $error';
  }

  @override
  String get noRemoteDevices =>
      'Nie sú k dispozícii žiadne zariadenia na vzdialené prehrávanie.';

  @override
  String get noRemoteDevicesIos =>
      'Nie sú k dispozícii žiadne zariadenia na vzdialené prehrávanie.\n\nV systéme iOS môžu byť ciele AirPlay v simulátore nedostupné.';

  @override
  String get trackActionPlayNext => 'Prehrať ako ďalšie';

  @override
  String get trackActionViewDetails => 'Zobraziť podrobnosti';

  @override
  String get trackActionAddToQueue => 'Pridať do poradia';

  @override
  String get trackActionAddToPlaylist => 'Pridať do zoznamu skladieb';

  @override
  String get trackActionCancelDownload => 'Zrušiť sťahovanie';

  @override
  String get trackActionDeleteFromPlaylist => 'Odstrániť zo zoznamu skladieb';

  @override
  String get trackActionMoveUp => 'Posunúť nahor';

  @override
  String get trackActionMoveDown => 'Posunúť nadol';

  @override
  String get trackActionRemoveFromFavorites => 'Odstrániť z obľúbených';

  @override
  String get trackActionAddToFavorites => 'Pridať k obľúbeným';

  @override
  String get trackActionGoToAlbum => 'Prejdite do albumu';

  @override
  String get trackActionGoToArtist => 'Prejdite na položku Umelec';

  @override
  String trackActionDownloading(String name) {
    return 'Sťahuje sa $name...';
  }

  @override
  String get trackActionDeletedFile => 'Stiahnutý súbor bol odstránený';

  @override
  String get trackActionDeleteFileFailed =>
      'Nepodarilo sa odstrániť stiahnutý súbor';

  @override
  String get shuffleBy => 'Zamiešať podľa';

  @override
  String get shuffleLibrary => 'Knižnica';

  @override
  String get shuffleGenre => 'Žáner';

  @override
  String get posterDisplayTitle => 'Displej';

  @override
  String get posterImageType => 'Typ obrázka';

  @override
  String get imageTypePoster => 'plagát';

  @override
  String get imageTypeThumbnail => 'Miniatúra';

  @override
  String get imageTypeBanner => 'Banner';

  @override
  String get playlistAddFailed => 'Pridanie do zoznamu videí zlyhalo';

  @override
  String get playlistCreateFailed => 'Nepodarilo sa vytvoriť zoznam skladieb';

  @override
  String get playlistNew => 'Nový zoznam skladieb';

  @override
  String get playlistCreate => 'Vytvorte';

  @override
  String get playlistCreateNew => 'Vytvoriť nový zoznam skladieb';

  @override
  String get playlistNoneFound => 'Nenašli sa žiadne zoznamy skladieb';

  @override
  String get addToPlaylist => 'Pridať do zoznamu skladieb';

  @override
  String get removeFromPlaylist => 'Remove from Playlist';

  @override
  String removeFromPlaylistConfirm(String item, String playlist) {
    return 'Remove $item from $playlist?';
  }

  @override
  String get removeFromPlaylistFailed => 'Failed to remove from playlist';

  @override
  String get lyricsNotAvailable => 'Nie sú k dispozícii žiadne texty';

  @override
  String get upNext => 'Ďalej';

  @override
  String get playNext => 'Prehrať ako ďalšie';

  @override
  String get stillWatchingContent =>
      'Prehrávanie bolo pozastavené. ešte stále pozeráš?';

  @override
  String get stillWatchingStop => 'Zastaviť';

  @override
  String get stillWatchingContinue => 'Pokračovať';

  @override
  String skipSegment(String segment) {
    return 'Preskočiť $segment';
  }

  @override
  String get liveTv => 'Živá televízia';

  @override
  String get continueWatchingAndNextUp => 'Pokračovať v sledovaní a ďalej';

  @override
  String downloadingBatchProgress(int current, int total, String fileName) {
    return 'Sťahuje sa $current/$total — $fileName';
  }

  @override
  String downloadingFile(String fileName) {
    return 'Sťahuje sa $fileName';
  }

  @override
  String get nextEpisode => 'Ďalšia epizóda';

  @override
  String get moreFromThisSeason => 'Viac z tejto sezóny';

  @override
  String get playerTooltipPlaybackSpeed => 'Rýchlosť prehrávania';

  @override
  String get playerTooltipCastControls => 'Ovládacie prvky Cast';

  @override
  String get playerTooltipPlaybackQuality => 'Bitová rýchlosť';

  @override
  String get playerTooltipEnterFullscreen => 'Vstúpiť na celú obrazovku';

  @override
  String get playerTooltipExitFullscreen => 'Ukončiť celú obrazovku';

  @override
  String get playerTooltipFloatOnTop => 'Plávať na vrchu';

  @override
  String get playerTooltipExitFloatOnTop => 'Zakázať plavák na vrchu';

  @override
  String get playerTooltipPictureInPicture => 'Picture-in-picture';

  @override
  String get playerTooltipExitPictureInPicture => 'Exit picture-in-picture';

  @override
  String get playerPlayingInPictureInPicture => 'Playing in picture-in-picture';

  @override
  String get playerTooltipLockLandscape => 'Uzamknúť krajinu';

  @override
  String get playerTooltipUnlockOrientation => 'Povoliť otáčanie';

  @override
  String get playerTooltipPrevious => 'Predchádzajúce';

  @override
  String get playerTooltipSeekBack => 'Hľadajte späť';

  @override
  String get playerTooltipSeekForward => 'Hľadajte dopredu';

  @override
  String get playerTooltipMinimize => 'Minimize player';

  @override
  String get miniPlayerOpenPlayer => 'Open player';

  @override
  String get contextMenuMarkWatched => 'Označiť ako sledované';

  @override
  String get contextMenuMarkUnwatched => 'Označiť ako nepozerané';

  @override
  String get contextMenuAddToFavorites => 'Pridať k obľúbeným';

  @override
  String get contextMenuRemoveFromFavorites => 'Odstrániť z obľúbených';

  @override
  String get contextMenuGoToSeason => 'Go to Season';

  @override
  String get contextMenuGoToSeries => 'Prejdite na Séria';

  @override
  String get contextMenuHideFromContinueWatching =>
      'Skryť z Pokračovať v sledovaní';

  @override
  String get contextMenuHideFromNextUp => 'Skryť z Nasleduje';

  @override
  String get contextMenuAddToCollection => 'Pridať do kolekcie';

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
      'Prejdite na panel správy servera';

  @override
  String get settingsDynamicContent => 'Dynamický obsah';

  @override
  String get settingsDynamicContentSubtitle =>
      'Panel médií a vizuálne prekrytia';

  @override
  String get settingsAboutSubtitle =>
      'Verzia aplikácie, právne informácie a kredity';

  @override
  String get settingsSortServersBy => 'Zoradiť servery podľa';

  @override
  String get settingsLastUsed => 'Naposledy použité';

  @override
  String get settingsAlphabetical => 'Abecedne';

  @override
  String get settingsAllowSelfSignedCerts =>
      'Povoliť vlastnoručne podpísané certifikáty';

  @override
  String get settingsAllowSelfSignedCertsSubtitle =>
      'Dôverovať serverom s vlastnoručne podpísanými certifikátmi TLS alebo s certifikátmi zo súkromnej certifikačnej autority. Zapnite len pre servery, ktoré spravujete. Vypne sa tým overovanie certifikátov pre všetky pripojenia.';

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
  String get settingsTwentyFourHourClock => '24-hodinové hodiny';

  @override
  String get settingsTwentyFourHourClockSubtitle =>
      'Používajte 24-hodinové formátovanie času všade tam, kde sú zobrazené hodiny';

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
      'Zobrazte tlačidlo náhodného výberu na navigačnom paneli';

  @override
  String get settingsShowGenresButtonInNavigation =>
      'Zobraziť tlačidlo žánrov na navigačnom paneli';

  @override
  String get settingsShowFavoritesButtonInNavigation =>
      'Zobraziť tlačidlo obľúbených na navigačnom paneli';

  @override
  String get settingsShowLiveTvButtonInNavigation =>
      'Show the Live TV button in the navigation bar when the server has a Live TV library';

  @override
  String get settingsShowLibrariesButtonInNavigation =>
      'Zobraziť tlačidlo knižnice na navigačnom paneli';

  @override
  String get settingsShowSeerrButtonInNavigation =>
      'Zobraziť tlačidlo Seerr v navigačnom paneli';

  @override
  String get settingsAlwaysExpandNavbarLabels =>
      'Vždy zobrazovať textové popisy v hornom navigačnom paneli';

  @override
  String get settingsLibraryVisibilitySubtitle =>
      'Prepnúť viditeľnosť domovskej stránky podľa knižnice. Reštartujte Moonfin, aby sa zmeny prejavili.';

  @override
  String get settingsMediaBarAndLocalPreviews => 'Panel médií a miestne ukážky';

  @override
  String get settingsVisualOverlays => 'Vizuálne prekrytia';

  @override
  String get settingsSeasonalSurprise => 'Sezónne prekvapenie';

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
  String get emulatorCoreDownloading => 'Sťahovanie';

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
  String get settingsHigh => 'Vysoká';

  @override
  String get settingsLow => 'Nízka';

  @override
  String get settingsCustomPath => 'Vlastná cesta';

  @override
  String get settingsEnterDownloadFolderPath =>
      'Zadajte cestu k priečinku na stiahnutie';

  @override
  String get settingsConcurrentDownloads => 'Súbežné sťahovanie';

  @override
  String get settingsConcurrentDownloadsDescription =>
      'Maximálny počet položiek na stiahnutie naraz.';

  @override
  String get settingsAppInfo => 'INFO O APLIKÁCII';

  @override
  String get settingsReportAnIssue => 'Nahlásiť problém';

  @override
  String get settingsReportAnIssueSubtitle =>
      'Otvorte nástroj na sledovanie problémov na GitHub';

  @override
  String get settingsJoinDiscord => 'Pripojte sa k Discordu';

  @override
  String get settingsJoinDiscordSubtitle => 'Chatujte s komunitou';

  @override
  String get settingsJoinTheDiscord => 'Pripojte sa k Discordu';

  @override
  String get settingsSupportMoonfin => 'Podporte Moonfina';

  @override
  String get settingsSupportMoonfinSubtitle => 'Kúpte vývojárovi kávu';

  @override
  String get settingsLegal => 'PRÁVNE';

  @override
  String get settingsLicenses => 'Licencie';

  @override
  String get settingsOpenSourceLicenseNotices =>
      'Oznámenia o licencii s otvoreným zdrojom';

  @override
  String get settingsPrivacyPolicy => 'Zásady ochrany osobných údajov';

  @override
  String get settingsPrivacyPolicySubtitle =>
      'Ako Moonfin narába s vašimi údajmi';

  @override
  String get settingsCheckForUpdates => 'Skontrolujte aktualizácie';

  @override
  String get settingsCheckForUpdatesSubtitle =>
      'Pozrite si najnovšie vydanie Moonfin';

  @override
  String get settingsBoth => 'Obaja';

  @override
  String get settingsShuffleContentTypeFilter => 'Premiešať filter typu obsahu';

  @override
  String get settingsAudioPreferencesSubtitle =>
      'Zvukové stopy, možnosti spracovania a prechodu';

  @override
  String get settingsAutomationAndQueueSubtitle =>
      'Automatické prehrávanie a sekvenovanie';

  @override
  String get settingsSyncplaySubtitle =>
      'Logika synchronizácie pre skupinové relácie';

  @override
  String get settingsSkipIntrosAndOutros => 'Preskočiť úvody a závery?';

  @override
  String settingsMediaSegmentTypeAction(String segment) {
    return '$segment Segments';
  }

  @override
  String get settingsMediaSegmentCountdown =>
      'Odpočítavanie mediálnych segmentov';

  @override
  String get settingsProgressBar => 'Ukazovateľ priebehu';

  @override
  String get settingsTimer => 'Časovač';

  @override
  String get settingsNone => 'Žiadne';

  @override
  String get settingsSkipButtonAutoHide => 'Auto Hide Skip Button';

  @override
  String get settingsSkipButtonAutoHideDescription =>
      'Automatically dismiss the skip intro and outro button after a few seconds.';

  @override
  String get settingsPromptUser => 'Vyzvať používateľa';

  @override
  String get settingsSkip => 'Preskočiť';

  @override
  String get settingsDoNothing => 'Nerobte nič';

  @override
  String get settingsMaxBitrateDescription =>
      'Obmedzte bitovú rýchlosť streamovania. Obsah nad touto hranicou bude prekódovaný tak, aby sa zmestil.';

  @override
  String get settingsMaxResolutionDescription =>
      'Obmedzte maximálne rozlíšenie, ktoré bude prehrávač požadovať. Obsah vo vyššom rozlíšení bude prekódovaný.';

  @override
  String get settingsPlayerZoomDescription =>
      'Ako by sa malo video upraviť, aby sa zmestilo na obrazovku.';

  @override
  String get settingsPlaybackEngineAndroidTv =>
      'Prehrávací engine (Android TV)';

  @override
  String get settingsPlaybackEngineAndroidTvDescription =>
      'Vyberte predvolený mechanizmus prehrávania na zariadeniach Android TV. Zmeny sa aplikujú na nasledujúcu reláciu prehrávania.';

  @override
  String get settingsPlaybackEngineMedia3Recommended => 'Media3 (odporúčané)';

  @override
  String get settingsPlaybackEngineMpvLegacy => 'mpv (staršie)';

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
  String get settingsDolbyVisionFallback => 'Dolby Vision Záložná';

  @override
  String get settingsDolbyVisionFallbackDescription =>
      'Správanie pre tituly Dolby Vision na zariadeniach bez dekódovania Dolby Vision.';

  @override
  String get settingsAskEachTime => 'Pýtajte sa zakaždým';

  @override
  String get settingsPreferHdr10Fallback =>
      'Uprednostnite záložnú verziu HDR10';

  @override
  String get settingsPreferServerTranscode =>
      'Uprednostňujte prekódovanie servera';

  @override
  String get settingsDolbyVisionProfile7DirectPlay =>
      'Priame prehrávanie Dolby Vision Profile 7';

  @override
  String get settingsDolbyVisionProfile7DirectPlayDescription =>
      'Určuje, či by streamy vrstvy vylepšenia Dolby Vision profilu 7 mali riadiť prehrávanie.';

  @override
  String get settingsAutoAftkrtEnabled => 'Automatická';

  @override
  String get settingsEnabledOnThisDevice => 'Zapnuté';

  @override
  String get settingsDisabledPreferTranscode => 'Vypnuté';

  @override
  String get settingsResumeRewindDescription =>
      'Koľko sekúnd by sa malo pretočiť späť pri obnovení prehrávania (zo stránky Pokračovať v pozeraní alebo zo stránky mediálnej položky)?';

  @override
  String get settingsUnpauseRewindDescription =>
      'Pri obnovení prehrávania po stlačení tlačidla pauzy, koľko sekúnd by sa malo previnúť späť?';

  @override
  String get settingsSkipBackLengthDescription =>
      'O koľko sekúnd skočiť späť po stlačení tlačidla prevíjania dozadu.';

  @override
  String get settingsOneSecond => '1 sekunda';

  @override
  String get settingsThreeSeconds => '3 sekundy';

  @override
  String get settingsFortyFiveSeconds => '45 sekúnd';

  @override
  String get settingsSixtySeconds => '60 sekúnd';

  @override
  String get settingsSkipForwardLengthDescription =>
      'Koľko sekúnd preskočiť dopredu po stlačení tlačidla rýchleho posunu dopredu.';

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
      'Bitstream AC3 do externého dekodéra';

  @override
  String get settingsCinemaMode => 'Režim Kino';

  @override
  String get settingsCinemaModeSubtitle =>
      'Prehrajte si upútavky/prerolly pred hlavnou funkciou';

  @override
  String get settingsCinemaModeEpisodes => 'Cinema Mode for episodes';

  @override
  String get settingsCinemaModeEpisodesSubtitle =>
      'Also play prerolls before TV episodes';

  @override
  String get settingsNextUpDisplayDescription =>
      'Rozšírené zobrazuje celú kartu s obrázkom epizódy a popisom. Minimal zobrazuje kompaktné prekrytie odpočítavania. Zakázané úplne skryje výzvu.';

  @override
  String get settingsShort => 'Krátke';

  @override
  String get settingsLong => 'Dlhé';

  @override
  String get settingsVeryLong => 'Veľmi dlhé';

  @override
  String get settingsVideoStartDelay => 'Oneskorenie spustenia videa';

  @override
  String settingsMillisecondsValue(int value) {
    return '$value ms';
  }

  @override
  String get settingsLiveTvDirect => 'Živá televízia priamo';

  @override
  String get settingsLiveTvDirectSubtitle =>
      'Povoliť priame prehrávanie pre živé televízne vysielanie';

  @override
  String get settingsOpenGroups => 'Otvoriť Skupiny';

  @override
  String get settingsOpenGroupsSubtitle =>
      'Vytvárajte, pripájajte sa alebo spravujte skupiny SyncPlay';

  @override
  String get settingsSyncplayEnabled => 'SyncPlay povolené';

  @override
  String get settingsSyncplayEnabledSubtitle =>
      'Povoliť funkcie skupinového sledovania';

  @override
  String get settingsSyncplayButton => 'Tlačidlo SyncPlay';

  @override
  String get settingsSyncplayButtonSubtitle =>
      'Zobrazte tlačidlo SyncPlay na navigačnom paneli';

  @override
  String get settingsSyncplayAdvancedCorrection => 'Pokročilá korekcia';

  @override
  String get settingsSyncplayAdvancedCorrectionSubtitle =>
      'Povoliť jemnozrnnú logiku synchronizácie';

  @override
  String get settingsSyncplaySyncCorrection => 'Korekcia synchronizácie';

  @override
  String get settingsSyncplaySyncCorrectionSubtitle =>
      'Automaticky upravte prehrávanie, aby zostalo synchronizované';

  @override
  String get settingsSyncplaySpeedToSync => 'Rýchlosť synchronizácie';

  @override
  String get settingsSyncplaySpeedToSyncSubtitle =>
      'Na synchronizáciu použite nastavenie rýchlosti prehrávania';

  @override
  String get settingsSyncplaySkipToSync => 'Preskočiť na synchronizáciu';

  @override
  String get settingsSyncplaySkipToSyncSubtitle =>
      'Na synchronizáciu použite vyhľadávanie';

  @override
  String get settingsSyncplayMinimumSpeedDelay =>
      'Oneskorenie minimálnej rýchlosti';

  @override
  String get settingsSyncplayMaximumSpeedDelay =>
      'Oneskorenie maximálnej rýchlosti';

  @override
  String get settingsSyncplaySpeedDuration => 'Rýchlosť Trvanie';

  @override
  String get settingsSyncplayMinimumSkipDelay =>
      'Minimálne oneskorenie preskočenia';

  @override
  String get settingsSyncplayExtraOffset => 'SyncPlay Extra posun';

  @override
  String get onNow => 'Teraz';

  @override
  String get collections => 'zbierky';

  @override
  String get lastPlayed => 'Naposledy hrané';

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
    return 'Nedávno vydané – $libraryName';
  }

  @override
  String get autoplayNextEpisode => 'Automaticky prehrať ďalšiu epizódu';

  @override
  String get autoplayNextEpisodeSubtitle =>
      'Automaticky prehrať ďalšiu epizódu, keď je dostupná.';

  @override
  String get skipSilenceTitle => 'Preskakovať ticho';

  @override
  String get skipSilenceSubtitle =>
      'Automaticky preskakovať tiché zvukové úseky, ak to stream podporuje.';

  @override
  String get allowExternalAudioEffectsTitle => 'Povoliť externé zvukové efekty';

  @override
  String get allowExternalAudioEffectsSubtitle =>
      'Umožniť aplikáciám s ekvalizérom a efektmi (napr. Wavelet) pripojiť sa k prehrávacím reláciám Media3.';

  @override
  String get disableTunnelingTitle => 'Vypnúť tunelovanie';

  @override
  String get disableTunnelingSubtitle =>
      'Vynútiť netunelované prehrávanie. Užitočné na zariadeniach s výpadkami zvuku a videa pri tunelovaní.';

  @override
  String get enableTunnelingTitle => 'Zapnúť tunelovanie';

  @override
  String get enableTunnelingSubtitle =>
      'Pokročilé. Smeruje zvuk a video cez prepojenú hardvérovú cestu. Predvolene vypnuté, pretože na niektorých zariadeniach spôsobuje výpadky zvuku a videa.';

  @override
  String get mapDolbyVisionP7Title => 'Mapovať Dolby Vision profil 7 na HEVC';

  @override
  String get mapDolbyVisionP7Subtitle =>
      'Prehrávať streamy Dolby Vision profil 7 ako HEVC kompatibilné s HDR10 na zariadeniach bez podpory Dolby Vision.';

  @override
  String get stripDolbyVisionHdr10PlusTitle =>
      'Play Dolby Vision with HDR10+ as HDR10+';

  @override
  String get stripDolbyVisionHdr10PlusSubtitle =>
      'Drop the Dolby Vision layer from videos that also have HDR10+. Turn this on if those videos play with sound but a black screen.';

  @override
  String get subtitlesUseEmbeddedStyles => 'Použiť vložené štýly titulkov';

  @override
  String get subtitlesUseEmbeddedStylesSubtitle =>
      'Použiť farby, písma a umiestnenie vložené v stope titulkov. Vypnutím sa použijú vaše predvoľby štýlu titulkov.';

  @override
  String get subtitlesUseEmbeddedFontSizes =>
      'Použiť vložené veľkosti písma titulkov';

  @override
  String get subtitlesUseEmbeddedFontSizesSubtitle =>
      'Použiť veľkosti písma vložené v stope titulkov. Vypnutím sa použije veľkosť titulkov z vašich predvolieb štýlu.';

  @override
  String get showMediaDetailsOnLibraryPage => 'Zobraziť podrobnosti o médiu';

  @override
  String get showMediaDetailsOnLibraryPageDescription =>
      'Zobraziť podrobnosti o vybratej položke v hornej časti stránok knižnice.';

  @override
  String get libraryCardTitles => 'Titles Under Posters';

  @override
  String get libraryCardTitlesDescription =>
      'Show each item\'s title and details below its artwork in library grids.';

  @override
  String get useDetailedSubHeadings => 'Použiť podrobné podnadpisy';

  @override
  String get useDetailedSubHeadingsDescription =>
      'Zobraziť podrobný alebo minimalistický podriadok na stránkach knižnice.';

  @override
  String get savedThemesDeleteDialogTitle => 'Odstrániť uloženú tému?';

  @override
  String savedThemesDeleteDialogMessage(String themeName) {
    return 'Odstrániť „$themeName“ z vyrovnávacej pamäte tohto zariadenia?';
  }

  @override
  String get themeStore => 'Obchod s témami';

  @override
  String get themeStoreSubtitle => 'Prehliadajte a ukladajte komunitné témy';

  @override
  String get themeStoreDescription =>
      'Uložte tému, aby ste ju mohli používať ako ostatné uložené témy.';

  @override
  String get themeStoreEmpty => 'Momentálne nie sú k dispozícii žiadne témy.';

  @override
  String get themeStoreLoadFailed =>
      'Obchod s témami sa nepodarilo načítať. Skontrolujte pripojenie a skúste to znova.';

  @override
  String get themeStoreSave => 'Uložiť';

  @override
  String get themeStoreSaveAndApply => 'Uložiť a použiť';

  @override
  String get themeStoreSaved => 'Uložené';

  @override
  String get themeStoreInvalidMessage => 'Túto tému sa nepodarilo načítať.';

  @override
  String get themeStoreNetworkErrorMessage =>
      'Couldn\'t download this theme. Check your connection and try again.';

  @override
  String themeStoreSavedMessage(String themeName) {
    return 'Téma „$themeName“ bola uložená.';
  }

  @override
  String savedThemesDeletedMessage(String themeName) {
    return 'Téma „$themeName“ bola odstránená z tohto zariadenia.';
  }

  @override
  String savedThemesDeleteFailedMessage(String themeName) {
    return 'Tému „$themeName“ sa nepodarilo odstrániť.';
  }

  @override
  String get savedThemesTitle => 'Uložené témy';

  @override
  String get savedThemesEmpty =>
      'Pre tento server sa nenašli žiadne uložené témy.';

  @override
  String get savedThemesListDescription =>
      'Themes from your server and the ones you saved from the Theme Store. Only Theme Store themes can be deleted here.';

  @override
  String savedThemesCurrentThemeId(String themeId) {
    return '$themeId • Aktuálne aktívna';
  }

  @override
  String get savedThemesDeleteTooltip => 'Odstrániť uloženú tému';

  @override
  String get savedThemesManageSubtitle =>
      'Spravujte stiahnuté témy pluginu na tomto zariadení';

  @override
  String get themePreview => 'Preview';

  @override
  String get themePreviewKeep => 'Udržujte';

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
  String get themeEditor => 'Editor tém';

  @override
  String get themeEditorSubtitle => 'Otvoriť editor tém Moonfin v prehliadači';

  @override
  String get homeScreen => 'Domovská obrazovka';

  @override
  String get bottomBar => 'Dolný panel';

  @override
  String get homeRowsStyleClassic => 'Klasický';

  @override
  String get homeRowsStyleModern => 'Moderný';

  @override
  String get homeRowsStyleCarousel => 'Carousel';

  @override
  String get homeRowsSection => 'Domovské riadky';

  @override
  String get rowsType => 'Rows Type';

  @override
  String get rowsTypeDescription =>
      'Klasický zachováva typ obrázka a informačnú vrstvu pre každý riadok. Moderný používa riadky s prechodom z portrétu na pozadie.';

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
  String get displayFavoritesRows => 'Zobraziť riadky obľúbených';

  @override
  String get displayFavoritesRowsSubtitle =>
      'Zobraziť riadky Obľúbené filmy, Obľúbené seriály a ďalšie obľúbené v domovských sekciách.';

  @override
  String get favoritesRowSorting => 'Zoradenie riadkov obľúbených';

  @override
  String get favoritesRowSortingDescription =>
      'Zoraďte riadky obľúbených podľa dátumu pridania, dátumu vydania, abecedy a ďalších kritérií.';

  @override
  String get favoritesRowSortOrderDescription =>
      'Sort Favorites rows in ascending or descending order.';

  @override
  String get displayCollectionsRows => 'Zobraziť riadky kolekcií';

  @override
  String get displayCollectionsRowsSubtitle =>
      'Zobraziť riadky kolekcií v domovských sekciách.';

  @override
  String get collectionsRowSorting => 'Zoradenie riadkov kolekcií';

  @override
  String get collectionsRowSortingDescription =>
      'Zoraďte riadky kolekcií podľa dátumu pridania, dátumu vydania, abecedy a ďalších kritérií.';

  @override
  String get collectionsRowSortOrderDescription =>
      'Sort Collections rows in ascending or descending order.';

  @override
  String get collectionsRowShowEpisodes => 'Show Individual Episodes';

  @override
  String get collectionsRowShowEpisodesSubtitle =>
      'Expand TV shows to display each episode separately.';

  @override
  String get displayGenresRows => 'Zobraziť riadky žánrov';

  @override
  String get displayGenresRowsSubtitle =>
      'Zobraziť riadky žánrov v domovských sekciách.';

  @override
  String get genresRowSorting => 'Zoradenie riadkov žánrov';

  @override
  String get genresRowSortingDescription =>
      'Zoraďte riadky žánrov podľa dátumu pridania, dátumu vydania, abecedy a ďalších kritérií.';

  @override
  String get genresRowSortOrderDescription =>
      'Sort Genres rows in ascending or descending order.';

  @override
  String get genresRowItems => 'Položky v riadkoch žánrov';

  @override
  String get genresRowItemsDescription =>
      'Zobraziť v riadkoch žánrov filmy, seriály alebo oboje.';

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
  String get sinceYouWatchedSourceLocal => 'Moonfin odporúča';

  @override
  String get sinceYouWatchedSourceServer => 'Server Recommends';

  @override
  String get sinceYouWatchedSourceOnline => 'Podobnosť TMDb';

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
  String get selectAllStudios => 'Vyberte možnosť Všetky';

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
  String get filtersHeader => 'Filtre';

  @override
  String get showHeader => 'Show';

  @override
  String get displayPlaylistsRows => 'Zobraziť riadky playlistov';

  @override
  String get displayPlaylistsRowsSubtitle =>
      'Zobraziť riadky playlistov v domovských sekciách.';

  @override
  String get playlistsRowSorting => 'Zoradenie riadkov playlistov';

  @override
  String get playlistsRowSortingDescription =>
      'Zoraďte riadky playlistov podľa dátumu pridania, dátumu vydania, abecedy a ďalších kritérií.';

  @override
  String get playlistsRowSortOrderDescription =>
      'Sort Playlist rows in ascending or descending order.';

  @override
  String get playlistsRowShowEpisodes => 'Show Individual Episodes';

  @override
  String get playlistsRowShowEpisodesSubtitle =>
      'Expand TV shows to display each episode separately.';

  @override
  String get displayAudioRows => 'Zobraziť zvukové riadky';

  @override
  String get displayAudioRowsSubtitle =>
      'Zobraziť zvukové riadky v domovských sekciách.';

  @override
  String get audioRowsSorting => 'Zoradenie zvukových riadkov';

  @override
  String get audioRowsSortingDescription =>
      'Zoraďte zvukové riadky podľa dátumu pridania, dátumu vydania, abecedy a ďalších kritérií.';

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
  String get externalRowSortName => 'Meno';

  @override
  String get externalRowSortReleaseDate => 'Dátum vydania';

  @override
  String get externalRowSortRating => 'Rating';

  @override
  String get externalRowSortPopularity => 'Popularity';

  @override
  String get externalRowSortShuffle => 'Náhodne';

  @override
  String get audioPlaylists => 'Zvukové playlisty';

  @override
  String get appearance => 'Vzhľad';

  @override
  String get layout => 'Rozloženie';

  @override
  String get theme => 'Téma';

  @override
  String get keyboard => 'Klávesnica';

  @override
  String get navButtons => 'Tlačidlá';

  @override
  String get rendering => 'Vykresľovanie';

  @override
  String get mpvConfiguration => 'Konfigurácia MPV';

  @override
  String get cardSize => 'Card Size';

  @override
  String get externalPlayerApp => 'Externá prehrávacia aplikácia';

  @override
  String get externalPlayerAppDescription =>
      'Nastavením externého prehrávača povolíte možnosť prehrania dlhým stlačením';

  @override
  String get externalPlayerAskEachTimeSubtitle =>
      'Zobraziť výber aplikácie pri spustení prehrávania.';

  @override
  String get loadingInstalledPlayers =>
      'Načítavajú sa nainštalované prehrávače...';

  @override
  String get connection => 'Pripojenie';

  @override
  String get locallyDecodedCodecs => 'Locally Decoded Codecs';

  @override
  String get transcodeTargetCodecs => 'Transcode Target Codecs';

  @override
  String get passthrough => 'Passthrough';

  @override
  String get supportedOnThisDevice => 'Podporované na tomto zariadení';

  @override
  String get notSupportedOnThisDevice => 'Nepodporované na tomto zariadení';

  @override
  String get mediaPlayerBehavior => 'Správanie prehrávača médií';

  @override
  String get playbackEnhancements => 'Vylepšenia prehrávania';

  @override
  String get alwaysOn => 'Vždy zapnuté.';

  @override
  String get replaceSkipOutroWithNextUpDisplay =>
      'Nahradiť tlačidlo Preskočiť outro zobrazením Nasleduje';

  @override
  String get replaceSkipOutroWithNextUpDisplaySubtitle =>
      'Zobraziť vrstvu Nasleduje namiesto tlačidla Preskočiť outro.';

  @override
  String get playerRouting => 'Smerovanie prehrávača';

  @override
  String get preferSoftwareDecoders => 'Uprednostniť softvérové dekodéry';

  @override
  String get preferSoftwareDecodersSubtitle =>
      'Použiť FFmpeg (zvuk) a libgav1 (AV1) pred hardvérovými dekodérmi. Vypnite, ak prestane fungovať zvukový passthrough cez HDMI.';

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
      'Otvárať prehrávanie videa vo vybratej externej aplikácii na Android TV.';

  @override
  String get externalPlayerLiveTvOnly => 'Live TV Only';

  @override
  String get externalPlayerLiveTvOnlySubtitle =>
      'Use the external player for Live TV and keep everything else in the built-in player.';

  @override
  String get automaticQueuing => 'Automatické radenie do fronty';

  @override
  String get preferSdhSubtitles => 'Uprednostniť titulky SDH';

  @override
  String get preferSdhSubtitlesSubtitle =>
      'Pri automatickom výbere uprednostniť stopy titulkov SDH/CC.';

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
  String get webDiagnosticsTitle => 'Webová diagnostika Moonfin';

  @override
  String get webDiagnosticsIntro =>
      'Na tejto stránke môžete diagnostikovať problémy s pripojením v prehliadači (CORS, zmiešaný obsah a nastavenia zisťovania).';

  @override
  String get webDiagnosticsDetectedMixedContentFailure =>
      'Zistené zlyhanie pre zmiešaný obsah';

  @override
  String get webDiagnosticsDetectedCorsPreflightFailure =>
      'Zistené zlyhanie CORS/preflight';

  @override
  String get webDiagnosticsMixedContentFailureBody =>
      'Moonfin zistil, že stránka HTTPS sa pokúša volať URL servera cez HTTP. Prehliadače túto požiadavku zablokujú skôr, než sa dostane na váš server.';

  @override
  String get webDiagnosticsCorsFailureBody =>
      'Moonfin zistil zlyhanie požiadavky na úrovni prehliadača, ktoré býva spôsobené chýbajúcimi hlavičkami CORS alebo preflight na mediálnom serveri.';

  @override
  String webDiagnosticsTargetUrl(String url) {
    return 'Cieľová URL: $url';
  }

  @override
  String webDiagnosticsDetail(String detail) {
    return 'Podrobnosti: $detail';
  }

  @override
  String get webDiagnosticsCurrentRuntimeContext => 'Aktuálny kontext behu';

  @override
  String get webDiagnosticsOrigin => 'Origin';

  @override
  String get webDiagnosticsScheme => 'Schéma';

  @override
  String get webDiagnosticsPluginMode => 'Režim pluginu';

  @override
  String get webDiagnosticsWebRtcScan => 'Skenovanie WebRTC';

  @override
  String get webDiagnosticsForcedServerUrl => 'Vynútená URL servera';

  @override
  String get webDiagnosticsDefaultServerUrl => 'Predvolená URL servera';

  @override
  String get webDiagnosticsDiscoveryProxyUrl => 'URL proxy na zisťovanie';

  @override
  String get notConfigured => 'nie je nakonfigurované';

  @override
  String get webDiagnosticsMixedContent => 'Zmiešaný obsah';

  @override
  String get webDiagnosticsMixedContentDetected =>
      'Táto stránka je načítaná cez HTTPS, ale jedna alebo viac nakonfigurovaných URL používa HTTP. Prehliadače blokujú volania z HTTPS stránok na HTTP API.';

  @override
  String get webDiagnosticsMixedContentFix =>
      'Riešenie: sprístupnite mediálny server alebo proxy koncový bod cez HTTPS, alebo načítavajte Moonfin cez HTTP len v dôveryhodných lokálnych sieťach.';

  @override
  String get webDiagnosticsNoMixedContentDetected =>
      'V aktuálnych nastaveniach behu sa nezistila žiadna zjavná konfigurácia so zmiešaným obsahom.';

  @override
  String get webDiagnosticsCorsChecklist => 'Kontrolný zoznam CORS';

  @override
  String get webDiagnosticsCorsChecklistItem1 =>
      '• Povoľte origin prehliadača v Access-Control-Allow-Origin.';

  @override
  String get webDiagnosticsCorsChecklistItem2 =>
      '• Zahrňte Authorization, X-Emby-Authorization a X-Emby-Token do Access-Control-Allow-Headers.';

  @override
  String get webDiagnosticsCorsChecklistItem3 =>
      '• Sprístupnite Content-Range a Accept-Ranges pre streamovanie a posúvanie.';

  @override
  String get webDiagnosticsCorsChecklistItem4 =>
      '• Na požiadavky OPTIONS preflight vracajte 204.';

  @override
  String get webDiagnosticsHeaderSnippetTitle =>
      'Ukážka hlavičiek (štýl nginx)';

  @override
  String get note => 'Poznámka';

  @override
  String get webDiagnosticsNonWebNote =>
      'Táto diagnostická trasa je určená pre webové zostavy. Ak ju vidíte na inej platforme, tieto kontroly nemusia platiť.';

  @override
  String get backToServerSelect => 'Späť na výber servera';

  @override
  String get signOutAllUsers => 'Odhlásiť všetkých používateľov';

  @override
  String get voiceSearchPermissionPermanentlyDenied =>
      'Povolenie pre mikrofón je natrvalo zamietnuté. Zapnite ho v systémových nastaveniach.';

  @override
  String get voiceSearchPermissionRequired =>
      'Hlasové vyhľadávanie vyžaduje povolenie pre mikrofón.';

  @override
  String get voiceSearchNoMatch => 'Nerozumeli sme. Skúste to znova.';

  @override
  String get voiceSearchNoSpeechDetected => 'Nezistila sa žiadna reč.';

  @override
  String get voiceSearchMicrophoneError => 'Chyba mikrofónu.';

  @override
  String get voiceSearchNeedsInternet =>
      'Hlasové vyhľadávanie vyžaduje internet.';

  @override
  String get voiceSearchServiceBusy =>
      'Hlasová služba je zaneprázdnená. Skúste to znova.';

  @override
  String get microphonePermissionPermanentlyDenied =>
      'Povolenie pre mikrofón je natrvalo zamietnuté.';

  @override
  String get microphonePermissionDenied =>
      'Povolenie pre mikrofón je zamietnuté.';

  @override
  String get speechRecognitionUnavailable =>
      'Rozpoznávanie reči nie je na tomto zariadení dostupné.';

  @override
  String get openIosRoutePicker => 'Otvoriť výber výstupu iOS';

  @override
  String get airPlayRoutePickerUnavailable =>
      'Výber výstupu AirPlay nie je na tomto zariadení dostupný.';

  @override
  String get videos => 'Videá';

  @override
  String get programs => 'Programy';

  @override
  String get songs => 'Skladby';

  @override
  String get photoAlbums => 'Fotoalbumy';

  @override
  String get photos => 'Fotografie';

  @override
  String get people => 'Osoby';

  @override
  String get recentlyReleasedEpisodes => 'Nedávno vydané epizódy';

  @override
  String get watchAgain => 'Pozrieť znova';

  @override
  String get guestAppearances => 'Hosťovské účinkovania';

  @override
  String get appearancesSeerr => 'Účinkovania (Seerr)';

  @override
  String get crewContributionsSeerr => 'Podiel štábu (Seerr)';

  @override
  String get personWebsite => 'Official website';

  @override
  String get watchWithGroup => 'Pozerať so skupinou';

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
  String get openInBrowser => 'Otvoriť v prehliadači';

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
    return '+$count ďalších';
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
  String get achievementsDailyQuests => 'Denne';

  @override
  String get achievementsWeeklyQuests => 'Týždenne';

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
  String get achievementsAppearance => 'Vzhľad';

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
  String get achievementsStatsWatched => 'Pozreté';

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
  String get achievementsStatUsers => 'Používatelia';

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
  String get friendsDecline => 'Odmietnuť';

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
  String get chatGroupName => 'Názov skupiny';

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
  String get chatAdmin => 'Správca';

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
  String get chatLeave => 'Opustiť skupinu';

  @override
  String get chatLeaveBody =>
      'Leave this group? Someone will have to add you back to rejoin.';

  @override
  String get chatCreate => 'Vytvoriť skupinu';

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
      'Vstavaný prehliadač nie je na tejto platforme dostupný.';

  @override
  String get adminRestartServerConfirmation =>
      'Naozaj chcete reštartovať server?';

  @override
  String get adminShutdownServerConfirmation =>
      'Naozaj chcete vypnúť server? Budete ho musieť spustiť ručne.';

  @override
  String get internal => 'Interné';

  @override
  String get idle => 'Nečinné';

  @override
  String get os => 'OS';

  @override
  String get adminNoUsersFound => 'Nenašli sa žiadni používatelia';

  @override
  String get adminNoUsersMatchSearch =>
      'Vášmu hľadaniu nezodpovedajú žiadni používatelia';

  @override
  String get adminNoDevicesFound => 'Nenašli sa žiadne zariadenia';

  @override
  String get adminNoDevicesMatchCurrentFilters =>
      'Aktuálnym filtrom nezodpovedajú žiadne zariadenia';

  @override
  String get remoteAccess => 'Vzdialený prístup';

  @override
  String get localOnly => 'Len lokálne';

  @override
  String get adminMediaAnalyticsLoadFailed =>
      'Nepodarilo sa načítať analytiku médií';

  @override
  String get analyticsCombinedAcrossLibraries =>
      'Súhrnná analytika naprieč všetkými mediálnymi knižnicami.';

  @override
  String get analyticsTopArtists => 'Najlepší interpreti';

  @override
  String get analyticsTopAuthors => 'Najlepší autori';

  @override
  String get analyticsTopContributors => 'Najlepší prispievatelia';

  @override
  String analyticsLibrariesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count knižníc',
      many: '$count knižnice',
      few: '$count knižnice',
      one: '1 knižnica',
    );
    return '$_temp0';
  }

  @override
  String get analyticsNoIndexedMediaTotals =>
      'Pre tento výber zatiaľ nie sú k dispozícii žiadne súhrny indexovaných médií.';

  @override
  String get analyticsLibraryDetails => 'Podrobnosti o knižnici';

  @override
  String get analyticsLibraryBreakdown => 'Rozpis knižníc';

  @override
  String get analyticsNoLibrariesAvailable =>
      'Nie sú k dispozícii žiadne knižnice.';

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
  String get adminServerAdministrationTitle => 'Správa servera';

  @override
  String get adminServerPathData => 'Údaje';

  @override
  String get adminServerPathImageCache => 'Vyrovnávacia pamäť obrázkov';

  @override
  String get adminServerPathCache => 'Vyrovnávacia pamäť';

  @override
  String get adminServerPathLogs => 'Denníky';

  @override
  String get adminServerPathMetadata => 'Metadáta';

  @override
  String get adminServerPathTranscode => 'Prekódovanie';

  @override
  String get adminServerPathWeb => 'Web';

  @override
  String get adminNoServerPathsReturned =>
      'Tento server nevrátil žiadne cesty.';

  @override
  String adminPercentUsed(int percent) {
    return '$percent % využité';
  }

  @override
  String get userActivity => 'Aktivita používateľov';

  @override
  String get systemEvents => 'Systémové udalosti';

  @override
  String get needsAttention => 'Vyžaduje pozornosť';

  @override
  String get homeVideos => 'Domáce videá';

  @override
  String get mixedContent => 'Zmiešaný obsah';

  @override
  String get homeVideosAndPhotos => 'Domáce videá a fotografie';

  @override
  String get mixedMoviesAndShows => 'Zmiešané filmy a seriály';

  @override
  String get dolbyVision => 'Dolby Vision';

  @override
  String get noRecordingsFound => 'Nenašli sa žiadne nahrávky';

  @override
  String noImagePagesFoundInArchive(String extension) {
    return 'V archíve .$extension sa nenašli žiadne obrázkové strany.';
  }

  @override
  String embeddedRendererFailed(int code, String description) {
    return 'Vstavané vykresľovanie zlyhalo ($code): $description';
  }

  @override
  String epubRendererFailed(int code, String description) {
    return 'Vykresľovanie EPUB zlyhalo ($code): $description';
  }

  @override
  String missingLocalFileForReader(String uri) {
    return 'Chýba lokálny súbor pre čítačku: $uri';
  }

  @override
  String httpStatusWhileOpeningBookData(int status, String uri) {
    return 'HTTP $status pri otváraní údajov knihy z $uri';
  }

  @override
  String get noReadableBookEndpointAvailable =>
      'Nie je dostupný žiadny čitateľný koncový bod knihy';

  @override
  String unsupportedComicArchiveFormat(String extension) {
    return 'Nepodporovaný formát komiksového archívu: .$extension';
  }

  @override
  String get cbrExtractionPluginUnavailable =>
      'Plugin na rozbaľovanie CBR nie je na tejto platforme dostupný.';

  @override
  String get failedToExtractCbrArchive => 'Nepodarilo sa rozbaliť archív .cbr.';

  @override
  String get cb7ExtractionUnavailable =>
      'Rozbaľovanie CB7 nie je na tejto platforme dostupné.';

  @override
  String get cb7ExtractionPluginUnavailable =>
      'Plugin na rozbaľovanie CB7 nie je na tejto platforme dostupný.';

  @override
  String get autoHdrSwitching => 'Automatické prepínanie HDR';

  @override
  String get autoHdrSwitchingDescription =>
      'Automaticky zapnúť HDR pri prehrávaní HDR videa a po ukončení obnoviť režim zobrazenia.';

  @override
  String get whenFullscreen => 'Na celej obrazovke';

  @override
  String get changeArtwork => 'Zmeniť obrázok';

  @override
  String get missing => 'Chýba';

  @override
  String get clearAllArtworkButton => 'Vymazať všetky obrázky?';

  @override
  String get clearAllArtworkWarning =>
      'Naozaj chcete vymazať všetky stiahnuté obrázky?';

  @override
  String get confirmClear => 'Potvrdiť vymazanie';

  @override
  String confirmClearMessage(String itemType) {
    return 'Naozaj chcete vymazať položku „$itemType“?';
  }

  @override
  String get uploadButton => 'Nahrať?';

  @override
  String get resolutionLabel => 'Rozlíšenie: ';

  @override
  String get onlyShowInterfaceLanguage =>
      'Zobrazovať len obrázky v jazyku rozhrania';

  @override
  String get confirmClearAll => 'Potvrdiť vymazanie všetkého';

  @override
  String get imageUploadSuccess => 'Obrázok bol úspešne nahraný!';

  @override
  String imageUploadFailed(String error) {
    return 'Nepodarilo sa nahrať obrázok: $error';
  }

  @override
  String imageDownloadFailed(String error) {
    return 'Nepodarilo sa nastaviť obrázok: $error';
  }

  @override
  String imageDeleteFailed(String error) {
    return 'Nepodarilo sa odstrániť obrázok: $error';
  }

  @override
  String clearAllArtworkFailed(String error) {
    return 'Nepodarilo sa vymazať všetky obrázky: $error';
  }

  @override
  String get yes => 'Áno';

  @override
  String get posterCategory => 'Plagát';

  @override
  String get backdropsCategory => 'Pozadia';

  @override
  String get bannerCategory => 'Banner';

  @override
  String get logoCategory => 'Logo';

  @override
  String get thumbnailCategory => 'Miniatúra';

  @override
  String get artCategory => 'Grafika';

  @override
  String get discArtCategory => 'Grafika disku';

  @override
  String get screenshotCategory => 'Snímka obrazovky';

  @override
  String get boxCoverCategory => 'Predná strana obalu';

  @override
  String get boxRearCoverCategory => 'Zadná strana obalu';

  @override
  String get menuArtCategory => 'Grafika ponuky';

  @override
  String get confirmItemPoster => 'plagát';

  @override
  String get confirmItemBackdrop => 'pozadie';

  @override
  String get confirmItemBanner => 'banner';

  @override
  String get confirmItemLogo => 'logo';

  @override
  String get confirmItemThumbnail => 'miniatúra';

  @override
  String get confirmItemArt => 'grafika';

  @override
  String get confirmItemDiscArt => 'grafika disku';

  @override
  String get confirmItemScreenshot => 'snímka obrazovky';

  @override
  String get confirmItemBoxCover => 'predná strana obalu';

  @override
  String get confirmItemBoxRearCover => 'zadná strana obalu';

  @override
  String get confirmItemMenuArt => 'grafika ponuky';

  @override
  String get resolutionAll => 'Všetky';

  @override
  String get resolutionHigh => 'Vysoké (1080p+)';

  @override
  String get resolutionMedium => 'Stredné (720p)';

  @override
  String get resolutionLow => 'Nízke (<720p)';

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
  String get audiobookTimeline => 'Časová os';

  @override
  String get audiobookTimelineEmpty => 'Časová os je prázdna';

  @override
  String get audiobookFocusedTimeline => 'Zameraná časová os';

  @override
  String get audiobookFullTimeline => 'Full Timeline';

  @override
  String get audiobookExportBookmarks => 'Exportovať záložky';

  @override
  String get audiobookExportNotes => 'Exportovať poznámky';

  @override
  String get audiobookExportAll => 'Exportovať všetko';

  @override
  String audiobookExportSuccess(String path) {
    return 'Exportované do $path';
  }

  @override
  String audiobookExportFailed(String error) {
    return 'Export zlyhal: $error';
  }

  @override
  String get audiobookLyrics => 'Text';

  @override
  String get audiobookAddBookmark => 'Pridať záložku';

  @override
  String get audiobookAddNote => 'Pridať poznámku';

  @override
  String get audiobookEditNote => 'Upraviť poznámku';

  @override
  String get audiobookNoteHint => 'Napíšte poznámku k tomuto momentu';

  @override
  String get audiobookSleepTimer => 'Časovač vypnutia';

  @override
  String get audiobookSleepOff => 'Vypnuté';

  @override
  String get audiobookSleepEndOfChapter => 'Koniec kapitoly';

  @override
  String get audiobookSleepCustom => 'Vlastné';

  @override
  String audiobookSleepRemaining(String remaining) {
    return 'zostáva $remaining';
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
  String get audiobookPlaybackSpeed => 'Rýchlosť prehrávania';

  @override
  String get audiobookRemainingTime => 'Zostáva';

  @override
  String get audiobookElapsedTime => 'Uplynulo';

  @override
  String audiobookSkipBackSeconds(int seconds) {
    return 'Späť o $seconds s';
  }

  @override
  String audiobookSkipForwardSeconds(int seconds) {
    return 'Vpred o $seconds s';
  }

  @override
  String get audiobookPreviousChapter => 'Predchádzajúca kapitola';

  @override
  String get audiobookNextChapter => 'Ďalšia kapitola';

  @override
  String audiobookChapterIndicator(int current, int total) {
    return 'Kapitola $current z $total';
  }

  @override
  String get audiobookNoChapters => 'Žiadne kapitoly';

  @override
  String get audiobookNoBookmarks => 'Zatiaľ žiadne záložky';

  @override
  String get audiobookNoNotes => 'Zatiaľ žiadne poznámky';

  @override
  String audiobookBookmarkAdded(String position) {
    return 'Záložka pridaná na $position';
  }

  @override
  String get audiobookSpeedReset => 'Obnoviť na 1.0x';

  @override
  String audiobookSpeedCustomLabel(String value) {
    return '${value}x';
  }

  @override
  String get audiobookSave => 'Uložiť';

  @override
  String get audiobookCancel => 'Zrušiť';

  @override
  String get audiobookDelete => 'Vymazať';

  @override
  String get subtitlePreferencesDescription =>
      'Zmeňte režimy titulkov, predvolené jazyky, vzhľad a možnosti vykresľovania.';

  @override
  String get subtitleRendering => 'Vykresľovanie titulkov';

  @override
  String get displayOptions => 'Možnosti zobrazenia';

  @override
  String get releaseDateAscending => 'Dátum vydania (vzostupne)';

  @override
  String get releaseDateDescending => 'Dátum vydania (zostupne)';

  @override
  String get groupContributions => 'Zoskupiť podiely';

  @override
  String get groupMultipleRoles => 'Zoskupiť viacero rolí';

  @override
  String get libraryWriteAccessWarningTitle =>
      'Upozornenie na prístup na zápis do knižnice';

  @override
  String get libraryWriteAccessHowToFix => 'Ako to opraviť:';

  @override
  String get libraryWriteAccessFixSteps =>
      '1. Udeľte servisnému používateľovi Jellyfin (napr. jellyfin alebo Docker PUID/PGID) oprávnenia na zápis do priečinkov vašej mediálnej knižnice na serveri.\n\n2. Alebo v nástenke Jellyfin prejdite do sekcie Libraries, upravte túto knižnicu a vypnite možnosť „Save artwork into media folders“, aby sa obrázky ukladali do internej databázy Jellyfin.';

  @override
  String get dismiss => 'Zavrieť';

  @override
  String libraryWriteAccessProactiveBody(
    String libraryName,
    String failedPath,
  ) {
    return 'Vaša knižnica „$libraryName“ je nastavená tak, aby ukladala obrázky priamo do mediálnych priečinkov (možnosť „Save artwork into media folders“ je zapnutá). Jellyfin však otestoval prístup na zápis a nemá oprávnenie zapisovať súbory do tohto adresára:\n\n$failedPath';
  }

  @override
  String get libraryWriteAccessReactiveBody =>
      'Zdá sa, že Jellyfin nedokázal aktualizovať obrázky. Vaša knižnica je nastavená tak, aby ukladala obrázky priamo do mediálnych priečinkov (možnosť „Save artwork into media folders“ je zapnutá). Táto chyba sa zvyčajne vyskytuje, keď serverový proces Jellyfin nemá oprávnenie zapisovať súbory do vašich mediálnych adresárov.';

  @override
  String get replay => 'Prehrať znova';

  @override
  String get fileInformation => 'Informácie o súbore';

  @override
  String fileSizeFormat(Object size, Object format) {
    return 'Veľkosť: $size  •  Formát: $format';
  }

  @override
  String dateCreatedFormat(Object date) {
    return 'Date Added: $date';
  }

  @override
  String showAllAudioTracks(int count) {
    return 'Zobraziť všetky zvukové stopy ($count)';
  }

  @override
  String showAllSubtitleTracks(int count) {
    return 'Zobraziť všetky stopy titulkov ($count)';
  }

  @override
  String get checkingDirectPlay =>
      'Kontroluje sa možnosť priameho prehrávania...';

  @override
  String get directPlayCapabilityLabel => 'Možnosť priameho prehrávania: ';

  @override
  String get forced => 'Vynútené';

  @override
  String get transcodeContainerNotSupported =>
      'Prehrávač nepodporuje formát kontajnera.';

  @override
  String get transcodeVideoCodecNotSupported =>
      'Kodek videa nie je podporovaný.';

  @override
  String get transcodeAudioCodecNotSupported =>
      'Kodek zvuku nie je podporovaný.';

  @override
  String get transcodeSubtitleCodecNotSupported =>
      'Formát titulkov nie je podporovaný (vyžaduje vypálenie do obrazu).';

  @override
  String get transcodeAudioProfileNotSupported =>
      'Profil zvuku nie je podporovaný.';

  @override
  String get transcodeVideoProfileNotSupported =>
      'Profil videa nie je podporovaný.';

  @override
  String get transcodeVideoLevelNotSupported =>
      'Úroveň videa nie je podporovaná.';

  @override
  String get transcodeVideoResolutionNotSupported =>
      'Toto zariadenie nepodporuje rozlíšenie videa.';

  @override
  String get transcodeVideoBitDepthNotSupported =>
      'Bitová hĺbka videa nie je podporovaná.';

  @override
  String get transcodeVideoFramerateNotSupported =>
      'Snímková frekvencia videa nie je podporovaná.';

  @override
  String get transcodeContainerBitrateExceedsLimit =>
      'Bitový tok súboru prekračuje limit streamovania prehrávača.';

  @override
  String get transcodeVideoBitrateExceedsLimit =>
      'Bitový tok videa prekračuje limit streamovania.';

  @override
  String get transcodeAudioBitrateExceedsLimit =>
      'Bitový tok zvuku prekračuje limit streamovania.';

  @override
  String get transcodeAudioChannelsNotSupported =>
      'Počet zvukových kanálov nie je podporovaný.';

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
  String get sortAlphabetical => 'Abecedne';

  @override
  String get sortReleaseAscending => 'Poradie vydania (vzostupne)';

  @override
  String get sortReleaseDescending => 'Poradie vydania (zostupne)';

  @override
  String get sortCustomDragDrop => 'Vlastné (ťahaním myšou)';

  @override
  String sortCurrent(String option) {
    return 'Sort: $option';
  }

  @override
  String get playlistSortOptions => 'Možnosti zoradenia playlistu';

  @override
  String playlistSortPill(String sort) {
    return 'Sort: $sort';
  }

  @override
  String playlistFilterPill(String filter) {
    return 'Filter: $filter';
  }

  @override
  String get resetSort => 'Obnoviť zoradenie';

  @override
  String rewatchSeasonEpisode(int season, int episode) {
    return 'Pozrieť znova S$season:E$episode';
  }

  @override
  String get rewatchPlaylist => 'Pozrieť playlist znova';

  @override
  String get noSubtitlesFound => 'Nenašli sa žiadne titulky.';

  @override
  String get adminControls => 'Ovládanie správcu';

  @override
  String get impellerRendering => 'Vykresľovací engine (Impeller)';

  @override
  String get impellerRenderingSubtitle =>
      'Impeller je moderný GPU renderer Flutteru pre plynulejšie animácie a menej trhania. Na niektorých TV boxoch a starších GPU môže spôsobovať chyby zobrazenia alebo čierne video; v takom prípade ho vypnite. Automatický vyberie najlepšiu predvoľbu pre vaše zariadenie. Zmena sa prejaví po reštarte Moonfin.';

  @override
  String get impellerAuto => 'Automatický';

  @override
  String get impellerOn => 'Zapnuté';

  @override
  String get impellerOff => 'Vypnuté';

  @override
  String get impellerRestartTitle => 'Vyžaduje sa reštart';

  @override
  String get impellerRestartMessage =>
      'Moonfin sa musí reštartovať, aby sa zmenil vykresľovací engine. Zatvorte teraz aplikáciu a znova ju otvorte.';

  @override
  String get impellerCloseNow => 'Zatvoriť aplikáciu';

  @override
  String get adminRefreshLibrary => 'Obnoviť knižnicu';

  @override
  String get adminRefreshAllLibraries => 'Obnoviť všetky knižnice';

  @override
  String get adminRepoSortDateOldest => 'Dátum pridania (najstaršie prvé)';

  @override
  String get adminRepoSortDateNewest => 'Dátum pridania (najnovšie prvé)';

  @override
  String get adminRepoSortNameAsc => 'Abecedne (A – Z)';

  @override
  String get adminRepoSortNameDesc => 'Abecedne (Z – A)';

  @override
  String adminAnalyticsLoadingProgress(int percentage) {
    return 'Načítava sa analytika servera... $percentage %';
  }

  @override
  String get adminLibChapterImageResolutionMatchSource => 'Podľa zdroja';

  @override
  String get imdbTop250Movies => 'IMDb Top 250 filmov';

  @override
  String get imdbTop250TvShows => 'IMDb Top 250 seriálov';

  @override
  String get imdbMostPopularMovies => 'Najpopulárnejšie filmy na IMDb';

  @override
  String get imdbMostPopularTvShows => 'Najpopulárnejšie seriály na IMDb';

  @override
  String get imdbLowestRatedMovies => 'Najhoršie hodnotené filmy na IMDb';

  @override
  String get imdbTopEnglishMovies =>
      'Najlepšie hodnotené anglické filmy na IMDb';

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
  String get filterTrailers => 'Ukážky';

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
  String get seerrOriginalLanguage => 'Pôvodný jazyk';

  @override
  String get seerrRuntime => 'Dĺžka';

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
  String get setupStyleModern => 'Moderný';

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
  String get autoDownloadKeepAll => 'Všetky';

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
  String get downloadNotificationRunning => 'Sťahovanie';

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
  String get animationSpeedMedium => 'Stredná';

  @override
  String get animationSpeedFast => 'Fast';

  @override
  String get animationSpeedOff => 'Vypnuté';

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
  String get bottomNavbarTabsAvailable => 'Dostupné';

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
  String get integrations => 'integrácií';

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
  String get settingsAdvancedSection => 'Pokročilé';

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
  String get playlistSortReleaseDate => 'Dátum vydania';

  @override
  String get playlistSortCriticRating => 'Critic Rating';

  @override
  String get playlistSortRuntime => 'Dĺžka';

  @override
  String get playlistSortLastPlayed => 'Naposledy hrané';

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
  String get librarySortAlbum => 'album';

  @override
  String get librarySortArtist => 'Artist';

  @override
  String get librarySortTrackNumber => 'Track Number';

  @override
  String get librarySortGenre => 'Žáner';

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
  String get recordPromptNow => 'Teraz';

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
  String get siloApproveSignInApprove => 'schváliť';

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
  String get calendarSettingsView => 'Zobraziť';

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
  String get calendarSettingsSpecials => 'Špeciálne ponuky';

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
  String get calendarSettingsActions => 'Akcie';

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
  String get afterHoursPlay => 'Prehrať';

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
  String get afterHoursStart => 'Začiatok';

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
  String get sharedKeep => 'Udržujte';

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
  String get originalTitleModeOff => 'Vypnuté';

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
}
