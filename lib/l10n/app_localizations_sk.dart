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
  String get animeMarkerFiller => 'Výplň';

  @override
  String get animeMarkerMixed => 'Zmiešané';

  @override
  String get animeMarkerAnimeCanon => 'Anime Canon';

  @override
  String get animeMarkerMangaCanon => 'Kánon mangy';

  @override
  String get animeMarkerSubbed => 'Titulkované';

  @override
  String get animeMarkerDubbed => 'Dubované';

  @override
  String get animeMarkerSubbedAndDubbed => 'Titulkové/Dubované';

  @override
  String get animeMarkerSubbedShort => 'Titulky';

  @override
  String get animeMarkerDubbedShort => 'Dubbing';

  @override
  String get animeMarkerSubbedAndDubbedShort => 'Titulky/Dubbing';

  @override
  String get animeMarkerPending => 'Čaká na spracovanie';

  @override
  String get animeMarkerRecap => 'Rekapitulácia';

  @override
  String get interfaceLanguage => 'Jazyk rozhrania';

  @override
  String get systemLanguageDefault => 'Predvolené systémom';

  @override
  String get signIn => 'Prihlásiť sa';

  @override
  String get signingIn => 'Prihlasovanie.....';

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
      'Alebo to naskenujte telefónom, ktorý je prihlásený k vášmu serveru';

  @override
  String get quickConnectTapOrScanHint =>
      'Ťuknutím schváľte vo svojom prehliadači alebo to naskenujte iným zariadením';

  @override
  String get timesUpTitle => 'Čas vypršal';

  @override
  String get timesUpMessage => 'Tento účet momentálne nie je k dispozícii.';

  @override
  String timesUpMessageNamed(String name) {
    return 'Účet používateľa $name momentálne nie je k dispozícii.';
  }

  @override
  String timesUpBackIn(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Späť o $minutes minút',
      one: 'Späť o 1 minútu',
    );
    return '$_temp0';
  }

  @override
  String timesUpResumesToday(String time) {
    return 'Dnes ho môžete znova použiť o $time.';
  }

  @override
  String timesUpResumesTomorrow(String time) {
    return 'Zajtra o $time to môžete použiť znova.';
  }

  @override
  String timesUpResumesOn(String day, String time) {
    return 'Môžete to znova použiť v $day o $time.';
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
      'Tento účet sa momentálne nemôže prihlásiť. Môže byť mimo povolených hodín, uzamknutý alebo zakázaný. Skúste to neskôr alebo sa obráťte na správcu.';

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
  String get signedInOnThisDevice => 'Prihlásený na tomto zariadení';

  @override
  String get pinRequired => 'Vyžaduje sa PIN';

  @override
  String get passwordRequired => 'Vyžaduje sa heslo';

  @override
  String continueAsUser(String name) {
    return 'Pokračovať ako $name';
  }

  @override
  String switchToUser(String name) {
    return 'Prepnúť na $name';
  }

  @override
  String signedInAsOnServer(String user, String server) {
    return 'Prihlásený ako $user na serveri $server';
  }

  @override
  String get accountActive => 'Aktívne';

  @override
  String get profilePictureChange => 'Zmeniť obrázok';

  @override
  String get profilePictureRemove => 'Odstrániť obrázok';

  @override
  String get profilePictureEditHint => 'Zmeniť profilový obrázok';

  @override
  String profilePictureUnsupported(String server) {
    return 'Tento obrázok nie je možné použiť ako profilový obrázok na serveri $server';
  }

  @override
  String get profilePictureFailed =>
      'Nepodarilo sa aktualizovať profilový obrázok';

  @override
  String get avatarPickerTitle => 'Vybrať avatar';

  @override
  String get avatarPickerSubtitle =>
      'Tento obrázok sa stane vaším profilovým obrázkom na tomto serveri.';

  @override
  String get avatarPickerPeople => 'Osoby';

  @override
  String get avatarPickerAnimals => 'Zvieratá';

  @override
  String get avatarPickerUse => 'Použiť tento avatar';

  @override
  String get avatarPickerUpdated => 'Profilový obrázok aktualizovaný';

  @override
  String get avatarPickerUploadPhoto => 'Nahrať fotografiu';

  @override
  String get avatarPickerNow => 'Teraz';

  @override
  String get avatarPickerNew => 'Nový';

  @override
  String get avatarPickerYourPicture => 'Váš aktuálny obrázok';

  @override
  String get avatarPickerKeepCurrent => 'Ponechať aktuálny obrázok';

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
  String get detailScreenStyle => 'Štýl obrazovky podrobností';

  @override
  String get detailScreenStyleSubtitle =>
      'Ako vyzerá film alebo seriál po otvorení.';

  @override
  String detailScreenStyleTreeDescription(String themeName) {
    return 'Používa sa pre hudbu, knihy a zoznamy skladieb, kým je zapnuté rozloženie témy $themeName';
  }

  @override
  String get detailScreenStyleMoonfin => 'Klasický';

  @override
  String get detailScreenStyleModern => 'Moderný';

  @override
  String get detailScreenStyleSpotlight => 'Reflektor';

  @override
  String get spotlightMoreActions => 'Ďalšie akcie';

  @override
  String get spotlightCastCrewStudios => 'Obsadenie, štáb a štúdiá';

  @override
  String get spotlightChaptersExtras => 'Kapitoly a bonusy';

  @override
  String get spotlightFileDetails => 'Podrobnosti o súbore';

  @override
  String get spotlightSimilarRecommendations => 'Podobné a odporúčania';

  @override
  String get spotlightSeasonsEpisodes => 'Série a epizódy';

  @override
  String get spotlightMoreEpisodes => 'Ďalšie epizódy';

  @override
  String get spotlightFilmography => 'Filmografia';

  @override
  String get spotlightCollectionsCard => 'zbierky';

  @override
  String get spotlightPlaylistOrder => 'Poradie v zozname';

  @override
  String get spotlightMoviesAndShows => 'Filmy a seriály';

  @override
  String get spotlightSimilarSeerr => 'Podobné (Seerr)';

  @override
  String get spotlightRecommendationsSeerr => 'Odporúčania (Seerr)';

  @override
  String spotlightPeopleCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count osôb',
      few: '$count osoby',
      one: '1 osoba',
    );
    return '$_temp0';
  }

  @override
  String spotlightFactsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count faktov',
      few: '$count fakty',
      one: '1 fakt',
    );
    return '$_temp0';
  }

  @override
  String spotlightTagsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count štítkov',
      few: '$count štítky',
      one: '1 štítok',
    );
    return '$_temp0';
  }

  @override
  String spotlightStudiosCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count štúdií',
      few: '$count štúdiá',
      one: '1 štúdio',
    );
    return '$_temp0';
  }

  @override
  String spotlightChaptersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kapitol',
      few: '$count kapitoly',
      one: '1 kapitola',
    );
    return '$_temp0';
  }

  @override
  String spotlightExtrasCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bonusov',
      few: '$count bonusy',
      one: '1 bonus',
    );
    return '$_temp0';
  }

  @override
  String spotlightSeasonsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sérií',
      few: '$count série',
      one: '1 séria',
    );
    return '$_temp0';
  }

  @override
  String spotlightEpisodesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count epizód',
      few: '$count epizódy',
      one: '1 epizóda',
    );
    return '$_temp0';
  }

  @override
  String spotlightMoviesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count filmov',
      few: '$count filmy',
      one: '1 film',
    );
    return '$_temp0';
  }

  @override
  String spotlightShowsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count seriálov',
      few: '$count seriály',
      one: '1 seriál',
    );
    return '$_temp0';
  }

  @override
  String spotlightTracksCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count stôp',
      few: '$count stopy',
      one: '1 stopa',
    );
    return '$_temp0';
  }

  @override
  String spotlightItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count položiek',
      few: '$count položky',
      one: '1 položka',
    );
    return '$_temp0';
  }

  @override
  String spotlightAlbumsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count albumov',
      few: '$count albumy',
      one: '1 album',
    );
    return '$_temp0';
  }

  @override
  String spotlightCollectionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kolekcií',
      few: '$count kolekcie',
      one: '1 kolekcia',
    );
    return '$_temp0';
  }

  @override
  String spotlightTitlesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count titulov',
      few: '$count tituly',
      one: '1 titul',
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
  String get detailScreenStyleQuickLook => 'Rýchly náhľad';

  @override
  String get detailScreenStyleFrost => 'Mrazivý';

  @override
  String get detailScreenStyleMarquee => 'Markíza';

  @override
  String get quickLookOpenFullPage => 'Otvoriť celú stránku';

  @override
  String get quickLookBackToClose => 'Zatvoriť tlačidlom Späť';

  @override
  String quickLookSeasonPlayed(int played, int total) {
    return '$played z $total';
  }

  @override
  String get expandedTabs => 'Rozbalené karty';

  @override
  String get expandedTabsSubtitle =>
      'Automaticky zobrazovať obsah karty pri prechádzaní kartami. Vypnite, ak chcete karty otvárať a zatvárať ručne.';

  @override
  String get showTechnicalDetails => 'Zobraziť technické podrobnosti';

  @override
  String get showTechnicalDetailsSubtitle =>
      'Zobraziť kodek, rozlíšenie a informácie o streame v súhrne bannera';

  @override
  String get detailShowFullDate => 'Zobraziť celý dátum';

  @override
  String get detailShowFullDateSubtitle =>
      'Zobraziť na stránkach podrobností celý dátum vydania alebo vysielania namiesto samotného roka';

  @override
  String get recommendationSystem => 'Systém odporúčaní';

  @override
  String get recommendationSystemSubtitle =>
      'Použite algoritmus miestnej knižnice Odporúčania Moonfin, Odporúčania servera z vášho mediálneho servera alebo online metriky podobnosti TMDb. Poznámka: Online odporúčania vyžadujú integráciu so Seerr.';

  @override
  String get recommendationSystemMoonfin => 'Moonfin odporúča';

  @override
  String get recommendationSystemJellyfin => 'Odporúčania servera';

  @override
  String get recommendationSystemTmdb => 'Podobnosť TMDb';

  @override
  String get recommendationSystemHybrid => 'Hybridné';

  @override
  String get recommendationsApplyParentalRatingCap =>
      'Použiť limit vekového hodnotenia na odporúčania';

  @override
  String get recommendationsApplyParentalRatingCapSubtitle =>
      'Obmedziť návrhy funkcie Moonfin odporúča podľa rodičovského hodnotenia cieľového média';

  @override
  String get interfaceStyle => 'Štýl rozhrania';

  @override
  String get interfaceStyleSubtitle =>
      'Automatický sa prispôsobí vášmu zariadeniu. Vyberte Apple alebo Material, ak chcete vzhľad vynútiť.';

  @override
  String get appIcon => 'Ikona aplikácie';

  @override
  String get appIconClassic => 'Klasický';

  @override
  String get appIconDeepSea => 'Hlboké more';

  @override
  String get appIconPearl => 'Perla';

  @override
  String get appIconAurora => 'Polárna žiara';

  @override
  String get appIconDusk => 'Súmrak';

  @override
  String get appIconEmber => 'Žeravý uhlík';

  @override
  String get appIconLagoon => 'Lagúna';

  @override
  String get appIconGilded => 'Pozlátená';

  @override
  String get appIconNeon => 'Neón';

  @override
  String get appIconGraphite => 'Grafit';

  @override
  String get appIconBlossom => 'Kvet';

  @override
  String get appIconStarlight => 'Hviezdne svetlo';

  @override
  String get appIconAndroidCloses =>
      'Moonfin sa zatvorí, aby zmenil svoju ikonu. Otvorte ho znova cez novú ikonu.';

  @override
  String get interfaceStyleAutomatic => 'Automatický';

  @override
  String get interfaceStyleApple => 'Apple';

  @override
  String get interfaceStyleMaterial => 'Material';

  @override
  String get interfaceLayout => 'Rozloženie rozhrania';

  @override
  String get interfaceLayoutSubtitle =>
      'Prepísať rozpoznané rozloženie, ak je toto zariadenie nesprávne detegované. Aby sa zmeny prejavili, reštartujte Moonfin.';

  @override
  String get interfaceLayoutAutomatic => 'Automatický';

  @override
  String get interfaceLayoutTv => 'TV';

  @override
  String get interfaceLayoutDesktop => 'Počítač';

  @override
  String get interfaceLayoutPhone => 'Telefón';

  @override
  String get glassQuality => 'Kvalita skla';

  @override
  String get oledMode => 'Režim OLED';

  @override
  String get oledModeSubtitle =>
      'Prehĺbiť čiernu a zvýrazniť grafiku. Najlepšie pre displeje OLED.';

  @override
  String get oledModeSubtle => 'Jemný';

  @override
  String get oledModeVivid => 'Živý';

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
      'Režim Auto zmeria výkon tohto zariadenia a na zariadeniach s menšou pamäťou obmedzí načítanie, čím udrží v pamäti menej obrázkov a upútavky ponechá ako statické obrázky. Úplne sa prejaví pri ďalšom spustení.';

  @override
  String get performanceModeAuto => 'Automatická';

  @override
  String get performanceModeStandard => 'Štandardný';

  @override
  String get performanceModeReduced => 'Znížený';

  @override
  String get rendererMode => 'Vykresľovač';

  @override
  String get rendererModeSubtitle =>
      'Režim Auto používa Impeller na zariadeniach, ktorých grafika ho zvláda plynule, a Skia všade inde. Ak animácie alebo video vyzerajú nesprávne, vyberte Skia. Prejaví sa pri ďalšom spustení.';

  @override
  String get rendererModeAuto => 'Automatická';

  @override
  String get rendererModeSkia => 'Skia';

  @override
  String get trailerPreviewHeldBack =>
      'Vypnuté, pretože výkon je pre toto zariadenie nastavený na Znížený';

  @override
  String get settingsAppearanceThemeSubtitle =>
      'Použite úplne vlastný motív a prepínajte medzi používateľským rozhraním inšpirovaným systémom Apple alebo Material.';

  @override
  String get customThemeTitle => 'Vlastná téma';

  @override
  String get customThemeSubtitle =>
      'Vlastné témy menia vizuálne prvky v celej aplikácii Moonfin. Vyberte si možnosť, ktorá vyhovuje vášmu štýlu.';

  @override
  String get keyboardStyle => 'Štýl klávesnice';

  @override
  String get keyboardStyleDescription =>
      'Natívna používa vlastnú klávesnicu vášho TV. Klasická je pôvodná klávesnica Moonfin. Sklenená je matný panel s väčšími klávesmi. Uchytená vypĺňa spodnú časť obrazovky a nad klávesmi zobrazuje zadávaný text.';

  @override
  String get keyboardStyleNative => 'Natívna';

  @override
  String get keyboardStyleClassic => 'Klasický';

  @override
  String get keyboardStyleGlass => 'Sklo';

  @override
  String get keyboardStyleDocked => 'Ukotvená';

  @override
  String get keyboardSpace => 'medzerník';

  @override
  String get keyboardHoldForAccents => 'podržte pre diakritiku';

  @override
  String get keyboardClose => 'zavrieť';

  @override
  String get controller => 'Ovládač';

  @override
  String get gamepadNavigation => 'Navigácia herným ovládačom';

  @override
  String get gamepadNavigationDescription =>
      'Povoliť pripojenému hernému ovládaču presúvať výber a vyberať položky';

  @override
  String get themeMoonfin => 'Moonfin';

  @override
  String get themeMoonfinSubtitle => 'Pôvodný čistý predvolený vzhľad Moonfin.';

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
  String get signInWithPlex => 'Prihlásiť sa cez Plex';

  @override
  String get plexLinkInstructions =>
      'Prejdite na plex.tv/link na ľubovoľnom zariadení a zadajte tento kód';

  @override
  String get plexOpenLink => 'Otvoriť plex.tv/link';

  @override
  String get plexWaitingForApproval => 'Čaká sa na schválenie kódu...';

  @override
  String get plexSignInWithPassword => 'Prihlásiť sa heslom';

  @override
  String get plexVerificationCode => 'Overovací kód';

  @override
  String get plexNoServers => 'V tomto účte sa nenašli žiadne servery Plex';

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
  String get exit => 'Koniec';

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
  String get gameOrientation => 'Orientácia hry';

  @override
  String get gameOrientationSubtitle =>
      'Orientácia obrazovky počas hrania hier';

  @override
  String get landscape => 'Na šírku';

  @override
  String get portrait => 'Na výšku';

  @override
  String get gameEmulatorSettings => 'Nastavenia emulátora';

  @override
  String get gameNoCoreOptions =>
      'Toto jadro nemá žiadne nastaviteľné možnosti.';

  @override
  String get gameHoldToOpenMenu => 'Podržaním otvoríte ponuku';

  @override
  String get gameKeepPlaying => 'Pokračovať v hraní';

  @override
  String get gameSaveAndExit => 'Uložiť a ukončiť';

  @override
  String get gameExitGame => 'Ukončiť hru';

  @override
  String get gameSavingBeforeExit => 'Ukladá sa…';

  @override
  String get gameSaveFailedStillPlaying =>
      'Nepodarilo sa uložiť stav. Hra pokračuje.';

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
  String get seriesStatusUnreleased => 'Nevydané';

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
  String get uiScaleGrandparents => 'Starí rodičia';

  @override
  String get uiScaleGreatGrandparents => 'Prastarí rodičia';

  @override
  String get scrollDirection => 'Smer posúvania';

  @override
  String get scrollDirectionVertical => 'Vertikálny';

  @override
  String get scrollDirectionHorizontal => 'Horizontálny';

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
  String get scrollToTop => 'Posunúť na začiatok';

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
  String get watched => 'Označ ako Pozreté';

  @override
  String get unread => 'Neprečítané';

  @override
  String get unwatched => 'Označ ako Nepozreté';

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
  String get latestComics => 'Najnovšie komiksy';

  @override
  String get comics => 'Komiksy';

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
  String get bookFormatComic => 'Komiks';

  @override
  String get noBooksFound => 'Nenašli sa žiadne knihy';

  @override
  String get noBooksFoundDescription =>
      'Táto knižnica zatiaľ neobsahuje žiadne knihy, audioknihy ani komiksy.';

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
  String get additionalParts => 'Ďalšie časti';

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
  String get restart => 'Prehrať od začiatku';

  @override
  String get readOffline => 'Čítať offline';

  @override
  String get playOffline => 'Hrať offline';

  @override
  String get audio => 'Zvuk';

  @override
  String get subtitles => 'Titulky';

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
  String get finalizingDownload => 'Dokončuje sa…';

  @override
  String get queuedDownload => 'Vo fronte';

  @override
  String queuedMoreCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ešte $count vo fronte',
      few: 'Ešte $count vo fronte',
      one: 'Ešte 1 vo fronte',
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
  String get goToAlbumOrArtist => 'Prejsť na album alebo interpreta';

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
    return 'Odstránenie zlyhalo s nasledujúcou chybou: $error';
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
  String get noOtherAudioTracks => 'Žiadne ďalšie zvukové stopy';

  @override
  String get subtitleTrack => 'Titulková stopa';

  @override
  String get none => 'Žiadne';

  @override
  String get downloadSubtitlesLabel => 'Stiahnite si titulky...';

  @override
  String get searchOpenSubtitlesPlugin => 'Hľadať cez OpenSubtitles';

  @override
  String get downloadSubtitles => 'Stiahnite si titulky';

  @override
  String get searchingSubtitles => 'Hľadajú sa titulky…';

  @override
  String get fetchingSubtitles => 'Načítavajú sa titulky';

  @override
  String get downloadingSubtitle => 'Sťahujú sa titulky…';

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
  String get downloadQualityHigh => 'Vysoká';

  @override
  String get downloadQualityMedium => 'Stredná';

  @override
  String get downloadQualityLow => 'Nízka';

  @override
  String get downloadQualityMobile => 'Mobil';

  @override
  String get originalFileNoReencoding => 'Pôvodný súbor, žiadne prekódovanie';

  @override
  String get originalFilesNoReencoding => 'Pôvodné súbory, žiadne prekódovanie';

  @override
  String get noEpisodesLoaded => 'Neboli načítané žiadne epizódy';

  @override
  String get downloadScopeTitle => 'Čo stiahnuť';

  @override
  String get downloadAllEpisodes => 'Všetky epizódy';

  @override
  String get downloadUnwatchedEpisodes => 'Všetky nepozreté epizódy';

  @override
  String get downloadAllMovies => 'Všetky filmy';

  @override
  String get downloadUnwatchedMovies => 'Všetky nepozreté filmy';

  @override
  String get downloadAllItems => 'Všetky položky';

  @override
  String get downloadUnwatchedItems => 'Všetky nepozreté položky';

  @override
  String get downloadScopeLoading => 'Načítavajú sa položky...';

  @override
  String get downloadScopeLoadFailed =>
      'Nepodarilo sa načítať položky na stiahnutie';

  @override
  String downloadEstimateTotal(String size) {
    return '~$size celkovo';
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
    return '$size celkovo';
  }

  @override
  String downloadEstimateUnknownCount(int count) {
    return 'neznáme: $count';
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
  String get starring => 'HRAJÚ';

  @override
  String get directors => 'REŽISÉRI';

  @override
  String get writer => 'SCENÁRISTA';

  @override
  String get writers => 'SCENÁRISTI';

  @override
  String get episodeDirector => 'Režisér epizódy';

  @override
  String episodeDirectorWithRole(String role) {
    return '$role (Režisér epizódy)';
  }

  @override
  String get episodeWriter => 'Scenárista epizódy';

  @override
  String episodeWriterWithRole(String role) {
    return '$role (Scenárista epizódy)';
  }

  @override
  String get guestStar => 'Hosťujúca hviezda';

  @override
  String guestStarWithRole(String role) {
    return '$role (Hosťujúca hviezda)';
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
  String get shuffleAll => 'Prehrať všetko náhodne';

  @override
  String get shuffleAllMusic => 'Prehrať všetku hudbu náhodne';

  @override
  String get carSignInPrompt => 'Prihláste sa do Moonfin v telefóne';

  @override
  String get carServerUnreachable => 'Server je nedostupný';

  @override
  String get carListenNow => 'Počúvať teraz';

  @override
  String get carRecentlyPlayed => 'Nedávno prehrané';

  @override
  String get carInstantMix => 'Okamžitý mix';

  @override
  String downloadsCount(int count) {
    return '$count stiahnutí';
  }

  @override
  String get perfectMatch => 'Perfektná zhoda';

  @override
  String get aiTranslated => 'Preložené AI';

  @override
  String get machineTranslated => 'Strojový preklad';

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
  String get playerQueue => 'Front prehrávania';

  @override
  String get playerPreviousQueueItem => 'Predchádzajúca položka vo fronte';

  @override
  String get playerNextQueueItem => 'Ďalšia položka vo fronte';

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
  String get unknownSize => 'Neznáma veľkosť';

  @override
  String get unknownCodec => 'Neznámy kodek';

  @override
  String get playbackInformation => 'Informácie o prehrávaní';

  @override
  String get showMpvStats => 'Zobraziť štatistiky mpv (Shift+I)';

  @override
  String get hideMpvStats => 'Skryť štatistiky mpv (Shift+I)';

  @override
  String get showPlaybackStats => 'Zobraziť štatistiky prehrávania';

  @override
  String get hidePlaybackStats => 'Skryť štatistiky prehrávania';

  @override
  String get playbackStatsNetworkActivity => 'Sieťová aktivita';

  @override
  String get playbackStatsBufferHealth => 'Stav vyrovnávacej pamäte';

  @override
  String get playbackStatsBufferMemory => 'Vyrovnávacia pamäť';

  @override
  String get playbackStatsRebuffers => 'Opätovné načítania';

  @override
  String get keyboardShortcutsTitle => 'Klávesové skratky';

  @override
  String get keyboardShortcutsSubtitle =>
      'Klávesy pre aplikáciu, prehrávač videa a čítačku';

  @override
  String get keyboardShortcutsPlayerHint =>
      'Stlačením ? alebo F1 počas prehrávania videa zobrazíte tento zoznam bez opustenia prehrávača.';

  @override
  String get keyboardShortcutsSectionApp => 'Všade';

  @override
  String get keyboardShortcutsSectionAppScope => 'Na každej obrazovke';

  @override
  String get keyboardShortcutsSectionPlayer => 'Prehrávač videa';

  @override
  String get keyboardShortcutsSectionPlayerScope =>
      'Keď je video otvorené, prehráva sa alebo je pozastavené';

  @override
  String get keyboardShortcutsSectionReader => 'Čítačka kníh a komiksov';

  @override
  String get keyboardShortcutsSectionReaderScope =>
      'Počas čítania knihy alebo komiksu';

  @override
  String get keyNameArrowKeys => 'Šípky';

  @override
  String get keyNameSpace => 'Medzerník';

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
  String get keyNameScrollWheel => 'Koliesko myši';

  @override
  String get shortcutMoveFocus => 'Prechádzať medzi položkami';

  @override
  String get shortcutActivate => 'Otvoriť vybranú položku';

  @override
  String get shortcutGoBack => 'Prejsť späť';

  @override
  String get shortcutToggleFullscreen => 'Zapnúť alebo vypnúť celú obrazovku';

  @override
  String get shortcutQuit => 'Ukončiť Moonfin';

  @override
  String get shortcutPlayPause => 'Prehrať alebo pozastaviť';

  @override
  String get shortcutShowControlsOrPlayPause =>
      'Zobraziť ovládanie, alebo prehrať/pozastaviť, ak je zobrazené';

  @override
  String get shortcutSeekBack => 'Pretočiť späť (podržaním preskočíte viac)';

  @override
  String get shortcutSeekForward =>
      'Pretočiť dopredu (podržaním preskočíte viac)';

  @override
  String get shortcutVolumeUp => 'Zvýšiť hlasitosť';

  @override
  String get shortcutVolumeDown => 'Znížiť hlasitosť';

  @override
  String get shortcutMute => 'Stlmiť alebo zapnúť zvuk';

  @override
  String get shortcutToggleSubtitles => 'Zapnúť alebo vypnúť titulky';

  @override
  String get shortcutSlower => 'Spomaliť';

  @override
  String get shortcutFaster => 'Zrýchliť';

  @override
  String get shortcutPlaybackInfo => 'Zobraziť informácie o prehrávaní';

  @override
  String get shortcutMpvStats => 'Zapnúť alebo vypnúť štatistiky mpv';

  @override
  String get shortcutRecropBlackBars => 'Znova orezať čierne pruhy';

  @override
  String get shortcutLeaveFullscreenOrStop =>
      'Ukončiť celú obrazovku, alebo zastaviť prehrávanie, ak v nej nie ste';

  @override
  String get shortcutHideControls => 'Skryť ovládanie';

  @override
  String get shortcutStopPlayback => 'Zastaviť prehrávanie';

  @override
  String get shortcutNextItem => 'Ďalšia položka';

  @override
  String get shortcutPreviousItem => 'Predchádzajúca položka';

  @override
  String get shortcutSkipSegment =>
      'Preskočiť úvod alebo titulky, keď sa zobrazí možnosť';

  @override
  String get shortcutShowShortcuts => 'Zobraziť tento zoznam';

  @override
  String get shortcutNextPage => 'Ďalšia strana';

  @override
  String get shortcutPreviousPage => 'Predchádzajúca strana';

  @override
  String get shortcutScrollPage => 'Posúvať stranu (e-knihy)';

  @override
  String get shortcutFirstPage => 'Prvá strana alebo začiatok kapitoly';

  @override
  String get shortcutLastPage => 'Posledná strana alebo koniec kapitoly';

  @override
  String get shortcutZoom => 'Priblížiť alebo oddialiť (komiksy)';

  @override
  String get shortcutResetZoom => 'Obnoviť priblíženie (komiksy)';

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
  String get videoRenderer => 'Vykresľovač videa';

  @override
  String get videoRendererDescription =>
      'Natívne okno poskytuje najplynulejší pohyb a posiela HDR na displej bez úprav. Ak sa video správa nesprávne, skúste inú možnosť.';

  @override
  String get videoRendererNativeWindow => 'Natívne okno (odporúčané)';

  @override
  String get videoRendererNativeHdrOnly => 'Natívne okno iba pre HDR';

  @override
  String get videoRendererInApp => 'V aplikácii (staršie)';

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
  String get bookReadingUnavailableTitle => 'Knihy sa na Apple TV nedajú čítať';

  @override
  String get bookReadingUnavailableMessage =>
      'Otvorte ju v aplikácii Moonfin v telefóne, tablete alebo počítači. Audioknihy sa tu prehrávajú aj naďalej.';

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
  String get noProgramData => 'Žiadne údaje o programe';

  @override
  String get liveBadge => 'NAŽIVO';

  @override
  String get liveTvJumpToLive => 'Prejsť na živé vysielanie';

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
    return 'Ďalšie nahrávanie seriálu: $dateTime';
  }

  @override
  String get noUpcomingSeriesRecording =>
      'Nahrávanie seriálu je naplánované, ale programový sprievodca neobsahuje žiadne nadchádzajúce epizódy';

  @override
  String get seriesRecordingSkipsShowing =>
      'Nahrávanie seriálu toto vysielanie preskočí';

  @override
  String get seriesRecordingEpisodesQuestion =>
      'Ktoré epizódy sa majú nahrávať?';

  @override
  String get seriesRecordingAllEpisodes => 'Všetky epizódy';

  @override
  String get seriesRecordingAllEpisodesDescription =>
      'Každé vysielanie vrátane repríz';

  @override
  String get seriesRecordingNotRecordedEpisodes => 'Ešte nenahraté epizódy';

  @override
  String get seriesRecordingNotRecordedEpisodesDescription =>
      'Preskočí epizódy, ktoré už máte v knižnici, a každú epizódu nahrá iba raz';

  @override
  String get seriesRecordingNewEpisodesOnly => 'Iba nové epizódy';

  @override
  String get seriesRecordingNewEpisodesOnlyDescription =>
      'Iba premiéry, bez repríz';

  @override
  String get seriesRecordingSettings => 'Nastavenia seriálu';

  @override
  String get seriesRecordingUpdated => 'Nahrávanie seriálu aktualizované';

  @override
  String get failedToUpdateSeriesRecording =>
      'Nepodarilo sa aktualizovať nahrávanie seriálu';

  @override
  String get recordCurrentEpisode => 'Nahrať túto epizódu';

  @override
  String get recordCurrentProgram => 'Nahrať tento program';

  @override
  String get cancelCurrentRecording => 'Zrušiť toto nahrávanie';

  @override
  String get cancelRecordingAction => 'Zrušiť nahrávanie';

  @override
  String get programSetToRecord => 'Nahrávanie programu je naplánované';

  @override
  String get recordingCancelled => 'Nahrávanie zrušené';

  @override
  String get unableToCreateRecording => 'Nepodarilo sa vytvoriť nahrávku';

  @override
  String get recordSeries => 'Nahrať seriál';

  @override
  String get seriesSetToRecord => 'Nahrávanie seriálu bolo nastavené';

  @override
  String get seriesRecordingCancelled => 'Nahrávanie seriálu bolo zrušené';

  @override
  String get unableToCreateSeriesRecording =>
      'Nepodarilo sa vytvoriť nahrávanie seriálu';

  @override
  String get watch => 'Sledovať';

  @override
  String get watchChannelLive => 'Sledovať kanál naživo';

  @override
  String get liveTvWatchFromStart => 'Sledovať od začiatku';

  @override
  String get liveTvRecordingFromStartPrompt =>
      'Tento program sa práve nahráva, takže ho môžete sledovať od začiatku.';

  @override
  String get close => 'Zavrieť';

  @override
  String failedToPlayChannel(String name) {
    return 'Nepodarilo sa prehrať $name';
  }

  @override
  String get playbackStreamLost =>
      'Prehrávanie sa zastavilo a nepodarilo sa ho obnoviť.';

  @override
  String get playbackVideoUnsupported =>
      'Toto zariadenie nedokáže prehrať formát tohto videa. Skúste externý prehrávač.';

  @override
  String liveReconnecting(int attempt, int total) {
    return 'Opätovné pripájanie… ($attempt z $total)';
  }

  @override
  String playerMatchingDisplayRate(String fps) {
    return 'Prispôsobovanie displeja na $fps fps…';
  }

  @override
  String get playerLoadingStream => 'Načítava sa stream...';

  @override
  String get playerStoppingPrevious =>
      'Zastavovanie predchádzajúceho prehrávania...';

  @override
  String get playerRestoringPosition => 'Obnovovanie pozície...';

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
    return 'Stále sa prehľadáva: $sources';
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
  String get savedMedia => 'Stiahnuté';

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
    return 'S$season:E$episode';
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
    return 'Epizódy $first-$last';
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
  String get activeDownloads => 'Aktívne sťahovania';

  @override
  String savedMediaCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count položiek',
      few: '$count položky',
      one: '1 položka',
    );
    return '$_temp0';
  }

  @override
  String savedMediaOfLimit(String used, String limit) {
    return '$used z $limit';
  }

  @override
  String get savedMediaSelectItems => 'Vybrať položky';

  @override
  String get savedMediaNoDownloads => 'Zatiaľ nič uložené';

  @override
  String get savedMediaNoDownloadsDetail =>
      'Položky, ktoré začnete sťahovať, sa zobrazia tu a budete ich môcť prehrať aj bez pripojenia.';

  @override
  String get savedMediaNoActiveDownloads => 'Momentálne sa nič nesťahuje';

  @override
  String get savedMediaNoResults =>
      'Vyhľadávaniu nezodpovedajú žiadne stiahnuté položky';

  @override
  String get savedMediaPlayFromStart => 'Prehrať od začiatku';

  @override
  String get savedMediaGoToDetails => 'Prejsť na podrobnosti';

  @override
  String get savedMediaDeleteDownload => 'Odstrániť stiahnutú položku';

  @override
  String savedMediaDeleteSeason(String season) {
    return 'Odstrániť $season';
  }

  @override
  String savedMediaDeleteEpisodes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Odstrániť $count epizód',
      few: 'Odstrániť $count epizódy',
      one: 'Odstrániť 1 epizódu',
    );
    return '$_temp0';
  }

  @override
  String get savedMediaOpenShow => 'Otvoriť seriál';

  @override
  String get savedMediaPlayNextUnwatched => 'Prehrať ďalšiu nepozretú';

  @override
  String get savedMediaRead => 'Prečítajte si';

  @override
  String get savedMediaCancelDownload => 'Zrušiť sťahovanie';

  @override
  String get sortBySize => 'Veľkosť';

  @override
  String get sortByName => 'Meno';

  @override
  String get sortByDateAdded => 'Dátum pridania';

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
  String get settingsSearchHint => 'Hľadať v nastaveniach';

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
  String get account => 'Účet';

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
  String get focusColorThemeDefault => 'Predvolená farba motívu';

  @override
  String get watchedIndicators => 'Sledované indikátory';

  @override
  String get showPosterLabels => 'Štítky na plagátoch';

  @override
  String get showPosterLabelsSubtitle =>
      'Zobraziť štítky na plagátoch, ako napríklad 4K alebo HDR.';

  @override
  String get always => 'Vždy';

  @override
  String get mixedRowsOnly => 'Iba zmiešané riadky';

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
      'Iba epizódy: použite kresbu série, ktorá sa zhoduje s každým typom obrázka v riadku.';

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
  String get loadingAnimation => 'Animácia načítania';

  @override
  String get loadingAnimationDescription =>
      'Prispôsobte si animácie načítania používané v aplikácii Moonfin';

  @override
  String get loadingAnimationConfiguration => 'Konfigurácia animácie načítania';

  @override
  String get loadingAnimationImage => 'Obrázok';

  @override
  String get loadingAnimationImageMoonfinLogo => 'Logo Moonfin';

  @override
  String get loadingAnimationImageSpinner => 'Rotujúci indikátor';

  @override
  String get loadingAnimationImageRunner => 'Bežec';

  @override
  String get loadingAnimationImageMoonPhases => 'Fázy Mesiaca';

  @override
  String get loadingAnimationImageMoonfinPhases => 'Fázy Moonfin';

  @override
  String get loadingAnimationImageNeonfinPhases => 'Fázy Neonfin';

  @override
  String get loadingAnimationSize => 'Veľkosť animácie';

  @override
  String get loadingAnimationSizeThumbnail => 'Miniatúra';

  @override
  String get loadingAnimationSizeSmall => 'Malý';

  @override
  String get loadingAnimationSizeMedium => 'Stredná';

  @override
  String get loadingAnimationSizeLarge => 'Veľký';

  @override
  String get loadingAnimationPosition => 'Pozícia animácie';

  @override
  String get loadingAnimationPositionTopLeft => 'Vľavo hore';

  @override
  String get loadingAnimationPositionTopCenter => 'Hore v strede';

  @override
  String get loadingAnimationPositionTopRight => 'Vpravo hore';

  @override
  String get loadingAnimationPositionMiddleLeft => 'Vľavo v strede';

  @override
  String get loadingAnimationPositionMiddle => 'V strede';

  @override
  String get loadingAnimationPositionMiddleRight => 'Vpravo v strede';

  @override
  String get loadingAnimationPositionBottomLeft => 'Vľavo dole';

  @override
  String get loadingAnimationPositionBottomCenter => 'Dole v strede';

  @override
  String get loadingAnimationPositionBottomRight => 'Vpravo dole';

  @override
  String get loadingAnimationPositionBouncing => 'Poskakujúce';

  @override
  String get loadingAnimationSpeed => 'Rýchlosť animácie';

  @override
  String get loadingAnimationSpeedSlow => 'Pomalá';

  @override
  String get loadingAnimationSpeedModerate => 'Stredná';

  @override
  String get loadingAnimationSpeedFast => 'Rýchla';

  @override
  String get loadingAnimationSpeedUltra => 'Ultra';

  @override
  String get showLoadingAnimationText => 'Zobraziť text';

  @override
  String get loadingAnimationPreview => 'Náhľad';

  @override
  String get snow => 'Sneh';

  @override
  String get fireworks => 'Ohňostroje';

  @override
  String get confetti => 'konfety';

  @override
  String get fallingLeaves => 'Padajúce lístie';

  @override
  String get seasonalChristmas => 'Vianoce';

  @override
  String get seasonalPetals => 'Jarné lupienky';

  @override
  String get seasonalFireflies => 'Svätojánske mušky';

  @override
  String get seasonalHalloween => 'Halloween';

  @override
  String get seasonalDensity => 'Hustota';

  @override
  String get seasonalDensityLight => 'Nízka';

  @override
  String get seasonalDensityNormal => 'Normálne';

  @override
  String get seasonalDensityHeavy => 'Vysoká';

  @override
  String get seasonalFollower => 'Sledovanie výberu';

  @override
  String get seasonalFollowerDescription =>
      'Sviatočný prvok, ako napríklad halloweenska doštička, sleduje vybranú položku na domovskej obrazovke';

  @override
  String get seasonalFollowerPointerDescription =>
      'Sviatočný prvok, ako napríklad halloweenska doštička, nahrádza kurzor myši na domovskej obrazovke';

  @override
  String get seasonalRow => 'Sezónny riadok';

  @override
  String get seasonalRowDescription =>
      'Zobraziť riadok sviatočných filmov z vašej knižnice a návrhy zo služby Seerr, ak sú dostupné.';

  @override
  String get seasonalRowSubtitle => 'Sezónne';

  @override
  String get seasonalRowCountry => 'Krajina';

  @override
  String get seasonalRowCountryAuto => 'Automatický';

  @override
  String get countryUnitedStates => 'Spojené štáty';

  @override
  String get countryCanada => 'Kanada';

  @override
  String get seasonalRowCountryOther => 'Iné';

  @override
  String get seasonalRowHolidays => 'Sviatky';

  @override
  String get seasonalRowHolidaysHint =>
      'Zrušte začiarknutie sviatku, ak chcete skryť jeho riadok.';

  @override
  String get seasonalRowAllYear => 'Zobrazovať po celý rok';

  @override
  String get seasonalRowAllYearDescription =>
      'Zobrazovať sviatočný riadok aj mimo dátumov sviatkov, každý deň iný začiarknutý sviatok.';

  @override
  String get holidayNewYear => 'Nový rok';

  @override
  String get holidayValentines => 'Deň sv. Valentína';

  @override
  String get holidayEaster => 'Veľká noc';

  @override
  String get holidayPride => 'Pride';

  @override
  String get holidayHalloween => 'Halloween';

  @override
  String get holidayThanksgiving => 'Deň vďakyvzdania';

  @override
  String get holidayChristmas => 'Vianočné filmy';

  @override
  String get holidayLunarNewYear => 'Lunárny nový rok';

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
  String get detailsBackgroundOpacity => 'Nepriehľadnosť pozadia';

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
  String get autoCrop => 'Vyplniť obrazovku';

  @override
  String get cropBlackBars => 'Orezať čierne pruhy';

  @override
  String get settingsCropBlackBarsDescription =>
      'Po spustení prehrávania rozpoznať čierne pruhy v obraze, orezať ich a vyplniť obrazovku. Opätovné orezanie vykonáte cez tlačidlo priblíženia v prehrávači.';

  @override
  String get cropBlackBarsRecropInterval => 'Interval opätovného orezania';

  @override
  String get cropBlackBarsOnce => 'Raz na začiatku';

  @override
  String get cropBlackBarsEverySecond => 'Každú sekundu';

  @override
  String get settingsCropBlackBarsIntervalDescription =>
      'Sledovať zmeny pomeru strán počas prehrávania.';

  @override
  String get playerRecroppingBlackBars => 'Opätovné orezávanie čiernych pruhov';

  @override
  String get playerBlackBarsCropped => 'Čierne pruhy orezané';

  @override
  String get playerNoBlackBarsFound => 'Nenašli sa žiadne čierne pruhy';

  @override
  String get playerBlackBarsNotDetected =>
      'Nepodarilo sa rozpoznať čierne pruhy. Skúste to znova v svetlejšej scéne';

  @override
  String get stretch => 'Natiahnuť';

  @override
  String get refreshRateSwitching => 'Prepínanie obnovovacej frekvencie';

  @override
  String get disabled => 'Vypnuté';

  @override
  String get manual => 'Manuálne';

  @override
  String get autoDetect => 'Automatická detekcia';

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
  String get trickplayDisplayStyleSingle => 'Jeden náhľad';

  @override
  String get trickplayDisplayStyleStrip => 'Filmový pás';

  @override
  String get trickplayModeFull => 'Celá obrazovka';

  @override
  String get trickplaySettingsPreviewHint =>
      'Potiahnutím posuvníka zobrazíte náhľad pretáčania';

  @override
  String get trickplayPreviewScale => 'Veľkosť náhľadu';

  @override
  String get trickplayVerticalOffset => 'Vzdialenosť od lišty posunu';

  @override
  String get trickplayFollowScrubPosition => 'Sledovať pozíciu posunu';

  @override
  String get trickplayFollowScrubPositionSubtitle =>
      'Náhľad sa pri pretáčaní posúva pozdĺž lišty posunu namiesto toho, aby zostal v strede';

  @override
  String get trickplayPauseWhileScrubbing => 'Pozastaviť počas pretáčania';

  @override
  String get trickplayPauseWhileScrubbingSubtitle =>
      'Prehrávanie sa počas posúvania pozastaví a obnoví sa po stlačení prehrávania. Vypnite túto možnosť, ak chcete pokračovať v prehrávaní a skočiť priamo na nové miesto';

  @override
  String get showDescriptionOnPause => 'Zobraziť popis pri pozastavení';

  @override
  String get dimVideoShowOverview =>
      'Stlmiť video a počas pozastavenia zobraziť text prehľadu';

  @override
  String get showChapterMarkers => 'Značky kapitol';

  @override
  String get showChapterMarkersDescription =>
      'Označiť začiatok každej kapitoly na lište posunu';

  @override
  String get osdLockButton => 'Tlačidlo uzamknutia OSD';

  @override
  String get osdLockButtonDescription =>
      'Ukážte tlačidlo zámku, ktoré blokuje dotykový vstup, kým ho dlho nestlačíte';

  @override
  String get playerSwipeGestures => 'Gestá hlasitosti a jasu';

  @override
  String get playerSwipeGesturesDescription =>
      'Potiahnutím nahor alebo nadol v prehrávači zmeníte jas na ľavej strane a hlasitosť na pravej strane';

  @override
  String get playerSwipeSeek => 'Posun potiahnutím';

  @override
  String get playerSwipeSeekDescription =>
      'Potiahnutím doľava alebo doprava v prehrávači sa vrátite späť alebo posuniete dopredu, keď sú ovládacie prvky skryté';

  @override
  String get invertGestureIndicators => 'Invertovať indikátory gest';

  @override
  String get invertGestureIndicatorsDescription =>
      'Umiestniť vizuálne indikátory jasu a hlasitosti na rovnakú alebo opačnú stranu obrazovky oproti gestu';

  @override
  String get gestureIndicatorSame => 'Rovnaká';

  @override
  String get gestureIndicatorInverted => 'Opačná';

  @override
  String get osdButtons => 'Tlačidlá prehrávača';

  @override
  String get osdButtonsDescription =>
      'Vyberte, ktoré tlačidlá má prehrávač zobrazovať';

  @override
  String get osdButtonsSectionDescription =>
      'Ovládacie prvky prehrávania sa zobrazujú vždy. Všetko ostatné je na vás a každý typ zariadenia si uchováva vlastný zoznam.';

  @override
  String get detailButtons => 'Tlačidlá akcií';

  @override
  String get detailButtonsDescription =>
      'Vyberte, ktoré tlačidlá sa zobrazia na obrazovke podrobností';

  @override
  String get detailButtonsSectionDescription =>
      'Tlačidlo Prehrať je vždy prvé a uzamknuté tlačidlá sa zobrazujú vždy. Všetko ostatné je na vás a každý typ zariadenia si uchováva vlastný zoznam.';

  @override
  String get actionButtonsOnScreen => 'Tlačidlá akcií na obrazovke';

  @override
  String get actionButtonsOnScreenDescription =>
      'Prispôsobte, koľko tlačidiel akcií sa zobrazí, kým sa zvyšok presunie do ponuky Ďalšie akcie.';

  @override
  String get actionButtonsOnScreenCappedDescription =>
      'Štýl Stage zobrazuje najviac 5 tlačidiel, Quick Look 6 a Frost 5 alebo 6 podľa obrazovky. Ostatné sú v ponuke Viac.';

  @override
  String get actionButtonsOnScreenAuto => 'Automaticky (predvolené motívom)';

  @override
  String get actionButtonsOnScreenPlayOnly => '1 (iba Prehrať)';

  @override
  String get actionButtonsOnScreenAll => 'Všetky (vodorovné posúvanie)';

  @override
  String get detailMetadata => 'Riadok metadát';

  @override
  String get detailMetadataDescription =>
      'Vyberte a zoraďte metadáta zobrazované na obrazovke podrobností';

  @override
  String get detailMetadataSectionDescription =>
      'Zapnite alebo vypnite položky metadát a usporiadajte poradie, v akom sa zobrazia na obrazovke podrobností. Každý typ zariadenia si uchováva vlastný zoznam.';

  @override
  String get detailMetadataYear => 'Rok vydania';

  @override
  String get detailMetadataParentalRating => 'Rodičovské hodnotenie';

  @override
  String get detailMetadataRuntimeAndSeasons => 'Dĺžka a série';

  @override
  String get detailMetadataStatus => 'Stav série';

  @override
  String get detailMetadataStatusSubtitle =>
      'Zobrazuje, či seriál pokračuje, skončil alebo sa vracia';

  @override
  String get detailMetadataGenres => 'Žánre';

  @override
  String get detailMetadataSeerrAvailability => 'Dostupnosť v Seerr';

  @override
  String get detailMetadataSeerrAvailabilitySubtitle =>
      'Zobrazuje stav žiadosti a dostupnosti médií zo Seerr';

  @override
  String get detailMetadataUpcomingEpisodeDate => 'Nadchádzajúce epizódy';

  @override
  String get detailMetadataUpcomingEpisodeDateSubtitle =>
      'Používa Sonarr a TMDB na zobrazenie dátumov nadchádzajúceho vydania';

  @override
  String get detailSections => 'Sekcie';

  @override
  String get detailSectionsDescription =>
      'Vyberte, ktoré časti obrazovky podrobností sa majú zobraziť';

  @override
  String get detailSectionsScreenDescription =>
      'Zobrazené sú iba sekcie, ktoré dokáže zobraziť aktuálny štýl obrazovky podrobností. Skrytím sekcie ju skryjete v každom štýle, ktorý ju obsahuje.';

  @override
  String get detailSectionGroupHeader => 'Hlavička';

  @override
  String get detailSectionGroupSections => 'Sekcie';

  @override
  String get detailSectionGroupPerson => 'Stránky osôb';

  @override
  String get detailSectionGroupCollection => 'Stránky kolekcií';

  @override
  String get detailSectionGroupOther => 'Iné';

  @override
  String get detailSectionLogo => 'Logo';

  @override
  String get detailSectionLogoSubtitle =>
      'Keď je vypnuté, zobrazí názov ako text';

  @override
  String get detailSectionTagline => 'slogan';

  @override
  String get detailSectionPoster => 'plagát';

  @override
  String get detailSectionVersionBadge => 'Odznak verzie';

  @override
  String get detailSectionUpNext => 'Ďalej nahor';

  @override
  String get detailSectionLyrics => 'Text';

  @override
  String get detailSectionCast => 'Preniesť';

  @override
  String get detailSectionCastSubtitle => 'Aj na stránkach kolekcií';

  @override
  String get detailSectionCrew => 'Režiséri a scenáristi';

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
      'Tiež podobné albumy a interpreti';

  @override
  String get detailSectionMoreEpisodes => 'Ďalšie epizódy';

  @override
  String get detailSectionMoreEpisodesSubtitle => 'Na stránkach epizód';

  @override
  String get detailSectionMediaInfo => 'Informácie o médiu';

  @override
  String get detailSectionMediaInfoSubtitle =>
      'Súbor, streamy a kontrola Direct Play';

  @override
  String get detailSectionSeerrGenresTags => 'Žánre a štítky';

  @override
  String get detailSectionSeerrStats => 'Štatistiky';

  @override
  String get detailSectionSeerrStreaming => 'Streamovacie služby';

  @override
  String get seerrStreamingOn => 'Streamuje sa na';

  @override
  String get detailSectionSeerrRecommendations => 'Odporúčania';

  @override
  String get detailSectionSeerrSimilar => 'Podobné tituly';

  @override
  String get detailSectionSeerrCollection => 'Banner kolekcie';

  @override
  String get detailSectionSeerrPersonAppearances => 'Účinkovanie';

  @override
  String get detailSectionSeerrPersonCrew => 'Práca v štábe';

  @override
  String get detailSectionPersonPagesSubtitle => 'Na stránkach osôb';

  @override
  String get detailSectionBiography => 'Životopis';

  @override
  String get detailSectionBirthplace => 'Miesto narodenia';

  @override
  String get detailSectionPersonLinks => 'Odkazy';

  @override
  String get detailSectionPersonLinksSubtitle => 'IMDb, TMDB a sociálne siete';

  @override
  String get detailSectionMinimalistFallbackSubtitle =>
      'Zobrazuje sa na stránkach, ktoré štýl Minimalist prenecháva štýlu Spotlight';

  @override
  String get detailSectionGuestAppearances => 'Hosťovania';

  @override
  String get detailSectionMusicVideos => 'Hudobné videá';

  @override
  String get detailSectionPlaylistOrder => 'Poradie v playliste';

  @override
  String get detailSectionBookGenres => 'Knižné žánre';

  @override
  String get detailSectionPhotoExif => 'Podrobnosti fotografie';

  @override
  String upcomingEpisodeNext(String date, int season, int episode) {
    return 'Ďalšia: $date (S$season:E$episode)';
  }

  @override
  String get upcomingEpisodeToday => 'Dnes';

  @override
  String get upcomingEpisodeTomorrow => 'Zajtra';

  @override
  String get radarrCalendarRow => 'Nadchádzajúce filmy (Radarr)';

  @override
  String get sonarrCalendarRow => 'Nadchádzajúce seriály (Sonarr)';

  @override
  String get mergedCalendarRow => 'Nadchádzajúce vydania';

  @override
  String get arrCalendarsRowSubtitle => 'Kalendáre Radarr a Sonarr';

  @override
  String get radarrCalendarRowSubtitle => 'Kalendár Radarr';

  @override
  String get sonarrCalendarRowSubtitle => 'Kalendár Sonarr';

  @override
  String calendarReleaseIn(int days, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'O $days dní',
      few: 'O $days dni',
      one: 'Zajtra',
      zero: 'Dnes',
    );
    return '$_temp0 ($date)';
  }

  @override
  String get calendarReleaseCinema => 'Kino';

  @override
  String get calendarReleaseDigital => 'Digitálne';

  @override
  String get calendarReleasePhysical => 'Fyzické';

  @override
  String get upcomingCalendars => 'Kalendáre nadchádzajúcich vydaní';

  @override
  String get upcomingCalendarsDescription =>
      'Vyberte, čo budú zobrazovať riadky Radarr a Sonarr.';

  @override
  String get radarrCalendarShowCinema =>
      'Zobraziť nadchádzajúce premiéry v kinách';

  @override
  String get radarrCalendarShowDigital =>
      'Zobraziť nadchádzajúce digitálne vydania';

  @override
  String get radarrCalendarShowPhysical =>
      'Zobraziť nadchádzajúce fyzické vydania';

  @override
  String get calendarShowReleaseDate =>
      'Zobraziť dátum vydania na domovskej obrazovke';

  @override
  String get radarrCalendarHideDownloaded =>
      'Skryť filmy, ktoré už sú na serveri';

  @override
  String get sonarrCalendarShowEpisodeInfo => 'Zobraziť informácie o epizóde';

  @override
  String get sonarrCalendarHideDownloaded =>
      'Skryť epizódy, ktoré už sú na serveri';

  @override
  String get mergeRadarrSonarrCalendars => 'Zlúčiť kalendáre Sonarr a Radarr';

  @override
  String get moveUp => 'Posunúť nahor';

  @override
  String get moveDown => 'Posunúť nadol';

  @override
  String get buttonOrderHint =>
      'Poradie zmeníte pomocou šípok. Na diaľkovom ovládači posúvate zvýraznené tlačidlo šípkami doľava a doprava. Vypnutím tlačidla sa presunie pod ostatné.';

  @override
  String get buttonShownInSyncPlayGroup =>
      'Zobrazuje sa iba vtedy, keď ste v skupine spoločného sledovania';

  @override
  String get orientationLock => 'Uzamknutie orientácie';

  @override
  String get fullscreen => 'Celá obrazovka';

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
      'Vyberie stopu označenú v súbore ako predvolenú ešte pred párovaním jazykov.';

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
  String get transcodeAudioCodecs => 'Prekódovať zvukové kodeky';

  @override
  String get transcodeAudioCodecsDescription =>
      'Server prevedie zvuk v týchto formátoch namiesto toho, aby ho odoslal bez zmeny.';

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
      'Spôsob, akým sa komprimovaný priestorový zvuk dostane do vášho TV alebo receivera.';

  @override
  String get settingsAudioDelayDecoded => 'Oneskorenie zvuku (dekódovaný)';

  @override
  String get settingsAudioDelayDecodedDescription =>
      'Použije sa na každé video, keď zvuk dekóduje toto zariadenie. Záporná hodnota prehrá zvuk skôr.';

  @override
  String get settingsAudioDelayPassthrough => 'Oneskorenie zvuku (passthrough)';

  @override
  String get settingsAudioDelayPassthroughDescription =>
      'Použije sa na každé video, keď sa zvuk posiela priamo do vášho TV alebo receivera. Záporná hodnota prehrá zvuk skôr.';

  @override
  String get settingsAudioPassthroughModeDisabled =>
      'Vypnuté (vždy dekódovať v tomto zariadení)';

  @override
  String get settingsAudioPassthroughModeAuto =>
      'Automaticky (podľa zistenej podpory zariadenia)';

  @override
  String get settingsAudioPassthroughModeManual =>
      'Ručne (vyberte formáty nižšie)';

  @override
  String get settingsAudioPassthroughSystemNote =>
      'Vaše zariadenie Apple samo rozhoduje, ktorý zvuk sa dostane do receivera bez úpravy. Formáty DTS a TrueHD sa vždy najprv dekódujú v zariadení.';

  @override
  String get settingsAudioPassthroughOutput => 'Výstup passthrough';

  @override
  String get settingsAudioPassthroughOutputDescription =>
      'Určuje, kto balí dátový tok pre pripojenie HDMI. Ak je passthrough v tomto zariadení tichý alebo má výpadky, skúste balič aplikácie.';

  @override
  String get settingsAudioPassthroughOutputPlatform =>
      'Automaticky, systémový balič (AudioTrack RAW)';

  @override
  String get settingsAudioPassthroughOutputIec =>
      'Balič aplikácie (AudioTrack IEC)';

  @override
  String get settingsAudioPassthroughOutputIecLabel => 'Aplikácia (IEC)';

  @override
  String get settingsAudioPassthroughOutputIecTrueHd =>
      'Balič aplikácie iba pre TrueHD';

  @override
  String get settingsAudioPassthroughOutputIecTrueHdLabel =>
      'Aplikácia (iba TrueHD)';

  @override
  String get settingsAudioPassthroughOutputPlatformHint =>
      'Funguje s väčšinou TV a receiverov. Začnite týmto nastavením.';

  @override
  String get settingsAudioPassthroughOutputIecHint =>
      'Vyskúšajte túto možnosť, ak je passthrough pri nastavení Automaticky bez zvuku alebo s výpadkami.';

  @override
  String get settingsAudioPassthroughOutputIecTrueHdHint =>
      'Vyskúšajte túto možnosť, ak sa TrueHD pri nastavení Automaticky prehráva bez Atmosu, no ostatné formáty sa s balíčkovačom aplikácie nespustia.';

  @override
  String get settingsAudioPassthroughFallback => 'Dekódovať tichý passthrough';

  @override
  String get settingsAudioPassthroughFallbackDescription =>
      'Ak výstup nedokáže prehrať passthrough stopu a zostane ticho, dekóduje sa namiesto toho v tomto zariadení.';

  @override
  String get settingsDownmixToStereoDescription =>
      'Zmiešať všetok dekódovaný zvuk do dvoch kanálov.';

  @override
  String get settingsAudioEac3IncludesAtmos =>
      'Prenášať ako bitstream E-AC-3 vrátane Dolby Atmos (JOC).';

  @override
  String get settingsAudioDtsHdIncludesDtsX =>
      'Prenášať ako bitstream DTS-HD vrátane DTS:X.';

  @override
  String get settingsAudioTrueHdIncludesAtmos =>
      'Prenášať ako bitstream TrueHD vrátane Dolby Atmos.';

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
  String get hardwareDecoding => 'Hardvérové dekódovanie';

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
  String get subtitleDownloadLanguages => 'Jazyky na sťahovanie titulkov';

  @override
  String get subtitleDownloadLanguagesDescription =>
      'Jazyky, ktoré sa majú vyhľadávať pri sťahovaní titulkov (najviac 5). Možnosť Automaticky vyhľadá jeden jazyk zvolený podľa vášho predvoleného jazyka titulkov alebo videa.';

  @override
  String get preferredSecondarySubtitleLanguage =>
      'Preferovaný jazyk sekundárnych titulkov';

  @override
  String get secondarySubtitlesEnabledSubtitle =>
      'Zobrazovať súčasne druhú stopu titulkov. Ponuka titulkov sa potom najprv opýta na primárnu alebo sekundárnu stopu';

  @override
  String get defaultToNoSubtitles => 'Predvolene sú žiadne titulky';

  @override
  String get turnOffSubtitlesByDefault => 'Predvolene vypnúť titulky';

  @override
  String get subtitleSize => 'Veľkosť titulkov';

  @override
  String get primarySubtitleSlot => 'Primárna stopa';

  @override
  String get secondarySubtitleSlot => 'Sekundárna stopa';

  @override
  String get secondarySubtitleTrack => 'Sekundárne titulky';

  @override
  String get secondaryDelayAdjustment =>
      'Úprava oneskorenia sekundárnych titulkov';

  @override
  String decreaseValue(String setting) {
    return 'Znížiť $setting';
  }

  @override
  String increaseValue(String setting) {
    return 'Zvýšiť $setting';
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
  String get semiTransparentWhite => 'Polopriehľadná biela';

  @override
  String get lightGray => 'Svetlosivá';

  @override
  String get darkGray => 'Tmavosivá';

  @override
  String get blue => 'Modrá';

  @override
  String get magenta => 'Purpurová';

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
    return 'Resetovať $profile?';
  }

  @override
  String resetProfileDescription(String profile) {
    return 'Týmto sa zo servera odstráni profil $profile a všetky synchronizované nastavenia v tomto zariadení sa vrátia na predvolené hodnoty.';
  }

  @override
  String get resetGlobalProfileDescription =>
      'Týmto sa zo servera odstránia všetky uložené profily a všetky synchronizované nastavenia v tomto zariadení sa vrátia na predvolené hodnoty.';

  @override
  String profileReset(String profile) {
    return 'Profil $profile bol obnovený na predvolené nastavenia.';
  }

  @override
  String get resetRatingsTitle => 'Resetovať hodnotenia?';

  @override
  String get resetRatingsDescription =>
      'Týmto sa všetky nastavenia hodnotení vrátia na predvolené hodnoty vrátane zobrazovaných zdrojov a ich poradia.';

  @override
  String get ratingsReset =>
      'Hodnotenia boli obnovené na predvolené nastavenia.';

  @override
  String failedToResetProfile(String profile) {
    return 'Nepodarilo sa resetovať profil $profile.';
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
  String get tvOfflineDownloads => 'Povoliť offline sťahovanie';

  @override
  String get tvOfflineDownloadsSubtitle =>
      'Zobrazovať možnosti sťahovania na stránkach položiek';

  @override
  String get reportDownloadsActivity => 'Zobrazovať sťahovanie na serveri';

  @override
  String get reportDownloadsActivitySubtitle =>
      'Umožniť správcovi servera vidieť vaše prekódované sťahovania na nástenke';

  @override
  String get onlyDownloadOnWifi => 'Sťahujte iba pri pripojení k sieti Wi-Fi';

  @override
  String get storage => 'Úložisko';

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
  String get sdCard => 'SD karta';

  @override
  String get downloadLocationLimitedByAndroid =>
      'Android umožňuje aplikácii Moonfin zapisovať len do priečinkov, ktoré vlastní, a toto zariadenie nemá žiadne vymeniteľné úložisko. Ak chcete sťahované súbory ukladať na miesto prístupné aj iným aplikáciám, zapnite vyššie možnosť Uložiť do priečinka Stiahnuté.';

  @override
  String get saveToDownloadsFolder => 'Uložiť do priečinka Stiahnuté';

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
      'Prekódovanie: zostávajúci čas nie je k dispozícii';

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
  String get showShuffleButton => 'Zobraziť tlačidlo Prekvap ma';

  @override
  String get showGenresButton => 'Zobraziť tlačidlo žánrov';

  @override
  String get showFavoritesButton => 'Zobraziť tlačidlo Obľúbené';

  @override
  String get showLiveTvButton => 'Zobraziť tlačidlo Živá TV';

  @override
  String get showDownloadsButton => 'Zobraziť tlačidlo Stiahnuté';

  @override
  String get showLibrariesInButton => 'Zobraziť tlačidlo Knižnice';

  @override
  String get showLibrariesIndividually => 'Zobrazovať knižnice samostatne';

  @override
  String get showLibrariesIndividuallySubtitle =>
      'Zobraziť každú knižnicu ako samostatné tlačidlo v navigačnom paneli namiesto v ponuke Knižnice';

  @override
  String get navbarAlwaysExpanded => 'Vždy zobrazovať popisy v navigácii';

  @override
  String get showSeerrButton => 'Zobraziť tlačidlo Seerr';

  @override
  String get navbarOpacity => 'Nepriehľadnosť navigačnej lišty';

  @override
  String get navbarColor => 'Farba navigačného panela';

  @override
  String get mediaBarOverlayColor => 'Farba prekrytia';

  @override
  String get mediaBarOverlayOpacity => 'Nepriehľadnosť prekrytia';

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
  String get mergeLibrariesByType => 'Zlúčiť knižnice filmov a seriálov';

  @override
  String get mergeLibrariesByTypeDescription =>
      'Keď sú zapnuté knižnice z viacerých serverov, zobrazí sa pre všetky servery jedna knižnica Filmy a jedna knižnica Seriály. Titul dostupný na viacerých serveroch sa zobrazí len raz.';

  @override
  String mergedServerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Na $count serveroch',
      few: 'Na $count serveroch',
      one: 'Na 1 serveri',
    );
    return '$_temp0';
  }

  @override
  String mergedCopiesNotChanged(String servers) {
    return 'Nezmenené na: $servers';
  }

  @override
  String get recentlyAddedAndReleased => 'Nedávno pridané a vydané';

  @override
  String get hideWatchedInRecentRows => 'Skryť pozreté';

  @override
  String get hideWatchedInRecentRowsDescription =>
      'Skryť pozretý obsah z riadkov Nedávno pridané a Nedávno vydané na domovskej obrazovke.';

  @override
  String get mergeRecentRowsByType => 'Zlúčiť nedávne riadky podľa typu';

  @override
  String get mergeRecentRowsByTypeDescription =>
      'Spojiť samostatné knižnice rovnakého typu v riadkoch Nedávno pridané a Nedávno vydané na domovskej obrazovke.';

  @override
  String get libraryView => 'Zobrazenie knižnice';

  @override
  String get libraryStyle => 'Štýl knižnice videí';

  @override
  String get libraryStyleDescription =>
      'Klasický je pôvodná hlavička s tlačidlami s ikonami. Moderný umiestni vyhľadávanie a pomenované tlačidlá zoradenia, zoskupenia a filtrovania do jedného panela. Ukotvený presunie ovládacie prvky a písmená do bočného panela.';

  @override
  String get libraryStyleDescriptionPhone =>
      'Klasický je pôvodná hlavička s tlačidlami s ikonami. Moderný pridáva pod vyhľadávanie pomenované štítky zoradenia, zoskupenia a filtrovania. Ukotvený ponecháva ovládacie prvky v paneli v spodnej časti obrazovky.';

  @override
  String get libraryStyleClassic => 'Klasický';

  @override
  String get libraryStyleModern => 'Moderný';

  @override
  String get libraryStyleDocked => 'Ukotvený';

  @override
  String get bookLibraryStyle => 'Štýl knižnice kníh';

  @override
  String get bookLibraryStyleDescription =>
      'Klasický predstavuje pôvodné poličky pod odporúčaným titulom. Čitáreň začína tým, čo práve čítate, na veľkých kartách. Kníhkupectvo prehliada celú knižnicu v mriežke.';

  @override
  String get bookLibraryStyleClassic => 'Klasický';

  @override
  String get bookLibraryStyleReadingRoom => 'Čitáreň';

  @override
  String get bookLibraryStyleBookstore => 'Kníhkupectvo';

  @override
  String get musicLibraryStyle => 'Štýl hudobnej knižnice';

  @override
  String get musicLibraryStyleDescription =>
      'Klasický predstavuje pôvodné riadky pod kartou Pokračujte v počúvaní. Rýchly prístup začína mriežkou vašich nedávnych albumov a playlistov. Pohlcujúci začína albumom, ktorý práve počúvate.';

  @override
  String get musicLibraryStyleClassic => 'Klasický';

  @override
  String get musicLibraryStyleQuickAccess => 'Rýchly prístup';

  @override
  String get musicLibraryStyleImmersive => 'Pohlcujúci';

  @override
  String get jumpBackIn => 'Pokračujte v počúvaní';

  @override
  String get yourPlaylists => 'Vaše playlisty';

  @override
  String get fromThisAlbum => 'Z tohto albumu';

  @override
  String get searchMusic => 'Hľadať v hudbe';

  @override
  String bookSeriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sérií',
      few: '$count série',
      one: '1 séria',
    );
    return '$_temp0';
  }

  @override
  String bookInProgressCount(int count) {
    return 'Nedokončené: $count';
  }

  @override
  String bookBrowseAllTitles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Prehliadať všetkých $count titulov',
      few: 'Prehliadať všetky $count tituly',
      one: 'Prehliadať 1 titul',
    );
    return '$_temp0';
  }

  @override
  String get searchBooks => 'Hľadať v knihách';

  @override
  String get libraryShowLabel => 'Zobraziť';

  @override
  String get libraryAToZ => 'A až Z';

  @override
  String get libraryJumpToLetter => 'Prejsť na písmeno';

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
  String get showInLatestMedia =>
      'Zobraziť v nedávno pridaných/vydaných médiách';

  @override
  String get libraryOrder => 'Poradie knižníc';

  @override
  String get libraryOrderSubtitle => 'Vyberte poradie svojich knižníc';

  @override
  String get libraryOrderDescription =>
      'Vaše knižnice sa v tomto poradí zobrazia v sekcii Moje médiá, v riadkoch nedávno pridaných položiek a v navigačnom paneli. Poradie sa ukladá do vášho účtu na serveri, takže ho použijú aj ostatné aplikácie, do ktorých sa prihlásite.';

  @override
  String get libraryOrderTvHint =>
      'Stlačením doľava alebo doprava presuniete zvýraznenú knižnicu.';

  @override
  String get libraryOrderSaveFailed => 'Nepodarilo sa uložiť poradie knižníc';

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
  String get peekHomeRows => 'Náhľad domovských riadkov';

  @override
  String get peekHomeRowsDescription =>
      'Zobraziť hornú polovicu prvého riadka pozdĺž spodného okraja mediálneho panela';

  @override
  String get mediaBarModeMoonfin => 'Moonfin';

  @override
  String get mediaBarModeMakd => 'MakD';

  @override
  String get mediaBarModeOff => 'Vypnuté';

  @override
  String get mediaBarModeBookshelf => 'Polička';

  @override
  String get mediaBarModeGallery => 'Galéria';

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
  String get mediaBarSourceType => 'Zdroj';

  @override
  String get mediaBarSourceRandom => 'Náhodný';

  @override
  String get mediaBarSortOrder => 'Poradie zoradenia';

  @override
  String get mediaBarSortOrderDescription =>
      'Poradie, v ktorom sa zobrazujú vybrané snímky mediálneho panela';

  @override
  String get mediaBarSortDefault => 'Predvolené podľa zdroja';

  @override
  String get mediaBarSortRandom => 'Náhodné';

  @override
  String get mediaBarSortDateAddedNewest => 'Dátum pridania (najnovšie prvé)';

  @override
  String get mediaBarSortDateAddedOldest => 'Dátum pridania (najstaršie prvé)';

  @override
  String get mediaBarSortReleaseDateNewest => 'Dátum vydania (od najnovšieho)';

  @override
  String get mediaBarSortReleaseDateOldest => 'Dátum vydania (od najstaršieho)';

  @override
  String get mediaBarNewReleaseBanner => 'Banner novinky';

  @override
  String get mediaBarNewReleaseDaysDescription =>
      'Ako dlho po odvysielaní sa epizóda stále považuje za novú.';

  @override
  String get mediaBarNewSeries => 'Nový seriál';

  @override
  String get mediaBarNewSeason => 'Nová séria';

  @override
  String get mediaBarNewEpisode => 'Nová epizóda';

  @override
  String get mediaBarNewEpisodes => 'Nové epizódy';

  @override
  String get mediaBarNewMovie => 'Nový film';

  @override
  String get mediaBarNewReleasesSection => 'Novinky';

  @override
  String get mediaBarSourceNewReleasesAll => 'Novinky';

  @override
  String get mediaBarNewReleaseBannerAllDescription =>
      'Označovať nové seriály, série, epizódy a filmy.';

  @override
  String get mediaBarNewReleaseKinds => 'Štítky';

  @override
  String get mediaBarNewEpisodeDays => 'Obdobie novej epizódy';

  @override
  String get mediaBarNewMovieDays => 'Obdobie nového filmu';

  @override
  String get mediaBarNewMovieDaysDescription =>
      'Ako dlho zostane film označený ako nový po svojom vydaní. Kinofilmy sa na servery často dostanú až s odstupom po premiére, preto nastavte dlhší čas než pri epizódach.';

  @override
  String get mediaBarNewMovieDetail => 'Zobraziť slogan';

  @override
  String get mediaBarNewMovieDetailDescription =>
      'Pod štítkom Nový film zobraziť slogan filmu. Ak žiadny nemá, štítok zostane samostatne.';

  @override
  String get mediaBarFollowedFirst => 'Sledované seriály najskôr';

  @override
  String get mediaBarFollowedFirstDescription =>
      'Seriály, ktoré ste začali pozerať alebo označili ako obľúbené, sa zobrazia ako prvé.';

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
  String get trailerVolume => 'Hlasitosť upútavok';

  @override
  String get trailerVolumeDescription =>
      'Hlasitosť prehrávania upútavok v lište médií';

  @override
  String get trailerCaptions => 'Titulky upútavok';

  @override
  String get trailerCaptionsDescription =>
      'Zobraziť titulky pri upútavkach z YouTube';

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
  String get enablePreviewAudio => 'Povoliť zvuk pri ukážkach médií';

  @override
  String get previewVolume => 'Hlasitosť ukážok';

  @override
  String get previewVolumeDescription =>
      'Hlasitosť prehrávania ukážok médií na kartách';

  @override
  String get latestMedia => 'Najnovšie médiá';

  @override
  String get recentlyReleased => 'Nedávno vydané';

  @override
  String get recentlyReleasedSeriesType =>
      'Zoradiť nedávno vydané seriály podľa';

  @override
  String get recentlyReleasedSeriesTypeDescription =>
      'Zoradiť domovské riadky nedávno vydaných seriálov podľa dátumu vydania seriálu, najnovšej série alebo najnovšej epizódy';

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
  String get favoriteChannels => 'Obľúbené kanály';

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
  String get continueWatchingDefaultAction => 'Predvolená akcia';

  @override
  String get continueWatchingDefaultActionDescription =>
      'Čo sa stane po výbere položky v sekcii Pokračovať v pozeraní alebo Nasledujúce';

  @override
  String get goToDetailsScreen => 'Prejsť na podrobnosti';

  @override
  String get playImmediately => 'Prehrať ihneď';

  @override
  String get nextUpMaxDays => 'Max. dní v sekcii Nasledujúce';

  @override
  String get nextUpMaxDaysDescription =>
      'Ako dlho zostane seriál v sekcii Nasledujúce od posledného pozretia';

  @override
  String daysValue(int days) {
    return '$days dní';
  }

  @override
  String get fullScreenRows => 'Rozšírené riadky na domovskej obrazovke';

  @override
  String get fullScreenRowsDescription =>
      'Obmedziť domovskú obrazovku na 1 riadok naraz';

  @override
  String get homeRowsPadding => 'Odsadenie riadkov';

  @override
  String get homeRowsPaddingDescription =>
      'Prispôsobiť odsadenie medzi riadkami na domovskej obrazovke';

  @override
  String get homeRowsPaddingClassic => 'Odsadenie klasických riadkov';

  @override
  String get homeRowsPaddingModern => 'Odsadenie moderných riadkov';

  @override
  String get homeRowsGenresAndStudios => 'Žánre a štúdiá';

  @override
  String get homeRowsExternalLists => 'Externé zoznamy';

  @override
  String get homeRowsStreamingServices => 'Streamovacie služby';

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
  String get pinSynced => 'PIN synchronizovaný';

  @override
  String get pinResetFailed =>
      'PIN na serveri sa nepodarilo vymazať. Ak je stále nastavený, požiadajte správcu servera o jeho odstránenie.';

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
  String get screensaverDuringAudio => 'Zobraziť počas hudby a audiokníh';

  @override
  String get screensaverDuringAudioDescription =>
      'Povolí spustenie šetriča obrazovky počas prehrávania zvuku, aby obal albumu nezostával na obrazovke celé hodiny.';

  @override
  String get sleepAfterIdle => 'Prepnúť TV do spánku po';

  @override
  String get sleepAfterIdleDescriptionAndroid =>
      'Zavrie Moonfin po tomto čase bez stlačenia tlačidla, aby mohol prevziať kontrolu šetrič obrazovky a časovač spánku vášho TV. Pozastavené prehrávanie sa najprv zastaví, takže sa zachová bod obnovenia.';

  @override
  String get sleepAfterIdleDescriptionAppleTv =>
      'Po tomto čase bez stlačenia tlačidla odovzdá obrazovku späť šetriču obrazovky a nastaveniu spánku vášho Apple TV. Moonfin zostane otvorený, takže môžete pokračovať presne tam, kde ste prestali.';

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
  String get screensaverVisualComponents => 'Vizuálne prvky';

  @override
  String get screensaverLibraryContent => 'Obsah knižnice';

  @override
  String get screensaverBackdrop => 'Pozadie';

  @override
  String get screensaverBackdropBlack => 'Čierna';

  @override
  String get screensaverBackdropMoonfin => 'Moonfin';

  @override
  String get screensaverBackdropCalm => 'Pokojné';

  @override
  String get screensaverBackdropNeonPulse => 'Neónový pulz';

  @override
  String get screensaverBackdropAurora => 'Polárna žiara';

  @override
  String get screensaverAdditionalComponent => 'Doplnkový prvok';

  @override
  String get screensaverComponentMoonfinLogo => 'Logo Moonfin';

  @override
  String get screensaverComponentRunner => 'Bežec';

  @override
  String get screensaverComponentMovement => 'Pohyb prvku';

  @override
  String get screensaverComponentPosition => 'Poloha prvku';

  @override
  String get screensaverComponentSize => 'Veľkosť prvku';

  @override
  String get screensaverSourceLibrariesDefault => 'Všetky (predvolené)';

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
  String get mdblistWatchingNow => 'Práve sledované na MDBList';

  @override
  String watchingNowWatchersCount(int count) {
    return '$count sleduje';
  }

  @override
  String watchingNowLiveSummary(String users, String movies, String shows) {
    return '$users práve sleduje · $movies filmov · $shows seriálov';
  }

  @override
  String watchingNowLiveSummaryToday(
    String users,
    String movies,
    String shows,
  ) {
    return '$users sledovalo dnes · $movies filmov · $shows seriálov';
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
  String get moonbaseAddress => 'Adresa Moonbase';

  @override
  String get pluginConnected => 'Pripojené';

  @override
  String pluginConnectedVersion(String version) {
    return 'Pripojené, verzia $version';
  }

  @override
  String get pluginSyncOn => 'Synchronizácia zapnutá';

  @override
  String get pluginSyncOff => 'Synchronizácia vypnutá';

  @override
  String get syncProfileDescription =>
      'Toto zariadenie sa synchronizuje s profilom, ktorý si vyberiete, kým nevyberiete iný.';

  @override
  String get profileAppliesEverywhere => 'Platí všade';

  @override
  String get profileOverridesGlobal => 'Prepíše globálny profil';

  @override
  String get profileThisDevice => 'Toto zariadenie';

  @override
  String get profileLoad => 'Načítať';

  @override
  String get profileLoadSubtitle => 'Zo servera do tohto zariadenia';

  @override
  String get profileSaveSubtitle => 'Z tohto zariadenia na server';

  @override
  String resetNamedProfile(String profile) {
    return 'Obnoviť profil $profile';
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
  String get genresAndTags => 'Žánre a značky';

  @override
  String get seerrDiscoveryRows => 'Objavovacie riadky Seerr';

  @override
  String get seerrDiscoverSliders => 'Sekcie Objavovať zo Seerr';

  @override
  String get yourWatchlist => 'Váš zoznam na pozeranie';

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
  String get showMissingCollectionItems =>
      'Zobraziť chýbajúce položky kolekcie';

  @override
  String get showMissingCollectionItemsDesc =>
      'Zahrnúť chýbajúce položky na stránkach kolekcií';

  @override
  String get showSeerrAvailabilityBadges =>
      'Zobraziť odznaky dostupnosti Seerr';

  @override
  String get showSeerrAvailabilityBadgesDescription =>
      'Zobrazovať stav zo Seerr na plagátoch a sériách v celej aplikácii';

  @override
  String get seerrBadgeStyle => 'Štýl odznaku';

  @override
  String get seerrBadgeStyleDescription =>
      'Odznak umiestni bodku Seerr do rohu. Pruh zobrazí stav pozdĺž horného okraja plagátu.';

  @override
  String get seerrBadgeStyleBadge => 'Odznak';

  @override
  String get seerrNotificationsSection => 'Upozornenia';

  @override
  String get seerrNotifyNewRequestsTitle => 'Oznámenia o nových žiadostiach';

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
  String get seerrNotifyNewMediaTitle => 'Pridané nové médiá';

  @override
  String get seerrNotifyNewMediaSubtitle =>
      'Všetko nové pridané do knižnice servera';

  @override
  String get seerrTestNotification => 'Odoslať testovacie oznámenie';

  @override
  String get seerrTestNotificationDesc =>
      'Overiť doručenie oznámení v aplikácii a push oznámení na pozadí';

  @override
  String seerrTestNotificationSentBody(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString zariadení',
      few: '$countString zariadenia',
      one: '1 zariadenie',
    );
    return 'Odoslané na $_temp0.';
  }

  @override
  String get seerrTestNotificationPushDisabled =>
      'Oznámenie v aplikácii bolo odoslané. Push oznámenia na serveri nie sú povolené.';

  @override
  String get seerrTestNotificationFailed =>
      'Nepodarilo sa odoslať testovacie oznámenie';

  @override
  String get seerrPushServerStatus => 'Push zo servera';

  @override
  String get seerrPushDeviceStatus => 'Push zariadenia';

  @override
  String get seerrPushDeviceRegistered => 'Registrované';

  @override
  String get seerrPushDeviceNotRegistered => 'Neregistrované';

  @override
  String get notificationsTitle => 'Upozornenia';

  @override
  String get notificationsSettingsSubtitle =>
      'Upozornenia zo servera, tiché hodiny a história';

  @override
  String get notificationsSeerrLink =>
      'Vyberte si, ktoré upozornenia na žiadosti, problémy a knižnicu chcete dostávať';

  @override
  String get notificationsLibrarySection => 'Knižnica';

  @override
  String get notificationsNewEpisodes => 'Nové epizódy';

  @override
  String get notificationsNewEpisodesDescription =>
      'Upozornenia na filmy chodia vždy. Sledované seriály sú tie, ktoré ste označili ako obľúbené alebo ste ich začali pozerať.';

  @override
  String get notificationsNewEpisodesAll => 'Všetky seriály';

  @override
  String get notificationsNewEpisodesWatching => 'Len seriály, ktoré sledujem';

  @override
  String get notificationsRecordings => 'Nahrávky';

  @override
  String get notificationsRecordingsSubtitle =>
      'Keď sa naplánované nahrávanie dokončí alebo zlyhá';

  @override
  String get notificationsOtherSection => 'Iné';

  @override
  String get quietHours => 'Tiché hodiny';

  @override
  String get quietHoursSubtitle =>
      'Pozastaviť upozornenia v telefóne a po ich skončení poslať jeden súhrn';

  @override
  String get quietHoursStart => 'Začiatok';

  @override
  String get quietHoursEnd => 'Koniec';

  @override
  String get notificationHistory => 'História upozornení';

  @override
  String notificationHistoryUnread(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString neprečítaných',
      few: '$countString neprečítané',
      one: '1 neprečítané',
      zero: 'Žiadne neprečítané',
    );
    return '$_temp0';
  }

  @override
  String get notificationHistoryEmpty => 'Zatiaľ žiadne upozornenia';

  @override
  String testNotificationSent(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString zariadení',
      few: '$countString zariadenia',
      one: '1 zariadenie',
    );
    return 'Odoslané na $_temp0.';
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
          '$countString zariadení už nie je zaregistrovaných a bolo odstránených.',
      few:
          '$countString zariadenia už nie sú zaregistrované a boli odstránené.',
      one: '1 zariadenie už nie je zaregistrované a bolo odstránené.',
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
      other: '$countString zariadení nebolo dostupných.',
      few: '$countString zariadenia neboli dostupné.',
      one: '1 zariadenie nebolo dostupné.',
    );
    return '$_temp0';
  }

  @override
  String get testNotificationNoDevices =>
      'Upozornenie v aplikácii bolo odoslané. Na push upozornenia nie sú zaregistrované žiadne zariadenia.';

  @override
  String get notificationChannelGeneral => 'Všeobecné';

  @override
  String get notificationChannelRequests => 'Nové žiadosti';

  @override
  String get notificationChannelRequestUpdates => 'Aktualizácie žiadostí';

  @override
  String get notificationChannelIssues => 'Problémy';

  @override
  String get notificationChannelNewMedia => 'Nové médiá';

  @override
  String get notificationChannelReminders => 'Pripomienky';

  @override
  String get notificationChannelMessages => 'Správy servera';

  @override
  String get notificationChannelWatchParty => 'Spoločné sledovania';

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
  String get aboutTitle => 'Info';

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
    return 'Sťahuje sa · $done / $total';
  }

  @override
  String seerrDownloadedOfTotal(String done, String total) {
    return '$done / $total';
  }

  @override
  String seerrPercentValue(int percent) {
    return '$percent %';
  }

  @override
  String seerrDownloadingPercent(int percent) {
    return 'Sťahuje sa · $percent %';
  }

  @override
  String get seerrImportingStatus => 'Importuje sa';

  @override
  String get seerrWaitingForImport => 'Stiahnuté, čaká sa na import';

  @override
  String get seerrDownloadStalled => 'Zaseknuté';

  @override
  String get seerrDownloadFailed => 'Sťahovanie zlyhalo';

  @override
  String get seerrImportBlocked => 'Import zablokovaný';

  @override
  String get seerrNotFoundYet => 'Zatiaľ nenájdené';

  @override
  String get seerrSearchingIndexers => 'Prehľadávajú sa indexery';

  @override
  String seerrNotFoundYetSearched(String when) {
    return 'Zatiaľ nenájdené · hľadané $when';
  }

  @override
  String get seerrNotAvailableYet => 'Zatiaľ nedostupné';

  @override
  String seerrAvailableOn(String date) {
    return 'Dostupné $date';
  }

  @override
  String seerrNextEpisodeOn(String date) {
    return 'Ďalšia epizóda $date';
  }

  @override
  String get seerrGetDifferentRelease => 'Získať iné vydanie';

  @override
  String seerrGetDifferentReleaseConfirm(String service, String release) {
    return '$service odstráni vydanie $release zo sťahovacieho klienta, zablokuje ho, aby sa znova nestiahlo, a vyhľadá iné vydanie.';
  }

  @override
  String seerrGetDifferentReleaseDone(String service) {
    return 'Odstránené. $service hľadá iné vydanie.';
  }

  @override
  String get seerrGetDifferentReleaseFailed =>
      'Sťahovanie sa nepodarilo odstrániť';

  @override
  String itemsCount(int count) {
    return '$count položiek';
  }

  @override
  String get seerrSettings => 'Nastavenia Seerr';

  @override
  String get requestMore => 'Vyžiadajte si viac';

  @override
  String get requestMore4k => 'Požiadať o ďalšie v 4K';

  @override
  String get request => 'Žiadosť';

  @override
  String get request4k => 'Požiadať o 4K';

  @override
  String get requested4k => 'Požiadané o 4K';

  @override
  String get cancelRequest => 'Zrušiť žiadosť';

  @override
  String get cancelRequest4k => 'Zrušiť žiadosť o 4K';

  @override
  String get playInMoonfin => 'Hrajte v Moonfin';

  @override
  String get requestedByLabel => 'Žiadateľ';

  @override
  String requestedByName(String name) {
    return 'Požiadal $name';
  }

  @override
  String get manageRequests => 'Spravovať žiadosti';

  @override
  String get watchlist => 'Zoznam na pozretie';

  @override
  String get onWatchlist => 'V zozname na pozretie';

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
  String get removeRequest => 'Odstrániť žiadosť';

  @override
  String removeFailedRequestForTitle(String title) {
    return 'Vaša neúspešná žiadosť o „$title“ bude odstránená. Neskôr o ňu môžete požiadať znova.';
  }

  @override
  String get removeFailedRequestRefused =>
      'Žiadosť nebola odstránená. Bola znova spustená alebo časť z nej už dorazila.';

  @override
  String removeOthersFailedRequestForTitle(String title, String name) {
    return 'Neúspešná žiadosť používateľa $name o „$title“ bude odstránená. Neskôr o ňu môže požiadať znova.';
  }

  @override
  String get removeFailedRequestError =>
      'Žiadosť sa nepodarilo odstrániť. Skúste to znova.';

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
    return 'Požiadať o 4K: $type';
  }

  @override
  String get submitRequest => 'Odoslať žiadosť';

  @override
  String get allSeasons => 'Všetky ročné obdobia';

  @override
  String get seerrSeriesContinuing =>
      'Seriál pokračuje · Môžete požiadať o budúce série';

  @override
  String get seerrSeriesMatchDescription =>
      'Tento seriál sa nepodarilo priradiť automaticky. Vyberte ten správny nižšie.';

  @override
  String get seerrSeriesNoMatch =>
      'Pre tento seriál sa nenašla žiadna zhoda, takže oň nie je možné požiadať.';

  @override
  String get seerrSeriesMatchFailed =>
      'Sonarr nenašiel zhodu pre tento seriál alebo nebol dostupný. Skúste to znova alebo skontrolujte seriál v Seerr.';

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
  String get issueTypeMetadata => 'Podrobnosti alebo obrázky';

  @override
  String get issueTypeVersion => 'Nesprávna verzia alebo edícia';

  @override
  String get issueDetailsOptional => 'Podrobnosti (voliteľné)';

  @override
  String get issueDetailsRequiredHint =>
      'Opíšte problém, ak ho chcete nahlásiť v kategórii Iné.';

  @override
  String issueDetailsTooLong(int max) {
    return 'Použite najviac $max znakov.';
  }

  @override
  String get issueReportPrivate => 'Vaše hlásenie vidíte iba vy a správcovia.';

  @override
  String get issueReportSharedWithTracker =>
      'Vaše hlásenie v Silo vidíte iba vy a správcovia. Spolu s vaším menom sa odošle aj do systému na sledovanie problémov, ktorý správcovia používajú.';

  @override
  String get issueReported => 'Problém bol nahlásený';

  @override
  String get issueStatusDismissed => 'Zamietnuté';

  @override
  String issueReportCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hlásení',
      few: '$count hlásenia',
      one: '1 hlásenie',
    );
    return '$_temp0';
  }

  @override
  String reportedByNameAndOthers(String name, int count) {
    return 'Nahlásil(a) $name a ďalší ($count)';
  }

  @override
  String get issueCommentSharedWithTracker =>
      'Komentáre sa odosielajú aj do systému na sledovanie problémov, ktorý používajú správcovia vášho servera.';

  @override
  String get withdrawIssueAction => 'Stiahnuť hlásenie';

  @override
  String get withdrawIssueConfirm =>
      'Stiahnuť toto hlásenie? Vaše hlásenie a komentáre budú odstránené.';

  @override
  String get deleteSiloIssueConfirm =>
      'Odstrániť tento problém? Jeho hlásenia a časová os budú odstránené. Kópia v systéme na sledovanie problémov zostane zachovaná.';

  @override
  String get issueReportDisabled =>
      'Nahlasovanie problémov je na tomto serveri vypnuté.';

  @override
  String get issueReportUnavailable =>
      'Tento titul už pre vás nie je dostupný.';

  @override
  String get issueReportQuota =>
      'Máte príliš veľa otvorených hlásení. Ďalšie budete môcť nahlásiť po vyriešení niektorých z nich.';

  @override
  String get issueReportLater =>
      'Momentálne nemôžete nahlásiť ďalšie problémy. Skúste to znova neskôr.';

  @override
  String get issueReportFailed =>
      'Problém sa nepodarilo nahlásiť. Skúste to znova.';

  @override
  String get issueActionFailed =>
      'Problém sa nepodarilo aktualizovať. Skúste to znova.';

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
      'Živá TV vyžaduje Emby Premiere. Bez nej server neimportuje kanály ani nič nenahráva.';

  @override
  String get adminPremiereNoteBackups =>
      'Doplnok Backup & Restore po skončení skúšobnej verzie vyžaduje Emby Premiere.';

  @override
  String get adminGeneralRunAtStartup => 'Spustiť server pri štarte systému';

  @override
  String get adminGeneralLaunchWebApp =>
      'Otvoriť webovú aplikáciu v prehliadači pri spustení servera';

  @override
  String get adminGeneralBannerText => 'Text bannera na domovskej obrazovke';

  @override
  String get adminGeneralBannerTextHelp =>
      'Zobrazí sa každému používateľovi na jeho domovskej obrazovke';

  @override
  String get adminGeneralSectionMaintenance => 'Režim údržby';

  @override
  String get adminGeneralMaintenanceMode => 'Prepnúť server do režimu údržby';

  @override
  String get adminGeneralMaintenanceModeHelp =>
      'Používatelia uvidia iba správu o údržbe.';

  @override
  String get adminGeneralMaintenanceMessage => 'Správa o údržbe';

  @override
  String get adminGeneralMaintenanceMessageHelp =>
      'Ponechajte prázdne, ak chcete zobraziť všeobecnú správu v jazyku každého používateľa.';

  @override
  String get adminGeneralSectionUpdates => 'Automatické aktualizácie';

  @override
  String get adminGeneralAutoUpdate => 'Aktualizovať server automaticky';

  @override
  String get adminGeneralAutoRestart =>
      'Automaticky reštartovať na použitie aktualizácií';

  @override
  String get adminGeneralAutoRestartHelp =>
      'Server sa reštartuje iba vtedy, keď nie sú aktívni žiadni používatelia.';

  @override
  String adminTaskTriggerSystemEvent(String event) {
    return 'Po systémovej udalosti ($event)';
  }

  @override
  String get adminPluginNeedsPremiere =>
      'Po 14-dňovej bezplatnej skúšobnej verzii vyžaduje Emby Premiere';

  @override
  String get adminEmbyBackupsHelp =>
      'Emby vytvára zálohy prostredníctvom doplnku Backup & Restore.';

  @override
  String get adminEmbyBackupsNoPlugin =>
      'Doplnok Backup & Restore nie je nainštalovaný. Ak chcete tento server zálohovať, nainštalujte ho z katalógu doplnkov.';

  @override
  String get adminEmbyBackupNow => 'Zálohovať teraz';

  @override
  String get adminEmbyFullBackup => 'Úplná záloha';

  @override
  String get adminEmbyLightBackups => 'Zálohy databázy';

  @override
  String adminEmbyBackupServerVersion(String version) {
    return 'Emby $version';
  }

  @override
  String adminEmbyRestoreConfirm(String name) {
    return 'Obnoviť zálohu $name? Nahradí knižnice, nastavenia, používateľov a heslá tohto servera a po dokončení sa server vypne. Možno ho budete musieť znova spustiť manuálne.';
  }

  @override
  String get adminEmbyRestoreServerId => 'Obnoviť ID servera';

  @override
  String get adminEmbyRestoreServerIdHelp =>
      'Vypnite túto možnosť, ak obnovujete rovnakú zálohu na viac ako jeden server.';

  @override
  String get adminEmbyRestoreShuttingDown =>
      'Obnovenie je dokončené a server sa vypína. Ak sa nespustí sám, spustite ho znova.';

  @override
  String get adminHiddenRemotely =>
      'Skryť na prihlasovacích obrazovkách pri vzdialenom pripojení';

  @override
  String get adminHiddenFromUnusedDevices =>
      'Skryť na prihlasovacích obrazovkách na zariadeniach, na ktorých sa používateľ ešte neprihlásil';

  @override
  String get adminSimultaneousStreamLimitHelp =>
      'Obmedzuje, koľko videí môže tento používateľ prehrávať súčasne.';

  @override
  String get adminUnlimited => 'Neobmedzené';

  @override
  String get adminAutoRemoteQuality => 'Automatická vzdialená kvalita (Mbps)';

  @override
  String get adminAutoRemoteQualityHelp =>
      'Používa sa pri vzdialenom pripojení, keď je prehrávač nastavený na automatickú kvalitu. Ponechajte prázdne pre automatické zistenie.';

  @override
  String get adminAllowCameraUpload => 'Povoliť nahrávanie z fotoaparátu';

  @override
  String get adminAllowSubtitleDownloading => 'Povoliť sťahovanie titulkov';

  @override
  String get adminAllowMediaConversion => 'Povoliť konverziu médií';

  @override
  String get adminAllowSyncTranscoding =>
      'Povoliť sťahovanie vyžadujúce prekódovanie';

  @override
  String get adminAllowSharingPersonalItems =>
      'Povoliť zdieľanie playlistov s ostatnými používateľmi';

  @override
  String get adminAllowPreferenceAccess =>
      'Povoliť zmenu vlastného hesla a profilového obrázka';

  @override
  String get adminTagMode => 'Režim značiek';

  @override
  String get adminEmbyConnect => 'Emby Pripojte sa';

  @override
  String get adminEmbyConnectUser =>
      'Používateľské meno alebo e-mail Emby Connect';

  @override
  String get adminEmbyConnectHelp =>
      'Umožní tomuto používateľovi prihlásiť sa z ľubovoľnej aplikácie Emby bez znalosti adresy servera.';

  @override
  String get adminEmbyConnectLink => 'Prepojiť';

  @override
  String get adminEmbyConnectUnlink => 'Odpojiť';

  @override
  String get adminEmbyConnectLinked => 'Prepojené s Emby Connect';

  @override
  String get adminEmbyConnectPending =>
      'Pozvánka bola odoslaná. Prepojenie sa vytvorí po jej prijatí.';

  @override
  String get adminEmbyConnectUnlinked =>
      'Prepojenie s Emby Connect bolo odstránené';

  @override
  String get adminEmbyConnectNotFound =>
      'Žiadny účet Emby Connect nemá toto používateľské meno alebo e-mail.';

  @override
  String get adminLibImportPlaylists => 'Importovať súbory playlistov';

  @override
  String get adminLibExcludeFromSearch => 'Vylúčiť z globálneho vyhľadávania';

  @override
  String get adminLibForcedSubtitlesOnly => 'Sťahovať iba vynútené titulky';

  @override
  String get adminLibImportCollections =>
      'Importovať kolekcie z nástrojov na sťahovanie metadát';

  @override
  String get adminLibThumbnailInterval => 'Interval náhľadových miniatúr';

  @override
  String adminLibThumbnailEverySeconds(int count) {
    return 'Každých $count s';
  }

  @override
  String get adminLibThumbnailAtChapters => 'Pri značkách kapitol';

  @override
  String get adminLibSaveThumbnailsWithMedia =>
      'Ukladať náhľadové miniatúry do priečinkov s médiami';

  @override
  String get adminLibrarySectionMarkers => 'Značky úvodov';

  @override
  String get adminLibIntroDetection => 'Rozpoznávať úvody';

  @override
  String get adminLibIntroDetectionDuringScan =>
      'Rozpoznávať úvody počas skenovania knižnice';

  @override
  String get adminProviderEmbyGuide => 'Emby Guide Data';

  @override
  String get adminLiveTvEmbyGuideSelectLineup =>
      'Vyberte zostavu kanálov. Ak sa žiadna nezobrazuje, skontrolujte poštové smerovacie číslo. Zostavy vyžadujú Emby Premiere.';

  @override
  String get adminLiveTvWakeServer => 'Prebudiť server pre nahrávanie';

  @override
  String get adminDrawerLiveTvChannels => 'Kanály živej TV';

  @override
  String get adminPageDescLiveTvChannels =>
      'Zapnite alebo vypnite kanály a nastavte ich poradie';

  @override
  String get adminLiveTvChannelsEmpty =>
      'Zatiaľ žiadne kanály. Zobrazia sa tu po nastavení tunera a importovaní kanálov serverom.';

  @override
  String get adminTranscodingHwaAdvanced => 'Pokročilé';

  @override
  String get adminTranscodingHwaHelp =>
      'Rozšírené nastavenia umožňujú vybrať a zoradiť hardvérové kodeky.';

  @override
  String get adminTranscodingHwDecoders => 'Preferované hardvérové dekodéry';

  @override
  String get adminTranscodingHwEncoders => 'Preferované hardvérové enkodéry';

  @override
  String get adminTranscodingTempPathHelp =>
      'Priečinok, kam transkodér ukladá pracovné súbory. Ponechajte prázdne pre použitie dátového priečinka servera.';

  @override
  String get adminTranscodingThrottleHelp =>
      'Spomalí prekódovanie po načítaní dostatočnej vyrovnávacej pamäte, čím zníži zaťaženie procesora.';

  @override
  String get adminTranscodingDownmixHelp =>
      'Zvýši hlasitosť pri zmiešaní viackanálového zvuku do menej kanálov. Hodnota 1 zachová pôvodnú hlasitosť.';

  @override
  String get adminTranscodingFontExtraction =>
      'Povoliť priebežnú extrakciu písiem';

  @override
  String get adminTranscodingMaxResolution =>
      'Maximálne rozlíšenie prekódovania';

  @override
  String get adminTranscodingMaxResolutionHelp =>
      'Limit pre každé prekódovanie bez ohľadu na kvalitu požadovanú aplikáciou.';

  @override
  String get adminTranscodingToneMapSoftware =>
      'Mapovanie tónov pri softvérovom prekódovaní';

  @override
  String get adminTranscodingToneMapHardware =>
      'Mapovanie tónov pri hardvérovom prekódovaní';

  @override
  String get adminTranscodingToneMapHelp =>
      'Zabraňuje tomu, aby HDR video vyzeralo po prekódovaní tmavo a vyblednuto.';

  @override
  String get adminNetworkingLocalAddress => 'Lokálna IP adresa';

  @override
  String get adminNetworkingLocalAddressHelp =>
      'Lokálna adresa, ktorú server poskytuje aplikáciám. Ponechajte prázdne pre automatické zistenie.';

  @override
  String get adminNetworkingBehindProxy =>
      'HTTPS zabezpečuje reverzný proxy server';

  @override
  String get adminNetworkingExternalDomain => 'Externá doména';

  @override
  String get adminNetworkingExternalDomainHelp =>
      'Doména alebo názov dynamického DNS pre vzdialené pripojenia bez protokolu alebo portu. Vyžaduje sa pre vlastný certifikát.';

  @override
  String get adminNetworkingUpnp => 'Povoliť automatické mapovanie portov';

  @override
  String get adminNetworkingUpnpHelp =>
      'Pokúsi sa namapovať verejný port na lokálny port pomocou UPnP. Niektoré routery to nepodporujú.';

  @override
  String get adminNetworkingProxyHeaders =>
      'Čítať hlavičky proxy pre zistenie adries klientov';

  @override
  String get adminNetworkingProxyHeadersHelp =>
      'Používa hlavičky ako X-Forwarded-For na zistenie adresy každého klienta. Zapnite iba za reverzným proxy serverom.';

  @override
  String get adminNetworkingProxyHeadersRemote =>
      'Iba ak obsahujú vzdialené adresy';

  @override
  String get adminNetworkingIpv4Only =>
      'Používať IPv4 pre odchádzajúce požiadavky';

  @override
  String get adminNetworkingIpv4OnlyHelp =>
      'Pre prípady, keď poskytovatelia metadát a iné služby nie sú dostupné cez IPv6.';

  @override
  String get adminOnePerLine => 'Jedna položka na riadok';

  @override
  String get adminStreamingStreamLimit => 'Max. počet súčasných video streamov';

  @override
  String get adminStreamingStreamLimitHelp =>
      'Koľko videí sa môže na serveri prehrávať naraz. 0 znamená bez obmedzenia.';

  @override
  String get adminSyncJobsConversions => 'Úlohy konverzie';

  @override
  String get adminSyncJobsDownloads => 'Úlohy sťahovania';

  @override
  String get adminSyncJobsEmpty => 'Žiadne úlohy';

  @override
  String get adminSyncJobCancel => 'Zrušiť úlohu';

  @override
  String adminSyncJobCancelConfirm(String name) {
    return 'Zrušiť úlohu $name a odstrániť ju zo zoznamu?';
  }

  @override
  String get adminSyncJobConverting => 'Konvertuje sa';

  @override
  String get adminSyncJobReady => 'Pripravené na prenos';

  @override
  String get adminSyncJobTransferring => 'Prenáša sa';

  @override
  String get adminSyncJobCompletedWithError => 'Dokončené s chybami';

  @override
  String adminSyncJobItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count položiek',
      few: '$count položky',
      one: '1 položka',
    );
    return '$_temp0';
  }

  @override
  String get adminDrawerDatabase => 'Databáza';

  @override
  String get adminPageDescDatabase => 'Veľkosť vyrovnávacej pamäte a údržba';

  @override
  String get adminDatabaseWarning =>
      'Toto sú pokročilé možnosti. Ponechajte ich v predvolených hodnotách, pokiaľ nemáte dôvod ich meniť.';

  @override
  String get adminDatabaseCacheSize =>
      'Veľkosť vyrovnávacej pamäte databázy (MB)';

  @override
  String get adminDatabaseCacheSizeHelp =>
      'Koľko z každého databázového súboru server uchováva v pamäti. Vyššia hodnota môže server zrýchliť. Prejaví sa po reštarte.';

  @override
  String get adminDatabaseOptimize =>
      'Optimalizovať databázu pri vypnutí servera';

  @override
  String get adminDatabaseOptimizeHelp =>
      'Zvyčajne nič nerobí, no občas spustí analýzu, ktorá zlepší dopyty servera. Vypínanie môže trvať dlhšie.';

  @override
  String get adminDatabaseAnalysisLimit => 'Limit riadkov pre analýzu';

  @override
  String get adminDatabaseAnalysisLimitHelp =>
      'Približný počet riadkov každého indexu, ktoré krok optimalizácie prečíta. Viac riadkov prináša lepšie výsledky, ale môže spomaliť vypínanie.';

  @override
  String get adminDatabaseVacuum =>
      'Prebudovať databázu (Vacuum) pri ďalšom spustení';

  @override
  String get adminDatabaseVacuumHelp =>
      'Prebuduje databázový súbor tak, aby zaberal čo najmenej miesta, čo môže zlepšiť výkon. Počas behu nie je možné server používať a nezobrazuje sa priebeh, preto ho násilne neukončujte. Po tomto spustení sa možnosť sama vypne.';

  @override
  String get adminDrawerCinemaIntros => 'Filmové úvody';

  @override
  String get adminPageDescCinemaIntros => 'Upútavky a úvody pred prehrávaním';

  @override
  String get adminCinemaIntrosPlayBefore => 'Prehrať úvody pred';

  @override
  String get adminCinemaIntrosUpcoming =>
      'Zahrnúť upútavky na nové a pripravované filmy';

  @override
  String get adminCinemaIntrosOlder => 'Zahrnúť upútavky na staršie filmy';

  @override
  String get adminCinemaIntrosLibrary =>
      'Zahrnúť upútavky na filmy v mojich knižniciach';

  @override
  String get adminCinemaIntrosLibraryHelp =>
      'Vyžaduje nastavené lokálne upútavky.';

  @override
  String get adminCinemaIntrosCount => 'Počet upútavok na prehratie';

  @override
  String get adminCinemaIntrosParental => 'Inteligentná rodičovská kontrola';

  @override
  String get adminCinemaIntrosParentalHelp =>
      'Vyberá len upútavky s rovnakým alebo nižším vekovým hodnotením, ako má práve sledovaný obsah.';

  @override
  String get adminCinemaIntrosUnwatchedOnly =>
      'Prehrávať úvody len pred nepozretým obsahom';

  @override
  String get adminCinemaIntrosSimilarOnly =>
      'Prehrávať len upútavky podobné práve sledovanému obsahu';

  @override
  String get adminCinemaIntrosSimilarOnlyHelp =>
      'Na základe spoločných žánrov, štítkov, štúdií a podobne.';

  @override
  String get adminCinemaIntrosCustom => 'Vlastné úvody';

  @override
  String get adminCinemaIntrosCustomPath => 'Priečinok s vlastnými úvodmi';

  @override
  String get adminCinemaIntrosCustomPathHelp =>
      'Priečinok s videami. Jedno sa vyberie náhodne a prehrá sa po upútavkach.';

  @override
  String get adminCinemaIntrosCodecPath => 'Priečinok s úvodmi podľa kodekov';

  @override
  String get adminCinemaIntrosCodecPathHelp =>
      'Priečinok s videami. Pred hlavným programom sa prehrá video, ktorého názov súboru zodpovedá video kodeku, audio kodeku, zvukovému profilu alebo štítku.';

  @override
  String get adminDrawerDlna => 'DLNA';

  @override
  String get adminPageDescDlna => 'Play To a server DLNA';

  @override
  String get adminDlnaPlayTo => 'Povoliť DLNA Play To';

  @override
  String get adminDlnaPlayToHelp =>
      'Emby dokáže vyhľadať zariadenia vo vašej sieti a ovládať ich na diaľku.';

  @override
  String get adminDlnaServer => 'Povoliť server DLNA';

  @override
  String get adminDlnaServerHelp =>
      'Umožňuje serveru streamovať médiá do zariadení DLNA.';

  @override
  String get adminDlnaDefaultUser => 'Predvolený používateľ';

  @override
  String get adminDlnaDefaultUserHelp =>
      'Knižnice tohto používateľa uvidia pripojené zariadenia. Profil zariadenia toto nastavenie môže prepísať.';

  @override
  String get adminDlnaDebugLog => 'Povoliť ladiace záznamy DLNA';

  @override
  String get adminDlnaDebugLogHelp =>
      'Vytvára veľké súbory záznamov. Zapnite to len pri riešení problémov.';

  @override
  String get adminDrawerCameraUpload => 'Nahrávanie z fotoaparátu';

  @override
  String get adminPageDescCameraUpload =>
      'Kam sa ukladajú fotografie z telefónov';

  @override
  String get adminCameraUploadPath => 'Priečinok na nahrávanie z fotoaparátu';

  @override
  String get adminCameraUploadPathHelp =>
      'Ponechajte prázdne, ak chcete použiť predvolený priečinok. Vlastný priečinok musí byť zároveň pridaný ako knižnica.';

  @override
  String get adminCameraUploadSubfolders =>
      'Vytvoriť podpriečinok pre každé zariadenie';

  @override
  String get adminDrawerConversions => 'Konverzie';

  @override
  String get adminPageDescConversions =>
      'Skonvertované médiá a stiahnuté súbory';

  @override
  String get adminConversionsTempPath => 'Priečinok pre dočasné súbory';

  @override
  String get adminConversionsTempPathHelp =>
      'Kde sú médiá uložené počas konverzie.';

  @override
  String get adminConversionsFullSpeed => 'Konvertovať plnou rýchlosťou';

  @override
  String get adminConversionsFullSpeedHelp =>
      'Konverzie štandardne bežia pomalšie, aby sa znížilo zaťaženie systému.';

  @override
  String get adminDrawerPremiere => 'Emby Premiere';

  @override
  String get adminPageDescPremiere => 'Stav licencie a kľúč';

  @override
  String get adminPremiereActive => 'Na tomto serveri je aktivované Premiere.';

  @override
  String get adminPremiereInactive => 'Tento server nemá žiadny kľúč Premiere.';

  @override
  String get adminPremiereKeyInvalid =>
      'Kľúč je nastavený, ale nie je aktívny. Môže byť zadaný nesprávne alebo jeho platnosť vypršala.';

  @override
  String get adminPremiereCurrentKey => 'Aktuálny kľúč';

  @override
  String get adminPremiereNewKey => 'Nový kľúč';

  @override
  String get adminPremiereNewKeyHint =>
      'Vložte kľúč z e-mailu k službe Emby Premiere.';

  @override
  String get adminPremiereSaveKey => 'Uložiť kľúč';

  @override
  String get adminPremiereRemoveKey => 'Odstrániť kľúč';

  @override
  String get adminPremiereKeyRejected => 'Emby kľúč uložil, ale neprijal ho.';

  @override
  String get adminPremiereLoadFailed => 'Nepodarilo sa načítať stav Premiere';

  @override
  String get embyPremiereRequiredTitle => 'Vyžaduje sa Emby Premiere';

  @override
  String get embyPremiereRequiredBody =>
      'Táto funkcia vyžaduje aktívne predplatné Emby Premiere na serveri.';

  @override
  String get embyPremiereRequiredSaveBody =>
      'Táto funkcia vyžaduje aktívne predplatné Emby Premiere. Emby nastavenie uloží, ale nepoužije ho, kým nebude Premiere aktívne.';

  @override
  String get embyPremiereLearnMore => 'Zistiť viac';

  @override
  String get embyPremiereSaveAnyway => 'Napriek tomu uložiť';

  @override
  String get embyPremiereEnterKey => 'Zadať kľúč';

  @override
  String get adminPremiereNote =>
      'Vyžaduje Emby Premiere. Server toto nastavenie uloží, ale nepoužije ho, kým nebude Premiere aktívne.';

  @override
  String adminExternalIdLabel(String name) {
    return '$name Id';
  }

  @override
  String get adminExternalIdTypePerson => 'Osoba';

  @override
  String get adminExternalIdTypeArtist => 'Interpret';

  @override
  String get adminExternalIdTypeAlbumArtist => 'Interpret albumu';

  @override
  String get adminExternalIdTypeOtherArtist => 'Iný interpret';

  @override
  String get adminExternalIdTypeReleaseGroup => 'Skupina vydania';

  @override
  String get adminExternalIdTypeBook => 'Kniha';

  @override
  String get adminPlaybackHwAccelWarning =>
      'Hardvérová akcelerácia môže byť na niektorých systémoch nestabilná. Udržujte operačný systém a ovládače grafiky aktuálne a ak sa video prestane prehrávať, nastavte túto možnosť späť na Žiadne.';

  @override
  String get adminLibMetadataChangeHelp =>
      'Zmeny nastavení metadát sa použijú na nový obsah. Ak chcete aktualizovať existujúci obsah, obnovte ho na stránke s podrobnosťami alebo obnovte celú knižnicu.';

  @override
  String get adminLibFetcherSettings => 'Nastavenia získavania metadát';

  @override
  String adminLibImageOptionsTitle(String type) {
    return 'Možnosti obrázkov pre: $type';
  }

  @override
  String get adminLibFetchImages => 'Získavať obrázky';

  @override
  String get adminLibMaxBackdrops => 'Maximálny počet pozadí na položku';

  @override
  String get adminLibMinBackdropWidth => 'Minimálna šírka sťahovaného pozadia';

  @override
  String get adminImageTypeArt => 'Clearart';

  @override
  String get adminImageTypeBox => 'Box';

  @override
  String get adminImageTypeBoxRear => 'Box (zadná strana)';

  @override
  String get adminImageTypeDisc => 'Disk';

  @override
  String get adminImageTypeMenu => 'Ponuka';

  @override
  String get adminActivityMediaDetails => 'Podrobnosti o médiu';

  @override
  String get adminNetworkingOtherPublishedUriHint =>
      'napr. 192.168.1.0/24=http://192.168.1.5:8096';

  @override
  String get adminMetadataFieldOriginalLanguage => 'Pôvodný jazyk';

  @override
  String get adminMetadataFieldDateAdded => 'Dátum pridania';

  @override
  String get adminMetadataFieldArtists => 'Interpreti';

  @override
  String get adminMetadataFieldAlbumArtists => 'Interpreti albumu';

  @override
  String get adminMetadataFieldAlbum => 'album';

  @override
  String get adminMetadataFieldSeriesName => 'Názov seriálu';

  @override
  String get adminMetadataFieldEpisodeNumber => 'Číslo epizódy';

  @override
  String get adminMetadataFieldSeasonNumber => 'Číslo série';

  @override
  String get adminMetadataFieldTrackNumber => 'Číslo stopy';

  @override
  String get adminMetadataFieldDiscNumber => 'Číslo disku';

  @override
  String get adminMetadataFieldAirTime => 'Čas vysielania';

  @override
  String get adminMetadataFieldRuntime => 'Dĺžka v minútach';

  @override
  String get adminMetadataFieldPlaceOfBirth => 'Miesto narodenia';

  @override
  String get adminMetadataFieldBirthDate => 'Dátum narodenia';

  @override
  String get adminMetadataFieldBirthYear => 'Rok narodenia';

  @override
  String get adminMetadataFieldDeathDate => 'Dátum úmrtia';

  @override
  String get adminMetadataFieldAspectRatio => 'Pôvodný pomer strán';

  @override
  String get adminMetadataFieldAirsBeforeSeason => 'Vysiela sa pred sériou';

  @override
  String get adminMetadataFieldAirsAfterSeason => 'Vysiela sa po sérii';

  @override
  String get adminMetadataFieldAirsBeforeEpisode => 'Vysiela sa pred epizódou';

  @override
  String get adminMetadataNamesHelp => 'Viacero názvov oddeľte bodkočiarkou.';

  @override
  String get adminMetadataSectionRatings => 'hodnotenia';

  @override
  String get adminMetadataItemLocked =>
      'Metadáta tejto položky sú uzamknuté. Pred identifikáciou ich odomknite.';

  @override
  String get adminMetadataNameOrIdRequired => 'Zadajte názov alebo externé ID.';

  @override
  String get adminLibMetadataReaders => 'Čítačky metadát';

  @override
  String adminLibSimilarProvidersFor(String type) {
    return 'Poskytovatelia podobných položiek: $type';
  }

  @override
  String get adminLibMediaSegmentProviders =>
      'Poskytovatelia mediálnych segmentov';

  @override
  String get adminLibEnableLibrary => 'Povoliť knižnicu';

  @override
  String get adminLibEnableLibraryHelp =>
      'Zakázaním knižnice ju skryjete zo všetkých používateľských zobrazení.';

  @override
  String get adminLibSaveLyricsWithMedia =>
      'Ukladať texty piesní do priečinkov s médiami';

  @override
  String get adminLibUseCustomTagDelimiters =>
      'Použiť vlastný oddeľovač štítkov';

  @override
  String get adminLibCustomTagDelimiters => 'Vlastný oddeľovač štítkov';

  @override
  String get adminLibCustomTagDelimitersHelp =>
      'Znaky, ktoré sa majú považovať za oddeľovače štítkov.';

  @override
  String get adminLibDelimiterWhitelist => 'Výnimky pre oddeľovače';

  @override
  String get adminLibDelimiterWhitelistHelp =>
      'Položky, ktoré sa nemajú deliť pri rozdeľovaní značiek, po jednej na riadok.';

  @override
  String get adminLibDownloadLanguages => 'Jazyky sťahovania';

  @override
  String get adminLibraryFolderRequired =>
      'Pridajte do tejto knižnice aspoň jeden priečinok.';

  @override
  String get adminRenameLibraryWarning =>
      'Premenovaním knižnice sa stratia všetky jej metadáta. Postupujte opatrne.';

  @override
  String adminDeleteLibraryConfirm(String name) {
    return 'Odstrániť knižnicu \"$name\"? Súbory na disku sa neodstránia.';
  }

  @override
  String get adminDeleteLibraryLocations =>
      'Z knižnice budú odstránené tieto umiestnenia médií:';

  @override
  String get adminRefreshMode => 'Režim obnovenia';

  @override
  String get adminRefreshModeScan => 'Vyhľadať nové a aktualizované súbory';

  @override
  String get adminRefreshModeMissing => 'Vyhľadať chýbajúce metadáta';

  @override
  String get adminReplaceTrickplayImages =>
      'Nahradiť existujúce obrázky trickplay';

  @override
  String get adminRefreshDialogHelp =>
      'Metadáta sa obnovujú na základe nastavení a internetových služieb povolených na ovládacom paneli.';

  @override
  String adminActivityCount(String shown, String total) {
    return '$shown z $total';
  }

  @override
  String get adminLiveTvTabSources => 'Tunery a programový sprievodca';

  @override
  String get adminLiveTvTabRecordings => 'Nahrávky';

  @override
  String get adminLiveTvAddTuner => 'Pridať zariadenie tunera';

  @override
  String get adminLiveTvEditTuner => 'Upraviť zariadenie tunera';

  @override
  String get adminLiveTvTunerType => 'Typ tunera';

  @override
  String get adminLiveTvDetectDevices => 'Rozpoznať moje zariadenia';

  @override
  String get adminLiveTvNoNewDevices => 'Nenašli sa žiadne nové zariadenia';

  @override
  String get adminLiveTvDrmNote => 'Kanály s DRM nebudú importované.';

  @override
  String get adminLiveTvTunerSaved => 'Tuner uložený';

  @override
  String get adminLiveTvDeleteTuner => 'Odstrániť zariadenie tunera';

  @override
  String get adminLiveTvDeleteTunerConfirm =>
      'Naozaj chcete odstrániť toto zariadenie tunera?';

  @override
  String get adminLiveTvDeleteProvider => 'Odstrániť poskytovateľa sprievodcu';

  @override
  String get adminLiveTvDeleteProviderConfirm =>
      'Naozaj chcete odstrániť tohto poskytovateľa sprievodcu?';

  @override
  String get adminLiveTvProviderSaved => 'Poskytovateľ sprievodcu uložený';

  @override
  String get adminLiveTvAddProvider => 'Pridať poskytovateľa';

  @override
  String get adminLiveTvRefreshGuide => 'Obnoviť údaje sprievodcu';

  @override
  String get adminLiveTvMapChannels => 'Priradiť kanály';

  @override
  String get adminLiveTvNoTunerChannels => 'Nenašli sa žiadne kanály tunera';

  @override
  String get adminLiveTvXmltvPathHelp =>
      'Cesta alebo URL k súboru XMLTV. Server ho číta a kontroluje jeho aktualizácie. Za vytvorenie a aktualizáciu súboru zodpovedáte vy.';

  @override
  String adminLiveTvSdCreateAccount(String url) {
    return 'Vytvorte si účet na $url';
  }

  @override
  String get adminLiveTvSdSignIn => 'Prihlásiť sa';

  @override
  String get adminLiveTvSdLineup => 'Zoznam kanálov';

  @override
  String get adminLiveTvSdSelectLineup =>
      'Vyberte zoznam kanálov. Ak sa žiadny nezobrazuje, skontrolujte používateľské meno, heslo a poštové smerovacie číslo.';

  @override
  String get adminLiveTvGuideDays =>
      'Počet dní údajov sprievodcu na stiahnutie';

  @override
  String get adminLiveTvGuideDaysHelp =>
      'Viac dní vám umožní plánovať ďalej dopredu a zobraziť viac programov, no sťahovanie potrvá dlhšie. Možnosť Automaticky vyberie hodnotu podľa počtu kanálov.';

  @override
  String get adminLiveTvRecordingPath => 'Predvolená cesta pre nahrávky';

  @override
  String get adminLiveTvRecordingPathHelp =>
      'Kam sa ukladajú nahrávky. Ak je pole prázdne, použije sa priečinok s údajmi programu servera.';

  @override
  String get adminLiveTvStartWhenPossible => 'Začať, keď je to možné';

  @override
  String get adminLiveTvStopWhenPossible => 'Zastaviť, keď je to možné';

  @override
  String get adminLiveTvMinutesBefore => 'minút pred';

  @override
  String get adminLiveTvMinutesAfter => 'minút po';

  @override
  String get adminLiveTvSectionGuide => 'Údaje sprievodcu';

  @override
  String get adminLiveTvSectionDefaultRecording =>
      'Predvolené nastavenia nahrávania';

  @override
  String get adminLiveTvSectionMetadata => 'Metadáta nahrávok';

  @override
  String adminUserLastActivity(String time) {
    return 'Posledná aktivita $time';
  }

  @override
  String get adminCurrentPassword => 'Aktuálne heslo';

  @override
  String get adminChannelAccess => 'Prístup ku kanálom';

  @override
  String get adminDeviceAccess => 'Prístup k zariadeniam';

  @override
  String get adminDeleteFromAllLibraries => 'Všetky knižnice';

  @override
  String get adminUserDisabledBanner =>
      'Tento používateľ je zakázaný. Ak sa má môcť znova prihlásiť, vypnite možnosť Zakázaný v časti Povolenia.';

  @override
  String get adminNewPasswordEmpty => 'Nové heslo nemôže byť prázdne';

  @override
  String get adminScheduleStartBeforeEnd =>
      'Čas začiatku musí byť pred časom konca';

  @override
  String get adminDashboardAlerts => 'Upozornenia';

  @override
  String get adminSessionGoHome => 'Prejsť na domovskú obrazovku';

  @override
  String get adminPlayMethodRemux => 'Remuxovanie';

  @override
  String get adminPlayMethodDirectStream => 'Priame streamovanie';

  @override
  String get adminPlayMethodDirectPlay => 'Priame prehrávanie';

  @override
  String get adminLogLevelTrace => 'Trace';

  @override
  String get adminLogLevelDebug => 'Ladenie';

  @override
  String get adminLogLevelInformation => 'Informácie';

  @override
  String get adminLogLevelWarning => 'Varovanie';

  @override
  String get adminLogLevelError => 'Chyba';

  @override
  String get adminLogLevelCritical => 'Kritická';

  @override
  String get adminLogLevelNone => 'Žiadne';

  @override
  String get adminActivityAllUsers => 'Všetci používatelia';

  @override
  String adminTaskLastRan(String time, String duration) {
    return 'Naposledy spustené $time, trvanie: $duration.';
  }

  @override
  String get adminTaskResultFailed => 'Zlyhalo';

  @override
  String get adminTaskResultCancelled => 'Zrušené';

  @override
  String get adminTaskResultAborted => 'Prerušené vypnutím servera';

  @override
  String adminDurationSecondsShort(String seconds) {
    return '$seconds s';
  }

  @override
  String get adminDeleteTaskTrigger => 'Odstrániť spúšťač úlohy';

  @override
  String get adminDeleteTaskTriggerConfirm =>
      'Naozaj chcete odstrániť tento spúšťač úlohy?';

  @override
  String adminTaskTriggerEveryMinutes(String minutes) {
    return 'Každých $minutes minút';
  }

  @override
  String adminTaskTriggerEveryHours(String hours) {
    return 'Každých $hours hodín';
  }

  @override
  String adminTaskMinutesValue(String minutes) {
    return '$minutes minút';
  }

  @override
  String adminTaskHoursValue(String hours) {
    return '$hours hodín';
  }

  @override
  String get adminTimeLimitHours => 'Časový limit (hodiny)';

  @override
  String get adminTranscodingDecodingFor =>
      'Povoliť hardvérové dekódovanie pre';

  @override
  String get adminTranscodingThreadCountHelp =>
      'Maximálny počet vlákien, ktoré môže prekódovanie použiť. Menej vlákien znižuje zaťaženie CPU, ale môže byť príliš pomalé na plynulé prehrávanie.';

  @override
  String get adminTranscodingThreadMax => 'Max';

  @override
  String get adminTranscodingFfmpegPath => 'Cesta k FFmpeg';

  @override
  String get adminTranscodingFfmpegPathHelp =>
      'FFmpeg, ktorý server spúšťa. Nastavuje sa na serveri, nie tu.';

  @override
  String get adminTranscodingAudioSeek => 'Stratégia preskakovania zvuku';

  @override
  String get adminTranscodingAudioSeekHelp =>
      'Ako server spracuje zvuk pri preskakovaní v streame HLS.';

  @override
  String get adminTranscodingTrimCopiedAudio => 'Orezať kopírovaný zvuk';

  @override
  String get adminTranscodingTranscodeAudio => 'Prekódovať zvuk';

  @override
  String get adminResumeMinAudiobookMinutes =>
      'Minimálny čas na obnovenie audioknihy (minúty)';

  @override
  String get adminResumeMinAudiobookHelp =>
      'Audioknihy zastavené pred týmto časom sa počítajú ako neprehraté.';

  @override
  String get adminResumeAudiobookRemaining =>
      'Zostávajúce minúty audioknihy na obnovenie';

  @override
  String get adminResumeAudiobookRemainingHelp =>
      'Audioknihy zastavené s menším počtom zostávajúcich minút sa počítajú ako prehraté.';

  @override
  String get adminBrandingSplashSection => 'Úvodná obrazovka';

  @override
  String get adminBrandingSectionWebClient => 'Webový klient';

  @override
  String get adminBrandingSplashSizeHint =>
      'Vlastné obrázky by mali mať pomer strán 16:9 a minimálne rozlíšenie 1920x1080.';

  @override
  String get adminNetworkingSectionServerAddress => 'Nastavenia adresy servera';

  @override
  String get adminNetworkingSectionHttps => 'Nastavenia HTTPS';

  @override
  String get adminNetworkingSectionRemoteAccess =>
      'Nastavenia vzdialeného prístupu';

  @override
  String get adminNetworkingSectionIpProtocols => 'Protokoly IP';

  @override
  String get adminNetworkingSectionDiscovery => 'Zisťovanie v sieti';

  @override
  String get adminNetworkingSectionFirewall => 'Nastavenia firewallu a proxy';

  @override
  String get adminNetworkingLocalHttpPort => 'Číslo lokálneho HTTP portu';

  @override
  String get adminNetworkingLocalHttpPortHelp =>
      'Číslo TCP portu pre HTTP server.';

  @override
  String get adminNetworkingEnableHttpsHelp =>
      'Počúvať na HTTPS porte. Aby sa to prejavilo, musí byť nastavený aj platný certifikát.';

  @override
  String get adminNetworkingLocalHttpsPort => 'Číslo lokálneho HTTPS portu';

  @override
  String get adminNetworkingLocalHttpsPortHelp =>
      'Číslo TCP portu pre HTTPS server.';

  @override
  String get adminNetworkingBaseUrlHelp =>
      'Pridá podadresár do URL servera, napríklad https://example.com/jellyfin.';

  @override
  String get adminNetworkingBindAddress => 'Naviazať na lokálnu sieťovú adresu';

  @override
  String get adminNetworkingBindAddressHelp =>
      'Prepíše lokálnu IP adresu HTTP servera. Ponechajte prázdne na naviazanie na všetky adresy. Zmena vyžaduje reštart.';

  @override
  String get adminNetworkingLanNetworksHelp =>
      'IP adresy alebo záznamy IP/maska siete pre siete považované za lokálne pri obmedzeniach šírky pásma a vzdialeného prístupu. Ponechajte prázdne, ak sa majú za lokálne považovať všetky adresy RFC1918.';

  @override
  String get adminNetworkingKnownProxiesHelp =>
      'IP adresy alebo názvy hostiteľov proxy serverov pred týmto serverom. Potrebné na čítanie hlavičiek X-Forwarded-For. Zmena vyžaduje reštart.';

  @override
  String get adminNetworkingCustomCertPath =>
      'Cesta k vlastnému SSL certifikátu';

  @override
  String get adminNetworkingCertPathHelp =>
      'Cesta k súboru PKCS #12 s certifikátom a súkromným kľúčom pre TLS na vlastnej doméne.';

  @override
  String get adminNetworkingCertPasswordHelp =>
      'Zadajte heslo, ak ho váš certifikát vyžaduje.';

  @override
  String get adminNetworkingAllowRemote =>
      'Povoliť vzdialené pripojenia k tomuto serveru';

  @override
  String get adminNetworkingAllowRemoteHelp =>
      'Keď je vypnuté, všetky vzdialené pripojenia sú zablokované.';

  @override
  String get adminNetworkingRemoteIpFilterHelp =>
      'IP adresy alebo záznamy IP/maska siete vzdialených sietí. Ponechajte prázdne na povolenie všetkých vzdialených adries.';

  @override
  String get adminNetworkingRemoteIpFilterMode =>
      'Režim filtra vzdialených IP adries';

  @override
  String get adminNetworkingPublicHttpPortHelp =>
      'Verejný port namapovaný na lokálny HTTP port.';

  @override
  String get adminNetworkingPublicHttpsPortHelp =>
      'Verejný port namapovaný na lokálny HTTPS port.';

  @override
  String get adminNetworkingAutoDiscoveryLabel =>
      'Povoliť automatické vyhľadávanie';

  @override
  String get adminNetworkingAutoDiscoveryHelp =>
      'Umožní aplikáciám nájsť tento server na UDP porte 7359.';

  @override
  String get adminNetworkingSamePublishedUri =>
      'Použiť rovnaké publikované URI servera pre interný aj externý prístup';

  @override
  String get adminNetworkingPublishedUri => 'Publikované URI servera';

  @override
  String get adminNetworkingPublishedUriHelp =>
      'Prepíše URI, ktoré server poskytuje, na základe rozhrania alebo IP adresy klienta.';

  @override
  String get adminNetworkingInternalUri => 'Interné URI';

  @override
  String get adminNetworkingInternalUriHelp =>
      'Publikované URI servera pre interný prístup.';

  @override
  String get adminNetworkingExternalUri => 'Externé URI';

  @override
  String get adminNetworkingExternalUriHelp =>
      'Publikované URI servera pre externý prístup.';

  @override
  String get adminNetworkingOtherPublishedUris => 'Ostatné publikované URI';

  @override
  String get adminNetworkingOtherPublishedUrisHelp =>
      'URI pre jednu podsieť alebo rozhranie zapísané ako podsieť=URI.';

  @override
  String get adminBackupsHelp =>
      'Vytvárajte a obnovujte snímky servera. Môžu obsahovať databázu, metadáta, titulky a obrázky trickplay.';

  @override
  String get adminBackupDisclaimer =>
      'V závislosti od veľkosti knižnice môže zálohovanie chvíľu trvať.';

  @override
  String get adminBackupTasksWarningTitle => 'Bežia naplánované úlohy';

  @override
  String get adminBackupTasksWarning =>
      'Pred vytvorením zálohy tieto úlohy zastavte alebo počkajte na ich dokončenie.';

  @override
  String get adminBackupArchiveNotFound =>
      'Server nenašiel tento archív zálohy.';

  @override
  String get adminRestoreInProgress => 'Prebieha obnova';

  @override
  String get adminRestoreWaitingForServer =>
      'Čaká sa na opätovné spustenie servera.';

  @override
  String get adminRestoreSucceeded => 'Obnova dokončená';

  @override
  String get adminLogWatch => 'Sledovať';

  @override
  String get adminLogStopWatching => 'Prestať sledovať';

  @override
  String get adminPluginInstallConfirmTitle => 'Potvrdiť inštaláciu doplnku';

  @override
  String get adminPluginInstallDisclaimer =>
      'Inštalácia doplnku tretej strany prináša riziká. Môže obsahovať nestabilný alebo škodlivý kód a môže sa kedykoľvek zmeniť. Inštalujte iba doplnky od autorov, ktorým dôverujete, a majte na pamäti, čo môžu robiť – napríklad dopytovať externé služby, spomaľovať skenovanie knižnice alebo pridávať úlohy na pozadí.';

  @override
  String get adminGroupOverview => 'Prehľad';

  @override
  String get adminGroupLibrary => 'Knižnica';

  @override
  String get adminGroupPlayback => 'Prehrávanie';

  @override
  String get adminGroupPeople => 'Osoby';

  @override
  String get adminGroupSystem => 'Systém';

  @override
  String get adminAreasLabel => 'Oblasti správy';

  @override
  String get adminPagesLabel => 'Stránky';

  @override
  String get adminPageDescDashboard =>
      'Stav servera, relácie a nedávna aktivita';

  @override
  String get adminPageDescAnalytics => 'Veľkosti knižníc, kodeky a formáty';

  @override
  String get adminPageDescActivity => 'Všetko, čo sa udialo na serveri';

  @override
  String get adminPageDescTasks => 'Skenovania, čistenia a ich spúšťače';

  @override
  String get adminPageDescLibraries => 'Priečinky, skenery a zdroje metadát';

  @override
  String get adminPageDescDisplay => 'Ako sa knižnice zobrazujú používateľom';

  @override
  String get adminPageDescMetadata => 'Predvolený jazyk, krajina a obrázky';

  @override
  String get adminPageDescNfo => 'Čítanie a ukladanie Kodi NFO';

  @override
  String get adminPageDescLiveTv =>
      'Tunery, údaje programového sprievodcu a nahrávky';

  @override
  String get adminPageDescTranscoding =>
      'Hardvérová akcelerácia, enkódery, mapovanie tónov';

  @override
  String get adminPageDescResume =>
      'Kedy sa položky považujú za začaté alebo prehrané';

  @override
  String get adminPageDescStreaming => 'Limit vzdialeného dátového toku';

  @override
  String get adminPageDescTrickplay => 'Náhľadové miniatúry pri pretáčaní';

  @override
  String get adminPageDescUsers => 'Účty, prístup a rodičovská kontrola';

  @override
  String get adminPageDescDevices => 'Prihlásené zariadenia a ich názvy';

  @override
  String get adminPageDescApiKeys => 'Kľúče pre aplikácie a skripty';

  @override
  String get adminPageDescSettings => 'Názov servera, jazyk, cesty, výkon';

  @override
  String get adminPageDescBranding =>
      'Prihlasovacia správa, vlastné CSS, úvodná obrazovka';

  @override
  String get adminPageDescNetworking => 'Porty, HTTPS, LAN a vzdialený prístup';

  @override
  String get adminPageDescPlugins => 'Nainštalované doplnky a katalóg';

  @override
  String get adminPageDescRepositories => 'Odkiaľ pochádzajú doplnky';

  @override
  String get adminPageDescBackups => 'Vytváranie a obnova záloh servera';

  @override
  String get adminPageDescLogs => 'Súbory záznamov servera';

  @override
  String adminSearchSettingsHint(int count) {
    return 'Prehľadať nastavenia ($count)';
  }

  @override
  String get adminSearchNoResults => 'Žiadne vyhovujúce nastavenia';

  @override
  String get adminSearchClear => 'Vymazať vyhľadávanie';

  @override
  String get adminUnsavedChanges => 'Neuložené zmeny';

  @override
  String get adminDiscard => 'Zahodiť';

  @override
  String get adminLeaveTitle => 'Zahodiť neuložené zmeny?';

  @override
  String get adminLeaveMessage => 'Zmeny na tejto stránke ešte neboli uložené.';

  @override
  String get adminKeepEditing => 'Pokračovať v úpravách';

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
    return 'Odstrániť zariadenie \"$name\"? Používateľ sa bude musieť na tomto zariadení znova prihlásiť.';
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
    return '$hours hod';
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
  String get adminEnableHardwareEncoding => 'Povoliť hardvérové kódovanie';

  @override
  String get adminEnableHardwareDecoding =>
      'Povoliť hardvérové dekódovanie pre:';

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
  String get adminMetadataFieldCustomRating => 'Vlastné hodnotenie';

  @override
  String get adminMetadataFieldTagline => 'slogan';

  @override
  String get adminMetadataFieldOverview => 'Prehľad';

  @override
  String get adminMetadataFieldDisplayOrder => 'Poradie zobrazenia';

  @override
  String get adminMetadataDisplayOrderAired => 'Podľa vysielania';

  @override
  String get adminMetadataDisplayOrderOriginalAirDate =>
      'Pôvodný dátum vysielania';

  @override
  String get adminMetadataDisplayOrderAbsolute => 'Absolútne';

  @override
  String get adminMetadataDisplayOrderDvd => 'DVD';

  @override
  String get adminMetadataDisplayOrderDigital => 'Digitálne';

  @override
  String get adminMetadataDisplayOrderStoryArc => 'Dejová línia';

  @override
  String get adminMetadataDisplayOrderProduction => 'Produkčné';

  @override
  String get adminMetadataDisplayOrderTv => 'TV';

  @override
  String get adminMetadataDisplayOrderAlternate => 'Alternatívne';

  @override
  String get adminMetadataDisplayOrderRegional => 'Regionálne';

  @override
  String get adminMetadataDisplayOrderAlternateDvd => 'Alternatívne DVD';

  @override
  String get adminMetadataDisplayOrderDateModified => 'Dátum úpravy';

  @override
  String get adminMetadataDisplayOrderSortName => 'Názov na zoradenie';

  @override
  String get adminMetadataDisplayOrderReleaseDate => 'Dátum vydania';

  @override
  String get adminMetadataSettings => 'Nastavenia metadát';

  @override
  String get adminMetadataDownloadLanguage => 'Preferovaný jazyk sťahovania';

  @override
  String get adminMetadataCountryRegion => 'Krajina/Región';

  @override
  String get adminMetadataInheritHelp =>
      'Ponechajte na možnosti Predvolené, ak chcete nastavenie zdediť z nadradenej položky alebo z predvoleného nastavenia servera.';

  @override
  String get adminMetadataField3DFormat => '3D formát';

  @override
  String get adminMetadataPersonKindActor => 'Herec';

  @override
  String get adminMetadataPersonKindDirector => 'Režisér';

  @override
  String get adminMetadataPersonKindComposer => 'Skladateľ';

  @override
  String get adminMetadataPersonKindWriter => 'Scenárista';

  @override
  String get adminMetadataPersonKindGuestStar => 'Hosťujúca hviezda';

  @override
  String get adminMetadataPersonKindProducer => 'Producent';

  @override
  String get adminMetadataPersonKindConductor => 'Dirigent';

  @override
  String get adminMetadataPersonKindLyricist => 'Textár';

  @override
  String get adminMetadataPersonKindArranger => 'Aranžér';

  @override
  String get adminMetadataPersonKindEngineer => 'Zvukový inžinier';

  @override
  String get adminMetadataPersonKindMixer => 'Mixér zvuku';

  @override
  String get adminMetadataPersonKindRemixer => 'Remixer';

  @override
  String get adminMetadataPersonKindCreator => 'Tvorca';

  @override
  String get adminMetadataPersonKindArtist => 'Interpret';

  @override
  String get adminMetadataPersonKindAlbumArtist => 'Interpret albumu';

  @override
  String get adminMetadataPersonKindAuthor => 'Autor';

  @override
  String get adminMetadataPersonKindIllustrator => 'Ilustrátor';

  @override
  String get adminMetadataPersonKindPenciller => 'Kreslič';

  @override
  String get adminMetadataPersonKindInker => 'Tušovač';

  @override
  String get adminMetadataPersonKindColorist => 'Kolorista';

  @override
  String get adminMetadataPersonKindLetterer => 'Autor písma';

  @override
  String get adminMetadataPersonKindCoverArtist => 'Autor obalu';

  @override
  String get adminMetadataPersonKindEditor => 'Editor';

  @override
  String get adminMetadataPersonKindTranslator => 'Prekladateľ';

  @override
  String get adminMetadataPersonKindNarrator => 'Rozprávač';

  @override
  String get adminMetadataAirDays => 'Dni vysielania';

  @override
  String get adminMetadataLockItem =>
      'Uzamknúť túto položku, aby sa zabránilo budúcim zmenám metadát';

  @override
  String get adminMetadataEnabledFields => 'Povolené polia';

  @override
  String get adminMetadataEnabledFieldsHelp =>
      'Zrušením začiarknutia poľa ho uzamknete a zabránite zmene jeho údajov.';

  @override
  String get adminMetadataLockFieldName => 'Meno';

  @override
  String get adminMetadataLockFieldOverview => 'Prehľad';

  @override
  String get adminMetadataLockFieldGenres => 'Žánre';

  @override
  String get adminMetadataLockFieldOfficialRating => 'Rodičovské hodnotenie';

  @override
  String get adminMetadataLockFieldCast => 'Osoby';

  @override
  String get adminMetadataLockFieldProductionLocations => 'Miesta produkcie';

  @override
  String get adminMetadataLockFieldBirthLocation => 'Miesto narodenia';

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
  String get adminPluginsRestartRequired => 'Vyžaduje reštart';

  @override
  String get adminPluginsNoSearchResults =>
      'Vášmu vyhľadávaniu nezodpovedajú žiadne doplnky';

  @override
  String get adminPluginsNoneInstalled => 'Nie sú nainštalované žiadne doplnky';

  @override
  String get adminPluginsNoneActive => 'Žiadne aktívne doplnky';

  @override
  String get adminPluginsNoneRequireRestart =>
      'Žiadne doplnky nevyžadujú reštart servera';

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
  String get adminPlaybackEnableHwEncoding => 'Povoliť hardvérové kódovanie';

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
  String get adminTrickplayHwEncoding => 'Povoliť hardvérové kódovanie';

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
      other: '$count účastníkov',
      few: '$count účastníci',
      one: '$count účastník',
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
  String get syncPlayRepeatSubtitle =>
      'Opakovať jednu položku alebo celé poradie prehrávania';

  @override
  String get syncPlayRepeatOne => 'Jeden';

  @override
  String get syncPlayShuffleSubtitle =>
      'Prehrávať poradie postupne alebo náhodne';

  @override
  String get syncPlayShuffleModeShuffled => 'Zamiešané';

  @override
  String get syncPlayShuffleModeSorted => 'Zoradené';

  @override
  String get syncPlayParticipantYou => 'Vy';

  @override
  String syncPlayGroupSubtitle(String participants, String detail) {
    return '$participants · $detail';
  }

  @override
  String get syncPlayNothingQueued => 'zatiaľ nič v poradí';

  @override
  String get syncPlayOthersCanJoinHint =>
      'Ostatní sa môžu pripojiť zo svojej obrazovky SyncPlay, kým táto skupina existuje.';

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
      'Sledujte spoločne s každým, kto sa pripojí';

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
    return 'Dostupné skupiny · $count';
  }

  @override
  String get syncPlayNoGroupsAvailable => 'Nie sú dostupné žiadne skupiny';

  @override
  String get syncPlayNoGroupsAvailableHint =>
      'Skupiny, ktoré na tomto serveri vytvoria ostatní, sa zobrazia tu.';

  @override
  String get syncPlayJoinGroupQuestion => 'Pripojiť sa k skupine SyncPlay?';

  @override
  String get syncPlayJoinGroupWarning =>
      'Pripojenie sa k skupine SyncPlay môže nahradiť váš aktuálny zoznam prehrávania. Pokračovať?';

  @override
  String get syncPlayJoinReplacesQueueNote =>
      'Pripojenie do skupiny môže nahradiť vaše aktuálne poradie prehrávania.';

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
  String get retryWithTranscode => 'Skúste to znova s prekódovaním';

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
  String get offlineSavedMedia => 'Stiahnuté';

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
  String get subtitlesLabel => 'Titulky';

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
  String get kidsMode => 'Detský režim';

  @override
  String get kidsModeSubtitle =>
      'Zjednoduší aplikáciu a uzamkne jej opustenie kódom PIN';

  @override
  String get kidsModeExit => 'Ukončiť detský režim';

  @override
  String get kidsModeExitSubtitle =>
      'Zadajte PIN na obnovenie plnej verzie aplikácie';

  @override
  String get kidsModeNoPin =>
      'Na tomto zariadení nie je nastavený PIN pre detský režim, preto zostáva zapnutý. Vypnete ho vymazaním údajov aplikácie.';

  @override
  String get kidsShowsTitle => 'Moje seriály';

  @override
  String get kidsShowsSayIt => 'Povedz to';

  @override
  String get kidsShowsSpellIt => 'Vyhláskuj to';

  @override
  String get kidsShowsEmpty => 'Zatiaľ tu nie sú žiadne seriály';

  @override
  String get kidsSpellPickLetter => 'Vyber písmeno';

  @override
  String kidsSpellNoMatch(String letters) {
    return 'Nič s názvom „$letters“';
  }

  @override
  String get kidsSpellTryAnother => 'Skús iné písmeno alebo si vyber z týchto';

  @override
  String get kidsMoviesTitle => 'Moje filmy';

  @override
  String get kidsMoviesEmpty => 'Zatiaľ tu nie sú žiadne filmy';

  @override
  String get kidsGamesTitle => 'Moje hry';

  @override
  String get kidsGamesEmpty => 'Zatiaľ tu nie sú žiadne hry';

  @override
  String kidsHomeGreeting(String name) {
    return 'Ahoj, $name!';
  }

  @override
  String kidsModeAsk(String names) {
    return 'Spýtaj sa: $names';
  }

  @override
  String get kidsModeAskSubtitle =>
      'Pošle im správu na vypnutie detského režimu';

  @override
  String kidsModeAskOr(String first, String last) {
    return '$first alebo $last';
  }

  @override
  String kidsModeAskWaiting(String names) {
    return 'Čaká sa na odpoveď ($names)';
  }

  @override
  String kidsModeAskYes(String title) {
    return '$title súhlasí';
  }

  @override
  String kidsModeAskNo(String title) {
    return '$title hovorí, že teraz nie';
  }

  @override
  String get kidsModeAskEnded => 'Nikto neodpovedal. Môžeš sa spýtať neskôr.';

  @override
  String get kidsModeAskFailed => 'Správa sa neodoslala. Skús to znova.';

  @override
  String kidsAskTitle(String name) {
    return '$name chce opustiť detský režim';
  }

  @override
  String kidsAskBody(String name) {
    return 'Schválením vypnete detský režim na zariadení, ktoré používa $name.';
  }

  @override
  String kidsAskApproved(String name) {
    return 'Detský režim sa pre používateľa $name vypína';
  }

  @override
  String kidsAskDenied(String name) {
    return 'Detský režim zostáva pre používateľa $name zapnutý';
  }

  @override
  String kidsAskAlreadyAnswered(String title) {
    return 'Už prišla odpoveď ($title)';
  }

  @override
  String get kidsAskGone => 'Táto žiadosť sa skončila';

  @override
  String get kidsAskInKidsMode =>
      'Toto zariadenie je v detskom režime, preto musí dospelý odpovedať na svojom vlastnom zariadení.';

  @override
  String kidsModePinToSwitchUser(String name) {
    return 'Zadajte PIN detského režimu na prepnutie na používateľa $name';
  }

  @override
  String get kidsPlayerWords => 'Slová na obrazovke';

  @override
  String get kidsPlayerAlmostDone => 'Už takmer koniec!';

  @override
  String get pinIncorrect => 'Nesprávny PIN';

  @override
  String pinTryAgainIn(String wait) {
    return 'Príliš veľa pokusov. Skúste to znova o $wait.';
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
  String get removeFromPlaylist => 'Odstrániť zo zoznamu skladieb';

  @override
  String removeFromPlaylistConfirm(String item, String playlist) {
    return 'Odstrániť položku $item zo zoznamu $playlist?';
  }

  @override
  String get removeFromPlaylistFailed =>
      'Nepodarilo sa odstrániť zo zoznamu skladieb';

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
  String get continueWatchingAndNextUp =>
      'Pokračovať v sledovaní a nasledujúce epizódy';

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
  String get playerTooltipPictureInPicture => 'Obraz v obraze';

  @override
  String get playerTooltipExitPictureInPicture => 'Ukončiť obraz v obraze';

  @override
  String get playerPlayingInPictureInPicture =>
      'Prehráva sa v režime obraz v obraze';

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
  String get playerTooltipMinimize => 'Minimalizovať prehrávač';

  @override
  String get miniPlayerOpenPlayer => 'Otvoriť prehrávač';

  @override
  String get contextMenuMarkWatched => 'Označiť ako sledované';

  @override
  String get contextMenuMarkUnwatched => 'Označiť ako nepozerané';

  @override
  String get contextMenuAddToFavorites => 'Pridať k obľúbeným';

  @override
  String get contextMenuRemoveFromFavorites => 'Odstrániť z obľúbených';

  @override
  String get contextMenuGoToSeason => 'Prejsť na sériu';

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
  String get contextMenuRemoveFromCollection => 'Odstrániť z kolekcie';

  @override
  String removeFromCollectionConfirm(String item, String collection) {
    return 'Odstrániť položku $item z kolekcie $collection? Položka zostane vo vašej knižnici.';
  }

  @override
  String get removeFromCollectionFailed => 'Nepodarilo sa odstrániť z kolekcie';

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
      'Certifikát tohto servera nie je dôveryhodný. Ak ide o váš vlastný server a používa samopodpísaný alebo súkromný certifikát, môžete ho tu povoliť.';

  @override
  String get clientCertTitle => 'Klientsky certifikát';

  @override
  String clientCertHost(String host) {
    return 'Certifikát pre $host';
  }

  @override
  String get clientCertChooseFile => 'Vybrať súbor';

  @override
  String get clientCertPassword => 'Heslo certifikátu';

  @override
  String get clientCertStartUpload => 'Odoslať z telefónu';

  @override
  String get clientCertUploadHint =>
      'Naskenujte tento kód telefónom alebo otvorte adresu v jeho prehliadači, potom vyberte súbor a zadajte jeho heslo.';

  @override
  String get clientCertStopUpload => 'Prestať čakať';

  @override
  String get clientCertNoFileData =>
      'Súbor sa nepodarilo prečítať. Skúste to znova.';

  @override
  String get clientCertPickFailed => 'Nepodarilo sa otvoriť výber súboru.';

  @override
  String get clientCertUploadFailed =>
      'Nepodarilo sa spustiť stránku na nahrávanie. Skúste to znova.';

  @override
  String get clientCertNoSecureStorage =>
      'Toto zariadenie nemá bezpečné úložisko, takže certifikát sa nedá uložiť. V systéme Linux nainštalujte libsecret a skúste to znova.';

  @override
  String get clientCertDecodeFailed =>
      'Tento súbor sa nepodarilo načítať ako certifikát. Uistite sa, že ide o súbor .p12 alebo .pfx.';

  @override
  String get clientCertWrongPassword =>
      'Zadané heslo tento certifikát neodomkne.';

  @override
  String get clientCertRequired =>
      'Tento server vyžaduje klientsky certifikát (mTLS). Ak chcete pokračovať, pridajte certifikát pre tohto hostiteľa.';

  @override
  String clientCertExpired(String date) {
    return 'Platnosť certifikátu pre tento server vypršala dňa $date. Ak chcete pokračovať, nahraďte ho.';
  }

  @override
  String get clientCertAddButton => 'Pridať klientsky certifikát';

  @override
  String get settingsClientCertificates => 'Klientske certifikáty';

  @override
  String get settingsClientCertificatesSubtitle =>
      'Certifikáty, ktoré táto aplikácia predkladá serverom, ktoré ich vyžadujú (mTLS)';

  @override
  String get clientCertSubject => 'Subjekt';

  @override
  String clientCertExpires(String date) {
    return 'Platnosť do $date';
  }

  @override
  String get clientCertReplace => 'Nahradiť';

  @override
  String get clientCertAdd => 'Pridať certifikát';

  @override
  String get clientCertAddHostPrompt =>
      'Ktorý hostiteľ servera potrebuje certifikát?';

  @override
  String get itemBlockedByParentalControls => 'Toto nie je k dispozícii';

  @override
  String get blockedRatingsCeilingHint =>
      'Zablokovanie hodnotenia zablokuje aj všetky prísnejšie hodnotenia.';

  @override
  String get blockedRatingsUnrankedSection => 'Blokuje iba samotné hodnotenie';

  @override
  String get settingsHomePage => 'Domovská stránka';

  @override
  String get settingsTwentyFourHourClock => '24-hodinové hodiny';

  @override
  String get settingsTwentyFourHourClockSubtitle =>
      'Používajte 24-hodinové formátovanie času všade tam, kde sú zobrazené hodiny';

  @override
  String get settingsDateFormat => 'Formát dátumu';

  @override
  String get settingsDateFormatDescription =>
      'Vyberte si formát mesiac-deň, deň-mesiac alebo predvolený formát podľa miestneho nastavenia pre kalendár a dátumy vydania';

  @override
  String get dateFormatSystem => 'Predvolený podľa miestneho nastavenia';

  @override
  String get dateFormatMonthDay => 'Mesiac / deň (nov 10)';

  @override
  String get dateFormatDayMonth => 'Deň / mesiac (10. nov)';

  @override
  String get settingsShowShuffleButtonInNavigation =>
      'Zobraziť tlačidlo „Prekvap ma“ v navigačnom paneli';

  @override
  String get settingsShowGenresButtonInNavigation =>
      'Zobraziť tlačidlo žánrov na navigačnom paneli';

  @override
  String get settingsShowFavoritesButtonInNavigation =>
      'Zobraziť tlačidlo obľúbených na navigačnom paneli';

  @override
  String get settingsShowLiveTvButtonInNavigation =>
      'Zobraziť tlačidlo Živé vysielanie v navigačnom paneli, keď má server knižnicu živého vysielania';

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
  String get useNativeEmulator => 'Natívna emulácia';

  @override
  String get useNativeEmulatorSubtitle =>
      'Hrať hry pomocou natívnych jadier namiesto webového prehrávača EmulatorJS';

  @override
  String get emulatorCores => 'Jadrá emulátora';

  @override
  String get emulatorCoresSubtitle =>
      'Stiahnite si systémy na natívne hranie hier';

  @override
  String get emulatorCoresDescription =>
      'Vyberte, ktoré systémy chcete nainštalovať. Jadrá poskytuje projekt libretro a umožňujú spúšťať hry natívne namiesto zobrazenia v prehliadači.';

  @override
  String get emulatorCoreDownloading => 'Sťahovanie';

  @override
  String get emulatorCoreUnavailable =>
      'Nie je k dispozícii pre toto zariadenie';

  @override
  String get emulatorCoreDownloadFailed =>
      'Jadro sa nepodarilo stiahnuť. Skontrolujte pripojenie a skúste to znova.';

  @override
  String emulatorCoreResetSettings(String system) {
    return 'Obnoviť predvolené nastavenia systému $system';
  }

  @override
  String get emulatorCoreSettingsReset =>
      'Nastavenia boli obnovené na predvolené hodnoty.';

  @override
  String get emulatorCoreResetSettingsFailed =>
      'Nastavenia sa nepodarilo obnoviť. Skontrolujte pripojenie a skúste to znova.';

  @override
  String get downloadedGames => 'Stiahnuté hry';

  @override
  String get downloadedGamesSubtitle => 'Uvoľnite miesto zabrané súbormi hier';

  @override
  String get downloadedGamesDescription =>
      'Hry sa pred spustením skopírujú do tohto zariadenia. Odstráňte tie, ktoré ste už dohrali, aby ste uvoľnili miesto. Uložené pozície zostávajú na serveri a neodstránia sa.';

  @override
  String get downloadedGamesEmpty =>
      'Do tohto zariadenia zatiaľ neboli stiahnuté žiadne hry.';

  @override
  String downloadedGamesTotal(int count, String size) {
    return 'Počet hier: $count, $size';
  }

  @override
  String get removeAllDownloadedGames => 'Odstrániť všetko';

  @override
  String removeDownloadedGameConfirm(String title) {
    return 'Odstrániť hru $title z tohto zariadenia? Pri ďalšom spustení sa znova stiahne.';
  }

  @override
  String get removeAllDownloadedGamesConfirm =>
      'Odstrániť všetky stiahnuté hry z tohto zariadenia? Pri ďalšom spustení sa znova stiahnu.';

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
      'Pozerajte spolu s priateľmi na tomto serveri, všetci synchronizovane';

  @override
  String get settingsSkipIntrosAndOutros => 'Preskočiť úvody a závery?';

  @override
  String settingsMediaSegmentTypeAction(String segment) {
    return 'Segmenty: $segment';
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
  String get settingsSkipButtonAutoHide =>
      'Automaticky skryť tlačidlo preskočenia';

  @override
  String get settingsSkipButtonAutoHideDescription =>
      'Po niekoľkých sekundách automaticky skryť tlačidlo na preskočenie úvodu a záveru.';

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
      'Spôsob prispôsobenia videa obrazovke. Priblížiť na vyplnenie zväčší obraz, kým nevyplní celú obrazovku, a oreže okraje. Nerozpoznáva čierne pruhy.';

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
  String get settingsRedetectDisplay => 'Znova rozpoznať displej';

  @override
  String get settingsRedetectDisplayDescription =>
      'Znova zistiť od TV, aké formáty HDR podporuje. Použite túto možnosť, ak sa tituly v Dolby Vision alebo HDR10 prekódujú po tom, čo bol TV alebo prijímač zapnutý neskôr.';

  @override
  String get settingsDisplayIsSdr => 'Môj TV nepodporuje HDR';

  @override
  String get settingsDisplayIsSdrDescription =>
      'Prestať oznamovať podporu HDR pre tento displej. Použite iba v prípade, že detekcia opakovane hlási HDR, ktoré váš TV v skutočnosti nedokáže zobraziť.';

  @override
  String settingsDisplayRedetected(String formats) {
    return 'Displej znova rozpoznaný: $formats';
  }

  @override
  String get settingsDisplayNoHdrDetected => 'Nezistili sa žiadne formáty HDR';

  @override
  String get settingsDisplayMarkedSdr => 'Displej uložený ako SDR';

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
  String get settingsHideControlsAfter => 'Skryť ovládacie prvky po';

  @override
  String get settingsHideControlsAfterDescription =>
      'Ako dlho zostanú ovládacie prvky prehrávača na obrazovke po poslednom stlačení tlačidla, ťuknutí alebo pohybe myši.';

  @override
  String get settingsHdrControlsDimming => 'Stmaviť ovládacie prvky pri HDR';

  @override
  String get settingsHdrControlsDimmingDescription =>
      'Biela farba vyzerá pri HDR videu oveľa jasnejšie, preto sa ovládacie prvky prehrávača počas prehrávania stmavia o túto hodnotu.';

  @override
  String get settingsBitstreamAc3ToExternalDecoder =>
      'Bitstream AC3 do externého dekodéra';

  @override
  String get settingsCinemaMode => 'Režim Kino';

  @override
  String get settingsCinemaModeSubtitle =>
      'Prehrajte si upútavky/prerolly pred hlavnou funkciou';

  @override
  String get settingsCinemaModeEpisodes => 'Režim kina pre epizódy';

  @override
  String get settingsCinemaModeEpisodesSubtitle =>
      'Prehrávať úvodné ukážky aj pred epizódami seriálov';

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
  String get settingsLiveTvDirect => 'Priame prehrávanie živého vysielania';

  @override
  String get settingsLiveTvDirectSubtitle =>
      'Povoliť priame prehrávanie pre živé televízne vysielanie';

  @override
  String get settingsOpenGroups => 'Otvoriť spoločné sledovanie';

  @override
  String get settingsOpenGroupsSubtitle =>
      'Spustite nové alebo sa pripojte k prebiehajúcemu';

  @override
  String get settingsSyncplayEnabled => 'Spoločné sledovanie';

  @override
  String get settingsSyncplayEnabledSubtitle =>
      'Pozerajte spolu s priateľmi na tomto serveri, všetci synchronizovane';

  @override
  String get settingsSyncplayButton => 'Zobraziť tlačidlo Spoločné sledovanie';

  @override
  String get settingsSyncplayButtonSubtitle =>
      'Zobraziť tlačidlo Spoločné sledovanie v navigačnom paneli';

  @override
  String get settingsSyncplayAdvancedCorrection => 'Pokročilá korekcia';

  @override
  String get settingsSyncplayAdvancedCorrectionSubtitle =>
      'Oneskorenia a dodatočný posun';

  @override
  String get settingsSyncplaySyncCorrection => 'Korekcia synchronizácie';

  @override
  String get settingsSyncplaySyncCorrectionSubtitle =>
      'Udržiavať toto zariadenie synchronizované s miestnosťou';

  @override
  String get settingsSyncplaySpeedToSync => 'Synchronizácia rýchlosťou';

  @override
  String get settingsSyncplaySpeedToSyncSubtitle =>
      'Prehrávať o niečo rýchlejšie alebo pomalšie na dobehnutie';

  @override
  String get settingsSyncplaySkipToSync => 'Synchronizácia preskočením';

  @override
  String get settingsSyncplaySkipToSyncSubtitle =>
      'Preskočiť dopredu, keď je rozdiel príliš veľký';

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
    return 'Nedávno pridané: $libraryName';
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
  String get skipSilenceTitle => 'Preskočiť ticho';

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
  String get enableTunnelingTitle => 'Povoliť tunelovanie';

  @override
  String get enableTunnelingSubtitle =>
      'Pokročilé. Smeruje zvuk a video cez prepojenú hardvérovú cestu. Predvolene vypnuté, pretože na niektorých zariadeniach spôsobuje výpadky zvuku a videa.';

  @override
  String get mapDolbyVisionP7Title =>
      'Vždy prehrávať Dolby Vision Profile 7 ako HDR10';

  @override
  String get mapDolbyVisionP7Subtitle =>
      'Preskočiť konverziu na profil 8 a orezať streamy Dolby Vision profilu 7 na HEVC kompatibilné s HDR10. Použite, ak skonvertované streamy vyzerajú nesprávne.';

  @override
  String get stripDolbyVisionHdr10PlusTitle =>
      'Prehrávať Dolby Vision s HDR10+ ako HDR10+';

  @override
  String get stripDolbyVisionHdr10PlusSubtitle =>
      'Odstrániť vrstvu Dolby Vision z videí, ktoré majú aj HDR10+. Zapnite túto možnosť, ak sa tieto videá prehrávajú so zvukom, ale s čiernou obrazovkou.';

  @override
  String get subtitlesUseEmbeddedStyles => 'Použiť vstavané štýly titulkov';

  @override
  String get subtitlesUseEmbeddedStylesSubtitle =>
      'Použiť farby, písma a umiestnenie vložené v stope titulkov. Vypnutím sa použijú vaše predvoľby štýlu titulkov.';

  @override
  String get subtitlesUseEmbeddedFontSizes =>
      'Použiť vstavané veľkosti písma titulkov';

  @override
  String get subtitlesUseEmbeddedFontSizesSubtitle =>
      'Použiť veľkosti písma vložené v stope titulkov. Vypnutím sa použije veľkosť titulkov z vašich predvolieb štýlu.';

  @override
  String get showMediaDetailsOnLibraryPage => 'Zobraziť podrobnosti o médiu';

  @override
  String get showMediaDetailsOnLibraryPageDescription =>
      'Zobraziť podrobnosti o vybratej položke v hornej časti stránok knižnice.';

  @override
  String get libraryCardTitles => 'Názvy pod plagátmi';

  @override
  String get libraryCardTitlesDescription =>
      'Zobraziť názov a podrobnosti každej položky pod jej obrázkom v mriežkach knižnice.';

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
      'Tento motív sa nepodarilo stiahnuť. Skontrolujte pripojenie a skúste to znova.';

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
  String get savedThemesTitle => 'Uložené motívy';

  @override
  String get savedThemesEmpty =>
      'Pre tento server sa nenašli žiadne uložené témy.';

  @override
  String get savedThemesListDescription =>
      'Motívy z vášho servera a motívy uložené z Obchodu s motívmi. Tu je možné odstrániť iba motívy z Obchodu s motívmi.';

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
  String get themePreview => 'Náhľad';

  @override
  String get themePreviewKeep => 'Udržujte';

  @override
  String get themePreviewRevert => 'Vrátiť späť';

  @override
  String themeLayoutPromptTitle(String themeName) {
    return 'Motív $themeName má vlastné rozloženie';
  }

  @override
  String themeLayoutPromptMessage(String settings) {
    return 'Použiť jeho rozloženie aj na tomto zariadení? Zmení to: $settings.';
  }

  @override
  String get themeLayoutUse => 'Použiť jeho rozloženie';

  @override
  String get themeLayoutKeepMine => 'Ponechať moje';

  @override
  String get themeLayoutRestore => 'Obnoviť moje predchádzajúce rozloženie';

  @override
  String get themeLayoutScreens => 'Rozloženie stránky podrobností';

  @override
  String get themeLayoutMediaBar => 'Rozloženie panela médií';

  @override
  String get themeScreenLayouts => 'Použiť rozloženie motívu';

  @override
  String themeMediaBarLayoutSubtitle(String themeName) {
    return 'Motív $themeName rozvrhuje panel médií vlastným spôsobom namiesto režimu vyššie';
  }

  @override
  String themeScreenLayoutsSubtitle(String themeName) {
    return '$themeName rozvrhne túto stránku po svojom namiesto štýlu vyššie';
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
  String get homeRowsStyleCarousel => 'Karusel';

  @override
  String get homeRowsSection => 'Domovské riadky';

  @override
  String get rowsType => 'Rows Type';

  @override
  String get rowsTypeDescription =>
      'Klasický zachováva typ obrázka a informačné prekrytie pre každý riadok. Moderný používa riadky s prechodom z plagátu na pozadie. Karusel pridáva panel s podrobnosťami pod každý riadok.';

  @override
  String get modernCardsOnMyMediaRow => 'Moderné karty v riadku Moje médiá';

  @override
  String get modernCardsOnMyMediaRowDescription =>
      'Zobraziť prispôsobiteľné plagáty, ktoré sa pri zameraní zväčšia. Vypnutím sa bude vždy zobrazovať miniatúra na šírku.';

  @override
  String get homeRowsAllRows => 'Všetky riadky';

  @override
  String get homeRowsAllRowsTypeDescription =>
      'Použijú to riadky nastavené na možnosť Podľa všetkých riadkov';

  @override
  String get homeRowsAllRowsImageTypeDescription =>
      'Obrázok karty pre riadky nastavené na možnosť Podľa všetkých riadkov';

  @override
  String get homeRowTypeCarouselDescription =>
      'Panel s podrobnosťami pod riadkom';

  @override
  String get homeRowTypeModernDescription =>
      'Krátky informačný riadok pod kartou';

  @override
  String get homeRowTypeClassicDescription =>
      'Výber typu obrázka, podrobnosti v hornej časti obrazovky Domov';

  @override
  String get homeRowTypeClassicPlainDescription =>
      'Karty si zachovajú svoj tvar, bez podrobností';

  @override
  String get homeRowFollowAllRows => 'Podľa všetkých riadkov';

  @override
  String homeRowFollowAllRowsNow(String type) {
    return 'Momentálne $type';
  }

  @override
  String homeRowFollowAllRowsLine(String type) {
    return 'Podľa všetkých riadkov ($type)';
  }

  @override
  String get homeRowDetailsOn => 'Podrobnosti zapnuté';

  @override
  String get homeRowDetailsOff => 'Podrobnosti vypnuté';

  @override
  String get homeRowDetailsCarouselDescription =>
      'Zobraziť podrobnosti zameranej položky v paneli pod riadkom';

  @override
  String get homeRowDetailsModernDescription =>
      'Zobraziť hodnotenia a prehľad zameranej položky pod jej kartou';

  @override
  String get homeRowDetailsClassicDescription =>
      'Zobraziť podrobnosti zameranej položky v hornej časti obrazovky Domov';

  @override
  String get homeRowImageTypeDescription => 'Obrázok karty pre tento riadok';

  @override
  String get homeRowOptions => 'Možnosti';

  @override
  String get homeRowShowOnHome => 'Zobraziť na obrazovke Domov';

  @override
  String get homeRowMusicNote =>
      'Hudobné riadky používajú štvorcové obaly a nikdy nezobrazujú podrobnosti, preto tu nie sú k dispozícii možnosti Karusel, Typ obrázka ani Podrobnosti.';

  @override
  String get homeRowMyMediaNote =>
      'Riadok Moje médiá používa dlaždice knižníc a nikdy nezobrazuje podrobnosti, preto tu nie sú k dispozícii možnosti Karusel, Typ obrázka ani Podrobnosti.';

  @override
  String get homeRowMergedNextUpNote =>
      'Zlúčené s riadkom Pokračovať v pozeraní, ktorý určuje vzhľad tohto riadku.';

  @override
  String get sortOrder => 'Poradie zoradenia';

  @override
  String get ascending => 'Vzostupne';

  @override
  String get descending => 'Zostupne';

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
      'Zoradiť riadky Obľúbené vzostupne alebo zostupne.';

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
      'Zoradiť riadky Kolekcie vzostupne alebo zostupne.';

  @override
  String get collectionsRowShowEpisodes => 'Zobraziť jednotlivé epizódy';

  @override
  String get collectionsRowShowEpisodesSubtitle =>
      'Rozbaliť seriály a zobraziť každú epizódu samostatne.';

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
      'Zoradiť riadky Žánre vzostupne alebo zostupne.';

  @override
  String get genresRowItems => 'Položky v riadkoch žánrov';

  @override
  String get genresRowItemsDescription =>
      'Zobraziť v riadkoch žánrov filmy, seriály alebo oboje.';

  @override
  String get displayStudiosRows => 'Zobraziť riadok Štúdiá';

  @override
  String get displayStudiosRowsSubtitle =>
      'Zobraziť riadok Štúdiá v sekciách Domov.';

  @override
  String get sinceYouWatched => 'Keďže ste pozerali';

  @override
  String get sinceYouWatchedRowTitle => 'Keďže ste pozerali';

  @override
  String sinceYouWatchedItemRowTitle(String title) {
    return 'Keďže ste pozerali „$title“';
  }

  @override
  String sinceYouWatchedRowNumber(int number) {
    return 'Riadok Keďže ste pozerali $number';
  }

  @override
  String get displaySinceYouWatchedRows => 'Zobraziť riadky Keďže ste pozerali';

  @override
  String get displaySinceYouWatchedRowsSubtitle =>
      'Zobraziť a prispôsobiť riadky Keďže ste pozerali v sekciách Domov.';

  @override
  String get sinceYouWatchedSource => 'Zdroj odporúčaní';

  @override
  String get sinceYouWatchedSourceDescription =>
      'Vyberte zdroj odporúčaní (vlastný lokálny algoritmus Moonfin odporúča, Server odporúča z vášho mediálneho servera alebo metriky podobnosti TMDB. Poznámka: Online odporúčania vyžadujú integráciu Seerr).';

  @override
  String get sinceYouWatchedSourceLocal => 'Moonfin odporúča';

  @override
  String get sinceYouWatchedSourceServer => 'Server odporúča';

  @override
  String get sinceYouWatchedSourceOnline => 'Podobnosť TMDb';

  @override
  String get sinceYouWatchedSourceType => 'Typ zdroja';

  @override
  String get sinceYouWatchedSourceTypeDescription =>
      'Vyberte typ položiek na odporúčanie';

  @override
  String get sinceYouWatchedSourceItem => 'Zdrojová položka';

  @override
  String get sinceYouWatchedSourceItemDescription =>
      'Vyberte zdrojovú položku, na základe ktorej sa budú zobrazovať odporúčania';

  @override
  String get sinceYouWatchedRecentlyWatched => 'Nedávno pozreté';

  @override
  String get sinceYouWatchedNumRows => 'Počet riadkov na pridanie';

  @override
  String get sinceYouWatchedNumRowsDescription =>
      'Vyberte, koľko riadkov Keďže ste pozerali sa má zobraziť (1–5)';

  @override
  String get sinceYouWatchedIncludeWatched => 'Zahrnúť už pozreté';

  @override
  String get sinceYouWatchedIncludeWatchedSubtitle =>
      'Zahrnúť do odporúčaní aj pozreté položky';

  @override
  String get studiosRowSorting => 'Zoradenie riadku Štúdiá';

  @override
  String get studiosRowSortingDescription =>
      'Zoradiť riadok Štúdiá podľa názvu, nedávno pridaných a ďalších kritérií.';

  @override
  String get studiosRowSortOrderDescription =>
      'Vyberte vzostupné alebo zostupné poradie zoradenia.';

  @override
  String get selectStudiosToInclude => 'Vybrať štúdiá na zahrnutie';

  @override
  String get selectStudiosToIncludeDescription =>
      'Vyberte, ktoré štúdiá sa majú zahrnúť do riadku na obrazovke Domov.';

  @override
  String get selectAllStudios => 'Vyberte možnosť Všetky';

  @override
  String get deselectAllStudios => 'Zrušiť výber všetkých';

  @override
  String get tvStudiosFilter => 'TV štúdiá';

  @override
  String get movieStudiosFilter => 'Filmové štúdiá';

  @override
  String get selectedStudiosFilter => 'Vybrané štúdiá';

  @override
  String get unselectedStudiosFilter => 'Nevybrané štúdiá';

  @override
  String get filtersHeader => 'Filtre';

  @override
  String get showHeader => 'Zobraziť';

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
      'Zoradiť riadky Playlisty vzostupne alebo zostupne.';

  @override
  String get playlistsRowShowEpisodes => 'Zobraziť jednotlivé epizódy';

  @override
  String get playlistsRowShowEpisodesSubtitle =>
      'Rozbaliť seriály a zobraziť každú epizódu samostatne.';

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
      'Zoradiť riadky Audio vzostupne alebo zostupne.';

  @override
  String get sorting => 'Zoradenie';

  @override
  String get imdbRowsSorting => 'Zoradenie riadkov IMDb';

  @override
  String get imdbRowsSortingDescription =>
      'Zoradiť riadky IMDb podľa názvu, dátumu vydania, hodnotenia a ďalších kritérií.';

  @override
  String get imdbRowsSortOrderDescription =>
      'Zoradiť riadky IMDb vzostupne alebo zostupne.';

  @override
  String get tmdbRowsSorting => 'Zoradenie riadkov TMDB';

  @override
  String get tmdbRowsSortingDescription =>
      'Zoradiť riadky TMDB podľa názvu, dátumu vydania, hodnotenia a ďalších kritérií.';

  @override
  String get tmdbRowsSortOrderDescription =>
      'Zoradiť riadky TMDB vzostupne alebo zostupne.';

  @override
  String get seerrRowsSorting => 'Zoradenie riadkov Seerr';

  @override
  String get seerrRowsSortingDescription =>
      'Zoradiť riadky Seerr podľa názvu, dátumu vydania, hodnotenia a ďalších kritérií.';

  @override
  String get seerrRowsSortOrderDescription =>
      'Zoradiť riadky Seerr vzostupne alebo zostupne.';

  @override
  String get externalRowSortDefault => 'Predvolené (poradie v zozname)';

  @override
  String get externalRowSortName => 'Meno';

  @override
  String get externalRowSortReleaseDate => 'Dátum vydania';

  @override
  String get externalRowSortRating => 'Hodnotenie';

  @override
  String get externalRowSortPopularity => 'Popularita';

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
  String get cardSize => 'Veľkosť kariet';

  @override
  String get externalPlayerApp => 'Aplikácia externého prehrávača';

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
  String get locallyDecodedCodecs => 'Lokálne dekódované kodeky';

  @override
  String get transcodeTargetCodecs => 'Cieľové kodeky transkódovania';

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
  String get hevcSoftwareDirectPlay =>
      'Priame prehrávanie HEVC (softvérové dekódovanie)';

  @override
  String get hevcSoftwareDirectPlaySubtitle =>
      'Prehrávať HEVC do 1080p z pôvodného súboru namiesto požiadavky na transkódovanie serverom. Táto Apple TV ho dekóduje softvérovo, takže náročné 10-bitové súbory alebo súbory s vysokým dátovým tokom môžu trhať.';

  @override
  String get av1SoftwareUhdDirectPlay =>
      'Priame prehrávanie 4K AV1 (softvérové dekódovanie)';

  @override
  String get av1SoftwareUhdDirectPlaySubtitle =>
      'Prehrávať AV1 nad 1080p vrátane HDR10 z pôvodného súboru namiesto požiadavky na transkódovanie serverom. Toto zariadenie dekóduje AV1 softvérovo, takže náročné 4K súbory alebo súbory s vysokým dátovým tokom môžu trhať.';

  @override
  String get cadenceSlowdown => 'Plynulých 24 fps na 60 Hz TV';

  @override
  String get cadenceSlowdownSubtitle =>
      'Keď je vypnuté prispôsobenie snímkovej frekvencie, prehrávať 24 fps video o 0,1 % pomalšie, aby sedelo s TV bez vynechávania snímok. Nepoužíva sa, keď sa zvuk posiela priamo do prijímača.';

  @override
  String get upscaleLowResolutionVideo => 'Zvýšiť rozlíšenie videa pod 1080p';

  @override
  String get upscaleLowResolutionVideoSubtitle =>
      'Zaostrí SD a 720p video, aby sa prispôsobilo vašej obrazovke. Vyžaduje iOS, tvOS alebo macOS 26 a spotrebúva viac energie. HDR a Dolby Vision sa prehrávajú ako zvyčajne.';

  @override
  String get upscaleFullHdVideo => 'Zvýšiť rozlíšenie 1080p videa';

  @override
  String get upscaleFullHdVideoSubtitle =>
      'Zaostrí 1080p video na obrazovkách nad 1080p, napríklad na 4K TV. Vyžaduje iOS, tvOS alebo macOS 26 a spotrebúva viac energie. Na Apple TV sa Dolby Atmos v Dolby Digital Plus prehráva ako bežný priestorový zvuk.';

  @override
  String get upscaleAnimationLineArt =>
      'Zvýšiť rozlíšenie anime s kreslenými líniami';

  @override
  String get upscaleAnimationLineArtSubtitle =>
      'Používa škálovač určený pre kreslenú animáciu pri animovaných tituloch a všetkom v žánri Anime až do 1080p. Vyžaduje iOS, tvOS alebo macOS 26 a spotrebúva viac energie.';

  @override
  String get hdrToneMapping => 'Mapovanie tónov HDR';

  @override
  String get hdrToneMappingDescription =>
      'Nastavte túto hodnotu na maximálny jas vašej obrazovky a tituly HDR10 s vyšším jasom sa v aplikácii Moonfin namapujú na tento jas namiesto toho, aby to robila obrazovka. Vyžaduje tvOS alebo macOS 26. Dolby Vision a HDR10+ sa prehrávajú ako zvyčajne. Na Apple TV sa Dolby Atmos v Dolby Digital Plus prehráva ako bežný priestorový zvuk.';

  @override
  String get binauralHeadphones => 'Binaurálny zvuk pre slúchadlá';

  @override
  String get binauralHeadphonesSubtitle =>
      'Prehráva zvuk 5.1 a 7.1 ako 3D stereo, takže priestorový zvuk prichádza z okolia. Používa sa len pri pripojených slúchadlách.';

  @override
  String get atmosSpeakerLayout => 'Rozloženie reproduktorov Atmos';

  @override
  String get atmosSpeakerLayoutDescription =>
      'Zachováva Dolby Atmos pri videách, ktoré Apple TV dekóduje samo, napríklad AV1. Vyberte rozloženie reproduktorov prijímača alebo soundbaru, prípadne ho nechajte vypnuté, ak Atmos nepodporuje.';

  @override
  String get loudnessTarget => 'Cieľová hlasitosť';

  @override
  String get loudnessTargetDescription =>
      'Zvyšuje hlasitosť tichšie namixovaných filmov a seriálov na rovnomernú úroveň. Nikdy nič nestišuje. Keď je funkcia zapnutá, Atmos sa prehráva ako bežný priestorový zvuk a passthrough je vypnutý.';

  @override
  String get loudnessTargetStandard => 'Štandardná (-24 LUFS)';

  @override
  String get loudnessTargetLoud => 'Hlasná (-16 LUFS)';

  @override
  String get bufferAhead => 'Načítavanie dopredu';

  @override
  String get bufferAheadDescription =>
      'Určuje, koľko videa sa počas prehrávania načíta dopredu. Vyššia hodnota pomáha pri slabom pripojení, ale zaberá viac miesta v úložisku. Živá TV a prekódované videá nie sú ovplyvnené.';

  @override
  String get bufferAheadWholeVideo => 'Celé video';

  @override
  String get cadenceTipTitle => 'Zapnite prispôsobenie snímkovej frekvencie';

  @override
  String get cadenceTipMessage =>
      'Toto video sa nedá prehrať plynule pri aktuálnej obnovovacej frekvencii vášho TV. Na Apple TV otvorte Nastavenia > Video a zvuk > Prispôsobiť obsah a zapnite Prispôsobiť snímkovú frekvenciu.';

  @override
  String get cadenceTipSlowdownHint =>
      'Alebo zapnite Plynulých 24 fps na 60 Hz TV v aplikácii Moonfin v časti Prehrávanie > Kvalita a dekódovanie.';

  @override
  String get useExternalPlayer => 'Vždy používať externý prehrávač';

  @override
  String get useExternalPlayerSubtitle =>
      'Otvárať prehrávanie videa vo vybratej externej aplikácii na Android TV.';

  @override
  String get externalPlayerLiveTvOnly => 'Len živá TV';

  @override
  String get externalPlayerLiveTvOnlySubtitle =>
      'Používať externý prehrávač pre živú TV a všetko ostatné ponechať vo vstavanom prehrávači.';

  @override
  String get automaticQueuing => 'Automatické radenie do fronty';

  @override
  String get preferSdhSubtitles => 'Uprednostniť titulky SDH';

  @override
  String get preferSdhSubtitlesSubtitle =>
      'Pri automatickom výbere uprednostniť stopy titulkov SDH/CC.';

  @override
  String get preferTextSubtitles => 'Uprednostniť textové titulky';

  @override
  String get preferTextSubtitlesSubtitle =>
      'Uprednostňovať textové titulky (SRT, VTT) pred obrázkovými formátmi (PGS, VobSub).';

  @override
  String get preferExternalSubtitles => 'Uprednostniť externé titulky';

  @override
  String get preferExternalSubtitlesSubtitle =>
      'Uprednostňovať externé súbory titulkov pred vloženými stopami.';

  @override
  String get rewindSubtitles => 'Titulky pri krátkom pretočení späť';

  @override
  String get rewindSubtitlesDescription =>
      'Ak sú titulky vypnuté, pri pretočení späť o najviac 30 sekúnd sa zobrazia, kým prehrávanie nedobehne pôvodnú pozíciu.';

  @override
  String get quickSubtitleToggle => 'Rýchle prepínanie titulkov';

  @override
  String get quickSubtitleToggleDescriptionTv =>
      'Stlačením šípky nahor pri skrytých ovládacích prvkoch alebo krátkym stlačením tlačidla CC na ovládači zapnete alebo vypnete titulky. Dlhým stlačením CC vyberiete stopu.';

  @override
  String get quickSubtitleToggleDescriptionMobile =>
      'Ťuknutím na tlačidlo titulkov ich zapnete alebo vypnete. Dlhým stlačením vyberiete stopu.';

  @override
  String get quickSubtitleToggleDescriptionDesktop =>
      'Stlačením klávesu C alebo kliknutím na tlačidlo titulkov ich zapnete alebo vypnete. Dlhým podržaním tlačidla vyberiete stopu.';

  @override
  String get quickSubtitleToggleToast => 'Oznámenie o prepnutí titulkov';

  @override
  String get quickSubtitleToggleToastDescription =>
      'Zobraziť krátke oznámenie pri rýchlom prepínaní titulkov.';

  @override
  String get playerSubtitlesOff => 'Titulky: Vypnuté';

  @override
  String playerSubtitlesOn(String track) {
    return 'Titulky: $track';
  }

  @override
  String get playerNoSubtitlesAvailable => 'Žiadne dostupné titulky';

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
  String get personWebsite => 'Oficiálna webstránka';

  @override
  String get watchWithGroup => 'Pozerať so skupinou';

  @override
  String get watchPartyGroupSubtitles => 'Titulky pre všetkých';

  @override
  String get watchPartyOwnSubtitles => 'Podľa výberu každého';

  @override
  String get watchPartyLobby => 'V lobby';

  @override
  String get watchPartyUpNextLabel => 'Nasleduje';

  @override
  String get watchPartyRoomSettings => 'Nastavenia miestnosti';

  @override
  String get watchPartyCodeOrLink => 'Kód miestnosti alebo odkaz na pozvánku';

  @override
  String get watchPartyCopyInvite => 'Kopírovať odkaz na pozvánku';

  @override
  String get watchPartyInviteCopied => 'Odkaz na pozvánku skopírovaný';

  @override
  String get watchPartyLetEveryoneVote => 'Povoliť všetkým hlasovať o filmoch';

  @override
  String get watchPartyVoteHelp =>
      'Pridajte filmy, o ktorých budú môcť všetci hlasovať, a potom spustite ten, ktorý chcete. Epizódy seriálov vyberáte naďalej vy.';

  @override
  String get watchPartyGuestVoteHelp =>
      'Hlasujte za to, čo chcete pozerať. Hostiteľ jeden z titulov spustí.';

  @override
  String get watchPartySearchMovies => 'Hľadať filmy';

  @override
  String get watchPartyNoSuggestions =>
      'Zatiaľ nie sú žiadne filmy na hlasovanie.';

  @override
  String get watchPartySuggested =>
      'Pridané do hlasovania spoločného sledovania';

  @override
  String watchPartyVoteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hlasov',
      few: '$count hlasy',
      one: '$count hlas',
    );
    return '$_temp0';
  }

  @override
  String get watchParty => 'Spoločné sledovanie';

  @override
  String get watchPartyUnavailable =>
      'Tento server neponúka spoločné sledovanie.';

  @override
  String get watchPartyRoomCode => 'Kód miestnosti';

  @override
  String get watchPartyStart => 'Spustiť spoločné sledovanie';

  @override
  String get watchPartyPickTitle =>
      'Otvorte titul a vyberte Sledovať v skupine, čím zvolíte, čo budú všetci pozerať.';

  @override
  String get watchPartyWaitingForHost => 'Čaká sa, kým hostiteľ niečo vyberie.';

  @override
  String get watchPartyShareCode =>
      'Ostatní sa pripoja pomocou tohto kódu na svojej obrazovke Spoločné sledovanie.';

  @override
  String get watchPartyReconnecting => 'Opätovné pripájanie...';

  @override
  String get watchPartyOffline => 'offline';

  @override
  String get watchPartyStartForEveryone => 'Spustiť pre všetkých';

  @override
  String watchPartyResumeAt(String time) {
    return 'Pokračovať od $time';
  }

  @override
  String get watchPartyStartFromBeginning => 'Spustiť od začiatku';

  @override
  String watchPartyResumeWhere(String name) {
    return 'Pozícia používateľa $name, teda najskorší bod, kam sa ktokoľvek z prítomných dostal.';
  }

  @override
  String get watchPartyResumeEarliest =>
      'Najskorší bod, kam sa ktokoľvek z prítomných dostal.';

  @override
  String get watchPartyResumeYours =>
      'Miesto, kde ste prestali. Všetci začnú odtiaľ.';

  @override
  String watchPartyResumeNotStarted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count osôb to ešte nezačalo pozerať.',
      few: '$count osoby to ešte nezačali pozerať.',
      one: '1 osoba to ešte nezačala pozerať.',
    );
    return '$_temp0';
  }

  @override
  String get watchPartyBackToLobby => 'Späť do lobby';

  @override
  String get watchPartyGuestsCanPause => 'Hostia môžu prehrávať a pozastavovať';

  @override
  String get watchPartyEnd => 'Ukončiť pre všetkých';

  @override
  String get watchPartyEnded => 'Spoločné sledovanie sa skončilo.';

  @override
  String get watchPartyStaged => 'Vybrané pre spoločné sledovanie';

  @override
  String watchPartyUpNext(String title) {
    return 'Nasleduje: $title';
  }

  @override
  String get watchParties => 'Spoločné sledovanie';

  @override
  String get watchPartyStartWith => 'Spúšťať spoločné sledovanie cez';

  @override
  String get watchPartyServiceMoonbaseHint =>
      'Chat, reakcie a hlasovanie. Beží na Moonbase.';

  @override
  String get watchPartyServiceSyncPlayHint =>
      'Vlastná funkcia Jellyfin. Pripojiť sa môžu aj priatelia v iných aplikáciách Jellyfin.';

  @override
  String get watchPartyServiceNote =>
      'Môžete sa pripojiť do miestností oboch typov. Toto určuje len to, čo spúšťate vy.';

  @override
  String get watchPartyDuringParty => 'Počas spoločného sledovania';

  @override
  String get watchPartyChatOverlay => 'Zobrazovať chat nad videom';

  @override
  String get watchPartyChatOverlaySubtitle =>
      'Nové správy sa zobrazia na niekoľko sekúnd';

  @override
  String get watchPartyAlerts => 'Upozornenia na spoločné sledovanie';

  @override
  String get watchPartyAlertsSubtitle =>
      'Upozorniť ma, keď ho niekto na tomto serveri spustí';

  @override
  String get watchPartyJoinWithCode => 'Pripojiť sa kódom';

  @override
  String get watchPartyOnThisServer => 'Na tomto serveri';

  @override
  String watchPartyCountOnServer(int count) {
    return '$count na tomto serveri';
  }

  @override
  String get watchPartyRoomsHint =>
      'Na pripojenie potrebujete prístup k danému titulu. Miestnosť sa zatvorí, keď z nej odíde posledný človek.';

  @override
  String get watchPartyRoomsEmpty =>
      'Tu sa zobrazia spoločné sledovania, ktoré môžete pozerať. Máte od niekoho kód? Vyberte Pripojiť sa kódom.';

  @override
  String get watchPartyPasteHint =>
      'Sem môžete vložiť aj odkaz na pozvánku. Na telefóne tento odkaz otvorí Moonfin priamo v spoločnom sledovaní.';

  @override
  String watchPartyWatchingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sleduje',
      few: '$count sledujú',
      one: '$count sleduje',
    );
    return '$_temp0';
  }

  @override
  String watchPartyHostsParty(String name) {
    return 'Spoločné sledovanie: $name';
  }

  @override
  String get watchPartyEveryoneControlsShort => 'Ovládajú všetci';

  @override
  String get watchPartyVotingNow => 'Hlasuje sa o tom, čo pozerať';

  @override
  String get watchPartyNeedsMoonbase =>
      'Spoločné sledovanie vyžaduje na tomto serveri Moonbase';

  @override
  String get watchPartyNeedsMoonbaseHint =>
      'Požiadajte správcu servera o inštaláciu doplnku Moonbase. V Jellyfin funguje SyncPlay aj bez neho.';

  @override
  String get watchPartyWrongPin => 'Tento PIN nefungoval. Skúste to znova.';

  @override
  String get watchPartyTooManyTries => 'Príliš veľa pokusov. Chvíľu počkajte.';

  @override
  String get watchPartyFull => 'Toto spoločné sledovanie je plné.';

  @override
  String get watchPartyNoSuchCode => 'Žiadna miestnosť nemá takýto kód.';

  @override
  String get watchPartyNoAccess => 'Nemáte prístup k tomu, čo práve pozerajú.';

  @override
  String get watchPartyRemoved =>
      'Hostiteľ vás odstránil zo spoločného sledovania.';

  @override
  String get watchPartyYours => 'Vaše spoločné sledovanie';

  @override
  String get watchPartyInviteHint =>
      'Vložte ho do ľubovoľného chatu. Otvorí stránku na tomto serveri s tlačidlom Otvoriť v Moonfin.';

  @override
  String get watchPartySendInvite => 'Pošlite pozvánku';

  @override
  String get watchPartyScanInvite =>
      'Naskenujte telefónom, získajte odkaz na pozvánku a pošlite ho odtiaľ. Alebo jednoducho zdieľajte kód.';

  @override
  String get watchPartyStartsTogether =>
      'Prehrávanie počká na prehrávače všetkých účastníkov, najviac 10 sekúnd, a potom odpočíta 3, 2, 1.';

  @override
  String get watchPartyStatusInSync => 'Synchronizovaný';

  @override
  String get watchPartyStatusCatchingUp => 'Dobieha';

  @override
  String get watchPartyStatusBuffering => 'Načítava sa';

  @override
  String get watchPartyStatusNotWatching => 'Nesleduje';

  @override
  String get watchPartyStatusReady => 'Pripravený';

  @override
  String get watchPartyStatusJoining => 'Pripája sa';

  @override
  String get watchPartyHost => 'Hostiteľ';

  @override
  String watchPartyWaitingFor(String name) {
    return 'Čaká sa na prehrávač používateľa $name';
  }

  @override
  String watchPartyWaitingForCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Čaká sa na $count prehrávačov',
      few: 'Čaká sa na $count prehrávače',
      one: 'Čaká sa na $count prehrávač',
    );
    return '$_temp0';
  }

  @override
  String watchPartyStartingAnyway(int seconds) {
    return 'Spustí sa aj tak o $seconds s';
  }

  @override
  String get watchPartyStartingTogether => 'Začíname spolu';

  @override
  String watchPartyToastPaused(String name) {
    return '$name pozastavil prehrávanie';
  }

  @override
  String watchPartyToastResumed(String name) {
    return '$name obnovil prehrávanie';
  }

  @override
  String watchPartyToastSkipped(String name, String time) {
    return '$name preskočil na $time';
  }

  @override
  String watchPartyToastJoined(String name) {
    return '$name sa pripojil';
  }

  @override
  String watchPartyToastLeft(String name) {
    return '$name odišiel';
  }

  @override
  String watchPartyToastSwitched(String name, String title) {
    return '$name prepol na $title';
  }

  @override
  String get watchPartyToastYouAreHost => 'Teraz ste hostiteľom';

  @override
  String watchPartyToastNewHost(String name) {
    return '$name je teraz hostiteľom';
  }

  @override
  String get watchPartyToastEveryoneControls =>
      'Prehrávanie teraz môže ovládať každý';

  @override
  String get watchPartyToastHostControls =>
      'Prehrávanie teraz ovláda iba hostiteľ';

  @override
  String get watchPartyOnlyHostControls =>
      'Prehrávanie môže ovládať iba hostiteľ.';

  @override
  String get watchPartyToastReconnecting =>
      'Opätovné pripájanie k spoločnému sledovaniu...';

  @override
  String get watchPartyToastReconnected => 'Späť v spoločnom sledovaní';

  @override
  String watchPartyToastEnded(String name) {
    return '$name ukončil spoločné sledovanie';
  }

  @override
  String get watchPartyChat => 'Chat';

  @override
  String get watchPartySendToParty => 'Poslať skupine';

  @override
  String get watchPartyBackToClose => 'Späť na zatvorenie';

  @override
  String get watchPartyType => 'Typ';

  @override
  String get watchPartyReplyHaha => 'Haha';

  @override
  String get watchPartyReplyNoWay => 'To snáď nie';

  @override
  String get watchPartyReplyPausePlease => 'Pauza, prosím';

  @override
  String get watchPartyReplyBrb => 'Hneď som späť';

  @override
  String get watchPartyReplyAgain => 'Ešte raz!';

  @override
  String get watchPartyReactionLove => 'Láska';

  @override
  String get watchPartyReactionHaha => 'Haha';

  @override
  String get watchPartyReactionWow => 'Wow';

  @override
  String get watchPartyReactionSad => 'Smutné';

  @override
  String get watchPartyReactionFire => 'Oheň';

  @override
  String get watchPartyReactionPopcorn => 'Popcorn';

  @override
  String get watchPartyMakeHost => 'Urobiť hostiteľom';

  @override
  String get watchPartyEveryoneControls => 'Prehrávanie môže ovládať každý';

  @override
  String get watchPartyEveryoneControlsHint =>
      'Ktokoľvek môže spustiť, pozastaviť a preskočiť prehrávanie';

  @override
  String get watchPartyRoomPin => 'PIN miestnosti';

  @override
  String get watchPartyRoomPinHint => 'Vyžadovať PIN pred pripojením';

  @override
  String get watchPartyPinDigits => '4 až 8 číslic';

  @override
  String get watchPartyLeave => 'Odísť';

  @override
  String watchPartyLeaveHandsOver(String name) {
    return 'Odísť · hostiteľom bude $name';
  }

  @override
  String watchPartyStartedBy(String name) {
    return '$name spustil spoločné sledovanie';
  }

  @override
  String watchPartyInLobbyCount(String title, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$title · $count v lobby',
      few: '$title · $count v lobby',
      one: '$title · $count v lobby',
    );
    return '$_temp0';
  }

  @override
  String get watchPartyFirstOnHome =>
      'Nájdete ho prvé v Spoločnom sledovaní na domovskej obrazovke';

  @override
  String watchPartyAddServerQuestion(String address) {
    return 'Táto pozvánka je pre server $address, ktorý ešte nemáte pridaný. Pridajte ho a prihláste sa, aby ste sa mohli pripojiť.';
  }

  @override
  String get disk => 'Disk';

  @override
  String get openInBrowser => 'Otvoriť v prehliadači';

  @override
  String get achievementBadges => 'Odznaky úspechov';

  @override
  String get achievementBadgesSubtitle =>
      'Odznaky, hodnosti a úlohy získané za to, čo sledujete';

  @override
  String get achievementsBadges => 'Odznaky';

  @override
  String achievementsBadgeCount(int unlocked, int total) {
    return '$unlocked z $total odznakov';
  }

  @override
  String get achievementsUnlockToasts => 'Oznámenia o odomknutí';

  @override
  String get achievementsUnlockToastsSubtitle =>
      'Zobraziť oznámenie pri odomknutí odznaku';

  @override
  String get achievementsUnlockedNotification => 'Úspech odomknutý';

  @override
  String achievementsUnlockedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count odomknutých úspechov',
      few: '$count odomknuté úspechy',
      one: '$count odomknutý úspech',
    );
    return '$_temp0';
  }

  @override
  String achievementsUnlockedMore(int count) {
    return '+$count ďalších';
  }

  @override
  String get achievementsQuests => 'Úlohy';

  @override
  String achievementsQuestCount(int count) {
    return 'Dokončené: $count';
  }

  @override
  String get achievementsLeaderboard => 'Rebríček';

  @override
  String get achievementsLeaderboardSubtitle =>
      'Ako si stojíte v porovnaní s ostatnými používateľmi na tomto serveri';

  @override
  String get achievementsRecap => 'Súhrn';

  @override
  String get achievementsRecapSubtitle => 'Čo ste nedávno sledovali';

  @override
  String get achievementsLibraryCompletion => 'Dokončenie knižnice';

  @override
  String achievementsLibraryCount(int count) {
    return 'Knižnice: $count';
  }

  @override
  String achievementsScore(int score) {
    return '$score bodov';
  }

  @override
  String get achievementsScoreLabel => 'Skóre';

  @override
  String get achievementsTopRank => 'Dosiahnutá najvyššia hodnosť';

  @override
  String achievementsPointsToNextRank(int points, String tier) {
    return 'Do hodnosti $tier zostáva $points bodov';
  }

  @override
  String achievementsCurrentStreak(int days) {
    return 'Séria: $days dní';
  }

  @override
  String achievementsBestStreak(int days) {
    return 'Najlepšia: $days dní';
  }

  @override
  String get achievementsShowcase => 'Vitrína';

  @override
  String get achievementsUnlocked => 'Odomknuté';

  @override
  String get achievementsLocked => 'Zamknuté';

  @override
  String get achievementsNothingHere => 'Zatiaľ tu nič nie je.';

  @override
  String get achievementsHiddenBadge => 'Skrytý úspech';

  @override
  String achievementsUnlockedOn(String date) {
    return 'Odomknuté $date';
  }

  @override
  String achievementsPoints(int points) {
    return '$points bodov';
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
  String get achievementsRerollDaily => 'Obmeniť denné úlohy';

  @override
  String get achievementsRerollWeekly => 'Obmeniť týždenné úlohy';

  @override
  String get achievementsRerollOffer => 'Vymeniť túto sadu za inú';

  @override
  String get achievementsRerollSpentDaily =>
      'Dnes už použité, obnoví sa o polnoci UTC';

  @override
  String get achievementsRerollSpentWeekly =>
      'Tento týždeň už použité, obnoví sa v pondelok UTC';

  @override
  String get achievementsRerollConfirm => 'Obmeniť tieto úlohy?';

  @override
  String get achievementsRerollConfirmBody =>
      'Máte k dispozícii jednu dennú a jednu týždennú obmenu a touto akciou ju miniete.';

  @override
  String get achievementsRerollFailed => 'Tieto úlohy sa nepodarilo obmeniť.';

  @override
  String get achievementsSuggested => 'Odporúčané položky na sledovanie';

  @override
  String get achievementsNoSuggestions =>
      'Pre tento odznak nie sú žiadne odporúčania.';

  @override
  String get achievementsProgressLabel => 'Postup';

  @override
  String get achievementsLoadout => 'Výbava';

  @override
  String get achievementsLoadoutSubtitle =>
      'Skóre na minutie a bonusy, ktoré vlastníte';

  @override
  String get achievementsAppearance => 'Vzhľad';

  @override
  String get achievementsAppearanceSubtitle =>
      'Avatar a titul na vašom profile';

  @override
  String get achievementsAvatars => 'Avatary';

  @override
  String get achievementsTitles => 'Tituly';

  @override
  String get achievementsEquipped => 'Používané';

  @override
  String get achievementsOwned => 'Vlastnené';

  @override
  String achievementsEarnedAt(int score) {
    return 'Získané pri celkovom skóre $score';
  }

  @override
  String get achievementsAppearanceEmpty =>
      'Tento server nemá žiadne avatary ani tituly na použitie.';

  @override
  String get achievementsAppearanceFailed =>
      'Nepodarilo sa zmeniť vzhľad profilu.';

  @override
  String get achievementsPowerUps => 'Vylepšenia';

  @override
  String get achievementsStats => 'Štatistiky';

  @override
  String get achievementsStatsSubtitle => 'Vaše rekordy a výsledky servera';

  @override
  String get achievementsStatsWatched => 'Pozreté';

  @override
  String get achievementsStatsBests => 'Rekordy';

  @override
  String get achievementsStatsHabits => 'Návyky';

  @override
  String get achievementsStatsVariety => 'Rozmanitosť';

  @override
  String get achievementsStatsServer => 'Tento server';

  @override
  String get achievementsStatsClock => 'Kedy sledujete';

  @override
  String get achievementsStatItems => 'Pozreté položky';

  @override
  String get achievementsStatMovies => 'Pozreté filmy';

  @override
  String get achievementsStatSeries => 'Dokončené seriály';

  @override
  String get achievementsStatHours => 'Hodiny sledovania';

  @override
  String get achievementsStatDays => 'Dni sledovania';

  @override
  String get achievementsStatRewatches => 'Opakované pozretia';

  @override
  String get achievementsStatBestWatchStreak => 'Najlepšia séria sledovania';

  @override
  String get achievementsStatBestLoginStreak => 'Najlepšia séria prihlásení';

  @override
  String get achievementsStatMostEpisodes => 'Najviac epizód za deň';

  @override
  String get achievementsStatMostMovies => 'Najviac filmov za deň';

  @override
  String get achievementsStatLongestItem => 'Najdlhšia položka';

  @override
  String get achievementsStatBestCombo => 'Najlepšie kombo';

  @override
  String get achievementsStatLateNight => 'Neskoré nočné sledovania';

  @override
  String get achievementsStatEarlyMorning => 'Skoré ranné sledovania';

  @override
  String get achievementsStatWeekend => 'Víkendové sledovania';

  @override
  String get achievementsStatDaysSignedIn => 'Dni prihlásenia';

  @override
  String get achievementsStatLibraries => 'Navštívené knižnice';

  @override
  String get achievementsStatGenres => 'Pozreté žánre';

  @override
  String get achievementsStatDecades => 'Pozreté dekády';

  @override
  String get achievementsStatCountries => 'Pozreté krajiny';

  @override
  String get achievementsStatLanguages => 'Pozreté jazyky';

  @override
  String get achievementsStatUsers => 'Používatelia';

  @override
  String get achievementsStatBadgesUnlocked => 'Odomknuté odznaky';

  @override
  String get achievementsStatScoreEarned => 'Získané skóre';

  @override
  String get achievementsStatCommonBadge => 'Najčastejší odznak';

  @override
  String get achievementsActivity => 'Aktivita';

  @override
  String get achievementsActivitySubtitle => 'Čo sa na serveri nedávno odomklo';

  @override
  String achievementsActivityUnlocked(String user, String badge) {
    return '$user odomkol odznak $badge';
  }

  @override
  String get achievementsShop => 'Obchod';

  @override
  String get achievementsShopSubtitle => 'Využite skóre na ďalšie vylepšenia';

  @override
  String achievementsShopPack(String name, int count) {
    return '$name ×$count';
  }

  @override
  String get achievementsShopEmpty => 'Momentálne nie je nič v ponuke.';

  @override
  String get achievementsBuyConfirm => 'Kúpiť túto položku?';

  @override
  String get achievementsBuyConfirmBody =>
      'Odpočíta sa priamo z vášho zostatku skóre.';

  @override
  String get achievementsBuyFailed => 'Nákup sa nepodaril.';

  @override
  String get achievementsScoreBank => 'Zostatok skóre';

  @override
  String get achievementsBoost => 'Posilnenie XP';

  @override
  String get achievementsBoostBody =>
      'Zdvojnásobí skóre na jednu hodinu. Opätovným použitím sa hodina spustí odznova.';

  @override
  String get achievementsDoubleCredit => 'Dvojitý zápočet';

  @override
  String get achievementsDoubleCreditBody =>
      'Ďalšia dokončená položka sa do odznakov započíta dvakrát.';

  @override
  String get achievementsStreakFreeze => 'Zmrazenie série';

  @override
  String get achievementsStreakFreezeBody =>
      'Pokryje jeden vynechaný deň. V zásobe môžete mať len jedno.';

  @override
  String achievementsPowerUpHeld(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count v zásobe',
      few: '$count v zásobe',
      one: '1 v zásobe',
      zero: 'Žiadne v zásobe',
    );
    return '$_temp0';
  }

  @override
  String get achievementsPowerUpActive => 'Práve aktívne';

  @override
  String get achievementsUsePowerUp => 'Použiť toto vylepšenie?';

  @override
  String get achievementsUsePowerUpBody =>
      'Po potvrdení sa okamžite spotrebuje.';

  @override
  String get achievementsPowerUpFailed =>
      'Nepodarilo sa použiť toto vylepšenie.';

  @override
  String get achievementsHours => 'Hodiny';

  @override
  String get achievementsStreak => 'Séria';

  @override
  String get achievementsPeriodWeek => 'Týždeň';

  @override
  String get achievementsPeriodMonth => 'Mesiac';

  @override
  String get achievementsPeriodYear => 'Rok';

  @override
  String achievementsDaysWatched(int count) {
    return 'Dni sledovania: $count';
  }

  @override
  String achievementsBadgesEarned(int count) {
    return 'Získané odznaky: $count';
  }

  @override
  String get achievementsTopDirectors => 'Najčastejší režiséri';

  @override
  String get achievementsTopActors => 'Najčastejší herci';

  @override
  String get achievementsLoadFailed => 'Nepodarilo sa načítať vaše úspechy.';

  @override
  String get friends => 'Priatelia';

  @override
  String get friendsSubtitle =>
      'Pozrite si, kto je online, a píšte si s ľuďmi na tomto serveri';

  @override
  String get friendsShowButton => 'Zobraziť tlačidlo Priatelia';

  @override
  String get friendsShowButtonSubtitle =>
      'Priatelia a chat z pluginu Achievement Badges';

  @override
  String get friendsMessages => 'Správy';

  @override
  String friendsUnreadCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count neprečítaných správ',
      few: '$count neprečítané správy',
      one: '1 neprečítaná správa',
      zero: 'Žiadne neprečítané správy',
    );
    return '$_temp0';
  }

  @override
  String get friendsRequests => 'Žiadosti o priateľstvo';

  @override
  String friendsRequestCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count čaká na vás',
      few: '$count čakajú na vás',
      one: '1 čaká na vás',
      zero: 'Žiadne nečakajú',
    );
    return '$_temp0';
  }

  @override
  String get friendsAdd => 'Pridať priateľov';

  @override
  String get friendsAddSubtitle => 'Nájdite ľudí na tomto serveri';

  @override
  String get friendsPrivacy => 'Súkromie';

  @override
  String get friendsPrivacySubtitle => 'Čo môžu vaši priatelia vidieť';

  @override
  String get friendsOnline => 'Online';

  @override
  String get friendsOffline => 'Offline';

  @override
  String get friendsNone =>
      'Zatiaľ nemáte žiadnych priateľov. Pridajte si ľudí z tohto servera, aby sa tu zobrazili.';

  @override
  String friendsWatching(String title) {
    return 'Sleduje $title';
  }

  @override
  String friendsLastWatched(String title) {
    return 'Naposledy sledované: $title';
  }

  @override
  String friendsLastSeen(String time) {
    return 'Naposledy online $time';
  }

  @override
  String get friendsLoadFailed =>
      'Nepodarilo sa načítať. Skontrolujte pripojenie a skúste to znova.';

  @override
  String get friendsActionFailed =>
      'Akcia sa nepodarila. Skúste to znova o chvíľu.';

  @override
  String get friendsIncoming => 'Čakajú na vás';

  @override
  String get friendsOutgoing => 'Vami odoslané';

  @override
  String get friendsNoRequests => 'Žiadne žiadosti o priateľstvo.';

  @override
  String get friendsAccept => 'Prijať';

  @override
  String get friendsDecline => 'Odmietnuť';

  @override
  String get friendsCancelRequest => 'Zrušiť žiadosť';

  @override
  String friendsRequestFrom(String name) {
    return '$name si vás chce pridať medzi priateľov';
  }

  @override
  String friendsCancelRequestBody(String name) {
    return 'Zrušiť žiadosť odoslanú používateľovi $name?';
  }

  @override
  String get friendsSearchHint => 'Hľadať ľudí';

  @override
  String get friendsNoMatches => 'Nenašiel sa nikto s týmto menom.';

  @override
  String friendsRequestSent(String name) {
    return 'Žiadosť odoslaná používateľovi $name';
  }

  @override
  String get friendsSendRequest => 'Pridať medzi priateľov';

  @override
  String get friendsSendMessage => 'Poslať správu';

  @override
  String friendsOpenItem(String title) {
    return 'Otvoriť $title';
  }

  @override
  String get friendsRemove => 'Odstrániť priateľa';

  @override
  String friendsRemoveBody(String name) {
    return 'Odstrániť používateľa $name z priateľov? Neskôr si ho môžete pridať znova.';
  }

  @override
  String get friendsBlock => 'Zablokovať';

  @override
  String get friendsUnblock => 'Odblokovať';

  @override
  String friendsBlockBody(String name) {
    return 'Zablokovať používateľa $name? Nebudete si môcť navzájom posielať priame správy. Spoločné skupinové konverzácie zostanú otvorené.';
  }

  @override
  String friendsUnblockBody(String name) {
    return 'Odblokovať používateľa $name?';
  }

  @override
  String get friendsBlocked => 'Zablokovaní používatelia';

  @override
  String friendsProfileHidden(String name) {
    return 'Používateľ $name má súkromný profil.';
  }

  @override
  String get friendsAppearOffline => 'Zobrazovať sa ako offline';

  @override
  String get friendsAppearOfflineSubtitle =>
      'Priatelia vás vždy uvidia ako offline';

  @override
  String get friendsHideNowPlaying => 'Skryť, čo práve pozerám';

  @override
  String get friendsHideNowPlayingSubtitle =>
      'Priatelia vás uvidia online, ale neuvidia, čo sa prehráva';

  @override
  String get friendsHideLastWatched => 'Skryť naposledy sledované';

  @override
  String get friendsHideLastWatchedSubtitle =>
      'Priatelia neuvidia, čo ste sledovali naposledy, keď ste offline';

  @override
  String get friendsMessageNotifications => 'Upozornenia na správy';

  @override
  String get friendsMessageNotificationsSubtitle =>
      'Zobraziť banner, keď vám priateľ pošle správu';

  @override
  String get friendsMuteDuringPlayback => 'Stíšiť počas prehrávania';

  @override
  String get friendsMuteDuringPlaybackSubtitle =>
      'Počas prehrávania videa alebo hrania hry nezobrazovať bannery správ';

  @override
  String get friendsSaveFailed => 'Nepodarilo sa uložiť vaše nastavenia.';

  @override
  String get chatNew => 'Nová správa';

  @override
  String get chatNewSubtitle => 'Začať konverzáciu s priateľom';

  @override
  String get chatNewGroup => 'Nová skupina';

  @override
  String get chatNewGroupSubtitle => 'Písať si s viacerými priateľmi naraz';

  @override
  String get chatNone => 'Zatiaľ žiadne správy.';

  @override
  String get chatYou => 'Vy';

  @override
  String chatYouSaid(String text) {
    return 'Vy: $text';
  }

  @override
  String get chatPhoto => 'Fotka';

  @override
  String get chatEmoji => 'Emoji';

  @override
  String get chatEmojiSearch => 'Hľadať emoji';

  @override
  String get chatNoRecentEmoji => 'Žiadne nedávne emoji';

  @override
  String get chatViewPhoto => 'Zobraziť fotku';

  @override
  String get chatHint => 'Napíšte správu';

  @override
  String get chatAttach => 'Poslať fotku';

  @override
  String get chatEdited => 'upravené';

  @override
  String get chatSeen => 'Zobrazené';

  @override
  String get chatSent => 'Odoslané';

  @override
  String get chatEditing => 'Úprava správy';

  @override
  String get chatMessageOptions => 'Možnosti správy';

  @override
  String get chatDeleteBody => 'Odstrániť túto správu pre všetkých?';

  @override
  String get chatClear => 'Vymazať konverzáciu';

  @override
  String get chatClearBody =>
      'Odstrániť všetky správy v tejto konverzácii pre všetkých účastníkov?';

  @override
  String get chatGroupInfo => 'Informácie o skupine';

  @override
  String get chatGroupName => 'Názov skupiny';

  @override
  String chatMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count členov',
      few: '$count členovia',
      one: '1 člen',
    );
    return '$_temp0';
  }

  @override
  String get chatOwner => 'Vlastník';

  @override
  String get chatAdmin => 'Správca';

  @override
  String get chatMakeAdmin => 'Nastaviť ako správcu';

  @override
  String get chatRemoveAdmin => 'Odobrať práva správcu';

  @override
  String get chatRemoveMember => 'Odstrániť zo skupiny';

  @override
  String get chatAddMember => 'Pridať ľudí';

  @override
  String get chatNobodyToAdd => 'Už nie je koho pridať.';

  @override
  String get chatLeave => 'Opustiť skupinu';

  @override
  String get chatLeaveBody =>
      'Opustiť túto skupinu? Ak sa budete chcieť vrátiť, niekto vás bude musieť pridať znova.';

  @override
  String get chatCreate => 'Vytvoriť skupinu';

  @override
  String get chatPickMembers => 'Vyberte aspoň dvoch priateľov';

  @override
  String chatNewMessageFrom(String name) {
    return 'Nová správa od používateľa $name';
  }

  @override
  String get chatImageTooLarge => 'Tento obrázok má viac ako 8 MB.';

  @override
  String get chatImageUnsupported =>
      'Posielať možno iba obrázky vo formáte PNG, JPEG, GIF a WebP.';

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
  String get analyticsLibraryShare => 'Podiel položiek podľa knižnice';

  @override
  String get analyticsTopRating => 'Najčastejšie hodnotenie';

  @override
  String get analyticsTypicalRuntime => 'Typická dĺžka';

  @override
  String analyticsShareOfItems(String percent) {
    return '$percent % položiek';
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
  String get audiobookFullTimeline => 'Celá časová os';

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
    return 'Vaša knižnica „$libraryName“ je nastavená na ukladanie grafiky priamo do priečinkov s médiami (možnosť „Ukladať grafiku do priečinkov s médiami“ je zapnutá). Jellyfin však otestoval prístup na zápis a nemá oprávnenie zapisovať súbory do tohto priečinka:\n\n$failedPath';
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
    return 'Dátum pridania: $date';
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
      'Dátový tok súboru prekračuje limit pre streamovanie.';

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
    return 'Zvukový kodek ($codec) nie je podporovaný priamo.';
  }

  @override
  String transcodeAudioCodecHintPassthrough(String codec) {
    return 'Tip: Ak váš AV prijímač alebo soundbar podporuje kodek $codec, zapnite v nastaveniach zvuku priamy prenos zvuku (Audio Passthrough).';
  }

  @override
  String transcodeAudioChannelsExceeded(int channels) {
    return 'Počet zvukových kanálov ($channels kan.) prekračuje limit prehrávača.';
  }

  @override
  String get transcodeAudioChannelsHint =>
      'Tip: Upravte nastavenie „Max. počet zvukových kanálov“ alebo viackanálové zmiešavanie v nastaveniach zvuku.';

  @override
  String get transcodeSubtitleBurnInAssDisabled =>
      'Titulky ASS/SSA vyžadujú transkódovanie, pretože priame prehrávanie je vypnuté.';

  @override
  String get transcodeSubtitleBurnInAssHint =>
      'Tip: Zapnite možnosť „Priame prehrávanie ASS/SSA“ v nastaveniach prehrávania, ak chcete prehrávať priamo bez transkódovania.';

  @override
  String get transcodeSubtitleBurnInPgsDisabled =>
      'Titulky PGS vyžadujú transkódovanie, pretože priame prehrávanie je vypnuté.';

  @override
  String get transcodeSubtitleBurnInPgsHint =>
      'Tip: Zapnite možnosť „Priame prehrávanie PGS“ v nastaveniach prehrávania, ak chcete prehrávať priamo bez transkódovania.';

  @override
  String transcodeSubtitleNotSupportedWithCodec(String codec) {
    return 'Formát titulkov ($codec) nie je podporovaný priamo a musí sa vypáliť do obrazu.';
  }

  @override
  String transcodeBitrateExceededWithValues(
    String fileBitrate,
    String maxBitrate,
  ) {
    return 'Dátový tok súboru ($fileBitrate) prekračuje nastavený limit pre streamovanie ($maxBitrate).';
  }

  @override
  String transcodeServerBitrateExceededWithValues(
    String fileBitrate,
    String maxBitrate,
  ) {
    return 'Dátový tok súboru ($fileBitrate) prekračuje limit pre streamovanie nastavený na serveri ($maxBitrate).';
  }

  @override
  String get transcodeBitrateHint =>
      'Tip: Zvýšte „Max. dátový tok streamovania“ v nastaveniach prehrávania, aby bolo možné priame streamovanie.';

  @override
  String get transcodeResolutionHint =>
      'Tip: Zvýšte „Maximálne rozlíšenie“ v nastaveniach prehrávania, aby bolo možné priame streamovanie.';

  @override
  String get transcodeVideoRangeNotSupported =>
      'Tento displej nepodporuje dynamický rozsah videa (napr. Dolby Vision / HDR).';

  @override
  String get transcodeDolbyVisionProfile7ElDisabled =>
      'Priame prehrávanie rozširujúcej vrstvy Dolby Vision Profile 7 je zakázané.';

  @override
  String get transcodeDolbyVisionProfile7ElHint =>
      'Tip: Ak to váš displej podporuje, zapnite v nastaveniach prehrávania možnosť „Priame prehrávanie Dolby Vision Profile 7“.';

  @override
  String get transcodeDolbyVisionFallbackPreferenceTranscode =>
      'Podľa používateľských nastavení sa pre záložný režim Dolby Vision uprednostňuje transkódovanie.';

  @override
  String get transcodeDolbyVisionFallbackHint =>
      'Tip: V nastaveniach prehrávania nastavte „Záložný režim Dolby Vision“ na „Prehrať ako HDR10“, aby ste sa vyhli transkódovaniu.';

  @override
  String get transcodeDisplayReportsNoHdr =>
      'Pripojený displej nehlási podporu pre HDR ani Dolby Vision.';

  @override
  String get transcodeDisplayLacksHdr10ForFallback =>
      'Pripojený displej nemá podporu HDR10 potrebnú pre záložný režim Dolby Vision.';

  @override
  String get transcodeAudioSampleRateNotSupported =>
      'Vzorkovacia frekvencia zvuku nie je podporovaná.';

  @override
  String get transcodeAudioBitDepthNotSupported =>
      'Bitová hĺbka zvuku nie je podporovaná.';

  @override
  String get transcodeRefFramesNotSupported =>
      'Počet referenčných snímok videa prekračuje limity prehrávača.';

  @override
  String get transcodeAnamorphicVideoNotSupported =>
      'Anamorfné video nie je podporované.';

  @override
  String get transcodeInterlacedVideoNotSupported =>
      'Prekladané video nie je podporované.';

  @override
  String get transcodeSecondaryAudioNotSupported =>
      'Sekundárna zvuková stopa vyžaduje transkódovanie.';

  @override
  String get transcodeDirectPlayError =>
      'Priame prehrávanie nie je pre tento formát médií podporované.';

  @override
  String get sortServerOrder => 'Poradie zo servera';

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
    return 'Zoradenie: $option';
  }

  @override
  String get playlistSortOptions => 'Možnosti zoradenia playlistu';

  @override
  String playlistSortPill(String sort) {
    return 'Zoradenie: $sort';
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
  String get addToWatchlist => 'Pridať do zoznamu na pozretie';

  @override
  String get removeFromWatchlist => 'Odstrániť zo zoznamu na pozretie';

  @override
  String get watchlistUpdateFailed =>
      'Nepodarilo sa aktualizovať zoznam na pozretie';

  @override
  String get adminSearchParameters => 'Parametre vyhľadávania';

  @override
  String get adminCurrentMetadata => 'Aktuálne metadáta';

  @override
  String get adminLabelYear => 'Rok';

  @override
  String get adminReplaceImages => 'Nahradiť existujúce obrázky';

  @override
  String get adminBackToSearch => 'Späť na kritériá vyhľadávania';

  @override
  String get grouping => 'Zoskupenie';

  @override
  String get groupByType => 'Zoskupiť podľa typu';

  @override
  String get playlistTypes => 'Typy playlistov';

  @override
  String get playlistTypeVideo => 'Video';

  @override
  String get playlistTypeMusicVideo => 'Hudobné video';

  @override
  String get playlistTypeAudio => 'Audio (hudba)';

  @override
  String get playlistTypeAudiobook => 'Audiokniha';

  @override
  String get playlistTypeBook => 'Kniha';

  @override
  String get playlistTypePhoto => 'Fotografie';

  @override
  String get playlistTypeMixed => 'Zmiešané';

  @override
  String get videoPlaylistsSection => 'Video playlisty';

  @override
  String get musicVideoPlaylistsSection => 'Playlisty hudobných videí';

  @override
  String get audioPlaylistsSection => 'Zvukové playlisty';

  @override
  String get audiobookPlaylistsSection => 'Playlisty audiokníh';

  @override
  String get bookPlaylistsSection => 'Playlisty kníh';

  @override
  String get photoPlaylistsSection => 'Playlisty fotografií';

  @override
  String get mixedPlaylistsSection => 'Zmiešané playlisty';

  @override
  String get currentTime => 'Aktuálny čas';

  @override
  String get playbackTimeDisplay => 'Čas na lište priebehu';

  @override
  String get settingsPlaybackTimeDisplayDescription =>
      'Vyberte, ktoré časové údaje sa zobrazia okolo lišty priebehu prehrávania.';

  @override
  String get playbackTimeTotal => 'Celková dĺžka';

  @override
  String get playbackTimeRemaining => 'Zostávajúci čas';

  @override
  String get playbackTimeEndsAt => 'Končí o';

  @override
  String get playbackTimeElapsed => 'Uplynulý čas';

  @override
  String get playbackTimeVideoSection => 'Prehrávač videa';

  @override
  String get playbackTimeMusicSection => 'Hudobný prehrávač';

  @override
  String get playbackTimeSlotDescription =>
      'Vyberte, čo sa tu má zobraziť, alebo údaj skryte.';

  @override
  String get playbackTimeAboveBarLeft => 'Nad lištou, vľavo';

  @override
  String get playbackTimeAboveBarCenter => 'Nad lištou, v strede';

  @override
  String get playbackTimeAboveBarRight => 'Nad lištou, vpravo';

  @override
  String get playbackTimeBelowBarLeft => 'Pod lištou, vľavo';

  @override
  String get playbackTimeBelowBarCenter => 'Pod lištou, v strede';

  @override
  String get playbackTimeBelowBarRight => 'Pod lištou, vpravo';

  @override
  String get settingsMusicPlaybackTimeDescription =>
      'Vyberte, čo sa zobrazí na pravej strane lišty priebehu hudby.';

  @override
  String get groupByTitle => 'Zoskupiť podľa';

  @override
  String get groupByDecade => 'Desaťročie (rok)';

  @override
  String get groupByParentalRating => 'Vekové obmedzenie';

  @override
  String get groupByStudio => 'Štúdio';

  @override
  String get showAlphabeticalFilters => 'Zobraziť abecedu';

  @override
  String get libraryFolderView => 'Zobrazenie priečinkov';

  @override
  String get personalRatingStyle => 'Štýl osobného hodnotenia';

  @override
  String get personalRatingThumbs => 'Páči sa mi / nepáči sa mi';

  @override
  String get personalRatingStars => '5 hviezdičiek';

  @override
  String get personalRatingNumeric => 'Číselné hodnotenie z 10';

  @override
  String get personalRatingIntervals => 'Kroky hodnotenia';

  @override
  String get personalRatingIntervalWhole => 'Celé čísla (1)';

  @override
  String get personalRatingIntervalHalf => 'Polovice (0,5)';

  @override
  String get personalRatingIntervalQuarter => 'Štvrtiny (0,25)';

  @override
  String get rate => 'Ohodnotiť';

  @override
  String get like => 'Páči sa mi';

  @override
  String get dislike => 'Nepáči sa mi';

  @override
  String get personalRatingClear => 'Vymazať hodnotenie';

  @override
  String get personalRatingRated => 'Ohodnotené';

  @override
  String get personalRatingMine => 'Moje hodnotenie';

  @override
  String get personalRatingSaveFailed => 'Hodnotenie sa nepodarilo uložiť';

  @override
  String get increase => 'Zvýšiť';

  @override
  String get decrease => 'Znížiť';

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
  String get filterUnreleased => 'Nevydané';

  @override
  String get filterTrailers => 'Ukážky';

  @override
  String get filterExtras => 'Bonusy';

  @override
  String get filterThemeSongs => 'Ústredné melódie';

  @override
  String get filterThemeVideos => 'Ústredné videá';

  @override
  String get source => 'Zdroj';

  @override
  String get years => 'Roky';

  @override
  String get audioLanguage => 'Jazyk zvuku';

  @override
  String get subtitleLanguage => 'Jazyk titulkov';

  @override
  String get clearFilters => 'Vymazať filtre';

  @override
  String get seerrShortcutsRow => 'Prehliadanie Seerr';

  @override
  String get seerrReleased => 'Vydané';

  @override
  String get seerrMinRating => 'Minimálne hodnotenie';

  @override
  String get seerrMinVotes => 'Minimálny počet hlasov';

  @override
  String get seerrOriginalLanguage => 'Pôvodný jazyk';

  @override
  String get seerrRuntime => 'Dĺžka';

  @override
  String get seerrStatusReturning => 'Pokračujúci';

  @override
  String get seerrStatusPlanned => 'Plánované';

  @override
  String get seerrStatusInProduction => 'Vo výrobe';

  @override
  String get seerrStatusCanceled => 'Zrušené';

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
  String get subtitleHdrSeparate => 'Samostatný štýl pre HDR';

  @override
  String get subtitleHdrSeparateSubtitle =>
      'Biela farba je v HDR oveľa jasnejšia ako v SDR, takže tlmenejší štýl tu zabráni oslneniu';

  @override
  String get subtitleBold => 'Tučný text';

  @override
  String get subtitleStrokeWidth => 'Hrúbka obrysu textu';

  @override
  String get subtitleFont => 'Písmo';

  @override
  String get subtitleFontDescription =>
      'Písma sa stiahnu z Google Fonts pri prvom výbere';

  @override
  String subtitleFontDownloadFailed(String font) {
    return 'Písmo $font sa nepodarilo stiahnuť';
  }

  @override
  String get subtitleShadow => 'Tieň textu';

  @override
  String get subtitleShadowIntensity => 'Intenzita tieňa';

  @override
  String get subtitleShadowOffset => 'Posun tieňa';

  @override
  String get subtitleShadowBlur => 'Rozmazanie tieňa';

  @override
  String get scrollSensitivity => 'Citlivosť posúvania';

  @override
  String get scrollSensitivitySubtitle =>
      'O koľko sa obsah posunie pri jednom otočení kolieska myši';

  @override
  String get mediaDetailsAndSpoilers => 'Podrobnosti médií a spoilery';

  @override
  String get openTrailersExternally => 'Otvárať upútavky v externej aplikácii';

  @override
  String get openTrailersExternallySubtitle =>
      'Upútavky sa otvoria v aplikácii YouTube alebo v prehliadači namiesto vstavaného prehrávača';

  @override
  String get hideDetailsMediaDescription => 'Skryť popis média';

  @override
  String get hideDetailsMediaDescriptionSubtitle =>
      'Skryť popisný text filmu alebo epizódy.';

  @override
  String get toggleMediaDescriptionVisibility =>
      'Prepnúť viditeľnosť popisu média';

  @override
  String get toggleMediaDescriptionVisibilityDescription =>
      'Skryť popisy médií na rôznych stránkach s podrobnosťami.';

  @override
  String get mediaDescriptionVisibilityTitle => 'Viditeľnosť popisu média';

  @override
  String get hideMediaDescriptionMovie => 'Stránky filmov';

  @override
  String get hideMediaDescriptionMovieSubtitle =>
      'Skryť popisy na stránkach s podrobnosťami filmov';

  @override
  String get hideMediaDescriptionShow => 'Stránky seriálov';

  @override
  String get hideMediaDescriptionShowSubtitle =>
      'Skryť popisy na stránkach s podrobnosťami seriálov';

  @override
  String get hideMediaDescriptionSeason => 'Stránky sérií';

  @override
  String get hideMediaDescriptionSeasonSubtitle =>
      'Skryť popisy na stránkach s podrobnosťami sérií';

  @override
  String get hideMediaDescriptionEpisode => 'Stránky epizód';

  @override
  String get hideMediaDescriptionEpisodeSubtitle =>
      'Skryť popisy na stránkach s podrobnosťami epizód, v zoznamoch epizód sérií a v paneli prehrávača';

  @override
  String get hideMediaDescriptionBoxSet => 'Stránky kolekcií';

  @override
  String get hideMediaDescriptionBoxSetSubtitle =>
      'Skryť popisy na stránkach kolekcií a box setov';

  @override
  String get detailUseSeriesThumbnails => 'Použiť miniatúry seriálu';

  @override
  String get detailUseSeriesThumbnailsSubtitle =>
      'Nahradiť všetky miniatúry na klasickej stránke detailov miniatúrou seriálu';

  @override
  String get minimalistEpisodeDetails =>
      'Podrobnosti epizód v minimalistickom štýle';

  @override
  String get minimalistEpisodeDetailsSubtitle =>
      'Zobraziť popis, dĺžku a priebeh každej epizódy na kartách epizód v minimalistickom štýle.';

  @override
  String get hideHomeMediaDescription => 'Skryť popis média';

  @override
  String get hideHomeMediaDescriptionSubtitle =>
      'Skryť popisný text filmu alebo epizódy.';

  @override
  String get hideHomeWatchProgress => 'Skryť priebeh sledovania';

  @override
  String get hideHomeWatchProgressSubtitle =>
      'Skryť ukazovateľ priebehu na plagátoch rozpozeraných titulov.';

  @override
  String get hideHomeUnwatchedCount => 'Skryť počet nepozretých';

  @override
  String get hideHomeUnwatchedCountSubtitle =>
      'Skryť odznak zobrazujúci počet zostávajúcich nepozretých epizód.';

  @override
  String get continueWatchingAndNextUpHeader =>
      'Pokračovať v sledovaní a nasledujúce epizódy';

  @override
  String get setupSkip => 'Preskočiť nastavenie';

  @override
  String get setupNavbarQuestion => 'Kde má byť umiestnená navigácia?';

  @override
  String get setupMediaBarQuestion =>
      'Ako má vyzerať horná časť domovskej obrazovky?';

  @override
  String get setupHomeRowsQuestion => 'Ako majú vyzerať riadky?';

  @override
  String get setupDetailQuestion =>
      'Ako má vyzerať film alebo seriál po otvorení?';

  @override
  String get setupTourQuestion =>
      'Všetko je pripravené. Pozrite si, čo všetko tu ešte nájdete.';

  @override
  String get setupPlaybackLanguages => 'Jazyky prehrávania';

  @override
  String get setupOptional => 'Voliteľné';

  @override
  String get setupStyleClassic => 'Klasický';

  @override
  String get setupStyleModern => 'Moderný';

  @override
  String get setupRowsClassicHint =>
      'Kompaktný vzhľad. Viac riadkov na obrazovke naraz.';

  @override
  String get setupRowsModernHint => 'Väčšie karty s názvami pod nimi.';

  @override
  String get setupRowsCarouselHint =>
      'Plagáty s veľkým panelom podrobností pod nimi.';

  @override
  String get setupDetailClassicHint =>
      'Všetko zarovnané na stred v jednom stĺpci.';

  @override
  String get setupDetailModernHint =>
      'Filmový vzhľad s kartami pre obsadenie a bonusy.';

  @override
  String get setupStyleSpotlight => 'Spotlight';

  @override
  String get setupDetailSpotlightHint =>
      'Dominantný úvodný obrázok s vyskakovacími kartami pre obsadenie a bonusy.';

  @override
  String get setupStyleNouveau => 'Nouveau';

  @override
  String get setupDetailNouveauHint =>
      'Na celú obrazovku, so sekciami pod sebou namiesto kariet.';

  @override
  String get setupStyleMinimalist => 'Minimalistický';

  @override
  String get setupDetailMinimalistHint =>
      'Grafika, jedno tlačidlo na prehratie a epizódy.';

  @override
  String get setupStyleStage => 'Stage';

  @override
  String get setupDetailStageHint =>
      'Plagát v popredí, tlačidlo na prehratie pod ním a podrobnosti vedľa neho.';

  @override
  String get setupStylePremiere => 'Premiéra';

  @override
  String get setupDetailPremiereHint =>
      'Názov vycentrovaný nad pozadím cez celú obrazovku a všetko ostatné nižšie na stránke.';

  @override
  String get setupStyleQuickLook => 'Rýchly náhľad';

  @override
  String get setupDetailQuickLookHint =>
      'Vysúvací panel nad aktuálnou obrazovkou s prehrávaním a základnými údajmi, pričom celú stránku otvoríte jediným stlačením.';

  @override
  String get setupStyleFrost => 'Frost';

  @override
  String get setupDetailFrostHint =>
      'Názov v sklenenom okne nad rozmazanou grafikou s kartami pod tlačidlami.';

  @override
  String get setupStyleMarquee => 'Marquee';

  @override
  String get setupDetailMarqueeHint =>
      'Podsvietené karty nad názvom, tlačidlo prehrávania v tvare lístka a každá časť stránky na vlastnej karte.';

  @override
  String get marqueeNowShowing => 'Práve premietame';

  @override
  String get marqueeDirectorsWriters => 'Réžia a scenár';

  @override
  String get marqueePartOf => 'Patrí do';

  @override
  String marqueeEpisodeNumber(int episode) {
    return 'E$episode';
  }

  @override
  String marqueeEpisodeRange(int first, int last) {
    return 'E$first-$last';
  }

  @override
  String get marqueeDirectPlayYes => 'Priame prehrávanie na tomto zariadení';

  @override
  String get marqueeEpisodeDetails => 'Podrobnosti epizódy';

  @override
  String get marqueeOpenSeason => 'Otvoriť sériu';

  @override
  String get marqueeNowReading => 'Práve čítate';

  @override
  String marqueeSeriesBook(String series, int number) {
    return '$series, $number. kniha';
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
      other: 'V $count tituloch',
      few: 'V $count tituloch',
      one: 'V 1 titule',
    );
    return '$_temp0';
  }

  @override
  String get marqueeComingSoon => 'Už čoskoro';

  @override
  String get marqueeNotInLibrary => 'Nie je vo vašej knižnici';

  @override
  String marqueeRequestedOn(String date) {
    return 'Požiadané $date';
  }

  @override
  String get marqueeArtist => 'Interpret';

  @override
  String marqueeItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count položiek',
      few: '$count položky',
      one: '1 položka',
    );
    return '$_temp0';
  }

  @override
  String marqueeFilmCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count filmov',
      few: '$count filmy',
      one: '1 film',
    );
    return '$_temp0';
  }

  @override
  String marqueeFilmOf(int position, int count) {
    return '$position z $count';
  }

  @override
  String marqueeInLibrary(int count) {
    return '$count vo vašej knižnici';
  }

  @override
  String get marqueeDirectPlayNo => 'Transkóduje sa na tomto zariadení';

  @override
  String get setupNavbarStyleQuestion => 'Ako má vyzerať spodná lišta?';

  @override
  String get setupTopNavbarStyleQuestion => 'Ako má vyzerať horná lišta?';

  @override
  String get setupSidebarStyleQuestion => 'Ako má vyzerať bočný panel?';

  @override
  String get setupNavbarStyleDockHint =>
      'Plávajúca zaoblená lišta s popiskami pod každou kartou.';

  @override
  String get setupNavbarStyleSplitHint =>
      'Vyhľadávanie má vlastné tlačidlo a lišta sa pri posúvaní zmenší.';

  @override
  String get setupNavbarStyleStripHint =>
      'Lišta na celú šírku pozdĺž spodného okraja.';

  @override
  String get setupPickALook => 'Vyberte si vzhľad';

  @override
  String get setupTourMoreHeader => 'V Nastaveniach na vás čaká ešte viac';

  @override
  String get setupTourBulletRequests => 'Žiadosti Seerr';

  @override
  String get setupTourBulletThemes => 'Vlastné motívy';

  @override
  String get setupTourBulletDownloads => 'Offline sťahovanie';

  @override
  String get setupTourBulletMore => 'A mnoho ďalšieho';

  @override
  String setupStepOf(int current, int total) {
    return 'Krok $current z $total';
  }

  @override
  String get setupCurrent => 'Aktuálne';

  @override
  String get setupMoonbaseTitle => 'Pridať Moonbase na váš server';

  @override
  String get setupMoonbaseHint =>
      'Bezplatný doplnok servera, ktorý odomyká ďalšie funkcie Moonfin';

  @override
  String get setupMoonbaseIntro =>
      'Moonbase je bezplatný a beží na vašom serveri. S ním Moonfin získa:';

  @override
  String get setupMoonbaseAskAdmin =>
      'Nainštalovať ho môže iba správca servera. Pošlite mu tento odkaz.';

  @override
  String get setupMoonbaseManualSteps =>
      'Inštalácia na serveri vyžaduje niekoľko krokov. Všetky nájdete na tomto odkaze.';

  @override
  String get setupMoonbaseInstalling => 'Inštaluje sa Moonbase...';

  @override
  String get setupMoonbaseInstalled =>
      'Moonbase je nainštalovaný. Aktivuje sa po reštarte servera, čo preruší všetko práve prehrávané.';

  @override
  String get setupMoonbaseRestarting =>
      'Server sa reštartuje. Moonbase sa aktivuje, len čo bude opäť dostupný.';

  @override
  String get moonbaseFeatureSync =>
      'Nastavenia synchronizované medzi vašimi zariadeniami';

  @override
  String get moonbaseFeatureRatings => 'Ďalšie hodnotenia a recenzie z TMDB';

  @override
  String get moonbaseFeatureRows =>
      'Vlastné riadky z vašich obľúbených zoznamov';

  @override
  String get moonbaseFeatureGames =>
      'Retro hry so synchronizovanými uloženými pozíciami';

  @override
  String get moonbaseFeatureCalendar => 'Kalendár nadchádzajúcich noviniek';

  @override
  String get moonbaseFeatureCollections => 'Vlastné poradie pre každú kolekciu';

  @override
  String get moonbaseFeatureMessages => 'Správy od správcu servera';

  @override
  String setupMoonbaseInstallFailed(String error) {
    return 'Moonbase sa nepodarilo nainštalovať. $error';
  }

  @override
  String get setupTvHint =>
      'Hore a dole na náhľad · OK na výber · Dvakrát Späť na preskočenie';

  @override
  String get setupNavbarTopHint => 'Karty v hornej časti obrazovky.';

  @override
  String get setupNavbarLeftHint => 'Úzky pruh ikon pozdĺž ľavej strany.';

  @override
  String get setupNavbarBottomHint =>
      'Karty pozdĺž spodného okraja, v pohodlnom dosahu palca.';

  @override
  String get setupMediaBarMoonfinHint =>
      'Veľká grafika s prekrytým názvom, podrobnosťami a popisom.';

  @override
  String get setupMediaBarMakdHint =>
      'Veľká grafika s výrazným logom názvu v popredí.';

  @override
  String get setupMediaBarBookshelfHint =>
      'Tituly zoradené ako chrbty kníh, s vybraným titulom otočeným čelom.';

  @override
  String get setupMediaBarGalleryHint =>
      'Otvorený vybraný titul s niekoľkými ďalšími zoradenými vedľa neho.';

  @override
  String get setupMediaBarBannerHint =>
      'Nižší banner nad riadkami, aby sa ich na obrazovku zmestilo viac.';

  @override
  String get setupMediaBarAyaHint =>
      'Grafika v popredí v orámovanom paneli a hneď pod ňou vaše riadky.';

  @override
  String get setupMediaBarOffHint =>
      'Bez odporúčanej sekcie. Domovská obrazovka zobrazí rovno vaše riadky.';

  @override
  String get runSetupAgain => 'Znova spustiť nastavenie';

  @override
  String get serverMessages => 'Správy';

  @override
  String get serverMessagesEmpty => 'Zatiaľ žiadne správy z vášho servera';

  @override
  String get serverMessagesMarkAllRead => 'Označiť všetko ako prečítané';

  @override
  String get serverMessagesShowButton => 'Zobraziť tlačidlo správ';

  @override
  String get serverMessagesShowButtonSubtitle =>
      'Pridá do ponuky tlačidlo pre správy od správcu servera';

  @override
  String get showBookDiscoverTab => 'Zobraziť objavovanie v knižnici kníh';

  @override
  String get showBookDiscoverTabDescription =>
      'Prehliadajte tituly z Open Library a LibriVox vo svojich knižniciach kníh a audiokníh';

  @override
  String get bookFoldersAsSeries => 'Považovať priečinky kníh za série';

  @override
  String get bookFoldersAsSeriesDescription =>
      'Považovať priečinky s knihami za série namiesto spoliehania sa na metadáta jednotlivých kníh';

  @override
  String get autoDownloadNewEpisodes => 'Automaticky sťahovať nové epizódy';

  @override
  String get autoDownloadStop => 'Zastaviť automatické sťahovanie';

  @override
  String autoDownloadKeepUnwatchedSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Sťahuje nové epizódy, najviac $count nepozretých naraz',
      few: 'Sťahuje nové epizódy, najviac $count nepozreté naraz',
      one: 'Sťahuje nové epizódy, najviac 1 nepozretú naraz',
      zero: 'Stiahne každú novú epizódu',
    );
    return '$_temp0';
  }

  @override
  String autoDownloadStopSubtitle(String quality) {
    return 'Zapnuté • $quality';
  }

  @override
  String get autoDownloadTranscodedForegroundNote =>
      'Prekódované kvality sa sťahujú len vtedy, keď je Moonfin otvorený. Pôvodná kvalita sa sťahuje aj na pozadí.';

  @override
  String get autoDownloadTranscodedRunningNote =>
      'Prekódované sťahovania nie je možné po prerušení obnoviť a začnú sa odznova. Pôvodnú kvalitu je možné obnoviť.';

  @override
  String get autoDownloadForegroundOnly =>
      'Sťahuje sa len vtedy, keď je Moonfin otvorený';

  @override
  String get autoDownloadQualityTitle => 'Kvalita automatického sťahovania';

  @override
  String autoDownloadEnabledFor(String title) {
    return 'Automatické sťahovanie zapnuté pre $title';
  }

  @override
  String autoDownloadStoppedFor(String title) {
    return 'Automatické sťahovanie zastavené pre $title';
  }

  @override
  String get smartDownloadsSection => 'Inteligentné sťahovanie';

  @override
  String get smartDownloadsEnable => 'Sťahovať ďalšie epizódy';

  @override
  String get smartDownloadsEnableDescription =>
      'Keď dopozeráte epizódu na ľubovoľnom zariadení, Moonfin stiahne ďalšie. Takto stiahnuté epizódy sa po pozretí vymažú.';

  @override
  String get smartDownloadsKeepReady => 'Počet vopred stiahnutých epizód';

  @override
  String smartDownloadsKeepReadySubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ponechá stiahnutých ďalších $count epizód',
      few: 'Ponechá stiahnuté ďalšie $count epizódy',
      one: 'Ponechá stiahnutú nasledujúcu epizódu',
    );
    return '$_temp0';
  }

  @override
  String get smartDownloadsKeepReadyLowered =>
      'Už stiahnuté epizódy zostanú vo vašom zariadení. Nový počet platí pre budúce sťahovania.';

  @override
  String get autoDownloadSection => 'Automatické sťahovanie';

  @override
  String get autoDownloadEnable => 'Povoliť automatické sťahovanie';

  @override
  String get autoDownloadEnableSubtitle =>
      'Sťahuje nové epizódy seriálov, ktoré sledujete. Existujúce epizódy si môžete naďalej stiahnuť manuálne.';

  @override
  String get autoDownloadKeepUnwatched => 'Ponechať nepozreté epizódy';

  @override
  String get autoDownloadKeepAll => 'Všetky';

  @override
  String get autoDownloadDelete => 'Vymazať stiahnuté epizódy';

  @override
  String get autoDownloadDeleteFollowedSubtitle =>
      'Kedy odstrániť epizódy stiahnuté pre seriály, ktoré sledujete, po ich pozretí';

  @override
  String get removeWatchedDownloads => 'Odstrániť pozreté stiahnuté položky';

  @override
  String get removeWatchedDownloadsSubtitle =>
      'Kedy odstrániť epizódy a filmy, ktoré ste si sami stiahli. Odstránia sa len tie, ktoré si pozriete po zapnutí tejto možnosti';

  @override
  String get removeWatchedAsk => 'Opýtať sa';

  @override
  String get deleteFinishedDownloadTitle => 'Vymazať túto stiahnutú položku?';

  @override
  String deleteFinishedDownloadMessage(String title) {
    return 'Dopozerali ste $title. Vymažte stiahnutú položku, aby ste uvoľnili miesto, alebo si ju ponechajte a už sa viac nepýtať.';
  }

  @override
  String get notNow => 'Teraz nie';

  @override
  String get keepDownloaded => 'Ponechať stiahnuté';

  @override
  String get keepDownloadedSubtitle =>
      'Po pozretí nikdy automaticky neodstraňovať';

  @override
  String get autoDownloadDeleteNever => 'Nikdy';

  @override
  String get autoDownloadDeleteImmediately => 'Ihneď po pozretí';

  @override
  String get autoDownloadDeleteAfterDay => '1 deň po pozretí';

  @override
  String get autoDownloadDeleteAfterWeek => '1 týždeň po pozretí';

  @override
  String get autoDownloadBackgroundRefresh => 'Kontrolovať na pozadí';

  @override
  String get autoDownloadBackgroundRefreshSubtitle =>
      'Povoliť systému pravidelne kontrolovať nové epizódy, keď je Moonfin zatvorený';

  @override
  String get autoDownloadBackgroundRefreshDenied =>
      'Osviežovanie na pozadí je pre Moonfin vypnuté. Povoľte ho v Nastaveniach systému iOS.';

  @override
  String get autoDownloadBackgroundRestrictedAndroid =>
      'Používanie na pozadí je pre Moonfin obmedzené v Nastaveniach systému Android.';

  @override
  String get autoDownloadCheckNow => 'Skontrolovať teraz';

  @override
  String get autoDownloadChecking => 'Kontroluje sa...';

  @override
  String get autoDownloadNeverChecked => 'Zatiaľ neskontrolované';

  @override
  String autoDownloadLastCheck(String when, int queued) {
    String _temp0 = intl.Intl.pluralLogic(
      queued,
      locale: localeName,
      other: '$queued epizód v poradí',
      few: '$queued epizódy v poradí',
      one: '1 epizóda v poradí',
      zero: 'nič nové',
    );
    return 'Posledná kontrola $when: $_temp0';
  }

  @override
  String autoDownloadLastCheckFailed(String when, String error) {
    return 'Posledná kontrola $when zlyhala: $error';
  }

  @override
  String get autoDownloadFollowedSeries => 'Sledované seriály';

  @override
  String get autoDownloadNoSubscriptions =>
      'Otvorte seriál a v jeho ponuke sťahovania vyberte „Automaticky sťahovať nové epizódy“';

  @override
  String get autoDownloadRemove => 'Prestať sledovať';

  @override
  String get autoDownloadStorageFull => 'Nedostatok miesta v úložisku';

  @override
  String get autoDownloadWaitingForWifi => 'Čaká sa na Wi-Fi';

  @override
  String get downloadNotificationRunning => 'Sťahovanie';

  @override
  String downloadNotificationRunningBatch(int done, int total) {
    return 'Sťahuje sa ($done/$total)';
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
      other: 'Sťahovania dokončené',
      few: 'Sťahovania dokončené',
      one: 'Sťahovanie dokončené',
    );
    return '$_temp0';
  }

  @override
  String downloadNotificationSaved(String name) {
    return '$name uložené na offline prehrávanie';
  }

  @override
  String downloadNotificationSavedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count položiek uložených na offline prehrávanie',
      few: '$count položky uložené na offline prehrávanie',
      one: '1 položka uložená na offline prehrávanie',
    );
    return '$_temp0';
  }

  @override
  String downloadNotificationSeriesEpisodes(String series, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count epizód',
      few: '$count epizódy',
      one: '1 epizóda',
    );
    return '$series: $_temp0';
  }

  @override
  String get downloadNotificationFailedTitle => 'Sťahovanie zlyhalo';

  @override
  String downloadNotificationFailedBody(String name, String error) {
    return '$name: $error';
  }

  @override
  String get serverMessagesNotificationTitle => 'Správa zo servera';

  @override
  String get serverMessagesNotificationReceived => 'Správa prijatá';

  @override
  String get downloadStorageLimitReached =>
      'Dosiahol sa limit úložiska. Uvoľnite miesto alebo zvýšte limit.';

  @override
  String downloadNotEnoughStorage(String needed, String free) {
    return 'Nedostatok miesta v úložisku: potrebných $needed, voľných $free';
  }

  @override
  String get autoDownloadStorageFullTitle =>
      'Nedostatok miesta pre nové epizódy';

  @override
  String autoDownloadStorageFullBody(int count, String name, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count epizód čaká na uvoľnenie miesta.',
      few: '$count epizódy čakajú na uvoľnenie miesta.',
      one: '$name vyžaduje $size.',
    );
    return '$_temp0 Uvoľnite miesto alebo zvýšte limit sťahovania.';
  }

  @override
  String get pageTransitions => 'Prechody stránok';

  @override
  String get pageTransitionsSubtitle =>
      'Upravuje trvanie prelínania pri prechode medzi stránkami';

  @override
  String get navigationSpeed => 'Rýchlosť navigácie';

  @override
  String get navigationSpeedSubtitle =>
      'Upravuje rýchlosť presunu indikátora výberu medzi položkami a riadkami';

  @override
  String get modernCardsTransitionSpeed => 'Rýchlosť prechodu moderných kariet';

  @override
  String get modernCardsTransitionSpeedSubtitle =>
      'Upravuje rýchlosť animácie pri rozbalení vybraných moderných kariet';

  @override
  String get animationSpeedExtraSlow => 'Veľmi pomalá';

  @override
  String get animationSpeedSlow => 'Pomalá';

  @override
  String get animationSpeedMedium => 'Stredná';

  @override
  String get animationSpeedFast => 'Rýchla';

  @override
  String get animationSpeedOff => 'Vypnuté';

  @override
  String get pageTransitionFadeNone => 'Bez prelínania';

  @override
  String get pageTransitionFadeShort => 'Krátke prelínanie';

  @override
  String get pageTransitionFadeMedium => 'Stredné prelínanie';

  @override
  String get pageTransitionFadeLong => 'Dlhé prelínanie';

  @override
  String get siriRemoteSwipeSensitivity => 'Citlivosť potiahnutia na touchpade';

  @override
  String get siriRemoteSwipeSensitivityDescription =>
      'Ako ďaleko sa posunie výber pri každom potiahnutí po touchpade ovládača Siri Remote';

  @override
  String get appleTvHomeScreen => 'Domovská obrazovka Apple TV';

  @override
  String get topShelf => 'Top Shelf';

  @override
  String get topShelfDescription =>
      'Čo zobrazuje domovská obrazovka Apple TV nad ikonou Moonfin, keď je vybraná. Toto nastavenie zostáva v tomto zariadení.';

  @override
  String get topShelfLatestMedia => 'Najnovšie médiá';

  @override
  String get topShelfAppBanner => 'Banner Moonfin';

  @override
  String get keepVideoClearOfDynamicIsland =>
      'Ponechať video mimo prvku Dynamic Island';

  @override
  String get keepVideoClearOfDynamicIslandDescription =>
      'V orientácii na šírku výrez kamery prekrýva jeden okraj obrazovky. Táto možnosť posunie obraz pred neho, čo sa prejaví len pri videu dostatočne širokom na to, aby tam siahlo.';

  @override
  String get bottomNavbarStyle => 'Štýl spodnej lišty';

  @override
  String get bottomNavbarStyleDock => 'Dock';

  @override
  String get bottomNavbarStyleSplit => 'Rozdelený';

  @override
  String get bottomNavbarStyleStrip => 'Pás';

  @override
  String get bottomNavbarTabs => 'Karty spodnej lišty';

  @override
  String get bottomNavbarTabsDescription =>
      'Pripnite až 3 karty medzi Domov a Vy. Všetko ostatné nájdete v ponuke spodnej lišty.';

  @override
  String get bottomNavbarTabsAutomatic => 'Automatický';

  @override
  String get bottomNavbarTabsPinned => 'Pripnuté';

  @override
  String get bottomNavbarTabsAvailable => 'Dostupné';

  @override
  String get bottomNavbarTabsReset => 'Obnoviť automatický výber';

  @override
  String get bottomNavbarTabsLimit =>
      'Môžete pripnúť najviac 3 karty. Ak chcete pripnúť ďalšiu, jednu odstráňte.';

  @override
  String get bottomNavbarTabTurnedOff => 'Vypnuté v časti Tlačidlá';

  @override
  String get bottomNavbarSplitSearchNote =>
      'V štýle Rozdelený má Hľadanie vždy vlastné tlačidlo.';

  @override
  String get bottomNavbarButtonsNote =>
      'Tieto nastavenia určujú, čo sa zobrazí v ponuke spodnej lišty a ktoré karty môžete pripnúť na spodnú lištu. Karty, ktoré už na lište sú, tu nie sú uvedené.';

  @override
  String get navYou => 'Vy';

  @override
  String get cinemaSkipPrerolls => 'Tlačidlo Preskočiť v režime kina';

  @override
  String get cinemaSkipPrerollsDescription =>
      'Zobraziť tlačidlo Preskočiť počas ukážok, reklám a ďalších úvodných videí v režime kina.';

  @override
  String get detailsPage => 'Stránka podrobností';

  @override
  String get storageAndDownloads => 'Úložisko a sťahovanie';

  @override
  String get integrations => 'Integrácie';

  @override
  String get settingsSync => 'Synchronizácia nastavení';

  @override
  String get settingsSyncSubtitle =>
      'Synchronizácia cez doplnok Moonbase a profily prispôsobenia';

  @override
  String get navigationBar => 'Navigačná lišta';

  @override
  String get homeRows => 'Riadky';

  @override
  String get arrangeRows => 'Usporiadať riadky';

  @override
  String get arrangeRowsSubtitle =>
      'Zapínajte a vypínajte riadky a presúvajte ich šípkami doľava a doprava';

  @override
  String get homeRowsSubtitle =>
      'Zapnite alebo vypnite riadky a zmeňte ich poradie';

  @override
  String get rowOptions => 'Možnosti riadkov';

  @override
  String get rowOptionsSubtitle => 'Radenie a obsah pre každý riadok';

  @override
  String get imageTypePerRow => 'Typ obrázka pre každý riadok';

  @override
  String get externalSources => 'Externé zdroje';

  @override
  String get qualityAndDecoding => 'Kvalita a dekódovanie';

  @override
  String get qualityAndDecodingSubtitle =>
      'Dátový tok, rozlíšenie, dekódovanie, HDR a Dolby Vision';

  @override
  String get skippingAndAutoplay => 'Preskakovanie a automatické prehrávanie';

  @override
  String get advancedPlayback => 'Rozšírené prehrávanie';

  @override
  String get advancedPlaybackSubtitle =>
      'Smerovanie prehrávača, externé prehrávače a mpv';

  @override
  String get advancedPlaybackOpenInExternalPlayer =>
      'Otvoriť v externom prehrávači';

  @override
  String get advancedPlaybackTranscodeHigh =>
      'Prekódovať stream: vysoká kvalita (1080p)';

  @override
  String get advancedPlaybackTranscodeMedium =>
      'Prekódovať stream: stredná kvalita (720p)';

  @override
  String get advancedPlaybackTranscodeLow =>
      'Prekódovať stream: nízka kvalita (480p)';

  @override
  String get settingsAccountSubtitle =>
      'Prihlásenie, PIN kód, Detský režim, rodičovská kontrola a synchronizácia nastavení';

  @override
  String get settingsGeneralSubtitle => 'Jazyk, hodiny, ovládanie a výkon';

  @override
  String get settingsAppearanceSubtitle =>
      'Navigácia, domovská obrazovka, knižnice, stránka podrobností a motívy';

  @override
  String get settingsHomeScreenSubtitle =>
      'Riadky, lišta médií, vzhľad a externé zdroje';

  @override
  String get settingsLibrariesEntrySubtitle =>
      'Viditeľnosť knižníc, poradie a stránky knižníc';

  @override
  String get settingsDetailsPageSubtitle =>
      'Rozloženie, tlačidlá, sekcie, hodnotenia a zvučka';

  @override
  String get settingsPlaybackSubtitle =>
      'Prehrávač, kvalita, zvuk, titulky, preskakovanie a spoločné sledovanie';

  @override
  String get settingsStorageSubtitle =>
      'Sťahovanie, umiestnenie úložiska a vyrovnávacia pamäť obrázkov';

  @override
  String get settingsServicesSubtitle => 'Seerr a odznaky úspechov';

  @override
  String get settingsSignInSection => 'Prihlásenie';

  @override
  String get settingsFamilySection => 'Rodina';

  @override
  String get settingsServersSection => 'Servery';

  @override
  String get settingsLanguageSection => 'Jazyk';

  @override
  String get settingsInputSection => 'Ovládanie';

  @override
  String get settingsMotionSection => 'Pohyb';

  @override
  String get settingsContentsSection => 'Obsah';

  @override
  String get settingsLooksSection => 'Vzhľad';

  @override
  String get settingsAudioAndSubtitlesSection => 'Zvuk a titulky';

  @override
  String get settingsSkippingAndQueueSection => 'Preskakovanie a front';

  @override
  String get settingsWatchTogetherSection => 'Spoločné sledovanie';

  @override
  String get settingsAdvancedSection => 'Pokročilé';

  @override
  String get settingsDecodingAndRenderingSection =>
      'Dekódovanie a vykresľovanie';

  @override
  String get settingsAudioStreamSection => 'Zvuková stopa';

  @override
  String get settingsAudioOutputSection => 'Zvukový výstup';

  @override
  String get settingsPassthroughSettingsSection => 'Nastavenia passthrough';

  @override
  String get settingsSeerrHomePageRowsSection =>
      'Riadky Seerr na domovskej stránke';

  @override
  String get settingsSavedCustomHomeRowsSection =>
      'Uložené vlastné domovské riadky';

  @override
  String get settingsRewatchSection => 'Pozrieť znova';

  @override
  String get favoritesSwitchViewSection => 'Prepnúť zobrazenie';

  @override
  String get playerSettingsSubtitle =>
      'Ovládanie, pretáčanie, tlačidlá prehrávača a náhľady pri pretáčaní';

  @override
  String get siloPasswordChangeTitle => 'Zvoľte si nové heslo';

  @override
  String get siloPasswordChangeMessage =>
      'Tento účet má dočasné heslo. Na dokončenie prihlásenia si zvoľte nové heslo.';

  @override
  String get siloPasswordChangeNew => 'Nové heslo';

  @override
  String get siloPasswordChangeConfirm => 'Potvrďte nové heslo';

  @override
  String get siloPasswordChangeSubmit => 'Zmeniť heslo';

  @override
  String siloPasswordChangeTooShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Použite aspoň $count znakov',
      few: 'Použite aspoň $count znaky',
      one: 'Použite aspoň 1 znak',
    );
    return '$_temp0';
  }

  @override
  String get siloPasswordChangeTooLong => 'Toto heslo je príliš dlhé';

  @override
  String get siloPasswordChangeMismatch => 'Heslá sa nezhodujú';

  @override
  String get siloPasswordChangeSameAsTemporary =>
      'Zvoľte si heslo odlišné od dočasného';

  @override
  String get siloPasswordChangeFailed =>
      'Heslo sa nepodarilo zmeniť. Skúste to znova.';

  @override
  String get siloPasswordChangeUnavailable =>
      'Tento účet má dočasné heslo a tento server tu neumožňuje jeho zmenu. Zmeňte ho vo webovej aplikácii Silo a potom sa znova prihláste.';

  @override
  String get siloPasswordChangedSignInAgain =>
      'Vaše heslo bolo zmenené. Prihláste sa novým heslom.';

  @override
  String get siloServerRowSubtitle => 'Z vášho servera';

  @override
  String get playlistSortReleaseDate => 'Dátum vydania';

  @override
  String get playlistSortCriticRating => 'Hodnotenie kritikov';

  @override
  String get playlistSortRuntime => 'Dĺžka';

  @override
  String get playlistSortLastPlayed => 'Naposledy hrané';

  @override
  String get playlistSortPlayCount => 'Počet prehratí';

  @override
  String get playlistSortRandom => 'Náhodne';

  @override
  String playlistFilterActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aktívnych',
      few: '$count aktívne',
      one: '1 aktívny',
    );
    return '$_temp0';
  }

  @override
  String get playlistNoMatchingTracks =>
      'Aktívnym filtrom nezodpovedajú žiadne skladby';

  @override
  String get librarySortPlaylistOrder => 'Poradie v playliste';

  @override
  String get librarySortDateAdded => 'Dátum pridania';

  @override
  String get librarySortDateEpisodeAdded => 'Dátum pridania epizódy';

  @override
  String get librarySortParentalRating => 'Vekové hodnotenie';

  @override
  String get librarySortMyRating => 'Moje hodnotenie';

  @override
  String get librarySortAlbumArtist => 'Interpret albumu';

  @override
  String get librarySortAlbum => 'album';

  @override
  String get librarySortArtist => 'Interpret';

  @override
  String get librarySortTrackNumber => 'Číslo skladby';

  @override
  String get librarySortGenre => 'Žáner';

  @override
  String get librarySortFoldersFirst => 'Najskôr priečinky';

  @override
  String get librarySortLength => 'Dĺžka';

  @override
  String get homeScreenBackdrop => 'Pozadie domovskej obrazovky';

  @override
  String get homeScreenBackdropFullScreen => 'Na celú obrazovku';

  @override
  String get homeScreenBackdropCorner => 'V rohu';

  @override
  String get homeScreenBackdropTop => 'Hore';

  @override
  String get detailsScreenBackdrop => 'Pozadie obrazovky podrobností';

  @override
  String get shuffleBackdrops => 'Náhodné poradie pozadí';

  @override
  String get shuffleBackdropsDescription =>
      'Zobrazovať obrázky pozadia v poradí zo servera alebo v náhodnom poradí';

  @override
  String get backdropDuration => 'Trvanie zobrazenia pozadia';

  @override
  String get detailsBackdropSize => 'Veľkosť pozadia';

  @override
  String get detailsBackdropFullScreen => 'Celá obrazovka';

  @override
  String get detailsBackdropFit => 'Fit';

  @override
  String get libraryBackdrops => 'Pozadia knižnice';

  @override
  String get playbackInfoChannel => 'Kanál';

  @override
  String get playbackInfoProgram => 'Program';

  @override
  String get playbackInfoWhy => 'Dôvod';

  @override
  String get playbackInfoServerCompatibilityCheck =>
      'Kontrola kompatibility servera';

  @override
  String get playbackInfoBitrateUnavailable => 'Prenosová rýchlosť nedostupná';

  @override
  String get playbackInfoQualityLimit => 'Limit kvality';

  @override
  String get playbackInfoFrameRate => 'Snímková frekvencia';

  @override
  String get playbackInfoDelivery => 'Doručenie';

  @override
  String get playbackInfoFile => 'Súbor';

  @override
  String get playbackInfoTechnical => 'Technické údaje';

  @override
  String get playbackInfoDevice => 'Zariadenie';

  @override
  String get playbackInfoAudioRoute => 'Smerovanie zvuku';

  @override
  String get playbackInfoSurround51 => 'Priestorový zvuk 5.1';

  @override
  String get playbackInfoSurround71 => 'Priestorový zvuk 7.1';

  @override
  String playbackInfoChannelCount(int count) {
    return '$count kanálov';
  }

  @override
  String get playbackInfoBurnedIn => 'Vypálené do videa serverom';

  @override
  String playbackInfoOriginal(String value, String original) {
    return '$value (pôvodne $original)';
  }

  @override
  String playbackInfoConvertedFrom(String value, String source) {
    return '$value (konvertované z $source)';
  }

  @override
  String playbackInfoResolutionConverted(
    String name,
    String size,
    String source,
  ) {
    return '$name ($size, konvertované z $source)';
  }

  @override
  String get playbackInfoNoteDirectPlay =>
      'Prehráva sa pôvodný súbor bez úprav.';

  @override
  String get playbackInfoNoteDirectStream =>
      'Server prebaľuje súbor bez konverzie.';

  @override
  String get playbackInfoNoteLiveRelay =>
      'Server preposiela vysielanie kanála bez konverzie.';

  @override
  String playbackInfoFrameRateFrom(String rate, String source) {
    return '$rate fps ($source)';
  }

  @override
  String get playbackInfoRateSourceHeader => 'hlavička streamu';

  @override
  String get playbackInfoRateSourceMeasured => 'namerané';

  @override
  String get playbackInfoRateSourceServer => 'server';

  @override
  String get playbackInfoServerFrameRate => 'Snímková frekvencia zo servera';

  @override
  String get playbackInfoScan => 'Riadkovanie';

  @override
  String get playbackInfoProgressive => 'Progresívne';

  @override
  String get playbackInfoInterlaced => 'Prekladané';

  @override
  String get playbackInfoRepeatedFields => 'Telecine (opakované polsnímky)';

  @override
  String get playbackInfoHdmiOutput => 'Výstup HDMI';

  @override
  String playbackInfoDisplayMode(String width, String height, String rate) {
    return '$width×$height @ $rate Hz';
  }

  @override
  String get playbackInfoRateCorrections => 'Korekcie frekvencie';

  @override
  String get playbackInfoAudioOutput => 'Výstup';

  @override
  String playbackInfoPassthroughOf(String codec) {
    return 'Priamy prenos ($codec)';
  }

  @override
  String playbackInfoDecodedTo(String channels) {
    return 'Dekódované ($channels)';
  }

  @override
  String get playbackInfoNoteTranscodeVideo =>
      'Server konvertuje video, aby ho toto zariadenie dokázalo prehrať.';

  @override
  String get playbackInfoNoteTranscodeAudio =>
      'Server konvertuje zvuk, aby ho toto zariadenie dokázalo prehrať.';

  @override
  String get playbackInfoNoteTranscodeBoth =>
      'Server konvertuje video aj zvuk, aby ich toto zariadenie dokázalo prehrať.';

  @override
  String get playbackInfoNoteTranscodeUnknown =>
      'Server konvertuje tento súbor, aby ho toto zariadenie dokázalo prehrať.';

  @override
  String get playbackInfoNoteTranscodeVideoBitrate =>
      'Server konvertuje video, aby neprekročilo limit streamovania.';

  @override
  String get playbackInfoNoteTranscodeAudioBitrate =>
      'Server konvertuje zvuk, aby neprekročil limit streamovania.';

  @override
  String get playbackInfoNoteTranscodeBothBitrate =>
      'Server konvertuje video aj zvuk, aby neprekročili limit streamovania.';

  @override
  String get playbackInfoNoteTranscodeUnknownBitrate =>
      'Server konvertuje tento súbor, aby neprekročil limit streamovania.';

  @override
  String get playbackInfoNoteOffline => 'Prehráva sa stiahnutá kópia.';

  @override
  String get playbackInfoWhyForced =>
      'Transkódovanie je vynútené v nastaveniach';

  @override
  String get playbackInfoWhyBitrate =>
      'Prenosová rýchlosť presahuje limit streamovania';

  @override
  String get playbackInfoWhyContainer =>
      'Toto zariadenie nedokáže prehrať tento typ súboru';

  @override
  String get playbackInfoWhyVideo =>
      'Toto zariadenie nedokáže prehrať tento formát videa';

  @override
  String get playbackInfoWhyHdr =>
      'Toto zariadenie nedokáže zobraziť tento formát HDR';

  @override
  String get playbackInfoWhyAudio =>
      'Toto zariadenie nedokáže prehrať tento formát zvuku';

  @override
  String get playbackInfoWhySubtitles => 'Titulky sa vypaľujú priamo do videa';

  @override
  String get playbackInfoWhyOther => 'Súbor nebolo možné prehrať priamo';

  @override
  String playbackInfoWhyBitrateLimit(String bitrate, String limit) {
    return '$bitrate presahuje limit streamovania ($limit)';
  }

  @override
  String playbackInfoWhyContainerName(String container) {
    return 'Toto zariadenie nedokáže otvoriť súbory $container';
  }

  @override
  String playbackInfoWhyVideoCodec(String codec) {
    return 'Toto zariadenie nedokáže prehrať video $codec';
  }

  @override
  String playbackInfoWhyVideoProfileUnknown(String codec) {
    return 'Server nedokázal overiť profil $codec tohto streamu.';
  }

  @override
  String playbackInfoWhyVideoProfile(String codec, String profile) {
    return 'Toto zariadenie nedokáže prehrať video $codec $profile';
  }

  @override
  String playbackInfoWhyVideoLevel(String codec, String level) {
    return 'Toto zariadenie nedokáže prehrať video $codec úrovne $level';
  }

  @override
  String playbackInfoWhyVideoBitDepth(int bits) {
    return 'Toto zariadenie nedokáže prehrať $bits-bitové video';
  }

  @override
  String playbackInfoWhyVideoResolution(String resolution) {
    return 'Toto zariadenie nedokáže prehrať video v rozlíšení $resolution';
  }

  @override
  String playbackInfoWhyVideoFrameRate(String fps) {
    return 'Toto zariadenie nedokáže prehrať video s $fps fps';
  }

  @override
  String get playbackInfoWhyInterlaced =>
      'Toto zariadenie nedokáže prehrať prekladané video';

  @override
  String get playbackInfoWhyAnamorphic =>
      'Toto zariadenie nedokáže prehrať anamorfné video';

  @override
  String playbackInfoWhyHdrName(String range) {
    return 'Toto zariadenie nedokáže zobraziť $range';
  }

  @override
  String playbackInfoWhyAudioCodec(String format) {
    return 'Toto zariadenie nedokáže prehrať zvuk $format';
  }

  @override
  String playbackInfoWhyAudioProfile(String fullFormat) {
    return 'Toto zariadenie nedokáže prehrať $fullFormat';
  }

  @override
  String playbackInfoWhyAudioChannels(String channels) {
    return 'Toto zariadenie nedokáže prehrať zvuk $channels';
  }

  @override
  String playbackInfoWhyAudioSampleRate(String rate) {
    return 'Toto zariadenie nedokáže prehrať zvuk s frekvenciou $rate kHz';
  }

  @override
  String playbackInfoWhyAudioBitDepth(int bits) {
    return 'Toto zariadenie nedokáže prehrať $bits-bitový zvuk';
  }

  @override
  String get playbackInfoWhyAudioExternal =>
      'Zvuková stopa sa nachádza v samostatnom súbore';

  @override
  String get playbackInfoWhySecondaryAudio =>
      'Toto zariadenie dokáže prehrať iba prvú zvukovú stopu';

  @override
  String playbackInfoWhySubtitleFormat(String format) {
    return 'Titulky $format sa vypaľujú priamo do videa';
  }

  @override
  String get playbackInfoDroppedFrames => 'Zahodené snímky';

  @override
  String get playFromServer => 'Prehrať zo servera';

  @override
  String get settingsApplePlayerUi => 'Prehrávač videa';

  @override
  String get settingsApplePlayerUiStandard => 'Štandardný';

  @override
  String get settingsApplePlayerUiNative => 'Natívny štýl Apple';

  @override
  String get playerTransportPosition => 'Tlačidlá prehrávania';

  @override
  String get playerTransportPositionDescription =>
      'Zobraziť tlačidlá prehrávania, preskočenia a posunu v strede videa alebo ukotvené v spodnej lište';

  @override
  String get playerTransportOnScreen => 'Na obrazovke';

  @override
  String get playerTransportDocked => 'Ukotvené';

  @override
  String get incompleteRecording => 'Neúplné';

  @override
  String incompleteRecordingMinutes(int recorded, int expected) {
    return '$recorded z $expected min';
  }

  @override
  String completeShowingScheduled(String dateTime) {
    return 'Úplné vysielanie naplánované $dateTime';
  }

  @override
  String completeCopyRecorded(String dateTime) {
    return 'Úplná kópia nahraná $dateTime';
  }

  @override
  String get noCompleteShowingFound => 'Nenašlo sa žiadne úplné vysielanie';

  @override
  String get keepAsComplete => 'Ponechať ako úplné';

  @override
  String get keptAsComplete => 'Označené ako úplné';

  @override
  String get unableToKeepAsComplete => 'Nepodarilo sa označiť ako úplné';

  @override
  String recordPromptTitle(String name) {
    return 'Nahrať $name';
  }

  @override
  String recordPromptStarted(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other:
          'Toto vysielanie sa začalo pred $minutes minútami, takže nahrávka nezachytí začiatok.',
      few:
          'Toto vysielanie sa začalo pred $minutes minútami, takže nahrávka nezachytí začiatok.',
      one: 'Toto vysielanie sa začalo pred 1 minútou, takže nahrávka nezachytí začiatok.',
    );
    return '$_temp0';
  }

  @override
  String get recordPromptAlsoRecordLater =>
      'Chcete nahrať aj budúce vysielanie, aby ste získali úplnú nahrávku?';

  @override
  String get recordPromptSearchLater =>
      'Chcete automaticky nahrať aj budúce vysielanie, len čo sa nájde, aby ste získali úplnú nahrávku?';

  @override
  String get recordPromptNow => 'Teraz';

  @override
  String get recordPromptLater => 'Budúce vysielanie';

  @override
  String recordPromptAired(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes min už odvysielaných',
      few: '$minutes min už odvysielané',
      one: '1 min už odvysielaná',
    );
    return '$_temp0';
  }

  @override
  String get recordPromptUncertainMatch =>
      'Zhoda len podľa názvu a popisu. Skontrolujte, či ide o rovnaký program.';

  @override
  String get recordPromptDescriptionsDiffer =>
      'Popisy sa líšia, takže môže ísť o iný program.';

  @override
  String recordPromptSameEpisode(int season, int episode) {
    return 'Rovnaká epizóda (S$season:E$episode)';
  }

  @override
  String get recordPromptAlreadyScheduled => 'Nahrávanie je už naplánované';

  @override
  String get recordPromptTomorrow => 'zajtra';

  @override
  String get recordNowOnly => 'Nahrať iba teraz';

  @override
  String recordNowAnd(String when) {
    return 'Nahrať teraz aj $when';
  }

  @override
  String get recordNowAndLater => 'Nahrať teraz aj ďalšie vysielanie';

  @override
  String recordOnlyLater(String when) {
    return 'Nahrať iba $when';
  }

  @override
  String get recordLaterShowingOnly => 'Nahrať iba ďalšie vysielanie';

  @override
  String get laterShowingOnlyRequested => 'Ďalšie vysielanie bude nahrané.';

  @override
  String get unableToRequestLaterShowingOnly =>
      'Nepodarilo sa požiadať o ďalšie vysielanie, takže sa nič nenahrá.';

  @override
  String get laterShowingRequested =>
      'Nahrávanie sa spustilo. Nahrá sa aj ďalšie vysielanie.';

  @override
  String get unableToRequestLaterShowing =>
      'Nahrávanie sa spustilo, ale nepodarilo sa požiadať o ďalšie vysielanie.';

  @override
  String get siloCodeSignIn => 'Prihlásiť sa kódom';

  @override
  String siloCodeSignInInstruction(String address) {
    return 'Naskenujte QR kód telefónom alebo otvorte $address na ľubovoľnom prihlásenom zariadení a zadajte tento kód:';
  }

  @override
  String get siloCodeSignInInstructionNoLink =>
      'Zadajte tento kód v Silo na zariadení, na ktorom ste prihlásení:';

  @override
  String get siloCodeSignInOpened =>
      'Kód sa našiel. Schváľte prihlásenie na druhom zariadení.';

  @override
  String get siloCodeSignInDenied => 'Toto prihlásenie bolo zamietnuté.';

  @override
  String get siloCodeSignInNewCode => 'Získať nový kód';

  @override
  String get siloCodeSignInOff =>
      'Prihlasovanie kódom je na tomto serveri vypnuté.';

  @override
  String get siloCodeSignInPasswordChangeRequired =>
      'Tento účet má dočasné heslo. Prihláste sa raz pomocou hesla a zmeňte ho.';

  @override
  String get siloApproveSignIn => 'Schváliť prihlásenie';

  @override
  String get siloApproveSignInHint => 'Kód zobrazený na druhom zariadení';

  @override
  String get siloApproveSignInApprove => 'schváliť';

  @override
  String get siloApproveSignInDone =>
      'Schválené. Druhé zariadenie sa prihlasuje.';

  @override
  String get siloApproveSignInNoRequest =>
      'Na tento kód nečaká žiadne prihlásenie. Skontrolujte ho alebo si na druhom zariadení vyžiadajte nový kód.';

  @override
  String get siloNativeOfferTitle => 'Pripojiť sa k Silo priamo?';

  @override
  String siloNativeOfferMessage(String serverName, String address) {
    return 'Táto adresa je služba kompatibilná s Jellyfinom pre server $serverName. Moonfin sa môže pripojiť k Silo priamo na adrese $address s vlastnými funkciami Silo.';
  }

  @override
  String get siloNativeOfferUse => 'Použiť Silo';

  @override
  String get siloNativeOfferKeep => 'Ponechať Jellyfin';

  @override
  String get siloAppUpdateRequired =>
      'Tento server Silo vyžaduje novšiu verziu aplikácie Moonfin. Ak ho chcete používať, aktualizujte Moonfin.';

  @override
  String get siloServerUpdateRequired =>
      'Tento server Silo je pre túto verziu aplikácie Moonfin príliš starý. Ak ho chcete používať, aktualizujte Silo.';

  @override
  String get siloTooManyAttempts =>
      'Príliš veľa pokusov. Skúste to znova neskôr.';

  @override
  String siloTooManyAttemptsWait(String wait) {
    return 'Príliš veľa pokusov. Skúste to znova o $wait.';
  }

  @override
  String get siloServerBusy =>
      'Server je zaneprázdnený alebo sa ešte spúšťa. Skúste to znova neskôr.';

  @override
  String siloServerBusyWait(String wait) {
    return 'Server je zaneprázdnený alebo sa ešte spúšťa. Skúste to znova o $wait.';
  }

  @override
  String siloWaitSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sekúnd',
      few: '$count sekundy',
      one: '1 sekundu',
    );
    return '$_temp0';
  }

  @override
  String siloWaitMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minút',
      few: '$count minúty',
      one: '1 minútu',
    );
    return '$_temp0';
  }

  @override
  String get siloPlaybackUnavailable =>
      'Prehrávanie nie je na tomto serveri Silo dostupné.';

  @override
  String get siloPlaybackUpdateRequired =>
      'Tento server Silo vyžaduje na prehrávanie novšiu verziu aplikácie Moonfin.';

  @override
  String get siloPlaybackEndedOnServer =>
      'Prehrávanie bolo ukončené na serveri Silo.';

  @override
  String get siloPlaybackStoppedOnServer =>
      'Prehrávanie bolo zastavené na serveri Silo.';

  @override
  String siloPinTitle(String name) {
    return 'PIN pre $name';
  }

  @override
  String get siloPinHint => 'PIN';

  @override
  String get siloPinUnlock => 'Odomknúť';

  @override
  String get siloPinRemember => 'Zapamätať si PIN na tomto zariadení';

  @override
  String get siloPinWrong => 'Tento PIN nie je správny.';

  @override
  String get siloPinLocked =>
      'Príliš veľa nesprávnych kódov PIN. Skúste to znova neskôr.';

  @override
  String siloPinLockedWait(String wait) {
    return 'Príliš veľa nesprávnych kódov PIN. Skúste to znova o $wait.';
  }

  @override
  String get siloPinFailed => 'PIN sa nepodarilo overiť. Skúste to znova.';

  @override
  String trailerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count upútavok',
      few: '$count upútavky',
      one: '1 upútavka',
    );
    return '$_temp0';
  }

  @override
  String trailerNumber(int number) {
    return 'Upútavka $number';
  }

  @override
  String get subtitled => 'S titulkami';

  @override
  String get rommAccount => 'Účet RomM';

  @override
  String get rommAccountIntro =>
      'Prepojte svoj účet RomM, aby ste mohli hrať z vlastnej knižnice RomM a ukladať si pozície v RomM.';

  @override
  String get rommLinkAccount => 'Prepojiť účet RomM';

  @override
  String get rommLinkInstructions =>
      'Prihláste sa do RomM a zadajte tento kód na prepojenie svojho účtu.';

  @override
  String rommLinkScanOrVisit(String url) {
    return 'Naskenujte QR kód telefónom alebo prejdite na $url';
  }

  @override
  String get rommOpen => 'Otvoriť RomM';

  @override
  String get rommWaitingForApproval => 'Čaká sa na schválenie kódu v RomM...';

  @override
  String rommLinkedAs(String username) {
    return 'Prepojené ako $username';
  }

  @override
  String get rommLinked => 'Váš účet RomM je prepojený.';

  @override
  String get rommUnlinkNote =>
      'Odpojením prestane Moonfin používať váš kľúč RomM. Kľúč zostane v RomM, kým ho tam neodstránite zo svojich tokenov API.';

  @override
  String get rommUnlink => 'Odpojiť';

  @override
  String get rommLinkExpired =>
      'Platnosť kódu vypršala skôr, než bol schválený. Ak chcete získať nový, zopakujte prepojenie.';

  @override
  String get rommLinkDenied => 'Prepojenie bolo v RomM zamietnuté.';

  @override
  String get rommUnreachable =>
      'Moonfin sa nepodarilo spojiť s RomM. Skúste to znova o chvíľu.';

  @override
  String get rommNotAvailable => 'Tento server nemá žiadnu knižnicu RomM.';

  @override
  String get rommAccountLoadFailed => 'Nepodarilo sa načítať váš účet RomM.';

  @override
  String get reviews => 'Recenzie';

  @override
  String get detailSectionReviews => 'Recenzie';

  @override
  String spotlightReviewsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count recenzií',
      few: '$count recenzie',
      one: '1 recenzia',
    );
    return '$_temp0';
  }

  @override
  String get readOnTmdb => 'Čítať na TMDB';

  @override
  String get addServerButtonSubtitle =>
      'Podľa adresy alebo pomocou účtu Plex či Emby Connect';

  @override
  String get addServerChooseHow => 'Vyberte spôsob pripojenia.';

  @override
  String get addServerAddressChoice =>
      'Jellyfin, Emby alebo Silo vo vašej sieti alebo online';

  @override
  String get addServerPlexChoice => 'Vyhľadať servery pomocou vášho účtu Plex';

  @override
  String get addServerAddressHelp =>
      'Rovnaká adresa, akú by ste otvorili v prehliadači, vrátane portu.';

  @override
  String get addServerDetectNote =>
      'Funguje pre Jellyfin, Emby aj Silo. Adresa Plex otvorí prihlásenie do Plex.';

  @override
  String addServerChecking(String address) {
    return 'Kontroluje sa $address';
  }

  @override
  String get addServerUnreachableDetail =>
      'Skontrolujte adresu a port a uistite sa, že server beží.';

  @override
  String get addServerFound => 'Server nájdený';

  @override
  String get addServerFoundNote => 'Pokračujte a vyberte, kto sa prihlasuje.';

  @override
  String get addServerUseDifferentAddress => 'Použiť inú adresu';

  @override
  String musicArtistCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count interpretov',
      few: '$count interpreti',
      one: '1 interpret',
    );
    return '$_temp0';
  }

  @override
  String musicSongCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count skladieb',
      few: '$count skladby',
      one: '1 skladba',
    );
    return '$_temp0';
  }

  @override
  String musicPlaylistCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count playlistov',
      few: '$count playlisty',
      one: '1 playlist',
    );
    return '$_temp0';
  }

  @override
  String musicPlayCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count prehratí',
      few: '$count prehratia',
      one: '1 prehratie',
    );
    return '$_temp0';
  }

  @override
  String get allArtists => 'Všetci interpreti';

  @override
  String get libraryZToA => 'Od Z po A';

  @override
  String get musicSortYear => 'Rok';

  @override
  String get musicFilter => 'Filtrovať';

  @override
  String get musicGenreFilterTitle => 'Filtrovať podľa žánru';

  @override
  String get openAlbum => 'Otvoriť album';

  @override
  String get openPlaylist => 'Otvoriť playlist';

  @override
  String get allSongsAToZ => 'Všetky skladby od A po Z';

  @override
  String get musicMix => 'Mix';

  @override
  String get musicMixEverything => 'Všetko';

  @override
  String get musicMixEverythingSubtitle => '300 náhodných skladieb';

  @override
  String get mostPlayed => 'Najhranejšie';

  @override
  String get musicMixMostPlayedSubtitle => 'Vašich top 100';

  @override
  String get musicMixFreshArrivals => 'Čerstvé prírastky';

  @override
  String get musicMixFreshArrivalsSubtitle => '100 najnovších skladieb';

  @override
  String get musicMixRediscover => 'Objavte znova';

  @override
  String get musicMixRediscoverSubtitle =>
      'Obľúbené skladby, ktoré ste v poslednom čase neprehrali';

  @override
  String get musicSortMostAlbums => 'Najviac albumov';

  @override
  String bookSeriesPosition(int index, int total) {
    return 'Kniha $index z $total';
  }

  @override
  String bookFavoriteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count obľúbených',
      few: '$count obľúbené',
      one: '1 obľúbená',
    );
    return '$_temp0';
  }

  @override
  String get bookSortZToA => 'Od Z po A';

  @override
  String get bookSortMostTitles => 'Najviac titulov';

  @override
  String get bookSurpriseMe => 'Prekvapte ma';

  @override
  String get bookShuffleAudiobooks => 'Prehrať audioknihy náhodne';

  @override
  String get bookStartReading => 'Začať čítať';

  @override
  String get bookOtherBooks => 'Ostatné knihy';

  @override
  String get bookDiscoverSearchBooks => 'Hľadať v Open Library';

  @override
  String get bookDiscoverSearchAudiobooks => 'Hľadať v LibriVox';

  @override
  String get bookDiscoverFeatured => 'Odporúčané';

  @override
  String get bookReaderControlsAutoHide =>
      'Ovládacie prvky sa automaticky skrývajú';

  @override
  String get bookReaderControlsStayVisible =>
      'Ovládacie prvky zostávajú viditeľné';

  @override
  String get settingsLivePreview => 'Živý náhľad';

  @override
  String get settingsHide => 'Hide settings';

  @override
  String get settingsShow => 'Show settings';

  @override
  String settingsPreviewShowsOn(String screen) {
    return 'Zobrazuje sa v náhľade $screen';
  }

  @override
  String get settingsPreviewNotShown => 'V náhľade sa nezobrazuje';

  @override
  String settingsPreviewAudioRowsOffInHomeRows(String group, String disabled) {
    return 'Albumy, Interpreti a Zvukové playlisty sú vypnuté. Ak chcete niektorý z nich zobraziť, prejdite do ponuky Riadky, otvorte $group v časti $disabled a zapnite ho.';
  }

  @override
  String settingsPreviewAudioRowsOffInHomeRowsSwitchOff(
    String setting,
    String group,
    String disabled,
  ) {
    return 'Ak chcete na domovskej obrazovke zobraziť Albumy, Interpretov alebo Zvukové playlisty, najprv zapnite $setting. Potom prejdite do ponuky Riadky, otvorte $group v časti $disabled a niektorý z nich zapnite.';
  }

  @override
  String settingsPreviewCollectionsOffInHomeRows(
    String group,
    String disabled,
  ) {
    return 'Riadok Kolekcie je vypnutý. Ak ho chcete zobraziť, prejdite do ponuky Riadky, otvorte $group v časti $disabled a zapnite ho.';
  }

  @override
  String settingsPreviewCollectionsOffInHomeRowsSwitchOff(
    String setting,
    String group,
    String disabled,
  ) {
    return 'Ak chcete na domovskej obrazovke zobraziť riadok Kolekcie, najprv zapnite $setting. Potom prejdite do ponuky Riadky, otvorte $group v časti $disabled a zapnite ho.';
  }

  @override
  String get settingsPreviewRowsOffInKidsMode =>
      'Detský režim tieto riadky na domovskej obrazovke nezobrazuje, takže tieto nastavenia ju nezmenia.';

  @override
  String settingsPreviewNeedsRowInRows(String disabled) {
    return 'Zapnite riadok v ponuke Riadky v časti $disabled';
  }

  @override
  String settingsPreviewNeedsSwitchAndRow(String setting) {
    return 'Zapnite $setting a potom zapnite riadok v ponuke Riadky';
  }

  @override
  String get settingsPreviewKeptOffByKidsMode =>
      'Detský režim toto na domovskej obrazovke nezobrazuje';

  @override
  String get settingsPreviewAudioRowsEmpty =>
      'Nie je k dispozícii žiadna hudba na zobrazenie, takže domovská obrazovka tieto riadky vynecháva.';

  @override
  String get settingsPreviewRowsEmpty =>
      'V týchto riadkoch nie je čo zobraziť, takže domovská obrazovka ich vynecháva.';

  @override
  String get settingsPreviewCollectionsEmpty =>
      'Nie sú k dispozícii žiadne kolekcie na zobrazenie, takže domovská obrazovka tento riadok vynecháva.';

  @override
  String get settingsPreviewShowEpisodesNote =>
      'Toto mení iba riadky pre jednotlivú kolekciu pridanú v ponuke Riadky. Riadok Kolekcie vyzerá rovnako.';

  @override
  String get settingsPreviewSaved => 'Uložené';

  @override
  String get smartSearch => 'Inteligentné vyhľadávanie';

  @override
  String smartSearchOnSeerr(String seerr) {
    return 'Inteligentné vyhľadávanie v $seerr';
  }

  @override
  String get calendar => 'Kalendár';

  @override
  String get showCalendarButton => 'Zobraziť tlačidlo Kalendár';

  @override
  String get showCalendarButtonSubtitle =>
      'Zobraziť kalendár nadchádzajúcich epizód a filmov na navigačnom paneli';

  @override
  String get calendarFullCalendar => 'Celý kalendár';

  @override
  String get calendarUpcoming => 'Nadchádzajúce';

  @override
  String get calendarRecentlyAired => 'Nedávno odvysielané';

  @override
  String get calendarRemindMe => 'Pripomenúť';

  @override
  String get calendarReminderSet => 'Pripomienka nastavená';

  @override
  String get calendarReminderFailed => 'Nepodarilo sa uložiť pripomienku';

  @override
  String get calendarReadyToWatch => 'Pripravené na sledovanie';

  @override
  String get calendarComingUpThisWeek => 'Nadchádzajúce tento týždeň';

  @override
  String get calendarNothingUpcoming => 'Nič nie je naplánované';

  @override
  String get calendarNothingRecent => 'Nedávno nebolo nič odvysielané';

  @override
  String get calendarEmptyDay => 'V tento deň nič nie je';

  @override
  String get calendarStartsIn => 'Začína o';

  @override
  String get calendarUnitDays => 'dní';

  @override
  String get calendarUnitHours => 'hod';

  @override
  String get calendarUnitMinutes => 'min';

  @override
  String calendarDayAtTime(String day, String time) {
    return '$day o $time';
  }

  @override
  String get calendarAllDay => 'Celý deň';

  @override
  String get calendarBadgeSeriesPremiere => 'Premiéra seriálu';

  @override
  String get calendarBadgeSeasonPremiere => 'Nová séria';

  @override
  String get calendarBadgeSeasonFinale => 'Finále';

  @override
  String get calendarBadgeMidseasonFinale => 'Polosezónne finále';

  @override
  String get calendarBadgeSeriesFinale => 'Finále seriálu';

  @override
  String get calendarBadgeNew => 'NOVÉ';

  @override
  String get calendarStatusInLibrary => 'V knižnici';

  @override
  String get calendarNotMonitored => 'Nesledované';

  @override
  String get calendarMovieDetails => 'Podrobnosti o filme';

  @override
  String get calendarProblemAdminsOnly =>
      'Kalendár je na tomto serveri obmedzený len pre správcov.';

  @override
  String get calendarProblemNeedsSeerr =>
      'Pred načítaním kalendára sa správca musí prihlásiť do služby Seerr v aplikácii Moonfin.';

  @override
  String get calendarProblemNotConfigured =>
      'Zatiaľ nie je prepojený žiadny server Sonarr ani Radarr.';

  @override
  String get calendarProblemFailed => 'Kalendár sa nepodarilo načítať.';

  @override
  String get calendarSettingsSubtitle => 'Štýl, filtre a akcie pre kalendár';

  @override
  String get calendarSettingsView => 'Zobraziť';

  @override
  String get calendarSettingsStyle => 'Štýl kalendára';

  @override
  String get calendarSettingsStyleDescription =>
      'Čo otvorí tlačidlo Kalendár. Celý mesiac je v oboch prípadoch na dosah jedného tlačidla.';

  @override
  String get calendarSettingsStyleAgenda => 'Agenda';

  @override
  String get calendarSettingsStyleCountdown => 'Odpočítavanie';

  @override
  String get calendarSettingsWeekStart => 'Prvý deň týždňa';

  @override
  String get calendarSettingsWhatShows => 'Čo zobrazovať';

  @override
  String get calendarSettingsScope => 'Zobraziť';

  @override
  String get calendarSettingsScopeDescription =>
      'Moje seriály zobrazuje len seriály, ktoré ste si pridali do obľúbených alebo začali sledovať';

  @override
  String get calendarSettingsScopeEverything => 'Všetko';

  @override
  String get calendarSettingsScopeMyShows => 'Moje seriály';

  @override
  String get calendarSettingsUnmonitored => 'Zahrnúť nesledované';

  @override
  String get calendarSettingsUnmonitoredSubtitle =>
      'Zobraziť aj epizódy a filmy, ktoré Sonarr a Radarr nemajú nastavené na sťahovanie';

  @override
  String get calendarSettingsSpecials => 'Špeciálne ponuky';

  @override
  String get calendarSettingsSpecialsSubtitle =>
      'Epizódy 0. série, ako sú bonusy a sviatočné špeciály';

  @override
  String get calendarSettingsBadges => 'Štítky premiér a finále';

  @override
  String get calendarSettingsBadgesSubtitle =>
      'Označiť premiéry, finále a nové série';

  @override
  String get calendarSettingsColorBy => 'Farba podľa';

  @override
  String get calendarSettingsColorByDescription =>
      'Typ odlišuje epizódy od filmov. Stav zobrazuje, čo je vo vašej knižnici, čo sa chystá alebo čo chýba.';

  @override
  String get calendarSettingsColorByType => 'Typ';

  @override
  String get calendarSettingsImageType => 'Obrázok karty';

  @override
  String get calendarSettingsImageTypeDescription =>
      'Grafika v riadkoch Odpočítavania';

  @override
  String get calendarSettingsSpoilerSafe => 'Ochrana pred spoilermi';

  @override
  String get calendarSettingsSpoilerSafeSubtitle =>
      'Skryť názvy a zábery epizód pri seriáloch, ktoré ste ešte nedopozerali';

  @override
  String get calendarSettingsActions => 'Akcie';

  @override
  String get calendarSettingsSelectAction => 'Výber položky';

  @override
  String get calendarSettingsSelectActionDescription =>
      'Čo urobí stlačenie OK alebo klepnutie na položku, ktorá už je vo vašej knižnici';

  @override
  String get calendarSettingsSelectDetails => 'Otvoriť podrobnosti';

  @override
  String get calendarSettingsSelectPlay => 'Prehrať, ak je v knižnici';

  @override
  String get calendarSettingsRequestButton => 'Tlačidlo požiadavky';

  @override
  String get calendarSettingsRequestButtonSubtitle =>
      'Zobraziť tlačidlo požiadavky Seerr pri chýbajúcich filmoch a sériách';

  @override
  String get calendarSettingsReminders => 'Pripomienky';

  @override
  String get calendarSettingsRemindersSubtitle =>
      'Zobraziť tlačidlo Pripomenúť, ktoré odošle upozornenie, keď sa titul objaví vo vašej knižnici';

  @override
  String get calendarRowSeeAll => 'Karta Zobraziť všetko';

  @override
  String get calendarRowSeeAllSubtitle =>
      'Ukončiť riadky s nadchádzajúcim obsahom kartou na otvorenie kalendára';

  @override
  String get showNextAirDate => 'Dátum ďalšieho vysielania na konci';

  @override
  String get showNextAirDateSubtitle =>
      'Keď ďalšia epizóda ešte nie je vo vašej knižnici, karta na konci epizódy zobrazí dátum jej vysielania';

  @override
  String get afterHoursTitle => 'After Hours';

  @override
  String get afterHoursUnlocked => 'After Hours odomknuté';

  @override
  String afterHoursPressesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ešte $count stlačení',
      few: 'Ešte $count stlačenia',
      one: 'Ešte 1 stlačenie',
    );
    return '$_temp0';
  }

  @override
  String afterHoursTapsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ešte $count ťuknutí',
      few: 'Ešte $count ťuknutia',
      one: 'Ešte 1 ťuknutie',
    );
    return '$_temp0';
  }

  @override
  String get afterHoursPlay => 'Prehrať';

  @override
  String get afterHoursLeaderboards => 'Rebríčky';

  @override
  String get afterHoursTop3 => 'Top 3';

  @override
  String afterHoursScoresFrom(String server) {
    return 'Skóre zo servera $server';
  }

  @override
  String get afterHoursScoresOnDevice => 'Skóre v tomto zariadení';

  @override
  String get afterHoursGameOver => 'Koniec hry';

  @override
  String afterHoursNewRank(int rank) {
    return 'Nové $rank. miesto v rebríčku';
  }

  @override
  String get afterHoursPlayAgain => 'Hrať znova';

  @override
  String get afterHoursBackToArcade => 'Späť do arkády';

  @override
  String get afterHoursArcade => 'Arkáda';

  @override
  String get afterHoursLandscapeNote => 'Počas hrania sa otočí na šírku';

  @override
  String get afterHoursTouch => 'Dotyk';

  @override
  String get afterHoursNewTag => 'NOVÉ';

  @override
  String get afterHoursNoScores => 'Zatiaľ žiadne skóre';

  @override
  String get afterHoursPerfect => 'PERFEKTNÉ';

  @override
  String get afterHoursBoxSet => 'KOLEKCIA';

  @override
  String get afterHoursBufferRun => 'Bufferový beh';

  @override
  String get afterHoursBufferRunGenre =>
      'Nekonečná behačka s prevrátením gravitácie';

  @override
  String get afterHoursBufferRunPitch =>
      'Bežec z načítavacej obrazovky má konečne kam utekať. Dvojitý skok prevráti gravitáciu a presunie ho na strop.';

  @override
  String get afterHoursBufferRunRemote =>
      'OK: skok, vo vzduchu prevrátenie. Nadol: sklz. Na strope sa Hore a Nadol vymenia.';

  @override
  String get afterHoursBufferRunTouch =>
      'Ťuknutím skočíte, vo vzduchu sa prevrátite. Potiahnutím k strane behu sa skĺznete.';

  @override
  String get afterHoursFastForward => 'Rýchly posun';

  @override
  String get afterHoursFastForwardGenre => 'Trojprúdová behačka';

  @override
  String get afterHoursFastForwardPitch =>
      'Šprint tromi uličkami kinohaly. Nízke prekážky preskočte a pamätajte, že vozíky s pukancami nikomu neuhnú.';

  @override
  String get afterHoursFastForwardRemote =>
      'Hore a Nadol menia pruhy. OK: skok.';

  @override
  String get afterHoursFastForwardTouch =>
      'Potiahnutím hore alebo dole zmeníte pruh. Ťuknutím skočíte.';

  @override
  String get afterHoursCableCrawl => 'Káblový plaz';

  @override
  String get afterHoursCableCrawlGenre => 'Plazenie po mriežke';

  @override
  String get afterHoursCableCrawlPitch =>
      'Veďte HDMI kábel za TV skrinkou a zapojte sa do signálu. Každá palička ho predĺži.';

  @override
  String get afterHoursCableCrawlRemote =>
      'Šípky menia smer. Kábel sa nikdy nezastaví.';

  @override
  String get afterHoursCableCrawlTouch => 'Potiahnutím zmeníte smer.';

  @override
  String get afterHoursCaseStack => 'Veža z obalov';

  @override
  String get afterHoursCaseStackGenre => 'Skladanie jedným tlačidlom';

  @override
  String get afterHoursCaseStackPitch =>
      'Postavte vežu z Blu-ray obalov až po vrch police – každý je titulom z vašej knižnice. Čo prečnieva cez okraj, to sa odreže, preto ukladajte presne.';

  @override
  String get afterHoursCaseStackRemote => 'OK pustí obal.';

  @override
  String get afterHoursCaseStackTouch => 'Ťuknutím kamkoľvek pustíte obal.';

  @override
  String get afterHoursPixelPurge => 'Očista pixelov';

  @override
  String get afterHoursPixelPurgeGenre => 'Odrážadlo blokov';

  @override
  String get afterHoursPixelPurgePitch =>
      'Zlé kódovanie zanechalo obraz plný štvorčekových artefaktov, ktoré každú sekundu klesajú nižšie. Odrážajte tlačidlo prehrávania od posuvníka a vyčistite ich skôr, než k nemu dorazia.';

  @override
  String get afterHoursPixelPurgeRemote =>
      'Vľavo a Vpravo posúvajú posuvník. Loptička sa spustí sama.';

  @override
  String get afterHoursPixelPurgeTouch => 'Ťahaním posúvate posuvník.';

  @override
  String get afterHoursHowToPlay => 'Ako hrať';

  @override
  String get afterHoursStart => 'Začiatok';

  @override
  String get afterHoursBackToGame => 'Späť do hry';

  @override
  String get afterHoursEnemies => 'Nepriatelia';

  @override
  String get afterHoursObstacles => 'Prekážky';

  @override
  String get afterHoursPowerups => 'Vylepšenia';

  @override
  String get afterHoursCastShieldLine => 'Štít, ktorý zachytí jeden zásah.';

  @override
  String get afterHoursCastPointsLine => '25 bodov za kus.';

  @override
  String get afterHoursCastLagBat => 'Lagový netopier';

  @override
  String get afterHoursCastLagBatLine =>
      'Prilieta vo výške hlavy. Podkĺznite ho.';

  @override
  String get afterHoursCastGremlin => 'Šumový škriatok';

  @override
  String get afterHoursCastGremlinLine =>
      'Skáče po zemi alebo strope oproti vám. Preskočte ho.';

  @override
  String get afterHoursCastCable => 'Zvitok kábla';

  @override
  String get afterHoursCastCableLine =>
      'Nízko na zemi alebo na strope. Preskočte ho.';

  @override
  String get afterHoursCastBanner => 'Pútač načítania';

  @override
  String get afterHoursCastBannerLine =>
      'Podkĺznite pútač. Jeho tyč na druhej strane je stena.';

  @override
  String get afterHoursCastSkipIntro => 'Preskočiť intro';

  @override
  String get afterHoursCastSkipIntroLine =>
      'Tri sekundy výpadu, ktorý rozbije všetko.';

  @override
  String get afterHoursCastPopcorn => 'Pukance';

  @override
  String get afterHoursCastRollingReel => 'Voľná cievka';

  @override
  String get afterHoursCastRollingReelLine =>
      'Kotúľa sa pruhom rýchlejšie než vy. Preskočte ju.';

  @override
  String get afterHoursCastUsher => 'Uvádzač';

  @override
  String get afterHoursCastUsherLine => 'Kráča oproti vám a raz zmení pruh.';

  @override
  String get afterHoursCastVelvetRope => 'Zamatové lano';

  @override
  String get afterHoursCastVelvetRopeLine =>
      'Nízke. Preskočte ho alebo zmeňte pruh.';

  @override
  String get afterHoursCastPopcornCart => 'Vozík s pukancami';

  @override
  String get afterHoursCastPopcornCartLine =>
      'Príliš vysoký na preskočenie. Zmeňte pruh.';

  @override
  String get afterHoursCastFrontRowPass => 'Vstup do prvého radu';

  @override
  String get afterHoursCastMagnet => 'Magnet';

  @override
  String get afterHoursCastMagnetLine =>
      'Osem sekúnd priťahuje lístky zo všetkých pruhov.';

  @override
  String get afterHoursCastTicket => 'Lístok';

  @override
  String get afterHoursCastBug => 'Rušiaci chrobák';

  @override
  String get afterHoursCastBugLine => 'Blúdi náhodne.';

  @override
  String get afterHoursCastTangle => 'Zamotaný kábel';

  @override
  String get afterHoursCastTangleLine => 'Pomaly prenasleduje váš konektor.';

  @override
  String get afterHoursCastStatic => 'Statické';

  @override
  String get afterHoursCastStaticLine =>
      'Mŕtve pole. Jedno pribudne pri každom treťom signáli.';

  @override
  String get afterHoursCastBrick => 'Napájací zdroj';

  @override
  String get afterHoursCastBrickLine => 'Blok 2 × 2 pri každom piatom signáli.';

  @override
  String get afterHoursCastGhost => 'Duch';

  @override
  String get afterHoursCastGhostLine =>
      'Päť sekúnd prechádzate cez všetko okrem okraja.';

  @override
  String get afterHoursCastSnip => 'Strih';

  @override
  String get afterHoursCastSnipLine =>
      'Prestrihne kábel na polovicu za bonusové body.';

  @override
  String get afterHoursCastSignal => 'Signál';

  @override
  String get afterHoursCastSignalLine => 'Body a dva ďalšie dieliky.';

  @override
  String get afterHoursCastShelfCat => 'Mačka z police';

  @override
  String get afterHoursCastShelfCatLine =>
      'Udrie do prichádzajúceho obalu, takže sa kĺže rýchlejšie.';

  @override
  String get afterHoursCastBluCase => 'Blu-ray obal';

  @override
  String get afterHoursCastBluCaseLine =>
      'Titul z vašej knižnice. Prečnievajúca časť sa odreže.';

  @override
  String get afterHoursCastSteelbook => 'Steelbook';

  @override
  String get afterHoursCastSteelbookLine =>
      'Každý desiaty obal. Kĺže sa oveľa rýchlejšie.';

  @override
  String get afterHoursCastPerfect => 'Presný dopad';

  @override
  String get afterHoursCastPerfectLine =>
      'Položte ho presne a veža sa trochu rozšíri.';

  @override
  String get afterHoursCastBoxSet => 'Kolekcia';

  @override
  String get afterHoursCastBoxSetLine =>
      'Tri presné dopady po sebe ju výrazne rozšíria.';

  @override
  String get afterHoursCastDeadPixel => 'Mŕtvy pixel';

  @override
  String get afterHoursCastDeadPixelLine =>
      'Padá z vyčistených blokov. Chytenie zúži posuvník.';

  @override
  String get afterHoursCastMacroblock => 'Makroblok';

  @override
  String get afterHoursCastMacroblockLine => 'Odstráni sa jedným zásahom.';

  @override
  String get afterHoursCastKeyframe => 'Kľúčová snímka';

  @override
  String get afterHoursCastKeyframeLine =>
      'Vydrží tri zásahy a vypadne z nej vylepšenie.';

  @override
  String get afterHoursCastHdrLine =>
      'Dvojnásobne široký posuvník na osem sekúnd.';

  @override
  String get afterHoursCastBufferNet => 'Medzipamäť';

  @override
  String get afterHoursCastBufferNetLine =>
      'Sieť pod posuvníkom, ktorá zachráni jedno minutie.';

  @override
  String get afterHoursBufferRunCardTouch =>
      'Ťuknutím skočíte, opäť vo vzduchu zmeníte stranu. Potiahnutím k strane sa skĺznete.';

  @override
  String get afterHoursPixelPurgeCardRemote =>
      'Tlačidlá doľava a doprava posúvajú posuvník.';

  @override
  String get remoteMediaNotificationTitle =>
      'Oznámenie o vzdialenom prehrávaní';

  @override
  String get remoteMediaNotificationSubtitle =>
      'Zobraziť systémové ovládanie médií pri sledovaní na inom zariadení';

  @override
  String get remoteActivityWatching => 'Sledovanie v aplikácii Moonfin';

  @override
  String get remoteActivityListening => 'Počúvanie v aplikácii Moonfin';

  @override
  String get clickpadSeeking => 'Povoliť posúvanie klikacím poľom';

  @override
  String get clickpadSeekingDescription =>
      'Kedy môžu tlačidlá Doľava, Doprava a potiahnutia po dotykovej ploche posúvať video. Inak prvá akcia len zobrazí ovládanie.';

  @override
  String get clickpadSeekingControlsVisible => 'Keď je zobrazené ovládanie';

  @override
  String get clickpadSeekingPausedOnly => 'Len pri pozastavení';

  @override
  String get topNavbarStyle => 'Štýl hornej lišty';

  @override
  String get topNavbarStyleClassic => 'Klasický';

  @override
  String get topNavbarStyleTabline => 'Línia';

  @override
  String get topNavbarStyleAtlas => 'Atlas';

  @override
  String get topNavbarStyleClassicHint => 'Štandardná lišta';

  @override
  String get topNavbarStyleTablineHint =>
      'Textové karty s podčiarknutím, bez výplne';

  @override
  String get topNavbarStyleAtlasHint =>
      'Karty otvárajú panel so skratkami a grafikou';

  @override
  String get sidebarStyle => 'Štýl bočného panela';

  @override
  String get sidebarStyleClassic => 'Klasický';

  @override
  String get sidebarStyleReel => 'Kotúč';

  @override
  String get sidebarStyleMosaic => 'Mozaika';

  @override
  String get sidebarStyleClassicHint => 'Štandardný bočný panel';

  @override
  String get sidebarStyleReelHint => 'Koleso, ktoré sa otáča medzi sekciami';

  @override
  String get sidebarStyleMosaicHint => 'Panel dlaždíc s grafikou knižníc';

  @override
  String navContinueIn(String section) {
    return 'Pokračovať v sekcii $section';
  }

  @override
  String navFeatured(String title) {
    return 'Odporúčané: $title';
  }

  @override
  String get navOpenMenu => 'Otvoriť ponuku';

  @override
  String get navReelSwipeHint =>
      'Potiahnutím otočte, ťuknutím na stred otvorte';

  @override
  String siloSectionBecauseYouEnjoy(String genres) {
    return 'Pretože máte radi $genres';
  }

  @override
  String get siloSectionBecauseYouWatched => 'Pretože ste sledovali';

  @override
  String siloSectionBecauseYouWatchedTitle(String title) {
    return 'Pretože ste sledovali $title';
  }

  @override
  String get siloSectionForYou => 'Pre vás';

  @override
  String get siloSectionHiddenGems => 'Skryté klenoty';

  @override
  String get siloSectionHighlyRatedInLibrary =>
      'Vysoko hodnotené vo vašej knižnici';

  @override
  String get siloSectionNextInYourSeries => 'Ďalšie vo vašich sériách';

  @override
  String get siloSectionPickedFromYourHistory => 'Vybrané z vašej histórie';

  @override
  String get siloSectionPopularOnServer => 'Populárne na tomto serveri';

  @override
  String get siloSectionProfilesLikeYouEnjoyed => 'Páčilo sa podobným profilom';

  @override
  String get siloSectionRandomPicks => 'Náhodný výber';

  @override
  String get siloSectionRecentlyAddedAudiobooks => 'Nedávno pridané audioknihy';

  @override
  String get siloSectionRecentlyAddedEbooks => 'Nedávno pridané e-knihy';

  @override
  String siloSectionRecentlyAddedIn(String library) {
    return 'Nedávno pridané v knižnici $library';
  }

  @override
  String get siloSectionRecentlyAddedManga => 'Nedávno pridaná manga';

  @override
  String get siloSectionRecentlyAddedMovies => 'Nedávno pridané filmy';

  @override
  String get siloSectionRecentlyAddedTv => 'Nedávno pridané seriály';

  @override
  String get siloSectionRecentlyReleasedAudiobooks =>
      'Nedávno vydané audioknihy';

  @override
  String get siloSectionRecentlyReleasedEbooks => 'Nedávno vydané e-knihy';

  @override
  String siloSectionRecentlyReleasedEpisodesIn(String library) {
    return 'Nedávno vydané epizódy v knižnici $library';
  }

  @override
  String siloSectionRecentlyReleasedIn(String library) {
    return 'Nedávno vydané v knižnici $library';
  }

  @override
  String get siloSectionRecentlyReleasedManga => 'Nedávno vydaná manga';

  @override
  String get siloSectionRecentlyReleasedMovies => 'Nedávno vydané filmy';

  @override
  String get siloSectionRecommendedForYou => 'Odporúčané pre vás';

  @override
  String get siloSectionReturningShows => 'Pokračujúce seriály';

  @override
  String get siloSectionSeasonalChristmasClassics => 'Vianočná klasika';

  @override
  String get siloSectionSeasonalChristmasComedies => 'Vianočné komédie';

  @override
  String get siloSectionSeasonalChristmasFamily => 'Rodinné Vianoce';

  @override
  String get siloSectionSeasonalChristmasFavorites => 'Obľúbené vianočné';

  @override
  String get siloSectionSeasonalChristmasHallmark => 'Vianočné filmy Hallmark';

  @override
  String get siloSectionSeasonalChristmasRomcoms =>
      'Vianočné romantické komédie';

  @override
  String get siloSectionSeasonalEasterFaith => 'Veľkonočné príbehy';

  @override
  String get siloSectionSeasonalEasterFamily => 'Veľkonočné filmy';

  @override
  String get siloSectionSeasonalFamilyMovieNightFavorites =>
      'Obľúbené pre celú rodinu';

  @override
  String get siloSectionSeasonalFamilyMovieNight => 'Rodinný filmový večer';

  @override
  String get siloSectionSeasonalHalloweenAnimated => 'Animovaný Halloween';

  @override
  String get siloSectionSeasonalHalloweenFamily => 'Rodinný Halloween';

  @override
  String get siloSectionSeasonalHalloweenFavorites => 'Obľúbené na Halloween';

  @override
  String get siloSectionSeasonalHalloweenHorror => 'Halloweenske horory';

  @override
  String get siloSectionSeasonalHalloweenTv => 'Halloweenske seriály';

  @override
  String get siloSectionSeasonalNewYearFavorites => 'Novoročné filmy';

  @override
  String get siloSectionSeasonalSaturdayMorningCartoons =>
      'Sobotné ranné rozprávky';

  @override
  String get siloSectionSeasonalSaturdayMorningModern =>
      'Obľúbené na sobotné ráno';

  @override
  String get siloSectionSeasonalSaturdayMorningNineties =>
      'Sobotné rána 90. rokov';

  @override
  String get siloSectionSeasonalStPatricksIrishFilm => 'Írske filmy';

  @override
  String get siloSectionSeasonalStPatricksIrishTv => 'Írske seriály';

  @override
  String get siloSectionSeasonalSummerBlockbusters => 'Letné trháky';

  @override
  String get siloSectionSeasonalSummerClassicSummer => 'Klasické letné filmy';

  @override
  String get siloSectionSeasonalSummerNostalgia => 'Letná nostalgia';

  @override
  String get siloSectionSeasonalThanksgivingFavorites =>
      'Filmy na Deň vďakyvzdania';

  @override
  String get siloSectionSeasonalThanksgivingFeelGood =>
      'Obľúbené pre dobrú náladu';

  @override
  String get siloSectionSeasonalValentinesFavorites => 'Obľúbené na Valentína';

  @override
  String get siloSectionSeasonalValentinesLoveStories =>
      'Klasické ľúbostné príbehy';

  @override
  String get siloSectionSeasonalValentinesRomanticDramas => 'Romantické drámy';

  @override
  String get siloSectionSeasonalValentinesRomcoms =>
      'Valentínske romantické komédie';

  @override
  String get siloSectionSeasonalPicks => 'Sezónny výber';

  @override
  String siloSectionTopGenre(String genre) {
    return 'Top $genre';
  }

  @override
  String get siloSectionTopPicksToday => 'Najlepšie tipy na dnes';

  @override
  String get siloSectionTopRated => 'Najlepšie hodnotené';

  @override
  String get siloSectionTopRatedMovies => 'Najlepšie hodnotené filmy';

  @override
  String get siloSectionTopRatedTv => 'Najlepšie hodnotené seriály';

  @override
  String get siloSectionTrendingOnServer => 'Trendy na serveri';

  @override
  String get siloSectionTrendingThisWeek => 'Trendy tohto týždňa';

  @override
  String get recordingsScopeMine => 'Moje';

  @override
  String get recordingsScopeEveryone => 'Všetky';

  @override
  String get myRecordings => 'Moje nahrávky';

  @override
  String get myRecordingsEmpty =>
      'Nahrávky, ktoré naplánujete, sa zobrazia tu.';

  @override
  String get addToMyRecordings => 'Pridať do Mojich nahrávok';

  @override
  String get addedToMyRecordings => 'Pridané do Mojich nahrávok';

  @override
  String get addSeriesToMyRecordings => 'Pridať seriál do Mojich nahrávok';

  @override
  String ownerRecordingOne(String name) {
    return '$name toto nahráva';
  }

  @override
  String ownerRecordingTwo(String first, String second) {
    return '$first a $second toto nahrávajú';
  }

  @override
  String ownerRecordingMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ďalších používateľov toto nahráva',
      few: '$count ďalší používatelia toto nahrávajú',
      one: '1 ďalší používateľ toto nahráva',
    );
    return '$_temp0';
  }

  @override
  String ownerWaitingOne(String name) {
    return '$name na toto tiež čaká';
  }

  @override
  String ownerWaitingTwo(String first, String second) {
    return '$first a $second na toto tiež čakajú';
  }

  @override
  String ownerWaitingMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ďalších používateľov na toto tiež čaká',
      few: '$count ďalší používatelia na toto tiež čakajú',
      one: '1 ďalší používateľ na toto tiež čaká',
    );
    return '$_temp0';
  }

  @override
  String sharedCancelOne(String name) {
    return '$name má toto tiež v Mojich nahrávkach. Zrušením sa nahrávanie zastaví pre všetkých.';
  }

  @override
  String sharedCancelTwo(String first, String second) {
    return '$first a $second majú toto tiež v Mojich nahrávkach. Zrušením sa nahrávanie zastaví pre všetkých.';
  }

  @override
  String sharedCancelMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count ďalších používateľov má toto tiež v Mojich nahrávkach. Zrušením sa nahrávanie zastaví pre všetkých.',
      few:
          '$count ďalší používatelia majú toto tiež v Mojich nahrávkach. Zrušením sa nahrávanie zastaví pre všetkých.',
      one: '1 ďalší používateľ má toto tiež v Mojich nahrávkach. Zrušením sa nahrávanie zastaví pre všetkých.',
    );
    return '$_temp0';
  }

  @override
  String sharedDeleteOne(String name) {
    return '$name má toto tiež v Mojich nahrávkach. Odstránením sa nahrávka vymaže pre všetkých.';
  }

  @override
  String sharedDeleteTwo(String first, String second) {
    return '$first a $second majú toto tiež v Mojich nahrávkach. Odstránením sa nahrávka vymaže pre všetkých.';
  }

  @override
  String sharedDeleteMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count ďalších používateľov má toto tiež v Mojich nahrávkach. Odstránením sa nahrávka vymaže pre všetkých.',
      few:
          '$count ďalší používatelia majú toto tiež v Mojich nahrávkach. Odstránením sa nahrávka vymaže pre všetkých.',
      one: '1 ďalší používateľ má toto tiež v Mojich nahrávkach. Odstránením sa nahrávka vymaže pre všetkých.',
    );
    return '$_temp0';
  }

  @override
  String get sharedKeep => 'Udržujte';

  @override
  String get sharedCancelForEveryone => 'Zrušiť pre všetkých';

  @override
  String get sharedDeleteForEveryone => 'Odstrániť pre všetkých';

  @override
  String get sharedSeriesChange =>
      'Tento seriál nahrávajú aj ďalší používatelia. Zmeny budú platiť pre všetkých.';

  @override
  String get sharedKeepAsIs => 'Ponechať bez zmeny';

  @override
  String get sharedChangeForEveryone => 'Zmeniť pre všetkých';

  @override
  String get showOriginalTitle => 'Zobraziť pôvodný názov';

  @override
  String get showOriginalTitleDetailsDescription =>
      'Zobraziť pôvodný názov na stránke s podrobnosťami, ak sa líši od lokalizovaného názvu';

  @override
  String get showOriginalTitleLibraryDescription =>
      'Zobraziť pôvodný názov pri položkách v knižnici, ak sa líši od lokalizovaného názvu';

  @override
  String get originalTitleModeOff => 'Vypnuté';

  @override
  String get originalTitleModeReplace => 'Zobraziť pôvodný názov';

  @override
  String get originalTitleModeSubtitle => 'Zobraziť ako podnadpis';

  @override
  String get originalTitleModeParentheses => 'Zobraziť v zátvorkách';

  @override
  String get readerLayoutSingle => 'Jedna strana';

  @override
  String get readerLayoutTwoPage => 'Dvojstrana';

  @override
  String get readerLayoutVertical => 'Vertikálne';

  @override
  String get readerRightToLeft => 'Sprava doľava (manga)';

  @override
  String get readerLeftToRight => 'Zľava doprava';

  @override
  String get readerThumbnails => 'Miniatúry';

  @override
  String get readerHighlight => 'Zvýrazniť';

  @override
  String get readerHighlightSaved => 'Zvýraznenie uložené';

  @override
  String get readerTextSelected => 'Vybraný text';

  @override
  String get readerSearchInDocument => 'Hľadať v dokumente';

  @override
  String get readerContents => 'Obsah';

  @override
  String get readerHighlights => 'Zvýraznenia';

  @override
  String get readerNoHighlights => 'Zatiaľ žiadne zvýraznenia';

  @override
  String get readerSettings => 'Nastavenia čítania';

  @override
  String get readerThemeOriginal => 'Originál';

  @override
  String get readerThemePaper => 'Papier';

  @override
  String get readerThemeQuiet => 'Tlmený';

  @override
  String get readerThemeCalm => 'Pokojný';

  @override
  String get readerThemeNight => 'Noc';

  @override
  String get readerFontSystem => 'Systémové';

  @override
  String get readerFontSerif => 'Pätkové';

  @override
  String get readerFontSans => 'Bezpätkové';

  @override
  String get readerFontMono => 'Mono';

  @override
  String get readerJustify => 'Zarovnať do bloku';

  @override
  String get readerBold => 'Tučné';

  @override
  String get readerScroll => 'Posúvanie';

  @override
  String get readerInvertColors => 'Invertovať farby';

  @override
  String get readerMarkRead => 'Označiť ako prečítané';

  @override
  String get readerReload => 'Znova načítať';

  @override
  String get readerFontBook => 'Kniha';

  @override
  String get readerLinkFailed => 'Tento odkaz sa nepodarilo otvoriť';

  @override
  String get readerFitPage => 'Prispôsobiť strane';

  @override
  String get readerFitWidth => 'Prispôsobiť šírke';

  @override
  String get readerFitHeight => 'Prispôsobiť výške';

  @override
  String get readerZoom => 'Priblížiť';

  @override
  String get readerReadNextIssue => 'Čítať ďalšie číslo';

  @override
  String get readerPdfWrongPassword => 'Zadané heslo toto PDF neotvorí';

  @override
  String get shufflePickBadge => 'POMÔŽTE MI VYBRAŤ';

  @override
  String shufflePickProgress(int current, int total) {
    return 'Otázka $current z $total';
  }

  @override
  String shufflePickProgressShort(int current, int total) {
    return '$current z $total';
  }

  @override
  String get shufflePickYourAnswers => 'VAŠE ODPOVEDE';

  @override
  String get shufflePickChange => 'Zmeniť';

  @override
  String shufflePickQuestionCaption(int number) {
    return 'OTÁZKA $number';
  }

  @override
  String get shufflePickTypeTitle => 'Film alebo seriál?';

  @override
  String get shufflePickTypeSub =>
      'Vyberte si jedno alebo nechajte výber otvorený.';

  @override
  String get shufflePickMovie => 'Film';

  @override
  String get shufflePickShow => 'Seriál';

  @override
  String get shufflePickEither => 'Čokoľvek';

  @override
  String get shufflePickAnythingGoes => 'Všetko prichádza do úvahy';

  @override
  String get shufflePickMovieOrShow => 'Film alebo seriál';

  @override
  String shufflePickMovieCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString filmov',
      few: '$countString filmy',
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
      other: '$countString seriálov',
      few: '$countString seriály',
      one: '1 seriál',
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
      other: '$countString titulov',
      few: '$countString tituly',
      one: '1 titul',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickLibraryTitle => 'Ktorá knižnica?';

  @override
  String get shufflePickLibrarySubMovies =>
      'Zobrazujú sa iba knižnice s filmami.';

  @override
  String get shufflePickLibrarySubShows =>
      'Zobrazujú sa iba knižnice so seriálmi.';

  @override
  String get shufflePickLibrarySubBoth =>
      'Zobrazujú sa iba knižnice s filmami alebo seriálmi.';

  @override
  String get shufflePickAllLibraries => 'Všetky knižnice';

  @override
  String get shufflePickGenreTitle => 'Máte chuť na nejaký žáner?';

  @override
  String get shufflePickGenreSub =>
      'Vyberte si jeden alebo nechajte výber otvorený.';

  @override
  String get shufflePickAnyGenre => 'Akýkoľvek žáner';

  @override
  String get shufflePickTimeTitle => 'Koľko máte času?';

  @override
  String get shufflePickTimeSub =>
      'Vyberieme iba filmy, ktoré sa do toho zmestia.';

  @override
  String get shufflePickTimeShort => 'Do 90 minút';

  @override
  String get shufflePickTimeShortHint => 'Niečo rýchle';

  @override
  String get shufflePickTimeNormal => 'Okolo 2 hodín';

  @override
  String get shufflePickTimeNormalHint => 'Klasický filmový večer';

  @override
  String get shufflePickTimeLong => 'Filmový epos';

  @override
  String get shufflePickTimeLongHint => 'Dlhšie filmy vítané';

  @override
  String get shufflePickDoesntMatter => 'Nezáleží na tom';

  @override
  String get shufflePickAnyLength => 'Akákoľvek dĺžka';

  @override
  String get shufflePickSeenTitle => 'Už ste to videli?';

  @override
  String get shufflePickSeenSub =>
      'Vyberte si niečo nové alebo sa vráťte k obľúbenej klasike.';

  @override
  String get shufflePickSomethingNew => 'Niečo nové';

  @override
  String get shufflePickSomethingNewHint => 'Zatiaľ nepozreté';

  @override
  String get shufflePickRewatch => 'Pozrieť znova';

  @override
  String get shufflePickRewatchHint => 'Starý obľúbený titul';

  @override
  String get shufflePickSeenOrNot => 'Videné či nevidené';

  @override
  String get shufflePickProgressTitle => 'Niečo nové alebo pozerať ďalej?';

  @override
  String get shufflePickProgressSub =>
      'Začnite nový seriál alebo sa vráťte k rozpozeranému.';

  @override
  String get shufflePickStartNew => 'Začať niečo nové';

  @override
  String get shufflePickStartNewHint => 'Seriály, ktoré ste ešte nezačali';

  @override
  String get shufflePickKeepWatching => 'Pozerať ďalej';

  @override
  String get shufflePickKeepWatchingHint => 'Pokračujte tam, kde ste prestali';

  @override
  String get shufflePickNewOrStarted => 'Nové či rozpozerané';

  @override
  String get shufflePickSurprise => 'Prekvapte ma';

  @override
  String get shufflePickPicked => 'VYBRANÉ PRE VÁS';

  @override
  String get shufflePickClosest => 'NAJBLIŽŠIA ZHODA';

  @override
  String shufflePickRelaxed(int count, String answers) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Žiadny titul nezodpovedal všetkým odpovediam, preto tento výber ignoruje vaše odpovede ($answers).',
      few:
          'Žiadny titul nezodpovedal všetkým odpovediam, preto tento výber ignoruje vaše odpovede ($answers).',
      one:
          'Žiadny titul nezodpovedal všetkým odpovediam, preto tento výber ignoruje vašu odpoveď ($answers).',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickRelaxSeen => 'už videné';

  @override
  String get shufflePickRelaxProgress => 'nové či rozpozerané';

  @override
  String get shufflePickRelaxTime => 'čas';

  @override
  String get shufflePickRelaxGenre => 'žáner';

  @override
  String get shufflePickRelaxLibrary => 'knižnica';

  @override
  String shufflePickAnd(String first, String second) {
    return '$first a $second';
  }

  @override
  String get shufflePickMoreInfo => 'Viac informácií';

  @override
  String get shufflePickNotThisOne => 'Tento nie';

  @override
  String get shufflePickShuffleAgain => 'Zamiešať znova';

  @override
  String get shufflePickStartOver => 'Začať odznova';

  @override
  String shufflePickCount(int current, int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: 'Výber $current z $totalString zhôd',
      few: 'Výber $current z $totalString zhôd',
      one: 'Výber $current z 1 zhody',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickAlsoFits => 'TIEŽ VYHOVUJÚ';

  @override
  String get shufflePickInProgress => 'Rozpozerané';

  @override
  String get shufflePickNothing => 'Nie je z čoho vyberať';

  @override
  String get shufflePickLoadFailed => 'Nepodarilo sa načítať zo servera.';

  @override
  String get subtitleSyncTitle => 'Synchronizovať so zvukom';

  @override
  String get subtitleSyncAction => 'Synchronizovať';

  @override
  String get subtitleSyncReset => 'Obnoviť časovanie';

  @override
  String get subtitleSyncOriginalTiming => 'Pôvodné časovanie';

  @override
  String get subtitleSyncHint =>
      'Server počúva zvuk a posunie titulky tak, aby sedeli. Pri dlhom videu to môže trvať niekoľko minút.';

  @override
  String get subtitleSyncQueued => 'Čaká sa na server';

  @override
  String get subtitleSyncAnalyzing => 'Počúva sa zvuk';

  @override
  String get subtitleSyncMatching => 'Zarovnávajú sa titulky';

  @override
  String get subtitleSyncAlreadySynced => 'Titulky už zodpovedajú zvuku.';

  @override
  String get subtitleSyncNoMatch =>
      'Tieto titulky nezodpovedajú zvuku. Pravdepodobne sú určené pre inú verziu.';

  @override
  String get subtitleSyncNoAudio =>
      'Server nedokáže prečítať zvuk tohto videa.';

  @override
  String get subtitleSyncUnavailable =>
      'Server momentálne nemôže synchronizovať titulky. Skúste to znova neskôr.';

  @override
  String get subtitleSyncChanged =>
      'Titulky sa počas synchronizácie zmenili. Skúste to znova.';

  @override
  String get subtitleSyncFailed => 'Titulky sa nepodarilo zosynchronizovať.';

  @override
  String get subtitleSyncResetDone => 'Pôvodné časovanie bolo obnovené.';

  @override
  String get subtitleSyncError =>
      'Nepodarilo sa spojiť so synchronizáciou titulkov na serveri.';

  @override
  String get subtitleSyncForbidden =>
      'Tento účet nemôže synchronizovať titulky.';

  @override
  String subtitleSyncSynced(String offset) {
    return 'Zosynchronizované ($offset)';
  }

  @override
  String get subtitleSyncStillRunning =>
      'Server stále synchronizuje. Nové časovanie sa zobrazí pri ďalšom načítaní titulkov.';

  @override
  String get favoriteMoviesRow => 'Obľúbené filmy';

  @override
  String get favoriteSeriesRow => 'Obľúbené seriály';

  @override
  String get favoriteEpisodesRow => 'Obľúbené epizódy';

  @override
  String get favoritePeopleRow => 'Obľúbení ľudia';

  @override
  String get favoriteArtistsRow => 'Obľúbení interpreti';

  @override
  String get favoriteMusicVideosRow => 'Obľúbené hudobné videá';

  @override
  String get favoriteAlbumsRow => 'Obľúbené albumy';

  @override
  String get favoriteSongsRow => 'Obľúbené skladby';

  @override
  String get imdbListsTitle => 'Zoznamy IMDb';

  @override
  String get imdbListsSubtitle => 'Zoraďte riadky rebríčkov IMDb.';

  @override
  String get tmdbListsTitle => 'Zoznamy TMDB';

  @override
  String get tmdbListsSubtitle => 'Zoraďte riadky rebríčkov TMDB.';

  @override
  String get tmdbListsNeedsKey =>
      'Na používanie tejto funkcie je potrebné nastaviť kľúč TMDB API v nastaveniach Moonbase.';

  @override
  String get seerrRowsTitle => 'Riadky Seerr';

  @override
  String get seerrRowsSubtitle => 'Nakonfigurujte riadky objavovania Seerr.';

  @override
  String get customRowsTitle => 'Vlastné riadky';

  @override
  String get customRowsSubtitle =>
      'POKROČILÉ: Nastavte si vlastné riadky domovskej obrazovky z rôznych zdrojov.';

  @override
  String get mediaTypeBadgesTitle => 'Štítky typu médií';

  @override
  String get mediaTypeBadgesSubtitle =>
      'Zobraziť štítky FILM / SERIÁL na kartách externých riadkov domovskej obrazovky';

  @override
  String get refreshCustomRowsTitle => 'Obnoviť vlastné riadky';

  @override
  String get refreshCustomRowsSubtitle =>
      'Vynútiť úplnú aktualizáciu vyrovnávacej pamäte vlastných riadkov.';

  @override
  String get refreshCustomRowsProgressTitle => 'Obnovovanie vlastných riadkov';

  @override
  String get refreshCustomRowsProgressBody =>
      'Obnovujú sa vlastné riadky a aktualizuje sa ich vyrovnávacia pamäť...';

  @override
  String get refreshCustomRowsDone => 'Vlastné riadky boli obnovené.';

  @override
  String refreshCustomRowsFailed(String detail) {
    return 'Nepodarilo sa obnoviť vlastné riadky: $detail';
  }

  @override
  String get rewatchRowTitle => 'Opätovné pozretie';

  @override
  String get displayRewatchRow => 'Zobraziť riadok Pozrieť znova';

  @override
  String get displayRewatchRowSubtitle =>
      'Zobraziť riadok Pozrieť znova v sekciách domovskej obrazovky.';

  @override
  String get rewatchSortDescription =>
      'Vyberte spôsob radenia dokončených položiek';

  @override
  String get rewatchSortRecentlyWatched => 'Nedávno sledované';

  @override
  String get rewatchSortRandom => 'Náhodne';

  @override
  String get rewatchIncludeMovies => 'Zahrnúť filmy';

  @override
  String get rewatchIncludeMoviesSubtitle =>
      'Zobraziť pozreté filmy v riadku Pozrieť znova';

  @override
  String get rewatchIncludeShows => 'Zahrnúť seriály';

  @override
  String get rewatchIncludeShowsSubtitle =>
      'Zobraziť pozreté seriály v riadku Pozrieť znova';

  @override
  String get rewatchIncludeCollections => 'Zahrnúť kolekcie';

  @override
  String get rewatchIncludeCollectionsSubtitle =>
      'Zobraziť pozreté kolekcie v riadku Pozrieť znova';

  @override
  String get homeRowKindCollections => 'Riadok kolekcií';

  @override
  String homeRowKindCollectionsFrom(String server) {
    return 'Riadok kolekcií zo servera $server';
  }

  @override
  String get homeRowKindGenres => 'Riadok žánrov';

  @override
  String get homeRowKindPlaylists => 'Riadok playlistov';

  @override
  String get homeRowKindAudio => 'Zvukový riadok';

  @override
  String get stillWatchingPromptDescription =>
      'Zobraziť výzvu na pokračovanie v pozeraní po X po sebe idúcich epizódach.';

  @override
  String get audioRedetectTitle => 'Znova rozpoznať a použiť odporúčané';

  @override
  String get audioRedetectSubtitle =>
      'Znova spustiť rozpoznávanie zvuku a obnoviť odporúčané nastavenia.';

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
