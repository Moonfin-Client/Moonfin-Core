// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Norwegian Bokmål (`nb`).
class AppLocalizationsNb extends AppLocalizations {
  AppLocalizationsNb([String locale = 'nb']) : super(locale);

  @override
  String get appTitle => 'Moonfin';

  @override
  String get animeMarkerFiller => 'Filler';

  @override
  String get animeMarkerMixed => 'Blandet';

  @override
  String get animeMarkerAnimeCanon => 'Anime-kanon';

  @override
  String get animeMarkerMangaCanon => 'Manga-kanon';

  @override
  String get animeMarkerSubbed => 'Tekstet';

  @override
  String get animeMarkerDubbed => 'Dubbed';

  @override
  String get animeMarkerSubbedAndDubbed => 'Tekstet/dubbet';

  @override
  String get animeMarkerSubbedShort => 'Tekst';

  @override
  String get animeMarkerDubbedShort => 'Dub';

  @override
  String get animeMarkerSubbedAndDubbedShort => 'Tekst/dub';

  @override
  String get animeMarkerPending => 'I påvente av';

  @override
  String get animeMarkerRecap => 'Sammendrag';

  @override
  String get interfaceLanguage => 'Grensesnittspråk';

  @override
  String get systemLanguageDefault => 'Systemstandard';

  @override
  String get signIn => 'Logg på';

  @override
  String get signingIn => 'Logger på...';

  @override
  String get empty => 'Tom';

  @override
  String connectingToServer(String serverName) {
    return 'Kobler til $serverName';
  }

  @override
  String get quickConnect => 'Hurtigkobling';

  @override
  String get password => 'Passord';

  @override
  String get username => 'Brukernavn';

  @override
  String get email => 'E-post';

  @override
  String get quickConnectInstruction =>
      'Skriv inn denne koden på serverens nettdashbord:';

  @override
  String get quickConnectScanHint =>
      'Eller skann denne med en telefon som er logget på serveren din';

  @override
  String get quickConnectTapOrScanHint =>
      'Trykk for å godkjenne i nettleseren eller skann denne med en annen enhet';

  @override
  String get timesUpTitle => 'Tiden er ute';

  @override
  String get timesUpMessage => 'Denne kontoen er ikke tilgjengelig akkurat nå.';

  @override
  String timesUpMessageNamed(String name) {
    return 'Kontoen til $name er ikke tilgjengelig akkurat nå.';
  }

  @override
  String timesUpBackIn(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Tilbake om $minutes minutter',
      one: 'Tilbake om 1 minutt',
    );
    return '$_temp0';
  }

  @override
  String timesUpResumesToday(String time) {
    return 'Du kan bruke den igjen i dag kl. $time.';
  }

  @override
  String timesUpResumesTomorrow(String time) {
    return 'Du kan bruke den igjen i morgen kl. $time.';
  }

  @override
  String timesUpResumesOn(String day, String time) {
    return 'Du kan bruke den igjen $day kl. $time.';
  }

  @override
  String get waitingForAuthorization => 'Venter på autorisasjon...';

  @override
  String get back => 'Tilbake';

  @override
  String get serverUnavailable => 'Serveren er utilgjengelig';

  @override
  String get loginFailed => 'Innlogging mislyktes';

  @override
  String get loginForbidden =>
      'Denne kontoen kan ikke logge på akkurat nå. Den kan være låst, deaktivert eller utenfor tillatt tidsrom. Prøv igjen senere eller kontakt en administrator.';

  @override
  String quickConnectUnavailable(String detail) {
    return 'Hurtigkobling er utilgjengelig: $detail';
  }

  @override
  String quickConnectUnavailableWithStatus(String status, String detail) {
    return 'Hurtigkobling er utilgjengelig ($status): $detail';
  }

  @override
  String get whosWatching => 'Hvem ser på?';

  @override
  String get signedInOnThisDevice => 'Logget på denne enheten';

  @override
  String get pinRequired => 'PIN kreves';

  @override
  String get passwordRequired => 'Passord kreves';

  @override
  String continueAsUser(String name) {
    return 'Fortsett som $name';
  }

  @override
  String switchToUser(String name) {
    return 'Bytt til $name';
  }

  @override
  String signedInAsOnServer(String user, String server) {
    return 'Logget på som $user på $server';
  }

  @override
  String get accountActive => 'Aktiv';

  @override
  String get profilePictureChange => 'Endre bilde';

  @override
  String get profilePictureRemove => 'Fjern bilde';

  @override
  String get profilePictureEditHint => 'Endre profilbilde';

  @override
  String profilePictureUnsupported(String server) {
    return 'Dette bildet kan ikke brukes som profilbilde på $server';
  }

  @override
  String get profilePictureFailed => 'Kunne ikke oppdatere profilbildet';

  @override
  String get avatarPickerTitle => 'Velg en avatar';

  @override
  String get avatarPickerSubtitle =>
      'Dette blir profilbildet ditt på denne serveren.';

  @override
  String get avatarPickerPeople => 'Mennesker';

  @override
  String get avatarPickerAnimals => 'Dyr';

  @override
  String get avatarPickerUse => 'Bruk denne avataren';

  @override
  String get avatarPickerUpdated => 'Profilbildet er oppdatert';

  @override
  String get avatarPickerUploadPhoto => 'Last opp et bilde';

  @override
  String get avatarPickerNow => 'Nå';

  @override
  String get avatarPickerNew => 'Nytt';

  @override
  String get avatarPickerYourPicture => 'Bildet ditt nå';

  @override
  String get avatarPickerKeepCurrent => 'Behold nåværende bilde';

  @override
  String get addUser => 'Legg til bruker';

  @override
  String get selectServer => 'Velg Server';

  @override
  String appVersionFooter(String version) {
    return 'Moonfin versjon $version';
  }

  @override
  String get savedServers => 'Lagrede servere';

  @override
  String get discoveredServers => 'Oppdaget servere';

  @override
  String get noneFound => 'Ingen funnet';

  @override
  String get unableToConnectToServer => 'Kan ikke koble til serveren';

  @override
  String get addServer => 'Legg til server';

  @override
  String get embyConnect => 'Emby Koble til';

  @override
  String get removeServer => 'Fjern server';

  @override
  String removeServerConfirmation(String serverName) {
    return 'Vil du fjerne «$serverName» fra serverne dine?';
  }

  @override
  String get cancel => 'Kanseller';

  @override
  String get remove => 'Fjern';

  @override
  String get connectToServer => 'Koble til server';

  @override
  String get serverAddress => 'Serveradresse';

  @override
  String get serverAddressHint => 'https://din-server.example.com';

  @override
  String get connect => 'Koble til';

  @override
  String get secureStorageUnavailable => 'Sikker lagring er ikke tilgjengelig';

  @override
  String get secureStorageUnavailableMessage =>
      'Moonfin fikk ikke tilgang til systemets nøkkelring. Påloggingen kan fortsette, men sikker tokenlagring kan være utilgjengelig før nøkkelringen er låst opp.';

  @override
  String get ok => 'OK';

  @override
  String get settingsAppearanceTheme => 'App-tema';

  @override
  String get detailScreenStyle => 'Stil for detaljskjerm';

  @override
  String get detailScreenStyleSubtitle =>
      'Klassisk er den opprinnelige, midtstilte Moonfin-layouten. Moderne er en responsiv, filmatisk layout.';

  @override
  String detailScreenStyleTreeDescription(String themeName) {
    return 'Brukes til musikk, bøker og spillelister mens oppsettet til $themeName er slått på';
  }

  @override
  String get detailScreenStyleMoonfin => 'Klassisk';

  @override
  String get detailScreenStyleModern => 'Moderne';

  @override
  String get detailScreenStyleSpotlight => 'Rampelys';

  @override
  String get spotlightMoreActions => 'Flere handlinger';

  @override
  String get spotlightCastCrewStudios => 'Skuespillere, stab og studioer';

  @override
  String get spotlightChaptersExtras => 'Kapitler og ekstramateriale';

  @override
  String get spotlightFileDetails => 'Fildetaljer';

  @override
  String get spotlightSimilarRecommendations => 'Lignende og anbefalinger';

  @override
  String get spotlightSeasonsEpisodes => 'Sesonger og episoder';

  @override
  String get spotlightMoreEpisodes => 'Flere episoder';

  @override
  String get spotlightFilmography => 'Filmografi';

  @override
  String get spotlightCollectionsCard => 'Samlinger';

  @override
  String get spotlightPlaylistOrder => 'Rekkefølge i spilleliste';

  @override
  String get spotlightMoviesAndShows => 'Filmer og serier';

  @override
  String get spotlightSimilarSeerr => 'Lignende (Seerr)';

  @override
  String get spotlightRecommendationsSeerr => 'Anbefalinger (Seerr)';

  @override
  String spotlightPeopleCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count personer',
      one: '1 person',
    );
    return '$_temp0';
  }

  @override
  String spotlightFactsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fakta',
      one: '1 faktum',
    );
    return '$_temp0';
  }

  @override
  String spotlightTagsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tagger',
      one: '1 tagg',
    );
    return '$_temp0';
  }

  @override
  String spotlightStudiosCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count studioer',
      one: '1 studio',
    );
    return '$_temp0';
  }

  @override
  String spotlightChaptersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kapitler',
      one: '1 kapittel',
    );
    return '$_temp0';
  }

  @override
  String spotlightExtrasCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ekstrainnslag',
      one: '1 ekstrainnslag',
    );
    return '$_temp0';
  }

  @override
  String spotlightSeasonsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sesonger',
      one: '1 sesong',
    );
    return '$_temp0';
  }

  @override
  String spotlightEpisodesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count episoder',
      one: '1 episode',
    );
    return '$_temp0';
  }

  @override
  String spotlightMoviesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count filmer',
      one: '1 film',
    );
    return '$_temp0';
  }

  @override
  String spotlightShowsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count serier',
      one: '1 serie',
    );
    return '$_temp0';
  }

  @override
  String spotlightTracksCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lydspor',
      one: '1 lydspor',
    );
    return '$_temp0';
  }

  @override
  String spotlightItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementer',
      one: '1 element',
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
      other: '$count samlinger',
      one: '1 samling',
    );
    return '$_temp0';
  }

  @override
  String spotlightTitlesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count titler',
      one: '1 tittel',
    );
    return '$_temp0';
  }

  @override
  String get detailScreenStyleNouveau => 'Nouveau';

  @override
  String get detailScreenStyleMinimalist => 'Minimalistisk';

  @override
  String get detailScreenStyleStage => 'Scene';

  @override
  String get detailScreenStylePremiere => 'Premiere';

  @override
  String get detailScreenStyleQuickLook => 'Hurtigvisning';

  @override
  String get detailScreenStyleFrost => 'Frost';

  @override
  String get detailScreenStyleMarquee => 'Marquee';

  @override
  String get quickLookOpenFullPage => 'Åpne hele siden';

  @override
  String get quickLookBackToClose => 'Tilbake for å lukke';

  @override
  String quickLookSeasonPlayed(int played, int total) {
    return '$played av $total';
  }

  @override
  String get expandedTabs => 'Utvidede faner';

  @override
  String get expandedTabsSubtitle =>
      'Vis faneinnhold automatisk mens du blar gjennom faner. Slå av for å åpne og lukke hver fane manuelt.';

  @override
  String get showTechnicalDetails => 'Vis tekniske detaljer?';

  @override
  String get showTechnicalDetailsSubtitle =>
      'Vis informasjon om kodek, oppløsning og strøm i bannersammendraget';

  @override
  String get detailShowFullDate => 'Vis fullstendig dato';

  @override
  String get detailShowFullDateSubtitle =>
      'Vis fullstendig utgivelses- eller sendedato i stedet for bare årstallet på detaljsider';

  @override
  String get recommendationSystem => 'Anbefalingssystem';

  @override
  String get recommendationSystemSubtitle =>
      'Bruk den lokale bibliotekalgoritmen Moonfin anbefaler, eller TMDb-likhetsmålinger på nett. Merk: Anbefalinger på nett krever Seerr-integrasjon.';

  @override
  String get recommendationSystemMoonfin => 'Moonfin anbefaler';

  @override
  String get recommendationSystemJellyfin => 'Serveren anbefaler';

  @override
  String get recommendationSystemTmdb => 'TMDb-likhet';

  @override
  String get recommendationSystemHybrid => 'Hybrid';

  @override
  String get recommendationsApplyParentalRatingCap =>
      'Begrens etter aldersgrense?';

  @override
  String get recommendationsApplyParentalRatingCapSubtitle =>
      'Begrens forslag fra Moonfin anbefaler etter aldersgrensen til det aktuelle innholdet';

  @override
  String get interfaceStyle => 'Grensesnittstil';

  @override
  String get interfaceStyleSubtitle =>
      'Automatisk følger enheten din. Velg Apple eller Material for å tvinge fram et bestemt utseende.';

  @override
  String get appIcon => 'Appikon';

  @override
  String get appIconClassic => 'Klassisk';

  @override
  String get appIconDeepSea => 'Dyphav';

  @override
  String get appIconPearl => 'Perle';

  @override
  String get appIconAurora => 'Nordlys';

  @override
  String get appIconDusk => 'Skumring';

  @override
  String get appIconEmber => 'Glør';

  @override
  String get appIconLagoon => 'Lagune';

  @override
  String get appIconGilded => 'Forgylt';

  @override
  String get appIconNeon => 'Neon';

  @override
  String get appIconGraphite => 'Grafitt';

  @override
  String get appIconBlossom => 'Blomstring';

  @override
  String get appIconStarlight => 'Stjernelys';

  @override
  String get appIconAndroidCloses =>
      'Moonfin lukkes for å bytte ikon. Åpne appen igjen fra det nye ikonet.';

  @override
  String get interfaceStyleAutomatic => 'Automatisk';

  @override
  String get interfaceStyleApple => 'Apple';

  @override
  String get interfaceStyleMaterial => 'Material';

  @override
  String get interfaceLayout => 'Grensesnittoppsett';

  @override
  String get interfaceLayoutSubtitle =>
      'Overstyr oppsettet dersom enheten gjenkjennes feil. Start Moonfin på nytt for å ta i bruk endringene.';

  @override
  String get interfaceLayoutAutomatic => 'Automatisk';

  @override
  String get interfaceLayoutTv => 'TV';

  @override
  String get interfaceLayoutDesktop => 'Skrivebord';

  @override
  String get interfaceLayoutPhone => 'Telefon';

  @override
  String get glassQuality => 'Glasskvalitet';

  @override
  String get oledMode => 'OLED modus';

  @override
  String get oledModeSubtitle =>
      'Forsterk sortnivå og farger. Best egnet for OLED skjermer.';

  @override
  String get oledModeSubtle => 'Dempet';

  @override
  String get oledModeVivid => 'Livlig';

  @override
  String get glassQualitySubtitle =>
      'Auto velger den beste glasseffekten for denne enheten. Full tvinger fram ekte uskarphet, mens Redusert bruker et lett glass som sparer GPU-strøm.';

  @override
  String get glassQualityAuto => 'Auto';

  @override
  String get glassQualityFull => 'Full';

  @override
  String get glassQualityReduced => 'Redusert';

  @override
  String get performanceMode => 'Ytelse';

  @override
  String get performanceModeSubtitle =>
      'Justerer seg automatisk etter enhetens minne. Færre bilder lagres i minnet, og trailere vises som stillbilder. Trer i kraft ved neste oppstart.';

  @override
  String get performanceModeAuto => 'Auto';

  @override
  String get performanceModeStandard => 'Standard';

  @override
  String get performanceModeReduced => 'Redusert';

  @override
  String get rendererMode => 'Gjengiver';

  @override
  String get rendererModeSubtitle =>
      'Automatisk bruker Impeller på enheter med grafikk som kjører den jevnt, og Skia overalt ellers. Velg Skia hvis animasjoner eller video ser feil ut. Trer i kraft ved neste oppstart.';

  @override
  String get rendererModeAuto => 'Auto';

  @override
  String get rendererModeSkia => 'Skia';

  @override
  String get trailerPreviewHeldBack =>
      'Av fordi Ytelse er satt til Redusert for denne enheten';

  @override
  String get settingsAppearanceThemeSubtitle =>
      'Bruk et fullstendig tilpasset tema, og bytt mellom et Apple- eller Material-inspirert brukergrensesnitt.';

  @override
  String get customThemeTitle => 'Egendefinert tema';

  @override
  String get customThemeSubtitle =>
      'Egendefinerte temaer endrer visuelle elementer i hele Moonfin. Velg et av disse alternativene som passer din stil.';

  @override
  String get keyboardStyle => 'Tastaturstil';

  @override
  String get keyboardStyleDescription =>
      'Innebygd bruker TV-ens eget tastatur. Klassisk er det opprinnelige Moonfin-tastaturet. Glass er et frostet panel med større taster. Forankret fyller bunnen av skjermen og viser det du skriver over tastene.';

  @override
  String get keyboardStyleNative => 'Innebygd';

  @override
  String get keyboardStyleClassic => 'Klassisk';

  @override
  String get keyboardStyleGlass => 'Glass';

  @override
  String get keyboardStyleDocked => 'Forankret';

  @override
  String get keyboardSpace => 'mellomrom';

  @override
  String get keyboardHoldForAccents => 'hold inne for aksenter';

  @override
  String get keyboardClose => 'lukk';

  @override
  String get controller => 'Kontroller';

  @override
  String get gamepadNavigation => 'Navigasjon med spillkontroll';

  @override
  String get gamepadNavigationDescription =>
      'La tilkoblet spillkontroll flytte markør og velge elementer';

  @override
  String get themeMoonfin => 'Moonfin';

  @override
  String get themeMoonfinSubtitle =>
      'Det originale og stilrene Moonfin-standarden.';

  @override
  String get themeNeonPulse => 'Neon Pulse';

  @override
  String get themeNeonPulseSubtitle =>
      'Synthwave-styling med magenta glød, cyan tekst og sterkere kromkontrast';

  @override
  String get themeGlass => 'Glass';

  @override
  String get themeGlassSubtitle =>
      'Flytende glass-styling med drivende gradientbakgrunn, frostede flater og Apple-blå aksentfarge';

  @override
  String get theme8BitHero => '8-bit Hero';

  @override
  String get theme8BitHeroSubtitle =>
      'Retro pikselkunst-styling med grov palett, blokkete kanter, harde slagskygger og pikselfont';

  @override
  String get embyConnectSignInSubtitle =>
      'Logg på med Emby Connect-kontoen din';

  @override
  String get emailOrUsername => 'E-post eller brukernavn';

  @override
  String get selectAServer => 'Velg en server';

  @override
  String get tryAgain => 'Prøv igjen';

  @override
  String get noLinkedServers =>
      'Ingen servere knyttet til denne Emby Connect-kontoen';

  @override
  String get invalidEmbyConnectCredentials =>
      'Ugyldig Emby Connect-legitimasjon';

  @override
  String get invalidEmbyConnectLogin =>
      'Ugyldig Emby Connect brukernavn eller passord';

  @override
  String get embyConnectExchangeNotSupported =>
      'Serveren støtter ikke Emby Connect-utveksling';

  @override
  String get embyConnectNetworkError =>
      'Nettverksfeil under kontakt med Emby Connect eller den valgte serveren';

  @override
  String get signInWithPlex => 'Logg på med Plex';

  @override
  String get plexLinkInstructions =>
      'Gå til plex.tv/link på en hvilken som helst enhet og skriv inn denne koden';

  @override
  String get plexOpenLink => 'Åpne plex.tv/link';

  @override
  String get plexWaitingForApproval => 'Venter på at du godkjenner koden...';

  @override
  String get plexSignInWithPassword => 'Logg på med passord';

  @override
  String get plexVerificationCode => 'Bekreftelseskode';

  @override
  String get plexNoServers => 'Fant ingen Plex-servere på denne kontoen';

  @override
  String get loadingLinkedServers => 'Laster tilknyttede servere...';

  @override
  String get connectingToServerEllipsis => 'Kobler til server...';

  @override
  String get noReachableAddress => 'Ingen tilgjengelig adresse oppgitt';

  @override
  String get invalidServerExchangeResponse =>
      'Ugyldig svar fra serverutvekslingsendepunkt';

  @override
  String unableToConnectTo(String target) {
    return 'Kan ikke koble til $target';
  }

  @override
  String get exitApp => 'Vil du avslutte Moonfin?';

  @override
  String get exitAppConfirmation => 'Er du sikker på at du vil avslutte?';

  @override
  String get exit => 'Avslutt';

  @override
  String get gameMenu => 'Meny';

  @override
  String get gamePaused => 'Satt på pause';

  @override
  String get gameSaveState => 'Lagre tilstand';

  @override
  String get games => 'Spill';

  @override
  String get gameLoadState => 'Last inn tilstand';

  @override
  String get gameFastForward => 'Spol framover';

  @override
  String get gameOrientation => 'Skjermretning i spill';

  @override
  String get gameOrientationSubtitle => 'Skjermretning mens du spiller';

  @override
  String get landscape => 'Liggende';

  @override
  String get portrait => 'Stående';

  @override
  String get gameEmulatorSettings => 'Emulatorinnstillinger';

  @override
  String get gameNoCoreOptions =>
      'Denne kjernen har ingen justerbare alternativer.';

  @override
  String get gameHoldToOpenMenu => 'Hold inne for å åpne menyen';

  @override
  String get gameKeepPlaying => 'Fortsett å spille';

  @override
  String get gameSaveAndExit => 'Lagre og avslutt';

  @override
  String get gameExitGame => 'Avslutt spillet';

  @override
  String get gameSavingBeforeExit => 'Lagrer…';

  @override
  String get gameSaveFailedStillPlaying =>
      'Kunne ikke lagre tilstanden. Spillet fortsetter.';

  @override
  String get gamePlaybackUnsupported =>
      'Spillavspilling støttes ikke på denne enheten ennå.';

  @override
  String get noHomeRowsLoaded => 'Ingen hjemmerader kunne lastes';

  @override
  String get noHomeRowsHint =>
      'Prøv å oppdatere eller redusere aktive hjemmeseksjoner.';

  @override
  String get retryHomeRows => 'Prøv Hjemrader på nytt';

  @override
  String get guide => 'TV-Guide';

  @override
  String get recordings => 'Opptak';

  @override
  String get schedule => 'Sendeskjema';

  @override
  String get series => 'Serier';

  @override
  String get noItemsFound => 'Ingen elementer funnet';

  @override
  String get home => 'Hjem';

  @override
  String get browseAll => 'Bla gjennom alle';

  @override
  String get genres => 'Sjangere';

  @override
  String get collectionPlaceholder => 'Samlingsartikler vil vises her';

  @override
  String get browseByLetter => 'Bla etter bokstav';

  @override
  String get alphabeticalBrowsePlaceholder => 'Alfabetisk bla vil vises her';

  @override
  String get suggestions => 'Forslag';

  @override
  String get suggestionsPlaceholder => 'Foreslåtte elementer vises her';

  @override
  String get failedToLoadLibraries => 'Kunne ikke laste inn bibliotekene';

  @override
  String get noLibrariesFound => 'Ingen biblioteker funnet';

  @override
  String get library => 'Bibliotek';

  @override
  String get displaySettings => 'Skjerminnstillinger';

  @override
  String get allGenres => 'Alle sjangere';

  @override
  String get noGenresFound => 'Ingen sjangere funnet';

  @override
  String failedToLoadFolderError(String error) {
    return 'Kunne ikke laste inn mappen: $error';
  }

  @override
  String get thisFolderIsEmpty => 'Denne mappen er tom';

  @override
  String itemCountLabel(int count) {
    return '$count elementer';
  }

  @override
  String get failedToLoadFavorites => 'Kunne ikke laste inn favoritter';

  @override
  String get retry => 'Prøv på nytt';

  @override
  String get noFavoritesYet => 'Ingen favoritter ennå';

  @override
  String get favorites => 'Favoritter';

  @override
  String totalCountItems(int count) {
    return '$count elementer';
  }

  @override
  String get continuing => 'Fortsetter';

  @override
  String get ended => 'Avsluttet';

  @override
  String get seriesStatusUnreleased => 'Ikke utgitt';

  @override
  String get sortAndFilter => 'Sorter og filtrer';

  @override
  String get type => 'Type';

  @override
  String get sortBy => 'Sorter etter';

  @override
  String get display => 'Utstilling';

  @override
  String get imageType => 'Bildetype';

  @override
  String get posterSize => 'Plakatstørrelse';

  @override
  String get small => 'Liten';

  @override
  String get medium => 'Middels';

  @override
  String get large => 'Stor';

  @override
  String get extraLarge => 'Ekstra stor';

  @override
  String get uiScaleGrandparents => 'Besteforeldre';

  @override
  String get uiScaleGreatGrandparents => 'Oldeforeldre';

  @override
  String get scrollDirection => 'Rulleretning';

  @override
  String get scrollDirectionVertical => 'Vertikal';

  @override
  String get scrollDirectionHorizontal => 'Horisontal';

  @override
  String libraryGenresTitle(String name) {
    return '$name — Sjangere';
  }

  @override
  String get views => 'Visninger';

  @override
  String get albums => 'Album';

  @override
  String get albumArtists => 'Albumartister';

  @override
  String get artists => 'Artister';

  @override
  String get bookmarks => 'Bokmerker';

  @override
  String get noSavedBookmarks =>
      'Ingen lagrede bokmerker for denne tittelen ennå.';

  @override
  String get openBook => 'Åpne bok';

  @override
  String get chapter => 'Kapittel';

  @override
  String get page => 'Side';

  @override
  String get bookmark => 'Bokmerke';

  @override
  String get justNow => 'Akkurat nå';

  @override
  String minutesAgo(int count) {
    return '$count min siden';
  }

  @override
  String hoursAgo(int count) {
    return '$count t siden';
  }

  @override
  String daysAgo(int count) {
    return '$count d siden';
  }

  @override
  String get discoverySubjects => 'Oppdagelsesemner';

  @override
  String get apply => 'Bruk';

  @override
  String get openLink => 'Åpne Link';

  @override
  String get scanWithYourPhone => 'Skann med telefonen';

  @override
  String get audiobookGenres => 'Lydbok sjangere';

  @override
  String get scrollLeft => 'Rull til venstre';

  @override
  String get scrollRight => 'Rull til høyre';

  @override
  String get scrollToTop => 'Gå til toppen';

  @override
  String get couldNotLoadGenre =>
      'Kunne ikke laste inn denne sjangeren akkurat nå.';

  @override
  String get continueReading => 'Fortsett å lese';

  @override
  String get savedHighlights => 'Lagrede høydepunkter';

  @override
  String get continueListening => 'Fortsett å lytte';

  @override
  String get listen => 'Lytte';

  @override
  String get resume => 'Fortsett';

  @override
  String get failedToLoadLibrary => 'Kunne ikke laste inn biblioteket';

  @override
  String get popularNow => 'Populær nå';

  @override
  String get savedForLater => 'Lagret til senere';

  @override
  String get topListens => 'Topplytter';

  @override
  String get unreadDiscoveries => 'Uleste oppdagelser';

  @override
  String get pickUpAgain => 'Plukk opp igjen';

  @override
  String get bookHighlightsDescription =>
      'Bøkene dine med høydepunkter, favoritter eller lesefremgang.';

  @override
  String get handPickedFromLibrary => 'Håndplukket fra biblioteket ditt.';

  @override
  String get handPickedFromListeningQueue => 'Håndplukket fra lyttekøen din.';

  @override
  String get booksWithHighlights =>
      'Bøker med høydepunkter, favoritter eller lesefremgang.';

  @override
  String get jumpBackNarration =>
      'Hopp tilbake til fortellingen uten å lete etter plassen din.';

  @override
  String get unreadBooksReady => 'Uleste bøker klare for neste stille time.';

  @override
  String get quickAccessFavorites =>
      'Rask tilgang til bøkene du stadig vender tilbake til.';

  @override
  String get searchAudiobooks => 'Søk etter lydbøker';

  @override
  String get searchYourLibrary => 'Søk i biblioteket ditt';

  @override
  String get pickUpStory => 'Fortsett historien der du slapp';

  @override
  String get savedPlacesChapters => 'Dine lagrede steder og uferdige kapitler';

  @override
  String authorsCount(int count) {
    return '$count forfattere';
  }

  @override
  String genresCount(int count) {
    return '$count sjangere';
  }

  @override
  String percentCompleted(int percent) {
    return '$percent % fullført';
  }

  @override
  String get readyWhenYouAre => 'Klar når du er';

  @override
  String get details => 'Detaljer';

  @override
  String get listeningRoom => 'Lytterom';

  @override
  String get bookmarksAndProgress => 'Bokmerker og fremgang';

  @override
  String titlesArrangedForBrowsing(int count) {
    return '$count titler organisert for lesing først.';
  }

  @override
  String get titles => 'Titler';

  @override
  String get allTitles => 'Alle titler';

  @override
  String get authors => 'Forfattere';

  @override
  String get browseByAuthor => 'Bla etter forfatter';

  @override
  String get browseByGenre => 'Bla etter sjanger';

  @override
  String get discover => 'Oppdage';

  @override
  String get noBookmarkedItems => 'Ingen bokmerkede elementer ennå';

  @override
  String get nothingMatchesSection =>
      'Ingenting samsvarer med denne delen ennå. Prøv en annen fane eller kom tilbake etter at biblioteksynkroniseringen er ferdig.';

  @override
  String get audiobooks => 'Lydbøker';

  @override
  String noLabelFound(String label) {
    return 'Fant ingen $label';
  }

  @override
  String get folder => 'Mappe';

  @override
  String get filters => 'Filtre';

  @override
  String get readingStatus => 'Lesestatus';

  @override
  String get playedStatus => 'Spillt status';

  @override
  String get readStatus => 'Lese';

  @override
  String get watched => 'Sett';

  @override
  String get unread => 'Ulest';

  @override
  String get unwatched => 'Usett';

  @override
  String get seriesStatus => 'Seriestatus';

  @override
  String get allLibraries => 'Alle biblioteker';

  @override
  String get books => 'Bøker';

  @override
  String get latestBooks => 'Nyeste bøker';

  @override
  String get latestAudiobooks => 'Nyeste lydbøker';

  @override
  String get latestComics => 'Siste Tegneserier';

  @override
  String get comics => 'Tegneserier';

  @override
  String bookSeriesItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bøker',
      one: '1 bok',
    );
    return '$_temp0';
  }

  @override
  String get bookFormatBook => 'Bok';

  @override
  String get bookFormatAudiobook => 'Lydbok';

  @override
  String get bookFormatComic => 'Tegneserie';

  @override
  String get noBooksFound => 'Fant ingen bøker for denne forfatteren.';

  @override
  String get noBooksFoundDescription =>
      'Dette biblioteket inneholder ingen bøker, lydbøker eller tegneserier.';

  @override
  String bookPercentRead(int percent) {
    return '$percent % lest';
  }

  @override
  String bookTimeLeft(String time) {
    return '$time igjen';
  }

  @override
  String get bookHeroRead => 'Les';

  @override
  String get bookHeroListen => 'Lytt';

  @override
  String get author => 'Forfatter';

  @override
  String get unknownAuthor => 'Ukjent forfatter';

  @override
  String get uncategorized => 'Ukategorisert';

  @override
  String get overview => 'Oversikt';

  @override
  String get noLibrivoxDescription =>
      'Ingen beskrivelse gitt av LibriVox for denne tittelen ennå.';

  @override
  String get readers => 'Lesere';

  @override
  String get openLinks => 'Åpne lenker';

  @override
  String get librivoxPage => 'LibriVox-side';

  @override
  String get internetArchive => 'Internett-arkiv';

  @override
  String get rssFeed => 'RSS-feed';

  @override
  String get downloadZip => 'Last ned zip';

  @override
  String sectionCountLabel(int count) {
    return '$count deler';
  }

  @override
  String firstPublished(int year) {
    return 'Først utgitt $year';
  }

  @override
  String get noOpenLibraryOverview =>
      'Ingen oversikt tilgjengelig fra Open Library for denne tittelen ennå.';

  @override
  String get subjects => 'Emner';

  @override
  String get all => 'Alle';

  @override
  String booksCount(int count) {
    return '$count bøker';
  }

  @override
  String get couldNotLoadSubject =>
      'Kunne ikke laste inn dette emnet akkurat nå.';

  @override
  String get audiobookDetails => 'Lydbokdetaljer';

  @override
  String authorsCountTitle(int count) {
    return '$count forfattere';
  }

  @override
  String audiobookCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lydbøker',
      one: '1 lydbok',
    );
    return '$_temp0';
  }

  @override
  String get trackList => 'Sporliste';

  @override
  String get itemListPlaceholder => 'Vareliste vil vises her';

  @override
  String get failedToLoad => 'Kunne ikke laste inn';

  @override
  String get delete => 'Slett';

  @override
  String get save => 'Lagre';

  @override
  String get moreLikeThis => 'Mer som dette';

  @override
  String get castAndCrew => 'Skuespillere og team';

  @override
  String get collection => 'Samling';

  @override
  String get episodes => 'Episoder';

  @override
  String get nextUp => 'Neste opp';

  @override
  String get seasons => 'Sesonger';

  @override
  String get chapters => 'Kapitler';

  @override
  String get features => 'Funksjoner';

  @override
  String get movies => 'Filmer';

  @override
  String get musicVideos => 'Musikkvideoer';

  @override
  String get other => 'Annen';

  @override
  String get discography => 'Diskografi';

  @override
  String get similarArtists => 'Lignende artister';

  @override
  String get tableOfContents => 'Innholdsfortegnelse';

  @override
  String get tracklist => 'Sporliste';

  @override
  String discNumber(int number) {
    return 'Plate $number';
  }

  @override
  String get biography => 'Biografi';

  @override
  String get authorDetails => 'Forfatterdetaljer';

  @override
  String get noOverviewAvailable =>
      'Ingen oversikt tilgjengelig for denne tittelen ennå.';

  @override
  String get noBiographyAvailable =>
      'Ingen biografi tilgjengelig for denne forfatteren.';

  @override
  String get unableToLoadAuthorDetails =>
      'Kan ikke laste inn forfatterdetaljer akkurat nå.';

  @override
  String published(int year) {
    return 'Utgitt $year';
  }

  @override
  String get publicationDateUnknown => 'Utgivelsesdato ukjent';

  @override
  String seasonCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sesonger',
      one: '1 sesong',
    );
    return '$_temp0';
  }

  @override
  String endsAt(String time) {
    return 'Slutter kl. $time';
  }

  @override
  String get items => 'Elementer';

  @override
  String get extras => 'Ekstramateriale';

  @override
  String get additionalParts => 'Tileggsdeler';

  @override
  String get behindTheScenes => 'Bak kulissene';

  @override
  String get deletedScenes => 'Slettede scener';

  @override
  String get featurettes => 'Featurettes';

  @override
  String get interviews => 'Intervjuer';

  @override
  String get scenes => 'Scener';

  @override
  String get shorts => 'Kortfilmer';

  @override
  String get trailers => 'Trailere';

  @override
  String timeRemaining(String time) {
    return '$time igjen';
  }

  @override
  String endsIn(String time) {
    return 'Slutter om $time';
  }

  @override
  String get view => 'Utsikt';

  @override
  String get resumeReading => 'Fortsett lesing';

  @override
  String get read => 'Lese';

  @override
  String resumeFrom(String position) {
    return 'Fortsett fra $position';
  }

  @override
  String get play => 'Spill av';

  @override
  String get startOver => 'Start på nytt';

  @override
  String get restart => 'Start på nytt';

  @override
  String get readOffline => 'Les frakoblet';

  @override
  String get playOffline => 'Spill frakoblet';

  @override
  String get audio => 'Lyd';

  @override
  String get subtitles => 'Undertekster';

  @override
  String get version => 'Versjon';

  @override
  String get cast => 'Cast';

  @override
  String get castMembers => 'Medvirkende';

  @override
  String get trailer => 'Trailer';

  @override
  String get finished => 'Ferdig';

  @override
  String get favorited => 'Favoritt';

  @override
  String get favorite => 'Favoritt';

  @override
  String get playlist => 'Spilleliste';

  @override
  String get downloaded => 'Lastet ned';

  @override
  String get finalizingDownload => 'Fullfører…';

  @override
  String get queuedDownload => 'I Kø';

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
  String get downloadAll => 'Last ned alle';

  @override
  String get download => 'Last ned';

  @override
  String get deleteDownloaded => 'Slett nedlastede';

  @override
  String get goToSeries => 'Gå til serien';

  @override
  String get goToAlbum => 'Gå til Album';

  @override
  String get goToArtist => 'Gå til artist';

  @override
  String get goToAlbumOrArtist => 'Gå til album eller artist';

  @override
  String get editMetadata => 'Rediger metadata';

  @override
  String get less => 'Mindre';

  @override
  String get more => 'Flere';

  @override
  String get deleteItem => 'Slett element';

  @override
  String get deletePlaylist => 'Slett spilleliste';

  @override
  String get deletePlaylistMessage =>
      'Vil du slette denne spillelisten fra serveren?';

  @override
  String get deleteItemMessage => 'Vil du slette dette elementet fra serveren?';

  @override
  String get failedToDeletePlaylist => 'Kunne ikke slette spillelisten';

  @override
  String get failedToDeleteItem => 'Kunne ikke slette elementet';

  @override
  String failedToDeleteItemWithError(String error) {
    return 'Slettingen mislyktes med følgende feil: $error';
  }

  @override
  String get renamePlaylist => 'Gi nytt navn til spilleliste';

  @override
  String get playlistName => 'Spillelistenavn';

  @override
  String get deleteDownloadedAlbum => 'Slett nedlastet album';

  @override
  String deleteDownloadedTracksMessage(String title) {
    return 'Vil du slette nedlastede spor for «$title»?';
  }

  @override
  String get downloadedTracksDeleted => 'Nedlastede spor slettet';

  @override
  String get downloadedTracksDeleteFailed =>
      'Noen nedlastede spor kunne ikke slettes';

  @override
  String get noTracksLoaded => 'Ingen spor lastet';

  @override
  String noItemsLoaded(String itemLabel) {
    return 'Ingen $itemLabel lastet inn';
  }

  @override
  String downloadingTitle(String title, int count) {
    return 'Laster ned $title ($count elementer)...';
  }

  @override
  String deleteConfirmMessage(String name) {
    return 'Er du sikker på at du vil slette «$name» fra serveren? Denne handlingen kan ikke angres.';
  }

  @override
  String get itemDeleted => 'Element slettet';

  @override
  String get noPlayableTrailerFound => 'Fant ingen spillbar trailer.';

  @override
  String unsupportedBookFormat(String extension) {
    return 'Bokformatet støttes ikke: .$extension';
  }

  @override
  String get audioTrack => 'Lydspor';

  @override
  String get noOtherAudioTracks => 'Ingen andre lydspor';

  @override
  String get subtitleTrack => 'Undertekstspor';

  @override
  String get none => 'Ingen';

  @override
  String get downloadSubtitlesLabel => 'Last ned undertekster...';

  @override
  String get searchOpenSubtitlesPlugin => 'Søk med OpenSubtitles-plugin';

  @override
  String get downloadSubtitles => 'Last ned undertekster';

  @override
  String get searchingSubtitles => 'Søkker etter undertekster…';

  @override
  String get fetchingSubtitles => 'Henter undertekster';

  @override
  String get downloadingSubtitle => 'Laster ned undertekst…';

  @override
  String get selectedSubtitleInvalid => 'Den valgte underteksten er ugyldig.';

  @override
  String subtitleDownloadedSelected(String name) {
    return 'Undertekst lastet ned og valgt: $name';
  }

  @override
  String get subtitleDownloadedPending =>
      'Undertekst lastet ned. Det kan ta et øyeblikk å vises mens Jellyfin oppdaterer elementet.';

  @override
  String noRemoteSubtitlesFound(String language) {
    return 'Fant ingen eksterne undertekster for $language.';
  }

  @override
  String get selectVersion => 'Velg Versjon';

  @override
  String versionNumber(int number) {
    return 'Versjon $number';
  }

  @override
  String get downloadAllQuality => 'Last ned alle — kvalitet';

  @override
  String get downloadQuality => 'Last ned kvalitet';

  @override
  String get downloadQualityHigh => 'Høy';

  @override
  String get downloadQualityMedium => 'Middels';

  @override
  String get downloadQualityLow => 'Lav';

  @override
  String get downloadQualityMobile => 'Mobil';

  @override
  String get originalFileNoReencoding => 'Originalfil, ingen omkoding';

  @override
  String get originalFilesNoReencoding => 'Originalfiler, ingen omkoding';

  @override
  String get noEpisodesLoaded => 'Ingen episoder er lastet inn';

  @override
  String get downloadScopeTitle => 'Velg hva som skal lastes ned';

  @override
  String get downloadAllEpisodes => 'Alle episoder';

  @override
  String get downloadUnwatchedEpisodes => 'Alle usette episoder';

  @override
  String get downloadAllMovies => 'Alle filmer';

  @override
  String get downloadUnwatchedMovies => 'Alle usette filmer';

  @override
  String get downloadAllItems => 'Alle elementer';

  @override
  String get downloadUnwatchedItems => 'Alle usette elementer';

  @override
  String get downloadScopeLoading => 'Laster inn elementer...';

  @override
  String get downloadScopeLoadFailed =>
      'Kunne ikke laste inn elementer for nedlasting';

  @override
  String downloadEstimateTotal(String size) {
    return '~$size totalt';
  }

  @override
  String downloadBytesOfTotal(String received, String total) {
    return '$received av $total';
  }

  @override
  String downloadSpeed(String speed) {
    return '$speed/s';
  }

  @override
  String downloadSizeTotal(String size) {
    return '$size totalt';
  }

  @override
  String downloadEstimateUnknownCount(int count) {
    return '$count ukjent';
  }

  @override
  String downloadingItem(String name, String quality) {
    return 'Laster ned $name ($quality)...';
  }

  @override
  String get deleteDownloadedFiles => 'Slett nedlastede filer';

  @override
  String deleteLocalFilesMessage(String typeLabel) {
    return 'Vil du slette lokale filer for $typeLabel?\n\nDette frigjør lagringsplass. Du kan laste dem ned igjen senere.';
  }

  @override
  String get downloadedFilesDeleted => 'Nedlastede filer slettet';

  @override
  String get failedToDeleteFiles => 'Kunne ikke slette filer';

  @override
  String get deleteFiles => 'Slett filer';

  @override
  String get director => 'DIREKTØR';

  @override
  String get starring => 'I HOVEDROLLENE';

  @override
  String get directors => 'REGISSØRER';

  @override
  String get writer => 'MANUSFORFATTER';

  @override
  String get writers => 'MANUSFORFATTERE';

  @override
  String get episodeDirector => 'Episoderegissør';

  @override
  String episodeDirectorWithRole(String role) {
    return '$role (episoderegissør)';
  }

  @override
  String get episodeWriter => 'Episodeforfatter';

  @override
  String episodeWriterWithRole(String role) {
    return '$role (episodeforfatter)';
  }

  @override
  String get guestStar => 'Gjesteskuespiller';

  @override
  String guestStarWithRole(String role) {
    return '$role (gjesteskuespiller)';
  }

  @override
  String get studio => 'STUDIO';

  @override
  String studioMoreCount(int count) {
    return '+$count til';
  }

  @override
  String totalEpisodes(int count) {
    return '$count episoder';
  }

  @override
  String episodeProgress(int watched, int total) {
    return '$watched / $total';
  }

  @override
  String episodeLabel(int number) {
    return 'Episode $number';
  }

  @override
  String chapterNumber(int number) {
    return 'Kapittel $number';
  }

  @override
  String trackCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count spor',
      one: '1 spor',
    );
    return '$_temp0';
  }

  @override
  String chapterCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kapitler',
      one: '1 kapittel',
    );
    return '$_temp0';
  }

  @override
  String born(String date) {
    return 'Født $date';
  }

  @override
  String died(String date) {
    return 'Død $date';
  }

  @override
  String age(int age) {
    return 'Alder $age';
  }

  @override
  String get showLess => 'Vis mindre';

  @override
  String get readMore => 'Les mer';

  @override
  String get shuffle => 'Tilfeldig';

  @override
  String get shuffleAll => 'Bland alle';

  @override
  String get shuffleAllMusic => 'Spill all musikk i tilfeldig rekkefølge';

  @override
  String get carSignInPrompt => 'Logg på Moonfin på telefonen';

  @override
  String get carServerUnreachable => 'Får ikke kontakt med serveren';

  @override
  String get carListenNow => 'Lytt nå';

  @override
  String get carRecentlyPlayed => 'Nylig avspilt';

  @override
  String get carInstantMix => 'Hurtigmiks';

  @override
  String downloadsCount(int count) {
    return '$count nedlastinger';
  }

  @override
  String get perfectMatch => 'Perfekt match';

  @override
  String get aiTranslated => 'KI-oversatt';

  @override
  String get machineTranslated => 'Maskinoversatt';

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
    return 'Ekstern undertekst $action krever Jellyfin-tillatelsen for undertekstadministrasjon for denne brukeren.';
  }

  @override
  String remoteSubtitleNotFoundError(String action) {
    return 'Dette elementet ble ikke funnet på serveren for ekstern undertekst $action.';
  }

  @override
  String remoteSubtitleDetailError(String action, String detail) {
    return 'Ekstern undertekst $action mislyktes: $detail';
  }

  @override
  String remoteSubtitleHttpError(String action, int status) {
    return 'Ekstern undertekst $action mislyktes (HTTP $status).';
  }

  @override
  String remoteSubtitleGenericError(String action) {
    return 'Kunne ikke $action eksterne undertekster.';
  }

  @override
  String deleteSeriesFiles(String name) {
    return 'alle nedlastede episoder for «$name»';
  }

  @override
  String get deleteSeasonFiles => 'alle nedlastede episoder i denne sesongen';

  @override
  String get stillWatching => 'Ser du fortsatt?';

  @override
  String get unableToLoadTrailerStream => 'Kan ikke laste trailerstrømmen.';

  @override
  String get trailerTimedOut => 'Traileren ble tidsavbrutt under lasting.';

  @override
  String get playbackFailedForTrailer =>
      'Avspilling mislyktes for denne traileren.';

  @override
  String photoCountOf(int current, int total) {
    return '$current / $total';
  }

  @override
  String get castingUnavailableOffline =>
      'Casting er utilgjengelig under avspilling uten nett.';

  @override
  String castActionFailed(String label, String error) {
    return '$label-handlingen mislyktes: $error';
  }

  @override
  String failedToSetCastVolume(String error) {
    return 'Kunne ikke angi cast-volum: $error';
  }

  @override
  String castControlsTitle(String label) {
    return '$label-kontroller';
  }

  @override
  String get deviceVolume => 'Enhetsvolum';

  @override
  String get unavailable => 'Utilgjengelig';

  @override
  String get pause => 'Pause';

  @override
  String get syncPosition => 'Synkroniseringsposisjon';

  @override
  String stopCast(String label) {
    return 'Stopp $label';
  }

  @override
  String get playerQueue => 'Avspillingskø';

  @override
  String get playerPreviousQueueItem => 'Forrige i køen';

  @override
  String get playerNextQueueItem => 'Neste i køen';

  @override
  String get queueIsEmpty => 'Køen er tom';

  @override
  String trackNumber(int number) {
    return 'Spor $number';
  }

  @override
  String get remotePlayback => 'Fjernavspilling';

  @override
  String get castingToGoogleCast => 'Caster til Google Cast';

  @override
  String get castingViaAirPlay => 'Caster via AirPlay';

  @override
  String get castingViaDlna => 'Caster via DLNA';

  @override
  String secondsCount(int seconds) {
    return '$seconds sekunder';
  }

  @override
  String get longPressToUnlock => 'Langt trykk for å låse opp';

  @override
  String get off => 'Av';

  @override
  String streamTypeFallback(String streamType, int number) {
    return '$streamType $number';
  }

  @override
  String get auto => 'Auto';

  @override
  String bitrateValueMbps(int mbps) {
    return '$mbps Mbps';
  }

  @override
  String bitrateValueKbps(int kbps) {
    return '$kbps kbps';
  }

  @override
  String get audioDelay => 'Lydforsinkelse';

  @override
  String delayMinusMs(int value) {
    return '-$value ms';
  }

  @override
  String delayPlusMs(int value) {
    return '+$value ms';
  }

  @override
  String get subtitleDelay => 'Undertekstforsinkelse';

  @override
  String get reset => 'Tilbakestill';

  @override
  String get unknown => 'Ukjent';

  @override
  String get unknownSize => 'Ukjent størrelse';

  @override
  String get unknownCodec => 'Ukjent kodek';

  @override
  String get playbackInformation => 'Avspillingsinformasjon';

  @override
  String get showMpvStats => 'Vis mpv-statistikk (Shift+I)';

  @override
  String get hideMpvStats => 'Skjul mpv-statistikk (Shift+I)';

  @override
  String get showPlaybackStats => 'Vis avspillingsstatistikk';

  @override
  String get hidePlaybackStats => 'Skjul avspillingsstatistikk';

  @override
  String get playbackStatsNetworkActivity => 'Nettverksaktivitet';

  @override
  String get playbackStatsBufferHealth => 'Bufferstatus';

  @override
  String get playbackStatsBufferMemory => 'Bufferminne';

  @override
  String get playbackStatsRebuffers => 'Bufferpauser';

  @override
  String get keyboardShortcutsTitle => 'Tastatursnarveier';

  @override
  String get keyboardShortcutsSubtitle =>
      'Taster for appen, videospilleren og leseren';

  @override
  String get keyboardShortcutsPlayerHint =>
      'Trykk på ? eller F1 mens en video spilles av for å se denne listen uten å forlate spilleren.';

  @override
  String get keyboardShortcutsSectionApp => 'Overalt';

  @override
  String get keyboardShortcutsSectionAppScope => 'På alle skjermer';

  @override
  String get keyboardShortcutsSectionPlayer => 'Videospiller';

  @override
  String get keyboardShortcutsSectionPlayerScope =>
      'Mens en video er åpen, spilles av eller er satt på pause';

  @override
  String get keyboardShortcutsSectionReader => 'Bok- og tegneserieleser';

  @override
  String get keyboardShortcutsSectionReaderScope =>
      'Mens du leser en bok eller tegneserie';

  @override
  String get keyNameArrowKeys => 'Piltaster';

  @override
  String get keyNameSpace => 'Mellomrom';

  @override
  String get keyNameEnter => 'Enter';

  @override
  String get keyNameEsc => 'Esc';

  @override
  String get keyNameBackspace => 'Tilbake';

  @override
  String get keyNameDelete => 'Slett';

  @override
  String get keyNamePageUp => 'Page Up';

  @override
  String get keyNamePageDown => 'Page Down';

  @override
  String get keyNameHome => 'Hjem';

  @override
  String get keyNameEnd => 'Slutt';

  @override
  String get keyNameShift => 'Shift';

  @override
  String get keyNameCtrl => 'Ctrl';

  @override
  String get keyNameAlt => 'Alt';

  @override
  String get keyNameScrollWheel => 'Rullehjul';

  @override
  String get shortcutMoveFocus => 'Flytt mellom elementer';

  @override
  String get shortcutActivate => 'Åpne det valgte elementet';

  @override
  String get shortcutGoBack => 'Gå tilbake';

  @override
  String get shortcutToggleFullscreen => 'Fullskjerm på eller av';

  @override
  String get shortcutQuit => 'Avslutt Moonfin';

  @override
  String get shortcutPlayPause => 'Spill av eller pause';

  @override
  String get shortcutShowControlsOrPlayPause =>
      'Vis kontroller, eller spill av/pause hvis de vises';

  @override
  String get shortcutSeekBack => 'Spol tilbake (hold inne for større hopp)';

  @override
  String get shortcutSeekForward => 'Spol fremover (hold inne for større hopp)';

  @override
  String get shortcutVolumeUp => 'Volum opp';

  @override
  String get shortcutVolumeDown => 'Volum ned';

  @override
  String get shortcutMute => 'Demp eller slå på lyden';

  @override
  String get shortcutToggleSubtitles => 'Undertekster på eller av';

  @override
  String get shortcutSlower => 'Senk hastigheten';

  @override
  String get shortcutFaster => 'Øk hastigheten';

  @override
  String get shortcutPlaybackInfo => 'Vis avspillingsinformasjon';

  @override
  String get shortcutMpvStats => 'mpv-statistikk på eller av';

  @override
  String get shortcutRecropBlackBars => 'Beskjær svarte felt på nytt';

  @override
  String get shortcutLeaveFullscreenOrStop =>
      'Avslutt fullskjerm, eller stopp hvis ikke i fullskjerm';

  @override
  String get shortcutHideControls => 'Skjul kontroller';

  @override
  String get shortcutStopPlayback => 'Stopp avspilling';

  @override
  String get shortcutNextItem => 'Neste element';

  @override
  String get shortcutPreviousItem => 'Forrige element';

  @override
  String get shortcutSkipSegment =>
      'Hopp over intro eller rulletekst når det tilbys';

  @override
  String get shortcutShowShortcuts => 'Vis denne listen';

  @override
  String get shortcutNextPage => 'Neste side';

  @override
  String get shortcutPreviousPage => 'Forrige side';

  @override
  String get shortcutScrollPage => 'Rull på siden (e-bøker)';

  @override
  String get shortcutFirstPage => 'Første side, eller starten av kapittelet';

  @override
  String get shortcutLastPage => 'Siste side, eller slutten av kapittelet';

  @override
  String get shortcutZoom => 'Zoom inn eller ut (tegneserier)';

  @override
  String get shortcutResetZoom => 'Tilbakestill zoom (tegneserier)';

  @override
  String get playback => 'Avspilling';

  @override
  String get playMethod => 'Spillemetode';

  @override
  String get directPlay => 'Direkte spill';

  @override
  String get directStream => 'Direktestrøm';

  @override
  String get transcoding => 'Omkoding';

  @override
  String get transcodeReasons => 'Årsaker til omkoding';

  @override
  String get player => 'Avspiller';

  @override
  String get container => 'Container';

  @override
  String get bitrate => 'Bitrate';

  @override
  String get video => 'Video';

  @override
  String get resolution => 'Oppløsning';

  @override
  String get hdr => 'HDR';

  @override
  String get videoRenderer => 'Videogjengiver';

  @override
  String get videoRendererDescription =>
      'Eget vindu gir jevnest bevegelse og sender HDR uendret til skjermen. Prøv et annet alternativ hvis det oppstår problemer med videoen.';

  @override
  String get videoRendererNativeWindow => 'Eget vindu (anbefalt)';

  @override
  String get videoRendererNativeHdrOnly => 'Eget vindu kun for HDR';

  @override
  String get videoRendererInApp => 'I appen (eldre)';

  @override
  String get track => 'Spor';

  @override
  String get channels => 'Kanaler';

  @override
  String get format => 'Format';

  @override
  String get external => 'Utvendig';

  @override
  String get embedded => 'Innebygd';

  @override
  String castSessionError(String protocol) {
    return 'Øktfeil for $protocol';
  }

  @override
  String failedToLoadBookDetails(String error) {
    return 'Kunne ikke laste inn bokdetaljer: $error';
  }

  @override
  String get epubUnavailableOnPlatform =>
      'EPUB-gjengivelse i appen er ikke tilgjengelig på denne plattformen ennå.';

  @override
  String get bookReadingUnavailableTitle => 'Bøker kan ikke leses på Apple TV';

  @override
  String get bookReadingUnavailableMessage =>
      'Åpne den i Moonfin på telefon, nettbrett eller datamaskin for å lese den. Lydbøker kan fortsatt spilles av her.';

  @override
  String formatCannotRenderInApp(String extension) {
    return 'Dette formatet (.$extension) kan ikke vises i appen ennå.';
  }

  @override
  String get embeddedRenderingUnavailable =>
      'Innebygd dokumentgjengivelse er utilgjengelig på denne plattformen.';

  @override
  String get couldNotOpenExternalViewer => 'Kunne ikke åpne ekstern viewer.';

  @override
  String failedToOpenInAppReader(String error) {
    return 'Kunne ikke åpne leseren i appen: $error';
  }

  @override
  String bookmarkAlreadySaved(String label) {
    return 'Bokmerket er allerede lagret ved $label.';
  }

  @override
  String bookmarkAdded(String label) {
    return 'Bokmerke lagt til: $label';
  }

  @override
  String get noBookmarksYet =>
      'Ingen bokmerker ennå.\nTrykk på bokmerkeikonet mens du leser for å lagre posisjonen din.';

  @override
  String get noTableOfContentsAvailable =>
      'Ingen innholdsfortegnelse tilgjengelig';

  @override
  String pageLabel(int number) {
    return 'Side $number';
  }

  @override
  String get position => 'Posisjon';

  @override
  String get bookReader => 'Bokleser';

  @override
  String formatExtension(String extension) {
    return 'Format: .$extension';
  }

  @override
  String percentRead(String percent) {
    return '$percent % lest';
  }

  @override
  String get updating => 'Oppdaterer...';

  @override
  String get markUnread => 'Merk som ulest';

  @override
  String get markAsRead => 'Merk som lest';

  @override
  String get reloadReader => 'Last inn leseren på nytt';

  @override
  String get noPagesFound => 'Ingen sider funnet.';

  @override
  String get failedToDecodePageImage => 'Kunne ikke dekode sidebildet.';

  @override
  String resetZoom(String zoom) {
    return 'Tilbakestill zoom (${zoom}x)';
  }

  @override
  String get singlePage => 'Enkeltside';

  @override
  String get twoPageSpread => 'Oppslag på to sider';

  @override
  String get addBookmark => 'Legg til bokmerke';

  @override
  String get bookmarksEllipsis => 'Bokmerker...';

  @override
  String get markedAsRead => 'Merket som lest';

  @override
  String get markedAsUnread => 'Merket som ulest';

  @override
  String failedToUpdateReadState(String error) {
    return 'Kunne ikke oppdatere lesestatus: $error';
  }

  @override
  String get themeSystem => 'Tema: System';

  @override
  String get themeLight => 'Tema: Lys';

  @override
  String get themeDark => 'Tema: Mørkt';

  @override
  String get themeSepia => 'Tema: Sepia';

  @override
  String get invertColorsFixedLayout => 'Inverter farger (fast layout)';

  @override
  String get invertColorsPdf => 'Inverter farger (PDF)';

  @override
  String get preparingInAppReader => 'Forbereder leser i appen ...';

  @override
  String get pdfDataNotAvailable => 'PDF-data ikke tilgjengelig.';

  @override
  String get readerFallbackModeActive => 'Leser-reservemodus er aktiv';

  @override
  String platformCannotHostDocumentEngine(String extension) {
    return 'Denne plattformen kan ikke kjøre den innebygde dokumentmotoren for $extension-filer.';
  }

  @override
  String get reloadReaderPlatformHint =>
      'Bruk Reload Reader etter at du har byttet til et støttet plattformmål (Android, iOS, macOS).';

  @override
  String get openExternally => 'Åpne eksternt';

  @override
  String get noEpubChaptersFound => 'Ingen EPUB-kapitler funnet.';

  @override
  String get readerNotReady => 'Leseren er ikke klar.';

  @override
  String get seriesRecordings => 'Serieopptak';

  @override
  String get now => 'Nå';

  @override
  String get sports => 'Sport';

  @override
  String get news => 'Nyheter';

  @override
  String get kids => 'Barn';

  @override
  String get premiere => 'Premiere';

  @override
  String get guideRepeatBadge => 'Gjenta';

  @override
  String get guideTimeline => 'Guide Tidslinje';

  @override
  String failedToLoadGuide(String error) {
    return 'Kunne ikke laste inn guiden: $error';
  }

  @override
  String get noChannelsFound => 'Ingen kanaler funnet';

  @override
  String get noProgramData => 'Ingen programdata';

  @override
  String get liveBadge => 'BO';

  @override
  String get liveTvJumpToLive => 'Hopp til direkte';

  @override
  String guideNextProgram(String time, String title) {
    return 'Neste: $time  $title';
  }

  @override
  String guideMinutesLeft(int minutes) {
    return '$minutes min igjen';
  }

  @override
  String guideHoursLeft(int hours) {
    return '$hours t igjen';
  }

  @override
  String guideHoursMinutesLeft(int hours, int minutes) {
    return '$hours t $minutes min igjen';
  }

  @override
  String get movie => 'Film';

  @override
  String get removedFromFavoriteChannels => 'Fjernet fra favorittkanaler';

  @override
  String get addedToFavoriteChannels => 'Lagt til favorittkanaler';

  @override
  String get failedToUpdateFavoriteChannel =>
      'Kunne ikke oppdatere favorittkanalen';

  @override
  String get unfavoriteChannel => 'Kanal som ikke er favoritt';

  @override
  String get favoriteChannel => 'Favoritt kanal';

  @override
  String get record => 'Ta opp';

  @override
  String nextSeriesRecording(String dateTime) {
    return 'Neste serieopptak: $dateTime';
  }

  @override
  String get noUpcomingSeriesRecording =>
      'Serieopptak er planlagt, men programguiden har ingen kommende episoder';

  @override
  String get seriesRecordingSkipsShowing =>
      'Serieopptaket hopper over denne sendingen';

  @override
  String get seriesRecordingEpisodesQuestion => 'Hvilke episoder skal tas opp?';

  @override
  String get seriesRecordingAllEpisodes => 'Alle episoder';

  @override
  String get seriesRecordingAllEpisodesDescription =>
      'Alle sendinger, inkludert repriser';

  @override
  String get seriesRecordingNotRecordedEpisodes =>
      'Episoder som ikke allerede er tatt opp';

  @override
  String get seriesRecordingNotRecordedEpisodesDescription =>
      'Hopper over episoder som allerede finnes i biblioteket ditt, og tar opp hver episode én gang';

  @override
  String get seriesRecordingNewEpisodesOnly => 'Kun nye episoder';

  @override
  String get seriesRecordingNewEpisodesOnlyDescription =>
      'Kun førstegangssendinger, ingen repriser';

  @override
  String get seriesRecordingSettings => 'Serieinnstillinger';

  @override
  String get seriesRecordingUpdated => 'Serieopptak oppdatert';

  @override
  String get failedToUpdateSeriesRecording =>
      'Kunne ikke oppdatere serieopptaket';

  @override
  String get recordCurrentEpisode => 'Ta opp denne episoden';

  @override
  String get recordCurrentProgram => 'Ta opp dette programmet';

  @override
  String get cancelCurrentRecording => 'Avbryt dette opptaket';

  @override
  String get cancelRecordingAction => 'Avbryt opptak';

  @override
  String get programSetToRecord => 'Programmet er satt opp for opptak';

  @override
  String get recordingCancelled => 'Opptaket er avbrutt';

  @override
  String get unableToCreateRecording => 'Kan ikke opprette opptak';

  @override
  String get recordSeries => 'Ta opp serie';

  @override
  String get seriesSetToRecord => 'Serie satt til opptak';

  @override
  String get seriesRecordingCancelled => 'Serieopptak avbrutt';

  @override
  String get unableToCreateSeriesRecording => 'Kunne ikke opprette serieopptak';

  @override
  String get watch => 'Se på';

  @override
  String get watchChannelLive => 'Se kanalen direkte';

  @override
  String get liveTvWatchFromStart => 'Se fra starten';

  @override
  String get liveTvRecordingFromStartPrompt =>
      'Dette programmet tas opp, så du kan se det fra begynnelsen.';

  @override
  String get close => 'Lukk';

  @override
  String failedToPlayChannel(String name) {
    return 'Kunne ikke spille av $name';
  }

  @override
  String get playbackStreamLost =>
      'Avspillingen stoppet og kunne ikke gjenopprettes.';

  @override
  String get playbackVideoUnsupported =>
      'Denne enheten kan ikke spille av dette videoformatet. Prøv en ekstern spiller.';

  @override
  String liveReconnecting(int attempt, int total) {
    return 'Kobler til på nytt… ($attempt av $total)';
  }

  @override
  String playerMatchingDisplayRate(String fps) {
    return 'Tilpasser skjermen til $fps fps…';
  }

  @override
  String get playerLoadingStream => 'Laster inn strøm...';

  @override
  String get playerStoppingPrevious => 'Stopper forrige avspilling...';

  @override
  String get playerRestoringPosition => 'Gjenoppretter posisjon...';

  @override
  String get failedToLoadRecordings => 'Kunne ikke laste inn opptak';

  @override
  String get scheduledInNext24Hours => 'Planlagt i neste 24 timer';

  @override
  String get recentRecordings => 'Nylige opptak';

  @override
  String get tvSeries => 'TV-serier';

  @override
  String get failedToLoadSchedule => 'Kunne ikke laste inn tidsplanen';

  @override
  String get noScheduledRecordings => 'Ingen planlagte opptak';

  @override
  String get cancelRecording => 'Vil du avbryte opptaket?';

  @override
  String cancelScheduledRecordingOf(String name) {
    return 'Vil du avbryte det planlagte opptaket av «$name»?';
  }

  @override
  String get no => 'Nei';

  @override
  String get yesCancel => 'Ja, avbryt';

  @override
  String get failedToCancelRecording => 'Kunne ikke avbryte opptaket';

  @override
  String get failedToLoadSeriesRecordings => 'Kunne ikke laste inn serieopptak';

  @override
  String get noSeriesRecordings => 'Ingen serieopptak';

  @override
  String get cancelSeriesRecording => 'Avbryt serieopptak';

  @override
  String get cancelSeriesRecordingQuestion => 'Vil du avbryte serieopptak?';

  @override
  String stopRecordingName(String name) {
    return 'Vil du stoppe opptaket av «$name»?';
  }

  @override
  String get failedToCancelSeriesRecording => 'Kunne ikke avbryte serieopptak';

  @override
  String get searchThisLibrary => 'Søk i dette biblioteket...';

  @override
  String get searchEllipsis => 'Søk...';

  @override
  String noResultsForQuery(String query) {
    return 'Ingen resultater for «$query»';
  }

  @override
  String searchFailedError(String error) {
    return 'Søket mislyktes: $error';
  }

  @override
  String searchStillSearching(String sources) {
    return 'Søker fortsatt i $sources';
  }

  @override
  String get seerr => 'Seerr';

  @override
  String get seerrAccountType => 'Seerr-kontotype';

  @override
  String get jellyfinAccount => 'Jellyfin';

  @override
  String get localAccount => 'Lokalt';

  @override
  String get savedMedia => 'Lagrede medier';

  @override
  String get tvShows => 'TV-programmer';

  @override
  String get music => 'Musikk';

  @override
  String get musicAlbums => 'Musikkalbum';

  @override
  String get noMediaInFilter => 'Ingen media i dette filteret';

  @override
  String get noDownloadedMediaYet => 'Ingen nedlastede medier ennå';

  @override
  String get browseLibrary => 'Bla gjennom biblioteket';

  @override
  String get deleteDownload => 'Slett nedlasting';

  @override
  String removeItemAndFiles(String name) {
    return 'Vil du fjerne «$name» og filene?';
  }

  @override
  String tracksCount(int count) {
    return '$count spor';
  }

  @override
  String get album => 'Album';

  @override
  String get playAlbum => 'Spill album';

  @override
  String failedToLoadAlbum(String error) {
    return 'Kunne ikke laste inn albumet: $error';
  }

  @override
  String noDownloadedTracksForAlbum(String name) {
    return 'Fant ingen nedlastede spor for $name.';
  }

  @override
  String get season => 'Sesong';

  @override
  String get errorLoadingEpisodes => 'Feil ved innlasting av episoder';

  @override
  String get noDownloadedEpisodes => 'Ingen nedlastede episoder';

  @override
  String get deleteEpisode => 'Slett episode';

  @override
  String removeName(String name) {
    return 'Vil du fjerne «$name»?';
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
    return 'Episode $number';
  }

  @override
  String episodeRangeLabel(int first, int last) {
    return 'Episode $first-$last';
  }

  @override
  String get seriesNotFound => 'Finner ikke serien';

  @override
  String get errorLoadingSeries => 'Feil ved innlasting av serien';

  @override
  String get downloadedEpisodes => 'Nedlastede episoder';

  @override
  String seasonNumber(int number) {
    return 'Sesong $number';
  }

  @override
  String seasonChip(int number) {
    return 'S$number';
  }

  @override
  String get specials => 'Spesialtilbud';

  @override
  String get deleteSeason => 'Slett sesong';

  @override
  String deleteAllEpisodesInSeason(String season) {
    return 'Vil du slette alle nedlastede episoder i $season?';
  }

  @override
  String episodeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count episoder',
      one: '1 episode',
    );
    return '$_temp0';
  }

  @override
  String get storageManagement => 'Lagringshåndtering';

  @override
  String get storageBreakdown => 'Lagringssammenbrudd';

  @override
  String get downloadedItems => 'Nedlastede elementer';

  @override
  String get activeDownloads => 'Aktive nedlastinger';

  @override
  String savedMediaCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementer',
      one: '1 element',
    );
    return '$_temp0';
  }

  @override
  String savedMediaOfLimit(String used, String limit) {
    return '$used av $limit';
  }

  @override
  String get savedMediaSelectItems => 'Velg elementer';

  @override
  String get savedMediaNoDownloads => 'Ingenting lagret ennå';

  @override
  String get savedMediaNoDownloadsDetail =>
      'Nedlastinger du starter, vises her og kan spilles av uten tilkobling.';

  @override
  String get savedMediaNoActiveDownloads => 'Ingenting lastes ned nå';

  @override
  String get savedMediaNoResults => 'Ingen nedlastinger samsvarer med søket';

  @override
  String get savedMediaPlayFromStart => 'Spill av fra starten';

  @override
  String get savedMediaGoToDetails => 'Gå til detaljer';

  @override
  String get savedMediaDeleteDownload => 'Slett nedlasting';

  @override
  String savedMediaDeleteSeason(String season) {
    return 'Slett $season';
  }

  @override
  String savedMediaDeleteEpisodes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Slett $count episoder',
      one: 'Slett 1 episode',
    );
    return '$_temp0';
  }

  @override
  String get savedMediaOpenShow => 'Åpne serie';

  @override
  String get savedMediaPlayNextUnwatched => 'Spill av neste usette';

  @override
  String get savedMediaRead => 'Lese';

  @override
  String get savedMediaCancelDownload => 'Avbryt nedlasting';

  @override
  String get sortBySize => 'Størrelse';

  @override
  String get sortByName => 'Navn';

  @override
  String get sortByDateAdded => 'Dato lagt til';

  @override
  String get storageLimit => 'Lagringsgrense';

  @override
  String get noLimit => 'Ingen grense';

  @override
  String get deleteAllDownloads => 'Slett alle nedlastinger';

  @override
  String get deleteAllDownloadsWarning =>
      'Dette vil fjerne alle nedlastede mediefiler og kan ikke angres.';

  @override
  String get deleteAll => 'Slett alle';

  @override
  String get deleteSelected => 'Slett valgte';

  @override
  String deleteSelectedCount(int count) {
    return 'Vil du slette $count nedlastede elementer?';
  }

  @override
  String get musicAndAudiobooks => 'Musikk og lydbøker';

  @override
  String get images => 'Bilder';

  @override
  String get database => 'Database';

  @override
  String ofStorageLimit(String limit) {
    return 'av grensen på $limit';
  }

  @override
  String get settings => 'Innstillinger';

  @override
  String get settingsSearchHint => 'Søk i innstillinger';

  @override
  String get authentication => 'Autentisering';

  @override
  String get autoLoginServerManagement =>
      'Automatisk pålogging, serveradministrasjon';

  @override
  String get pinCode => 'PIN-kode';

  @override
  String get setUpPinCodeProtection => 'Sett opp PIN-kodebeskyttelse';

  @override
  String get parentalControls => 'Foreldrekontroll';

  @override
  String get contentRatingRestrictions => 'Begrensninger for innholdsvurdering';

  @override
  String get bitRateResolutionBehavior => 'Bitrate, oppløsning, oppførsel';

  @override
  String get languageSizeAppearance => 'Språk, størrelse, utseende';

  @override
  String get qualityStorage => 'Kvalitet, lagring';

  @override
  String get mediaRequestIntegration => 'Integrasjon av mediaforespørsel';

  @override
  String get switchServer => 'Bytt server';

  @override
  String get signOut => 'Logg ut';

  @override
  String get versionLicenses => 'Versjon, lisenser';

  @override
  String get account => 'Konto';

  @override
  String get signInAndSecurity => 'Innlogging og sikkerhet';

  @override
  String get administration => 'Administrasjon';

  @override
  String get serverSettingsUsersLibraries =>
      'Serverinnstillinger, brukere, biblioteker';

  @override
  String get customization => 'Tilpasning';

  @override
  String get themeAndLayout => 'Tema og layout';

  @override
  String get videoAndSubtitles => 'Video og undertekster';

  @override
  String get pluginAndRequests => 'Plugin og forespørsler';

  @override
  String get customizeAccountPlaybackInterface =>
      'Tilpass konto, avspilling og grensesnittadferd';

  @override
  String optionsCount(int count) {
    return '$count alternativer';
  }

  @override
  String get themeAndAppearance => 'Tema og utseende';

  @override
  String get focusBorderColor => 'Fokuser kantfarge';

  @override
  String get focusColorThemeDefault => 'Temastandard';

  @override
  String get watchedIndicators => 'Sette indikatorer';

  @override
  String get showPosterLabels => 'Plakatetiketter';

  @override
  String get showPosterLabelsSubtitle =>
      'Vis merkene på plakater, for eksempel 4K eller HDR.';

  @override
  String get always => 'Alltid';

  @override
  String get mixedRowsOnly => 'Kun blandede rader';

  @override
  String get hideUnwatched => 'Skjul uovervåket';

  @override
  String get episodesOnly => 'Kun episoder';

  @override
  String get never => 'Aldri';

  @override
  String get focusExpansionAnimation => 'Fokus utvidelsesanimasjon';

  @override
  String get desktopUiScale => 'Desktop UI-skala';

  @override
  String get scaleFocusedCards =>
      'Skaler fokuserte eller svevende kort og fliser';

  @override
  String get seriesThumbnails => 'Serieminiatyrbilder';

  @override
  String get seriesThumbnailsDescription =>
      'Bare episoder: bruk seriegrafikk som samsvarer med hver radbildetype.';

  @override
  String get homeRowInfoOverlay => 'Hjem Rad Info Overlay';

  @override
  String get showTitleMetadataOnHomeRows =>
      'Vis tittel og metadata når du blar gjennom hjemmerader';

  @override
  String get clockDisplay => 'Klokkevisning';

  @override
  String get inMenus => 'I Menyer';

  @override
  String get inVideo => 'I video';

  @override
  String get seasonalEffects => 'Sesongeffekter';

  @override
  String get seasonalEffectsDescription =>
      'Visuelle effekter og sesongmessige dekorasjoner';

  @override
  String get loadingAnimation => 'Innlastingsanimasjon';

  @override
  String get loadingAnimationDescription =>
      'Tilpass lasteanimasjonene som brukes i hele Moonfin';

  @override
  String get loadingAnimationConfiguration =>
      'Oppsett for innlastingsanimasjon';

  @override
  String get loadingAnimationImage => 'Bilde';

  @override
  String get loadingAnimationImageMoonfinLogo => 'Moonfin-logo';

  @override
  String get loadingAnimationImageSpinner => 'Lastehjul';

  @override
  String get loadingAnimationImageRunner => 'Løper';

  @override
  String get loadingAnimationImageMoonPhases => 'Månefaser';

  @override
  String get loadingAnimationImageMoonfinPhases => 'Moonfin-faser';

  @override
  String get loadingAnimationImageNeonfinPhases => 'Neonfin-faser';

  @override
  String get loadingAnimationSize => 'Animasjonsstørrelse';

  @override
  String get loadingAnimationSizeThumbnail => 'Miniatyrbilde';

  @override
  String get loadingAnimationSizeSmall => 'Liten';

  @override
  String get loadingAnimationSizeMedium => 'Middels';

  @override
  String get loadingAnimationSizeLarge => 'Stor';

  @override
  String get loadingAnimationPosition => 'Animasjonsposisjon';

  @override
  String get loadingAnimationPositionTopLeft => 'Øverst til venstre';

  @override
  String get loadingAnimationPositionTopCenter => 'Øverst i midten';

  @override
  String get loadingAnimationPositionTopRight => 'Øverst til høyre';

  @override
  String get loadingAnimationPositionMiddleLeft => 'Midt til venstre';

  @override
  String get loadingAnimationPositionMiddle => 'Midten';

  @override
  String get loadingAnimationPositionMiddleRight => 'Midt til høyre';

  @override
  String get loadingAnimationPositionBottomLeft => 'Nederst til venstre';

  @override
  String get loadingAnimationPositionBottomCenter => 'Nederst i midten';

  @override
  String get loadingAnimationPositionBottomRight => 'Nederst til høyre';

  @override
  String get loadingAnimationPositionBouncing => 'Sprettende';

  @override
  String get loadingAnimationSpeed => 'Animasjonshastighet';

  @override
  String get loadingAnimationSpeedSlow => 'Langsom';

  @override
  String get loadingAnimationSpeedModerate => 'Moderat';

  @override
  String get loadingAnimationSpeedFast => 'Rask';

  @override
  String get loadingAnimationSpeedUltra => 'Ultra';

  @override
  String get showLoadingAnimationText => 'Vis tekst';

  @override
  String get loadingAnimationPreview => 'Forhåndsvisning';

  @override
  String get snow => 'Snø';

  @override
  String get fireworks => 'Fyrverkeri';

  @override
  String get confetti => 'Konfetti';

  @override
  String get fallingLeaves => 'Fallende blader';

  @override
  String get seasonalChristmas => 'Jul';

  @override
  String get seasonalPetals => 'Vårblomster';

  @override
  String get seasonalFireflies => 'Ildfluer';

  @override
  String get seasonalHalloween => 'Halloween';

  @override
  String get seasonalDensity => 'Tetthet';

  @override
  String get seasonalDensityLight => 'Lett';

  @override
  String get seasonalDensityNormal => 'Normal';

  @override
  String get seasonalDensityHeavy => 'Kraftig';

  @override
  String get seasonalFollower => 'Fokusfølger';

  @override
  String get seasonalFollowerDescription =>
      'Et høytidssymbol, som planchetten til halloween, følger det du velger på Hjem';

  @override
  String get seasonalFollowerPointerDescription =>
      'Et høytidssymbol, som halloween-planchetten, erstatter musepekeren på Hjem';

  @override
  String get seasonalRow => 'Sesongrad';

  @override
  String get seasonalRowDescription =>
      'Vis en rad med høytidsfilmer fra biblioteket ditt, med forslag fra Seerr når det er tilgjengelig.';

  @override
  String get seasonalRowSubtitle => 'Sesongbasert';

  @override
  String get seasonalRowCountry => 'Land';

  @override
  String get seasonalRowCountryAuto => 'Automatisk';

  @override
  String get countryUnitedStates => 'USA';

  @override
  String get countryCanada => 'Canada';

  @override
  String get seasonalRowCountryOther => 'Annen';

  @override
  String get seasonalRowHolidays => 'Høytider';

  @override
  String get seasonalRowHolidaysHint =>
      'Fjern avmerkingen for en høytid for å skjule raden.';

  @override
  String get seasonalRowAllYear => 'Vis hele året';

  @override
  String get seasonalRowAllYearDescription =>
      'Vis en høytidsrad utenom høytidsdatoene også, med en ny avmerket høytid hver dag.';

  @override
  String get holidayNewYear => 'Nyttår';

  @override
  String get holidayValentines => 'Valentinsdagen';

  @override
  String get holidayEaster => 'Påske';

  @override
  String get holidayPride => 'Pride';

  @override
  String get holidayHalloween => 'Halloween';

  @override
  String get holidayThanksgiving => 'Thanksgiving';

  @override
  String get holidayChristmas => 'Julefilmer';

  @override
  String get holidayLunarNewYear => 'Månenyttår';

  @override
  String get holidayDiwali => 'Diwali';

  @override
  String get themeMusic => 'Temamusikk';

  @override
  String get playThemeMusicOnDetailPages =>
      'Spill av temamusikk på detaljsidene';

  @override
  String get themeMusicVolume => 'Temamusikkvolum';

  @override
  String percentValue(int value) {
    return '$value %';
  }

  @override
  String get themeMusicOnHomeRows => 'Temamusikk på Home Rows';

  @override
  String get playWhenBrowsingHomeScreen =>
      'Spill når du surfer på startskjermen';

  @override
  String get loopThemeMusic => 'Gjenta temamusikk';

  @override
  String get loopThemeMusicSubtitle =>
      'Gjenta sporet i stedet for å spille det én gang';

  @override
  String get detailsBackgroundBlur => 'Detaljer Bakgrunnsuskarphet';

  @override
  String get detailsBackgroundOpacity => 'Gjennomsiktighet for detaljbakgrunn';

  @override
  String pixelValue(int value) {
    return '$value px';
  }

  @override
  String get browsingBackgroundBlur => 'Bla gjennom bakgrunnsuskarphet';

  @override
  String get maxStreamingBitrate => 'Maks streaming bitrate';

  @override
  String get maxResolution => 'Maks oppløsning';

  @override
  String get playerZoomMode => 'Spillerzoommodus';

  @override
  String get settingsScrollWheelAction => 'Musehjul';

  @override
  String get settingsScrollWheelActionDescription =>
      'Velg hva rulling med musehjulet over videoen gjør under avspilling.';

  @override
  String get scrollWheelActionOff => 'Av';

  @override
  String get scrollWheelActionSeek => 'Spol (fram / tilbake)';

  @override
  String get scrollWheelActionVolume => 'Volum';

  @override
  String get playerTooltipVolume => 'Volum';

  @override
  String get fit => 'Passe';

  @override
  String get autoCrop => 'Automatisk beskjæring';

  @override
  String get cropBlackBars => 'Beskjær svarte kanter';

  @override
  String get settingsCropBlackBarsDescription =>
      'Oppdag innkodede svarte kanter etter at avspillingen starter, beskjær dem, og fyll skjermen. Beskjær på nytt med zoom-knappen i avspilleren.';

  @override
  String get cropBlackBarsRecropInterval => 'Intervall for ny beskjæring';

  @override
  String get cropBlackBarsOnce => 'Én gang ved start';

  @override
  String get cropBlackBarsEverySecond => 'Hvert sekund';

  @override
  String get settingsCropBlackBarsIntervalDescription =>
      'Følg endringer i sideforholdet under avspilling.';

  @override
  String get playerRecroppingBlackBars => 'Beskjærer svarte kanter på nytt';

  @override
  String get playerBlackBarsCropped => 'Svarte kanter beskåret';

  @override
  String get playerNoBlackBarsFound => 'Fant ingen svarte kanter';

  @override
  String get playerBlackBarsNotDetected =>
      'Kunne ikke oppdage svarte kanter. Prøv igjen i en lysere scene';

  @override
  String get stretch => 'Strekke';

  @override
  String get refreshRateSwitching => 'Bytte av oppdateringsfrekvens';

  @override
  String get disabled => 'Deaktivert';

  @override
  String get manual => 'Manuell';

  @override
  String get autoDetect => 'Automatisk gjenkjenning';

  @override
  String get scaleOnTv => 'Skala på TV';

  @override
  String get scaleOnDevice => 'Skala på enheten';

  @override
  String get trickPlay => 'Trikselek';

  @override
  String get showPreviewThumbnailsWhenSeeking =>
      'Vis forhåndsvisningsminiatyrer når du søker';

  @override
  String get trickplayDisplayStyleSingle => 'Enkelt miniatyrbilde';

  @override
  String get trickplayDisplayStyleStrip => 'Filmstripe';

  @override
  String get trickplayModeFull => 'Fullskjerm';

  @override
  String get trickplaySettingsPreviewHint =>
      'Dra glidebryteren for å forhåndsvise spoling';

  @override
  String get trickplayPreviewScale => 'Størrelse på forhåndsvisning';

  @override
  String get trickplayVerticalOffset => 'Avstand fra fremdriftslinjen';

  @override
  String get trickplayFollowScrubPosition => 'Følg spoleposisjon';

  @override
  String get trickplayFollowScrubPositionSubtitle =>
      'Forhåndsvisningen glir langs fremdriftslinjen mens du spoler, i stedet for å stå midtstilt';

  @override
  String get trickplayPauseWhileScrubbing => 'Pause ved spoling';

  @override
  String get trickplayPauseWhileScrubbingSubtitle =>
      'Avspillingen settes på pause mens du spoler og fortsetter når du trykker på spill av. Slå av dette for å fortsette avspillingen og hoppe rett til det nye tidspunktet';

  @override
  String get showDescriptionOnPause => 'Vis beskrivelse på pause';

  @override
  String get dimVideoShowOverview =>
      'Demp video og vis oversiktstekst mens den er satt på pause';

  @override
  String get showChapterMarkers => 'Kapittelmerker';

  @override
  String get showChapterMarkersDescription =>
      'Merk hvor hvert kapittel starter på fremdriftslinjen';

  @override
  String get osdLockButton => 'OSD-låseknapp';

  @override
  String get osdLockButtonDescription =>
      'Vis en låseknapp som blokkerer berøringsinndata inntil den trykkes lenge';

  @override
  String get playerSwipeGestures => 'Sveip for volum og lysstyrke';

  @override
  String get playerSwipeGesturesDescription =>
      'Sveip opp eller ned i avspilleren for å endre lysstyrken til venstre og volumet til høyre';

  @override
  String get playerSwipeSeek => 'Sveip for å spole';

  @override
  String get playerSwipeSeekDescription =>
      'Sveip til venstre eller høyre i avspilleren for å spole bakover eller fremover mens kontrollene er skjult';

  @override
  String get invertGestureIndicators => 'Speilvend bevegelsesindikatorer';

  @override
  String get invertGestureIndicatorsDescription =>
      'Plasser indikatorene for lysstyrke og volum på samme eller motsatt side av skjermen i forhold til sveipet';

  @override
  String get gestureIndicatorSame => 'Samme';

  @override
  String get gestureIndicatorInverted => 'Speilvendt';

  @override
  String get osdButtons => 'Spillerknapper';

  @override
  String get osdButtonsDescription =>
      'Velg hvilke knapper som vises i avspilleren';

  @override
  String get osdButtonsSectionDescription =>
      'Avspillingskontrollene vises alltid. Alt nedenfor bestemmer du selv, og hver enhetstype har sin egen liste.';

  @override
  String get detailButtons => 'Handlingsknapper';

  @override
  String get detailButtonsDescription =>
      'Velg hvilke knapper som vises på detaljskjermen';

  @override
  String get detailButtonsSectionDescription =>
      'Spill av er alltid først, og de låste knappene vises alltid. Alt annet bestemmer du selv, og hver enhetstype har sin egen liste.';

  @override
  String get actionButtonsOnScreen => 'Handlingsknapper på skjermen';

  @override
  String get actionButtonsOnScreenDescription =>
      'Tilpass hvor mange handlingsknapper som vises før resten flyttes til menyen «Flere handlinger».';

  @override
  String get actionButtonsOnScreenCappedDescription =>
      'Stage viser opptil 5 knapper, Quick Look 6, og Frost 5 eller 6 avhengig av skjermen. Resten finner du under Mer.';

  @override
  String get actionButtonsOnScreenAuto => 'Automatisk (temastandard)';

  @override
  String get actionButtonsOnScreenPlayOnly => '1 (avspilling)';

  @override
  String get actionButtonsOnScreenAll => 'Alle (horisontal rulling)';

  @override
  String get detailMetadata => 'Metadatarad';

  @override
  String get detailMetadataDescription =>
      'Velg og endre rekkefølgen på hvilke metadata som vises på detaljskjermen';

  @override
  String get detailMetadataSectionDescription =>
      'Slå metadataelementer av eller på, og velg rekkefølgen de vises i på detaljskjermen. Hver enhetstype har sin egen liste.';

  @override
  String get detailMetadataYear => 'Utgivelsesår';

  @override
  String get detailMetadataParentalRating => 'Aldersgrense';

  @override
  String get detailMetadataRuntimeAndSeasons => 'Spilletid og sesonger';

  @override
  String get detailMetadataStatus => 'Seriestatus';

  @override
  String get detailMetadataStatusSubtitle =>
      'Viser om serien er pågående, avsluttet eller tilbakevendende';

  @override
  String get detailMetadataGenres => 'Sjangere';

  @override
  String get detailMetadataSeerrAvailability => 'Seerr-tilgjengelighet';

  @override
  String get detailMetadataSeerrAvailabilitySubtitle =>
      'Viser forespørsels- og tilgjengelighetsstatus fra Seerr';

  @override
  String get detailMetadataUpcomingEpisodeDate => 'Kommende episoder';

  @override
  String get detailMetadataUpcomingEpisodeDateSubtitle =>
      'Bruker Sonarr og TMDB for å vise kommende utgivelsesdatoer';

  @override
  String get detailSections => 'Seksjoner';

  @override
  String get detailSectionsDescription =>
      'Velg hvilke deler av detaljskjermen som skal vises';

  @override
  String get detailSectionsScreenDescription =>
      'Bare seksjonene som den gjeldende stilen for detaljsiden kan vise, er oppført. Skjuler du én, skjules den i alle stiler som har den.';

  @override
  String get detailSectionGroupHeader => 'Toppfelt';

  @override
  String get detailSectionGroupSections => 'Seksjoner';

  @override
  String get detailSectionGroupPerson => 'Personsider';

  @override
  String get detailSectionGroupCollection => 'Samlingssider';

  @override
  String get detailSectionGroupOther => 'Annen';

  @override
  String get detailSectionLogo => 'Logo';

  @override
  String get detailSectionLogoSubtitle =>
      'Viser tittelen som tekst når den er slått av';

  @override
  String get detailSectionTagline => 'Slagord';

  @override
  String get detailSectionPoster => 'Plakat';

  @override
  String get detailSectionVersionBadge => 'Versjonsmerke';

  @override
  String get detailSectionUpNext => 'Neste opp';

  @override
  String get detailSectionLyrics => 'Sangtekster';

  @override
  String get detailSectionCast => 'Medvirkende';

  @override
  String get detailSectionCastSubtitle => 'Også på samlesider';

  @override
  String get detailSectionCrew => 'Regissører og manusforfattere';

  @override
  String get detailSectionStudios => 'Studioer';

  @override
  String get detailSectionChapters => 'Kapitler';

  @override
  String get detailSectionExtras => 'Ekstramateriale';

  @override
  String get detailSectionCollections => 'Samlinger';

  @override
  String get detailSectionMoreLikeThis => 'Mer som dette';

  @override
  String get detailSectionMoreLikeThisSubtitle =>
      'Også lignende album og artister';

  @override
  String get detailSectionMoreEpisodes => 'Flere episoder';

  @override
  String get detailSectionMoreEpisodesSubtitle => 'På episodesider';

  @override
  String get detailSectionMediaInfo => 'Medieinfo';

  @override
  String get detailSectionMediaInfoSubtitle =>
      'Fil, strømmer og sjekk av direkteavspilling';

  @override
  String get detailSectionSeerrGenresTags => 'Sjangre og tagger';

  @override
  String get detailSectionSeerrStats => 'Statistikk';

  @override
  String get detailSectionSeerrStreaming => 'Strømmetjenester';

  @override
  String get seerrStreamingOn => 'Strømmes på';

  @override
  String get detailSectionSeerrRecommendations => 'Anbefalinger';

  @override
  String get detailSectionSeerrSimilar => 'Lignende titler';

  @override
  String get detailSectionSeerrCollection => 'Samlingsbanner';

  @override
  String get detailSectionSeerrPersonAppearances => 'Opptredener';

  @override
  String get detailSectionSeerrPersonCrew => 'Stabkrediteringer';

  @override
  String get detailSectionPersonPagesSubtitle => 'På personsider';

  @override
  String get detailSectionBiography => 'Biografi';

  @override
  String get detailSectionBirthplace => 'Fødested';

  @override
  String get detailSectionPersonLinks => 'Lenker';

  @override
  String get detailSectionPersonLinksSubtitle => 'IMDb, TMDB og sosiale medier';

  @override
  String get detailSectionMinimalistFallbackSubtitle =>
      'Vises på sider som Minimalist overlater til Spotlight';

  @override
  String get detailSectionGuestAppearances => 'Gjesteopptredener';

  @override
  String get detailSectionMusicVideos => 'Musikkvideoer';

  @override
  String get detailSectionPlaylistOrder => 'Rekkefølge i spilleliste';

  @override
  String get detailSectionBookGenres => 'Boksjangre';

  @override
  String get detailSectionPhotoExif => 'Fotodetaljer';

  @override
  String upcomingEpisodeNext(String date, int season, int episode) {
    return 'Neste: $date (S$season:E$episode)';
  }

  @override
  String get upcomingEpisodeToday => 'I dag';

  @override
  String get upcomingEpisodeTomorrow => 'I morgen';

  @override
  String get radarrCalendarRow => 'Kommende filmer (Radarr)';

  @override
  String get sonarrCalendarRow => 'Kommende TV-serier (Sonarr)';

  @override
  String get mergedCalendarRow => 'Kommende utgivelser';

  @override
  String get arrCalendarsRowSubtitle => 'Radarr- og Sonarr-kalendere';

  @override
  String get radarrCalendarRowSubtitle => 'Radarr-kalender';

  @override
  String get sonarrCalendarRowSubtitle => 'Sonarr-kalender';

  @override
  String calendarReleaseIn(int days, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Om $days dager',
      one: 'I morgen',
      zero: 'I dag',
    );
    return '$_temp0 ($date)';
  }

  @override
  String get calendarReleaseCinema => 'Kino';

  @override
  String get calendarReleaseDigital => 'Digital';

  @override
  String get calendarReleasePhysical => 'Fysisk';

  @override
  String get upcomingCalendars => 'Kalendere for kommende utgivelser';

  @override
  String get upcomingCalendarsDescription =>
      'Velg hva Radarr- og Sonarr-radene viser.';

  @override
  String get radarrCalendarShowCinema => 'Vis kommende kinopremierer';

  @override
  String get radarrCalendarShowDigital => 'Vis kommende digitale utgivelser';

  @override
  String get radarrCalendarShowPhysical => 'Vis kommende fysiske utgivelser';

  @override
  String get calendarShowReleaseDate => 'Vis utgivelsesdato på Hjem-skjermen';

  @override
  String get radarrCalendarHideDownloaded =>
      'Skjul filmer som allerede er på serveren';

  @override
  String get sonarrCalendarShowEpisodeInfo => 'Vis episodeinformasjon';

  @override
  String get sonarrCalendarHideDownloaded =>
      'Skjul episoder som allerede er på serveren';

  @override
  String get mergeRadarrSonarrCalendars =>
      'Slå sammen Sonarr- og Radarr-kalenderne';

  @override
  String get moveUp => 'Flytt opp';

  @override
  String get moveDown => 'Flytt ned';

  @override
  String get buttonOrderHint =>
      'Bruk pilene for å endre rekkefølgen. Med fjernkontroll flytter venstre og høyre den markerte knappen. Slår du av en knapp, havner den under resten.';

  @override
  String get buttonShownInSyncPlayGroup =>
      'Vises bare mens du er i en fellesvisning';

  @override
  String get orientationLock => 'Retningslås';

  @override
  String get fullscreen => 'Fullskjerm';

  @override
  String get audioBehavior => 'Lydoppførsel';

  @override
  String get downmixToStereo => 'Nedmiks til stereo';

  @override
  String get defaultAudioLanguage => 'Standard lydspråk';

  @override
  String get fallbackAudioLanguage => 'Reservespråk for lyd';

  @override
  String get preferDefaultAudioTrack => 'Foretrekk standard lydspor';

  @override
  String get preferFileDefaultAudioTrackDescription =>
      'Velg sporet som er merket som standard i filen, før språkene sammenlignes.';

  @override
  String get preferAudioDescription => 'Foretrekk synstolkingsspor';

  @override
  String get preferAudioDescriptionDescription =>
      'Foretrekk synstolkingsspor framfor vanlige spor.';

  @override
  String get autoServerDefault => 'Auto (serverstandard)';

  @override
  String get english => 'engelsk';

  @override
  String get spanish => 'spansk';

  @override
  String get french => 'fransk';

  @override
  String get german => 'tysk';

  @override
  String get italian => 'italiensk';

  @override
  String get portuguese => 'portugisisk';

  @override
  String get japanese => 'japansk';

  @override
  String get korean => 'koreansk';

  @override
  String get chinese => 'kinesisk';

  @override
  String get russian => 'russisk';

  @override
  String get arabic => 'arabisk';

  @override
  String get hindi => 'Hindi';

  @override
  String get dutch => 'nederlandsk';

  @override
  String get swedish => 'svensk';

  @override
  String get norwegian => 'norsk';

  @override
  String get danish => 'dansk';

  @override
  String get finnish => 'finsk';

  @override
  String get polish => 'Pusse';

  @override
  String get ac3Passthrough => 'AC3-gjennomgang';

  @override
  String get dtsPassthrough => 'DTS-gjennomgang';

  @override
  String get trueHdSupport => 'TrueHD-støtte';

  @override
  String get enableDtsPassthrough =>
      'Bitstream DTS-lyd kun til AVR; krever mottakerstøtte og DTS-kildespor';

  @override
  String get settingsAudioFallbackCodec => 'Reservekodek for lyd';

  @override
  String get settingsAudioFallbackCodecDescription =>
      'Velg målformatet for omkoding av flerkanalslyd når kildestrømmen ikke kan spilles direkte eller sendes gjennom.';

  @override
  String get transcodeAudioCodecs => 'Lydkodeker for transkoding';

  @override
  String get transcodeAudioCodecsDescription =>
      'Serveren konverterer lyd i disse formatene i stedet for å sende den som den er.';

  @override
  String get settingsAudioFallbackCodecAuto => 'Oppdag automatisk\n(anbefalt)';

  @override
  String get settingsAudioFallbackCodecAac => 'AAC\n(standard)';

  @override
  String get settingsAudioFallbackCodecAc3 => 'AC3\n(Dolby Digital)';

  @override
  String get settingsAudioFallbackCodecEac3 => 'EAC3\n(Dolby Digital Plus)';

  @override
  String get settingsAudioFallbackCodecMp3 => 'MP3\n(kun stereo)';

  @override
  String get settingsAudioFallbackCodecOpus => 'Opus\n(effektiv)';

  @override
  String get settingsAudioFallbackCodecFlac => 'FLAC\n(tapsfri)';

  @override
  String get settingsMaxAudioChannels => 'Maks antall lydkanaler';

  @override
  String get settingsMaxAudioChannelsDescription =>
      'Angi maksimalt antall kanaler i lydoppsettet ditt. Flerkanalsstrømmer som overskrider denne grensen, blir nedmikset eller omkodet.';

  @override
  String get settingsMaxAudioChannelsAuto =>
      'Oppdag automatisk\n(maskinvarestandard)';

  @override
  String get settingsMaxAudioChannelsMono => '1.0 Mono';

  @override
  String get settingsMaxAudioChannelsStereo => '2.0 Stereo';

  @override
  String get settingsMaxAudioChannels3_0 => '3.0 / 2.1 Surround';

  @override
  String get settingsMaxAudioChannels4_0 => '4.0 / 3.1 Kvadrofonisk';

  @override
  String get settingsMaxAudioChannels5_0 => '5.0 / 4.1 Surround';

  @override
  String get settingsMaxAudioChannels5_1 => '5.1 Surround';

  @override
  String get settingsMaxAudioChannels6_1 => '6.1 Surround';

  @override
  String get settingsMaxAudioChannels7_1 => '7.1 Surround';

  @override
  String get settingsAudioPassthroughAdvanced => 'Passthrough (avansert)';

  @override
  String get settingsAudioCodecPassthrough => 'Kodek-passthrough';

  @override
  String get settingsAudioCodecPassthroughDescription =>
      'Aktiver bare formater som AVR-en eller HDMI-mottakeren din støtter.';

  @override
  String get settingsAudioEac3Passthrough => 'EAC3-passthrough';

  @override
  String get settingsAudioDtsCorePassthrough => 'DTS Core-passthrough';

  @override
  String get settingsAudioDtsHdPassthrough => 'DTS-HD MA-passthrough';

  @override
  String get settingsAudioPassthroughMode => 'Passthrough';

  @override
  String get settingsAudioPassthroughModeDescription =>
      'Hvordan komprimert surroundlyd sendes til TV-en eller receiveren.';

  @override
  String get settingsAudioDelayDecoded => 'Lydforsinkelse (dekodet)';

  @override
  String get settingsAudioDelayDecodedDescription =>
      'Gjelder alle videoer når denne enheten dekoder lyden. Negative verdier spiller av lyden tidligere.';

  @override
  String get settingsAudioDelayPassthrough => 'Lydforsinkelse (gjennomslipp)';

  @override
  String get settingsAudioDelayPassthroughDescription =>
      'Gjelder alle videoer når lyden sendes med gjennomslipp til TV-en eller receiveren. Negative verdier spiller av lyden tidligere.';

  @override
  String get settingsAudioPassthroughModeDisabled =>
      'Deaktivert (dekod alltid på denne enheten)';

  @override
  String get settingsAudioPassthroughModeAuto =>
      'Automatisk (tilpasset registrert enhetsstøtte)';

  @override
  String get settingsAudioPassthroughModeManual =>
      'Manuell (velg formater nedenfor)';

  @override
  String get settingsAudioPassthroughSystemNote =>
      'Apple-enheten din bestemmer selv hvilken lyd som sendes ubehandlet til receiveren. DTS og TrueHD dekodes alltid på enheten først.';

  @override
  String get settingsAudioPassthroughOutput => 'Utgang for gjennomslipp';

  @override
  String get settingsAudioPassthroughOutputDescription =>
      'Velger hva som pakker bitstrømmer for HDMI-tilkoblingen. Prøv app-pakkeren hvis gjennomslipp blir stille eller hakker på denne enheten.';

  @override
  String get settingsAudioPassthroughOutputPlatform =>
      'Automatisk, systempakker (AudioTrack RAW)';

  @override
  String get settingsAudioPassthroughOutputIec => 'App-pakker (AudioTrack IEC)';

  @override
  String get settingsAudioPassthroughOutputIecLabel => 'App (IEC)';

  @override
  String get settingsAudioPassthroughOutputIecTrueHd =>
      'App-pakker bare for TrueHD';

  @override
  String get settingsAudioPassthroughOutputIecTrueHdLabel =>
      'App (bare TrueHD)';

  @override
  String get settingsAudioPassthroughOutputPlatformHint =>
      'Fungerer med de fleste TV-er og receivere. Start her.';

  @override
  String get settingsAudioPassthroughOutputIecHint =>
      'Prøv denne hvis gjennomslipp blir stille eller hakker med Automatisk.';

  @override
  String get settingsAudioPassthroughOutputIecTrueHdHint =>
      'Prøv denne hvis TrueHD spilles av uten Atmos med Automatisk, men andre formater ikke starter med app-pakkeren.';

  @override
  String get settingsAudioPassthroughFallback => 'Dekod stille gjennomslipp';

  @override
  String get settingsAudioPassthroughFallbackDescription =>
      'Hvis utgangen ikke klarer å spille av et gjennomslippsspor og forblir stille, dekodes det på denne enheten i stedet.';

  @override
  String get settingsDownmixToStereoDescription =>
      'Miks all dekodet lyd ned til to kanaler.';

  @override
  String get settingsAudioEac3IncludesAtmos =>
      'Send E-AC-3 som bitstrøm, inkludert Dolby Atmos (JOC).';

  @override
  String get settingsAudioDtsHdIncludesDtsX =>
      'Send DTS-HD som bitstrøm, inkludert DTS:X.';

  @override
  String get settingsAudioTrueHdIncludesAtmos =>
      'Send TrueHD som bitstrøm, inkludert Dolby Atmos.';

  @override
  String get settingsAudioTrueHdPassthrough => 'TrueHD-passthrough';

  @override
  String get settingsDetectedAudioCapabilities => 'Oppdagede lydfunksjoner';

  @override
  String get settingsDetectedAudioCapabilitiesUnavailable =>
      'Ingen øyeblikksbilde av kjøretidsfunksjoner er tilgjengelig ennå.';

  @override
  String get settingsAudioRouteLabel => 'Rute';

  @override
  String get settingsAudioDecodeLabel => 'Dekoding';

  @override
  String get settingsAudioPassthroughLabel => 'Passthrough';

  @override
  String get settingsAudioHdRoute => 'HD-lydrute';

  @override
  String get settingsAudioRouteHdmi => 'HDMI';

  @override
  String get settingsAudioRouteArc => 'ARC';

  @override
  String get settingsAudioRouteEarc => 'eARC';

  @override
  String get settingsAudioRouteBluetooth => 'Bluetooth';

  @override
  String get settingsAudioRouteSpeaker => 'Høyttaler';

  @override
  String get settingsAudioRouteHeadphones => 'Hodetelefoner';

  @override
  String settingsAudioPcmChannels(int count) {
    return '${count}ch PCM';
  }

  @override
  String get nightMode => 'Nattmodus';

  @override
  String get compressDynamicRange => 'Komprimer dynamisk område';

  @override
  String get advancedMpv => 'Avansert mpv';

  @override
  String get enableCustomMpvConf => 'Aktiver tilpasset mpv.conf';

  @override
  String get applyMpvConfBeforePlayback =>
      'Bruk en brukerspesifisert mpv.conf før avspillingen starter';

  @override
  String get unsafeAdvancedMpvOptions => 'Usikre avanserte mpv-alternativer';

  @override
  String get unsafeMpvOptionsDescription =>
      'Tillat et bredere sett med mpv-alternativer. Kan bryte avspillingsadferd.';

  @override
  String get hardwareDecoding => 'Maskinvaredekoding';

  @override
  String get hardwareDecodingSubtitle =>
      'Kan forbedre ytelsen, men kan forårsake avspillingsproblemer på enkelte enheter.';

  @override
  String get nextUpAndQueuing => 'Neste opp og kø';

  @override
  String get nextUpDisplay => 'Visning av Neste opp';

  @override
  String get extended => 'Utvidet';

  @override
  String get minimal => 'Minimal';

  @override
  String get nextUpTimeout => 'Neste Tidsavbrudd';

  @override
  String secondsValue(int value) {
    return '$value s';
  }

  @override
  String get mediaQueuing => 'Mediakø';

  @override
  String get autoQueueNextEpisodes => 'Auto-kø neste episoder';

  @override
  String get stillWatchingPrompt => 'Ser fortsatt på prompt';

  @override
  String afterEpisodesAndHours(int episodes, double hours) {
    return 'Etter $episodes episoder / $hours t';
  }

  @override
  String get resumeAndSkip => 'Fortsett og hopp over';

  @override
  String get resumeRewind => 'Fortsett tilbakespoling';

  @override
  String get unpauseRewind => 'Slå på pause';

  @override
  String get fiveSeconds => '5 sekunder';

  @override
  String get tenSeconds => '10 sekunder';

  @override
  String get fifteenSeconds => '15 sekunder';

  @override
  String get thirtySeconds => '30 sekunder';

  @override
  String get skipBackLength => 'Hopp tilbake Lengde';

  @override
  String get skipForwardLength => 'Hopp fremover lengde';

  @override
  String get customMpvConfPath => 'Egendefinert mpv.conf-bane';

  @override
  String get notSetMpvConf =>
      'Ikke satt. Moonfin vil prøve en standard mpv.conf i app/data-mapper.';

  @override
  String get selectMpvConf => 'Velg mpv.conf';

  @override
  String get pathToMpvConf => '/bane/til/mpv.conf';

  @override
  String get subtitleStyleDescription =>
      'Stilinnstillinger (størrelse, farge, offset) gjelder for tekstbaserte undertekster (SRT, VTT, TTML). ASS/SSA-undertekster bruker sin egen innebygde stil med mindre \"ASS/SSA Direct Play\" er slått av. Bitmap-undertekster (PGS, DVB, VobSub) kan ikke endres.';

  @override
  String get defaultSubtitleLanguage => 'Standard undertekstspråk';

  @override
  String get subtitleDownloadLanguages =>
      'Språk for nedlasting av undertekster';

  @override
  String get subtitleDownloadLanguagesDescription =>
      'Språk det skal søkes etter ved nedlasting av undertekster, opptil 5. Automatisk søker etter ett språk valgt fra standard undertekstspråk eller videoen.';

  @override
  String get preferredSecondarySubtitleLanguage =>
      'Foretrukket sekundært undertekstspråk';

  @override
  String get secondarySubtitlesEnabledSubtitle =>
      'Vis et ekstra undertekstspor samtidig. Undertekstmenyen spør da om primært eller sekundært spor først';

  @override
  String get defaultToNoSubtitles => 'Standard til Ingen undertekster';

  @override
  String get turnOffSubtitlesByDefault => 'Slå av undertekster som standard';

  @override
  String get subtitleSize => 'Undertekststørrelse';

  @override
  String get primarySubtitleSlot => 'Primærspor';

  @override
  String get secondarySubtitleSlot => 'Sekundærspor';

  @override
  String get secondarySubtitleTrack => 'Sekundære undertekster';

  @override
  String get secondaryDelayAdjustment =>
      'Forsinkelsesjustering for sekundærspor';

  @override
  String decreaseValue(String setting) {
    return 'Reduser $setting';
  }

  @override
  String increaseValue(String setting) {
    return 'Øk $setting';
  }

  @override
  String get textFillColor => 'Tekstfyllfarge';

  @override
  String get backgroundColor => 'Bakgrunnsfarge';

  @override
  String get textStrokeColor => 'Tekst Strekfarge';

  @override
  String get subtitleCustomization => 'Tilpasning av undertekster';

  @override
  String get subtitleCustomizationDescription =>
      'Tilpass undertekstens utseende';

  @override
  String get subtitleMode => 'Undertekstmodus';

  @override
  String get subtitleModeFlagged => 'Flagget';

  @override
  String get subtitleModeAlways => 'Alltid';

  @override
  String get subtitleModeForeign => 'Fremmedspråk';

  @override
  String get subtitleModeForced => 'Tvunget';

  @override
  String get subtitleModeFlaggedDescription =>
      'Spiller spor som internt er merket som «default» eller «forced» i mediefilens metadata.';

  @override
  String get subtitleModeAlwaysDescription =>
      'Laster inn og viser undertekster automatisk hver gang en video starter.';

  @override
  String get subtitleModeForeignDescription =>
      'Slår automatisk på undertekster hvis standard lydspor er på et fremmed språk.';

  @override
  String get subtitleModeForcedDescription =>
      'Laster bare inn undertekster som er eksplisitt merket med forced-flagget.';

  @override
  String get subtitleModeNoneDescription =>
      'Deaktiverer automatisk innlasting av undertekster helt.';

  @override
  String get fallbackSubtitleLanguage => 'Reservespråk for undertekster';

  @override
  String get subtitleStream => 'Undertekststrøm';

  @override
  String get subtitlePreviewText =>
      'Den raske brunreven hopper over den late hunden';

  @override
  String get verticalOffset => 'Vertikal offset';

  @override
  String get pgsDirectPlay => 'PGS direktespill';

  @override
  String get directPlayPgsSubtitles => 'Direkte spill PGS undertekster';

  @override
  String get assSsaDirectPlay => 'ASS/SSA-direkteavspilling';

  @override
  String get directPlayAssSsaSubtitles => 'Direkte spill ASS/SSA undertekster';

  @override
  String get white => 'Hvit';

  @override
  String get black => 'Svart';

  @override
  String get yellow => 'Gul';

  @override
  String get green => 'Grønn';

  @override
  String get cyan => 'Cyan';

  @override
  String get red => 'Rød';

  @override
  String get transparent => 'Gjennomsiktig';

  @override
  String get semiTransparentBlack => 'Semi-transparent svart';

  @override
  String get semiTransparentWhite => 'Halvgjennomsiktig hvit';

  @override
  String get lightGray => 'Lysegrå';

  @override
  String get darkGray => 'Mørkegrå';

  @override
  String get blue => 'Blå';

  @override
  String get magenta => 'Magenta';

  @override
  String get global => 'Global';

  @override
  String get desktop => 'Skrivebord';

  @override
  String get mobile => 'Mobil';

  @override
  String get tv => 'TV';

  @override
  String loadedProfileSettings(String profile) {
    return 'Lastet inn profilinnstillinger for $profile.';
  }

  @override
  String failedToLoadProfileSettings(String profile) {
    return 'Kunne ikke laste inn profilinnstillinger for $profile.';
  }

  @override
  String syncedSettingsToProfile(String profile) {
    return 'Synkroniserte lokale innstillinger til $profile-profilen.';
  }

  @override
  String get syncing => 'Synkroniserer...';

  @override
  String resetProfileTitle(String profile) {
    return 'Tilbakestille $profile?';
  }

  @override
  String resetProfileDescription(String profile) {
    return 'Dette sletter profilen $profile fra serveren og tilbakestiller alle synkroniserte innstillinger på denne enheten til standard.';
  }

  @override
  String get resetGlobalProfileDescription =>
      'Dette sletter alle lagrede profiler fra serveren og tilbakestiller alle synkroniserte innstillinger på denne enheten til standard.';

  @override
  String profileReset(String profile) {
    return 'Profilen $profile er tilbakestilt til standard.';
  }

  @override
  String get resetRatingsTitle => 'Tilbakestille vurderinger?';

  @override
  String get resetRatingsDescription =>
      'Dette tilbakestiller alle vurderingsinnstillinger til standard, inkludert hvilke kilder som vises og i hvilken rekkefølge.';

  @override
  String get ratingsReset => 'Vurderingene er tilbakestilt til standard.';

  @override
  String failedToResetProfile(String profile) {
    return 'Kunne ikke tilbakestille profilen $profile.';
  }

  @override
  String get profileSyncHidden => 'Profilsynkronisering skjult';

  @override
  String get enablePluginSyncDescription =>
      'Aktiver Server Plugin Sync i Plugin-innstillingene for å vise profilkontroller her.';

  @override
  String get quality => 'Kvalitet';

  @override
  String get defaultDownloadQuality => 'Standard nedlastingskvalitet';

  @override
  String get network => 'Nettverk';

  @override
  String get wifiOnlyDownloads => 'Kun WiFi-nedlastinger';

  @override
  String get tvOfflineDownloads => 'Aktiver nedlastinger uten nett';

  @override
  String get tvOfflineDownloadsSubtitle =>
      'Vis nedlastingsvalg på elementsider';

  @override
  String get reportDownloadsActivity => 'Vis nedlastinger på serveren';

  @override
  String get reportDownloadsActivitySubtitle =>
      'La serveradministratoren se dine omkodede nedlastinger i dashbordet';

  @override
  String get onlyDownloadOnWifi => 'Last ned kun når du er koblet til WiFi';

  @override
  String get storage => 'Lagring';

  @override
  String get storageUsed => 'Lagring brukt';

  @override
  String get manage => 'Administrer';

  @override
  String get calculating => 'Beregner...';

  @override
  String get downloadLocation => 'Last ned plassering';

  @override
  String get defaultLabel => 'Misligholde';

  @override
  String get sdCard => 'SD-kort';

  @override
  String get downloadLocationLimitedByAndroid =>
      'Android lar bare Moonfin skrive til mapper appen eier selv, og denne enheten har ingen flyttbar lagring. Slå på «Lagre i Nedlastinger-mappen» ovenfor for å lagre nedlastinger et sted andre apper har tilgang til.';

  @override
  String get saveToDownloadsFolder => 'Lagre i nedlastingsmappen';

  @override
  String get downloadsVisibleToOtherApps =>
      'Nedlastinger/Moonfin — synlig for andre apper';

  @override
  String get dangerZone => 'Faresone';

  @override
  String get clearAllDownloads => 'Fjern alle nedlastinger';

  @override
  String get original => 'Opprinnelig';

  @override
  String get changeDownloadLocation => 'Endre nedlastingssted';

  @override
  String get changeDownloadLocationDescription =>
      'Nye nedlastinger vil bli lagret i den valgte mappen. Eksisterende nedlastinger forblir på gjeldende plassering og kan administreres fra lagringsinnstillingene.';

  @override
  String get confirm => 'Bekrefte';

  @override
  String get cannotWriteToFolder =>
      'Kan ikke skrive til valgt mappe. Velg et annet sted eller gi lagringstillatelser.';

  @override
  String get saveToDownloadsFolderQuestion => 'Lagre i nedlastingsmappen?';

  @override
  String get saveToDownloadsFolderDescription =>
      'Nedlastede medier vil bli lagret i Nedlastinger/Moonfin på enheten din. Disse filene vil være synlige for andre apper som galleriet eller musikkspilleren.\n\nEksisterende nedlastinger forblir på deres nåværende plassering.';

  @override
  String get transcodingTimeRemainingUnavailable =>
      'Omkoding: Gjenstående tid er utilgjengelig';

  @override
  String get enable => 'Aktiver';

  @override
  String get clearAllDownloadsWarning =>
      'Dette vil slette alle nedlastede medier og kan ikke angres.';

  @override
  String get clearAll => 'Fjern alle';

  @override
  String get navigationStyle => 'Navigasjonsstil';

  @override
  String get topBar => 'Toppbar';

  @override
  String get leftSidebar => 'Venstre sidefelt';

  @override
  String get showShuffleButton => 'Vis Shuffle-knappen';

  @override
  String get showGenresButton => 'Vis sjangre-knapp';

  @override
  String get showFavoritesButton => 'Vis favoritter-knappen';

  @override
  String get showLiveTvButton => 'Vis knapp for Direkte-TV';

  @override
  String get showDownloadsButton => 'Vis nedlastingsknapp';

  @override
  String get showLibrariesInButton => 'Vis biblioteker i verktøylinjen';

  @override
  String get showLibrariesIndividually => 'Vis biblioteker hver for seg';

  @override
  String get showLibrariesIndividuallySubtitle =>
      'Vis hvert bibliotek som en egen knapp i navigasjonsfeltet i stedet for i Biblioteker-menyen';

  @override
  String get navbarAlwaysExpanded => 'Vis alltid etiketter i navigasjonslinjen';

  @override
  String get showSeerrButton => 'Vis Seerr-knapp';

  @override
  String get navbarOpacity => 'Navbar opasitet';

  @override
  String get navbarColor => 'Navbar farge';

  @override
  String get mediaBarOverlayColor => 'Overleggsfarge';

  @override
  String get mediaBarOverlayOpacity => 'Dekkevne for overlegg';

  @override
  String get gray => 'Grå';

  @override
  String get darkBlue => 'Mørkeblått';

  @override
  String get purple => 'Lilla';

  @override
  String get teal => 'Blågrønn';

  @override
  String get navy => 'Marine';

  @override
  String get charcoal => 'Kull';

  @override
  String get brown => 'Brun';

  @override
  String get darkRed => 'Mørk rød';

  @override
  String get darkGreen => 'Mørkegrønn';

  @override
  String get slate => 'Skifer';

  @override
  String get indigo => 'Indigo';

  @override
  String get libraryDisplay => 'Bibliotekvisning';

  @override
  String get posterLabel => 'Plakat';

  @override
  String get thumbnailLabel => 'Miniatyrbilde';

  @override
  String get bannerLabel => 'Banner';

  @override
  String get overridePerLibrarySettings =>
      'Overstyr innstillinger per bibliotek';

  @override
  String get applyImageTypeToAllLibraries =>
      'Bruk bildetype på alle biblioteker';

  @override
  String get multiServerLibraries => 'Multi-server biblioteker';

  @override
  String get showLibrariesFromAllServers =>
      'Vis biblioteker fra alle tilkoblede servere';

  @override
  String get mergeLibrariesByType =>
      'Slå sammen biblioteker for filmer og TV-serier';

  @override
  String get mergeLibrariesByTypeDescription =>
      'Når biblioteker fra flere servere er slått på, vises ett bibliotek for Filmer og ett for TV-serier på tvers av alle servere. En tittel som finnes på flere servere, vises bare én gang.';

  @override
  String mergedServerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'På $count servere',
    );
    return '$_temp0';
  }

  @override
  String mergedCopiesNotChanged(String servers) {
    return 'Ikke endret på $servers';
  }

  @override
  String get recentlyAddedAndReleased => 'Nylig lagt til og utgitt';

  @override
  String get hideWatchedInRecentRows => 'Skjul sette';

  @override
  String get hideWatchedInRecentRowsDescription =>
      'Skjul sett innhold fra radene Nylig lagt til og Nylig utgitt på Hjem-skjermen.';

  @override
  String get mergeRecentRowsByType => 'Slå sammen nylige rader etter type';

  @override
  String get mergeRecentRowsByTypeDescription =>
      'Slå sammen separate biblioteker av samme type i radene «Nylig lagt til» og «Nylig utgitt» på Hjem-skjermen.';

  @override
  String get libraryView => 'Bibliotekvisning';

  @override
  String get libraryStyle => 'Stil for videobibliotek';

  @override
  String get libraryStyleDescription =>
      'Klassisk er den opprinnelige toppteksten med ikonknapper. Moderne samler søk og merkede knapper for sortering, gruppering og filtrering på én linje. Festet flytter kontrollene og bokstavene til et sidepanel.';

  @override
  String get libraryStyleDescriptionPhone =>
      'Klassisk er den opprinnelige toppteksten med ikonknapper. Moderne legger til merkede knapper for sortering, gruppering og filtrering under søket. Festet plasserer kontrollene i en linje nederst på skjermen.';

  @override
  String get libraryStyleClassic => 'Klassisk';

  @override
  String get libraryStyleModern => 'Moderne';

  @override
  String get libraryStyleDocked => 'Forankret';

  @override
  String get bookLibraryStyle => 'Stil for bokbibliotek';

  @override
  String get bookLibraryStyleDescription =>
      'Klassisk har de opprinnelige hyllene under en fremhevet tittel. Lesesal viser det du leser på store kort øverst. Bokhandel lar deg bla gjennom hele biblioteket i et rutenett.';

  @override
  String get bookLibraryStyleClassic => 'Klassisk';

  @override
  String get bookLibraryStyleReadingRoom => 'Leserom';

  @override
  String get bookLibraryStyleBookstore => 'Bokhandel';

  @override
  String get musicLibraryStyle => 'Stil for musikkbibliotek';

  @override
  String get musicLibraryStyleDescription =>
      'Klassisk har de opprinnelige radene under et «Fortsett der du slapp»-kort. Hurtigtilgang starter med et rutenett med de nyeste albumene og spillelistene dine. Oppslukende åpner med albumet du lytter til.';

  @override
  String get musicLibraryStyleClassic => 'Klassisk';

  @override
  String get musicLibraryStyleQuickAccess => 'Hurtigtilgang';

  @override
  String get musicLibraryStyleImmersive => 'Oppslukende';

  @override
  String get jumpBackIn => 'Fortsett å lytte';

  @override
  String get yourPlaylists => 'Dine spillelister';

  @override
  String get fromThisAlbum => 'Fra dette albumet';

  @override
  String get searchMusic => 'Søk i musikk';

  @override
  String bookSeriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count serier',
      one: '1 serie',
    );
    return '$_temp0';
  }

  @override
  String bookInProgressCount(int count) {
    return '$count påbegynt';
  }

  @override
  String bookBrowseAllTitles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Bla gjennom alle $count titlene',
      one: 'Bla gjennom 1 tittel',
    );
    return '$_temp0';
  }

  @override
  String get searchBooks => 'Søk i bøker';

  @override
  String get libraryShowLabel => 'Vis';

  @override
  String get libraryAToZ => 'A til Å';

  @override
  String get libraryJumpToLetter => 'Hopp til bokstav';

  @override
  String get groupItemsIntoCollections => 'Grupper elementer i samlinger';

  @override
  String get hideCollectionAssociatedItems =>
      'Skjul bibliotekelementer som tilhører en samling, når du blar i bibliotekene';

  @override
  String get groupItemsIntoCollectionsDialogTitle =>
      'Merknad om bibliotekgruppering';

  @override
  String get groupItemsIntoCollectionsDialogMessage =>
      'For å bruke denne innstillingen må du sørge for at bibliotekinnstillingene «Group movies into collections» og/eller «Group shows into collections» er aktivert under bibliotekets visningsinnstillinger på Jellyfin- eller Emby-serveren.';

  @override
  String get libraryVisibility => 'Bibliotekets synlighet';

  @override
  String get libraryVisibilityDescription =>
      'Slå av og på hjemmesidens synlighet per bibliotek. Start Moonfin på nytt for at endringer skal tre i kraft.';

  @override
  String get showInNavigation => 'Vis i navigasjon';

  @override
  String get showInLatestMedia => 'Vis under nylig lagt til/utgitt media';

  @override
  String get libraryOrder => 'Rekkefølge på biblioteker';

  @override
  String get libraryOrderSubtitle => 'Velg rekkefølgen på bibliotekene dine';

  @override
  String get libraryOrderDescription =>
      'Bibliotekene dine vises i denne rekkefølgen under Mine medier, i radene for nylig lagt til og i navigasjonsfeltet. Rekkefølgen lagres på serverkontoen din, så andre apper du logger på, bruker den også.';

  @override
  String get libraryOrderTvHint =>
      'Trykk venstre eller høyre for å flytte det uthevede biblioteket.';

  @override
  String get libraryOrderSaveFailed => 'Kunne ikke lagre bibliotekrekkefølgen';

  @override
  String get sourceLibraries => 'Kildebiblioteker';

  @override
  String get sourceCollections => 'Kildesamlinger';

  @override
  String get excludedGenres => 'Ekskluderte sjangere';

  @override
  String get selectAll => 'Velg alle';

  @override
  String itemsSelected(int count) {
    return '$count valgt';
  }

  @override
  String get mediaBar => 'Media Bar';

  @override
  String get mediaSources => 'Mediekilder';

  @override
  String get behavior => 'Oppførsel';

  @override
  String get seconds => 'sekunder';

  @override
  String get mediaBarMode => 'Media Bar stil';

  @override
  String get mediaBarModeDescription =>
      'Velg mellom ulike mediefeltstiler, eller slå av mediefeltet';

  @override
  String get peekHomeRows => 'Vis toppen av Hjem-radene';

  @override
  String get peekHomeRowsDescription =>
      'Vis øverste halvdel av den første raden nederst i medielinjen';

  @override
  String get mediaBarModeMoonfin => 'Moonfin';

  @override
  String get mediaBarModeMakd => 'MakD';

  @override
  String get mediaBarModeOff => 'Av';

  @override
  String get mediaBarModeBookshelf => 'Bokhylle';

  @override
  String get mediaBarModeGallery => 'Galleri';

  @override
  String get mediaBarModeBanner => 'Banner';

  @override
  String get mediaBarModeAya => 'Aya';

  @override
  String get enableMediaBar => 'Aktiver Media Bar';

  @override
  String get showFeaturedContentSlideshow =>
      'Vis lysbildefremvisning av fremhevet innhold hjemme';

  @override
  String get contentType => 'Innholdstype';

  @override
  String get mediaBarSourceType => 'Kilde';

  @override
  String get mediaBarSourceRandom => 'Tilfeldig';

  @override
  String get mediaBarSortOrder => 'Sorteringsrekkefølge';

  @override
  String get mediaBarSortOrderDescription =>
      'Rekkefølgen valgte lysbilder i medielinjen vises i';

  @override
  String get mediaBarSortDefault => 'Kildestandard';

  @override
  String get mediaBarSortRandom => 'Tilfeldig';

  @override
  String get mediaBarSortDateAddedNewest => 'Lagt til (nyeste først)';

  @override
  String get mediaBarSortDateAddedOldest => 'Lagt til (eldste først)';

  @override
  String get mediaBarSortReleaseDateNewest => 'Utgivelsesdato (nyeste først)';

  @override
  String get mediaBarSortReleaseDateOldest => 'Utgivelsesdato (eldste først)';

  @override
  String get mediaBarNewReleaseBanner => 'Banner for nye utgivelser';

  @override
  String get mediaBarNewReleaseDaysDescription =>
      'Hvor lenge etter at en episode er sendt den fortsatt regnes som ny.';

  @override
  String get mediaBarNewSeries => 'Ny serie';

  @override
  String get mediaBarNewSeason => 'Ny sesong';

  @override
  String get mediaBarNewEpisode => 'Ny episode';

  @override
  String get mediaBarNewEpisodes => 'Nye episoder';

  @override
  String get mediaBarNewMovie => 'Ny film';

  @override
  String get mediaBarNewReleasesSection => 'Nye utgivelser';

  @override
  String get mediaBarSourceNewReleasesAll => 'Nye utgivelser';

  @override
  String get mediaBarNewReleaseBannerAllDescription =>
      'Merk nye serier, sesonger, episoder og filmer.';

  @override
  String get mediaBarNewReleaseKinds => 'Merker';

  @override
  String get mediaBarNewEpisodeDays => 'Tidsrom for ny episode';

  @override
  String get mediaBarNewMovieDays => 'Tidsrom for ny film';

  @override
  String get mediaBarNewMovieDaysDescription =>
      'Hvor lenge en film regnes som ny etter utgivelse. Kinofilmer når ofte servere en stund etter premieren, så velg et lengre tidsrom enn for episoder.';

  @override
  String get mediaBarNewMovieDetail => 'Vis slagord';

  @override
  String get mediaBarNewMovieDetailDescription =>
      'Vis filmens slagord under «Ny film». Hvis filmen ikke har noe slagord, vises bare merket.';

  @override
  String get mediaBarFollowedFirst => 'Fulgte serier først';

  @override
  String get mediaBarFollowedFirstDescription =>
      'Serier du har begynt på eller merket som favoritt, kommer først.';

  @override
  String get moviesAndTvShows => 'Filmer og TV-serier';

  @override
  String get moviesOnly => 'Kun filmer';

  @override
  String get tvShowsOnly => 'Kun TV-serier';

  @override
  String get itemCount => 'Vareantall';

  @override
  String get noneSelected => 'Ingen valgt';

  @override
  String get noneExcluded => 'Ingen ekskludert';

  @override
  String get autoAdvance => 'Automatisk fremføring';

  @override
  String get autoAdvanceSlides => 'Gå automatisk videre til neste lysbilde';

  @override
  String get autoAdvanceInterval => 'Automatisk fremføringsintervall';

  @override
  String get trailerPreview => 'Forhåndsvisning av trailer';

  @override
  String get autoPlayTrailers =>
      'Spill av trailere automatisk i mediefeltet etter 3 sekunder';

  @override
  String get trailerAudio => 'Trailerlyd';

  @override
  String get enableTrailerAudio => 'Aktiver lyd for trailere i Media Bar';

  @override
  String get trailerVolume => 'Volum for trailere';

  @override
  String get trailerVolumeDescription =>
      'Hvor høyt trailere i medielinjen spilles av';

  @override
  String get trailerCaptions => 'Undertekster for trailere';

  @override
  String get trailerCaptionsDescription =>
      'Vis undertekster på YouTube-trailere i mediefeltet';

  @override
  String get episodePreview => 'Forhåndsvisning av episode';

  @override
  String get mediaPreview => 'Medieforhåndsvisning';

  @override
  String get episodePreviewDescription =>
      'Spill en 30-sekunders innebygd forhåndsvisning på fokuserte, svevende eller lenge trykket kort';

  @override
  String get mediaPreviewDescription =>
      'Spill en 30-sekunders innebygd forhåndsvisning på fokuserte, svevende eller lenge trykket kort';

  @override
  String get previewAudio => 'Forhåndsvis lyd';

  @override
  String get enablePreviewAudio => 'Aktiver lyd for medieforhåndsvisninger';

  @override
  String get previewVolume => 'Volum for forhåndsvisninger';

  @override
  String get previewVolumeDescription =>
      'Hvor høyt medieforhåndsvisninger på kort spilles av';

  @override
  String get latestMedia => 'Nylig lagt til';

  @override
  String get recentlyReleased => 'Nylig utgitt';

  @override
  String get recentlyReleasedSeriesType => 'Sorter nylig utgitte serier etter';

  @override
  String get recentlyReleasedSeriesTypeDescription =>
      'Sorter Hjem-rader for nylig utgitte serier etter serie, nyeste sesong eller sendedato for nyeste episode';

  @override
  String get myMedia => 'Mine medier';

  @override
  String get myMediaSmall => 'Mine medier (liten)';

  @override
  String get continueWatching => 'Fortsett å se';

  @override
  String get resumeAudio => 'Gjenoppta lyd';

  @override
  String get resumeBooks => 'Gjenoppta bøker';

  @override
  String get activeRecordings => 'Aktive opptak';

  @override
  String get playlists => 'Spillelister';

  @override
  String get liveTV => 'Direktesendt TV';

  @override
  String get favoriteChannels => 'Favorittkanaler';

  @override
  String get resetToDefaults => 'Tilbakestill til standard';

  @override
  String get homeRowPosterSize => 'Hjemmerads plakatstørrelse';

  @override
  String get configureImageTypeForEachRow =>
      'Konfigurer bildetype for hver aktiverte startrad';

  @override
  String get mergeContinueWatchingAndNextUp =>
      'Slå sammen Fortsett å se og neste opp';

  @override
  String get combineBothRows =>
      'Kombiner begge radene til en enkelt hjemmeseksjon';

  @override
  String get continueWatchingDefaultAction => 'Standardhandling';

  @override
  String get continueWatchingDefaultActionDescription =>
      'Hva som skjer når du velger et element i Fortsett å se eller Neste';

  @override
  String get goToDetailsScreen => 'Gå til detaljer';

  @override
  String get playImmediately => 'Spill av med én gang';

  @override
  String get nextUpMaxDays => 'Maks antall dager i Neste';

  @override
  String get nextUpMaxDaysDescription =>
      'Hvor lenge en serie blir liggende i Neste etter at du sist så den';

  @override
  String daysValue(int days) {
    return '$days dager';
  }

  @override
  String get fullScreenRows => 'Utvidede hjem-rader';

  @override
  String get fullScreenRowsDescription =>
      'Begrens hjem-rader til én rad per skjerm';

  @override
  String get homeRowsPadding => 'Vertikal avstand mellom rader på startsiden';

  @override
  String get homeRowsPaddingDescription =>
      'Tilpass den vertikale avstanden mellom radene på startsiden';

  @override
  String get homeRowsPaddingClassic => 'Mellomrom for klassiske rader';

  @override
  String get homeRowsPaddingModern => 'Mellomrom for moderne rader';

  @override
  String get homeRowsGenresAndStudios => 'Sjangre og studioer';

  @override
  String get homeRowsExternalLists => 'Eksterne lister';

  @override
  String get homeRowsStreamingServices => 'Strømmetjenester';

  @override
  String get perRowSettings => 'Innstillinger per rad';

  @override
  String get autoLogin => 'Automatisk pålogging';

  @override
  String get lastUser => 'Siste bruker';

  @override
  String get currentUser => 'Gjeldende bruker';

  @override
  String get alwaysAuthenticate => 'Autentiser alltid';

  @override
  String get requirePasswordWithToken => 'Krev passord selv med lagret token';

  @override
  String get confirmExit => 'Bekreft Avslutt';

  @override
  String get showConfirmationBeforeExiting => 'Vis bekreftelse før du går ut';

  @override
  String get blockContentWithRatings =>
      'Blokker innhold med følgende vurderinger:';

  @override
  String get noContentRatingsFound =>
      'Ingen innholdsvurderinger ble funnet på denne serveren ennå.';

  @override
  String get couldNotLoadServerRatings =>
      'Kunne ikke laste inn servervurderinger. Viser kun lagrede vurderinger.';

  @override
  String get couldNotRefreshRatings =>
      'Kunne ikke oppdatere vurderinger fra serveren. Viser lagrede vurderinger.';

  @override
  String get enablePinCode => 'Aktiver PIN-kode';

  @override
  String get pinSynced => 'PIN synkronisert';

  @override
  String get pinResetFailed =>
      'PIN-koden på serveren kunne ikke nullstilles. Hvis den fortsatt er angitt, kan du be en serveradministrator om å fjerne den.';

  @override
  String get requirePinToAccess =>
      'Krev en PIN-kode for å få tilgang til kontoen din';

  @override
  String get changePin => 'Endre PIN';

  @override
  String get setNewPinCode => 'Angi en ny PIN-kode';

  @override
  String get removePin => 'Fjern PIN-koden';

  @override
  String get removePinProtection => 'Fjern PIN-kodebeskyttelsen';

  @override
  String get screensaver => 'Skjermsparer';

  @override
  String get inAppScreensaver => 'Skjermsparer i appen';

  @override
  String get enableBuiltInScreensaver => 'Aktiver den innebygde skjermspareren';

  @override
  String get mode => 'Modus';

  @override
  String get libraryArt => 'Bibliotekskunst';

  @override
  String get logo => 'Logo';

  @override
  String get clock => 'Klokke';

  @override
  String get timeout => 'Tidsavbrudd';

  @override
  String minutesShort(int minutes) {
    return '$minutes min';
  }

  @override
  String get dimmingLevel => 'Dimmenivå';

  @override
  String get screensaverDuringAudio => 'Vis under musikk og lydbøker';

  @override
  String get screensaverDuringAudioDescription =>
      'La skjermspareren starte mens lyd spilles av, så omslagsbildet ikke blir stående på skjermen i timevis.';

  @override
  String get sleepAfterIdle => 'La TV-en gå i dvale etter';

  @override
  String get sleepAfterIdleDescriptionAndroid =>
      'Lukk Moonfin etter så lang tid uten knappetrykk, slik at TV-ens egen skjermsparer og dvaletimer kan ta over. Alt som er satt på pause, stoppes først, så du kan fortsette der du slapp.';

  @override
  String get sleepAfterIdleDescriptionAppleTv =>
      'Etter så lang tid uten knappetrykk overlates skjermen til Apple TVs egen skjermsparer og hvilemodusinnstilling. Moonfin forblir åpen, så du fortsetter akkurat der du slapp.';

  @override
  String get maxAgeRating => 'Maks aldersvurdering';

  @override
  String get any => 'Noen';

  @override
  String agePlusValue(int age) {
    return '$age+';
  }

  @override
  String get requireAgeRating => 'Krev aldersgrense';

  @override
  String get onlyShowRatedContent => 'Vis kun vurdert innhold';

  @override
  String get displayClockDuringScreensaver => 'Vis klokke under skjermsparer';

  @override
  String get clockModeStatic => 'Statisk';

  @override
  String get clockModeBouncing => 'Sprettende';

  @override
  String get screensaverGeneralSettings => 'Generelle innstillinger';

  @override
  String get screensaverVisualComponents => 'Visuelle komponenter';

  @override
  String get screensaverLibraryContent => 'Bibliotekinnhold';

  @override
  String get screensaverBackdrop => 'Bakteppe';

  @override
  String get screensaverBackdropBlack => 'Svart';

  @override
  String get screensaverBackdropMoonfin => 'Moonfin';

  @override
  String get screensaverBackdropCalm => 'Rolig';

  @override
  String get screensaverBackdropNeonPulse => 'Neon Pulse';

  @override
  String get screensaverBackdropAurora => 'Nordlys';

  @override
  String get screensaverAdditionalComponent => 'Tilleggskomponent';

  @override
  String get screensaverComponentMoonfinLogo => 'Moonfin-logo';

  @override
  String get screensaverComponentRunner => 'Løper';

  @override
  String get screensaverComponentMovement => 'Elementbevegelse';

  @override
  String get screensaverComponentPosition => 'Elementplassering';

  @override
  String get screensaverComponentSize => 'Elementstørrelse';

  @override
  String get screensaverSourceLibrariesDefault => 'Alle (standard)';

  @override
  String get rottenTomatoesCritics => 'Råtne tomater (kritikere)';

  @override
  String get rottenTomatoesAudience => 'Rotten Tomatoes (publikum)';

  @override
  String get imdb => 'IMDb';

  @override
  String get tmdb => 'TMDB';

  @override
  String get metacritic => 'Metakritisk';

  @override
  String get metacriticUser => 'Metacritic (bruker)';

  @override
  String get trakt => 'Trakt';

  @override
  String get letterboxd => 'Letterboxd';

  @override
  String get myAnimeList => 'MyAnimeList';

  @override
  String get aniList => 'AniList';

  @override
  String get communityRating => 'Fellesskapsvurdering';

  @override
  String get ratings => 'Vurderinger';

  @override
  String get additionalRatings => 'Ytterligere vurderinger';

  @override
  String get mdblistWatchingNow => 'Folk ser på MDBList';

  @override
  String watchingNowWatchersCount(int count) {
    return '$count ser nå';
  }

  @override
  String watchingNowLiveSummary(String users, String movies, String shows) {
    return '$users ser nå · $movies filmer · $shows serier';
  }

  @override
  String watchingNowLiveSummaryToday(
    String users,
    String movies,
    String shows,
  ) {
    return '$users så i dag · $movies filmer · $shows serier';
  }

  @override
  String get showMdbListAndTmdbRatings => 'Vis MDBList- og TMDB-vurderinger';

  @override
  String get ratingLabels => 'Vurderingsetiketter';

  @override
  String get showLabelsNextToIcons =>
      'Vis etiketter ved siden av rangeringsikoner';

  @override
  String get ratingBadges => 'Vurderingsmerker';

  @override
  String get showDecorativeBadges => 'Vis dekorative merker bak vurderinger';

  @override
  String get episodeRatings => 'Episodevurderinger';

  @override
  String get showRatingsOnEpisodes =>
      'Vis vurderinger på individuelle episoder';

  @override
  String get ratingSources => 'Rangeringskilder';

  @override
  String get ratingSourcesDescription =>
      'Aktiver og omorganiser vurderingskildene som vises i hele appen';

  @override
  String get pluginDetected => 'Plugin oppdaget';

  @override
  String get pluginNotDetected => 'Plugin ikke oppdaget';

  @override
  String get pluginNotDetectedDescription =>
      'Serverplugin er for øyeblikket ikke oppdaget. Lokale innstillinger bruker fortsatt de lagrede verdiene eller innebygde standardinnstillingene.';

  @override
  String get moonbaseAddress => 'Moonbase-adresse';

  @override
  String get pluginConnected => 'Tilkoblet';

  @override
  String pluginConnectedVersion(String version) {
    return 'Tilkoblet, versjon $version';
  }

  @override
  String get pluginSyncOn => 'Synkronisering på';

  @override
  String get pluginSyncOff => 'Synkronisering av';

  @override
  String get syncProfileDescription =>
      'Denne enheten synkroniserer med profilen du velger, til du velger en annen.';

  @override
  String get profileAppliesEverywhere => 'Gjelder overalt';

  @override
  String get profileOverridesGlobal => 'Overstyrer globalt';

  @override
  String get profileThisDevice => 'Denne enheten';

  @override
  String get profileLoad => 'Last inn';

  @override
  String get profileLoadSubtitle => 'Server til denne enheten';

  @override
  String get profileSaveSubtitle => 'Denne enheten til serveren';

  @override
  String resetNamedProfile(String profile) {
    return 'Tilbakestill $profile-profilen';
  }

  @override
  String get recentRequests => 'Nylige forespørsler';

  @override
  String get recentlyAdded => 'Nylig lagt til';

  @override
  String get trending => 'På vei opp';

  @override
  String get popularMovies => 'Populære filmer';

  @override
  String get movieGenres => 'Filmsjangre';

  @override
  String get upcomingMovies => 'Kommende filmer';

  @override
  String get studios => 'Studioer';

  @override
  String get popularSeries => 'Populær serie';

  @override
  String get seriesGenres => 'Seriesjangre';

  @override
  String get upcomingSeries => 'Kommende serie';

  @override
  String get networks => 'Nettverk';

  @override
  String get tags => 'Tagger';

  @override
  String get genresAndTags => 'Sjangre og stikkord';

  @override
  String get seerrDiscoveryRows => 'Seerr-oppdagelsesrader';

  @override
  String get seerrDiscoverSliders => 'Utforsk-rader fra Seerr';

  @override
  String get yourWatchlist => 'Din visningsliste';

  @override
  String get resetRowsToDefaults => 'Tilbakestill rader til standardverdier';

  @override
  String get enableSeerr => 'Aktiver Seerr';

  @override
  String get showSeerrInNavigation =>
      'Vis Seerr i navigasjon (krever serverplugin)';

  @override
  String get seerrUnavailable =>
      'Utilgjengelig fordi serverplugin Seerr-støtte er deaktivert.';

  @override
  String get nsfwFilter => 'NSFW-filter';

  @override
  String get hideAdultContent => 'Skjul voksent innhold i resultater';

  @override
  String get showMissingCollectionItems =>
      'Vis manglende elementer i samlinger';

  @override
  String get showMissingCollectionItemsDesc =>
      'Inkluder manglende elementer på samlingssider';

  @override
  String get showSeerrAvailabilityBadges =>
      'Vis tilgjengelighetsmerker fra Seerr';

  @override
  String get showSeerrAvailabilityBadgesDescription =>
      'Vis Seerr-status på plakater og sesonger i hele appen';

  @override
  String get seerrBadgeStyle => 'Merkestil';

  @override
  String get seerrBadgeStyleDescription =>
      'Merke viser Seerr-prikken i et hjørne. Banner viser statusen øverst på plakaten.';

  @override
  String get seerrBadgeStyleBadge => 'Merke';

  @override
  String get seerrNotificationsSection => 'Varsler';

  @override
  String get seerrNotifyNewRequestsTitle => 'Varsler om nye forespørsler';

  @override
  String get seerrNotifyNewRequestsSubtitle =>
      'Varsle meg når noen sender inn en forespørsel';

  @override
  String get seerrNotifyLibraryAddedTitle => 'Oppdateringer om forespørsler';

  @override
  String get seerrNotifyLibraryAddedSubtitle =>
      'Godkjent, avslått og lagt til i biblioteket ditt';

  @override
  String get seerrNotifyIssuesTitle => 'Oppdateringer om saker';

  @override
  String get seerrNotifyIssuesSubtitle => 'Nye saker, svar og løsninger';

  @override
  String get seerrNotifyNewMediaTitle => 'Nytt innhold lagt til';

  @override
  String get seerrNotifyNewMediaSubtitle =>
      'Alt nytt som legges til i serverbiblioteket';

  @override
  String get seerrTestNotification => 'Send testvarsel';

  @override
  String get seerrTestNotificationDesc =>
      'Kontroller push-levering i appen og i bakgrunnen';

  @override
  String seerrTestNotificationSentBody(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString enheter',
      one: '1 enhet',
    );
    return 'Sendt til $_temp0.';
  }

  @override
  String get seerrTestNotificationPushDisabled =>
      'Varsel i appen sendt. Push-varsler fra serveren er ikke aktivert.';

  @override
  String get seerrTestNotificationFailed => 'Kunne ikke sende testvarsel';

  @override
  String get seerrPushServerStatus => 'Serverpush';

  @override
  String get seerrPushDeviceStatus => 'Enhetspush';

  @override
  String get seerrPushDeviceRegistered => 'Registrert';

  @override
  String get seerrPushDeviceNotRegistered => 'Ikke registrert';

  @override
  String get notificationsTitle => 'Varsler';

  @override
  String get notificationsSettingsSubtitle =>
      'Varsler fra serveren din, stilletid og historikk';

  @override
  String get notificationsSeerrLink =>
      'Velg hvilke varsler du får for forespørsler, feilmeldinger og biblioteket';

  @override
  String get notificationsLibrarySection => 'Bibliotek';

  @override
  String get notificationsNewEpisodes => 'Nye episoder';

  @override
  String get notificationsNewEpisodesDescription =>
      'Filmer gir alltid varsel. Serier du ser på, er de du har lagt til i favoritter eller begynt på.';

  @override
  String get notificationsNewEpisodesAll => 'Alle serier';

  @override
  String get notificationsNewEpisodesWatching => 'Bare serier jeg ser på';

  @override
  String get notificationsRecordings => 'Opptak';

  @override
  String get notificationsRecordingsSubtitle =>
      'Når et planlagt opptak er ferdig eller mislykkes';

  @override
  String get notificationsOtherSection => 'Annen';

  @override
  String get quietHours => 'Stilletid';

  @override
  String get quietHoursSubtitle =>
      'Hold tilbake mobilvarsler og send ett sammendrag når stilletiden er over';

  @override
  String get quietHoursStart => 'Starter';

  @override
  String get quietHoursEnd => 'Slutter';

  @override
  String get notificationHistory => 'Varselhistorikk';

  @override
  String notificationHistoryUnread(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString uleste',
      one: '1 ulest',
      zero: 'Ingen uleste',
    );
    return '$_temp0';
  }

  @override
  String get notificationHistoryEmpty => 'Ingen varsler ennå';

  @override
  String testNotificationSent(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString enheter',
      one: '1 enhet',
    );
    return 'Sendt til $_temp0.';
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
      other: '$countString enheter er ikke lenger registrert og ble fjernet.',
      one: '1 enhet er ikke lenger registrert og ble fjernet.',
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
      other: 'Kunne ikke nå $countString enheter.',
      one: 'Kunne ikke nå 1 enhet.',
    );
    return '$_temp0';
  }

  @override
  String get testNotificationNoDevices =>
      'Varsel i appen sendt. Ingen enheter er registrert for push-varsler.';

  @override
  String get notificationChannelGeneral => 'Generelt';

  @override
  String get notificationChannelRequests => 'Nye forespørsler';

  @override
  String get notificationChannelRequestUpdates =>
      'Oppdateringer om forespørsler';

  @override
  String get notificationChannelIssues => 'Saker';

  @override
  String get notificationChannelNewMedia => 'Nytt innhold';

  @override
  String get notificationChannelReminders => 'Påminnelser';

  @override
  String get notificationChannelMessages => 'Servermeldinger';

  @override
  String get notificationChannelWatchParty => 'Fellesvisninger';

  @override
  String get notificationChannelRecordings => 'Opptak';

  @override
  String loggedInAs(String username) {
    return 'Logget inn som: $username';
  }

  @override
  String get discoverRows => 'Seerr-oppdagelsesside';

  @override
  String get discoverRowsDescriptionPlugin =>
      'Aktiver radene du vil se på Seerr-hovedsiden. Dra for å endre rekkefølge. Egendefinert rekkefølge synkroniseres med Moonbase.';

  @override
  String get discoverRowsDescription =>
      'Aktiver radene du vil se på Seerr-hovedsiden. Dra for å endre rekkefølge. Egendefinert rekkefølge synkroniseres med Moonbase.';

  @override
  String get enabled => 'Aktivert';

  @override
  String get hidden => 'Skjult';

  @override
  String get aboutTitle => 'Om';

  @override
  String versionValue(String version) {
    return 'Versjon $version';
  }

  @override
  String get openSourceLicenses => 'Åpen kildekode-lisenser';

  @override
  String get sourceCode => 'Kildekode';

  @override
  String get sourceCodeUrl => 'https://github.com/Moonfin-Client/Moonfin-Core';

  @override
  String get checkForUpdatesNow => 'Se etter oppdateringer nå';

  @override
  String get checksLatestDesktopRelease =>
      'Sjekker siste desktop-utgivelse for denne plattformen';

  @override
  String get youAreUpToDate => 'Du er oppdatert.';

  @override
  String get couldNotCheckForUpdates =>
      'Kunne ikke se etter oppdateringer akkurat nå.';

  @override
  String get noCompatibleUpdate =>
      'Finner ingen kompatibel oppdateringspakke for denne plattformen.';

  @override
  String get updateChecksNotSupported =>
      'Oppdateringssjekker støttes ikke på denne plattformen.';

  @override
  String get updateNotificationsDisabled =>
      'Oppdateringsvarsler er deaktivert.';

  @override
  String get pleaseWaitBeforeChecking => 'Vent før du sjekker igjen.';

  @override
  String get latestUpdateAlreadyShown => 'Siste oppdatering ble allerede vist.';

  @override
  String get updateAvailable => 'Oppdatering tilgjengelig.';

  @override
  String updateAvailableVersion(String version) {
    return 'Oppdatering tilgjengelig: v$version';
  }

  @override
  String get updateNotifications => 'Oppdater varsler';

  @override
  String get showWhenUpdatesAvailable =>
      'Vis når oppdateringer er tilgjengelige';

  @override
  String updateAvailableTitle(String version) {
    return 'v$version er tilgjengelig';
  }

  @override
  String get readReleaseNotes => 'Les versjonsmerknader';

  @override
  String get downloadingUpdate => 'Laster ned oppdatering...';

  @override
  String get updateDownloadFailed =>
      'Nedlasting av oppdatering mislyktes. Vennligst prøv igjen.';

  @override
  String get openReleasesPage => 'Åpne utgivelsessiden';

  @override
  String get navigation => 'Navigasjon';

  @override
  String get watchedIndicatorsBackdrops => 'Sette indikatorer, bakgrunner';

  @override
  String get focusColorWatchedIndicatorsBackdrops =>
      'Fokusfarge, overvåkede indikatorer, bakgrunner';

  @override
  String get navbarStyleToolbarAppearance =>
      'Navbar stil, verktøylinjeknapper, utseende';

  @override
  String get featuredContentAppearance => 'Fremhevet innhold, utseende';

  @override
  String gbValue(String value) {
    return '$value GB';
  }

  @override
  String mbValue(int value) {
    return '$value MB';
  }

  @override
  String get imageCacheLimit => 'Grense for bildebuffer';

  @override
  String get clearImageCache => 'Tøm bildebuffer';

  @override
  String get imageCacheCleared => 'Bildebufferen er tømt';

  @override
  String get clear => 'Tøm';

  @override
  String get browse => 'Bla gjennom';

  @override
  String get noResults => 'Ingen resultater';

  @override
  String get seerrAvailableStatus => 'Tilgjengelig';

  @override
  String get seerrRequestedStatus => 'Forespurt';

  @override
  String get seerrDownloading => 'Laster ned';

  @override
  String seerrDownloadingSize(String done, String total) {
    return 'Laster ned · $done / $total';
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
    return 'Laster ned · $percent %';
  }

  @override
  String get seerrImportingStatus => 'Importerer';

  @override
  String get seerrWaitingForImport => 'Lastet ned, venter på import';

  @override
  String get seerrDownloadStalled => 'Stanset';

  @override
  String get seerrDownloadFailed => 'Nedlasting mislyktes';

  @override
  String get seerrImportBlocked => 'Import blokkert';

  @override
  String get seerrNotFoundYet => 'Ikke funnet ennå';

  @override
  String get seerrSearchingIndexers => 'Søker i indekserere';

  @override
  String seerrNotFoundYetSearched(String when) {
    return 'Ikke funnet ennå · søkte $when';
  }

  @override
  String get seerrNotAvailableYet => 'Ikke tilgjengelig ennå';

  @override
  String seerrAvailableOn(String date) {
    return 'Tilgjengelig $date';
  }

  @override
  String seerrNextEpisodeOn(String date) {
    return 'Neste episode $date';
  }

  @override
  String get seerrGetDifferentRelease => 'Hent en annen utgivelse';

  @override
  String seerrGetDifferentReleaseConfirm(String service, String release) {
    return '$service fjerner $release fra nedlastingsklienten, blokkerer den så den ikke hentes på nytt, og søker etter en annen utgivelse.';
  }

  @override
  String seerrGetDifferentReleaseDone(String service) {
    return 'Fjernet. $service søker etter en annen utgivelse.';
  }

  @override
  String get seerrGetDifferentReleaseFailed => 'Kunne ikke fjerne nedlastingen';

  @override
  String itemsCount(int count) {
    return '$count elementer';
  }

  @override
  String get seerrSettings => 'Seerr-innstillinger';

  @override
  String get requestMore => 'Be om mer';

  @override
  String get requestMore4k => 'Be om mer i 4K';

  @override
  String get request => 'Forespør';

  @override
  String get request4k => 'Forespør i 4K';

  @override
  String get requested4k => '4K Forespurt';

  @override
  String get cancelRequest => 'Avbryt forespørsel';

  @override
  String get cancelRequest4k => 'Avbryt 4K Foresørsel';

  @override
  String get playInMoonfin => 'Spill i Moonfin';

  @override
  String get requestedByLabel => 'Forespurt av';

  @override
  String requestedByName(String name) {
    return 'Forespurt av $name';
  }

  @override
  String get manageRequests => 'Administrer Forespørsler';

  @override
  String get watchlist => 'Skal sjå liste';

  @override
  String get onWatchlist => 'På Skal Sjå lista';

  @override
  String get approve => 'Vedta';

  @override
  String get declineAction => 'Avslå';

  @override
  String get similar => 'Lignende';

  @override
  String get recommendations => 'Anbefalinger';

  @override
  String cancelRequestForTitle(String title) {
    return 'Vil du avbryte forespørselen for «$title»?';
  }

  @override
  String cancelCountRequestsForTitle(int count, String title) {
    return 'Vil du avbryte $count forespørsler for «$title»?';
  }

  @override
  String get keep => 'Beholde';

  @override
  String get removeRequest => 'Fjern forespørsel';

  @override
  String removeFailedRequestForTitle(String title) {
    return 'Den mislykkede forespørselen din om «$title» slettes. Du kan forespørre den på nytt senere.';
  }

  @override
  String get removeFailedRequestRefused =>
      'Forespørselen ble ikke fjernet. Den ble prøvd på nytt, eller deler av den har kommet inn.';

  @override
  String removeOthersFailedRequestForTitle(String title, String name) {
    return 'Den mislykkede forespørselen om «$title» fra $name slettes. Vedkommende kan forespørre den på nytt senere.';
  }

  @override
  String get removeFailedRequestError =>
      'Kunne ikke fjerne forespørselen. Prøv igjen.';

  @override
  String get itemNotFoundInLibrary =>
      'Elementet ble ikke funnet i Moonfin-biblioteket';

  @override
  String get errorSearchingLibrary => 'Feil ved søk i bibliotek';

  @override
  String budgetAmount(String amount) {
    return 'Budsjett: \$$amount';
  }

  @override
  String revenueAmount(String amount) {
    return 'Inntekter: \$$amount';
  }

  @override
  String seasonsCount(int count, String label) {
    return '$count $label';
  }

  @override
  String requestSeriesOrMovie(String type) {
    return 'Be om $type';
  }

  @override
  String requestSeriesOrMovie4k(String type) {
    return 'Forespør i 4K $type';
  }

  @override
  String get submitRequest => 'Send inn forespørsel';

  @override
  String get allSeasons => 'Alle sesonger';

  @override
  String get seerrSeriesContinuing =>
      'Serien fortsetter · Kommende sesonger kan bli forespurt';

  @override
  String get seerrSeriesMatchDescription =>
      'Vi kunne ikke finne treff for denne serien automatisk. Velg den riktige nedenfor.';

  @override
  String get seerrSeriesNoMatch =>
      'Vi fant ingen treff for denne serien, så den kan ikke forespørres.';

  @override
  String get seerrSeriesMatchFailed =>
      'Sonarr fant ingen treff for denne serien, eller kunne ikke nås. Prøv igjen, eller sjekk serien på Seerr.';

  @override
  String get advancedOptions => 'Avanserte alternativer';

  @override
  String get noServiceServersConfigured =>
      'Ingen tjenesteservere er konfigurert';

  @override
  String get server => 'Server';

  @override
  String get qualityProfile => 'Kvalitetsprofil';

  @override
  String get rootFolder => 'Rotmappe';

  @override
  String get showMore => 'Vis mer';

  @override
  String get appearances => 'Opptredener';

  @override
  String get crewSection => 'Mannskap';

  @override
  String get noRequests => 'Ingen forespørsler';

  @override
  String get pendingStatus => 'I påvente av';

  @override
  String get declinedStatus => 'Avslått';

  @override
  String get partiallyAvailable => 'Delvis tilgjengelig';

  @override
  String get downloadingStatus => 'Laster ned';

  @override
  String get approvedStatus => 'Godkjent';

  @override
  String get notRequestedStatus => 'Ikke forespurt';

  @override
  String get blocklistedStatus => 'Blokklistet';

  @override
  String get deletedStatus => 'Slettet';

  @override
  String get failedStatus => 'Mislyktes';

  @override
  String get processingStatus => 'Behandles';

  @override
  String modifiedByName(String name) {
    return 'Endret av $name';
  }

  @override
  String get completedStatus => 'Fullført';

  @override
  String get requestErrorDuplicate => 'Denne tittelen er allerede forespurt';

  @override
  String get requestErrorQuota => 'Forespørselsgrensen er nådd';

  @override
  String get requestErrorBlocklisted => 'Denne tittelen er blokkert';

  @override
  String get requestErrorNoSeasons => 'Ingen sesonger igjen å be om';

  @override
  String get requestErrorPermission =>
      'Du har ikke tillatelse til å sende denne forespørselen';

  @override
  String get seerrRequestsTitle => 'Forespørsler';

  @override
  String get seerrIssuesTitle => 'Saker';

  @override
  String get sortNewest => 'Nyeste';

  @override
  String get sortLastModified => 'Sist endret';

  @override
  String get noIssues => 'Ingen saker';

  @override
  String movieQuotaRemaining(int remaining, int limit) {
    return '$remaining av $limit filmforespørsler igjen';
  }

  @override
  String seasonQuotaRemaining(int remaining, int limit) {
    return '$remaining av $limit sesongforespørsler igjen';
  }

  @override
  String partOfCollectionName(String name) {
    return 'Del av $name';
  }

  @override
  String get viewCollection => 'Vis samling';

  @override
  String get requestCollection => 'Be om samling';

  @override
  String requestMoviesCount(int count) {
    return 'Be om $count filmer';
  }

  @override
  String requestingProgress(int current, int total) {
    return 'Ber om $current av $total...';
  }

  @override
  String requestedMoviesCount(int count) {
    return '$count filmer forespurt';
  }

  @override
  String requestedMoviesPartial(int ok, int total) {
    return '$ok av $total filmer forespurt';
  }

  @override
  String get reportIssue => 'Rapporter sak';

  @override
  String get issueTypeVideo => 'Video';

  @override
  String get issueTypeAudio => 'Lyd';

  @override
  String get issueTypeMetadata => 'Detaljer eller bilder';

  @override
  String get issueTypeVersion => 'Feil versjon eller utgave';

  @override
  String get issueDetailsOptional => 'Detaljer (valgfritt)';

  @override
  String get issueDetailsRequiredHint =>
      'Beskriv problemet for å rapportere det under Annet.';

  @override
  String issueDetailsTooLong(int max) {
    return 'Bruk $max tegn eller færre.';
  }

  @override
  String get issueReportPrivate =>
      'Bare du og administratorene kan se rapporten din.';

  @override
  String get issueReportSharedWithTracker =>
      'Bare du og administratorene kan se rapporten din i Silo. Den sendes også, med navnet ditt, til feilsporingssystemet som administratorene bruker.';

  @override
  String get issueReported => 'Problem rapportert';

  @override
  String get issueStatusDismissed => 'Avvist';

  @override
  String issueReportCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count rapporter',
      one: '1 rapport',
    );
    return '$_temp0';
  }

  @override
  String reportedByNameAndOthers(String name, int count) {
    return 'Rapportert av $name og $count til';
  }

  @override
  String get issueCommentSharedWithTracker =>
      'Kommentarer sendes også til feilsporingssystemet som administratorene på serveren din bruker.';

  @override
  String get withdrawIssueAction => 'Trekk tilbake feilmelding';

  @override
  String get withdrawIssueConfirm =>
      'Vil du trekke tilbake denne feilmeldingen? Rapporten og kommentarene dine blir slettet.';

  @override
  String get deleteSiloIssueConfirm =>
      'Vil du slette denne feilmeldingen? Rapportene og tidslinjen blir slettet. Eventuelle kopier i feilsporingssystemet beholdes.';

  @override
  String get issueReportDisabled =>
      'Problemrapportering er slått av på denne serveren.';

  @override
  String get issueReportUnavailable =>
      'Denne tittelen er ikke tilgjengelig for deg lenger.';

  @override
  String get issueReportQuota =>
      'Du har for mange åpne saker. Du kan rapportere flere når noen er løst.';

  @override
  String get issueReportLater =>
      'Du kan ikke rapportere flere problemer akkurat nå. Prøv igjen senere.';

  @override
  String get issueReportFailed =>
      'Kunne ikke rapportere dette problemet. Prøv igjen.';

  @override
  String get issueActionFailed =>
      'Kunne ikke oppdatere denne saken. Prøv igjen.';

  @override
  String get whatsWrong => 'Hva er galt?';

  @override
  String get allEpisodes => 'Alle episoder';

  @override
  String get episode => 'Episode';

  @override
  String get openStatus => 'Åpen';

  @override
  String get resolvedStatus => 'Løst';

  @override
  String get resolveAction => 'Løs';

  @override
  String get reopenAction => 'Gjenåpne';

  @override
  String reportedByName(String name) {
    return 'Rapportert av $name';
  }

  @override
  String commentsCount(int count) {
    return '$count kommentarer';
  }

  @override
  String get addComment => 'Legg til en kommentar';

  @override
  String get deleteIssueConfirm => 'Vil du slette denne saken?';

  @override
  String get submitReport => 'Send inn rapport';

  @override
  String get tmdbScore => 'TMDB-poengsum';

  @override
  String get releaseDateLabel => 'Utgivelsesdato';

  @override
  String get firstAirDateLabel => 'Første luftdato';

  @override
  String get revenueLabel => 'Inntekter';

  @override
  String get runtimeLabel => 'Kjøretid';

  @override
  String get budgetLabel => 'Budsjett';

  @override
  String get originalLanguageLabel => 'Originalspråk';

  @override
  String get seasonsLabel => 'Sesonger';

  @override
  String get episodesLabel => 'Episoder';

  @override
  String get access => 'Adgang';

  @override
  String get add => 'Legg til';

  @override
  String get address => 'Adresse';

  @override
  String get analytics => 'Analyse';

  @override
  String get catalog => 'Katalog';

  @override
  String get content => 'Innhold';

  @override
  String get copy => 'Kopiere';

  @override
  String get create => 'Skape';

  @override
  String get disable => 'Deaktiver';

  @override
  String get done => 'Ferdig';

  @override
  String get edit => 'Rediger';

  @override
  String get encoding => 'Koding';

  @override
  String get error => 'Feil';

  @override
  String get forward => 'Fremover';

  @override
  String get general => 'Generelt';

  @override
  String get go => 'Gå';

  @override
  String get install => 'Installer';

  @override
  String get installed => 'Installert';

  @override
  String get interval => 'Intervall';

  @override
  String get name => 'Navn';

  @override
  String get networking => 'Nettverk';

  @override
  String get next => 'Neste';

  @override
  String get path => 'Sti';

  @override
  String get paused => 'Pause';

  @override
  String get permissions => 'Tillatelser';

  @override
  String get processing => 'Behandling';

  @override
  String get profile => 'Profil';

  @override
  String get provider => 'Leverandør';

  @override
  String get refresh => 'Forfriske';

  @override
  String get remote => 'Fjernkontroll';

  @override
  String get rename => 'Gi nytt navn';

  @override
  String get revoke => 'Oppheve';

  @override
  String get role => 'Rolle';

  @override
  String get root => 'Rot';

  @override
  String get run => 'Løp';

  @override
  String get search => 'Søk';

  @override
  String get select => 'Velge';

  @override
  String get send => 'Sende';

  @override
  String get sessions => 'Økter';

  @override
  String get set => 'Sett';

  @override
  String get status => 'Status';

  @override
  String get stop => 'Stopp';

  @override
  String get streaming => 'Strømming';

  @override
  String get time => 'Tid';

  @override
  String get trickplay => 'Miniatyrbilder ved spoling';

  @override
  String get uninstall => 'Avinstaller';

  @override
  String get up => 'Opp';

  @override
  String get update => 'Oppdater';

  @override
  String get upload => 'Last opp';

  @override
  String get unmute => 'Slå på lyden';

  @override
  String get mute => 'Demp';

  @override
  String get branding => 'Merkevarebygging';

  @override
  String get adminDrawerDashboard => 'Dashbord';

  @override
  String get adminDrawerAnalytics => 'Analyse';

  @override
  String get adminDrawerSettings => 'Innstillinger';

  @override
  String get adminDrawerBranding => 'Merkevarebygging';

  @override
  String get adminDrawerUsers => 'Brukere';

  @override
  String get adminDrawerLibraries => 'Biblioteker';

  @override
  String get adminDrawerDisplay => 'Visning';

  @override
  String get adminDrawerMetadata => 'Metadata';

  @override
  String get adminDrawerNfo => 'NFO-innstillinger';

  @override
  String get adminDrawerTranscoding => 'Omkoding';

  @override
  String get adminDrawerResume => 'Fortsett';

  @override
  String get adminDrawerStreaming => 'Strømming';

  @override
  String get adminDrawerTrickplay => 'Miniatyrbilder ved spoling';

  @override
  String get adminDrawerDevices => 'Enheter';

  @override
  String get adminDrawerActivity => 'Aktivitet';

  @override
  String get adminDrawerNetworking => 'Nettverk';

  @override
  String get adminDrawerApiKeys => 'API-nøkler';

  @override
  String get adminDrawerBackups => 'Sikkerhetskopier';

  @override
  String get adminDrawerLogs => 'Logger';

  @override
  String get adminDrawerScheduledTasks => 'Planlagte oppgaver';

  @override
  String get adminDrawerPlugins => 'Tillegg';

  @override
  String get adminDrawerRepositories => 'Lagre';

  @override
  String get adminDrawerLiveTv => 'Direktesendt TV';

  @override
  String get adminExitTooltip => 'Avslutt Admin';

  @override
  String get adminPremiereNoteLiveTv =>
      'Direkte-TV krever Emby Premiere. Uten dette vil serveren verken importere kanaler eller gjøre opptak.';

  @override
  String get adminPremiereNoteBackups =>
      'Backup & Restore krever Emby Premiere når prøveperioden er over.';

  @override
  String get adminGeneralRunAtStartup => 'Kjør serveren ved oppstart';

  @override
  String get adminGeneralLaunchWebApp =>
      'Åpne nettappen i en nettleser når serveren starter';

  @override
  String get adminGeneralBannerText => 'Bannertekst på Hjem-skjermen';

  @override
  String get adminGeneralBannerTextHelp =>
      'Vises til alle brukere på Hjem-skjermen';

  @override
  String get adminGeneralSectionMaintenance => 'Vedlikeholdsmodus';

  @override
  String get adminGeneralMaintenanceMode => 'Sett serveren i vedlikeholdsmodus';

  @override
  String get adminGeneralMaintenanceModeHelp =>
      'Brukerne ser bare vedlikeholdsmeldingen.';

  @override
  String get adminGeneralMaintenanceMessage => 'Vedlikeholdsmelding';

  @override
  String get adminGeneralMaintenanceMessageHelp =>
      'La feltet stå tomt for en generell melding på hver brukers språk.';

  @override
  String get adminGeneralSectionUpdates => 'Automatiske oppdateringer';

  @override
  String get adminGeneralAutoUpdate => 'Oppdater serveren automatisk';

  @override
  String get adminGeneralAutoRestart =>
      'Start på nytt automatisk for å ta i bruk oppdateringer';

  @override
  String get adminGeneralAutoRestartHelp =>
      'Serveren starter bare på nytt når ingen brukere er aktive.';

  @override
  String adminTaskTriggerSystemEvent(String event) {
    return 'Etter en systemhendelse ($event)';
  }

  @override
  String get adminPluginNeedsPremiere =>
      'Krever Emby Premiere etter 14 dagers gratis prøveperiode';

  @override
  String get adminEmbyBackupsHelp =>
      'Emby tar sikkerhetskopi via programtillegget Backup & Restore.';

  @override
  String get adminEmbyBackupsNoPlugin =>
      'Programtillegget Backup & Restore er ikke installert. Installer det fra katalogen for programtillegg for å ta sikkerhetskopi av denne serveren.';

  @override
  String get adminEmbyBackupNow => 'Ta sikkerhetskopi nå';

  @override
  String get adminEmbyFullBackup => 'Full sikkerhetskopi';

  @override
  String get adminEmbyLightBackups => 'Sikkerhetskopier av databasen';

  @override
  String adminEmbyBackupServerVersion(String version) {
    return 'Emby $version';
  }

  @override
  String adminEmbyRestoreConfirm(String name) {
    return 'Vil du gjenopprette $name? Dette erstatter denne serverens biblioteker, innstillinger, brukere og passord, og serveren slår seg av når gjenopprettingen er ferdig. Du må kanskje starte den på nytt selv.';
  }

  @override
  String get adminEmbyRestoreServerId => 'Gjenopprett server-ID';

  @override
  String get adminEmbyRestoreServerIdHelp =>
      'Slå av dette når du gjenoppretter den samme sikkerhetskopien på flere servere.';

  @override
  String get adminEmbyRestoreShuttingDown =>
      'Gjenopprettingen er fullført, og serveren slår seg av. Start den på nytt hvis den ikke starter av seg selv.';

  @override
  String get adminHiddenRemotely =>
      'Skjul på påloggingsskjermer ved ekstern tilkobling';

  @override
  String get adminHiddenFromUnusedDevices =>
      'Skjul på påloggingsskjermer på enheter brukeren aldri har logget på';

  @override
  String get adminSimultaneousStreamLimitHelp =>
      'Begrenser hvor mange videoer denne brukeren kan spille av samtidig.';

  @override
  String get adminUnlimited => 'Ubegrenset';

  @override
  String get adminAutoRemoteQuality => 'Automatisk ekstern kvalitet (Mbps)';

  @override
  String get adminAutoRemoteQualityHelp =>
      'Brukes eksternt når spilleren er satt til automatisk kvalitet. La feltet stå tomt for å oppdage den automatisk.';

  @override
  String get adminAllowCameraUpload => 'Tillat kameraopplasting';

  @override
  String get adminAllowSubtitleDownloading =>
      'Tillat nedlasting av undertekster';

  @override
  String get adminAllowMediaConversion => 'Tillat mediekonvertering';

  @override
  String get adminAllowSyncTranscoding =>
      'Tillat nedlastinger som krever transkoding';

  @override
  String get adminAllowSharingPersonalItems =>
      'Tillat deling av spillelister med andre brukere';

  @override
  String get adminAllowPreferenceAccess =>
      'Tillat endring av eget passord og profilbilde';

  @override
  String get adminTagMode => 'Taggmodus';

  @override
  String get adminEmbyConnect => 'Emby Koble til';

  @override
  String get adminEmbyConnectUser => 'Brukernavn eller e-post for Emby Connect';

  @override
  String get adminEmbyConnectHelp =>
      'Lar denne brukeren logge på fra hvilken som helst Emby-app uten å kjenne serveradressen.';

  @override
  String get adminEmbyConnectLink => 'Koble til';

  @override
  String get adminEmbyConnectUnlink => 'Koble fra';

  @override
  String get adminEmbyConnectLinked => 'Koblet til Emby Connect';

  @override
  String get adminEmbyConnectPending =>
      'Invitasjon sendt. Koblingen opprettes så snart den godtas.';

  @override
  String get adminEmbyConnectUnlinked => 'Kobling til Emby Connect fjernet';

  @override
  String get adminEmbyConnectNotFound =>
      'Ingen Emby Connect-konto har det brukernavnet eller den e-postadressen.';

  @override
  String get adminLibImportPlaylists => 'Importer spillelistefiler';

  @override
  String get adminLibExcludeFromSearch => 'Utelat fra globalt søk';

  @override
  String get adminLibForcedSubtitlesOnly => 'Last ned kun tvungne undertekster';

  @override
  String get adminLibImportCollections =>
      'Importer samlinger fra metadatanedlastere';

  @override
  String get adminLibThumbnailInterval =>
      'Intervall for miniatyrbilder i forhåndsvisning';

  @override
  String adminLibThumbnailEverySeconds(int count) {
    return 'Hvert $count. sekund';
  }

  @override
  String get adminLibThumbnailAtChapters => 'Ved kapittelmarkører';

  @override
  String get adminLibSaveThumbnailsWithMedia =>
      'Lagre miniatyrbilder for forhåndsvisning i mediemapper';

  @override
  String get adminLibrarySectionMarkers => 'Intromarkører';

  @override
  String get adminLibIntroDetection => 'Oppdag introer';

  @override
  String get adminLibIntroDetectionDuringScan =>
      'Oppdag introer under bibliotekskanningen';

  @override
  String get adminProviderEmbyGuide => 'Programguidedata fra Emby';

  @override
  String get adminLiveTvEmbyGuideSelectLineup =>
      'Velg en kanalliste. Sjekk postnummeret hvis ingen vises. Kanallister krever Emby Premiere.';

  @override
  String get adminLiveTvWakeServer => 'Vekk serveren for opptak';

  @override
  String get adminDrawerLiveTvChannels => 'Direkte-TV-kanaler';

  @override
  String get adminPageDescLiveTvChannels =>
      'Slå kanaler på og av, og angi rekkefølgen';

  @override
  String get adminLiveTvChannelsEmpty =>
      'Ingen kanaler ennå. De vises her så snart en TV-mottaker er satt opp og serveren har importert kanalene.';

  @override
  String get adminTranscodingHwaAdvanced => 'Avansert';

  @override
  String get adminTranscodingHwaHelp =>
      'Med Avansert kan du velge og sortere maskinvarekodekene.';

  @override
  String get adminTranscodingHwDecoders => 'Foretrukne maskinvaredekodere';

  @override
  String get adminTranscodingHwEncoders => 'Foretrukne maskinvareenkodere';

  @override
  String get adminTranscodingTempPathHelp =>
      'Hvor transkoderen lagrer arbeidsfilene sine. La feltet stå tomt for å bruke serverens datamappe.';

  @override
  String get adminTranscodingThrottleHelp =>
      'Bremser transkodingen når nok er bufret, for å redusere CPU-bruken.';

  @override
  String get adminTranscodingDownmixHelp =>
      'Øker volumet når lyden nedmikses. 1 beholder det opprinnelige volumet.';

  @override
  String get adminTranscodingFontExtraction =>
      'Tillat fortløpende uthenting av skrifttyper';

  @override
  String get adminTranscodingMaxResolution =>
      'Maksimal oppløsning for transkoding';

  @override
  String get adminTranscodingMaxResolutionHelp =>
      'En grense for all transkoding, uansett hvilken kvalitet appen ber om.';

  @override
  String get adminTranscodingToneMapSoftware =>
      'Tonekartlegging ved programvaretranskoding';

  @override
  String get adminTranscodingToneMapHardware =>
      'Tonekartlegging ved maskinvaretranskoding';

  @override
  String get adminTranscodingToneMapHelp =>
      'Hindrer at HDR-video ser mørk og blass ut når den transkodes.';

  @override
  String get adminNetworkingLocalAddress => 'Lokal IP-adresse';

  @override
  String get adminNetworkingLocalAddressHelp =>
      'Den lokale adressen serveren oppgir til apper. La feltet stå tomt for å oppdage den automatisk.';

  @override
  String get adminNetworkingBehindProxy =>
      'HTTPS håndteres av en omvendt proxy';

  @override
  String get adminNetworkingExternalDomain => 'Eksternt domene';

  @override
  String get adminNetworkingExternalDomainHelp =>
      'Et domene eller dynamisk DNS-navn for eksterne tilkoblinger, uten protokoll eller port. Kreves for egendefinerte sertifikater.';

  @override
  String get adminNetworkingUpnp => 'Aktiver automatisk porttilordning';

  @override
  String get adminNetworkingUpnpHelp =>
      'Prøver å tilordne den offentlige porten til den lokale porten med UPnP. Noen rutere støtter ikke dette.';

  @override
  String get adminNetworkingProxyHeaders =>
      'Les proxy-hoder for klientadresser';

  @override
  String get adminNetworkingProxyHeadersHelp =>
      'Bruker hoder som X-Forwarded-For til å finne adressen til hver klient. Slå bare på dette bak en omvendt proxy.';

  @override
  String get adminNetworkingProxyHeadersRemote =>
      'Bare når de inneholder eksterne adresser';

  @override
  String get adminNetworkingIpv4Only => 'Bruk IPv4 for utgående forespørsler';

  @override
  String get adminNetworkingIpv4OnlyHelp =>
      'Brukes når metadataleverandører og andre tjenester ikke kan nås over IPv6.';

  @override
  String get adminOnePerLine => 'Én per linje';

  @override
  String get adminStreamingStreamLimit => 'Maks. samtidige videostrømmer';

  @override
  String get adminStreamingStreamLimitHelp =>
      'Hvor mange videoer som kan spilles av samtidig på serveren. 0 betyr ingen grense.';

  @override
  String get adminSyncJobsConversions => 'Konverteringsjobber';

  @override
  String get adminSyncJobsDownloads => 'Nedlastingsjobber';

  @override
  String get adminSyncJobsEmpty => 'Ingen jobber';

  @override
  String get adminSyncJobCancel => 'Avbryt jobb';

  @override
  String adminSyncJobCancelConfirm(String name) {
    return 'Vil du avbryte $name og fjerne den fra listen?';
  }

  @override
  String get adminSyncJobConverting => 'Konverterer';

  @override
  String get adminSyncJobReady => 'Klar til overføring';

  @override
  String get adminSyncJobTransferring => 'Overfører';

  @override
  String get adminSyncJobCompletedWithError => 'Fullført med feil';

  @override
  String adminSyncJobItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementer',
      one: '1 element',
    );
    return '$_temp0';
  }

  @override
  String get adminDrawerDatabase => 'Database';

  @override
  String get adminPageDescDatabase => 'Hurtigbufferstørrelse og vedlikehold';

  @override
  String get adminDatabaseWarning =>
      'Dette er avanserte innstillinger. La dem stå på standardverdiene med mindre du har en grunn til å endre dem.';

  @override
  String get adminDatabaseCacheSize =>
      'Hurtigbufferstørrelse for database (MB)';

  @override
  String get adminDatabaseCacheSizeHelp =>
      'Hvor mye av hver databasefil serveren holder i minnet. Mer kan gjøre serveren raskere. Trer i kraft etter en omstart.';

  @override
  String get adminDatabaseOptimize =>
      'Optimaliser databasen når serveren avsluttes';

  @override
  String get adminDatabaseOptimizeHelp =>
      'Vanligvis gjør dette ingenting, men av og til kjøres det en analyse som forbedrer spørringene på serveren. Avslutning kan ta lengre tid.';

  @override
  String get adminDatabaseAnalysisLimit => 'Radgrense for analyse';

  @override
  String get adminDatabaseAnalysisLimitHelp =>
      'Omtrent hvor mange rader i hver indeks optimaliseringstrinnet leser. Flere rader gir bedre resultat, men kan gjøre avslutningen tregere.';

  @override
  String get adminDatabaseVacuum => 'Komprimer databasen ved neste oppstart';

  @override
  String get adminDatabaseVacuumHelp =>
      'Bygger opp databasefilen på nytt slik at den tar minst mulig plass, noe som kan forbedre ytelsen. Serveren kan ikke brukes mens dette pågår og viser ingen fremdrift, så ikke tving den til å lukkes. Innstillingen slår seg av automatisk etter denne oppstarten.';

  @override
  String get adminDrawerCinemaIntros => 'Kinointroer';

  @override
  String get adminPageDescCinemaIntros => 'Trailere og introer før avspilling';

  @override
  String get adminCinemaIntrosPlayBefore => 'Spill av introer før';

  @override
  String get adminCinemaIntrosUpcoming =>
      'Inkluder trailere fra nye og kommende filmer';

  @override
  String get adminCinemaIntrosOlder => 'Inkluder trailere fra eldre filmer';

  @override
  String get adminCinemaIntrosLibrary =>
      'Inkluder trailere fra filmer i bibliotekene mine';

  @override
  String get adminCinemaIntrosLibraryHelp =>
      'Krever at lokale trailere er satt opp.';

  @override
  String get adminCinemaIntrosCount => 'Antall trailere som skal spilles av';

  @override
  String get adminCinemaIntrosParental => 'Smart foreldrekontroll';

  @override
  String get adminCinemaIntrosParentalHelp =>
      'Velger bare trailere med samme eller lavere aldersgrense enn det som spilles av.';

  @override
  String get adminCinemaIntrosUnwatchedOnly =>
      'Spill bare av introer før usett innhold';

  @override
  String get adminCinemaIntrosSimilarOnly =>
      'Spill bare av trailere som ligner på det som spilles av';

  @override
  String get adminCinemaIntrosSimilarOnlyHelp =>
      'Basert på felles sjangre, tagger, studioer og lignende.';

  @override
  String get adminCinemaIntrosCustom => 'Egendefinerte introer';

  @override
  String get adminCinemaIntrosCustomPath => 'Mappe for egendefinerte introer';

  @override
  String get adminCinemaIntrosCustomPathHelp =>
      'En mappe med videoer. Én velges tilfeldig og spilles av etter trailerne.';

  @override
  String get adminCinemaIntrosCodecPath => 'Mappe for kodekintroer';

  @override
  String get adminCinemaIntrosCodecPathHelp =>
      'En mappe med videoer. En video der filnavnet samsvarer med videokodeken, lydkodeken, lydprofilen eller en tagg, spilles av før hovedfilmen.';

  @override
  String get adminDrawerDlna => 'DLNA';

  @override
  String get adminPageDescDlna => 'Play To og DLNA-serveren';

  @override
  String get adminDlnaPlayTo => 'Aktiver DLNA Play To';

  @override
  String get adminDlnaPlayToHelp =>
      'Emby kan finne enheter i nettverket ditt og fjernstyre dem.';

  @override
  String get adminDlnaServer => 'Aktiver DLNA-serveren';

  @override
  String get adminDlnaServerHelp =>
      'Lar serveren strømme medier til DLNA-enheter.';

  @override
  String get adminDlnaDefaultUser => 'Standardbruker';

  @override
  String get adminDlnaDefaultUserHelp =>
      'Hvilke biblioteker tilkoblede enheter ser. En enhetsprofil kan overstyre dette.';

  @override
  String get adminDlnaDebugLog => 'Aktiver feilsøkingslogging for DLNA';

  @override
  String get adminDlnaDebugLogHelp =>
      'Gir store loggfiler. Slå dette på bare når du feilsøker.';

  @override
  String get adminDrawerCameraUpload => 'Kameraopplasting';

  @override
  String get adminPageDescCameraUpload => 'Hvor bilder fra telefoner lagres';

  @override
  String get adminCameraUploadPath => 'Mappe for kameraopplasting';

  @override
  String get adminCameraUploadPathHelp =>
      'La feltet stå tomt for å bruke standardmappen. En egendefinert mappe må også legges til som et bibliotek.';

  @override
  String get adminCameraUploadSubfolders =>
      'Opprett en undermappe for hver enhet';

  @override
  String get adminDrawerConversions => 'Konverteringer';

  @override
  String get adminPageDescConversions => 'Konverterte medier og nedlastinger';

  @override
  String get adminConversionsTempPath => 'Mappe for midlertidige filer';

  @override
  String get adminConversionsTempPathHelp =>
      'Hvor medier lagres mens de konverteres.';

  @override
  String get adminConversionsFullSpeed => 'Konverter i full hastighet';

  @override
  String get adminConversionsFullSpeedHelp =>
      'Konverteringer kjøres sakte som standard for å holde belastningen lav.';

  @override
  String get adminDrawerPremiere => 'Emby Premiere';

  @override
  String get adminPageDescPremiere => 'Lisensstatus og nøkkel';

  @override
  String get adminPremiereActive => 'Premiere er aktiv på denne serveren.';

  @override
  String get adminPremiereInactive =>
      'Denne serveren har ingen Premiere-nøkkel.';

  @override
  String get adminPremiereKeyInvalid =>
      'En nøkkel er angitt, men er ikke aktiv. Den kan være skrevet feil eller utløpt.';

  @override
  String get adminPremiereCurrentKey => 'Gjeldende nøkkel';

  @override
  String get adminPremiereNewKey => 'Ny nøkkel';

  @override
  String get adminPremiereNewKeyHint =>
      'Lim inn nøkkelen fra e-posten din om Emby Premiere.';

  @override
  String get adminPremiereSaveKey => 'Lagre nøkkel';

  @override
  String get adminPremiereRemoveKey => 'Fjern nøkkel';

  @override
  String get adminPremiereKeyRejected =>
      'Emby lagret nøkkelen, men godtok den ikke.';

  @override
  String get adminPremiereLoadFailed =>
      'Kunne ikke laste inn Premiere-statusen';

  @override
  String get embyPremiereRequiredTitle => 'Krever Emby Premiere';

  @override
  String get embyPremiereRequiredBody =>
      'Dette krever et aktivt Emby Premiere-abonnement på serveren.';

  @override
  String get embyPremiereRequiredSaveBody =>
      'Dette krever et aktivt Emby Premiere-abonnement. Emby beholder innstillingen, men bruker den ikke før Premiere er aktiv.';

  @override
  String get embyPremiereLearnMore => 'Les mer';

  @override
  String get embyPremiereSaveAnyway => 'Lagre likevel';

  @override
  String get embyPremiereEnterKey => 'Skriv inn nøkkel';

  @override
  String get adminPremiereNote =>
      'Krever Emby Premiere. Serveren beholder denne innstillingen, men bruker den ikke før Premiere er aktiv.';

  @override
  String adminExternalIdLabel(String name) {
    return '$name-ID';
  }

  @override
  String get adminExternalIdTypePerson => 'Person';

  @override
  String get adminExternalIdTypeArtist => 'Artist';

  @override
  String get adminExternalIdTypeAlbumArtist => 'Album Artist';

  @override
  String get adminExternalIdTypeOtherArtist => 'Annen artist';

  @override
  String get adminExternalIdTypeReleaseGroup => 'Utgivelsesgruppe';

  @override
  String get adminExternalIdTypeBook => 'Bok';

  @override
  String get adminPlaybackHwAccelWarning =>
      'Maskinvareakselerasjon kan være ustabil på enkelte systemer. Hold operativsystemet og skjermdriverne oppdatert, og sett dette tilbake til Ingen hvis videoen slutter å spilles av.';

  @override
  String get adminLibMetadataChangeHelp =>
      'Endringer i metadatainnstillingene gjelder nytt innhold. For å oppdatere eksisterende innhold kan du kjøre en oppdatering fra detaljsiden eller oppdatere biblioteket.';

  @override
  String get adminLibFetcherSettings => 'Innstillinger for innhenting';

  @override
  String adminLibImageOptionsTitle(String type) {
    return 'Bildealternativer for $type';
  }

  @override
  String get adminLibFetchImages => 'Hent bilder';

  @override
  String get adminLibMaxBackdrops =>
      'Maksimalt antall bakgrunnsbilder per element';

  @override
  String get adminLibMinBackdropWidth =>
      'Minimumsbredde for nedlasting av bakgrunnsbilder';

  @override
  String get adminImageTypeArt => 'Clearart';

  @override
  String get adminImageTypeBox => 'Omslag';

  @override
  String get adminImageTypeBoxRear => 'Omslag (bakside)';

  @override
  String get adminImageTypeDisc => 'Plate';

  @override
  String get adminImageTypeMenu => 'Meny';

  @override
  String get adminActivityMediaDetails => 'Mediedetaljer';

  @override
  String get adminNetworkingOtherPublishedUriHint =>
      'f.eks. 192.168.1.0/24=http://192.168.1.5:8096';

  @override
  String get adminMetadataFieldOriginalLanguage => 'Originalspråk';

  @override
  String get adminMetadataFieldDateAdded => 'Dato lagt til';

  @override
  String get adminMetadataFieldArtists => 'Artister';

  @override
  String get adminMetadataFieldAlbumArtists => 'Albumartister';

  @override
  String get adminMetadataFieldAlbum => 'Album';

  @override
  String get adminMetadataFieldSeriesName => 'Serienavn';

  @override
  String get adminMetadataFieldEpisodeNumber => 'Episodenummer';

  @override
  String get adminMetadataFieldSeasonNumber => 'Sesongnummer';

  @override
  String get adminMetadataFieldTrackNumber => 'Spornummer';

  @override
  String get adminMetadataFieldDiscNumber => 'Platenummer';

  @override
  String get adminMetadataFieldAirTime => 'Sendetid';

  @override
  String get adminMetadataFieldRuntime => 'Spilletid i minutter';

  @override
  String get adminMetadataFieldPlaceOfBirth => 'Fødested';

  @override
  String get adminMetadataFieldBirthDate => 'Fødselsdato';

  @override
  String get adminMetadataFieldBirthYear => 'Fødselsår';

  @override
  String get adminMetadataFieldDeathDate => 'Dødsdato';

  @override
  String get adminMetadataFieldAspectRatio => 'Opprinnelig sideforhold';

  @override
  String get adminMetadataFieldAirsBeforeSeason => 'Sendes før sesong';

  @override
  String get adminMetadataFieldAirsAfterSeason => 'Sendes etter sesong';

  @override
  String get adminMetadataFieldAirsBeforeEpisode => 'Sendes før episode';

  @override
  String get adminMetadataNamesHelp => 'Skill flere navn med semikolon.';

  @override
  String get adminMetadataSectionRatings => 'Vurderinger';

  @override
  String get adminMetadataItemLocked =>
      'Metadataene for dette elementet er låst. Lås dem opp før du identifiserer det.';

  @override
  String get adminMetadataNameOrIdRequired =>
      'Skriv inn et navn eller en ekstern ID.';

  @override
  String get adminLibMetadataReaders => 'Metadatalesere';

  @override
  String adminLibSimilarProvidersFor(String type) {
    return 'Leverandører for lignende elementer: $type';
  }

  @override
  String get adminLibMediaSegmentProviders => 'Leverandører for mediesegmenter';

  @override
  String get adminLibEnableLibrary => 'Aktiver biblioteket';

  @override
  String get adminLibEnableLibraryHelp =>
      'Hvis du deaktiverer biblioteket, skjules det fra alle brukervisninger.';

  @override
  String get adminLibSaveLyricsWithMedia => 'Lagre sangtekster i mediemapper';

  @override
  String get adminLibUseCustomTagDelimiters =>
      'Bruk egendefinert skilletegn for tagger';

  @override
  String get adminLibCustomTagDelimiters =>
      'Egendefinert skilletegn for tagger';

  @override
  String get adminLibCustomTagDelimitersHelp =>
      'Tegn som skal behandles som skilletegn mellom tagger.';

  @override
  String get adminLibDelimiterWhitelist => 'Hviteliste for skilletegn';

  @override
  String get adminLibDelimiterWhitelistHelp =>
      'Oppføringer som skal holdes utenfor oppdeling av tagger, én per linje.';

  @override
  String get adminLibDownloadLanguages => 'Nedlastingsspråk';

  @override
  String get adminLibraryFolderRequired =>
      'Legg til minst én mappe i dette biblioteket.';

  @override
  String get adminRenameLibraryWarning =>
      'Hvis du gir et bibliotek nytt navn, mister det alle metadataene sine. Fortsett med forsiktighet.';

  @override
  String adminDeleteLibraryConfirm(String name) {
    return 'Vil du fjerne biblioteket «$name»? Filer på disken slettes ikke.';
  }

  @override
  String get adminDeleteLibraryLocations =>
      'Disse medieplasseringene blir fjernet fra biblioteket:';

  @override
  String get adminRefreshMode => 'Oppdateringsmodus';

  @override
  String get adminRefreshModeScan => 'Skann etter nye og oppdaterte filer';

  @override
  String get adminRefreshModeMissing => 'Søk etter manglende metadata';

  @override
  String get adminReplaceTrickplayImages =>
      'Erstatt eksisterende trickplay-bilder';

  @override
  String get adminRefreshDialogHelp =>
      'Metadata oppdateres basert på innstillingene og internettjenestene som er aktivert i kontrollpanelet.';

  @override
  String adminActivityCount(String shown, String total) {
    return '$shown av $total';
  }

  @override
  String get adminLiveTvTabSources => 'Tunere og programguide';

  @override
  String get adminLiveTvTabRecordings => 'Opptak';

  @override
  String get adminLiveTvAddTuner => 'Legg til tunerenhet';

  @override
  String get adminLiveTvEditTuner => 'Rediger tunerenhet';

  @override
  String get adminLiveTvTunerType => 'Tunertype';

  @override
  String get adminLiveTvDetectDevices => 'Finn enhetene mine';

  @override
  String get adminLiveTvNoNewDevices => 'Ingen nye enheter funnet';

  @override
  String get adminLiveTvDrmNote => 'Kanaler med DRM blir ikke importert.';

  @override
  String get adminLiveTvTunerSaved => 'Tuner lagret';

  @override
  String get adminLiveTvDeleteTuner => 'Slett tunerenhet';

  @override
  String get adminLiveTvDeleteTunerConfirm =>
      'Er du sikker på at du vil slette denne tunerenheten?';

  @override
  String get adminLiveTvDeleteProvider => 'Slett guideleverandør';

  @override
  String get adminLiveTvDeleteProviderConfirm =>
      'Er du sikker på at du vil slette denne guideleverandøren?';

  @override
  String get adminLiveTvProviderSaved => 'Guideleverandør lagret';

  @override
  String get adminLiveTvAddProvider => 'Legg til leverandør';

  @override
  String get adminLiveTvRefreshGuide => 'Oppdater guidedata';

  @override
  String get adminLiveTvMapChannels => 'Tilordne kanaler';

  @override
  String get adminLiveTvNoTunerChannels => 'Ingen tunerkanaler funnet';

  @override
  String get adminLiveTvXmltvPathHelp =>
      'En bane eller URL til en XMLTV-fil. Serveren leser den og ser etter oppdateringer. Du er selv ansvarlig for å opprette og oppdatere filen.';

  @override
  String adminLiveTvSdCreateAccount(String url) {
    return 'Opprett en konto på $url';
  }

  @override
  String get adminLiveTvSdSignIn => 'Logg på';

  @override
  String get adminLiveTvSdLineup => 'Kanalliste';

  @override
  String get adminLiveTvSdSelectLineup =>
      'Velg en kanalliste. Hvis ingen vises, sjekk brukernavn, passord og postnummer.';

  @override
  String get adminLiveTvGuideDays =>
      'Antall dager med guidedata som skal lastes ned';

  @override
  String get adminLiveTvGuideDaysHelp =>
      'Flere dager gjør at du kan planlegge lenger frem og se flere programmer, men nedlastingen tar lenger tid. Automatisk velger en verdi basert på antall kanaler.';

  @override
  String get adminLiveTvRecordingPath => 'Standard opptaksbane';

  @override
  String get adminLiveTvRecordingPathHelp =>
      'Hvor opptak lagres. Hvis feltet er tomt, brukes serverens programdatamappe.';

  @override
  String get adminLiveTvStartWhenPossible => 'Start når det er mulig';

  @override
  String get adminLiveTvStopWhenPossible => 'Stopp når det er mulig';

  @override
  String get adminLiveTvMinutesBefore => 'minutter før';

  @override
  String get adminLiveTvMinutesAfter => 'minutter etter';

  @override
  String get adminLiveTvSectionGuide => 'Guidedata';

  @override
  String get adminLiveTvSectionDefaultRecording =>
      'Standard opptaksinnstillinger';

  @override
  String get adminLiveTvSectionMetadata => 'Metadata for opptak';

  @override
  String adminUserLastActivity(String time) {
    return 'Siste aktivitet $time';
  }

  @override
  String get adminCurrentPassword => 'Nåværende passord';

  @override
  String get adminChannelAccess => 'Kanaltilgang';

  @override
  String get adminDeviceAccess => 'Enhetstilgang';

  @override
  String get adminDeleteFromAllLibraries => 'Alle biblioteker';

  @override
  String get adminUserDisabledBanner =>
      'Denne brukeren er deaktivert. Slå av Deaktivert under Tillatelser for å la brukeren logge på igjen.';

  @override
  String get adminNewPasswordEmpty => 'Nytt passord kan ikke være tomt';

  @override
  String get adminScheduleStartBeforeEnd => 'Starttiden må være før sluttiden';

  @override
  String get adminDashboardAlerts => 'Varsler';

  @override
  String get adminSessionGoHome => 'Gå til startskjermen';

  @override
  String get adminPlayMethodRemux => 'Remuxing';

  @override
  String get adminPlayMethodDirectStream => 'Direktestrømming';

  @override
  String get adminPlayMethodDirectPlay => 'Direkteavspilling';

  @override
  String get adminLogLevelTrace => 'Sporing';

  @override
  String get adminLogLevelDebug => 'Feilsøking';

  @override
  String get adminLogLevelInformation => 'Informasjon';

  @override
  String get adminLogLevelWarning => 'Advarsel';

  @override
  String get adminLogLevelError => 'Feil';

  @override
  String get adminLogLevelCritical => 'Kritisk';

  @override
  String get adminLogLevelNone => 'Ingen';

  @override
  String get adminActivityAllUsers => 'Alle brukere';

  @override
  String adminTaskLastRan(String time, String duration) {
    return 'Sist kjørt $time, varte i $duration.';
  }

  @override
  String get adminTaskResultFailed => 'Mislyktes';

  @override
  String get adminTaskResultCancelled => 'Avbrutt';

  @override
  String get adminTaskResultAborted => 'Avbrutt fordi serveren ble slått av';

  @override
  String adminDurationSecondsShort(String seconds) {
    return '$seconds s';
  }

  @override
  String get adminDeleteTaskTrigger => 'Slett oppgaveutløser';

  @override
  String get adminDeleteTaskTriggerConfirm =>
      'Er du sikker på at du vil slette denne oppgaveutløseren?';

  @override
  String adminTaskTriggerEveryMinutes(String minutes) {
    return 'Hvert $minutes. minutt';
  }

  @override
  String adminTaskTriggerEveryHours(String hours) {
    return 'Hver $hours. time';
  }

  @override
  String adminTaskMinutesValue(String minutes) {
    return '$minutes minutter';
  }

  @override
  String adminTaskHoursValue(String hours) {
    return '$hours timer';
  }

  @override
  String get adminTimeLimitHours => 'Tidsgrense (timer)';

  @override
  String get adminTranscodingDecodingFor => 'Aktiver maskinvaredekoding for';

  @override
  String get adminTranscodingThreadCountHelp =>
      'Maksimalt antall tråder en transkoding kan bruke. Færre tråder gir lavere CPU-bruk, men kan bli for tregt for jevn avspilling.';

  @override
  String get adminTranscodingThreadMax => 'Maks';

  @override
  String get adminTranscodingFfmpegPath => 'FFmpeg-bane';

  @override
  String get adminTranscodingFfmpegPathHelp =>
      'FFmpeg som serveren kjører. Dette stilles inn på serveren, ikke her.';

  @override
  String get adminTranscodingAudioSeek => 'Søkestrategi for lyd';

  @override
  String get adminTranscodingAudioSeekHelp =>
      'Hvordan serveren håndterer lyd når du spoler i en HLS-strøm.';

  @override
  String get adminTranscodingTrimCopiedAudio => 'Trim kopiert lyd';

  @override
  String get adminTranscodingTranscodeAudio => 'Transkode lyd';

  @override
  String get adminResumeMinAudiobookMinutes =>
      'Minstetid for å gjenoppta lydbok (minutter)';

  @override
  String get adminResumeMinAudiobookHelp =>
      'Lydbøker som stoppes før dette tidspunktet, regnes som uavspilte.';

  @override
  String get adminResumeAudiobookRemaining =>
      'Gjenstående minutter for å gjenoppta lydbok';

  @override
  String get adminResumeAudiobookRemainingHelp =>
      'Lydbøker som stoppes med færre minutter igjen enn dette, regnes som avspilte.';

  @override
  String get adminBrandingSplashSection => 'Oppstartsskjerm';

  @override
  String get adminBrandingSectionWebClient => 'Nettklient';

  @override
  String get adminBrandingSplashSizeHint =>
      'Egendefinerte bilder bør ha sideforholdet 16x9 og en minstestørrelse på 1920x1080.';

  @override
  String get adminNetworkingSectionServerAddress =>
      'Innstillinger for serveradresse';

  @override
  String get adminNetworkingSectionHttps => 'HTTPS-innstillinger';

  @override
  String get adminNetworkingSectionRemoteAccess =>
      'Innstillinger for fjerntilgang';

  @override
  String get adminNetworkingSectionIpProtocols => 'IP-protokoller';

  @override
  String get adminNetworkingSectionDiscovery => 'Nettverksoppdagelse';

  @override
  String get adminNetworkingSectionFirewall =>
      'Brannmur- og proxyinnstillinger';

  @override
  String get adminNetworkingLocalHttpPort => 'Lokalt HTTP-portnummer';

  @override
  String get adminNetworkingLocalHttpPortHelp =>
      'TCP-portnummeret for HTTP-serveren.';

  @override
  String get adminNetworkingEnableHttpsHelp =>
      'Lytt på HTTPS-porten. Et gyldig sertifikat må også være angitt for at dette skal tre i kraft.';

  @override
  String get adminNetworkingLocalHttpsPort => 'Lokalt HTTPS-portnummer';

  @override
  String get adminNetworkingLocalHttpsPortHelp =>
      'TCP-portnummeret for HTTPS-serveren.';

  @override
  String get adminNetworkingBaseUrlHelp =>
      'Legger til en undermappe i serverens URL, for eksempel https://example.com/jellyfin.';

  @override
  String get adminNetworkingBindAddress => 'Bind til lokal nettverksadresse';

  @override
  String get adminNetworkingBindAddressHelp =>
      'Overstyrer den lokale IP-adressen til HTTP-serveren. La feltet stå tomt for å binde til alle adresser. Endringer krever omstart.';

  @override
  String get adminNetworkingLanNetworksHelp =>
      'IP-adresser eller IP/nettmaske-oppføringer for nettverk som regnes som lokale for båndbredde- og fjerntilgangsgrenser. La feltet stå tomt for å regne alle RFC1918-adresser som lokale.';

  @override
  String get adminNetworkingKnownProxiesHelp =>
      'IP-adresser eller vertsnavn for proxyer foran denne serveren. Nødvendig for å lese X-Forwarded-For-hoder. Endringer krever omstart.';

  @override
  String get adminNetworkingCustomCertPath =>
      'Bane til egendefinert SSL-sertifikat';

  @override
  String get adminNetworkingCertPathHelp =>
      'Bane til en PKCS #12-fil med sertifikat og privat nøkkel, for TLS på et egendefinert domene.';

  @override
  String get adminNetworkingCertPasswordHelp =>
      'Skriv inn passordet hvis sertifikatet ditt krever det.';

  @override
  String get adminNetworkingAllowRemote =>
      'Tillat eksterne tilkoblinger til denne serveren';

  @override
  String get adminNetworkingAllowRemoteHelp =>
      'Når dette er slått av, blokkeres alle eksterne tilkoblinger.';

  @override
  String get adminNetworkingRemoteIpFilterHelp =>
      'IP-adresser eller IP/nettmaske-oppføringer for eksterne nettverk. La feltet stå tomt for å tillate alle eksterne adresser.';

  @override
  String get adminNetworkingRemoteIpFilterMode =>
      'Filtermodus for eksterne IP-adresser';

  @override
  String get adminNetworkingPublicHttpPortHelp =>
      'Den offentlige porten som er tilordnet den lokale HTTP-porten.';

  @override
  String get adminNetworkingPublicHttpsPortHelp =>
      'Den offentlige porten som er tilordnet den lokale HTTPS-porten.';

  @override
  String get adminNetworkingAutoDiscoveryLabel =>
      'Aktiver automatisk oppdagelse';

  @override
  String get adminNetworkingAutoDiscoveryHelp =>
      'Lar apper finne denne serveren på UDP-port 7359.';

  @override
  String get adminNetworkingSamePublishedUri =>
      'Bruk samme publiserte server-URI for intern og ekstern tilgang';

  @override
  String get adminNetworkingPublishedUri => 'Publisert server-URI';

  @override
  String get adminNetworkingPublishedUriHelp =>
      'Overstyrer URI-en serveren oppgir, basert på grensesnittet eller klientens IP-adresse.';

  @override
  String get adminNetworkingInternalUri => 'Intern URI';

  @override
  String get adminNetworkingInternalUriHelp =>
      'Publisert server-URI for intern tilgang.';

  @override
  String get adminNetworkingExternalUri => 'Ekstern URI';

  @override
  String get adminNetworkingExternalUriHelp =>
      'Publisert server-URI for ekstern tilgang.';

  @override
  String get adminNetworkingOtherPublishedUris => 'Andre publiserte URI-er';

  @override
  String get adminNetworkingOtherPublishedUrisHelp =>
      'URI-er for ett subnett eller grensesnitt, skrevet som subnett=URI.';

  @override
  String get adminBackupsHelp =>
      'Opprett og gjenopprett øyeblikksbilder av serveren din. De kan inkludere databasen, metadata, undertekster og trickplay-bilder.';

  @override
  String get adminBackupDisclaimer =>
      'Avhengig av størrelsen på biblioteket ditt kan sikkerhetskopieringen ta en stund.';

  @override
  String get adminBackupTasksWarningTitle => 'Planlagte oppgaver kjører';

  @override
  String get adminBackupTasksWarning =>
      'Stopp disse oppgavene eller vent til de er ferdige før du oppretter en sikkerhetskopi.';

  @override
  String get adminBackupArchiveNotFound =>
      'Serveren fant ikke dette sikkerhetskopiarkivet.';

  @override
  String get adminRestoreInProgress => 'Gjenoppretting pågår';

  @override
  String get adminRestoreWaitingForServer =>
      'Venter på at serveren blir tilgjengelig igjen.';

  @override
  String get adminRestoreSucceeded => 'Gjenoppretting fullført';

  @override
  String get adminLogWatch => 'Se på';

  @override
  String get adminLogStopWatching => 'Slutt å se';

  @override
  String get adminPluginInstallConfirmTitle =>
      'Bekreft installasjon av tillegg';

  @override
  String get adminPluginInstallDisclaimer =>
      'Å installere et tredjepartstillegg innebærer risiko. Det kan inneholde ustabil eller skadelig kode og kan endres når som helst. Installer bare tillegg fra utviklere du stoler på, og vær klar over hva de kan gjøre, som å kontakte eksterne tjenester, sinke bibliotekskanninger eller legge til bakgrunnsoppgaver.';

  @override
  String get adminGroupOverview => 'Oversikt';

  @override
  String get adminGroupLibrary => 'Bibliotek';

  @override
  String get adminGroupPlayback => 'Avspilling';

  @override
  String get adminGroupPeople => 'Mennesker';

  @override
  String get adminGroupSystem => 'System';

  @override
  String get adminAreasLabel => 'Adminområder';

  @override
  String get adminPagesLabel => 'Sider';

  @override
  String get adminPageDescDashboard => 'Serverstatus, økter og nylig aktivitet';

  @override
  String get adminPageDescAnalytics =>
      'Bibliotekstørrelser, kodeker og formater';

  @override
  String get adminPageDescActivity => 'Alt som har skjedd på serveren';

  @override
  String get adminPageDescTasks => 'Skanninger, oppryddinger og utløsere';

  @override
  String get adminPageDescLibraries => 'Mapper, skannere og metadatahentere';

  @override
  String get adminPageDescDisplay => 'Hvordan biblioteker vises for brukere';

  @override
  String get adminPageDescMetadata => 'Standardspråk, land og bilder';

  @override
  String get adminPageDescNfo => 'Lesing og lagring av Kodi NFO';

  @override
  String get adminPageDescLiveTv => 'Tunere, programguidedata og opptak';

  @override
  String get adminPageDescTranscoding =>
      'Maskinvareakselerasjon, kodere, tonekartlegging';

  @override
  String get adminPageDescResume =>
      'Når elementer regnes som startet eller avspilt';

  @override
  String get adminPageDescStreaming => 'Bitrategrense for ekstern tilgang';

  @override
  String get adminPageDescTrickplay => 'Miniatyrbilder ved spoling';

  @override
  String get adminPageDescUsers => 'Kontoer, tilgang og foreldrekontroll';

  @override
  String get adminPageDescDevices => 'Påloggede enheter og navnene deres';

  @override
  String get adminPageDescApiKeys => 'Nøkler for apper og skript';

  @override
  String get adminPageDescSettings => 'Servernavn, språk, filbaner, ytelse';

  @override
  String get adminPageDescBranding =>
      'Påloggingsmelding, egendefinert CSS, oppstartsskjerm';

  @override
  String get adminPageDescNetworking => 'Porter, HTTPS, LAN og ekstern tilgang';

  @override
  String get adminPageDescPlugins => 'Installerte tillegg og katalogen';

  @override
  String get adminPageDescRepositories => 'Hvor tilleggene kommer fra';

  @override
  String get adminPageDescBackups =>
      'Opprett og gjenopprett sikkerhetskopier av serveren';

  @override
  String get adminPageDescLogs => 'Serverens loggfiler';

  @override
  String adminSearchSettingsHint(int count) {
    return 'Søk i $count innstillinger';
  }

  @override
  String get adminSearchNoResults => 'Ingen matchende innstillinger';

  @override
  String get adminSearchClear => 'Tøm søk';

  @override
  String get adminUnsavedChanges => 'Ulagrede endringer';

  @override
  String get adminDiscard => 'Forkast';

  @override
  String get adminLeaveTitle => 'Forkaste ulagrede endringer?';

  @override
  String get adminLeaveMessage =>
      'Endringene på denne siden er ikke lagret ennå.';

  @override
  String get adminKeepEditing => 'Fortsett å redigere';

  @override
  String get adminDashboardLoadFailed => 'Kunne ikke laste dashbordet';

  @override
  String get adminMediaOverview => 'Medieoversikt';

  @override
  String get adminMediaTotalsError =>
      'Kunne ikke laste inn servermedietotaler.';

  @override
  String get adminMediaOverviewSubtitle =>
      'En rask lesning om hvor mye innhold som er på denne serveren.';

  @override
  String adminPluginUpdatesAvailable(int count) {
    return 'Tilgjengelige tilleggsoppdateringer: $count';
  }

  @override
  String adminPluginsRequiringRestart(int count) {
    return 'Tillegg som krever omstart: $count';
  }

  @override
  String adminFailedScheduledTasks(int count) {
    return 'Mislykkede planlagte oppgaver: $count';
  }

  @override
  String get analyticsMediaDistribution => 'Mediedistribusjon';

  @override
  String get analyticsVideoCodecs => 'Videokodeker';

  @override
  String get analyticsAudioCodecs => 'Lydkodeker';

  @override
  String get analyticsContainers => 'Containere';

  @override
  String get analyticsTopGenres => 'Topp sjangere';

  @override
  String get analyticsReleaseYears => 'Utgivelsesår';

  @override
  String get analyticsContentRatings => 'Innholdsvurderinger';

  @override
  String get analyticsRuntimeBuckets => 'Runtime Bøtter';

  @override
  String get analyticsFileFormats => 'Filformater';

  @override
  String get analyticsNoData => 'Ingen data tilgjengelig.';

  @override
  String get adminServerInfo => 'Serverinfo';

  @override
  String get adminRestartPending => 'Venter på nytt';

  @override
  String get adminServerPaths => 'Serverbaner';

  @override
  String get adminServerActions => 'Serverhandlinger';

  @override
  String get adminRestartServer => 'Start server på nytt';

  @override
  String get adminShutdownServer => 'Slå av server';

  @override
  String get adminLibraryScanStarted => 'Bibliotekskanning startet';

  @override
  String errorGeneric(String error) {
    return 'Feil: $error';
  }

  @override
  String get adminServerRebootInProgress => 'Server omstart pågår';

  @override
  String get adminServerRebootMessage =>
      'Server omstart pågår, vennligst start Moonfin på nytt';

  @override
  String get adminActiveSessions => 'Aktive økter';

  @override
  String get adminSessionsLoadFailed => 'Kunne ikke laste inn økter';

  @override
  String get adminNoActiveSessions => 'Ingen aktive økter';

  @override
  String get adminRecentActivity => 'Nylig aktivitet';

  @override
  String get adminNoRecentActivity => 'Ingen nylig aktivitet';

  @override
  String adminCommandFailed(String error) {
    return 'Kommandoen mislyktes: $error';
  }

  @override
  String get adminSendMessage => 'Send melding';

  @override
  String get adminMessageTextHint => 'Meldingstekst';

  @override
  String get adminSetVolume => 'Still inn volum';

  @override
  String get sessionPrev => 'Forrige';

  @override
  String get sessionRewind => 'Spole';

  @override
  String get sessionForward => 'Fremover';

  @override
  String get sessionNext => 'Neste';

  @override
  String get sessionVolumeDown => 'Vol –';

  @override
  String get sessionVolumeUp => 'Vol +';

  @override
  String get uhd4k => '4K';

  @override
  String get nowPlaying => 'Spiller nå';

  @override
  String get volume => 'Volum';

  @override
  String get actions => 'Handlinger';

  @override
  String get videoCodec => 'Videokodek';

  @override
  String get audioCodec => 'Lydkodek';

  @override
  String get hwAccel => 'HW-akselerasjon';

  @override
  String get completion => 'Fullføring';

  @override
  String get adminClearDates => 'Klare datoer';

  @override
  String get adminActivitySeverityAll => 'Alle alvorlighetsgrader';

  @override
  String get adminActivityDateRange => 'Datoområde';

  @override
  String adminActivityLoadFailed(String error) {
    return 'Kunne ikke laste inn aktivitetsloggen: $error';
  }

  @override
  String get adminNoActivityEntries => 'Ingen aktivitetsoppføringer';

  @override
  String get adminEditDeviceName => 'Rediger enhetsnavn';

  @override
  String get adminCustomName => 'Egendefinert navn';

  @override
  String get adminDeviceNameUpdated => 'Enhetsnavnet er oppdatert';

  @override
  String adminDeviceUpdateFailed(String error) {
    return 'Kunne ikke oppdatere enheten: $error';
  }

  @override
  String get adminDeleteDevice => 'Slett enhet';

  @override
  String get adminDeviceDeleted => 'Enheten er slettet';

  @override
  String adminDeviceDeleteFailed(String error) {
    return 'Kunne ikke slette enheten: $error';
  }

  @override
  String adminRemoveDeviceConfirm(String name) {
    return 'Vil du fjerne enheten \"$name\"? Brukeren må logge på igjen på denne enheten.';
  }

  @override
  String get adminDeleteAllDevices => 'Slett alle enheter';

  @override
  String adminDeleteAllDevicesConfirm(int count) {
    return 'Vil du fjerne $count enheter? Berørte brukere må logge på igjen. Din nåværende enhet påvirkes ikke.';
  }

  @override
  String get adminDevicesDeletedAll => 'Enhetene er fjernet';

  @override
  String adminDevicesDeletedPartial(int count) {
    return 'Noen enheter ble fjernet, men $count kunne ikke fjernes.';
  }

  @override
  String get adminDevicesLoadFailed => 'Kunne ikke laste inn enheter';

  @override
  String get adminSearchDevices => 'Søk etter enheter';

  @override
  String get adminThisDevice => 'Denne enheten';

  @override
  String get adminEditName => 'Rediger navn';

  @override
  String get adminLibrariesLoadFailed => 'Kunne ikke laste inn bibliotekene';

  @override
  String get adminNoLibraries => 'Ingen biblioteker er konfigurert';

  @override
  String get adminScanAllLibraries => 'Skann alle biblioteker';

  @override
  String get adminAddLibrary => 'Legg til bibliotek';

  @override
  String adminScanFailed(String error) {
    return 'Kunne ikke starte skanningen: $error';
  }

  @override
  String get adminRenameLibrary => 'Gi nytt navn til biblioteket';

  @override
  String get adminNewName => 'Nytt navn';

  @override
  String adminLibraryRenamed(String name) {
    return 'Biblioteket er omdøpt til «$name»';
  }

  @override
  String adminRenameFailed(String error) {
    return 'Kunne ikke gi nytt navn: $error';
  }

  @override
  String get adminDeleteLibrary => 'Slett bibliotek';

  @override
  String adminLibraryDeleted(String name) {
    return 'Biblioteket «$name» er slettet';
  }

  @override
  String adminLibraryDeleteFailed(String error) {
    return 'Kunne ikke slette biblioteket: $error';
  }

  @override
  String adminAddPathFailed(String error) {
    return 'Kunne ikke legge til banen: $error';
  }

  @override
  String get adminRemovePath => 'Fjern bane';

  @override
  String adminRemovePathConfirm(String path) {
    return 'Vil du fjerne «$path» fra dette biblioteket?';
  }

  @override
  String adminRemovePathFailed(String error) {
    return 'Kunne ikke fjerne banen: $error';
  }

  @override
  String get adminLibraryLoadFailed => 'Kunne ikke laste inn biblioteket';

  @override
  String get adminNoMediaPaths => 'Ingen mediebaner er konfigurert';

  @override
  String get adminAddPath => 'Legg til bane';

  @override
  String get adminBrowseFilesystem => 'Bla gjennom serverfilsystemet:';

  @override
  String get adminPreferredMetadataLanguage => 'Foretrukket metadataspråk';

  @override
  String get adminMetadataLanguageHint => 'f.eks. no, de, fr';

  @override
  String get adminMetadataCountryCode => 'Metadata landskode';

  @override
  String get adminMetadataCountryHint => 'f.eks. USA, DE, FR';

  @override
  String get adminLibraryTabPaths => 'Baner';

  @override
  String get adminLibraryTabOptions => 'Alternativer';

  @override
  String get adminLibraryTabDownloaders => 'Nedlastere';

  @override
  String get adminLibMetadataSavers => 'Metadatalagrere';

  @override
  String get adminLibSubtitleDownloaders => 'Undertekstnedlastere';

  @override
  String get adminLibLyricDownloaders => 'Sangtekstnedlastere';

  @override
  String adminLibMetadataDownloadersFor(String type) {
    return 'Metadatanedlastere: $type';
  }

  @override
  String adminLibImageFetchersFor(String type) {
    return 'Bildehentere: $type';
  }

  @override
  String get adminLibNoDownloaders =>
      'Denne serveren tilbyr ingen nedlastere for denne bibliotektypen.';

  @override
  String get adminLibrarySectionGeneral => 'Generelt';

  @override
  String get adminLibrarySectionMetadata => 'Metadata';

  @override
  String get adminLibrarySectionEmbedded => 'Innebygd informasjon';

  @override
  String get adminLibrarySectionSubtitles => 'Undertekster';

  @override
  String get adminLibrarySectionImages => 'Bilder';

  @override
  String get adminLibrarySectionSeries => 'Serier';

  @override
  String get adminLibrarySectionMusic => 'Musikk';

  @override
  String get adminLibrarySectionMovies => 'Filmer';

  @override
  String get adminLibRealtimeMonitor => 'Aktiver sanntidsovervåking';

  @override
  String get adminLibRealtimeMonitorHint =>
      'Oppdag filendringer og behandle dem automatisk.';

  @override
  String get adminLibEnablePhotos => 'Vis bilder';

  @override
  String get adminLibSaveLocalMetadata => 'Lagre bildemateriell i mediemappene';

  @override
  String get adminLibRefreshInterval => 'Automatisk oppdatering av metadata';

  @override
  String get adminLibRefreshNever => 'Aldri';

  @override
  String get adminLibDefault => 'Standard';

  @override
  String get adminLibDisplayTitle => 'Visning';

  @override
  String get adminLibDisplaySection => 'Bibliotekvisning';

  @override
  String get adminLibFolderView =>
      'Vis en mappevisning for å vise vanlige mediemapper';

  @override
  String get adminLibSpecialsInSeasons =>
      'Vis spesialepisoder i sesongene de ble sendt i';

  @override
  String get adminLibGroupMovies => 'Grupper filmer i samlinger';

  @override
  String get adminLibGroupShows => 'Grupper serier i samlinger';

  @override
  String get adminLibExternalSuggestions => 'Vis eksternt innhold i forslag';

  @override
  String get adminLibDateAddedSection => 'Virkemåte for lagt til-dato';

  @override
  String get adminLibDateAddedLabel => 'Bruk lagt til-dato fra';

  @override
  String get adminLibDateAddedImport =>
      'Datoen filen ble skannet inn i biblioteket';

  @override
  String get adminLibDateAddedFile => 'Datoen filen ble opprettet';

  @override
  String get adminLibMetadataTitle => 'Metadata og bilder';

  @override
  String get adminLibMetadataLangSection => 'Foretrukket metadataspråk';

  @override
  String get adminLibChaptersSection => 'Kapitler';

  @override
  String get adminLibDummyChapterDuration =>
      'Varighet for genererte kapitler (sekunder)';

  @override
  String get adminLibDummyChapterDurationHint =>
      'Lengden på kapitler som genereres for medier uten kapitler. Sett til 0 for å deaktivere.';

  @override
  String get adminLibChapterImageResolution => 'Oppløsning for kapittelbilder';

  @override
  String get adminLibNfoTitle => 'NFO-innstillinger';

  @override
  String get adminLibNfoHelp =>
      'NFO-metadata er kompatible med Kodi og lignende klienter. Innstillingene gjelder alle biblioteker som lagrer NFO-metadata.';

  @override
  String get adminLibKodiUser =>
      'Bruker det skal lagres visningsdata for i NFO-filer';

  @override
  String get adminLibSaveImagePaths => 'Lagre bildebaner i NFO-filer';

  @override
  String get adminLibPathSubstitution =>
      'Aktiver baneerstatning for NFO-bildebaner';

  @override
  String get adminLibExtraThumbs =>
      'Kopier extrafanart-bilder til en extrathumbs-mappe';

  @override
  String get adminLibNone => 'Ingen';

  @override
  String adminLibRefreshDays(int days) {
    return '$days dager';
  }

  @override
  String get adminLibEmbeddedTitles => 'Bruk innebygde titler';

  @override
  String get adminLibEmbeddedExtrasTitles =>
      'Bruk innebygde titler for ekstramateriale';

  @override
  String get adminLibEmbeddedEpisodeInfos => 'Bruk innebygd episodeinformasjon';

  @override
  String get adminLibAllowEmbeddedSubtitles => 'Tillat innebygde undertekster';

  @override
  String get adminLibEmbeddedAllowAll => 'Tillat alle';

  @override
  String get adminLibEmbeddedAllowText => 'Kun tekst';

  @override
  String get adminLibEmbeddedAllowImage => 'Kun bilde';

  @override
  String get adminLibEmbeddedAllowNone => 'Ingen';

  @override
  String get adminLibSkipIfEmbeddedSubs =>
      'Hopp over nedlasting hvis innebygde undertekster finnes';

  @override
  String get adminLibSkipIfAudioMatches =>
      'Hopp over nedlasting hvis lydsporet samsvarer med nedlastingsspråket';

  @override
  String get adminLibRequirePerfectMatch => 'Krev perfekt undertekstsamsvar';

  @override
  String get adminLibSaveSubtitlesWithMedia =>
      'Lagre undertekster i mediemappene';

  @override
  String get adminLibChapterImageExtraction => 'Trekk ut kapittelbilder';

  @override
  String get adminLibChapterImagesDuringScan =>
      'Trekk ut kapittelbilder under bibliotekskanningen';

  @override
  String get adminLibTrickplayExtraction =>
      'Aktiver uttrekking av trickplay-bilder';

  @override
  String get adminLibTrickplayDuringScan =>
      'Trekk ut trickplay-bilder under bibliotekskanningen';

  @override
  String get adminLibSaveTrickplayWithMedia =>
      'Lagre trickplay-bilder i mediemappene';

  @override
  String get adminLibAutomaticSeriesGrouping =>
      'Slå automatisk sammen serier som er spredt over flere mapper';

  @override
  String get adminLibSeasonZeroName => 'Visningsnavn for sesong null';

  @override
  String get adminLibLufsScan => 'Aktiver LUFS-skanning for lydnormalisering';

  @override
  String get adminLibPreferNonstandardArtist =>
      'Foretrekk ikke-standard artisttagg';

  @override
  String get adminLibAutoAddToCollection =>
      'Legg filmer automatisk til i samlinger';

  @override
  String get adminLibraryNameRequired => 'Biblioteknavn er obligatorisk';

  @override
  String adminLibraryCreateFailed(String error) {
    return 'Kunne ikke opprette biblioteket: $error';
  }

  @override
  String get adminLibraryName => 'Bibliotekets navn';

  @override
  String get adminSelectedPaths => 'Valgte stier:';

  @override
  String get adminCreateLibrary => 'Opprett bibliotek';

  @override
  String get paths => 'Baner:';

  @override
  String get adminDisableUser => 'Deaktiver bruker';

  @override
  String get adminEnableUser => 'Aktiver bruker';

  @override
  String adminDisableUserConfirm(String name) {
    return 'Vil du deaktivere $name? Brukeren vil ikke kunne logge på.';
  }

  @override
  String adminEnableUserConfirm(String name) {
    return 'Vil du aktivere $name? Brukeren vil kunne logge på igjen.';
  }

  @override
  String adminUserDisabled(String name) {
    return 'Brukeren «$name» er deaktivert';
  }

  @override
  String adminUserEnabled(String name) {
    return 'Brukeren «$name» er aktivert';
  }

  @override
  String adminUserPolicyUpdateFailed(String error) {
    return 'Kunne ikke oppdatere brukerpolicyen: $error';
  }

  @override
  String get adminUsersLoadFailed => 'Kunne ikke laste inn brukere';

  @override
  String get adminSearchUsers => 'Søk etter brukere';

  @override
  String get adminEditUser => 'Rediger bruker';

  @override
  String get adminAddUser => 'Legg til bruker';

  @override
  String adminUserCreateFailed(String error) {
    return 'Kunne ikke opprette brukeren: $error';
  }

  @override
  String get adminCreateUser => 'Opprett bruker';

  @override
  String get adminPasswordOptional => 'Passord (valgfritt)';

  @override
  String get adminUsernameRequired => 'Brukernavnet kan ikke være tomt';

  @override
  String adminSaveFailed(String error) {
    return 'Kunne ikke lagre: $error';
  }

  @override
  String get adminPasswordsMismatch => 'Passord stemmer ikke';

  @override
  String adminFailed(String error) {
    return 'Mislyktes: $error';
  }

  @override
  String get adminUserLoadFailed => 'Kunne ikke laste brukeren';

  @override
  String get adminDeleteUser => 'Slett bruker';

  @override
  String get admin => 'Admin';

  @override
  String get adminFullAccessWarning =>
      'Administratorer har full tilgang til serveren. Gi med forsiktighet.';

  @override
  String get administrator => 'Administrator';

  @override
  String get adminHiddenUser => 'Skjult bruker';

  @override
  String get adminAllowMediaPlayback => 'Tillat medieavspilling';

  @override
  String get adminAllowAudioTranscoding => 'Tillat lydomkoding';

  @override
  String get adminAllowVideoTranscoding => 'Tillat videoomkoding';

  @override
  String get adminAllowRemuxing => 'Tillat remiksing';

  @override
  String get adminForceRemoteTranscoding => 'Tving omkoding av ekstern kilde';

  @override
  String get adminAllowContentDownloading => 'Tillat nedlasting av innhold';

  @override
  String get adminAllowPublicSharing => 'Tillat offentlig deling';

  @override
  String get adminAllowRemoteControl => 'Tillat fjernkontroll av andre brukere';

  @override
  String get adminAllowSharedDeviceControl => 'Tillat delt enhetskontroll';

  @override
  String get adminAllowRemoteAccess => 'Tillat ekstern tilgang';

  @override
  String get adminLeaveEmptyNoLimit => 'La stå tomt uten grense';

  @override
  String get adminMaxActiveSessions => 'Maks aktive økter';

  @override
  String get adminAllowLiveTvAccess => 'Tillat direkte TV-tilgang';

  @override
  String get adminAllowLiveTvManagement => 'Tillat direkte-TV-administrasjon';

  @override
  String get adminAllowCollectionManagement => 'Tillat samlingshåndtering';

  @override
  String get adminAllowSubtitleManagement => 'Tillat undertekstbehandling';

  @override
  String get adminAllowLyricManagement => 'Tillat tekstbehandling';

  @override
  String get adminEnableAllLibraryAccess =>
      'Aktiver tilgang til alle biblioteker';

  @override
  String get adminChangePassword => 'Endre passord';

  @override
  String get adminNewPassword => 'Nytt passord';

  @override
  String get adminConfirmPassword => 'Bekreft passord';

  @override
  String get adminSetPassword => 'Angi passord';

  @override
  String get adminResetPassword => 'Tilbakestill passord';

  @override
  String get adminPasswordReset => 'Tilbakestill passord';

  @override
  String get adminPasswordUpdated => 'Passord oppdatert';

  @override
  String get adminUserSettings => 'Brukerinnstillinger';

  @override
  String get adminLibraryAccess => 'Bibliotektilgang';

  @override
  String get adminEnableAllDevices => 'Aktiver tilgang til alle enheter';

  @override
  String get adminEnableAllChannels => 'Aktiver tilgang til alle kanaler';

  @override
  String get adminParentalControl => 'Foreldrekontroll';

  @override
  String get adminMaxParentalRating => 'Maksimal tillatt aldersgrense';

  @override
  String get adminMaxParentalRatingHint =>
      'Innhold med høyere aldersgrense skjules for denne brukeren.';

  @override
  String get adminParentalRatingNone => 'Ingen';

  @override
  String get adminBlockUnratedItems =>
      'Blokker elementer uten eller med ukjent aldersgrense';

  @override
  String get adminUnratedBook => 'Bøker';

  @override
  String get adminUnratedChannelContent => 'Kanaler';

  @override
  String get adminUnratedLiveTvChannel => 'Direktesendt TV';

  @override
  String get adminUnratedMovie => 'Filmer';

  @override
  String get adminUnratedMusic => 'Musikk';

  @override
  String get adminUnratedTrailer => 'Trailere';

  @override
  String get adminUnratedSeries => 'Serier';

  @override
  String get adminAccessSchedules => 'Tilgangstidsplaner';

  @override
  String get adminAccessSchedulesHint =>
      'Tillat tilgang bare i tidsrommene nedenfor. Tilgang er tillatt hele døgnet når ingen tidsplan er angitt.';

  @override
  String get adminAddSchedule => 'Legg til tidsplan';

  @override
  String get adminScheduleDay => 'Dag';

  @override
  String get adminScheduleStart => 'Start';

  @override
  String get adminScheduleEnd => 'Slutt';

  @override
  String get adminDayEveryday => 'Hver dag';

  @override
  String get adminDayWeekday => 'Ukedag';

  @override
  String get adminDayWeekend => 'Helg';

  @override
  String get adminDaySunday => 'Søndag';

  @override
  String get adminDayMonday => 'Mandag';

  @override
  String get adminDayTuesday => 'Tirsdag';

  @override
  String get adminDayWednesday => 'Onsdag';

  @override
  String get adminDayThursday => 'Torsdag';

  @override
  String get adminDayFriday => 'Fredag';

  @override
  String get adminDaySaturday => 'Lørdag';

  @override
  String get adminAllowedTags => 'Tillatte tagger';

  @override
  String get adminAllowedTagsHint =>
      'Bare innhold med disse taggene vises. La stå tomt for å tillate alt.';

  @override
  String get adminBlockedTags => 'Blokkerte tagger';

  @override
  String get adminBlockedTagsHint =>
      'Innhold med disse taggene skjules for denne brukeren.';

  @override
  String get adminAddTag => 'Legg til tagg';

  @override
  String get adminAuthProvider => 'Autentiseringsleverandør';

  @override
  String get adminPasswordResetProvider =>
      'Leverandør for tilbakestilling av passord';

  @override
  String get adminLoginAttemptsBeforeLockout =>
      'Maksimalt antall mislykkede påloggingsforsøk før utestenging';

  @override
  String get adminLoginAttemptsHint =>
      'Sett til 0 for standardverdien, eller -1 for å deaktivere utestenging.';

  @override
  String get adminSyncPlayAccess => 'SyncPlay-tilgang';

  @override
  String get adminSyncPlayCreateAndJoin =>
      'Tillat å opprette og bli med i grupper';

  @override
  String get adminSyncPlayJoin => 'Tillat å bli med i grupper';

  @override
  String get adminSyncPlayNone => 'Ingen tilgang';

  @override
  String get adminContentDeletionFolders => 'Tillat sletting av innhold fra';

  @override
  String get adminResetPasswordWarning =>
      'Dette vil fjerne passordet. Brukeren vil kunne logge inn uten passord.';

  @override
  String adminServerReturnedHttp(int status) {
    return 'Serveren returnerte HTTP $status';
  }

  @override
  String adminDeleteUserConfirm(String name) {
    return 'Er du sikker på at du vil slette $name?';
  }

  @override
  String adminUserDeleted(String name) {
    return 'Brukeren «$name» er slettet';
  }

  @override
  String adminUserDeleteFailed(String error) {
    return 'Kunne ikke slette brukeren: $error';
  }

  @override
  String get adminCreateApiKey => 'Opprett API-nøkkel';

  @override
  String get adminAppName => 'Appnavn';

  @override
  String get adminApiKeyCreated => 'API-nøkkel opprettet';

  @override
  String get adminApiKeyCreatedNoToken =>
      'Nøkkelen ble opprettet. Serveren returnerte ikke tokenet. Sjekk server API-nøkler.';

  @override
  String get adminKeyCopied => 'Nøkkel kopiert til utklippstavlen';

  @override
  String adminApiKeyCreateFailed(String error) {
    return 'Kunne ikke opprette nøkkelen: $error';
  }

  @override
  String get adminKeyTokenMissing => 'Nøkkeltoken mangler fra serversvar';

  @override
  String get adminRevokeApiKey => 'Tilbakekall API-nøkkel';

  @override
  String adminRevokeKeyConfirm(String name) {
    return 'Vil du oppheve nøkkelen for $name?';
  }

  @override
  String get adminApiKeyRevoked => 'API-nøkkel er opphevet';

  @override
  String adminApiKeyRevokeFailed(String error) {
    return 'Kunne ikke oppheve nøkkelen: $error';
  }

  @override
  String get adminApiKeysLoadFailed => 'Kunne ikke laste inn API-nøkler';

  @override
  String get adminApiKeysTitle => 'API-nøkler';

  @override
  String get adminCreateKey => 'Opprett nøkkel';

  @override
  String get adminNoApiKeys => 'Ingen API-nøkler funnet';

  @override
  String get adminUnknownApp => 'Ukjent app';

  @override
  String adminApiKeyTokenCreated(String token, String created) {
    return 'Token: $token\\nOpprettet: $created';
  }

  @override
  String get adminBackupOptionsTitle => 'Opprett sikkerhetskopi';

  @override
  String get adminBackupDatabase => 'Database';

  @override
  String get adminBackupDatabaseAlways => 'Alltid inkludert';

  @override
  String get adminBackupMetadata => 'Metadata';

  @override
  String get adminBackupSubtitles => 'Undertekster';

  @override
  String get adminBackupTrickplay => 'Trickplay-bilder';

  @override
  String get adminCreatingBackup => 'Oppretter sikkerhetskopi...';

  @override
  String get adminBackupCreated => 'Sikkerhetskopien ble opprettet';

  @override
  String adminBackupCreateFailed(String error) {
    return 'Kunne ikke opprette sikkerhetskopien: $error';
  }

  @override
  String get adminBackupPathMissing => 'Backup-bane mangler i serversvar';

  @override
  String adminBackupManifest(String name) {
    return 'Manifest: $name';
  }

  @override
  String adminManifestLoadFailed(String error) {
    return 'Kunne ikke laste inn manifestet: $error';
  }

  @override
  String get adminConfirmRestore => 'Bekreft gjenoppretting';

  @override
  String get adminRestoringBackup => 'Gjenoppretter sikkerhetskopien ...';

  @override
  String adminRestoreFailed(String error) {
    return 'Kunne ikke gjenopprette sikkerhetskopien: $error';
  }

  @override
  String get adminBackupsLoadFailed => 'Kunne ikke laste inn sikkerhetskopier';

  @override
  String get adminCreateBackup => 'Lag sikkerhetskopi';

  @override
  String get adminNoBackups => 'Ingen sikkerhetskopier funnet';

  @override
  String get adminViewDetails => 'Se detaljer';

  @override
  String get restore => 'Restaurere';

  @override
  String get adminLogsLoadFailed => 'Kunne ikke laste inn serverlogger';

  @override
  String get adminNoLogFiles => 'Ingen loggfiler funnet';

  @override
  String get adminLogCopied => 'Logg kopiert til utklippstavlen';

  @override
  String get adminSaveLogFile => 'Lagre loggfil';

  @override
  String adminSavedTo(String path) {
    return 'Lagret til $path';
  }

  @override
  String adminFileSaveFailed(String error) {
    return 'Kunne ikke lagre filen: $error';
  }

  @override
  String adminLogFileLoadFailed(String fileName) {
    return 'Kunne ikke laste inn $fileName';
  }

  @override
  String get adminSearchInLog => 'Søk i logg';

  @override
  String get adminNoMatchingLines => 'Ingen samsvarende linjer';

  @override
  String adminTasksLoadFailed(String error) {
    return 'Kunne ikke laste inn oppgavene: $error';
  }

  @override
  String get adminNoScheduledTasks => 'Fant ingen planlagte oppgaver';

  @override
  String get adminNoTasksMatchFilter =>
      'Ingen oppgaver samsvarer med gjeldende filter';

  @override
  String adminTaskStartFailed(String error) {
    return 'Kunne ikke starte oppgaven: $error';
  }

  @override
  String adminTaskStopFailed(String error) {
    return 'Kunne ikke stoppe oppgaven: $error';
  }

  @override
  String adminTaskLoadFailed(String error) {
    return 'Kunne ikke laste inn oppgaven: $error';
  }

  @override
  String get adminRunNow => 'Kjør nå';

  @override
  String adminTriggerRemoveFailed(String error) {
    return 'Kunne ikke fjerne utløseren: $error';
  }

  @override
  String adminTriggerAddFailed(String error) {
    return 'Kunne ikke legge til utløseren: $error';
  }

  @override
  String get adminLastExecution => 'Siste utførelse';

  @override
  String get adminTriggers => 'Utløsere';

  @override
  String get adminAddTrigger => 'Legg til trigger';

  @override
  String get adminNoTriggers => 'Ingen utløsere er konfigurert';

  @override
  String get adminTriggerType => 'Utløsertype';

  @override
  String get adminNoLimit => 'Ingen grense';

  @override
  String adminHours(String hours) {
    return '$hours time(r)';
  }

  @override
  String get adminDayOfWeek => 'ukedag';

  @override
  String get adminSearchPlugins => 'Søk i plugins...';

  @override
  String adminPluginToggleFailed(String error) {
    return 'Kunne ikke slå tillegget av/på: $error';
  }

  @override
  String get adminUninstallPlugin => 'Avinstaller plugin';

  @override
  String adminUninstallPluginConfirm(String name) {
    return 'Er du sikker på at du vil avinstallere «$name»?';
  }

  @override
  String adminPluginUninstallFailed(String error) {
    return 'Kunne ikke avinstallere tillegget: $error';
  }

  @override
  String adminPackageInstallFailed(String error) {
    return 'Kunne ikke installere pakken: $error';
  }

  @override
  String adminPluginUpdateFailed(String error) {
    return 'Kunne ikke installere oppdateringen: $error';
  }

  @override
  String adminPluginsLoadFailed(String error) {
    return 'Kunne ikke laste inn tilleggene: $error';
  }

  @override
  String get adminNoPluginsMatchSearch =>
      'Ingen plugins samsvarer med søket ditt';

  @override
  String get adminNoPluginsInstalled => 'Ingen plugins installert';

  @override
  String adminInstallUpdate(String version) {
    return 'Installer oppdatering (v$version)';
  }

  @override
  String adminCatalogLoadFailed(String error) {
    return 'Kunne ikke laste inn katalogen: $error';
  }

  @override
  String get adminNoPackagesMatchSearch =>
      'Ingen pakker samsvarer med søket ditt';

  @override
  String get adminNoPackagesAvailable => 'Ingen tilgjengelige pakker';

  @override
  String get adminExperimentalIntegration => 'Eksperimentell integrasjon';

  @override
  String get adminExperimentalWarning =>
      'Integrasjon av plugin-innstillinger er fortsatt eksperimentell. Det kan hende at enkelte innstillingssider ikke blir riktig gjengitt.';

  @override
  String get continueAction => 'Fortsette';

  @override
  String adminPluginRemoveAfterRestart(String name) {
    return '«$name» fjernes etter at serveren startes på nytt';
  }

  @override
  String adminUninstallFailed(String error) {
    return 'Kunne ikke avinstallere: $error';
  }

  @override
  String adminPluginUpdating(String name, String version) {
    return 'Oppdaterer «$name» til v$version...';
  }

  @override
  String adminPluginLoadFailed(String error) {
    return 'Kunne ikke laste inn tillegget: $error';
  }

  @override
  String get adminPluginNotFound => 'Finner ikke plugin';

  @override
  String adminPluginVersion(String version) {
    return 'Versjon $version';
  }

  @override
  String get adminEnablePlugin => 'Aktiver plugin';

  @override
  String get adminPluginSettingsPage => 'Innstillingssiden for plugin';

  @override
  String get adminRevisionHistory => 'Revisjonshistorie';

  @override
  String get adminNoChangelog => 'Ingen endringslogg tilgjengelig.';

  @override
  String get adminRemoveRepository => 'Fjern repository';

  @override
  String adminRemoveRepositoryConfirm(String name) {
    return 'Er du sikker på at du vil fjerne «$name»?';
  }

  @override
  String adminRepositoriesSaveFailed(String error) {
    return 'Kunne ikke lagre repositoriene: $error';
  }

  @override
  String adminRepositoriesLoadFailed(String error) {
    return 'Kunne ikke laste inn repositoriene: $error';
  }

  @override
  String get adminRepositoryNameHint => 'f.eks. Jellyfin Stall';

  @override
  String get adminRepositoryUrl => 'Repositorie-URL';

  @override
  String get adminAddEntry => 'Legg til oppføring';

  @override
  String get adminInvalidUrl => 'Ugyldig URL';

  @override
  String adminPluginSettingsLoadFailed(String error) {
    return 'Kan ikke laste inn tilleggsinnstillingene: $error';
  }

  @override
  String adminCouldNotOpenUrl(String uri) {
    return 'Kunne ikke åpne $uri';
  }

  @override
  String get adminOpenInBrowser => 'Åpne i nettleseren';

  @override
  String get adminOpenExternally => 'Åpne eksternt';

  @override
  String get adminGeneralSettings => 'Generelle innstillinger';

  @override
  String get adminServerName => 'Servernavn';

  @override
  String get adminPreferredMetadataCountry => 'Foretrukket metadataland';

  @override
  String get adminCachePath => 'Bufferbane';

  @override
  String get adminMetadataPath => 'Metadatabane';

  @override
  String get adminLibraryScanConcurrency => 'Bibliotekskanning samtidig';

  @override
  String get adminParallelImageEncodingLimit =>
      'Grensen for koding av parallelle bilder';

  @override
  String get adminSlowResponseThreshold => 'Langsom responsterskel (ms)';

  @override
  String get adminBrandingLoadFailed =>
      'Kunne ikke laste inn merkevareinnstillinger';

  @override
  String get adminLoginDisclaimer => 'Ansvarsfraskrivelse for pålogging';

  @override
  String get adminLoginDisclaimerHint => 'HTML vist under påloggingsskjemaet';

  @override
  String get adminCustomCss => 'Egendefinert CSS';

  @override
  String get adminCustomCssHint =>
      'Egendefinert CSS brukt på nettgrensesnittet';

  @override
  String get adminEnableSplashScreen => 'Aktiver velkomstskjerm';

  @override
  String get adminStreamingLoadFailed =>
      'Kunne ikke laste inn strømmeinnstillinger';

  @override
  String get adminStreamingDescription =>
      'Angi globale bithastighetsgrenser for strømming for eksterne tilkoblinger.';

  @override
  String get adminRemoteBitrateLimitMbps =>
      'Ekstern klientbithastighetsgrense (Mbps)';

  @override
  String get adminLeaveEmptyForUnlimited =>
      'La stå tomt eller 0 for ubegrenset';

  @override
  String get adminPlaybackLoadFailed =>
      'Kunne ikke laste inn avspillingsinnstillinger';

  @override
  String get adminHardwareAcceleration => 'Maskinvareakselerasjon';

  @override
  String get adminVaapiDevice => 'VA-API-enhet';

  @override
  String get adminEnableHardwareEncoding => 'Aktiver maskinvarekoding';

  @override
  String get adminEnableHardwareDecoding => 'Aktiver maskinvaredekoding for:';

  @override
  String get adminEncodingThreads => 'Koding av tråder';

  @override
  String get adminAutomatic => '0 = automatisk';

  @override
  String get adminTranscodingTempPath => 'Transkoding temp bane';

  @override
  String get adminEnableFallbackFont => 'Aktiver reservefont';

  @override
  String get adminFallbackFontPath => 'Reserve skriftbane';

  @override
  String get adminAllowSegmentDeletion => 'Tillat sletting av segmenter';

  @override
  String get adminSegmentKeepSeconds => 'Segmenthold (sekunder)';

  @override
  String get adminThrottleBuffering => 'Gassbuffring';

  @override
  String get adminTrickplayLoadFailed =>
      'Kunne ikke laste inn trickplay-innstillinger';

  @override
  String get adminEnableHardwareAcceleration =>
      'Aktiver maskinvareakselerasjon';

  @override
  String get adminEnableKeyFrameExtraction =>
      'Aktiver uttrekking av kun nøkkelramme';

  @override
  String get adminKeyFrameSubtitle => 'Raskere, men lavere nøyaktighet';

  @override
  String get adminScanBehavior => 'Skanneadferd';

  @override
  String get adminProcessPriority => 'Prosessprioritet';

  @override
  String get adminImageSettings => 'Bildeinnstillinger';

  @override
  String get adminIntervalMs => 'Intervall (ms)';

  @override
  String get adminCaptureFrameSubtitle => 'Hvor ofte du skal ta bilder';

  @override
  String get adminWidthResolutions => 'Breddeoppløsninger';

  @override
  String get adminTileWidth => 'Flisbredde';

  @override
  String get adminTileHeight => 'Flishøyde';

  @override
  String get adminQualitySubtitle =>
      'Lavere verdier = bedre kvalitet, større filer';

  @override
  String get adminProcessThreads => 'Behandle tråder';

  @override
  String get adminResumeLoadFailed => 'Kunne ikke laste inn CV-innstillingene';

  @override
  String get adminResumeDescription =>
      'Konfigurer når innhold skal merkes som delvis avspilt eller fullstendig avspilt.';

  @override
  String get adminMinResumePercentage => 'Minste CV-prosent';

  @override
  String get adminMinResumeSubtitle =>
      'Innhold må spilles over denne prosentandelen for å lagre fremdrift';

  @override
  String get adminMaxResumePercentage => 'Maksimal gjenoppta prosentandel';

  @override
  String get adminMaxResumeSubtitle =>
      'Innhold anses som fullt spilt etter denne prosentandelen';

  @override
  String get adminMinResumeDuration => 'Minimum gjenoppta varighet (sekunder)';

  @override
  String get adminMinResumeDurationSubtitle =>
      'Elementer som er kortere enn dette kan ikke gjenopptas';

  @override
  String get adminMinAudiobookResume =>
      'Minimumsprosent for gjenopptakelse av lydbok';

  @override
  String get adminMaxAudiobookResume =>
      'Maksimal gjenopptakelsesprosent for lydbok';

  @override
  String get adminNetworkingLoadFailed =>
      'Kunne ikke laste inn nettverksinnstillinger';

  @override
  String get adminNetworkingWarning =>
      'Endringer i nettverksinnstillinger kan kreve omstart av serveren.';

  @override
  String get adminEnableRemoteAccess => 'Aktiver ekstern tilgang';

  @override
  String get ports => 'Havner';

  @override
  String get adminHttpPort => 'HTTP-port';

  @override
  String get adminHttpsPort => 'HTTPS-port';

  @override
  String get adminPublicHttpsPort => 'Offentlig HTTPS-port';

  @override
  String get adminBaseUrl => 'Base-URL';

  @override
  String get adminBaseUrlHint => 'f.eks. /jellyfin';

  @override
  String get https => 'HTTPS';

  @override
  String get adminEnableHttps => 'Aktiver HTTPS';

  @override
  String get adminLocalNetwork => 'Lokalt nettverk';

  @override
  String get adminLocalNetworkAddresses => 'Lokale nettverksadresser';

  @override
  String get adminKnownProxies => 'Kjente fullmektiger';

  @override
  String get adminRemoteIpFilter => 'Eksternt IP-filter';

  @override
  String get adminRemoteIpFilterEntries => 'Eksternt IP-filter';

  @override
  String get adminCertificatePath => 'Sertifikatbane';

  @override
  String get whitelist => 'Hviteliste';

  @override
  String get blacklist => 'Svarteliste';

  @override
  String get notSet => 'Ikke satt';

  @override
  String adminMetadataLoadFailed(String error) {
    return 'Kunne ikke laste inn metadata: $error';
  }

  @override
  String get adminRefreshMetadata => 'Oppdater metadata';

  @override
  String get recursive => 'Rekursivt';

  @override
  String get adminReplaceAllMetadata => 'Erstatt alle metadata';

  @override
  String get adminMetadataRefreshRequested =>
      'Forespørsel om oppdatering av metadata';

  @override
  String adminMetadataRefreshFailed(String error) {
    return 'Kunne ikke oppdatere metadata: $error';
  }

  @override
  String get adminNoRemoteMatches => 'Ingen eksterne treff funnet';

  @override
  String get adminRemoteResults => 'Eksterne resultater';

  @override
  String get adminRemoteMetadataApplied => 'Eksterne metadata er brukt';

  @override
  String adminRemoteSearchFailed(String error) {
    return 'Eksternt søk mislyktes: $error';
  }

  @override
  String get adminUpdateContentType => 'Oppdater innholdstype';

  @override
  String get adminContentType => 'Innholdstype';

  @override
  String get adminContentTypeUpdated => 'Innholdstype oppdatert';

  @override
  String adminContentTypeUpdateFailed(String error) {
    return 'Kunne ikke oppdatere innholdstypen: $error';
  }

  @override
  String get adminMetadataEditorLoadFailed =>
      'Kunne ikke laste inn metadataredigering';

  @override
  String get adminNoPeopleEntries => 'Ingen personer oppføringer';

  @override
  String get adminNoExternalIds => 'Ingen eksterne ID-er tilgjengelig';

  @override
  String adminImageUpdated(String imageType) {
    return '$imageType-bildet er oppdatert';
  }

  @override
  String adminImageDownloadFailed(String error) {
    return 'Kunne ikke laste ned bildet: $error';
  }

  @override
  String get adminUnsupportedImageFormat => 'Bildeformat som ikke støttes';

  @override
  String get adminImageReadFailed => 'Kunne ikke lese det valgte bildet';

  @override
  String adminImageUploaded(String imageType) {
    return '$imageType-bildet er lastet opp';
  }

  @override
  String adminImageUploadFailed(String error) {
    return 'Kunne ikke laste opp bildet: $error';
  }

  @override
  String adminDeleteImage(String imageType) {
    return 'Slett $imageType-bildet';
  }

  @override
  String adminImageDeleted(String imageType) {
    return '$imageType-bildet er slettet';
  }

  @override
  String adminImageDeleteFailed(String error) {
    return 'Kunne ikke slette bildet: $error';
  }

  @override
  String get adminAllProviders => 'Alle tilbydere';

  @override
  String get adminNoRemoteImages => 'Ingen eksterne bilder funnet';

  @override
  String adminTunerDiscoveryFailed(String error) {
    return 'Søk etter tunere mislyktes: $error';
  }

  @override
  String get adminTunerTypeM3u => 'M3U-tuner';

  @override
  String get adminTunerTypeHdHomerun => 'HDHomeRun';

  @override
  String get adminTunerFileOrUrl => 'Fil eller URL';

  @override
  String get adminTunerIpAddress => 'Tunerens IP-adresse';

  @override
  String get adminTunerFriendlyName => 'Visningsnavn';

  @override
  String get adminTunerUserAgent => 'Brukeragent';

  @override
  String get adminTunerCount => 'Grense for samtidige tilkoblinger';

  @override
  String get adminTunerCountHelp =>
      'Maksimalt antall strømmer tuneren tillater samtidig. Sett til 0 for ubegrenset.';

  @override
  String get adminTunerFallbackBitrate => 'Reserve for maks strømmebitrate';

  @override
  String get adminTunerImportFavoritesOnly => 'Importer bare favorittkanaler';

  @override
  String get adminTunerAllowHwTranscoding => 'Tillat maskinvareomkoding';

  @override
  String get adminTunerAllowFmp4 => 'Tillat fMP4-omkodingscontainer';

  @override
  String get adminTunerAllowStreamSharing => 'Tillat strømdeling';

  @override
  String get adminTunerEnableStreamLooping => 'Aktiver strømsløyfe';

  @override
  String get adminTunerIgnoreDts => 'Ignorer DTS';

  @override
  String get adminTunerReadAtNativeFramerate =>
      'Les inndata med opprinnelig bildefrekvens';

  @override
  String get adminProviderXmltv => 'XMLTV';

  @override
  String get adminProviderSchedulesDirect => 'Schedules Direct';

  @override
  String get adminXmltvPath => 'Fil eller URL';

  @override
  String get adminXmltvMoviePrefix => 'Filmprefiks';

  @override
  String get adminXmltvMovieCategories => 'Filmkategorier';

  @override
  String get adminXmltvCategoriesHelp =>
      'Skill flere kategorier med en loddrett strek.';

  @override
  String get adminXmltvKidsCategories => 'Barnekategorier';

  @override
  String get adminXmltvNewsCategories => 'Nyhetskategorier';

  @override
  String get adminXmltvSportsCategories => 'Sportskategorier';

  @override
  String get adminSdUsername => 'Brukernavn';

  @override
  String get adminSdPassword => 'Passord';

  @override
  String get adminSdCountry => 'Land';

  @override
  String get adminSdCountrySelect => 'Velg et land';

  @override
  String get adminSdPostalCode => 'Postnummer';

  @override
  String get adminEnableAllTuners => 'Aktiver alle tunere';

  @override
  String adminTunerRemoveFailed(String error) {
    return 'Kunne ikke fjerne tuneren: $error';
  }

  @override
  String adminProviderRemoveFailed(String error) {
    return 'Kunne ikke fjerne leverandøren: $error';
  }

  @override
  String get adminSeriesRecordingPath => 'Serieopptaksbane';

  @override
  String get adminMovieRecordingPath => 'Bane for filmopptak';

  @override
  String get adminGuideDaysAuto => 'Automatisk';

  @override
  String get adminRecordingPostProcessor => 'Bane til etterbehandlingsprogram';

  @override
  String get adminRecordingPostProcessorArgs => 'Argumenter for etterbehandler';

  @override
  String get adminSaveRecordingNfo => 'Lagre NFO-metadata for opptak';

  @override
  String get adminSaveRecordingImages => 'Lagre bilder for opptak';

  @override
  String get adminLiveTvSectionPaths => 'Opptaksbaner';

  @override
  String get adminLiveTvSectionPostProcessing => 'Etterbehandling';

  @override
  String adminSettingsSaveFailed(String error) {
    return 'Kunne ikke lagre innstillingene: $error';
  }

  @override
  String get adminLiveTvLoadFailed =>
      'Kunne ikke laste direkte TV-administrasjon';

  @override
  String get adminTunerDevices => 'Tuner-enheter';

  @override
  String get adminNoTunerHosts => 'Ingen tuner-verter konfigurert';

  @override
  String get adminGuideProviders => 'Veiledningsleverandører';

  @override
  String get adminGuideRefreshStarted => 'Oppdatering av guidedata er startet';

  @override
  String get adminGuideRefreshUnavailable =>
      'Oppgaven for oppdatering av guiden er ikke tilgjengelig på denne serveren.';

  @override
  String get adminNoListingProviders =>
      'Ingen oppføringsleverandører er konfigurert';

  @override
  String get adminSettingsSaved => 'Innstillinger lagret';

  @override
  String get adminBackupsNotAvailable =>
      'Sikkerhetskopier er ikke tilgjengelig på denne serverbyggingen.';

  @override
  String get adminRestoreWarning1 =>
      'Gjenoppretting vil erstatte ALLE gjeldende serverdata med sikkerhetskopidataene.';

  @override
  String get adminRestoreWarning2 =>
      'Gjeldende serverinnstillinger, brukere og bibliotekdata vil bli overskrevet.';

  @override
  String get adminRestoreWarning3 =>
      'Serveren vil starte på nytt etter gjenoppretting.';

  @override
  String adminRestoreConfirmMessage(String name) {
    return 'Vil du gjenopprette sikkerhetskopien $name nå?';
  }

  @override
  String get adminBackupsTitle => 'Sikkerhetskopier';

  @override
  String get adminUnknownDate => 'Ukjent dato';

  @override
  String get adminUnnamedBackup => 'Sikkerhetskopiering uten navn';

  @override
  String get adminApply => 'Bruk';

  @override
  String get adminLogsTitle => 'Serverlogger';

  @override
  String get adminLogsNewestFirst => 'Nyeste først';

  @override
  String get adminLogsOldestFirst => 'Eldste først';

  @override
  String get adminLogsJustNow => 'Akkurat nå';

  @override
  String adminLogsMinutesAgo(int minutes) {
    return '$minutes min siden';
  }

  @override
  String adminLogsHoursAgo(int hours) {
    return '$hours t siden';
  }

  @override
  String adminLogsDaysAgo(int days) {
    return '$days d siden';
  }

  @override
  String adminLogViewerLoadFailed(String fileName) {
    return 'Kunne ikke laste inn $fileName';
  }

  @override
  String adminLogViewerMatches(int count) {
    return '$count treff';
  }

  @override
  String get adminLogViewerNoMatches => 'Ingen samsvarende linjer';

  @override
  String get adminMetadataEditorTitle => 'Metadataredigerer';

  @override
  String get adminMetadataIdentify => 'Identifiser';

  @override
  String get adminMetadataType => 'Type';

  @override
  String get adminMetadataDetails => 'Detaljer';

  @override
  String get adminMetadataExternalIds => 'Eksterne IDer';

  @override
  String get adminMetadataImages => 'Bilder';

  @override
  String get adminMetadataFieldTitle => 'Tittel';

  @override
  String get adminMetadataFieldSortTitle => 'Sorter tittel';

  @override
  String get adminMetadataFieldOriginalTitle => 'Originaltittel';

  @override
  String get adminMetadataFieldPremiereDate => 'Premieredato (ÅÅÅÅ-MM-DD)';

  @override
  String get adminMetadataFieldEndDate => 'Sluttdato (ÅÅÅÅ-MM-DD)';

  @override
  String get adminMetadataFieldProductionYear => 'Produksjonsår';

  @override
  String get adminMetadataFieldOfficialRating => 'Offisiell vurdering';

  @override
  String get adminMetadataFieldCommunityRating => 'Samfunnsvurdering';

  @override
  String get adminMetadataFieldCriticRating => 'Kritikervurdering';

  @override
  String get adminMetadataFieldCustomRating => 'Egendefinert aldersgrense';

  @override
  String get adminMetadataFieldTagline => 'Slagord';

  @override
  String get adminMetadataFieldOverview => 'Oversikt';

  @override
  String get adminMetadataFieldDisplayOrder => 'Visningsrekkefølge';

  @override
  String get adminMetadataDisplayOrderAired => 'Sendt';

  @override
  String get adminMetadataDisplayOrderOriginalAirDate =>
      'Opprinnelig sendedato';

  @override
  String get adminMetadataDisplayOrderAbsolute => 'Absolutt';

  @override
  String get adminMetadataDisplayOrderDvd => 'DVD';

  @override
  String get adminMetadataDisplayOrderDigital => 'Digital';

  @override
  String get adminMetadataDisplayOrderStoryArc => 'Handlingsforløp';

  @override
  String get adminMetadataDisplayOrderProduction => 'Produksjon';

  @override
  String get adminMetadataDisplayOrderTv => 'TV';

  @override
  String get adminMetadataDisplayOrderAlternate => 'Alternativ';

  @override
  String get adminMetadataDisplayOrderRegional => 'Regional';

  @override
  String get adminMetadataDisplayOrderAlternateDvd => 'Alternativ DVD';

  @override
  String get adminMetadataDisplayOrderDateModified => 'Endringsdato';

  @override
  String get adminMetadataDisplayOrderSortName => 'Sorteringsnavn';

  @override
  String get adminMetadataDisplayOrderReleaseDate => 'Utgivelsesdato';

  @override
  String get adminMetadataSettings => 'Metadatainnstillinger';

  @override
  String get adminMetadataDownloadLanguage => 'Foretrukket nedlastingsspråk';

  @override
  String get adminMetadataCountryRegion => 'Land/region';

  @override
  String get adminMetadataInheritHelp =>
      'La denne stå på Standard for å arve innstillingen fra et overordnet element eller fra serverstandarden.';

  @override
  String get adminMetadataField3DFormat => '3D-format';

  @override
  String get adminMetadataPersonKindActor => 'Skuespiller';

  @override
  String get adminMetadataPersonKindDirector => 'Regissør';

  @override
  String get adminMetadataPersonKindComposer => 'Komponist';

  @override
  String get adminMetadataPersonKindWriter => 'Manusforfatter';

  @override
  String get adminMetadataPersonKindGuestStar => 'Gjesteskuespiller';

  @override
  String get adminMetadataPersonKindProducer => 'Produsent';

  @override
  String get adminMetadataPersonKindConductor => 'Dirigent';

  @override
  String get adminMetadataPersonKindLyricist => 'Tekstforfatter';

  @override
  String get adminMetadataPersonKindArranger => 'Arrangør';

  @override
  String get adminMetadataPersonKindEngineer => 'Lydtekniker';

  @override
  String get adminMetadataPersonKindMixer => 'Mikser';

  @override
  String get adminMetadataPersonKindRemixer => 'Remikser';

  @override
  String get adminMetadataPersonKindCreator => 'Skaper';

  @override
  String get adminMetadataPersonKindArtist => 'Artist';

  @override
  String get adminMetadataPersonKindAlbumArtist => 'Albumartist';

  @override
  String get adminMetadataPersonKindAuthor => 'Forfatter';

  @override
  String get adminMetadataPersonKindIllustrator => 'Illustratør';

  @override
  String get adminMetadataPersonKindPenciller => 'Blyanttegner';

  @override
  String get adminMetadataPersonKindInker => 'Rentegner';

  @override
  String get adminMetadataPersonKindColorist => 'Fargelegger';

  @override
  String get adminMetadataPersonKindLetterer => 'Bokstavtegner';

  @override
  String get adminMetadataPersonKindCoverArtist => 'Omslagskunstner';

  @override
  String get adminMetadataPersonKindEditor => 'Redaktør';

  @override
  String get adminMetadataPersonKindTranslator => 'Oversetter';

  @override
  String get adminMetadataPersonKindNarrator => 'Forteller';

  @override
  String get adminMetadataAirDays => 'Sendedager';

  @override
  String get adminMetadataLockItem =>
      'Lås dette elementet for å hindre fremtidige metadataendringer';

  @override
  String get adminMetadataEnabledFields => 'Aktiverte felt';

  @override
  String get adminMetadataEnabledFieldsHelp =>
      'Fjern avmerkingen for et felt for å låse det og hindre at dataene endres.';

  @override
  String get adminMetadataLockFieldName => 'Navn';

  @override
  String get adminMetadataLockFieldOverview => 'Oversikt';

  @override
  String get adminMetadataLockFieldGenres => 'Sjangere';

  @override
  String get adminMetadataLockFieldOfficialRating => 'Aldersgrense';

  @override
  String get adminMetadataLockFieldCast => 'Mennesker';

  @override
  String get adminMetadataLockFieldProductionLocations => 'Produksjonssteder';

  @override
  String get adminMetadataLockFieldBirthLocation => 'Fødested';

  @override
  String get adminMetadataLockFieldRuntime => 'Kjøretid';

  @override
  String get adminMetadataLockFieldStudios => 'Studioer';

  @override
  String get adminMetadataLockFieldTags => 'Tagger';

  @override
  String get adminMetadataGenres => 'Sjangere';

  @override
  String get adminMetadataTags => 'Tagger';

  @override
  String get adminMetadataStudios => 'Studioer';

  @override
  String get adminMetadataPeople => 'Mennesker';

  @override
  String get adminMetadataAddGenre => 'Legg til sjanger';

  @override
  String get adminMetadataAddTag => 'Legg til tag';

  @override
  String get adminMetadataAddStudio => 'Legg til studio';

  @override
  String get adminMetadataAddPerson => 'Legg til person';

  @override
  String get adminMetadataEditPerson => 'Rediger person';

  @override
  String get adminMetadataRole => 'Rolle';

  @override
  String get adminMetadataImagePrimary => 'Primær';

  @override
  String get adminMetadataImageBackdrop => 'Bakteppe';

  @override
  String get adminMetadataImageLogo => 'Logo';

  @override
  String get adminMetadataImageBanner => 'Banner';

  @override
  String get adminMetadataImageThumb => 'Tommel';

  @override
  String get adminMetadataProvider => 'Leverandør';

  @override
  String adminMetadataImageUpdated(String imageType) {
    return '$imageType-bildet er oppdatert';
  }

  @override
  String adminMetadataImageUploaded(String imageType) {
    return '$imageType-bildet er lastet opp';
  }

  @override
  String adminMetadataImageDeleted(String imageType) {
    return '$imageType-bildet er slettet';
  }

  @override
  String adminMetadataImageDownloadFailed(String error) {
    return 'Kunne ikke laste ned bildet: $error';
  }

  @override
  String get adminMetadataImageReadFailed =>
      'Kunne ikke lese det valgte bildet';

  @override
  String adminMetadataImageUploadFailed(String error) {
    return 'Kunne ikke laste opp bildet: $error';
  }

  @override
  String adminMetadataDeleteImageTitle(String imageType) {
    return 'Slett $imageType-bildet';
  }

  @override
  String get adminMetadataDeleteImageContent =>
      'Dette fjerner det gjeldende bildet fra elementet.';

  @override
  String adminMetadataImageDeleteFailed(String error) {
    return 'Kunne ikke slette bildet: $error';
  }

  @override
  String adminMetadataChooseImage(String imageType) {
    return 'Velg $imageType-bilde';
  }

  @override
  String get adminMetadataUpload => 'Last opp';

  @override
  String get adminMetadataUpdate => 'Oppdater';

  @override
  String get adminMetadataRemoteImage => 'Eksternt bilde';

  @override
  String get adminPluginsInstalled => 'Installert';

  @override
  String get adminPluginsCatalog => 'Katalog';

  @override
  String get adminPluginsActive => 'Aktiv';

  @override
  String get adminPluginsRestart => 'Start på nytt';

  @override
  String get adminPluginsRestartRequired => 'Omstart kreves';

  @override
  String get adminPluginsNoSearchResults =>
      'Ingen plugins samsvarer med søket ditt';

  @override
  String get adminPluginsNoneInstalled => 'Ingen plugins installert';

  @override
  String get adminPluginsNoneActive => 'Ingen aktive tillegg';

  @override
  String get adminPluginsNoneRequireRestart =>
      'Ingen tillegg krever omstart av serveren';

  @override
  String adminPluginsUpdateAvailable(String version) {
    return 'Oppdatering tilgjengelig: v$version';
  }

  @override
  String get adminPluginsUpdateAvailableGeneric => 'Oppdatering tilgjengelig';

  @override
  String get adminPluginsPendingRemoval => 'Venter på fjerning etter omstart';

  @override
  String get adminPluginsChangesPending => 'Endringer som venter på omstart';

  @override
  String get adminPluginsEnable => 'Aktiver';

  @override
  String get adminPluginsDisable => 'Deaktiver';

  @override
  String get adminPluginsInstallUpdate => 'Installer oppdatering';

  @override
  String adminPluginsInstallUpdateVersioned(String version) {
    return 'Installer oppdatering (v$version)';
  }

  @override
  String get adminPluginsCatalogNoSearchResults =>
      'Ingen pakker samsvarer med søket ditt';

  @override
  String get adminPluginsCatalogEmpty => 'Ingen tilgjengelige pakker';

  @override
  String adminPluginsInstalling(String name) {
    return '«$name» installeres...';
  }

  @override
  String get adminPluginDetailExperimental => 'Eksperimentell integrasjon';

  @override
  String get adminPluginDetailExperimentalContent =>
      'Integrasjon av plugin-innstillinger er fortsatt eksperimentell. Noen felt eller oppsett kan ikke gjengis riktig ennå.';

  @override
  String get adminPluginDetailToggle404 =>
      'Kunne ikke bytte plugin. Serveren kunne ikke finne denne plugin-versjonen. Prøv å oppdatere plugins, og prøv deretter på nytt.';

  @override
  String get adminPluginDetailToggleDioError =>
      'Kunne ikke bytte plugin. Vennligst sjekk serverloggene for detaljer.';

  @override
  String adminPluginDetailSettingsTitle(String name) {
    return '$name-innstillinger';
  }

  @override
  String get adminPluginDetailDetails => 'Detaljer';

  @override
  String get adminPluginDetailDeveloper => 'Utvikler';

  @override
  String get adminPluginDetailRepository => 'Depot';

  @override
  String get adminPluginDetailBundled => 'Buntet';

  @override
  String get adminPluginDetailEnablePlugin => 'Aktiver plugin';

  @override
  String get adminPluginDetailRestartRequired =>
      'En omstart av serveren er nødvendig for at endringer skal tre i kraft.';

  @override
  String get adminPluginDetailRemovalPending =>
      'Denne plugin-en vil bli fjernet etter omstart av serveren.';

  @override
  String get adminPluginDetailMalfunctioned =>
      'Denne plugin-en har fungert feil og fungerer kanskje ikke som den skal.';

  @override
  String get adminPluginDetailNotSupported =>
      'Denne plugin-modulen støttes ikke av den gjeldende serverversjonen.';

  @override
  String get adminPluginDetailSuperseded =>
      'Denne plugin-en har blitt erstattet av en nyere versjon.';

  @override
  String adminReposLoadFailed(String error) {
    return 'Kunne ikke laste inn repositoriene: $error';
  }

  @override
  String get adminReposRemoveTitle => 'Fjern repository';

  @override
  String adminReposRemoveConfirm(String name) {
    return 'Er du sikker på at du vil fjerne «$name»?';
  }

  @override
  String get adminReposRemove => 'Fjern';

  @override
  String adminReposSaveFailed(String error) {
    return 'Kunne ikke lagre repositoriene: $error';
  }

  @override
  String get adminReposEmpty => 'Ingen repositories konfigurert';

  @override
  String get adminReposEmptySubtitle =>
      'Legg til et depot for å bla gjennom tilgjengelige plugins';

  @override
  String get adminReposUnnamed => '(uten navn)';

  @override
  String get adminReposEditTitle => 'Rediger depot';

  @override
  String get adminReposAddTitle => 'Legg til arkiv';

  @override
  String get adminReposUrl => 'Repositorie-URL';

  @override
  String get adminReposNameHint => 'f.eks. Jellyfin Stall';

  @override
  String get adminPluginSettingsInvalidUrl => 'Ugyldig URL';

  @override
  String get adminGeneralSettingsTitle => 'Generelle innstillinger';

  @override
  String get adminGeneralMetadataLanguage => 'Foretrukket metadataspråk';

  @override
  String get adminGeneralMetadataLanguageHint => 'f.eks. no, de, fr';

  @override
  String get adminGeneralMetadataCountry => 'Foretrukket metadataland';

  @override
  String get adminGeneralMetadataCountryHint => 'f.eks. USA, DE, FR';

  @override
  String get adminGeneralLibraryScanConcurrency => 'Bibliotekskanning samtidig';

  @override
  String get adminGeneralImageEncodingLimit =>
      'Grensen for koding av parallelle bilder';

  @override
  String get adminUnknownError => 'Ukjent feil';

  @override
  String get adminBrowse => 'Bla gjennom';

  @override
  String get adminCloseBrowser => 'Lukk nettleseren';

  @override
  String get adminNetworkingTitle => 'Nettverk';

  @override
  String get adminNetworkingRestartWarning =>
      'Endringer i nettverksinnstillinger kan kreve omstart av serveren.';

  @override
  String get adminNetworkingEnableHttps => 'Aktiver HTTPS';

  @override
  String get adminNetworkingAddressHint => 'f.eks. 192.168.1.0/24';

  @override
  String get adminNetworkingKnownProxies => 'Kjente fullmektiger';

  @override
  String get adminNetworkingProxyHint => 'f.eks. 10.0.0.1';

  @override
  String get adminNetworkingWhitelist => 'Hviteliste';

  @override
  String get adminNetworkingBlacklist => 'Svarteliste';

  @override
  String get adminNetworkingAddEntry => 'Legg til oppføring';

  @override
  String get adminBrandingTitle => 'Merkevarebygging';

  @override
  String get adminBrandingLoginDisclaimer =>
      'Ansvarsfraskrivelse for pålogging';

  @override
  String get adminBrandingLoginDisclaimerHint =>
      'HTML vist under påloggingsskjemaet';

  @override
  String get adminBrandingCustomCss => 'Egendefinert CSS';

  @override
  String get adminBrandingCustomCssHint =>
      'Egendefinert CSS brukt på nettgrensesnittet';

  @override
  String get adminBrandingEnableSplash => 'Aktiver velkomstskjerm';

  @override
  String get adminBrandingSplashUpload => 'Last opp bilde';

  @override
  String get adminBrandingSplashUploaded => 'Velkomstskjermen er oppdatert';

  @override
  String get adminBrandingSplashUploadFailed =>
      'Kunne ikke laste opp velkomstskjermen';

  @override
  String get adminBrandingSplashDeleted => 'Velkomstskjermen er fjernet';

  @override
  String get adminBrandingNoSplash => 'Ingen egendefinert velkomstskjerm';

  @override
  String get adminPlaybackHwAccel => 'Maskinvareakselerasjon';

  @override
  String get adminPlaybackHwAccelLabel => 'Maskinvareakselerasjon';

  @override
  String get adminPlaybackEnableHwEncoding => 'Aktiver maskinvarekoding';

  @override
  String get adminPlaybackQsvDevice => 'QSV-enhet';

  @override
  String get adminPlaybackEnhancedNvdec => 'Aktiver forbedret NVDEC-dekoder';

  @override
  String get adminPlaybackPreferNativeDecoder =>
      'Foretrekk systemets egen maskinvaredekoder';

  @override
  String get adminPlaybackColorDepth10Hevc => '10-bits HEVC-dekoding';

  @override
  String get adminPlaybackColorDepth10Vp9 => '10-bits VP9-dekoding';

  @override
  String get adminPlaybackColorDepth10HevcRext =>
      'HEVC RExt 8/10-bits dekoding';

  @override
  String get adminPlaybackColorDepth12HevcRext => 'HEVC RExt 12-bits dekoding';

  @override
  String get adminPlaybackHwEncodingSection => 'Maskinvarekoding';

  @override
  String get adminPlaybackAllowHevcEncoding => 'Tillat HEVC-koding';

  @override
  String get adminPlaybackAllowAv1Encoding => 'Tillat AV1-koding';

  @override
  String get adminPlaybackIntelLowPowerH264 =>
      'Aktiver Intels lavenergi-H.264-koder';

  @override
  String get adminPlaybackIntelLowPowerHevc =>
      'Aktiver Intels lavenergi-HEVC-koder';

  @override
  String get adminPlaybackToneMapping => 'Tone mapping';

  @override
  String get adminPlaybackEnableTonemapping => 'Aktiver tone mapping';

  @override
  String get adminPlaybackEnableVppTonemapping => 'Aktiver VPP tone mapping';

  @override
  String get adminPlaybackEnableVtTonemapping =>
      'Aktiver VideoToolbox tone mapping';

  @override
  String get adminPlaybackTonemappingAlgorithm => 'Algoritme for tone mapping';

  @override
  String get adminPlaybackTonemappingMode => 'Modus for tone mapping';

  @override
  String get adminPlaybackTonemappingRange => 'Område for tone mapping';

  @override
  String get adminPlaybackTonemappingDesat => 'Avmetning for tone mapping';

  @override
  String get adminPlaybackTonemappingPeak => 'Topp for tone mapping';

  @override
  String get adminPlaybackTonemappingParam => 'Parameter for tone mapping';

  @override
  String get adminPlaybackVppTonemappingBrightness =>
      'Lysstyrke for VPP tone mapping';

  @override
  String get adminPlaybackVppTonemappingContrast =>
      'Kontrast for VPP tone mapping';

  @override
  String get adminPlaybackEncoderPreset => 'Forhåndsinnstilling for koder';

  @override
  String get adminPlaybackH264Crf => 'CRF for H.264-koding';

  @override
  String get adminPlaybackH265Crf => 'CRF for H.265-koding (HEVC)';

  @override
  String get adminPlaybackDeinterlaceMethod => 'Deinterlace-metode';

  @override
  String get adminPlaybackDeinterlaceDoubleRate =>
      'Doble bildefrekvensen ved deinterlacing';

  @override
  String get adminPlaybackAudioSection => 'Lyd';

  @override
  String get adminPlaybackEnableAudioVbr => 'Aktiver VBR-koding for lyd';

  @override
  String get adminPlaybackDownmixBoost => 'Forsterkning ved nedmiksing av lyd';

  @override
  String get adminPlaybackDownmixAlgorithm => 'Algoritme for stereonedmiksing';

  @override
  String get adminPlaybackMaxMuxingQueue => 'Maks størrelse på muxekøen';

  @override
  String get adminPlaybackAutoOption => 'Auto';

  @override
  String get adminPlaybackEncoding => 'Koding';

  @override
  String get adminPlaybackEncodingThreads => 'Koding av tråder';

  @override
  String get adminPlaybackFallbackFont => 'Aktiver reservefont';

  @override
  String get adminPlaybackFallbackFontPath => 'Reserve skriftbane';

  @override
  String get adminPlaybackStreaming => 'Strømming';

  @override
  String get adminResumeVideo => 'Video';

  @override
  String get adminResumeAudiobooks => 'Lydbøker';

  @override
  String get adminStreamingBitrateLimit =>
      'Ekstern klientbithastighetsgrense (Mbps)';

  @override
  String get adminStreamingBitrateLimitHint =>
      'La stå tomt eller 0 for ubegrenset';

  @override
  String get adminTrickplayHwAccel => 'Aktiver maskinvareakselerasjon';

  @override
  String get adminTrickplayHwEncoding => 'Aktiver maskinvarekoding';

  @override
  String get adminTrickplayKeyFrameOnly =>
      'Aktiver uttrekking av kun nøkkelramme';

  @override
  String get adminTrickplayKeyFrameOnlySubtitle =>
      'Raskere, men lavere nøyaktighet';

  @override
  String get adminTrickplayNonBlocking => 'Ikke-blokkerende';

  @override
  String get adminTrickplayBlocking => 'Blokkering';

  @override
  String get adminTrickplayPriorityHigh => 'Høy';

  @override
  String get adminTrickplayPriorityAboveNormal => 'Over Normal';

  @override
  String get adminTrickplayPriorityNormal => 'Normal';

  @override
  String get adminTrickplayPriorityBelowNormal => 'Under Normal';

  @override
  String get adminTrickplayPriorityIdle => 'Uvirksom';

  @override
  String get adminTrickplayImageSettings => 'Bildeinnstillinger';

  @override
  String get adminTrickplayInterval => 'Intervall (ms)';

  @override
  String get adminTrickplayIntervalSubtitle => 'Hvor ofte du skal ta bilder';

  @override
  String get adminTrickplayWidthResolutionsHint =>
      'Kommaseparerte pikselbredder (f.eks. 320)';

  @override
  String get adminTrickplayQuality => 'Kvalitet';

  @override
  String get adminTrickplayQScale => 'Kvalitetsskala';

  @override
  String get adminTrickplayQScaleSubtitle =>
      'Lavere verdier = bedre kvalitet, større filer';

  @override
  String get adminTrickplayJpegQuality => 'JPEG-kvalitet';

  @override
  String get adminTrickplayProcessing => 'Behandling';

  @override
  String get adminTasksEmpty => 'Fant ingen planlagte oppgaver';

  @override
  String get adminTasksNoFilterMatch =>
      'Ingen oppgaver samsvarer med gjeldende filter';

  @override
  String get adminTaskCancelling => 'Avbryter …';

  @override
  String get adminTaskRunning => 'Kjører...';

  @override
  String get adminTaskNeverRun => 'Aldri løp';

  @override
  String get adminTaskStop => 'Stopp';

  @override
  String get adminRunningTasks => 'Oppgaver som kjører';

  @override
  String get adminTaskRun => 'Løp';

  @override
  String get adminTaskDetailLastExecution => 'Siste utførelse';

  @override
  String get adminTaskDetailStarted => 'Startet';

  @override
  String get adminTaskDetailEnded => 'Avsluttet';

  @override
  String get adminTaskDetailDuration => 'Varighet';

  @override
  String get adminTaskDetailErrorLabel => 'Feil:';

  @override
  String adminTaskTriggerDaily(String time) {
    return 'Daglig kl. $time';
  }

  @override
  String adminTaskTriggerWeekly(String day, String time) {
    return 'Hver $day kl. $time';
  }

  @override
  String get adminTaskTriggerStartup => 'Ved oppstart av applikasjon';

  @override
  String get adminTaskTriggerTypeDaily => 'Daglig';

  @override
  String get adminTaskTriggerTypeWeekly => 'Ukentlig';

  @override
  String get adminTaskTriggerTypeInterval => 'På et intervall';

  @override
  String get adminTaskTriggerIntervalLabel => 'Intervall';

  @override
  String get adminTaskTriggerEveryHour => 'Hver time';

  @override
  String adminTaskTriggerHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count timer',
      one: '1 time',
    );
    return '$_temp0';
  }

  @override
  String get adminTaskTriggerTime => 'Tid';

  @override
  String get adminActivityJustNow => 'Akkurat nå';

  @override
  String get adminActivityLastHour => 'Siste time';

  @override
  String get adminActivityToday => 'I dag';

  @override
  String get adminActivityYesterday => 'I går';

  @override
  String get adminActivityOlder => 'Eldre';

  @override
  String adminActivityDaysAgo(int days) {
    return '$days d siden';
  }

  @override
  String adminActivityHoursAgo(int hours) {
    return '$hours t siden';
  }

  @override
  String adminActivityMinutesAgo(int minutes) {
    return '$minutes min siden';
  }

  @override
  String get adminActivityNow => 'nå';

  @override
  String adminActivityMinutesShort(int minutes) {
    return '$minutes min';
  }

  @override
  String adminActivityHoursShort(int hours) {
    return '$hours t';
  }

  @override
  String adminActivityDaysShort(int days) {
    return '$days d';
  }

  @override
  String adminActivityDateShort(int month, int day) {
    return '$day.$month';
  }

  @override
  String get adminTrickplayDescription =>
      'Konfigurer trickplay-bildegenerering for forhåndsvisningsminiatyrbilder.';

  @override
  String get adminNetworkingPublicHttpsPort => 'Offentlig HTTPS-port';

  @override
  String get adminNetworkingBaseUrl => 'Base-URL';

  @override
  String get adminNetworkingBaseUrlHint => 'f.eks. /jellyfin';

  @override
  String get adminNetworkingPublicHttpPort => 'Offentlig HTTP-port';

  @override
  String get adminNetworkingRequireHttps => 'Krev HTTPS';

  @override
  String get adminNetworkingRequireHttpsHint =>
      'Omdiriger alle eksterne forespørsler til HTTPS. Har ingen effekt hvis serveren ikke har et gyldig sertifikat.';

  @override
  String get adminNetworkingCertPassword => 'Sertifikatpassord';

  @override
  String get adminNetworkingEnableIpv4 => 'Aktiver IPv4';

  @override
  String get adminNetworkingEnableIpv6 => 'Aktiver IPv6';

  @override
  String get adminNetworkingLocalSubnets => 'LAN-nettverk';

  @override
  String get adminNetworkingRemoteIpFilterLabel => 'Eksternt IP-filter';

  @override
  String get adminPlaybackVaapiDevice => 'VA-API-enhet';

  @override
  String get adminPlaybackAutomatic => '0 = automatisk';

  @override
  String get adminPlaybackTranscodeTempPath => 'Transkoding temp bane';

  @override
  String get adminPlaybackSegmentDeletion => 'Tillat sletting av segmenter';

  @override
  String get adminPlaybackSegmentKeep => 'Segmenthold (sekunder)';

  @override
  String get adminPlaybackThrottleBuffering => 'Gassbuffring';

  @override
  String get adminPlaybackThrottleDelay =>
      'Forsinkelse for struping (sekunder)';

  @override
  String get adminPlaybackEnableSubtitleExtraction =>
      'Tillat uttrekking av undertekster underveis';

  @override
  String get adminResumeMinPct => 'Minste CV-prosent';

  @override
  String get adminResumeMinPctSubtitle =>
      'Innhold må spilles over denne prosentandelen for å lagre fremdrift';

  @override
  String get adminResumeMaxPct => 'Maksimal gjenoppta prosentandel';

  @override
  String get adminResumeMaxPctSubtitle =>
      'Innhold anses som fullt spilt etter denne prosentandelen';

  @override
  String get adminResumeMinDuration => 'Minimum gjenoppta varighet (sekunder)';

  @override
  String get adminResumeMinDurationSubtitle =>
      'Elementer som er kortere enn dette kan ikke gjenopptas';

  @override
  String get adminTrickplayScanBehavior => 'Skanneadferd';

  @override
  String get adminTrickplayProcessPriority => 'Prosessprioritet';

  @override
  String get adminTrickplayTileWidth => 'Flisbredde';

  @override
  String get adminTrickplayTileHeight => 'Flishøyde';

  @override
  String get adminTrickplayProcessThreads => 'Behandle tråder';

  @override
  String get adminTrickplayWidthResolutions => 'Breddeoppløsninger';

  @override
  String get adminMetadataDefault => 'Misligholde';

  @override
  String get adminMetadataContentTypeUpdated => 'Innholdstype oppdatert';

  @override
  String adminMetadataContentTypeFailed(String error) {
    return 'Kunne ikke oppdatere innholdstypen: $error';
  }

  @override
  String get adminGeneralSlowResponseThreshold => 'Langsom responsterskel (ms)';

  @override
  String get adminGeneralEnableSlowResponse =>
      'Aktiver advarsler om trege svar';

  @override
  String get adminGeneralQuickConnect => 'Aktiver hurtigkobling';

  @override
  String get adminGeneralSectionServer => 'Server';

  @override
  String get adminGeneralSectionMetadata => 'Metadata';

  @override
  String get adminGeneralSectionPaths => 'Baner';

  @override
  String get adminGeneralSectionPerformance => 'Ytelse';

  @override
  String get adminGeneralCachePath => 'Bufferbane';

  @override
  String get adminGeneralMetadataPath => 'Metadatabane';

  @override
  String get adminGeneralServerName => 'Servernavn';

  @override
  String get adminGeneralDisplayLanguage => 'Foretrukket visningsspråk';

  @override
  String get adminSettingsLoadFailed => 'Kunne ikke laste inn innstillingene';

  @override
  String adminChannelMappingsUpdateFailed(String error) {
    return 'Kunne ikke oppdatere tilordningene: $error';
  }

  @override
  String adminTimeLimitDuration(String duration) {
    return 'Tidsgrense: $duration';
  }

  @override
  String get folders => 'Mapper';

  @override
  String get libraries => 'Biblioteker';

  @override
  String get syncPlay => 'SyncPlay';

  @override
  String get syncPlayDisabledTitle => 'SyncPlay deaktivert';

  @override
  String get syncPlayDisabledMessage =>
      'Aktiver SyncPlay i Innstillinger for å bruke synkronisert avspilling.';

  @override
  String get syncPlayServerUnsupportedTitle => 'Server støttes ikke';

  @override
  String get syncPlayServerUnsupportedMessage =>
      'SyncPlay krever en Jellyfin-server. Den gjeldende serveren støtter det ikke.';

  @override
  String get syncPlayGroupFallbackName => 'SyncPlay-gruppe';

  @override
  String get syncPlayGroupTooltip => 'SyncPlay-gruppe';

  @override
  String syncPlayParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# deltakere',
      one: '# deltaker',
    );
    return '$_temp0';
  }

  @override
  String get syncPlayIgnoreWait => 'Ignorer vent';

  @override
  String get syncPlayIgnoreWaitSubtitle =>
      'Ikke hold gruppen oppe mens denne enheten bufrer';

  @override
  String get syncPlayContinueLocallyNoWait =>
      'Fortsett lokalt uten å vente på trege medlemmer';

  @override
  String get syncPlayRepeat => 'Gjenta';

  @override
  String get syncPlayRepeatSubtitle => 'Gjenta ett element eller hele køen';

  @override
  String get syncPlayRepeatOne => 'En';

  @override
  String get syncPlayShuffleSubtitle =>
      'Spill av køen i rekkefølge eller tilfeldig';

  @override
  String get syncPlayShuffleModeShuffled => 'Blandet';

  @override
  String get syncPlayShuffleModeSorted => 'Sortert';

  @override
  String get syncPlayParticipantYou => 'Du';

  @override
  String syncPlayGroupSubtitle(String participants, String detail) {
    return '$participants · $detail';
  }

  @override
  String get syncPlayNothingQueued => 'ingenting i kø ennå';

  @override
  String get syncPlayOthersCanJoinHint =>
      'Andre kan bli med fra SyncPlay-skjermen sin så lenge denne gruppen finnes.';

  @override
  String get syncPlaySyncCurrentQueue => 'Synkroniser gjeldende avspillingskø';

  @override
  String get syncPlaySyncCurrentQueueSubtitle =>
      'Bytt ut gruppekøen med det som spilles lokalt';

  @override
  String get syncPlayLeaveGroup => 'Forlat gruppen';

  @override
  String get syncPlayGroupQueue => 'Gruppekø';

  @override
  String syncPlayQueueItemFallback(int index) {
    return 'Element $index';
  }

  @override
  String get syncPlayPlayNow => 'Spill nå';

  @override
  String get syncPlayCreateNewGroup => 'Opprett en ny gruppe';

  @override
  String get syncPlayCreateGroupSubtitle => 'Se sammen med alle som blir med';

  @override
  String get syncPlayGroupName => 'Gruppenavn';

  @override
  String get syncPlayDefaultGroupName => 'Min SyncPlay-gruppe';

  @override
  String get syncPlayCreateGroup => 'Opprett gruppe';

  @override
  String get syncPlayAvailableGroups => 'Tilgjengelige grupper';

  @override
  String syncPlayAvailableGroupsCount(int count) {
    return 'Tilgjengelige grupper · $count';
  }

  @override
  String get syncPlayNoGroupsAvailable => 'Ingen grupper tilgjengelig';

  @override
  String get syncPlayNoGroupsAvailableHint =>
      'Her vises grupper som andre oppretter på denne serveren.';

  @override
  String get syncPlayJoinGroupQuestion => 'Bli med i SyncPlay-gruppen?';

  @override
  String get syncPlayJoinGroupWarning =>
      'Å bli med i en SyncPlay-gruppe kan erstatte gjeldende avspillingskø. Fortsette?';

  @override
  String get syncPlayJoinReplacesQueueNote =>
      'Å bli med i en gruppe kan erstatte avspillingskøen din.';

  @override
  String get syncPlayJoin => 'Bli med';

  @override
  String get syncPlayStateIdle => 'Uvirksom';

  @override
  String get syncPlayStateWaiting => 'Venter';

  @override
  String get syncPlayStatePaused => 'Pause';

  @override
  String get syncPlayStatePlaying => 'Spiller';

  @override
  String syncPlayUserJoinedGroup(String userName) {
    return '$userName ble med i SyncPlay-gruppen';
  }

  @override
  String syncPlayUserLeftGroup(String userName) {
    return '$userName forlot SyncPlay-gruppen';
  }

  @override
  String get syncPlayAccessDeniedTitle => 'SyncPlay-tilgang nektet';

  @override
  String get syncPlayAccessDeniedMessage =>
      'Du har ikke tilgang til ett eller flere elementer i denne SyncPlay-gruppen. Be gruppeeieren om å bekrefte bibliotektillatelser eller velge en annen kø.';

  @override
  String syncPlaySyncingPlaybackToGroup(String groupName) {
    return 'Synkroniserer avspilling til $groupName';
  }

  @override
  String get voiceSearchUnavailable => 'Talesøk er utilgjengelig.';

  @override
  String get dolbyVisionDirectPlayFailedTitle =>
      'Dolby Vision Direct-avspilling mislyktes';

  @override
  String get dolbyVisionDirectPlayFailedMessage =>
      'Direkte avspilling kunne ikke starte for denne Dolby Vision-strømmen. Prøve å bruke servertranscode på nytt?';

  @override
  String get retryWithTranscode => 'Prøv på nytt med transkoding';

  @override
  String get dolbyVisionNotSupportedTitle => 'Dolby Vision støttes ikke';

  @override
  String get dolbyVisionNotSupportedMessage =>
      'Denne enheten kan ikke dekode Dolby Vision-innhold direkte. Bruk HDR10 reserve- eller be om serveromkoding.';

  @override
  String get rememberMyChoice => 'Husk valget mitt';

  @override
  String get playHdr10Fallback => 'Spill HDR10 reserve';

  @override
  String get requestTranscode => 'Be om omkoding';

  @override
  String integrationRowsDiscoveredCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# rader oppdaget',
      one: '# rad oppdaget',
    );
    return '$_temp0';
  }

  @override
  String get seeAll => 'Se alle';

  @override
  String get noItems => 'Ingen varer';

  @override
  String get switchUser => 'Bytt bruker';

  @override
  String get remoteControl => 'Fjernkontroll';

  @override
  String get mediaBarLoading => 'Laster medielinje ...';

  @override
  String get mediaBarError => 'Mediefeltet kunne ikke lastes inn';

  @override
  String get offlineServerUnavailable =>
      'Koblet til internett, men gjeldende server er utilgjengelig.';

  @override
  String get offlineNoInternet =>
      'Du er frakoblet. Kun nedlastet innhold er tilgjengelig.';

  @override
  String get offlineFileNotAvailable => 'Filen er ikke tilgjengelig';

  @override
  String get offlineSwitchServer => 'Bytt server';

  @override
  String get offlineSavedMedia => 'Lagrede medier';

  @override
  String get offlineBannerTitle => 'Du er frakoblet';

  @override
  String get offlineBannerSubtitle => 'Viser nedlastingene dine';

  @override
  String get serverUnreachableBannerTitle => 'Får ikke kontakt med serveren';

  @override
  String get serverUnreachableBannerSubtitle =>
      'Spiller av fra nedlastinger til den er tilbake';

  @override
  String get castGoogleCast => 'Google Cast';

  @override
  String get castAirPlay => 'AirPlay';

  @override
  String get castDlna => 'DLNA';

  @override
  String get castRemotePlayback => 'Fjernavspilling';

  @override
  String castControlFailed(String error) {
    return 'Cast-kontrollen mislyktes: $error';
  }

  @override
  String castKindControls(String kind) {
    return '$kind-kontroller';
  }

  @override
  String get castDeviceVolume => 'Enhetsvolum';

  @override
  String get castVolumeUnavailable => 'Utilgjengelig';

  @override
  String castStopKind(String kind) {
    return 'Stopp $kind';
  }

  @override
  String get audioLabel => 'Lyd';

  @override
  String get subtitlesLabel => 'Undertekster';

  @override
  String get pinConfirmTitle => 'Bekreft PIN';

  @override
  String get pinSetTitle => 'Angi PIN-kode';

  @override
  String get pinEnterTitle => 'Skriv inn PIN';

  @override
  String get pinReenterToConfirm =>
      'Skriv inn PIN-koden på nytt for å bekrefte';

  @override
  String pinEnterNDigit(int length) {
    return 'Angi en $length-sifret PIN';
  }

  @override
  String pinEnterYourNDigit(int length) {
    return 'Angi din $length-sifrede PIN';
  }

  @override
  String get kidsMode => 'Barnemodus';

  @override
  String get kidsModeSubtitle => 'Forenkle appen og krev PIN-kode for å gå ut';

  @override
  String get kidsModeExit => 'Avslutt barnemodus';

  @override
  String get kidsModeExitSubtitle =>
      'Skriv inn PIN-koden din for å gjenopprette hele appen';

  @override
  String get kidsModeNoPin =>
      'Det finnes ingen PIN-kode for barnemodus på denne enheten, så barnemodus forblir på. Du slår den av ved å tømme appdataene.';

  @override
  String get kidsShowsTitle => 'Seriene mine';

  @override
  String get kidsShowsSayIt => 'Si det';

  @override
  String get kidsShowsSpellIt => 'Stav det';

  @override
  String get kidsShowsEmpty => 'Ingen serier her ennå';

  @override
  String get kidsSpellPickLetter => 'Velg en bokstav';

  @override
  String kidsSpellNoMatch(String letters) {
    return 'Ingenting heter «$letters»';
  }

  @override
  String get kidsSpellTryAnother =>
      'Prøv en annen bokstav eller velg en av disse';

  @override
  String get kidsMoviesTitle => 'Filmene mine';

  @override
  String get kidsMoviesEmpty => 'Ingen filmer her ennå';

  @override
  String get kidsGamesTitle => 'Spillene mine';

  @override
  String get kidsGamesEmpty => 'Ingen spill her ennå';

  @override
  String kidsHomeGreeting(String name) {
    return 'Hei, $name!';
  }

  @override
  String kidsModeAsk(String names) {
    return 'Spør $names';
  }

  @override
  String get kidsModeAskSubtitle =>
      'Sender dem en melding om å slå av barnemodus';

  @override
  String kidsModeAskOr(String first, String last) {
    return '$first eller $last';
  }

  @override
  String kidsModeAskWaiting(String names) {
    return 'Venter på svar fra $names';
  }

  @override
  String kidsModeAskYes(String title) {
    return '$title sa ja';
  }

  @override
  String kidsModeAskNo(String title) {
    return '$title sa ikke nå';
  }

  @override
  String get kidsModeAskEnded => 'Ingen svarte. Du kan spørre igjen senere.';

  @override
  String get kidsModeAskFailed => 'Meldingen kom ikke frem. Prøv igjen.';

  @override
  String kidsAskTitle(String name) {
    return '$name vil ut av barnemodus';
  }

  @override
  String kidsAskBody(String name) {
    return 'Hvis du godkjenner, slås barnemodus av på enheten $name bruker.';
  }

  @override
  String kidsAskApproved(String name) {
    return 'Barnemodus slås av for $name';
  }

  @override
  String kidsAskDenied(String name) {
    return 'Barnemodus forblir på for $name';
  }

  @override
  String kidsAskAlreadyAnswered(String title) {
    return '$title har allerede svart';
  }

  @override
  String get kidsAskGone => 'Denne forespørselen er avsluttet';

  @override
  String get kidsAskInKidsMode =>
      'Denne enheten er i barnemodus, så en voksen må svare på sin egen enhet.';

  @override
  String kidsModePinToSwitchUser(String name) {
    return 'Skriv inn PIN-koden for barnemodus for å bytte til $name';
  }

  @override
  String get kidsPlayerWords => 'Tekst på skjermen';

  @override
  String get kidsPlayerAlmostDone => 'Nesten ferdig!';

  @override
  String get pinIncorrect => 'Feil PIN-kode';

  @override
  String pinTryAgainIn(String wait) {
    return 'For mange forsøk. Prøv igjen om $wait.';
  }

  @override
  String get pinMismatch => 'PIN-kodene stemmer ikke overens';

  @override
  String get pinForgot => 'Glemt PIN-koden?';

  @override
  String get pinClear => 'Tøm';

  @override
  String get pinBackspace => 'Tilbake';

  @override
  String get quickConnectAuthorized =>
      'Hurtigkoblingsforespørselen er autorisert.';

  @override
  String get quickConnectInvalidOrExpired =>
      'Hurtigkoblingskoden er ugyldig eller utløpt.';

  @override
  String get quickConnectNotSupported =>
      'Hurtigkobling støttes ikke på denne serveren.';

  @override
  String get quickConnectAuthorizeFailed =>
      'Kunne ikke autorisere hurtigkoblingskoden.';

  @override
  String get quickConnectDisabled =>
      'Hurtigkobling er deaktivert på denne serveren.';

  @override
  String get quickConnectForbidden =>
      'Kontoen din kan ikke autorisere denne hurtigkoblingsforespørselen.';

  @override
  String get quickConnectNotFound =>
      'Hurtigkoblingskoden ble ikke funnet. Prøv en ny kode.';

  @override
  String quickConnectFailedWithMessage(String message) {
    return 'Hurtigkobling mislyktes: $message';
  }

  @override
  String get quickConnectEnterCode => 'Skriv inn kode';

  @override
  String get quickConnectAuthorize => 'Autorisere';

  @override
  String remoteCommandFailed(String error) {
    return 'Kommandoen mislyktes: $error';
  }

  @override
  String get remoteControlTitle => 'Fjernkontroll';

  @override
  String get remoteFailedToLoadSessions => 'Kunne ikke laste inn økter';

  @override
  String get remoteNoSessions => 'Ingen kontrollerbare økter';

  @override
  String get remoteStartPlayback => 'Start avspilling på en annen enhet';

  @override
  String get unknownUser => 'Ukjent';

  @override
  String get unknownItem => 'Ukjent';

  @override
  String get remoteNothingPlaying => 'Ingenting spiller på denne økten';

  @override
  String get castingStarted => 'Casting startet på valgt enhet';

  @override
  String castingFailed(String error) {
    return 'Kunne ikke starte casting: $error';
  }

  @override
  String get noRemoteDevices =>
      'Ingen eksterne avspillingsenheter tilgjengelig.';

  @override
  String get noRemoteDevicesIos =>
      'Ingen eksterne avspillingsenheter tilgjengelig.\n\nPå iOS kan AirPlay-mål være utilgjengelige i simulatoren.';

  @override
  String get trackActionPlayNext => 'Spill Neste';

  @override
  String get trackActionViewDetails => 'Se detaljer';

  @override
  String get trackActionAddToQueue => 'Legg til i kø';

  @override
  String get trackActionAddToPlaylist => 'Legg til spilleliste';

  @override
  String get trackActionCancelDownload => 'Avbryt nedlasting';

  @override
  String get trackActionDeleteFromPlaylist => 'Slett fra spilleliste';

  @override
  String get trackActionMoveUp => 'Flytt opp';

  @override
  String get trackActionMoveDown => 'Flytt ned';

  @override
  String get trackActionRemoveFromFavorites => 'Fjern fra favoritter';

  @override
  String get trackActionAddToFavorites => 'Legg til i favoritter';

  @override
  String get trackActionGoToAlbum => 'Gå til Album';

  @override
  String get trackActionGoToArtist => 'Gå til artist';

  @override
  String trackActionDownloading(String name) {
    return 'Laster ned $name...';
  }

  @override
  String get trackActionDeletedFile => 'Slettet nedlastet fil';

  @override
  String get trackActionDeleteFileFailed => 'Kunne ikke slette nedlastet fil';

  @override
  String get shuffleBy => 'Bland av';

  @override
  String get shuffleLibrary => 'Bibliotek';

  @override
  String get shuffleGenre => 'Sjanger';

  @override
  String get posterDisplayTitle => 'Utstilling';

  @override
  String get posterImageType => 'Bildetype';

  @override
  String get imageTypePoster => 'Plakat';

  @override
  String get imageTypeThumbnail => 'Miniatyrbilde';

  @override
  String get imageTypeBanner => 'Banner';

  @override
  String get playlistAddFailed => 'Kunne ikke legge til spillelisten';

  @override
  String get playlistCreateFailed => 'Kunne ikke opprette spilleliste';

  @override
  String get playlistNew => 'Ny spilleliste';

  @override
  String get playlistCreate => 'Skape';

  @override
  String get playlistCreateNew => 'Opprett ny spilleliste';

  @override
  String get playlistNoneFound => 'Fant ingen spillelister';

  @override
  String get addToPlaylist => 'Legg til spilleliste';

  @override
  String get removeFromPlaylist => 'Fjern fra spilleliste';

  @override
  String removeFromPlaylistConfirm(String item, String playlist) {
    return 'Fjerne $item fra $playlist?';
  }

  @override
  String get removeFromPlaylistFailed => 'Kunne ikke fjerne fra spillelisten';

  @override
  String get lyricsNotAvailable => 'Ingen tekster tilgjengelig';

  @override
  String get upNext => 'Opp Neste';

  @override
  String get playNext => 'Spill Neste';

  @override
  String get stillWatchingContent =>
      'Avspillingen er satt på pause. Ser du fortsatt på?';

  @override
  String get stillWatchingStop => 'Stopp';

  @override
  String get stillWatchingContinue => 'Fortsette';

  @override
  String skipSegment(String segment) {
    return 'Hopp over $segment';
  }

  @override
  String get liveTv => 'Direktesendt TV';

  @override
  String get continueWatchingAndNextUp => 'Fortsett å se og neste opp';

  @override
  String downloadingBatchProgress(int current, int total, String fileName) {
    return 'Laster ned $current/$total — $fileName';
  }

  @override
  String downloadingFile(String fileName) {
    return 'Laster ned $fileName';
  }

  @override
  String get nextEpisode => 'Neste episode';

  @override
  String get moreFromThisSeason => 'Mer fra denne sesongen';

  @override
  String get playerTooltipPlaybackSpeed => 'Avspillingshastighet';

  @override
  String get playerTooltipCastControls => 'Cast-kontroller';

  @override
  String get playerTooltipPlaybackQuality => 'Bitrate';

  @override
  String get playerTooltipEnterFullscreen => 'Gå inn i fullskjerm';

  @override
  String get playerTooltipExitFullscreen => 'Avslutt fullskjerm';

  @override
  String get playerTooltipFloatOnTop => 'Flyt på toppen';

  @override
  String get playerTooltipExitFloatOnTop => 'Deaktiver flyte på toppen';

  @override
  String get playerTooltipPictureInPicture => 'Bilde-i-bilde';

  @override
  String get playerTooltipExitPictureInPicture => 'Avslutt bilde-i-bilde';

  @override
  String get playerPlayingInPictureInPicture => 'Spilles av i bilde-i-bilde';

  @override
  String get playerTooltipLockLandscape => 'Lås landskap';

  @override
  String get playerTooltipUnlockOrientation => 'Tillat rotasjon';

  @override
  String get playerTooltipPrevious => 'Forrige';

  @override
  String get playerTooltipSeekBack => 'Søk tilbake';

  @override
  String get playerTooltipSeekForward => 'Søk fremover';

  @override
  String get playerTooltipMinimize => 'Minimer spiller';

  @override
  String get miniPlayerOpenPlayer => 'Åpne spiller';

  @override
  String get contextMenuMarkWatched => 'Merk som sett';

  @override
  String get contextMenuMarkUnwatched => 'Merk som usett';

  @override
  String get contextMenuAddToFavorites => 'Legg til i favoritter';

  @override
  String get contextMenuRemoveFromFavorites => 'Fjern fra favoritter';

  @override
  String get contextMenuGoToSeason => 'Gå til sesong';

  @override
  String get contextMenuGoToSeries => 'Gå til serien';

  @override
  String get contextMenuHideFromContinueWatching => 'Skjul fra Fortsett å se';

  @override
  String get contextMenuHideFromNextUp => 'Skjul fra Neste opp';

  @override
  String get contextMenuAddToCollection => 'Legg til i samling';

  @override
  String get contextMenuRemoveFromCollection => 'Fjern fra samling';

  @override
  String removeFromCollectionConfirm(String item, String collection) {
    return 'Fjerne $item fra $collection? Elementet blir værende i biblioteket ditt.';
  }

  @override
  String get removeFromCollectionFailed => 'Kunne ikke fjerne fra samlingen';

  @override
  String get settingsAdministrationSubtitle =>
      'Få tilgang til serveradministrasjonspanelet';

  @override
  String get settingsDynamicContent => 'Dynamisk innhold';

  @override
  String get settingsDynamicContentSubtitle => 'Media Bar og visuelle overlegg';

  @override
  String get settingsAboutSubtitle =>
      'Appversjon, juridisk informasjon og kreditter';

  @override
  String get settingsSortServersBy => 'Sorter servere etter';

  @override
  String get settingsLastUsed => 'Sist brukt';

  @override
  String get settingsAlphabetical => 'Alfabetisk';

  @override
  String get settingsAllowSelfSignedCerts => 'Tillat selvsignerte sertifikater';

  @override
  String get settingsAllowSelfSignedCertsSubtitle =>
      'Stol på servere som bruker selvsignerte TLS-sertifikater eller sertifikater fra en privat CA. Aktiver bare for servere du selv kontrollerer. Dette deaktiverer sertifikatvalidering for alle tilkoblinger.';

  @override
  String get untrustedServerCertificate =>
      'Sertifikatet til denne serveren er ikke klarert. Hvis det er din egen server og den bruker et selvsignert eller privat sertifikat, kan du tillate det her.';

  @override
  String get clientCertTitle => 'Klientsertifikat';

  @override
  String clientCertHost(String host) {
    return 'Sertifikat for $host';
  }

  @override
  String get clientCertChooseFile => 'Velg fil';

  @override
  String get clientCertPassword => 'Sertifikatpassord';

  @override
  String get clientCertStartUpload => 'Send fra telefon';

  @override
  String get clientCertUploadHint =>
      'Skann denne koden med telefonen, eller åpne adressen i nettleseren på den. Velg deretter filen og skriv inn passordet.';

  @override
  String get clientCertStopUpload => 'Slutt å vente';

  @override
  String get clientCertNoFileData => 'Kunne ikke lese filen. Prøv igjen.';

  @override
  String get clientCertPickFailed => 'Kunne ikke åpne filvelgeren.';

  @override
  String get clientCertUploadFailed =>
      'Kunne ikke starte opplastingssiden. Prøv igjen.';

  @override
  String get clientCertNoSecureStorage =>
      'Denne enheten har ingen sikker lagring, så sertifikatet kan ikke lagres. På Linux må du installere libsecret og prøve igjen.';

  @override
  String get clientCertDecodeFailed =>
      'Kunne ikke lese filen som et sertifikat. Kontroller at det er en .p12- eller .pfx-fil.';

  @override
  String get clientCertWrongPassword =>
      'Det passordet låser ikke opp dette sertifikatet.';

  @override
  String get clientCertRequired =>
      'Denne serveren krever et klientsertifikat (mTLS). Legg til et for denne verten for å fortsette.';

  @override
  String clientCertExpired(String date) {
    return 'Sertifikatet for denne serveren utløp $date. Erstatt det for å fortsette.';
  }

  @override
  String get clientCertAddButton => 'Legg til klientsertifikat';

  @override
  String get settingsClientCertificates => 'Klientsertifikater';

  @override
  String get settingsClientCertificatesSubtitle =>
      'Sertifikater denne appen sender til servere som krever det (mTLS)';

  @override
  String get clientCertSubject => 'Emne';

  @override
  String clientCertExpires(String date) {
    return 'Utløper $date';
  }

  @override
  String get clientCertReplace => 'Erstatt';

  @override
  String get clientCertAdd => 'Legg til sertifikat';

  @override
  String get clientCertAddHostPrompt =>
      'Hvilket vertsnavn trenger et sertifikat?';

  @override
  String get itemBlockedByParentalControls => 'Dette er ikke tilgjengelig';

  @override
  String get blockedRatingsCeilingHint =>
      'Blokkerer du en aldersgrense, blokkeres også alle som er høyere.';

  @override
  String get blockedRatingsUnrankedSection => 'Blokkerer bare seg selv';

  @override
  String get settingsHomePage => 'Hjemmeside';

  @override
  String get settingsTwentyFourHourClock => '24-timers klokke';

  @override
  String get settingsTwentyFourHourClockSubtitle =>
      'Bruk 24-timers tidsformatering uansett hvor klokken vises';

  @override
  String get settingsDateFormat => 'Datoformat';

  @override
  String get settingsDateFormatDescription =>
      'Velg om kalender- og utgivelsesdatoer skal vises som måned-dag, dag-måned eller standard for språkområdet';

  @override
  String get dateFormatSystem => 'Standard for språkområdet';

  @override
  String get dateFormatMonthDay => 'Måned / dag (nov. 10)';

  @override
  String get dateFormatDayMonth => 'Dag / måned (10. nov.)';

  @override
  String get settingsShowShuffleButtonInNavigation =>
      'Vis tilfeldig rekkefølge-knappen i navigasjonslinjen';

  @override
  String get settingsShowGenresButtonInNavigation =>
      'Vis sjangerknappen i navigasjonslinjen';

  @override
  String get settingsShowFavoritesButtonInNavigation =>
      'Vis favorittknappen i navigasjonslinjen';

  @override
  String get settingsShowLiveTvButtonInNavigation =>
      'Vis knappen for Direkte-TV i navigasjonsfeltet når serveren har et Direkte-TV-bibliotek';

  @override
  String get settingsShowLibrariesButtonInNavigation =>
      'Vis bibliotek-knappen i navigasjonslinjen';

  @override
  String get settingsShowSeerrButtonInNavigation =>
      'Vis Seerr-knappen i navigasjonslinjen';

  @override
  String get settingsAlwaysExpandNavbarLabels =>
      'Vis alltid tekstetiketter i den øverste navigasjonslinjen';

  @override
  String get settingsLibraryVisibilitySubtitle =>
      'Slå av og på hjemmesidens synlighet per bibliotek. Start Moonfin på nytt for at endringer skal tre i kraft.';

  @override
  String get settingsMediaBarAndLocalPreviews =>
      'Media Bar og lokale forhåndsvisninger';

  @override
  String get settingsVisualOverlays => 'Visuelle overlegg';

  @override
  String get settingsSeasonalSurprise => 'Sesongmessig overraskelse';

  @override
  String get useNativeEmulator => 'Nativ emulering';

  @override
  String get useNativeEmulatorSubtitle =>
      'Kjør spill med native kjerner i stedet for nettspilleren EmulatorJS';

  @override
  String get emulatorCores => 'Emulatorkjerner';

  @override
  String get emulatorCoresSubtitle =>
      'Last ned systemer for å kjøre spill nativt';

  @override
  String get emulatorCoresDescription =>
      'Velg hvilke systemer du vil installere. Kjernene leveres av libretro-prosjektet og lar spill kjøre nativt i stedet for i en nettleservisning.';

  @override
  String get emulatorCoreDownloading => 'Laster ned';

  @override
  String get emulatorCoreUnavailable => 'Ikke tilgjengelig for denne enheten';

  @override
  String get emulatorCoreDownloadFailed =>
      'Kunne ikke laste ned kjernen. Sjekk tilkoblingen og prøv igjen.';

  @override
  String emulatorCoreResetSettings(String system) {
    return 'Tilbakestill innstillinger for $system til standard';
  }

  @override
  String get emulatorCoreSettingsReset =>
      'Innstillingene er tilbakestilt til standard.';

  @override
  String get emulatorCoreResetSettingsFailed =>
      'Kunne ikke tilbakestille innstillingene. Sjekk tilkoblingen og prøv igjen.';

  @override
  String get downloadedGames => 'Nedlastede spill';

  @override
  String get downloadedGamesSubtitle =>
      'Frigjør plass som brukes av spillfiler';

  @override
  String get downloadedGamesDescription =>
      'Spill kopieres til denne enheten før de spilles av. Fjern spillene du er ferdig med, for å frigjøre plass. Lagringsfiler beholdes på serveren og slettes ikke.';

  @override
  String get downloadedGamesEmpty =>
      'Ingen spill er lastet ned til denne enheten ennå.';

  @override
  String downloadedGamesTotal(int count, String size) {
    return '$count spill, $size';
  }

  @override
  String get removeAllDownloadedGames => 'Fjern alle';

  @override
  String removeDownloadedGameConfirm(String title) {
    return 'Fjerne $title fra denne enheten? Spillet lastes ned på nytt neste gang du spiller det.';
  }

  @override
  String get removeAllDownloadedGamesConfirm =>
      'Fjerne alle nedlastede spill fra denne enheten? De lastes ned på nytt neste gang du spiller dem.';

  @override
  String get settingsHigh => 'Høy';

  @override
  String get settingsLow => 'Lav';

  @override
  String get settingsCustomPath => 'Egendefinert bane';

  @override
  String get settingsEnterDownloadFolderPath =>
      'Angi banen for nedlastingsmappe';

  @override
  String get settingsConcurrentDownloads => 'Samtidige nedlastinger';

  @override
  String get settingsConcurrentDownloadsDescription =>
      'Maksimalt antall elementer å laste ned samtidig.';

  @override
  String get settingsAppInfo => 'APPINFO';

  @override
  String get settingsReportAnIssue => 'Rapporter et problem';

  @override
  String get settingsReportAnIssueSubtitle => 'Åpne problemsporingen på GitHub';

  @override
  String get settingsJoinDiscord => 'Bli med i Discord';

  @override
  String get settingsJoinDiscordSubtitle => 'Chat med fellesskapet';

  @override
  String get settingsJoinTheDiscord => 'Bli med i Discord';

  @override
  String get settingsSupportMoonfin => 'Støtt Moonfin';

  @override
  String get settingsSupportMoonfinSubtitle => 'Spander en kaffe på utvikleren';

  @override
  String get settingsLegal => 'LOVLIG';

  @override
  String get settingsLicenses => 'Lisenser';

  @override
  String get settingsOpenSourceLicenseNotices =>
      'Lisensmerknader for åpen kildekode';

  @override
  String get settingsPrivacyPolicy => 'Personvernerklæring';

  @override
  String get settingsPrivacyPolicySubtitle =>
      'Hvordan Moonfin håndterer dataene dine';

  @override
  String get settingsCheckForUpdates => 'Se etter oppdateringer';

  @override
  String get settingsCheckForUpdatesSubtitle =>
      'Se etter den siste Moonfin-utgivelsen';

  @override
  String get settingsBoth => 'Både';

  @override
  String get settingsShuffleContentTypeFilter => 'Bland innholdstypefilter';

  @override
  String get settingsAudioPreferencesSubtitle =>
      'Alternativer for lydspor, prosessering og passthrough';

  @override
  String get settingsAutomationAndQueueSubtitle =>
      'Automatisert avspilling og sekvensering';

  @override
  String get settingsSyncplaySubtitle =>
      'Synkroniseringslogikk for gruppeøkter';

  @override
  String get settingsSkipIntrosAndOutros =>
      'Vil du hoppe over introer og outroer?';

  @override
  String settingsMediaSegmentTypeAction(String segment) {
    return '$segment-segmenter';
  }

  @override
  String get settingsMediaSegmentCountdown => 'Nedtelling for mediesegment';

  @override
  String get settingsProgressBar => 'Fremdriftslinje';

  @override
  String get settingsTimer => 'Tidtaker';

  @override
  String get settingsNone => 'Ingen';

  @override
  String get settingsSkipButtonAutoHide => 'Skjul hopp over-knapp automatisk';

  @override
  String get settingsSkipButtonAutoHideDescription =>
      'Skjul knappen for å hoppe over intro og outro automatisk etter noen sekunder.';

  @override
  String get settingsPromptUser => 'Spør bruker';

  @override
  String get settingsSkip => 'Hopp over';

  @override
  String get settingsDoNothing => 'Gjør ingenting';

  @override
  String get settingsMaxBitrateDescription =>
      'Sett tak for strømmingsbithastigheten. Innhold over denne terskelen vil bli omkodet for å passe.';

  @override
  String get settingsMaxResolutionDescription =>
      'Begrens den maksimale oppløsningen spilleren vil be om. Innhold med høyere oppløsning vil bli omkodet ned.';

  @override
  String get settingsPlayerZoomDescription =>
      'Hvordan video skal skaleres for å passe til skjermen.';

  @override
  String get settingsPlaybackEngineAndroidTv => 'Avspillingsmotor (Android TV)';

  @override
  String get settingsPlaybackEngineAndroidTvDescription =>
      'Velg standard avspillingsmotor på Android TV-enheter. Endringer gjelder for neste avspillingsøkt.';

  @override
  String get settingsPlaybackEngineMedia3Recommended => 'Media3 (anbefalt)';

  @override
  String get settingsPlaybackEngineMpvLegacy => 'mpv (eldre)';

  @override
  String get settingsRedetectDisplay => 'Oppdag skjerm på nytt';

  @override
  String get settingsRedetectDisplayDescription =>
      'Spør TV-en på nytt om hvilke HDR-formater den støtter. Bruk dette hvis Dolby Vision- eller HDR10-titler blir transkodet etter at TV-en eller receiveren ble slått på sent.';

  @override
  String get settingsDisplayIsSdr => 'TV-en min støtter ikke HDR';

  @override
  String get settingsDisplayIsSdrDescription =>
      'Slutt å oppgi HDR-støtte for denne skjermen. Bruk dette bare hvis gjenkjenningen stadig rapporterer HDR som TV-en faktisk ikke kan vise.';

  @override
  String settingsDisplayRedetected(String formats) {
    return 'Skjerm oppdaget på nytt: $formats';
  }

  @override
  String get settingsDisplayNoHdrDetected => 'Ingen HDR-formater oppdaget';

  @override
  String get settingsDisplayMarkedSdr => 'Skjerm lagret som SDR';

  @override
  String get settingsDolbyVisionFallback => 'Dolby Vision Reserve';

  @override
  String get settingsDolbyVisionFallbackDescription =>
      'Atferd for Dolby Vision-titler på enheter uten Dolby Vision-dekoding.';

  @override
  String get settingsAskEachTime => 'Spør hver gang';

  @override
  String get settingsPreferHdr10Fallback => 'Foretrekker HDR10 reserve';

  @override
  String get settingsPreferServerTranscode => 'Foretrekk servertranscode';

  @override
  String get settingsDolbyVisionProfile7DirectPlay =>
      'Dolby Vision Profil 7 Direkte spill';

  @override
  String get settingsDolbyVisionProfile7DirectPlayDescription =>
      'Styrer om Dolby Vision-profil 7-strømmer med forbedringslag skal styre avspilling.';

  @override
  String get settingsAutoAftkrtEnabled => 'Auto';

  @override
  String get settingsEnabledOnThisDevice => 'Aktivert';

  @override
  String get settingsDisabledPreferTranscode => 'Av';

  @override
  String get settingsResumeRewindDescription =>
      'Når du fortsetter avspillingen (fra Fortsett å se eller en side med medieelementer), hvor mange sekunder skal du spole tilbake?';

  @override
  String get settingsUnpauseRewindDescription =>
      'Når du fortsetter avspillingen etter å ha trykket på pauseknappen, hvor mange sekunder skal du spole tilbake?';

  @override
  String get settingsSkipBackLengthDescription =>
      'Hvor mange sekunder å hoppe tilbake etter å ha trykket på tilbakespolingsknappen.';

  @override
  String get settingsOneSecond => '1 sekund';

  @override
  String get settingsThreeSeconds => '3 sekunder';

  @override
  String get settingsFortyFiveSeconds => '45 sekunder';

  @override
  String get settingsSixtySeconds => '60 sekunder';

  @override
  String get settingsSkipForwardLengthDescription =>
      'Hvor mange sekunder å hoppe fremover etter å ha trykket på spole fremover-knappen.';

  @override
  String get settingsHideControlsAfter => 'Skjul kontroller etter';

  @override
  String get settingsHideControlsAfterDescription =>
      'Hvor lenge avspillingskontrollene blir værende på skjermen etter siste knappetrykk, berøring eller musebevegelse.';

  @override
  String get settingsHdrControlsDimming => 'Demp kontroller i HDR';

  @override
  String get settingsHdrControlsDimmingDescription =>
      'Hvitt ser mye lysere ut ved siden av HDR-video, så avspillingskontrollene dempes med så mye under avspilling.';

  @override
  String get settingsBitstreamAc3ToExternalDecoder =>
      'Bitstream AC3 til ekstern dekoder';

  @override
  String get settingsCinemaMode => 'Kinomodus';

  @override
  String get settingsCinemaModeSubtitle =>
      'Spill trailere/prerolls før en hovedfunksjon';

  @override
  String get settingsCinemaModeEpisodes => 'Kinomodus for episoder';

  @override
  String get settingsCinemaModeEpisodesSubtitle =>
      'Spill også av forfilmer før TV-episoder';

  @override
  String get settingsNextUpDisplayDescription =>
      'Utvidet viser et fullstendig kort med episodegrafikk og beskrivelse. Minimal viser et kompakt nedtellingsoverlegg. Deaktivert skjuler ledeteksten helt.';

  @override
  String get settingsShort => 'Kort';

  @override
  String get settingsLong => 'Lang';

  @override
  String get settingsVeryLong => 'Veldig lang';

  @override
  String get settingsVideoStartDelay => 'Videostartforsinkelse';

  @override
  String settingsMillisecondsValue(int value) {
    return '$value ms';
  }

  @override
  String get settingsLiveTvDirect => 'Direkte TV direkte';

  @override
  String get settingsLiveTvDirectSubtitle =>
      'Aktiver direkteavspilling for direktesendt TV';

  @override
  String get settingsOpenGroups => 'Åpne grupper';

  @override
  String get settingsOpenGroupsSubtitle =>
      'Opprett, bli med i eller administrer SyncPlay-grupper';

  @override
  String get settingsSyncplayEnabled => 'SyncPlay aktivert';

  @override
  String get settingsSyncplayEnabledSubtitle =>
      'Aktiver gruppevisningsfunksjoner';

  @override
  String get settingsSyncplayButton => 'SyncPlay-knapp';

  @override
  String get settingsSyncplayButtonSubtitle =>
      'Vis SyncPlay-knappen på navigasjonslinjen';

  @override
  String get settingsSyncplayAdvancedCorrection => 'Avansert korrigering';

  @override
  String get settingsSyncplayAdvancedCorrectionSubtitle =>
      'Aktiver finkornet synkroniseringslogikk';

  @override
  String get settingsSyncplaySyncCorrection => 'Synkroniseringskorreksjon';

  @override
  String get settingsSyncplaySyncCorrectionSubtitle =>
      'Juster avspillingen automatisk for å forbli synkronisert';

  @override
  String get settingsSyncplaySpeedToSync => 'Hastighet til synkronisering';

  @override
  String get settingsSyncplaySpeedToSyncSubtitle =>
      'Bruk avspillingshastighetsjustering for å synkronisere';

  @override
  String get settingsSyncplaySkipToSync => 'Hopp til synkronisering';

  @override
  String get settingsSyncplaySkipToSyncSubtitle =>
      'Bruk søker for å synkronisere';

  @override
  String get settingsSyncplayMinimumSpeedDelay =>
      'Minimum hastighetsforsinkelse';

  @override
  String get settingsSyncplayMaximumSpeedDelay =>
      'Maksimal hastighetsforsinkelse';

  @override
  String get settingsSyncplaySpeedDuration => 'Hastighet Varighet';

  @override
  String get settingsSyncplayMinimumSkipDelay => 'Minimum hoppforsinkelse';

  @override
  String get settingsSyncplayExtraOffset => 'SyncPlay Ekstra forskyvning';

  @override
  String get onNow => 'På nå';

  @override
  String get collections => 'Samlinger';

  @override
  String get lastPlayed => 'Sist spilt';

  @override
  String libraryNameWithServer(String libraryName, String serverName) {
    return '$libraryName ($serverName)';
  }

  @override
  String latestLibraryName(String libraryName) {
    return 'Nylig lagt til i $libraryName';
  }

  @override
  String recentlyReleasedLibraryName(String libraryName) {
    return 'Nylig utgitt i $libraryName';
  }

  @override
  String get autoplayNextEpisode => 'Spill av neste episode automatisk';

  @override
  String get autoplayNextEpisodeSubtitle =>
      'Spill av neste episode automatisk når den er tilgjengelig.';

  @override
  String get skipSilenceTitle => 'Hopp over stillhet';

  @override
  String get skipSilenceSubtitle =>
      'Hopp automatisk over stille lydsegmenter når strømmen støtter det.';

  @override
  String get allowExternalAudioEffectsTitle => 'Tillat eksterne lydeffekter';

  @override
  String get allowExternalAudioEffectsSubtitle =>
      'La equalizer- og effektapper (f.eks. Wavelet) koble seg til Media3-avspillingsøkter.';

  @override
  String get disableTunnelingTitle => 'Deaktiver tunnelering';

  @override
  String get disableTunnelingSubtitle =>
      'Tving avspilling uten tunnelering. Nyttig på enheter med lyd-/videobrudd ved tunnelering.';

  @override
  String get enableTunnelingTitle => 'Aktiver tunnelering';

  @override
  String get enableTunnelingSubtitle =>
      'Avansert. Ruter lyd og video gjennom en koblet maskinvarebane. Av som standard fordi det gir lyd-/videobrudd på enkelte enheter.';

  @override
  String get mapDolbyVisionP7Title => 'Tilordne Dolby Vision-profil 7 til HEVC';

  @override
  String get mapDolbyVisionP7Subtitle =>
      'Spill av Dolby Vision profil 7-strømmer som HDR10-kompatibel HEVC på enheter uten DV-støtte.';

  @override
  String get stripDolbyVisionHdr10PlusTitle =>
      'Spill av Dolby Vision med HDR10+ som HDR10+';

  @override
  String get stripDolbyVisionHdr10PlusSubtitle =>
      'Fjern Dolby Vision-laget fra videoer som også har HDR10+. Slå på dette hvis slike videoer spilles av med lyd, men svart skjerm.';

  @override
  String get subtitlesUseEmbeddedStyles => 'Bruk innebygde undertekststiler';

  @override
  String get subtitlesUseEmbeddedStylesSubtitle =>
      'Bruk farger, skrifter og plassering som er innebygd i undertekstsporet. Deaktiver for å bruke dine egne stilinnstillinger i stedet.';

  @override
  String get subtitlesUseEmbeddedFontSizes =>
      'Bruk innebygde skriftstørrelser for undertekster';

  @override
  String get subtitlesUseEmbeddedFontSizesSubtitle =>
      'Bruk hint om skriftstørrelse som er innebygd i undertekstsporet. Deaktiver for å bruke undertekststørrelsen fra stilinnstillingene dine.';

  @override
  String get showMediaDetailsOnLibraryPage => 'Vis mediedetaljer';

  @override
  String get showMediaDetailsOnLibraryPageDescription =>
      'Vis detaljer om det valgte elementet øverst på bibliotekssidene.';

  @override
  String get libraryCardTitles => 'Titler under plakater';

  @override
  String get libraryCardTitlesDescription =>
      'Vis tittel og detaljer for hvert element under bildet i bibliotekrutenettet.';

  @override
  String get useDetailedSubHeadings => 'Bruk detaljerte underoverskrifter';

  @override
  String get useDetailedSubHeadingsDescription =>
      'Vis en detaljert eller minimal underrad på bibliotekssidene.';

  @override
  String get savedThemesDeleteDialogTitle =>
      'Vil du slette det lagrede temaet?';

  @override
  String savedThemesDeleteDialogMessage(String themeName) {
    return 'Vil du fjerne «$themeName» fra bufferen på denne enheten?';
  }

  @override
  String get themeStore => 'Temabutikk';

  @override
  String get themeStoreSubtitle =>
      'Bla gjennom og lagre temaer fra fellesskapet';

  @override
  String get themeStoreDescription =>
      'Lagre et tema for å bruke det som de andre lagrede temaene dine.';

  @override
  String get themeStoreEmpty => 'Ingen temaer er tilgjengelige akkurat nå.';

  @override
  String get themeStoreLoadFailed =>
      'Kunne ikke laste inn Temabutikken. Sjekk tilkoblingen og prøv igjen.';

  @override
  String get themeStoreSave => 'Lagre';

  @override
  String get themeStoreSaveAndApply => 'Lagre og bruk';

  @override
  String get themeStoreSaved => 'Lagret';

  @override
  String get themeStoreInvalidMessage => 'Dette temaet kunne ikke lastes inn.';

  @override
  String get themeStoreNetworkErrorMessage =>
      'Kunne ikke laste ned dette temaet. Sjekk tilkoblingen din og prøv på nytt.';

  @override
  String themeStoreSavedMessage(String themeName) {
    return 'Lagret «$themeName».';
  }

  @override
  String savedThemesDeletedMessage(String themeName) {
    return 'Slettet «$themeName» fra denne enheten.';
  }

  @override
  String savedThemesDeleteFailedMessage(String themeName) {
    return 'Kunne ikke slette «$themeName».';
  }

  @override
  String get savedThemesTitle => 'Lagrede temaer';

  @override
  String get savedThemesEmpty =>
      'Fant ingen lagrede temaer for denne serveren.';

  @override
  String get savedThemesListDescription =>
      'Temaer fra serveren din og temaene du har lagret fra Temabutikken. Bare temaer fra Temabutikken kan slettes her.';

  @override
  String savedThemesCurrentThemeId(String themeId) {
    return '$themeId • Aktiv nå';
  }

  @override
  String get savedThemesDeleteTooltip => 'Slett lagret tema';

  @override
  String get savedThemesManageSubtitle =>
      'Administrer nedlastede tilleggstemaer på denne enheten';

  @override
  String get themePreview => 'Forhåndsvisning';

  @override
  String get themePreviewKeep => 'Beholde';

  @override
  String get themePreviewRevert => 'Tilbakestill';

  @override
  String themeLayoutPromptTitle(String themeName) {
    return '$themeName har sitt eget oppsett';
  }

  @override
  String themeLayoutPromptMessage(String settings) {
    return 'Vil du bruke oppsettet på denne enheten også? Det endrer: $settings.';
  }

  @override
  String get themeLayoutUse => 'Bruk temaets oppsett';

  @override
  String get themeLayoutKeepMine => 'Behold mine';

  @override
  String get themeLayoutRestore => 'Gjenopprett forrige oppsett';

  @override
  String get themeLayoutScreens => 'Oppsett for detaljside';

  @override
  String get themeLayoutMediaBar => 'Oppsett for medielinje';

  @override
  String get themeScreenLayouts => 'Bruk temaets oppsett';

  @override
  String themeMediaBarLayoutSubtitle(String themeName) {
    return '$themeName setter opp medielinjen på sin egen måte i stedet for modusen over';
  }

  @override
  String themeScreenLayoutsSubtitle(String themeName) {
    return '$themeName setter opp denne siden på sin egen måte i stedet for stilen over';
  }

  @override
  String get themeEditor => 'Temaredigering';

  @override
  String get themeEditorSubtitle =>
      'Åpne temaredigering for Moonfin i nettleseren';

  @override
  String get homeScreen => 'Startskjerm';

  @override
  String get bottomBar => 'Bunnlinje';

  @override
  String get homeRowsStyleClassic => 'Klassisk';

  @override
  String get homeRowsStyleModern => 'Moderne';

  @override
  String get homeRowsStyleCarousel => 'Karusell';

  @override
  String get homeRowsSection => 'Hjem-rader';

  @override
  String get rowsType => 'Rows Type';

  @override
  String get rowsTypeDescription =>
      'Klassisk beholder bildetype og infooverlegg per rad. Moderne bruker rader fra portrett til bakgrunnsbilde.';

  @override
  String get modernCardsOnMyMediaRow => 'Moderne kort i raden Mine medier';

  @override
  String get modernCardsOnMyMediaRowDescription =>
      'Vis tilpassbare plakater som utvides ved fokus. Deaktiver for alltid å vise liggende miniatyrbilde.';

  @override
  String get homeRowsAllRows => 'Alle rader';

  @override
  String get homeRowsAllRowsTypeDescription =>
      'Rader satt til «Følg alle rader» bruker dette';

  @override
  String get homeRowsAllRowsImageTypeDescription =>
      'Kortbilde for rader satt til «Følg alle rader»';

  @override
  String get homeRowTypeCarouselDescription => 'Detaljpanel under raden';

  @override
  String get homeRowTypeModernDescription => 'Kort infolinje under kortet';

  @override
  String get homeRowTypeClassicDescription =>
      'Velg en bildetype, detaljer øverst på Hjem';

  @override
  String get homeRowTypeClassicPlainDescription =>
      'Kortene beholder formen, ingen detaljer';

  @override
  String get homeRowFollowAllRows => 'Følg alle rader';

  @override
  String homeRowFollowAllRowsNow(String type) {
    return '$type akkurat nå';
  }

  @override
  String homeRowFollowAllRowsLine(String type) {
    return 'Følg alle rader ($type)';
  }

  @override
  String get homeRowDetailsOn => 'Detaljer på';

  @override
  String get homeRowDetailsOff => 'Detaljer av';

  @override
  String get homeRowDetailsCarouselDescription =>
      'Vis detaljer for det markerte elementet i panelet under raden';

  @override
  String get homeRowDetailsModernDescription =>
      'Vis vurderinger og oversikt for det markerte elementet under kortet';

  @override
  String get homeRowDetailsClassicDescription =>
      'Vis detaljer for det markerte elementet øverst på Hjem';

  @override
  String get homeRowImageTypeDescription => 'Kortbilde for denne raden';

  @override
  String get homeRowOptions => 'Alternativer';

  @override
  String get homeRowShowOnHome => 'Vis på Hjem';

  @override
  String get homeRowMusicNote =>
      'Musikkrader beholder kvadratiske omslag og viser aldri detaljer, så Karusell, Bildetype og Detaljer tilbys ikke her.';

  @override
  String get homeRowMyMediaNote =>
      'Mine medier beholder biblioteksflisene sine og viser aldri detaljer, så Karusell, Bildetype og Detaljer tilbys ikke her.';

  @override
  String get homeRowMergedNextUpNote =>
      'Slått sammen med Fortsett å se, som styrer utseendet til denne raden.';

  @override
  String get sortOrder => 'Sorteringsrekkefølge';

  @override
  String get ascending => 'Stigende';

  @override
  String get descending => 'Synkende';

  @override
  String get displayFavoritesRows => 'Vis favorittrader';

  @override
  String get displayFavoritesRowsSubtitle =>
      'Vis rader med favorittfilmer, -serier og andre favoritter i Hjem-seksjonene.';

  @override
  String get favoritesRowSorting => 'Sortering av favorittrader';

  @override
  String get favoritesRowSortingDescription =>
      'Sorter favorittrader etter lagt til-dato, utgivelsesdato, alfabetisk og mer.';

  @override
  String get favoritesRowSortOrderDescription =>
      'Sorter favorittrader i stigende eller synkende rekkefølge.';

  @override
  String get displayCollectionsRows => 'Vis samlingsrader';

  @override
  String get displayCollectionsRowsSubtitle =>
      'Vis samlingsrader i Hjem-seksjonene.';

  @override
  String get collectionsRowSorting => 'Sortering av samlingsrader';

  @override
  String get collectionsRowSortingDescription =>
      'Sorter samlingsrader etter lagt til-dato, utgivelsesdato, alfabetisk og mer.';

  @override
  String get collectionsRowSortOrderDescription =>
      'Sorter samlingsrader i stigende eller synkende rekkefølge.';

  @override
  String get collectionsRowShowEpisodes => 'Vis enkeltepisoder';

  @override
  String get collectionsRowShowEpisodesSubtitle =>
      'Utvid TV-serier for å vise hver episode hver for seg.';

  @override
  String get displayGenresRows => 'Vis sjangerrader';

  @override
  String get displayGenresRowsSubtitle => 'Vis sjangerrader i Hjem-seksjonene.';

  @override
  String get genresRowSorting => 'Sortering av sjangerrader';

  @override
  String get genresRowSortingDescription =>
      'Sorter sjangerrader etter lagt til-dato, utgivelsesdato, alfabetisk og mer.';

  @override
  String get genresRowSortOrderDescription =>
      'Sorter sjangerrader i stigende eller synkende rekkefølge.';

  @override
  String get genresRowItems => 'Elementer i sjangerrader';

  @override
  String get genresRowItemsDescription =>
      'Vis filmer, serier eller begge deler i sjangerrader.';

  @override
  String get displayStudiosRows => 'Vis studiorad';

  @override
  String get displayStudiosRowsSubtitle => 'Vis Studio-rad i Hjem-seksjoner.';

  @override
  String get sinceYouWatched => 'Siden du så';

  @override
  String get sinceYouWatchedRowTitle => 'Fordi du så';

  @override
  String sinceYouWatchedItemRowTitle(String title) {
    return 'Siden du så «$title»';
  }

  @override
  String sinceYouWatchedRowNumber(int number) {
    return 'Rad $number for «Siden du så»';
  }

  @override
  String get displaySinceYouWatchedRows => 'Vis «Siden du så»-rader';

  @override
  String get displaySinceYouWatchedRowsSubtitle =>
      'Vis og tilpass «Siden du så»-rader i Hjem-seksjoner.';

  @override
  String get sinceYouWatchedSource => 'Anbefalingskilde';

  @override
  String get sinceYouWatchedSourceDescription =>
      'Velg anbefalingskilde («Moonfin anbefaler» med egen lokal algoritme, «Serveren anbefaler» fra medieserveren din eller TMDbs likhetsmål. Merk: Nettbaserte anbefalinger krever Seerr-integrasjon).';

  @override
  String get sinceYouWatchedSourceLocal => 'Moonfin anbefaler';

  @override
  String get sinceYouWatchedSourceServer => 'Serveren anbefaler';

  @override
  String get sinceYouWatchedSourceOnline => 'TMDb-likhet';

  @override
  String get sinceYouWatchedSourceType => 'Kildetype';

  @override
  String get sinceYouWatchedSourceTypeDescription =>
      'Velg hvilken type elementer som skal anbefales';

  @override
  String get sinceYouWatchedSourceItem => 'Kildeelement';

  @override
  String get sinceYouWatchedSourceItemDescription =>
      'Velg hvilket kildeelement anbefalingene skal baseres på';

  @override
  String get sinceYouWatchedRecentlyWatched => 'Nylig sett';

  @override
  String get sinceYouWatchedNumRows => 'Antall rader som skal legges til';

  @override
  String get sinceYouWatchedNumRowsDescription =>
      'Velg hvor mange «Siden du så»-rader som skal vises (1-5)';

  @override
  String get sinceYouWatchedIncludeWatched => 'Inkluder tidligere sett';

  @override
  String get sinceYouWatchedIncludeWatchedSubtitle =>
      'Inkluder sette elementer i anbefalinger';

  @override
  String get studiosRowSorting => 'Sortering av Studio-rad';

  @override
  String get studiosRowSortingDescription =>
      'Studiorad etter navn, nylig lagt til og mer.';

  @override
  String get studiosRowSortOrderDescription =>
      'Velg stigende eller synkende sortering.';

  @override
  String get selectStudiosToInclude => 'Velg studioer som skal inkluderes';

  @override
  String get selectStudiosToIncludeDescription =>
      'Velg hvilke studioer som skal inkluderes i raden på Hjem.';

  @override
  String get selectAllStudios => 'Velg alle';

  @override
  String get deselectAllStudios => 'Fjern alle valg';

  @override
  String get tvStudiosFilter => 'TV-studioer';

  @override
  String get movieStudiosFilter => 'Filmstudioer';

  @override
  String get selectedStudiosFilter => 'Valgte studioer';

  @override
  String get unselectedStudiosFilter => 'Ikke-valgte studioer';

  @override
  String get filtersHeader => 'Filtre';

  @override
  String get showHeader => 'Vis';

  @override
  String get displayPlaylistsRows => 'Vis spillelisterader';

  @override
  String get displayPlaylistsRowsSubtitle =>
      'Vis spillelisterader i Hjem-seksjonene.';

  @override
  String get playlistsRowSorting => 'Sortering av spillelisterader';

  @override
  String get playlistsRowSortingDescription =>
      'Sorter spillelisterader etter lagt til-dato, utgivelsesdato, alfabetisk og mer.';

  @override
  String get playlistsRowSortOrderDescription =>
      'Sorter spillelisterader i stigende eller synkende rekkefølge.';

  @override
  String get playlistsRowShowEpisodes => 'Vis enkeltepisoder';

  @override
  String get playlistsRowShowEpisodesSubtitle =>
      'Utvid TV-serier for å vise hver episode hver for seg.';

  @override
  String get displayAudioRows => 'Vis lydrader';

  @override
  String get displayAudioRowsSubtitle => 'Vis lydrader i Hjem-seksjonene.';

  @override
  String get audioRowsSorting => 'Sortering av lydrader';

  @override
  String get audioRowsSortingDescription =>
      'Sorter lydrader etter lagt til-dato, utgivelsesdato, alfabetisk og mer.';

  @override
  String get audioRowsSortOrderDescription =>
      'Sorter lydrader i stigende eller synkende rekkefølge.';

  @override
  String get sorting => 'Sortering';

  @override
  String get imdbRowsSorting => 'Sortering av IMDb-rader';

  @override
  String get imdbRowsSortingDescription =>
      'Sorter IMDb-rader etter navn, utgivelsesdato, vurdering og mer.';

  @override
  String get imdbRowsSortOrderDescription =>
      'Sorter IMDb-rader i stigende eller synkende rekkefølge.';

  @override
  String get tmdbRowsSorting => 'Sortering av TMDB-rader';

  @override
  String get tmdbRowsSortingDescription =>
      'Sorter TMDB-rader etter navn, utgivelsesdato, vurdering og mer.';

  @override
  String get tmdbRowsSortOrderDescription =>
      'Sorter TMDB-rader i stigende eller synkende rekkefølge.';

  @override
  String get seerrRowsSorting => 'Sortering av Seerr-rader';

  @override
  String get seerrRowsSortingDescription =>
      'Sorter Seerr-rader etter navn, utgivelsesdato, vurdering og mer.';

  @override
  String get seerrRowsSortOrderDescription =>
      'Sorter Seerr-rader i stigende eller synkende rekkefølge.';

  @override
  String get externalRowSortDefault => 'Standard (listerekkefølge)';

  @override
  String get externalRowSortName => 'Navn';

  @override
  String get externalRowSortReleaseDate => 'Utgivelsesdato';

  @override
  String get externalRowSortRating => 'Vurdering';

  @override
  String get externalRowSortPopularity => 'Popularitet';

  @override
  String get externalRowSortShuffle => 'Tilfeldig';

  @override
  String get audioPlaylists => 'Lydspillelister';

  @override
  String get appearance => 'Utseende';

  @override
  String get layout => 'Layout';

  @override
  String get theme => 'Tema';

  @override
  String get keyboard => 'Tastatur';

  @override
  String get navButtons => 'Knapper';

  @override
  String get rendering => 'Gjengivelse';

  @override
  String get mpvConfiguration => 'MPV-konfigurasjon';

  @override
  String get cardSize => 'Card Size';

  @override
  String get externalPlayerApp => 'Ekstern spillerapp';

  @override
  String get externalPlayerAppDescription =>
      'Angi en ekstern spiller for å aktivere avspilling ved langt trykk';

  @override
  String get externalPlayerAskEachTimeSubtitle =>
      'Vis appvelgeren når avspillingen starter.';

  @override
  String get loadingInstalledPlayers => 'Laster inn installerte spillere...';

  @override
  String get connection => 'Tilkobling';

  @override
  String get locallyDecodedCodecs => 'Lokalt dekodede kodeker';

  @override
  String get transcodeTargetCodecs => 'Målkodeker for transkoding';

  @override
  String get passthrough => 'Passthrough';

  @override
  String get supportedOnThisDevice => 'Støttes på denne enheten';

  @override
  String get notSupportedOnThisDevice => 'Støttes ikke på denne enheten';

  @override
  String get mediaPlayerBehavior => 'Virkemåte for mediespiller';

  @override
  String get playbackEnhancements => 'Avspillingsforbedringer';

  @override
  String get alwaysOn => 'Alltid på.';

  @override
  String get replaceSkipOutroWithNextUpDisplay =>
      'Erstatt Hopp over outro med Neste opp-visning';

  @override
  String get replaceSkipOutroWithNextUpDisplaySubtitle =>
      'Vis Neste opp-overlegget i stedet for Hopp over outro-knappen.';

  @override
  String get playerRouting => 'Spillerruting';

  @override
  String get preferSoftwareDecoders => 'Foretrekk programvaredekodere';

  @override
  String get preferSoftwareDecodersSubtitle =>
      'Bruk FFmpeg (lyd) og libgav1 (AV1) før maskinvaredekodere. Deaktiver hvis HDMI-lydpassthrough slutter å virke.';

  @override
  String get hevcSoftwareDirectPlay =>
      'Direkteavspilling av HEVC (programvaredekoding)';

  @override
  String get hevcSoftwareDirectPlaySubtitle =>
      'Spill av HEVC opptil 1080p fra originalfilen i stedet for å be serveren transkode den. Denne Apple TV-en dekoder formatet i programvare, så tunge 10-bitsfiler eller filer med høy bitrate kan hakke.';

  @override
  String get av1SoftwareUhdDirectPlay =>
      'Direkteavspilling av 4K AV1 (programvaredekoding)';

  @override
  String get av1SoftwareUhdDirectPlaySubtitle =>
      'Spill av AV1 over 1080p, inkludert HDR10, fra originalfilen i stedet for å be serveren transkode den. Denne enheten dekoder AV1 i programvare, så tunge 4K-filer eller filer med høy bitrate kan hakke.';

  @override
  String get cadenceSlowdown => 'Jevn 24 fps på 60 Hz-TV';

  @override
  String get cadenceSlowdownSubtitle =>
      'Når Tilpass bildefrekvens er av, spilles 24 fps-video 0,1 % saktere slik at den passer TV-en uten tapte bilderuter. Brukes ikke når lyd sendes med gjennomslipp til en receiver.';

  @override
  String get upscaleLowResolutionVideo => 'Oppskaler video under 1080p';

  @override
  String get upscaleLowResolutionVideoSubtitle =>
      'Gjør SD- og 720p-video skarpere slik at den passer skjermen din. Krever iOS, tvOS eller macOS 26 og bruker mer strøm. HDR og Dolby Vision spilles av som vanlig.';

  @override
  String get upscaleFullHdVideo => 'Oppskaler 1080p-video';

  @override
  String get upscaleFullHdVideoSubtitle =>
      'Gjør 1080p-video skarpere på skjermer over 1080p, som en 4K-TV. Krever iOS, tvOS eller macOS 26 og bruker mer strøm. På Apple TV spilles Dolby Atmos i Dolby Digital Plus av som vanlig surroundlyd.';

  @override
  String get upscaleAnimationLineArt => 'Oppskaler anime med strektegning';

  @override
  String get upscaleAnimationLineArtSubtitle =>
      'Bruker en oppskalerer laget for tegnet animasjon på animerte serier og alt i sjangeren Anime, opptil 1080p. Krever iOS, tvOS eller macOS 26 og bruker mer strøm.';

  @override
  String get hdrToneMapping => 'HDR-tonemapping';

  @override
  String get hdrToneMappingDescription =>
      'Angi skjermens topplysstyrke, så blir HDR10-titler som er mastret lysere, tonemappet til denne verdien i Moonfin i stedet for av skjermen. Krever tvOS eller macOS 26. Dolby Vision og HDR10+ spilles av som vanlig. På Apple TV spilles Dolby Atmos i Dolby Digital Plus av som vanlig surroundlyd.';

  @override
  String get binauralHeadphones => 'Binaural lyd for hodetelefoner';

  @override
  String get binauralHeadphonesSubtitle =>
      'Spiller av 5.1- og 7.1-lyd som 3D-stereo, slik at surroundlyd oppleves rundt deg. Brukes bare når hodetelefoner er koblet til.';

  @override
  String get atmosSpeakerLayout => 'Høyttaleroppsett for Atmos';

  @override
  String get atmosSpeakerLayoutDescription =>
      'Beholder Dolby Atmos på videoer som Apple TV dekoder selv, for eksempel AV1. Velg høyttaleroppsettet til receiveren eller lydplanken din, eller la innstillingen være av hvis den ikke støtter Atmos.';

  @override
  String get loudnessTarget => 'Målnivå for lydstyrke';

  @override
  String get loudnessTargetDescription =>
      'Hever filmer og serier med lav lydmiks til en jevn lydstyrke. Ingenting dempes. Når dette er på, spilles Atmos av som vanlig surroundlyd, og gjennomslipp er slått av.';

  @override
  String get loudnessTargetStandard => 'Standard (-24 LUFS)';

  @override
  String get loudnessTargetLoud => 'Høy (-16 LUFS)';

  @override
  String get bufferAhead => 'Forhåndsbufring';

  @override
  String get bufferAheadDescription =>
      'Hvor langt frem en video lastes inn mens den spilles av. Mer hjelper på svak tilkobling, men bruker mer lagringsplass. Direkte-TV og transkodede videoer påvirkes ikke.';

  @override
  String get bufferAheadWholeVideo => 'Hele videoen';

  @override
  String get cadenceTipTitle => 'Slå på Tilpass bildefrekvens';

  @override
  String get cadenceTipMessage =>
      'Denne videoen kan ikke spilles av jevnt med TV-ens gjeldende oppdateringsfrekvens. På Apple TV åpner du Innstillinger > Video og lyd > Tilpass innhold og slår på Tilpass bildefrekvens.';

  @override
  String get cadenceTipSlowdownHint =>
      'Eller slå på Jevn 24 fps på 60 Hz-TV i Moonfin under Avspilling > Kvalitet og dekoding.';

  @override
  String get useExternalPlayer => 'Use external player';

  @override
  String get useExternalPlayerSubtitle =>
      'Åpne videoavspilling i den valgte eksterne appen på Android TV.';

  @override
  String get externalPlayerLiveTvOnly => 'Bare direkte-TV';

  @override
  String get externalPlayerLiveTvOnlySubtitle =>
      'Bruk den eksterne spilleren for direkte-TV, og behold alt annet i den innebygde spilleren.';

  @override
  String get automaticQueuing => 'Automatisk køing';

  @override
  String get preferSdhSubtitles => 'Foretrekk SDH-undertekster';

  @override
  String get preferSdhSubtitlesSubtitle =>
      'Prioriter SDH-/CC-undertekstspor ved automatisk valg.';

  @override
  String get preferTextSubtitles => 'Foretrekk tekstbaserte undertekster';

  @override
  String get preferTextSubtitlesSubtitle =>
      'Prioriter tekstbaserte undertekster (SRT, VTT) fremfor bildebaserte formater (PGS, VobSub).';

  @override
  String get preferExternalSubtitles => 'Foretrekk eksterne undertekster';

  @override
  String get preferExternalSubtitlesSubtitle =>
      'Prioriter eksterne undertekstfiler fremfor innebygde spor.';

  @override
  String get rewindSubtitles => 'Undertekster ved kort tilbakespoling';

  @override
  String get rewindSubtitlesDescription =>
      'Når undertekster er slått av, vises de hvis du spoler opptil 30 sekunder tilbake, til avspillingen er tilbake der du var.';

  @override
  String get quickSubtitleToggle => 'Hurtigbryter for undertekster';

  @override
  String get quickSubtitleToggleDescriptionTv =>
      'Trykk opp mens kontrollene er skjult, eller trykk kort på CC-knappen på fjernkontrollen for å slå undertekster av og på. Hold CC inne for å velge et spor.';

  @override
  String get quickSubtitleToggleDescriptionMobile =>
      'Trykk på undertekstknappen for å slå undertekster av og på. Hold den inne for å velge et spor.';

  @override
  String get quickSubtitleToggleDescriptionDesktop =>
      'Trykk C eller klikk på undertekstknappen for å slå undertekster av og på. Hold knappen inne for å velge et spor.';

  @override
  String get quickSubtitleToggleToast => 'Varsel for undertekstbryter';

  @override
  String get quickSubtitleToggleToastDescription =>
      'Vis et kort varsel når undertekster slås av eller på med hurtigbryteren.';

  @override
  String get playerSubtitlesOff => 'Undertekster: Av';

  @override
  String playerSubtitlesOn(String track) {
    return 'Undertekster: $track';
  }

  @override
  String get playerNoSubtitlesAvailable => 'Ingen undertekster tilgjengelig';

  @override
  String get webDiagnostics => 'Nettdiagnostikk';

  @override
  String get webDiagnosticsTitle => 'Moonfin nettdiagnostikk';

  @override
  String get webDiagnosticsIntro =>
      'Bruk denne siden til å diagnostisere tilkoblingsproblemer i nettleseren (CORS, blandet innhold og oppdagelsesinnstillinger).';

  @override
  String get webDiagnosticsDetectedMixedContentFailure =>
      'Oppdaget feil med blandet innhold';

  @override
  String get webDiagnosticsDetectedCorsPreflightFailure =>
      'Oppdaget CORS-/preflight-feil';

  @override
  String get webDiagnosticsMixedContentFailureBody =>
      'Moonfin oppdaget en HTTPS-side som prøver å kalle en HTTP-server-URL. Nettlesere blokkerer denne forespørselen før den når serveren din.';

  @override
  String get webDiagnosticsCorsFailureBody =>
      'Moonfin oppdaget en forespørselsfeil på nettlesernivå som vanligvis skyldes manglende CORS- eller preflight-hoder på medieserveren.';

  @override
  String webDiagnosticsTargetUrl(String url) {
    return 'Mål-URL: $url';
  }

  @override
  String webDiagnosticsDetail(String detail) {
    return 'Detalj: $detail';
  }

  @override
  String get webDiagnosticsCurrentRuntimeContext =>
      'Gjeldende kjøretidskontekst';

  @override
  String get webDiagnosticsOrigin => 'Origin';

  @override
  String get webDiagnosticsScheme => 'Protokoll';

  @override
  String get webDiagnosticsPluginMode => 'Tilleggsmodus';

  @override
  String get webDiagnosticsWebRtcScan => 'WebRTC-skanning';

  @override
  String get webDiagnosticsForcedServerUrl => 'Tvunget server-URL';

  @override
  String get webDiagnosticsDefaultServerUrl => 'Standard server-URL';

  @override
  String get webDiagnosticsDiscoveryProxyUrl => 'URL for oppdagelsesproxy';

  @override
  String get notConfigured => 'ikke konfigurert';

  @override
  String get webDiagnosticsMixedContent => 'Blandet innhold';

  @override
  String get webDiagnosticsMixedContentDetected =>
      'Denne siden lastes over HTTPS, men én eller flere konfigurerte URL-er bruker HTTP. Nettlesere blokkerer HTTPS-sider fra å kalle HTTP-API-er.';

  @override
  String get webDiagnosticsMixedContentFix =>
      'Løsning: server medieserveren eller proxy-endepunktet via HTTPS, eller last Moonfin over HTTP bare på klarerte lokale nettverk.';

  @override
  String get webDiagnosticsNoMixedContentDetected =>
      'Ingen åpenbar konfigurasjon med blandet innhold ble oppdaget ut fra gjeldende kjøretidsinnstillinger.';

  @override
  String get webDiagnosticsCorsChecklist => 'CORS-sjekkliste';

  @override
  String get webDiagnosticsCorsChecklistItem1 =>
      '• Tillat nettleserens origin i Access-Control-Allow-Origin.';

  @override
  String get webDiagnosticsCorsChecklistItem2 =>
      '• Inkluder Authorization, X-Emby-Authorization og X-Emby-Token i Access-Control-Allow-Headers.';

  @override
  String get webDiagnosticsCorsChecklistItem3 =>
      '• Eksponer Content-Range og Accept-Ranges for strømming og spoling.';

  @override
  String get webDiagnosticsCorsChecklistItem4 =>
      '• Returner 204 på OPTIONS-preflight-forespørsler.';

  @override
  String get webDiagnosticsHeaderSnippetTitle =>
      'Eksempel på header-utdrag (nginx-stil)';

  @override
  String get note => 'Merk';

  @override
  String get webDiagnosticsNonWebNote =>
      'Denne diagnostikkruten er ment for nettbygg. Hvis du ser dette på en annen plattform, gjelder kanskje ikke disse kontrollene.';

  @override
  String get backToServerSelect => 'Tilbake til servervalg';

  @override
  String get signOutAllUsers => 'Logg av alle brukere';

  @override
  String get voiceSearchPermissionPermanentlyDenied =>
      'Mikrofontillatelsen er permanent avslått. Aktiver den i systeminnstillingene.';

  @override
  String get voiceSearchPermissionRequired =>
      'Mikrofontillatelse kreves for talesøk.';

  @override
  String get voiceSearchNoMatch => 'Fikk ikke med meg det. Prøv igjen.';

  @override
  String get voiceSearchNoSpeechDetected => 'Ingen tale ble oppdaget.';

  @override
  String get voiceSearchMicrophoneError => 'Mikrofonfeil.';

  @override
  String get voiceSearchNeedsInternet => 'Talesøk krever internett.';

  @override
  String get voiceSearchServiceBusy => 'Taletjenesten er opptatt. Prøv igjen.';

  @override
  String get microphonePermissionPermanentlyDenied =>
      'Mikrofontillatelsen er permanent avslått.';

  @override
  String get microphonePermissionDenied => 'Mikrofontillatelsen er avslått.';

  @override
  String get speechRecognitionUnavailable =>
      'Talegjenkjenning er ikke tilgjengelig på denne enheten.';

  @override
  String get openIosRoutePicker => 'Åpne iOS-rutevelgeren';

  @override
  String get airPlayRoutePickerUnavailable =>
      'AirPlay-rutevelgeren er ikke tilgjengelig på denne enheten.';

  @override
  String get videos => 'Videoer';

  @override
  String get programs => 'Programmer';

  @override
  String get songs => 'Sanger';

  @override
  String get photoAlbums => 'Fotoalbum';

  @override
  String get photos => 'Bilder';

  @override
  String get people => 'Personer';

  @override
  String get recentlyReleasedEpisodes => 'Nylig utgitte episoder';

  @override
  String get watchAgain => 'Se igjen';

  @override
  String get guestAppearances => 'Gjesteopptredener';

  @override
  String get appearancesSeerr => 'Opptredener (Seerr)';

  @override
  String get crewContributionsSeerr => 'Bidrag fra teamet (Seerr)';

  @override
  String get personWebsite => 'Offisiell nettside';

  @override
  String get watchWithGroup => 'Se med gruppe';

  @override
  String get watchPartyGroupSubtitles => 'Undertekster for alle';

  @override
  String get watchPartyOwnSubtitles => 'Hver enkelt velger selv';

  @override
  String get watchPartyLobby => 'I lobbyen';

  @override
  String get watchPartyUpNextLabel => 'Neste';

  @override
  String get watchPartyRoomSettings => 'Rominnstillinger';

  @override
  String get watchPartyCodeOrLink => 'Romkode eller invitasjonslenke';

  @override
  String get watchPartyCopyInvite => 'Kopier invitasjonslenke';

  @override
  String get watchPartyInviteCopied => 'Invitasjonslenke kopiert';

  @override
  String get watchPartyLetEveryoneVote => 'La alle stemme på filmer';

  @override
  String get watchPartyVoteHelp =>
      'Legg til filmer som alle kan stemme på, og spill av den du vil. TV-episoder er fortsatt ditt valg.';

  @override
  String get watchPartyGuestVoteHelp =>
      'Stem på det du vil se. Verten spiller av én.';

  @override
  String get watchPartySearchMovies => 'Søk etter filmer';

  @override
  String get watchPartyNoSuggestions => 'Ingen filmer å stemme på ennå.';

  @override
  String get watchPartySuggested => 'Lagt til i Watch Party-avstemningen';

  @override
  String watchPartyVoteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count stemmer',
      one: '$count stemme',
    );
    return '$_temp0';
  }

  @override
  String get watchParty => 'Fellesvisning';

  @override
  String get watchPartyUnavailable =>
      'Denne serveren tilbyr ikke fellesvisning.';

  @override
  String get watchPartyRoomCode => 'Romkode';

  @override
  String get watchPartyStart => 'Start en fellesvisning';

  @override
  String get watchPartyPickTitle =>
      'Åpne en tittel og velg «Se med gruppe» for å velge hva alle skal se.';

  @override
  String get watchPartyWaitingForHost => 'Venter på at verten skal velge noe.';

  @override
  String get watchPartyShareCode =>
      'Andre bruker denne koden til å bli med fra Fellesvisning-skjermen.';

  @override
  String get watchPartyReconnecting => 'Kobler til på nytt...';

  @override
  String get watchPartyOffline => 'frakoblet';

  @override
  String get watchPartyStartForEveryone => 'Start for alle';

  @override
  String watchPartyResumeAt(String time) {
    return 'Fortsett fra $time';
  }

  @override
  String get watchPartyStartFromBeginning => 'Start fra begynnelsen';

  @override
  String watchPartyResumeWhere(String name) {
    return 'Der $name slapp, det tidligste punktet noen her har kommet til.';
  }

  @override
  String get watchPartyResumeEarliest =>
      'Det tidligste punktet noen her har kommet til.';

  @override
  String get watchPartyResumeYours => 'Der du slapp. Alle starter derfra.';

  @override
  String watchPartyResumeNotStarted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count personer har ikke begynt å se ennå.',
      one: '1 person har ikke begynt å se ennå.',
    );
    return '$_temp0';
  }

  @override
  String get watchPartyBackToLobby => 'Tilbake til lobbyen';

  @override
  String get watchPartyGuestsCanPause => 'Gjester kan spille av og pause';

  @override
  String get watchPartyEnd => 'Avslutt for alle';

  @override
  String get watchPartyEnded => 'Fellesvisningen er avsluttet.';

  @override
  String get watchPartyStaged => 'Valgt til Watch Party';

  @override
  String watchPartyUpNext(String title) {
    return 'Neste: $title';
  }

  @override
  String get watchParties => 'SyncPlay aktivert';

  @override
  String get watchPartyStartWith => 'Start fellesvisninger med';

  @override
  String get watchPartyServiceMoonbaseHint =>
      'Chat, reaksjoner og avstemning. Kjører på Moonbase.';

  @override
  String get watchPartyServiceSyncPlayHint =>
      'Jellyfins egen. Venner i andre Jellyfin-apper kan bli med.';

  @override
  String get watchPartyServiceNote =>
      'Du kan bli med i begge typer rom. Dette velger bare hva du starter.';

  @override
  String get watchPartyDuringParty => 'Under en fellesvisning';

  @override
  String get watchPartyChatOverlay => 'Vis chat over videoen';

  @override
  String get watchPartyChatOverlaySubtitle =>
      'Nye meldinger vises i noen sekunder';

  @override
  String get watchPartyAlerts => 'Varsler for fellesvisning';

  @override
  String get watchPartyAlertsSubtitle =>
      'Gi beskjed når noen på denne serveren starter en';

  @override
  String get watchPartyJoinWithCode => 'Bli med via kode';

  @override
  String get watchPartyOnThisServer => 'På denne serveren';

  @override
  String watchPartyCountOnServer(int count) {
    return '$count på denne serveren';
  }

  @override
  String get watchPartyRoomsHint =>
      'Du må ha tilgang til innholdet for å bli med. Et rom lukkes når den siste personen forlater det.';

  @override
  String get watchPartyRoomsEmpty =>
      'Fellesvisninger du kan se, vises her. Har du fått en kode fra noen? Velg «Bli med via kode».';

  @override
  String get watchPartyPasteHint =>
      'Du kan også lime inn en invitasjonslenke her. På mobil åpner lenken Moonfin rett inn i fellesvisningen.';

  @override
  String watchPartyWatchingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ser på',
      one: '$count ser på',
    );
    return '$_temp0';
  }

  @override
  String watchPartyHostsParty(String name) {
    return '${name}s fellesvisning';
  }

  @override
  String get watchPartyEveryoneControlsShort => 'Alle kan styre';

  @override
  String get watchPartyVotingNow => 'Stemmer over hva som skal vises';

  @override
  String get watchPartyNeedsMoonbase =>
      'Fellesvisninger krever Moonbase på denne serveren';

  @override
  String get watchPartyNeedsMoonbaseHint =>
      'Be den som driver serveren om å installere Moonbase-tillegget. På Jellyfin fungerer SyncPlay fortsatt uten.';

  @override
  String get watchPartyWrongPin => 'Den PIN-koden fungerte ikke. Prøv igjen.';

  @override
  String get watchPartyTooManyTries => 'For mange forsøk. Vent et minutt.';

  @override
  String get watchPartyFull => 'Denne fellesvisningen er full.';

  @override
  String get watchPartyNoSuchCode => 'Fant ingen rom med den koden.';

  @override
  String get watchPartyNoAccess => 'Du har ikke tilgang til det de ser på.';

  @override
  String get watchPartyRemoved => 'Verten fjernet deg fra fellesvisningen.';

  @override
  String get watchPartyYours => 'Fellesvisningen din';

  @override
  String get watchPartyInviteHint =>
      'Lim den inn i en hvilken som helst chat. Den åpner en side på denne serveren med knappen «Åpne i Moonfin».';

  @override
  String get watchPartySendInvite => 'Send invitasjonen';

  @override
  String get watchPartyScanInvite =>
      'Skann med telefonen for å få invitasjonslenken, og send den derfra. Eller bare del koden.';

  @override
  String get watchPartyStartsTogether =>
      '«Spill av» venter på alles avspiller i høyst 10 sekunder og teller deretter ned 3, 2, 1.';

  @override
  String get watchPartyStatusInSync => 'Synkronisert';

  @override
  String get watchPartyStatusCatchingUp => 'Tar igjen';

  @override
  String get watchPartyStatusBuffering => 'Bufrer';

  @override
  String get watchPartyStatusNotWatching => 'Ser ikke på';

  @override
  String get watchPartyStatusReady => 'Klar';

  @override
  String get watchPartyStatusJoining => 'Blir med';

  @override
  String get watchPartyHost => 'Vert';

  @override
  String watchPartyWaitingFor(String name) {
    return 'Venter på spilleren til $name';
  }

  @override
  String watchPartyWaitingForCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Venter på $count avspillere',
      one: 'Venter på $count avspiller',
    );
    return '$_temp0';
  }

  @override
  String watchPartyStartingAnyway(int seconds) {
    return 'Starter uansett om $seconds s';
  }

  @override
  String get watchPartyStartingTogether => 'Starter sammen';

  @override
  String watchPartyToastPaused(String name) {
    return '$name satte på pause';
  }

  @override
  String watchPartyToastResumed(String name) {
    return '$name fortsatte';
  }

  @override
  String watchPartyToastSkipped(String name, String time) {
    return '$name hoppet til $time';
  }

  @override
  String watchPartyToastJoined(String name) {
    return '$name ble med';
  }

  @override
  String watchPartyToastLeft(String name) {
    return '$name forlot rommet';
  }

  @override
  String watchPartyToastSwitched(String name, String title) {
    return '$name byttet til $title';
  }

  @override
  String get watchPartyToastYouAreHost => 'Du er vert nå';

  @override
  String watchPartyToastNewHost(String name) {
    return '$name er vert nå';
  }

  @override
  String get watchPartyToastEveryoneControls =>
      'Alle kan styre avspillingen nå';

  @override
  String get watchPartyToastHostControls =>
      'Bare verten styrer avspillingen nå';

  @override
  String get watchPartyOnlyHostControls =>
      'Bare verten kan styre avspillingen.';

  @override
  String get watchPartyToastReconnecting =>
      'Kobler til fellesvisningen på nytt...';

  @override
  String get watchPartyToastReconnected => 'Tilbake i fellesvisningen';

  @override
  String watchPartyToastEnded(String name) {
    return '$name avsluttet fellesvisningen';
  }

  @override
  String get watchPartyChat => 'Chat';

  @override
  String get watchPartySendToParty => 'Send til fellesvisningen';

  @override
  String get watchPartyBackToClose => 'Tilbake for å lukke';

  @override
  String get watchPartyType => 'Type';

  @override
  String get watchPartyReplyHaha => 'Haha';

  @override
  String get watchPartyReplyNoWay => 'Aldri i verden';

  @override
  String get watchPartyReplyPausePlease => 'Pause, takk';

  @override
  String get watchPartyReplyBrb => 'Straks tilbake';

  @override
  String get watchPartyReplyAgain => 'Igjen!';

  @override
  String get watchPartyReactionLove => 'Elsker';

  @override
  String get watchPartyReactionHaha => 'Haha';

  @override
  String get watchPartyReactionWow => 'Wow';

  @override
  String get watchPartyReactionSad => 'Trist';

  @override
  String get watchPartyReactionFire => 'Flamme';

  @override
  String get watchPartyReactionPopcorn => 'Popkorn';

  @override
  String get watchPartyMakeHost => 'Gjør til vert';

  @override
  String get watchPartyEveryoneControls => 'Alle kan styre avspillingen';

  @override
  String get watchPartyEveryoneControlsHint =>
      'Alle kan spille av, pause og spole';

  @override
  String get watchPartyRoomPin => 'Rom-PIN';

  @override
  String get watchPartyRoomPinHint => 'Be om PIN-kode før noen blir med';

  @override
  String get watchPartyPinDigits => '4 til 8 sifre';

  @override
  String get watchPartyLeave => 'Forlat';

  @override
  String watchPartyLeaveHandsOver(String name) {
    return 'Forlat · $name tar over';
  }

  @override
  String watchPartyStartedBy(String name) {
    return '$name startet en fellesvisning';
  }

  @override
  String watchPartyInLobbyCount(String title, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$title · $count i lobbyen',
      one: '$title · $count i lobbyen',
    );
    return '$_temp0';
  }

  @override
  String get watchPartyFirstOnHome => 'Den ligger først i Se sammen på Hjem';

  @override
  String watchPartyAddServerQuestion(String address) {
    return 'Denne invitasjonen gjelder en server du ikke har lagt til ennå, $address. Legg den til og logg på for å bli med.';
  }

  @override
  String get disk => 'Disk';

  @override
  String get openInBrowser => 'Åpne i nettleser';

  @override
  String get achievementBadges => 'Prestasjonsmerker';

  @override
  String get achievementBadgesSubtitle =>
      'Merker, ranger og oppdrag du får basert på det du ser';

  @override
  String get achievementsBadges => 'Merker';

  @override
  String achievementsBadgeCount(int unlocked, int total) {
    return '$unlocked av $total merker';
  }

  @override
  String get achievementsUnlockToasts => 'Opplåsingsvarsler';

  @override
  String get achievementsUnlockToastsSubtitle =>
      'Vis et varsel når du låser opp et merke';

  @override
  String get achievementsUnlockedNotification => 'Prestasjon opplåst';

  @override
  String achievementsUnlockedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count prestasjoner låst opp',
      one: '$count prestasjon låst opp',
    );
    return '$_temp0';
  }

  @override
  String achievementsUnlockedMore(int count) {
    return '+$count til';
  }

  @override
  String get achievementsQuests => 'Oppdrag';

  @override
  String achievementsQuestCount(int count) {
    return '$count fullført';
  }

  @override
  String get achievementsLeaderboard => 'Toppliste';

  @override
  String get achievementsLeaderboardSubtitle =>
      'Hvordan du ligger an sammenlignet med andre brukere på denne serveren';

  @override
  String get achievementsRecap => 'Sammendrag';

  @override
  String get achievementsRecapSubtitle => 'Hva du har sett i det siste';

  @override
  String get achievementsLibraryCompletion => 'Fullføring av bibliotek';

  @override
  String achievementsLibraryCount(int count) {
    return '$count biblioteker';
  }

  @override
  String achievementsScore(int score) {
    return '$score poeng';
  }

  @override
  String get achievementsScoreLabel => 'Poengsum';

  @override
  String get achievementsTopRank => 'Høyeste rang nådd';

  @override
  String achievementsPointsToNextRank(int points, String tier) {
    return '$points poeng til $tier';
  }

  @override
  String achievementsCurrentStreak(int days) {
    return '$days-dagers rekke';
  }

  @override
  String achievementsBestStreak(int days) {
    return 'Best: $days dager';
  }

  @override
  String get achievementsShowcase => 'Utstilling';

  @override
  String get achievementsUnlocked => 'Opplåst';

  @override
  String get achievementsLocked => 'Låst';

  @override
  String get achievementsNothingHere => 'Ingenting her ennå.';

  @override
  String get achievementsHiddenBadge => 'Skjult prestasjon';

  @override
  String achievementsUnlockedOn(String date) {
    return 'Opplåst $date';
  }

  @override
  String achievementsPoints(int points) {
    return '$points poeng';
  }

  @override
  String get achievementsDailyQuests => 'Daglig';

  @override
  String get achievementsWeeklyQuests => 'Ukentlig';

  @override
  String achievementsQuestReward(int points) {
    return '+$points';
  }

  @override
  String get achievementsRerollDaily => 'Bytt ut daglige oppdrag';

  @override
  String get achievementsRerollWeekly => 'Bytt ut ukentlige oppdrag';

  @override
  String get achievementsRerollOffer => 'Bytt ut dette settet med et annet';

  @override
  String get achievementsRerollSpentDaily =>
      'Brukt i dag, tilgjengelig igjen ved midnatt UTC';

  @override
  String get achievementsRerollSpentWeekly =>
      'Brukt denne uken, tilgjengelig igjen mandag UTC';

  @override
  String get achievementsRerollConfirm => 'Vil du bytte ut disse oppdragene?';

  @override
  String get achievementsRerollConfirmBody =>
      'Du får ett daglig og ett ukentlig bytte, og dette bruker det opp.';

  @override
  String get achievementsRerollFailed =>
      'Kunne ikke bytte ut disse oppdragene.';

  @override
  String get achievementsSuggested => 'Forslag til hva du kan se';

  @override
  String get achievementsNoSuggestions =>
      'Ingenting å foreslå for dette merket.';

  @override
  String get achievementsProgressLabel => 'Fremdrift';

  @override
  String get achievementsLoadout => 'Utstyr';

  @override
  String get achievementsLoadoutSubtitle =>
      'Poeng å bruke og forsterkningene du har';

  @override
  String get achievementsAppearance => 'Utseende';

  @override
  String get achievementsAppearanceSubtitle =>
      'Avataren og tittelen på profilen din';

  @override
  String get achievementsAvatars => 'Avatarer';

  @override
  String get achievementsTitles => 'Titler';

  @override
  String get achievementsEquipped => 'I bruk';

  @override
  String get achievementsOwned => 'Eid';

  @override
  String achievementsEarnedAt(int score) {
    return 'Oppnås ved $score poeng totalt';
  }

  @override
  String get achievementsAppearanceEmpty =>
      'Denne serveren har ingen avatarer eller titler å bruke.';

  @override
  String get achievementsAppearanceFailed =>
      'Kunne ikke endre utseendet på profilen.';

  @override
  String get achievementsPowerUps => 'Forsterkninger';

  @override
  String get achievementsStats => 'Statistikk';

  @override
  String get achievementsStatsSubtitle =>
      'Rekordene dine og hvordan det går med serveren';

  @override
  String get achievementsStatsWatched => 'Sett';

  @override
  String get achievementsStatsBests => 'Rekorder';

  @override
  String get achievementsStatsHabits => 'Vaner';

  @override
  String get achievementsStatsVariety => 'Variasjon';

  @override
  String get achievementsStatsServer => 'Denne serveren';

  @override
  String get achievementsStatsClock => 'Når du ser';

  @override
  String get achievementsStatItems => 'Elementer sett';

  @override
  String get achievementsStatMovies => 'Filmer sett';

  @override
  String get achievementsStatSeries => 'Fullførte serier';

  @override
  String get achievementsStatHours => 'Timer sett';

  @override
  String get achievementsStatDays => 'Dager med avspilling';

  @override
  String get achievementsStatRewatches => 'Sett på nytt';

  @override
  String get achievementsStatBestWatchStreak => 'Beste visningsrekke';

  @override
  String get achievementsStatBestLoginStreak => 'Beste påloggingsrekke';

  @override
  String get achievementsStatMostEpisodes => 'Flest episoder på én dag';

  @override
  String get achievementsStatMostMovies => 'Flest filmer på én dag';

  @override
  String get achievementsStatLongestItem => 'Lengste enkelttittel';

  @override
  String get achievementsStatBestCombo => 'Beste kombinasjon';

  @override
  String get achievementsStatLateNight => 'Sene økter';

  @override
  String get achievementsStatEarlyMorning => 'Økter tidlig på morgenen';

  @override
  String get achievementsStatWeekend => 'Helgeøkter';

  @override
  String get achievementsStatDaysSignedIn => 'Dager pålogget';

  @override
  String get achievementsStatLibraries => 'Biblioteker besøkt';

  @override
  String get achievementsStatGenres => 'Sjangre sett';

  @override
  String get achievementsStatDecades => 'Tiår sett';

  @override
  String get achievementsStatCountries => 'Produksjonsland';

  @override
  String get achievementsStatLanguages => 'Språk sett';

  @override
  String get achievementsStatUsers => 'Brukere';

  @override
  String get achievementsStatBadgesUnlocked => 'Opplåste merker';

  @override
  String get achievementsStatScoreEarned => 'Opptjente poeng';

  @override
  String get achievementsStatCommonBadge => 'Vanligste merke';

  @override
  String get achievementsActivity => 'Aktivitet';

  @override
  String get achievementsActivitySubtitle =>
      'Hva serveren har låst opp i det siste';

  @override
  String achievementsActivityUnlocked(String user, String badge) {
    return '$user låste opp $badge';
  }

  @override
  String get achievementsShop => 'Butikk';

  @override
  String get achievementsShopSubtitle => 'Bruk poeng på flere forsterkninger';

  @override
  String achievementsShopPack(String name, int count) {
    return '$name ×$count';
  }

  @override
  String get achievementsShopEmpty => 'Ingenting til salgs akkurat nå.';

  @override
  String get achievementsBuyConfirm => 'Kjøpe denne?';

  @override
  String get achievementsBuyConfirmBody =>
      'Det trekkes direkte fra poengbanken din.';

  @override
  String get achievementsBuyFailed => 'Kunne ikke gjennomføre kjøpet.';

  @override
  String get achievementsScoreBank => 'Poengsaldo';

  @override
  String get achievementsBoost => 'XP-bonus';

  @override
  String get achievementsBoostBody =>
      'Dobler poengsummen i én time. Bruker du den igjen, starter timen på nytt.';

  @override
  String get achievementsDoubleCredit => 'Dobbel uttelling';

  @override
  String get achievementsDoubleCreditBody =>
      'Det neste du fullfører teller dobbelt mot merker.';

  @override
  String get achievementsStreakFreeze => 'Rekkefrys';

  @override
  String get achievementsStreakFreezeBody =>
      'Dekker én dag du går glipp av. Bare én kan lagres.';

  @override
  String achievementsPowerUpHeld(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Har $count',
      one: 'Har 1',
      zero: 'Har ingen',
    );
    return '$_temp0';
  }

  @override
  String get achievementsPowerUpActive => 'Aktiv nå';

  @override
  String get achievementsUsePowerUp => 'Vil du bruke denne power-upen?';

  @override
  String get achievementsUsePowerUpBody =>
      'Den brukes opp så snart du bekrefter.';

  @override
  String get achievementsPowerUpFailed =>
      'Kunne ikke bruke denne forsterkningen.';

  @override
  String get achievementsHours => 'Timer';

  @override
  String get achievementsStreak => 'Rekke';

  @override
  String get achievementsPeriodWeek => 'Uke';

  @override
  String get achievementsPeriodMonth => 'Måned';

  @override
  String get achievementsPeriodYear => 'År';

  @override
  String achievementsDaysWatched(int count) {
    return '$count dager med avspilling';
  }

  @override
  String achievementsBadgesEarned(int count) {
    return '$count merker opptjent';
  }

  @override
  String get achievementsTopDirectors => 'Mest sette regissører';

  @override
  String get achievementsTopActors => 'Mest sette skuespillere';

  @override
  String get achievementsLoadFailed =>
      'Kunne ikke laste inn prestasjonene dine.';

  @override
  String get friends => 'Venner';

  @override
  String get friendsSubtitle =>
      'Se hvem som er pålogget, og chat med folk på denne serveren';

  @override
  String get friendsShowButton => 'Vis venneknapp';

  @override
  String get friendsShowButtonSubtitle =>
      'Venner og chat fra programtillegget Achievement Badges';

  @override
  String get friendsMessages => 'Meldinger';

  @override
  String friendsUnreadCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count uleste meldinger',
      one: '1 ulest melding',
      zero: 'Ingen uleste meldinger',
    );
    return '$_temp0';
  }

  @override
  String get friendsRequests => 'Venneforespørsler';

  @override
  String friendsRequestCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count venter på deg',
      one: '1 venter på deg',
      zero: 'Ingen venter',
    );
    return '$_temp0';
  }

  @override
  String get friendsAdd => 'Legg til venner';

  @override
  String get friendsAddSubtitle => 'Finn personer på denne serveren';

  @override
  String get friendsPrivacy => 'Personvern';

  @override
  String get friendsPrivacySubtitle => 'Hva vennene dine kan se';

  @override
  String get friendsOnline => 'Pålogget';

  @override
  String get friendsOffline => 'Frakoblet';

  @override
  String get friendsNone =>
      'Ingen venner ennå. Legg til personer fra denne serveren for å se dem her.';

  @override
  String friendsWatching(String title) {
    return 'Ser på $title';
  }

  @override
  String friendsLastWatched(String title) {
    return 'Så sist $title';
  }

  @override
  String friendsLastSeen(String time) {
    return 'Sist sett $time';
  }

  @override
  String get friendsLoadFailed =>
      'Kunne ikke laste inn dette. Sjekk tilkoblingen og prøv igjen.';

  @override
  String get friendsActionFailed => 'Det gikk ikke. Prøv igjen om litt.';

  @override
  String get friendsIncoming => 'Venter på deg';

  @override
  String get friendsOutgoing => 'Sendt av deg';

  @override
  String get friendsNoRequests => 'Ingen venneforespørsler.';

  @override
  String get friendsAccept => 'Aksepter';

  @override
  String get friendsDecline => 'Avslå';

  @override
  String get friendsCancelRequest => 'Avbryt forespørsel';

  @override
  String friendsRequestFrom(String name) {
    return '$name vil bli venn med deg';
  }

  @override
  String friendsCancelRequestBody(String name) {
    return 'Trekke tilbake forespørselen du sendte til $name?';
  }

  @override
  String get friendsSearchHint => 'Søk etter personer';

  @override
  String get friendsNoMatches => 'Fant ingen med det navnet.';

  @override
  String friendsRequestSent(String name) {
    return 'Forespørsel sendt til $name';
  }

  @override
  String get friendsSendRequest => 'Legg til som venn';

  @override
  String get friendsSendMessage => 'Send melding';

  @override
  String friendsOpenItem(String title) {
    return 'Åpne $title';
  }

  @override
  String get friendsRemove => 'Fjern venn';

  @override
  String friendsRemoveBody(String name) {
    return 'Fjerne $name fra vennene dine? Du kan legge til personen igjen senere.';
  }

  @override
  String get friendsBlock => 'Blokker';

  @override
  String get friendsUnblock => 'Fjern blokkering';

  @override
  String friendsBlockBody(String name) {
    return 'Blokkere $name? Ingen av dere kan sende direktemeldinger til hverandre. Felles gruppechatter forblir åpne.';
  }

  @override
  String friendsUnblockBody(String name) {
    return 'Fjerne blokkeringen av $name?';
  }

  @override
  String get friendsBlocked => 'Blokkerte brukere';

  @override
  String friendsProfileHidden(String name) {
    return '$name holder profilen sin privat.';
  }

  @override
  String get friendsAppearOffline => 'Vis som frakoblet';

  @override
  String get friendsAppearOfflineSubtitle =>
      'Venner ser deg alltid som frakoblet';

  @override
  String get friendsHideNowPlaying => 'Skjul hva jeg ser på';

  @override
  String get friendsHideNowPlayingSubtitle =>
      'Venner ser deg fortsatt som pålogget, men ikke hva som spilles av';

  @override
  String get friendsHideLastWatched => 'Skjul hva jeg så sist';

  @override
  String get friendsHideLastWatchedSubtitle =>
      'Venner ser ikke hva du så sist mens du er frakoblet';

  @override
  String get friendsMessageNotifications => 'Meldingsvarsler';

  @override
  String get friendsMessageNotificationsSubtitle =>
      'Vis et banner når en venn sender deg en melding';

  @override
  String get friendsMuteDuringPlayback => 'Demp under avspilling';

  @override
  String get friendsMuteDuringPlaybackSubtitle =>
      'Ingen meldingsbannere mens en video eller et spill spilles av';

  @override
  String get friendsSaveFailed => 'Kunne ikke lagre innstillingene dine.';

  @override
  String get chatNew => 'Ny melding';

  @override
  String get chatNewSubtitle => 'Start en chat med en venn';

  @override
  String get chatNewGroup => 'Ny gruppe';

  @override
  String get chatNewGroupSubtitle => 'Chat med flere venner samtidig';

  @override
  String get chatNone => 'Ingen meldinger ennå.';

  @override
  String get chatYou => 'Du';

  @override
  String chatYouSaid(String text) {
    return 'Du: $text';
  }

  @override
  String get chatPhoto => 'Bilde';

  @override
  String get chatEmoji => 'Emoji';

  @override
  String get chatEmojiSearch => 'Søk etter emoji';

  @override
  String get chatNoRecentEmoji => 'Ingen nylige emojier';

  @override
  String get chatViewPhoto => 'Vis bilde';

  @override
  String get chatHint => 'Skriv en melding';

  @override
  String get chatAttach => 'Send et bilde';

  @override
  String get chatEdited => 'redigert';

  @override
  String get chatSeen => 'Sett';

  @override
  String get chatSent => 'Sendt';

  @override
  String get chatEditing => 'Redigerer melding';

  @override
  String get chatMessageOptions => 'Meldingsalternativer';

  @override
  String get chatDeleteBody => 'Slette denne meldingen for alle?';

  @override
  String get chatClear => 'Tøm samtale';

  @override
  String get chatClearBody =>
      'Slette alle meldinger i denne chatten for alle deltakerne?';

  @override
  String get chatGroupInfo => 'Gruppeinfo';

  @override
  String get chatGroupName => 'Gruppenavn';

  @override
  String chatMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count medlemmer',
      one: '1 medlem',
    );
    return '$_temp0';
  }

  @override
  String get chatOwner => 'Eier';

  @override
  String get chatAdmin => 'Admin';

  @override
  String get chatMakeAdmin => 'Gjør til administrator';

  @override
  String get chatRemoveAdmin => 'Fjern som administrator';

  @override
  String get chatRemoveMember => 'Fjern fra gruppe';

  @override
  String get chatAddMember => 'Legg til personer';

  @override
  String get chatNobodyToAdd => 'Ingen flere å legge til.';

  @override
  String get chatLeave => 'Forlat gruppen';

  @override
  String get chatLeaveBody =>
      'Vil du forlate denne gruppen? Noen må legge deg til igjen for at du skal bli med på nytt.';

  @override
  String get chatCreate => 'Opprett gruppe';

  @override
  String get chatPickMembers => 'Velg minst to venner';

  @override
  String chatNewMessageFrom(String name) {
    return 'Ny melding fra $name';
  }

  @override
  String get chatImageTooLarge => 'Bildet er større enn 8 MB.';

  @override
  String get chatImageUnsupported =>
      'Kun PNG-, JPEG-, GIF- og WebP-bilder kan sendes.';

  @override
  String get embeddedBrowserNotAvailable =>
      'Innebygd nettleser er ikke tilgjengelig på denne plattformen.';

  @override
  String get adminRestartServerConfirmation =>
      'Er du sikker på at du vil starte serveren på nytt?';

  @override
  String get adminShutdownServerConfirmation =>
      'Er du sikker på at du vil slå av serveren? Du må starte den manuelt igjen.';

  @override
  String get internal => 'Intern';

  @override
  String get idle => 'Inaktiv';

  @override
  String get os => 'OS';

  @override
  String get adminNoUsersFound => 'Fant ingen brukere';

  @override
  String get adminNoUsersMatchSearch => 'Ingen brukere samsvarer med søket';

  @override
  String get adminNoDevicesFound => 'Fant ingen enheter';

  @override
  String get adminNoDevicesMatchCurrentFilters =>
      'Ingen enheter samsvarer med gjeldende filtre';

  @override
  String get remoteAccess => 'Ekstern tilgang';

  @override
  String get localOnly => 'Kun lokalt';

  @override
  String get adminMediaAnalyticsLoadFailed =>
      'Kunne ikke laste inn medieanalysen';

  @override
  String get analyticsCombinedAcrossLibraries =>
      'Samlet analyse på tvers av alle mediebiblioteker.';

  @override
  String get analyticsTopArtists => 'Toppartister';

  @override
  String get analyticsTopAuthors => 'Toppforfattere';

  @override
  String get analyticsTopContributors => 'Toppbidragsytere';

  @override
  String analyticsLibrariesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count biblioteker',
      one: '1 bibliotek',
    );
    return '$_temp0';
  }

  @override
  String get analyticsNoIndexedMediaTotals =>
      'Ingen indekserte medietotaler er tilgjengelige for dette utvalget ennå.';

  @override
  String get analyticsLibraryDetails => 'Bibliotekdetaljer';

  @override
  String get analyticsLibraryBreakdown => 'Bibliotekfordeling';

  @override
  String get analyticsNoLibrariesAvailable =>
      'Ingen biblioteker er tilgjengelige.';

  @override
  String get analyticsLibraryShare => 'Andel innhold per bibliotek';

  @override
  String get analyticsTopRating => 'Vanligste aldersgrense';

  @override
  String get analyticsTypicalRuntime => 'Typisk spilletid';

  @override
  String analyticsShareOfItems(String percent) {
    return '$percent % av innholdet';
  }

  @override
  String get adminServerAdministrationTitle => 'Serveradministrasjon';

  @override
  String get adminServerPathData => 'Data';

  @override
  String get adminServerPathImageCache => 'Bildebuffer';

  @override
  String get adminServerPathCache => 'Buffer';

  @override
  String get adminServerPathLogs => 'Logger';

  @override
  String get adminServerPathMetadata => 'Metadata';

  @override
  String get adminServerPathTranscode => 'Omkoding';

  @override
  String get adminServerPathWeb => 'Web';

  @override
  String get adminNoServerPathsReturned =>
      'Denne serveren returnerte ingen serverbaner.';

  @override
  String adminPercentUsed(int percent) {
    return '$percent % brukt';
  }

  @override
  String get userActivity => 'Brukeraktivitet';

  @override
  String get systemEvents => 'Systemhendelser';

  @override
  String get needsAttention => 'Krever oppmerksomhet';

  @override
  String get homeVideos => 'Hjemmevideoer';

  @override
  String get mixedContent => 'Blandet innhold';

  @override
  String get homeVideosAndPhotos => 'Hjemmevideoer og bilder';

  @override
  String get mixedMoviesAndShows => 'Blandede filmer og serier';

  @override
  String get dolbyVision => 'Dolby Vision';

  @override
  String get noRecordingsFound => 'Fant ingen opptak';

  @override
  String noImagePagesFoundInArchive(String extension) {
    return 'Fant ingen bildesider i .$extension-arkivet.';
  }

  @override
  String embeddedRendererFailed(int code, String description) {
    return 'Innebygd gjengiver mislyktes ($code): $description';
  }

  @override
  String epubRendererFailed(int code, String description) {
    return 'EPUB-gjengiver mislyktes ($code): $description';
  }

  @override
  String missingLocalFileForReader(String uri) {
    return 'Mangler lokal fil for leseren: $uri';
  }

  @override
  String httpStatusWhileOpeningBookData(int status, String uri) {
    return 'HTTP $status ved åpning av bokdata fra $uri';
  }

  @override
  String get noReadableBookEndpointAvailable =>
      'Ingen lesbart bokendepunkt er tilgjengelig';

  @override
  String unsupportedComicArchiveFormat(String extension) {
    return 'Tegneseriearkivformatet støttes ikke: .$extension';
  }

  @override
  String get cbrExtractionPluginUnavailable =>
      'Tillegget for CBR-utpakking er ikke tilgjengelig på denne plattformen.';

  @override
  String get failedToExtractCbrArchive => 'Kunne ikke pakke ut .cbr-arkivet.';

  @override
  String get cb7ExtractionUnavailable =>
      'CB7-utpakking er ikke tilgjengelig på denne plattformen.';

  @override
  String get cb7ExtractionPluginUnavailable =>
      'Tillegget for CB7-utpakking er ikke tilgjengelig på denne plattformen.';

  @override
  String get autoHdrSwitching => 'Automatisk HDR-bytte';

  @override
  String get autoHdrSwitchingDescription =>
      'Aktiver HDR automatisk ved avspilling av HDR-video, og gjenopprett visningsmodus ved avslutning.';

  @override
  String get whenFullscreen => 'Ved fullskjerm';

  @override
  String get changeArtwork => 'Endre bildemateriell';

  @override
  String get missing => 'Mangler';

  @override
  String get clearAllArtworkButton => 'Vil du fjerne alt bildemateriell?';

  @override
  String get clearAllArtworkWarning =>
      'Er du sikker på at du vil fjerne alt nedlastet bildemateriell?';

  @override
  String get confirmClear => 'Bekreft fjerning';

  @override
  String confirmClearMessage(String itemType) {
    return 'Er du sikker på at du vil fjerne følgende: $itemType?';
  }

  @override
  String get uploadButton => 'Vil du laste opp?';

  @override
  String get resolutionLabel => 'Oppløsning: ';

  @override
  String get onlyShowInterfaceLanguage =>
      'Vis bare bildemateriell på grensesnittspråket';

  @override
  String get confirmClearAll => 'Bekreft fjerning av alt';

  @override
  String get imageUploadSuccess => 'Bildet ble lastet opp!';

  @override
  String imageUploadFailed(String error) {
    return 'Kunne ikke laste opp bildet: $error';
  }

  @override
  String imageDownloadFailed(String error) {
    return 'Kunne ikke angi bildet: $error';
  }

  @override
  String imageDeleteFailed(String error) {
    return 'Kunne ikke slette bildet: $error';
  }

  @override
  String clearAllArtworkFailed(String error) {
    return 'Kunne ikke fjerne alt bildemateriell: $error';
  }

  @override
  String get yes => 'Ja';

  @override
  String get posterCategory => 'Plakat';

  @override
  String get backdropsCategory => 'Bakgrunnsbilder';

  @override
  String get bannerCategory => 'Banner';

  @override
  String get logoCategory => 'Logo';

  @override
  String get thumbnailCategory => 'Miniatyrbilde';

  @override
  String get artCategory => 'Grafikk';

  @override
  String get discArtCategory => 'Plategrafikk';

  @override
  String get screenshotCategory => 'Skjermbilde';

  @override
  String get boxCoverCategory => 'Boksomslag';

  @override
  String get boxRearCoverCategory => 'Boksomslag bak';

  @override
  String get menuArtCategory => 'Menygrafikk';

  @override
  String get confirmItemPoster => 'plakat';

  @override
  String get confirmItemBackdrop => 'bakgrunnsbilde';

  @override
  String get confirmItemBanner => 'banner';

  @override
  String get confirmItemLogo => 'logo';

  @override
  String get confirmItemThumbnail => 'miniatyrbilde';

  @override
  String get confirmItemArt => 'grafikk';

  @override
  String get confirmItemDiscArt => 'plategrafikk';

  @override
  String get confirmItemScreenshot => 'skjermbilde';

  @override
  String get confirmItemBoxCover => 'boksomslag';

  @override
  String get confirmItemBoxRearCover => 'boksomslag bak';

  @override
  String get confirmItemMenuArt => 'menygrafikk';

  @override
  String get resolutionAll => 'Alle';

  @override
  String get resolutionHigh => 'Høy (1080p+)';

  @override
  String get resolutionMedium => 'Middels (720p)';

  @override
  String get resolutionLow => 'Lav (<720p)';

  @override
  String get sources => 'Kilder';

  @override
  String get audiobookChapters => 'Kapitler';

  @override
  String get audiobookBookmarks => 'Bokmerker';

  @override
  String get audiobookNotes => 'Notater';

  @override
  String get audiobookQueue => 'Kø';

  @override
  String get audiobookTimeline => 'Tidslinje';

  @override
  String get audiobookTimelineEmpty => 'Tidslinjen er tom';

  @override
  String get audiobookFocusedTimeline => 'Fokusert tidslinje';

  @override
  String get audiobookFullTimeline => 'Full tidslinje';

  @override
  String get audiobookExportBookmarks => 'Eksporter bokmerker';

  @override
  String get audiobookExportNotes => 'Eksporter notater';

  @override
  String get audiobookExportAll => 'Eksporter alt';

  @override
  String audiobookExportSuccess(String path) {
    return 'Eksportert til $path';
  }

  @override
  String audiobookExportFailed(String error) {
    return 'Eksporten mislyktes: $error';
  }

  @override
  String get audiobookLyrics => 'Sangtekster';

  @override
  String get audiobookAddBookmark => 'Legg til bokmerke';

  @override
  String get audiobookAddNote => 'Legg til notat';

  @override
  String get audiobookEditNote => 'Rediger notat';

  @override
  String get audiobookNoteHint => 'Skriv et notat for dette øyeblikket';

  @override
  String get audiobookSleepTimer => 'Sovetidtaker';

  @override
  String get audiobookSleepOff => 'Av';

  @override
  String get audiobookSleepEndOfChapter => 'Slutten av kapitlet';

  @override
  String get audiobookSleepCustom => 'Egendefinert';

  @override
  String audiobookSleepRemaining(String remaining) {
    return '$remaining igjen';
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
  String get audiobookPlaybackSpeed => 'Avspillingshastighet';

  @override
  String get audiobookRemainingTime => 'Gjenstår';

  @override
  String get audiobookElapsedTime => 'Forløpt';

  @override
  String audiobookSkipBackSeconds(int seconds) {
    return 'Tilbake $seconds s';
  }

  @override
  String audiobookSkipForwardSeconds(int seconds) {
    return 'Fram $seconds s';
  }

  @override
  String get audiobookPreviousChapter => 'Forrige kapittel';

  @override
  String get audiobookNextChapter => 'Neste kapittel';

  @override
  String audiobookChapterIndicator(int current, int total) {
    return 'Kapittel $current av $total';
  }

  @override
  String get audiobookNoChapters => 'Ingen kapitler';

  @override
  String get audiobookNoBookmarks => 'Ingen bokmerker ennå';

  @override
  String get audiobookNoNotes => 'Ingen notater ennå';

  @override
  String audiobookBookmarkAdded(String position) {
    return 'Bokmerke lagt til ved $position';
  }

  @override
  String get audiobookSpeedReset => 'Tilbakestill til 1.0x';

  @override
  String audiobookSpeedCustomLabel(String value) {
    return '${value}x';
  }

  @override
  String get audiobookSave => 'Lagre';

  @override
  String get audiobookCancel => 'Avbryt';

  @override
  String get audiobookDelete => 'Slett';

  @override
  String get subtitlePreferencesDescription =>
      'Endre undertekstmoduser, standardspråk, utseende og gjengivelsesalternativer.';

  @override
  String get subtitleRendering => 'Undertekstgjengivelse';

  @override
  String get displayOptions => 'Visningsalternativer';

  @override
  String get releaseDateAscending => 'Utgivelsesdato (stigende)';

  @override
  String get releaseDateDescending => 'Utgivelsesdato (synkende)';

  @override
  String get groupContributions => 'Grupper bidrag';

  @override
  String get groupMultipleRoles => 'Grupper flere roller';

  @override
  String get libraryWriteAccessWarningTitle =>
      'Advarsel om skrivetilgang til biblioteket';

  @override
  String get libraryWriteAccessHowToFix => 'Slik løser du dette:';

  @override
  String get libraryWriteAccessFixSteps =>
      '1. Gi skrivetillatelser til Jellyfin-tjenestebrukeren (f.eks. jellyfin eller Docker PUID/PGID) for mediebibliotekmappene på serveren.\n\n2. Eller gå til Jellyfin-dashbordet -> Biblioteker, rediger dette biblioteket og deaktiver «Save artwork into media folders» for å lagre bildemateriell i Jellyfins interne database.';

  @override
  String get dismiss => 'Lukk';

  @override
  String libraryWriteAccessProactiveBody(
    String libraryName,
    String failedPath,
  ) {
    return 'Biblioteket \"$libraryName\" er konfigurert til å lagre bildemateriell direkte i mediemappene (\'Save artwork into media folders\' er aktivert). Jellyfin har imidlertid testet skrivetilgangen og har ikke tillatelse til å skrive filer til denne katalogen:\n\n$failedPath';
  }

  @override
  String get libraryWriteAccessReactiveBody =>
      'Det ser ut til at Jellyfin ikke klarte å oppdatere bildematerialet. Biblioteket ditt er konfigurert til å lagre bildemateriell direkte i mediemappene («Save artwork into media folders» er aktivert). Denne feilen oppstår vanligvis når Jellyfin-serverprosessen ikke har tillatelse til å skrive filer til mediekatalogene dine.';

  @override
  String get replay => 'Spill av på nytt';

  @override
  String get fileInformation => 'Filinformasjon';

  @override
  String fileSizeFormat(Object size, Object format) {
    return 'Størrelse: $size  •  Format: $format';
  }

  @override
  String dateCreatedFormat(Object date) {
    return 'Lagt til: $date';
  }

  @override
  String showAllAudioTracks(int count) {
    return 'Vis alle ($count) lydspor';
  }

  @override
  String showAllSubtitleTracks(int count) {
    return 'Vis alle ($count) undertekstspor';
  }

  @override
  String get checkingDirectPlay => 'Kontrollerer Direct Play-kapasitet...';

  @override
  String get directPlayCapabilityLabel => 'Direct Play-kapasitet: ';

  @override
  String get forced => 'Tvunget';

  @override
  String get transcodeContainerNotSupported =>
      'Containerformatet støttes ikke av spilleren.';

  @override
  String get transcodeVideoCodecNotSupported => 'Videokodeken støttes ikke.';

  @override
  String get transcodeAudioCodecNotSupported => 'Lydkodeken støttes ikke.';

  @override
  String get transcodeSubtitleCodecNotSupported =>
      'Undertekstformatet støttes ikke (må brennes inn).';

  @override
  String get transcodeAudioProfileNotSupported => 'Lydprofilen støttes ikke.';

  @override
  String get transcodeVideoProfileNotSupported => 'Videoprofilen støttes ikke.';

  @override
  String get transcodeVideoLevelNotSupported => 'Videonivået støttes ikke.';

  @override
  String get transcodeVideoResolutionNotSupported =>
      'Videooppløsningen støttes ikke av denne enheten.';

  @override
  String get transcodeVideoBitDepthNotSupported =>
      'Videoens bitdybde støttes ikke.';

  @override
  String get transcodeVideoFramerateNotSupported =>
      'Videoens bildefrekvens støttes ikke.';

  @override
  String get transcodeContainerBitrateExceedsLimit =>
      'Filens bitrate overskrider spillerens strømmegrense.';

  @override
  String get transcodeVideoBitrateExceedsLimit =>
      'Videoens bitrate overskrider strømmegrensen.';

  @override
  String get transcodeAudioBitrateExceedsLimit =>
      'Lydens bitrate overskrider strømmegrensen.';

  @override
  String get transcodeAudioChannelsNotSupported =>
      'Antall lydkanaler støttes ikke.';

  @override
  String transcodeAudioCodecWithCodec(String codec) {
    return 'Lydkodeken ($codec) støttes ikke direkte.';
  }

  @override
  String transcodeAudioCodecHintPassthrough(String codec) {
    return 'Tips: Hvis receiveren eller lydplanken din støtter $codec, kan du aktivere «Lydgjennomslipp» i lydinnstillingene.';
  }

  @override
  String transcodeAudioChannelsExceeded(int channels) {
    return 'Antall lydkanaler ($channels) overstiger avspillerens grense.';
  }

  @override
  String get transcodeAudioChannelsHint =>
      'Tips: Juster «Maks lydkanaler» eller flerkanals nedmiksing i lydinnstillingene.';

  @override
  String get transcodeSubtitleBurnInAssDisabled =>
      'ASS/SSA-undertekster krever transkoding fordi direkteavspilling er slått av.';

  @override
  String get transcodeSubtitleBurnInAssHint =>
      'Tips: Aktiver «Direkteavspilling av ASS/SSA» i avspillingsinnstillingene for å spille av direkte uten transkoding.';

  @override
  String get transcodeSubtitleBurnInPgsDisabled =>
      'PGS-undertekster krever transkoding fordi direkteavspilling er slått av.';

  @override
  String get transcodeSubtitleBurnInPgsHint =>
      'Tips: Aktiver «Direkteavspilling av PGS» i avspillingsinnstillingene for å spille av direkte uten transkoding.';

  @override
  String transcodeSubtitleNotSupportedWithCodec(String codec) {
    return 'Undertekstformatet ($codec) støttes ikke direkte og må brennes inn.';
  }

  @override
  String transcodeBitrateExceededWithValues(
    String fileBitrate,
    String maxBitrate,
  ) {
    return 'Filens bitrate ($fileBitrate) overstiger den angitte strømmegrensen ($maxBitrate).';
  }

  @override
  String transcodeServerBitrateExceededWithValues(
    String fileBitrate,
    String maxBitrate,
  ) {
    return 'Filens bitrate ($fileBitrate) overskrider strømmegrensen som er satt på serveren ($maxBitrate).';
  }

  @override
  String get transcodeBitrateHint =>
      'Tips: Øk «Maks strømmebitrate» i avspillingsinnstillingene for å tillate direktestrømming.';

  @override
  String get transcodeResolutionHint =>
      'Tips: Øk «Maksimal oppløsning» i avspillingsinnstillingene for å tillate direktestrømming.';

  @override
  String get transcodeVideoRangeNotSupported =>
      'Videoens dynamiske område (f.eks. Dolby Vision / HDR) støttes ikke av denne skjermen.';

  @override
  String get transcodeDolbyVisionProfile7ElDisabled =>
      'Direkteavspilling av forbedringslaget i Dolby Vision Profile 7 er deaktivert.';

  @override
  String get transcodeDolbyVisionProfile7ElHint =>
      'Tips: Aktiver «Direkteavspilling av Dolby Vision Profile 7» i avspillingsinnstillingene hvis skjermen din støtter det.';

  @override
  String get transcodeDolbyVisionFallbackPreferenceTranscode =>
      'Transkoding foretrekkes som reserveløsning for Dolby Vision ifølge brukerinnstillingene.';

  @override
  String get transcodeDolbyVisionFallbackHint =>
      'Tips: Sett «Dolby Vision-reserveløsning» til «Spill av som HDR10» i avspillingsinnstillingene for å unngå transkoding.';

  @override
  String get transcodeDisplayReportsNoHdr =>
      'Den tilkoblede skjermen rapporterer ikke støtte for HDR eller Dolby Vision.';

  @override
  String get transcodeDisplayLacksHdr10ForFallback =>
      'Den tilkoblede skjermen mangler HDR10-støtte som kreves for Dolby Vision-reserveløsning.';

  @override
  String get transcodeAudioSampleRateNotSupported =>
      'Samplingsfrekvensen for lyd støttes ikke.';

  @override
  String get transcodeAudioBitDepthNotSupported =>
      'Bitdybde for lyd støttes ikke.';

  @override
  String get transcodeRefFramesNotSupported =>
      'Antall referanserammer i videoen overskrider spillerens grenser.';

  @override
  String get transcodeAnamorphicVideoNotSupported =>
      'Anamorfisk video støttes ikke.';

  @override
  String get transcodeInterlacedVideoNotSupported =>
      'Linjeflettet video støttes ikke.';

  @override
  String get transcodeSecondaryAudioNotSupported =>
      'Sekundær lydstrøm krever transkoding.';

  @override
  String get transcodeDirectPlayError =>
      'Direkteavspilling støttes ikke for dette medieformatet.';

  @override
  String get sortServerOrder => 'Serverrekkefølge';

  @override
  String get sortAlphabetical => 'Alfabetisk';

  @override
  String get sortReleaseAscending => 'Utgivelsesrekkefølge (stigende)';

  @override
  String get sortReleaseDescending => 'Utgivelsesrekkefølge (synkende)';

  @override
  String get sortCustomDragDrop => 'Egendefinert (dra og slipp)';

  @override
  String sortCurrent(String option) {
    return 'Sortering: $option';
  }

  @override
  String get playlistSortOptions => 'Sorteringsalternativer for spilleliste';

  @override
  String playlistSortPill(String sort) {
    return 'Sortering: $sort';
  }

  @override
  String playlistFilterPill(String filter) {
    return 'Filter: $filter';
  }

  @override
  String get resetSort => 'Tilbakestill sortering';

  @override
  String rewatchSeasonEpisode(int season, int episode) {
    return 'Se S$season:E$episode på nytt';
  }

  @override
  String get rewatchPlaylist => 'Se spillelisten på nytt';

  @override
  String get noSubtitlesFound => 'Fant ingen undertekster.';

  @override
  String get adminControls => 'Adminkontroller';

  @override
  String get impellerRendering => 'Gjengivelsesmotor (Impeller)';

  @override
  String get impellerRenderingSubtitle =>
      'Impeller er Flutters moderne GPU-gjengiver som gir jevnere animasjoner og mindre hakking. På enkelte TV-bokser og eldre GPU-er kan den forårsake feil eller svart video – slå den av hvis du opplever det. Automatisk velger den beste standardinnstillingen for enheten din. Start Moonfin på nytt for å ta i bruk endringen.';

  @override
  String get impellerAuto => 'Automatisk';

  @override
  String get impellerOn => 'På';

  @override
  String get impellerOff => 'Av';

  @override
  String get impellerRestartTitle => 'Omstart kreves';

  @override
  String get impellerRestartMessage =>
      'Moonfin må startes på nytt for å endre gjengivelsesmotoren. Lukk appen nå, og åpne den igjen for å ta i bruk endringen.';

  @override
  String get impellerCloseNow => 'Lukk appen nå';

  @override
  String get adminRefreshLibrary => 'Oppdater bibliotek';

  @override
  String get adminRefreshAllLibraries => 'Oppdater alle biblioteker';

  @override
  String get adminRepoSortDateOldest => 'Lagt til (eldste først)';

  @override
  String get adminRepoSortDateNewest => 'Lagt til (nyeste først)';

  @override
  String get adminRepoSortNameAsc => 'Alfabetisk (A til Å)';

  @override
  String get adminRepoSortNameDesc => 'Alfabetisk (Å til A)';

  @override
  String adminAnalyticsLoadingProgress(int percentage) {
    return 'Laster inn serveranalyse... $percentage %';
  }

  @override
  String get adminLibChapterImageResolutionMatchSource => 'Samme som kilden';

  @override
  String get imdbTop250Movies => 'IMDb topp 250 filmer';

  @override
  String get imdbTop250TvShows => 'IMDb topp 250 TV-serier';

  @override
  String get imdbMostPopularMovies => 'IMDb mest populære filmer';

  @override
  String get imdbMostPopularTvShows => 'IMDb mest populære TV-serier';

  @override
  String get imdbLowestRatedMovies => 'IMDb lavest rangerte filmer';

  @override
  String get imdbTopEnglishMovies => 'IMDb topprangerte engelske filmer';

  @override
  String get addToWatchlist => 'Legg til i visningslisten';

  @override
  String get removeFromWatchlist => 'Fjern fra visningslisten';

  @override
  String get watchlistUpdateFailed => 'Kunne ikke oppdatere visningslisten';

  @override
  String get adminSearchParameters => 'Søkeparametere';

  @override
  String get adminCurrentMetadata => 'Nåværende metadata';

  @override
  String get adminLabelYear => 'År';

  @override
  String get adminReplaceImages => 'Erstatt eksisterende bilder';

  @override
  String get adminBackToSearch => 'Tilbake til søkekriterier';

  @override
  String get grouping => 'Gruppering';

  @override
  String get groupByType => 'Grupper etter type';

  @override
  String get playlistTypes => 'Spillelistetyper';

  @override
  String get playlistTypeVideo => 'Video';

  @override
  String get playlistTypeMusicVideo => 'Musikkvideo';

  @override
  String get playlistTypeAudio => 'Lyd (musikk)';

  @override
  String get playlistTypeAudiobook => 'Lydbok';

  @override
  String get playlistTypeBook => 'Bok';

  @override
  String get playlistTypePhoto => 'Bilde';

  @override
  String get playlistTypeMixed => 'Blandet';

  @override
  String get videoPlaylistsSection => 'Videospillelister';

  @override
  String get musicVideoPlaylistsSection => 'Spillelister for musikkvideoer';

  @override
  String get audioPlaylistsSection => 'Lydspillelister';

  @override
  String get audiobookPlaylistsSection => 'Spillelister for lydbøker';

  @override
  String get bookPlaylistsSection => 'Spillelister for bøker';

  @override
  String get photoPlaylistsSection => 'Bildespillelister';

  @override
  String get mixedPlaylistsSection => 'Blandede spillelister';

  @override
  String get currentTime => 'Gjeldende tid';

  @override
  String get playbackTimeDisplay => 'Tid på fremdriftslinje';

  @override
  String get settingsPlaybackTimeDisplayDescription =>
      'Velg hvilke tidsangivelser som vises rundt fremdriftslinjen for avspilling.';

  @override
  String get playbackTimeTotal => 'Total varighet';

  @override
  String get playbackTimeRemaining => 'Gjenstående tid';

  @override
  String get playbackTimeEndsAt => 'Slutter';

  @override
  String get playbackTimeElapsed => 'Medgått tid';

  @override
  String get playbackTimeVideoSection => 'Videospiller';

  @override
  String get playbackTimeMusicSection => 'Musikkspiller';

  @override
  String get playbackTimeSlotDescription =>
      'Velg hva som skal vises her, eller skjul det.';

  @override
  String get playbackTimeAboveBarLeft => 'Over linjen, venstre';

  @override
  String get playbackTimeAboveBarCenter => 'Over linjen, midtstilt';

  @override
  String get playbackTimeAboveBarRight => 'Over linjen, høyre';

  @override
  String get playbackTimeBelowBarLeft => 'Under linjen, venstre';

  @override
  String get playbackTimeBelowBarCenter => 'Under linjen, midtstilt';

  @override
  String get playbackTimeBelowBarRight => 'Under linjen, høyre';

  @override
  String get settingsMusicPlaybackTimeDescription =>
      'Velg hva som skal vises på høyre side av fremdriftslinjen for musikk.';

  @override
  String get groupByTitle => 'Grupper etter';

  @override
  String get groupByDecade => 'Tiår (år)';

  @override
  String get groupByParentalRating => 'Aldersgrense';

  @override
  String get groupByStudio => 'Studio';

  @override
  String get showAlphabeticalFilters => 'Vis alfabetet';

  @override
  String get libraryFolderView => 'Mappevisning';

  @override
  String get personalRatingStyle => 'Stil for personlig vurdering';

  @override
  String get personalRatingThumbs => 'Liker / liker ikke';

  @override
  String get personalRatingStars => '5 stjerner';

  @override
  String get personalRatingNumeric => 'Tallvurdering av 10';

  @override
  String get personalRatingIntervals => 'Vurderingsintervaller';

  @override
  String get personalRatingIntervalWhole => 'Hele (1)';

  @override
  String get personalRatingIntervalHalf => 'Halve (0,5)';

  @override
  String get personalRatingIntervalQuarter => 'Kvarte (0,25)';

  @override
  String get rate => 'Vurder';

  @override
  String get like => 'Liker';

  @override
  String get dislike => 'Liker ikke';

  @override
  String get personalRatingClear => 'Fjern vurdering';

  @override
  String get personalRatingRated => 'Vurdert';

  @override
  String get personalRatingMine => 'Min vurdering';

  @override
  String get personalRatingSaveFailed => 'Kunne ikke lagre vurderingen';

  @override
  String get increase => 'Øk';

  @override
  String get decrease => 'Reduser';

  @override
  String personalRatingOutOfTen(String rating) {
    return '$rating / 10';
  }

  @override
  String personalRatingOutOfFive(String rating) {
    return '$rating / 5';
  }

  @override
  String get filterInProgress => 'Påbegynt';

  @override
  String get filterUnreleased => 'Ikke utgitt';

  @override
  String get filterTrailers => 'Trailere';

  @override
  String get filterExtras => 'Ekstramateriale';

  @override
  String get filterThemeSongs => 'Temamusikk';

  @override
  String get filterThemeVideos => 'Temavideoer';

  @override
  String get source => 'Kilde';

  @override
  String get years => 'År';

  @override
  String get audioLanguage => 'Lydspråk';

  @override
  String get subtitleLanguage => 'Undertekstspråk';

  @override
  String get clearFilters => 'Fjern filtre';

  @override
  String get seerrShortcutsRow => 'Bla i Seerr';

  @override
  String get seerrReleased => 'Utgitt';

  @override
  String get seerrMinRating => 'Minimumsvurdering';

  @override
  String get seerrMinVotes => 'Minimum antall stemmer';

  @override
  String get seerrOriginalLanguage => 'Originalspråk';

  @override
  String get seerrRuntime => 'Kjøretid';

  @override
  String get seerrStatusReturning => 'Tilbakevendende';

  @override
  String get seerrStatusPlanned => 'Planlagt';

  @override
  String get seerrStatusInProduction => 'I produksjon';

  @override
  String get seerrStatusCanceled => 'Avbrutt';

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
  String get subtitleHdrSeparate => 'Egen HDR-stil';

  @override
  String get subtitleHdrSeparateSubtitle =>
      'Hvitt er mye lysere i HDR enn i SDR, så med en dempet stil her unngår du blending';

  @override
  String get subtitleBold => 'Fet tekst';

  @override
  String get subtitleStrokeWidth => 'Tykkelse på tekstomriss';

  @override
  String get subtitleFont => 'Skrifttype';

  @override
  String get subtitleFontDescription =>
      'Skrifttyper lastes ned fra Google Fonts første gang du velger dem';

  @override
  String subtitleFontDownloadFailed(String font) {
    return 'Kunne ikke laste ned $font';
  }

  @override
  String get subtitleShadow => 'Tekstskygge';

  @override
  String get subtitleShadowIntensity => 'Skyggestyrke';

  @override
  String get subtitleShadowOffset => 'Skyggeforskyvning';

  @override
  String get subtitleShadowBlur => 'Skyggeuskarphet';

  @override
  String get scrollSensitivity => 'Rullefølsomhet';

  @override
  String get scrollSensitivitySubtitle =>
      'Hvor langt ett hakk på musehjulet ruller';

  @override
  String get mediaDetailsAndSpoilers => 'Mediedetaljer og spoilere';

  @override
  String get openTrailersExternally => 'Åpne trailere i ekstern app';

  @override
  String get openTrailersExternallySubtitle =>
      'Trailere åpnes i YouTube-appen eller nettleseren i stedet for den innebygde avspilleren';

  @override
  String get hideDetailsMediaDescription => 'Skjul mediebeskrivelse';

  @override
  String get hideDetailsMediaDescriptionSubtitle =>
      'Skjul beskrivelsen av filmen eller episoden.';

  @override
  String get toggleMediaDescriptionVisibility =>
      'Vis eller skjul mediebeskrivelser';

  @override
  String get toggleMediaDescriptionVisibilityDescription =>
      'Skjul mediebeskrivelser på ulike detaljsider.';

  @override
  String get mediaDescriptionVisibilityTitle =>
      'Synlighet for mediebeskrivelser';

  @override
  String get hideMediaDescriptionMovie => 'Filmsider';

  @override
  String get hideMediaDescriptionMovieSubtitle =>
      'Skjul beskrivelser på detaljsider for filmer';

  @override
  String get hideMediaDescriptionShow => 'Seriesider';

  @override
  String get hideMediaDescriptionShowSubtitle =>
      'Skjul beskrivelser på detaljsider for TV-serier';

  @override
  String get hideMediaDescriptionSeason => 'Sesongsider';

  @override
  String get hideMediaDescriptionSeasonSubtitle =>
      'Skjul beskrivelser på detaljsider for sesonger';

  @override
  String get hideMediaDescriptionEpisode => 'Episodesider';

  @override
  String get hideMediaDescriptionEpisodeSubtitle =>
      'Skjul beskrivelser på detaljsider for episoder, i episodelister for sesonger og i spillerpanelet';

  @override
  String get hideMediaDescriptionBoxSet => 'Samlingssider';

  @override
  String get hideMediaDescriptionBoxSetSubtitle =>
      'Skjul beskrivelser på sider for samlinger og bokssett';

  @override
  String get detailUseSeriesThumbnails => 'Bruk seriens miniatyrbilder';

  @override
  String get detailUseSeriesThumbnailsSubtitle =>
      'Erstatt alle miniatyrbilder på den klassiske detaljsiden med seriens miniatyrbilde';

  @override
  String get minimalistEpisodeDetails => 'Episodedetaljer for Minimalistisk';

  @override
  String get minimalistEpisodeDetailsSubtitle =>
      'Vis beskrivelse, spilletid og fremdrift for hver episode på episodekortene i Minimalistisk.';

  @override
  String get hideHomeMediaDescription => 'Skjul mediebeskrivelse';

  @override
  String get hideHomeMediaDescriptionSubtitle =>
      'Skjul beskrivelsen av filmen eller episoden.';

  @override
  String get hideHomeWatchProgress => 'Skjul fremdrift';

  @override
  String get hideHomeWatchProgressSubtitle =>
      'Skjul fremdriftslinjen på plakater du har begynt å se.';

  @override
  String get hideHomeUnwatchedCount => 'Skjul antall usette';

  @override
  String get hideHomeUnwatchedCountSubtitle =>
      'Skjul merket som viser hvor mange episoder du har igjen å se.';

  @override
  String get continueWatchingAndNextUpHeader => 'Fortsett å se og Neste';

  @override
  String get setupSkip => 'Hopp over oppsett';

  @override
  String get setupNavbarQuestion => 'Hvor skal navigasjonsfeltet plasseres?';

  @override
  String get setupMediaBarQuestion =>
      'Hvordan skal toppen av Hjem-skjermen se ut?';

  @override
  String get setupHomeRowsQuestion => 'Hvordan skal radene dine se ut?';

  @override
  String get setupDetailQuestion =>
      'Hvordan skal en film eller serie se ut når du åpner den?';

  @override
  String get setupTourQuestion => 'Alt er klart. Her er hva mer du finner.';

  @override
  String get setupPlaybackLanguages => 'Avspillingsspråk';

  @override
  String get setupOptional => 'Valgfritt';

  @override
  String get setupStyleClassic => 'Klassisk';

  @override
  String get setupStyleModern => 'Moderne';

  @override
  String get setupRowsClassicHint =>
      'Kompakt. Flere rader på skjermen samtidig.';

  @override
  String get setupRowsModernHint => 'Større kort med titler under.';

  @override
  String get setupRowsCarouselHint =>
      'Plakater med et stort detaljpanel under.';

  @override
  String get setupDetailClassicHint => 'Alt midtstilt i én kolonne.';

  @override
  String get setupDetailModernHint =>
      'Filmatisk, med faner for skuespillere og ekstramateriale.';

  @override
  String get setupStyleSpotlight => 'Rampelys';

  @override
  String get setupDetailSpotlightHint =>
      'Toppbildet i fokus, med popup-kort for skuespillere og ekstramateriale.';

  @override
  String get setupStyleNouveau => 'Nouveau';

  @override
  String get setupDetailNouveauHint =>
      'Fullskjerm med seksjoner under hverandre i stedet for faner.';

  @override
  String get setupStyleMinimalist => 'Minimalistisk';

  @override
  String get setupDetailMinimalistHint =>
      'Bilde, én avspillingsknapp og episodene.';

  @override
  String get setupStyleStage => 'Scene';

  @override
  String get setupDetailStageHint =>
      'Plakaten fremst, med avspillingsknappen under og detaljene ved siden av.';

  @override
  String get setupStylePremiere => 'Premiere';

  @override
  String get setupDetailPremiereHint =>
      'Tittelen midtstilt over et bakgrunnsbilde i fullskjerm, med alt annet lenger ned på siden.';

  @override
  String get setupStyleQuickLook => 'Hurtigvisning';

  @override
  String get setupDetailQuickLookHint =>
      'En meny over skjermen du var på, med avspillingsknapp og det grunnleggende, og en full side ett trykk unna.';

  @override
  String get setupStyleFrost => 'Frost';

  @override
  String get setupDetailFrostHint =>
      'Tittelen i et glassvindu over et uskarpt bakgrunnsbilde, med faner under knappene.';

  @override
  String get setupStyleMarquee => 'Marquee';

  @override
  String get setupDetailMarqueeHint =>
      'Opplyste faner over tittelen, en billett for å spille av, og hver del av siden i sin egen fane.';

  @override
  String get marqueeNowShowing => 'Vises nå';

  @override
  String get marqueeDirectorsWriters => 'Regissører og manusforfattere';

  @override
  String get marqueePartOf => 'Del av';

  @override
  String marqueeEpisodeNumber(int episode) {
    return 'E$episode';
  }

  @override
  String marqueeEpisodeRange(int first, int last) {
    return 'E$first-$last';
  }

  @override
  String get marqueeDirectPlayYes => 'Direkteavspilling på denne enheten';

  @override
  String get marqueeEpisodeDetails => 'Episodedetaljer';

  @override
  String get marqueeOpenSeason => 'Åpne sesong';

  @override
  String get marqueeNowReading => 'Leses nå';

  @override
  String marqueeSeriesBook(String series, int number) {
    return '$series, bok $number';
  }

  @override
  String marqueeChapterOf(int number, int count) {
    return 'Kapittel $number av $count';
  }

  @override
  String get marqueePerson => 'Person';

  @override
  String marqueeInTitles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'I $count titler',
      one: 'I 1 tittel',
    );
    return '$_temp0';
  }

  @override
  String get marqueeComingSoon => 'Kommer snart';

  @override
  String get marqueeNotInLibrary => 'Ikke i biblioteket ditt';

  @override
  String marqueeRequestedOn(String date) {
    return 'Forespurt $date';
  }

  @override
  String get marqueeArtist => 'Artist';

  @override
  String marqueeItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementer',
      one: '1 element',
    );
    return '$_temp0';
  }

  @override
  String marqueeFilmCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count filmer',
      one: '1 film',
    );
    return '$_temp0';
  }

  @override
  String marqueeFilmOf(int position, int count) {
    return '$position av $count';
  }

  @override
  String marqueeInLibrary(int count) {
    return '$count i biblioteket ditt';
  }

  @override
  String get marqueeDirectPlayNo => 'Transkodes på denne enheten';

  @override
  String get setupNavbarStyleQuestion => 'Hvordan skal bunnlinjen se ut?';

  @override
  String get setupTopNavbarStyleQuestion => 'Hvordan skal topplinjen se ut?';

  @override
  String get setupSidebarStyleQuestion => 'Hvordan skal sidepanelet se ut?';

  @override
  String get setupNavbarStyleDockHint =>
      'En flytende kapsel med etiketter under hver fane.';

  @override
  String get setupNavbarStyleSplitHint =>
      'Søk får sin egen knapp, og linjen krymper mens du ruller.';

  @override
  String get setupNavbarStyleStripHint =>
      'En linje i full bredde langs bunnen.';

  @override
  String get setupPickALook => 'Velg stil';

  @override
  String get setupTourMoreHeader => 'Mer venter i Innstillinger';

  @override
  String get setupTourBulletRequests => 'Seerr-forespørsler';

  @override
  String get setupTourBulletThemes => 'Egendefinerte temaer';

  @override
  String get setupTourBulletDownloads => 'Nedlastinger uten nett';

  @override
  String get setupTourBulletMore => 'Og mye mer';

  @override
  String setupStepOf(int current, int total) {
    return 'Trinn $current av $total';
  }

  @override
  String get setupCurrent => 'Gjeldende';

  @override
  String get setupMoonbaseTitle => 'Legg til Moonbase til din server';

  @override
  String get setupMoonbaseHint =>
      'En gratis server plugin som låser opp mer av Moonfin';

  @override
  String get setupMoonbaseIntro =>
      'Moonbase er gratis og kjører på serveren din. Med Moonbase får Moonfin:';

  @override
  String get setupMoonbaseAskAdmin =>
      'Bare en serveradministrator kan installere det. Send dem denne lenken.';

  @override
  String get setupMoonbaseManualSteps =>
      'Installasjonen krever noen trinn på serveren din. Du finner dem på denne lenken.';

  @override
  String get setupMoonbaseInstalling => 'Installerer Moonbase...';

  @override
  String get setupMoonbaseInstalled =>
      'Moonbase er installert. Moonbase aktiveres når serveren starter på nytt, noe som stopper alt som spilles av akkurat nå.';

  @override
  String get setupMoonbaseRestarting =>
      'Serveren starter på nytt. Moonbase slås på når den er tilbake.';

  @override
  String get moonbaseFeatureSync =>
      'Innstillinger synkronisert på tvers av enhetene dine';

  @override
  String get moonbaseFeatureRatings =>
      'Ekstra vurderinger og anmeldelser fra TMDB';

  @override
  String get moonbaseFeatureRows =>
      'Egendefinerte rader fra favorittlistene dine';

  @override
  String get moonbaseFeatureGames => 'Retrospill med synkroniserte lagringer';

  @override
  String get moonbaseFeatureCalendar => 'En kalender med hva som kommer';

  @override
  String get moonbaseFeatureCollections =>
      'Din egen rekkefølge for hver samling';

  @override
  String get moonbaseFeatureMessages => 'Meldinger fra serveradministratoren';

  @override
  String setupMoonbaseInstallFailed(String error) {
    return 'Moonbase kunne ikke installeres. $error';
  }

  @override
  String get setupTvHint =>
      'Opp og ned for å forhåndsvise · OK for å velge · Tilbake to ganger for å hoppe over';

  @override
  String get setupNavbarTopHint => 'Faner øverst på skjermen.';

  @override
  String get setupNavbarLeftHint =>
      'En tynn meny med ikoner nede på venstre side.';

  @override
  String get setupNavbarBottomHint =>
      'Faner langs bunnen, innen rekkevidde for tommelen.';

  @override
  String get setupMediaBarMoonfinHint =>
      'Stort bakgrunnsbilde med tittel, detaljer og sammendrag lagt over.';

  @override
  String get setupMediaBarMakdHint =>
      'Stort bakgrunnsbilde med en stor tittellogo i fokus.';

  @override
  String get setupMediaBarBookshelfHint =>
      'Titler stilt opp som bokrygger, med den fremhevede vendt fremover.';

  @override
  String get setupMediaBarGalleryHint =>
      'Den fremhevede tittelen utvidet, med de neste på rekke ved siden av.';

  @override
  String get setupMediaBarBannerHint =>
      'En kortere banner over dine rader, så mer av de kan få plass på skjermen.';

  @override
  String get setupMediaBarAyaHint =>
      'Bilder først i et innrammet panel, med radene dine rett under.';

  @override
  String get setupMediaBarOffHint =>
      'Intet fremhevet område. Hjem åpner rett på radene dine.';

  @override
  String get runSetupAgain => 'Kjør oppsettet på nytt';

  @override
  String get serverMessages => 'Meldinger';

  @override
  String get serverMessagesEmpty => 'Ingen meldinger fra serveren din ennå';

  @override
  String get serverMessagesMarkAllRead => 'Merk alle som lest';

  @override
  String get serverMessagesShowButton => 'Vis meldingsknapp';

  @override
  String get serverMessagesShowButtonSubtitle =>
      'Legger til en knapp i menyen for meldinger sendt av serveradministratoren din';

  @override
  String get showBookDiscoverTab => 'Vis utforskning i bokbibliotek';

  @override
  String get showBookDiscoverTabDescription =>
      'Bla gjennom titler fra Open Library og LibriVox i bok- og lydbokbibliotekene dine';

  @override
  String get bookFoldersAsSeries => 'Behandle bokmapper som serier';

  @override
  String get bookFoldersAsSeriesDescription =>
      'Behandle mapper med bøker som serier i stedet for å basere seg på metadata for hver enkelt bok';

  @override
  String get autoDownloadNewEpisodes => 'Last ned nye episoder automatisk';

  @override
  String get autoDownloadStop => 'Stopp automatisk nedlasting';

  @override
  String autoDownloadKeepUnwatchedSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Laster ned nye episoder, opptil $count usette om gangen',
      one: 'Laster ned nye episoder, opptil 1 usett om gangen',
      zero: 'Laster ned alle nye episoder',
    );
    return '$_temp0';
  }

  @override
  String autoDownloadStopSubtitle(String quality) {
    return 'På • $quality';
  }

  @override
  String get autoDownloadTranscodedForegroundNote =>
      'Transkodede kvaliteter lastes bare ned mens Moonfin er åpen. Originalkvalitet lastes også ned i bakgrunnen.';

  @override
  String get autoDownloadTranscodedRunningNote =>
      'Transkodede nedlastinger kan ikke gjenopptas etter et avbrudd og starter på nytt fra begynnelsen. Originalkvalitet kan gjenopptas.';

  @override
  String get autoDownloadForegroundOnly =>
      'Lastes bare ned mens Moonfin er åpen';

  @override
  String get autoDownloadQualityTitle => 'Kvalitet for automatisk nedlasting';

  @override
  String autoDownloadEnabledFor(String title) {
    return 'Automatisk nedlasting aktivert for $title';
  }

  @override
  String autoDownloadStoppedFor(String title) {
    return 'Automatisk nedlasting stoppet for $title';
  }

  @override
  String get smartDownloadsSection => 'Smarte nedlastinger';

  @override
  String get smartDownloadsEnable => 'Last ned neste episoder';

  @override
  String get smartDownloadsEnableDescription =>
      'Når du ser ferdig en episode på hvilken som helst enhet, laster Moonfin ned de neste. Episoder som lastes ned, slettes når de er sett.';

  @override
  String get smartDownloadsKeepReady => 'Episoder som beholdes nedlastet';

  @override
  String smartDownloadsKeepReadySubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Holder de neste $count episodene nedlastet',
      one: 'Holder neste episode nedlastet',
    );
    return '$_temp0';
  }

  @override
  String get smartDownloadsKeepReadyLowered =>
      'Episoder som allerede er lastet ned, blir værende på enheten din. Det nye antallet gjelder for fremtidige nedlastinger.';

  @override
  String get autoDownloadSection => 'Automatiske nedlastinger';

  @override
  String get autoDownloadEnable => 'Aktiver automatiske nedlastinger';

  @override
  String get autoDownloadEnableSubtitle =>
      'Laster ned nye episoder av seriene du følger. Eksisterende episoder kan fortsatt lastes ned manuelt.';

  @override
  String get autoDownloadKeepUnwatched => 'Behold usette episoder';

  @override
  String get autoDownloadKeepAll => 'Alle';

  @override
  String get autoDownloadDelete => 'Slett nedlastede episoder';

  @override
  String get autoDownloadDeleteFollowedSubtitle =>
      'Når episoder som er lastet ned for serier du følger, skal fjernes etter at du har sett dem';

  @override
  String get removeWatchedDownloads => 'Fjern sette nedlastinger';

  @override
  String get removeWatchedDownloadsSubtitle =>
      'Når episoder og filmer du selv har lastet ned, skal fjernes. Bare de du ser etter at du slår på dette, fjernes';

  @override
  String get removeWatchedAsk => 'Spør meg';

  @override
  String get deleteFinishedDownloadTitle => 'Slette denne nedlastingen?';

  @override
  String deleteFinishedDownloadMessage(String title) {
    return 'Du har sett ferdig $title. Slett nedlastingen for å frigjøre plass, eller behold den og ikke spør igjen.';
  }

  @override
  String get notNow => 'Ikke nå';

  @override
  String get keepDownloaded => 'Behold nedlastet';

  @override
  String get keepDownloadedSubtitle =>
      'Fjern aldri automatisk etter at det er sett';

  @override
  String get autoDownloadDeleteNever => 'Aldri';

  @override
  String get autoDownloadDeleteImmediately => 'Rett etter at det er sett';

  @override
  String get autoDownloadDeleteAfterDay => '1 dag etter at det er sett';

  @override
  String get autoDownloadDeleteAfterWeek => '1 uke etter at det er sett';

  @override
  String get autoDownloadBackgroundRefresh => 'Sjekk i bakgrunnen';

  @override
  String get autoDownloadBackgroundRefreshSubtitle =>
      'La systemet se etter nye episoder jevnlig mens Moonfin er lukket';

  @override
  String get autoDownloadBackgroundRefreshDenied =>
      'Bakgrunnsoppdatering er deaktivert for Moonfin. Aktiver den i iOS-innstillingene.';

  @override
  String get autoDownloadBackgroundRestrictedAndroid =>
      'Bakgrunnsbruk er begrenset for Moonfin i Android-innstillingene.';

  @override
  String get autoDownloadCheckNow => 'Sjekk nå';

  @override
  String get autoDownloadChecking => 'Sjekker...';

  @override
  String get autoDownloadNeverChecked => 'Ikke sjekket ennå';

  @override
  String autoDownloadLastCheck(String when, int queued) {
    String _temp0 = intl.Intl.pluralLogic(
      queued,
      locale: localeName,
      other: '$queued episoder i kø',
      one: '1 episode i kø',
      zero: 'ingenting nytt',
    );
    return 'Sist sjekket $when: $_temp0';
  }

  @override
  String autoDownloadLastCheckFailed(String when, String error) {
    return 'Siste sjekk $when mislyktes: $error';
  }

  @override
  String get autoDownloadFollowedSeries => 'Fulgte serier';

  @override
  String get autoDownloadNoSubscriptions =>
      'Åpne en serie og velg «Last ned nye episoder automatisk» fra nedlastingsmenyen';

  @override
  String get autoDownloadRemove => 'Slutt å følge';

  @override
  String get autoDownloadStorageFull => 'Ikke nok lagringsplass';

  @override
  String get autoDownloadWaitingForWifi => 'Venter på Wi-Fi';

  @override
  String get downloadNotificationRunning => 'Laster ned';

  @override
  String downloadNotificationRunningBatch(int done, int total) {
    return 'Laster ned ($done/$total)';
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
      other: 'Nedlastinger fullført',
      one: 'Nedlasting fullført',
    );
    return '$_temp0';
  }

  @override
  String downloadNotificationSaved(String name) {
    return '$name lagret for bruk uten nett';
  }

  @override
  String downloadNotificationSavedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementer lagret for bruk uten nett',
      one: '1 element lagret for bruk uten nett',
    );
    return '$_temp0';
  }

  @override
  String downloadNotificationSeriesEpisodes(String series, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count episoder',
      one: '1 episode',
    );
    return '$series: $_temp0';
  }

  @override
  String get downloadNotificationFailedTitle => 'Nedlasting mislyktes';

  @override
  String downloadNotificationFailedBody(String name, String error) {
    return '$name: $error';
  }

  @override
  String get serverMessagesNotificationTitle => 'Ekstern melding';

  @override
  String get serverMessagesNotificationReceived => 'Melding mottatt';

  @override
  String get downloadStorageLimitReached =>
      'Lagringsgrensen er nådd. Frigjør plass eller øk grensen.';

  @override
  String downloadNotEnoughStorage(String needed, String free) {
    return 'Ikke nok lagringsplass: $needed trengs, $free ledig';
  }

  @override
  String get autoDownloadStorageFullTitle =>
      'Ikke nok lagringsplass til nye episoder';

  @override
  String autoDownloadStorageFullBody(int count, String name, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count episoder venter på plass.',
      one: '$name trenger $size.',
    );
    return '$_temp0 Frigjør plass eller øk nedlastingsgrensen.';
  }

  @override
  String get pageTransitions => 'Sideoverganger';

  @override
  String get pageTransitionsSubtitle =>
      'Justerer overtoningstiden når du navigerer mellom sider';

  @override
  String get navigationSpeed => 'Navigeringshastighet';

  @override
  String get navigationSpeedSubtitle =>
      'Justerer hvor raskt fokusmarkeringen flyttes mellom elementer og rader';

  @override
  String get modernCardsTransitionSpeed =>
      'Overgangshastighet for moderne kort';

  @override
  String get modernCardsTransitionSpeedSubtitle =>
      'Endre animasjonshastighet når du utvider moderne kort';

  @override
  String get animationSpeedExtraSlow => 'Ekstra sakte';

  @override
  String get animationSpeedSlow => 'Langsom';

  @override
  String get animationSpeedMedium => 'Middels';

  @override
  String get animationSpeedFast => 'Rask';

  @override
  String get animationSpeedOff => 'Av';

  @override
  String get pageTransitionFadeNone => 'Ingen overtoning';

  @override
  String get pageTransitionFadeShort => 'Kort overtoning';

  @override
  String get pageTransitionFadeMedium => 'Middels overtoning';

  @override
  String get pageTransitionFadeLong => 'Lang overtoning';

  @override
  String get siriRemoteSwipeSensitivity => 'Sveipefølsomhet på berøringsflate';

  @override
  String get siriRemoteSwipeSensitivityDescription =>
      'Hvor langt fokus flyttes for hvert sveip på berøringsflaten på Siri Remote';

  @override
  String get appleTvHomeScreen => 'Apple TV-hjemskjerm';

  @override
  String get topShelf => 'Topphylle';

  @override
  String get topShelfDescription =>
      'Hva hjemskjermen på Apple TV viser over Moonfin-ikonet når det er valgt. Denne innstillingen lagres bare på denne enheten.';

  @override
  String get topShelfLatestMedia => 'Nyeste medier';

  @override
  String get topShelfAppBanner => 'Moonfin-banner';

  @override
  String get keepVideoClearOfDynamicIsland =>
      'Hold videoen unna Dynamic Island';

  @override
  String get keepVideoClearOfDynamicIslandDescription =>
      'I liggende visning dekker kamerahuset én kant av skjermen. Dette holder bildet unna det, som bare har betydning for videoer som er brede nok til å nå så langt.';

  @override
  String get bottomNavbarStyle => 'Stil på bunnlinjen';

  @override
  String get bottomNavbarStyleDock => 'Dock';

  @override
  String get bottomNavbarStyleSplit => 'Delt';

  @override
  String get bottomNavbarStyleStrip => 'Linje';

  @override
  String get bottomNavbarTabs => 'Faner på bunnlinjen';

  @override
  String get bottomNavbarTabsDescription =>
      'Fest opptil 3 faner mellom Hjem og Deg. Alt annet ligger i bunnlinjemenyen.';

  @override
  String get bottomNavbarTabsAutomatic => 'Automatisk';

  @override
  String get bottomNavbarTabsPinned => 'Festede';

  @override
  String get bottomNavbarTabsAvailable => 'Tilgjengelig';

  @override
  String get bottomNavbarTabsReset => 'Tilbakestill til automatisk';

  @override
  String get bottomNavbarTabsLimit =>
      'Du kan feste opptil 3 faner. Fjern én for å feste en annen.';

  @override
  String get bottomNavbarTabTurnedOff => 'Slått av under Knapper';

  @override
  String get bottomNavbarSplitSearchNote =>
      'Med stilen Delt har Søk alltid sin egen knapp.';

  @override
  String get bottomNavbarButtonsNote =>
      'Disse avgjør hva som vises i bunnlinjemenyen og hvilke faner du kan feste på bunnlinjen. Faner som allerede ligger på linjen, vises ikke her.';

  @override
  String get navYou => 'Du';

  @override
  String get cinemaSkipPrerolls => 'Hopp over-knapp i kinomodus';

  @override
  String get cinemaSkipPrerollsDescription =>
      'Vis en «Hopp over»-knapp under trailere, reklame og andre forfilmer i kinomodus.';

  @override
  String get detailsPage => 'Detaljside';

  @override
  String get storageAndDownloads => 'Lagring og nedlastinger';

  @override
  String get integrations => 'Integrasjoner';

  @override
  String get settingsSync => 'Synkronisering av innstillinger';

  @override
  String get settingsSyncSubtitle =>
      'Synkronisering via Moonbase-programtillegget og tilpasningsprofiler';

  @override
  String get navigationBar => 'Navigasjonslinje';

  @override
  String get homeRows => 'Rader';

  @override
  String get arrangeRows => 'Ordne rader';

  @override
  String get arrangeRowsSubtitle =>
      'Slå rader av og på, og flytt dem med Venstre og Høyre';

  @override
  String get homeRowsSubtitle => 'Slå rader av eller på, og endre rekkefølgen';

  @override
  String get rowOptions => 'Radalternativer';

  @override
  String get rowOptionsSubtitle => 'Sortering og innhold for hver rad';

  @override
  String get imageTypePerRow => 'Bildetype per rad';

  @override
  String get externalSources => 'Eksterne kilder';

  @override
  String get qualityAndDecoding => 'Kvalitet og dekoding';

  @override
  String get qualityAndDecodingSubtitle =>
      'Bitrate, oppløsning, dekoding, HDR og Dolby Vision';

  @override
  String get skippingAndAutoplay => 'Hopp over og automatisk avspilling';

  @override
  String get advancedPlayback => 'Avansert avspilling';

  @override
  String get advancedPlaybackSubtitle =>
      'Spillerruting, eksterne spillere og mpv';

  @override
  String get advancedPlaybackOpenInExternalPlayer => 'Åpne i ekstern spiller';

  @override
  String get advancedPlaybackTranscodeHigh =>
      'Transkodet strøm: Høy kvalitet (1080p)';

  @override
  String get advancedPlaybackTranscodeMedium =>
      'Transkodet strøm: Middels kvalitet (720p)';

  @override
  String get advancedPlaybackTranscodeLow =>
      'Transkodet strøm: Lav kvalitet (480p)';

  @override
  String get settingsAccountSubtitle =>
      'Pålogging, PIN-kode, barnemodus, foreldrekontroll og synkronisering av innstillinger';

  @override
  String get settingsGeneralSubtitle => 'Språk, klokke, inndata og ytelse';

  @override
  String get settingsAppearanceSubtitle =>
      'Navigasjon, hjemskjerm, biblioteker, detaljside og temaer';

  @override
  String get settingsHomeScreenSubtitle =>
      'Rader, medielinje, utseende og eksterne kilder';

  @override
  String get settingsLibrariesEntrySubtitle =>
      'Synlighet, rekkefølge og biblioteksider';

  @override
  String get settingsDetailsPageSubtitle =>
      'Oppsett, knapper, seksjoner, vurderinger og temamusikk';

  @override
  String get settingsPlaybackSubtitle =>
      'Spiller, kvalitet, lyd, undertekster, overhopping og fellesvisninger';

  @override
  String get settingsStorageSubtitle =>
      'Nedlastinger, lagringsplassering og hurtigbuffer for bilder';

  @override
  String get settingsServicesSubtitle => 'Seerr og prestasjonsmerker';

  @override
  String get settingsSignInSection => 'Pålogging';

  @override
  String get settingsFamilySection => 'Familie';

  @override
  String get settingsServersSection => 'Servere';

  @override
  String get settingsLanguageSection => 'Språk';

  @override
  String get settingsInputSection => 'Inndata';

  @override
  String get settingsMotionSection => 'Bevegelse';

  @override
  String get settingsContentsSection => 'Innhold';

  @override
  String get settingsLooksSection => 'Utseende';

  @override
  String get settingsAudioAndSubtitlesSection => 'Lyd og undertekster';

  @override
  String get settingsSkippingAndQueueSection => 'Hopp over og kø';

  @override
  String get settingsWatchTogetherSection => 'SyncPlay aktivert';

  @override
  String get settingsAdvancedSection => 'Avansert';

  @override
  String get settingsDecodingAndRenderingSection => 'Dekoding og gjengivelse';

  @override
  String get settingsAudioStreamSection => 'Lydspor';

  @override
  String get settingsAudioOutputSection => 'Lydutgang';

  @override
  String get settingsPassthroughSettingsSection =>
      'Innstillinger for lydgjennomslipp';

  @override
  String get settingsSeerrHomePageRowsSection => 'Seerr-rader på Hjem';

  @override
  String get settingsSavedCustomHomeRowsSection =>
      'Lagrede egendefinerte Hjem-rader';

  @override
  String get settingsRewatchSection => 'Se på nytt';

  @override
  String get favoritesSwitchViewSection => 'Bytt visning';

  @override
  String get playerSettingsSubtitle =>
      'Kontroller, spillerknapper, spoling og forhåndsvisning';

  @override
  String get siloPasswordChangeTitle => 'Velg et nytt passord';

  @override
  String get siloPasswordChangeMessage =>
      'Denne kontoen har et midlertidig passord. Velg et nytt for å fullføre påloggingen.';

  @override
  String get siloPasswordChangeNew => 'Nytt passord';

  @override
  String get siloPasswordChangeConfirm => 'Bekreft nytt passord';

  @override
  String get siloPasswordChangeSubmit => 'Endre passord';

  @override
  String siloPasswordChangeTooShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Bruk minst $count tegn',
      one: 'Bruk minst 1 tegn',
    );
    return '$_temp0';
  }

  @override
  String get siloPasswordChangeTooLong => 'Passordet er for langt';

  @override
  String get siloPasswordChangeMismatch => 'Passordene stemmer ikke overens';

  @override
  String get siloPasswordChangeSameAsTemporary =>
      'Velg et annet passord enn det midlertidige';

  @override
  String get siloPasswordChangeFailed =>
      'Kunne ikke endre passordet. Prøv igjen.';

  @override
  String get siloPasswordChangeUnavailable =>
      'Denne kontoen har et midlertidig passord, og denne serveren tillater ikke å endre det her. Endre det i Silos nettapp, og logg deretter på igjen.';

  @override
  String get siloPasswordChangedSignInAgain =>
      'Passordet ditt er endret. Logg på med det nye passordet.';

  @override
  String get siloServerRowSubtitle => 'Fra serveren din';

  @override
  String get playlistSortReleaseDate => 'Utgivelsesdato';

  @override
  String get playlistSortCriticRating => 'Kritikervurdering';

  @override
  String get playlistSortRuntime => 'Kjøretid';

  @override
  String get playlistSortLastPlayed => 'Sist spilt';

  @override
  String get playlistSortPlayCount => 'Antall avspillinger';

  @override
  String get playlistSortRandom => 'Tilfeldig';

  @override
  String playlistFilterActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aktive',
      one: '1 aktivt',
    );
    return '$_temp0';
  }

  @override
  String get playlistNoMatchingTracks =>
      'Ingen spor samsvarer med de aktive filtrene';

  @override
  String get librarySortPlaylistOrder => 'Rekkefølge i spilleliste';

  @override
  String get librarySortDateAdded => 'Dato lagt til';

  @override
  String get librarySortDateEpisodeAdded => 'Nyeste episode lagt til';

  @override
  String get librarySortParentalRating => 'Aldersgrense';

  @override
  String get librarySortMyRating => 'Min vurdering';

  @override
  String get librarySortAlbumArtist => 'Album Artist';

  @override
  String get librarySortAlbum => 'Album';

  @override
  String get librarySortArtist => 'Artist';

  @override
  String get librarySortTrackNumber => 'Spornummer';

  @override
  String get librarySortGenre => 'Sjanger';

  @override
  String get librarySortFoldersFirst => 'Mapper først';

  @override
  String get librarySortLength => 'Lengde';

  @override
  String get homeScreenBackdrop => 'Bakgrunnsbilde på Hjem-skjermen';

  @override
  String get homeScreenBackdropFullScreen => 'Fullskjerm';

  @override
  String get homeScreenBackdropCorner => 'Hjørne';

  @override
  String get homeScreenBackdropTop => 'Topp';

  @override
  String get detailsScreenBackdrop => 'Bakgrunnsbilde på detaljskjerm';

  @override
  String get shuffleBackdrops => 'Tilfeldige bakgrunnsbilder';

  @override
  String get shuffleBackdropsDescription =>
      'Vis bakgrunnsbilder i serverens eller tilfeldig rekkefølge';

  @override
  String get backdropDuration => 'Varighet for bakgrunnsbilde';

  @override
  String get detailsBackdropSize => 'Størrelse på bakgrunnsbilde';

  @override
  String get detailsBackdropFullScreen => 'Fullskjerm';

  @override
  String get detailsBackdropFit => 'Passe';

  @override
  String get libraryBackdrops => 'Bakgrunnsbilder i biblioteket';

  @override
  String get playbackInfoChannel => 'Kanal';

  @override
  String get playbackInfoProgram => 'Program';

  @override
  String get playbackInfoWhy => 'Årsak';

  @override
  String get playbackInfoServerCompatibilityCheck =>
      'Kompatibilitetssjekk for server';

  @override
  String get playbackInfoBitrateUnavailable => 'Bitrate ikke tilgjengelig';

  @override
  String get playbackInfoQualityLimit => 'Kvalitetsgrense';

  @override
  String get playbackInfoFrameRate => 'Bildefrekvens';

  @override
  String get playbackInfoDelivery => 'Levering';

  @override
  String get playbackInfoFile => 'Fil';

  @override
  String get playbackInfoTechnical => 'Teknisk';

  @override
  String get playbackInfoDevice => 'Enhet';

  @override
  String get playbackInfoAudioRoute => 'Lydutgang';

  @override
  String get playbackInfoSurround51 => '5.1 surround';

  @override
  String get playbackInfoSurround71 => '7.1 surround';

  @override
  String playbackInfoChannelCount(int count) {
    return '$count kanaler';
  }

  @override
  String get playbackInfoBurnedIn => 'Innbrent av serveren';

  @override
  String playbackInfoOriginal(String value, String original) {
    return '$value (opprinnelig $original)';
  }

  @override
  String playbackInfoConvertedFrom(String value, String source) {
    return '$value (konvertert fra $source)';
  }

  @override
  String playbackInfoResolutionConverted(
    String name,
    String size,
    String source,
  ) {
    return '$name ($size, konvertert fra $source)';
  }

  @override
  String get playbackInfoNoteDirectPlay =>
      'Spiller av originalfilen slik den er.';

  @override
  String get playbackInfoNoteDirectStream =>
      'Serveren pakker om filen uten å konvertere den.';

  @override
  String get playbackInfoNoteLiveRelay =>
      'Serveren videresender kanalen uten å konvertere den.';

  @override
  String playbackInfoFrameRateFrom(String rate, String source) {
    return '$rate fps ($source)';
  }

  @override
  String get playbackInfoRateSourceHeader => 'strømheader';

  @override
  String get playbackInfoRateSourceMeasured => 'målt';

  @override
  String get playbackInfoRateSourceServer => 'server';

  @override
  String get playbackInfoServerFrameRate => 'Bildefrekvens fra server';

  @override
  String get playbackInfoScan => 'Skanning';

  @override
  String get playbackInfoProgressive => 'Progressiv';

  @override
  String get playbackInfoInterlaced => 'Sammenflettet';

  @override
  String get playbackInfoRepeatedFields => 'Telecine (gjentatte felt)';

  @override
  String get playbackInfoHdmiOutput => 'HDMI-utgang';

  @override
  String playbackInfoDisplayMode(String width, String height, String rate) {
    return '$width×$height @ $rate Hz';
  }

  @override
  String get playbackInfoRateCorrections => 'Frekvenskorrigeringer';

  @override
  String get playbackInfoAudioOutput => 'Utgang';

  @override
  String playbackInfoPassthroughOf(String codec) {
    return 'Gjennomslipp ($codec)';
  }

  @override
  String playbackInfoDecodedTo(String channels) {
    return 'Dekodet ($channels)';
  }

  @override
  String get playbackInfoNoteTranscodeVideo =>
      'Serveren konverterer videoen slik at denne enheten kan spille den av.';

  @override
  String get playbackInfoNoteTranscodeAudio =>
      'Serveren konverterer lyden slik at denne enheten kan spille den av.';

  @override
  String get playbackInfoNoteTranscodeBoth =>
      'Serveren konverterer videoen og lyden slik at denne enheten kan spille dem av.';

  @override
  String get playbackInfoNoteTranscodeUnknown =>
      'Serveren konverterer denne filen slik at denne enheten kan spille den av.';

  @override
  String get playbackInfoNoteTranscodeVideoBitrate =>
      'Serveren konverterer videoen for å holde seg under strømmegrensen.';

  @override
  String get playbackInfoNoteTranscodeAudioBitrate =>
      'Serveren konverterer lyden for å holde seg under strømmegrensen.';

  @override
  String get playbackInfoNoteTranscodeBothBitrate =>
      'Serveren konverterer video og lyd for å holde seg under strømmegrensen.';

  @override
  String get playbackInfoNoteTranscodeUnknownBitrate =>
      'Serveren konverterer denne filen for å holde seg under strømmegrensen.';

  @override
  String get playbackInfoNoteOffline => 'Spiller av en nedlastet kopi.';

  @override
  String get playbackInfoWhyForced =>
      'Transkoding er påtvunget i innstillingene';

  @override
  String get playbackInfoWhyBitrate => 'Bitraten er over strømmegrensen';

  @override
  String get playbackInfoWhyContainer =>
      'Denne enheten kan ikke spille av denne filtypen';

  @override
  String get playbackInfoWhyVideo =>
      'Denne enheten kan ikke spille av dette videoformatet';

  @override
  String get playbackInfoWhyHdr =>
      'Denne enheten kan ikke vise dette HDR-formatet';

  @override
  String get playbackInfoWhyAudio =>
      'Denne enheten kan ikke spille av dette lydformatet';

  @override
  String get playbackInfoWhySubtitles => 'Undertekstene brennes inn i videoen';

  @override
  String get playbackInfoWhyOther => 'Filen kunne ikke spilles av direkte';

  @override
  String playbackInfoWhyBitrateLimit(String bitrate, String limit) {
    return '$bitrate overstiger strømmegrensen på $limit';
  }

  @override
  String playbackInfoWhyContainerName(String container) {
    return 'Denne enheten kan ikke åpne $container-filer';
  }

  @override
  String playbackInfoWhyVideoCodec(String codec) {
    return 'Denne enheten kan ikke spille av $codec-video';
  }

  @override
  String playbackInfoWhyVideoProfileUnknown(String codec) {
    return 'Serveren kunne ikke bekrefte $codec-profilen til denne strømmen.';
  }

  @override
  String playbackInfoWhyVideoProfile(String codec, String profile) {
    return 'Denne enheten kan ikke spille av $codec $profile-video';
  }

  @override
  String playbackInfoWhyVideoLevel(String codec, String level) {
    return 'Denne enheten kan ikke spille av $codec-video på nivå $level';
  }

  @override
  String playbackInfoWhyVideoBitDepth(int bits) {
    return 'Denne enheten kan ikke spille av $bits-bits video';
  }

  @override
  String playbackInfoWhyVideoResolution(String resolution) {
    return 'Denne enheten kan ikke spille av $resolution-video';
  }

  @override
  String playbackInfoWhyVideoFrameRate(String fps) {
    return 'Denne enheten kan ikke spille av video med $fps fps';
  }

  @override
  String get playbackInfoWhyInterlaced =>
      'Denne enheten kan ikke spille av video med linjesprang';

  @override
  String get playbackInfoWhyAnamorphic =>
      'Denne enheten kan ikke spille av anamorfisk video';

  @override
  String playbackInfoWhyHdrName(String range) {
    return 'Denne enheten kan ikke vise $range';
  }

  @override
  String playbackInfoWhyAudioCodec(String format) {
    return 'Denne enheten kan ikke spille av $format-lyd';
  }

  @override
  String playbackInfoWhyAudioProfile(String fullFormat) {
    return 'Denne enheten kan ikke spille av $fullFormat';
  }

  @override
  String playbackInfoWhyAudioChannels(String channels) {
    return 'Denne enheten kan ikke spille av lyd i $channels';
  }

  @override
  String playbackInfoWhyAudioSampleRate(String rate) {
    return 'Denne enheten kan ikke spille av lyd med $rate kHz';
  }

  @override
  String playbackInfoWhyAudioBitDepth(int bits) {
    return 'Denne enheten kan ikke spille av $bits-bits lyd';
  }

  @override
  String get playbackInfoWhyAudioExternal => 'Lydsporet ligger i en egen fil';

  @override
  String get playbackInfoWhySecondaryAudio =>
      'Denne enheten kan bare spille av det første lydsporet';

  @override
  String playbackInfoWhySubtitleFormat(String format) {
    return '$format-undertekster brennes inn i videoen';
  }

  @override
  String get playbackInfoDroppedFrames => 'Tapte bilder';

  @override
  String get playFromServer => 'Spill av fra server';

  @override
  String get settingsApplePlayerUi => 'Videospiller';

  @override
  String get settingsApplePlayerUiStandard => 'Standard';

  @override
  String get settingsApplePlayerUiNative => 'Innebygd Apple-stil';

  @override
  String get playerTransportPosition => 'Avspillingsknapper';

  @override
  String get playerTransportPositionDescription =>
      'Vis spill av-, hopp- og spoleknapper midt i videoen eller festet i bunnlinjen';

  @override
  String get playerTransportOnScreen => 'På skjermen';

  @override
  String get playerTransportDocked => 'Forankret';

  @override
  String get incompleteRecording => 'Ufullstendig';

  @override
  String incompleteRecordingMinutes(int recorded, int expected) {
    return '$recorded av $expected min';
  }

  @override
  String completeShowingScheduled(String dateTime) {
    return 'Fullstendig sending planlagt $dateTime';
  }

  @override
  String completeCopyRecorded(String dateTime) {
    return 'Fullstendig kopi tatt opp $dateTime';
  }

  @override
  String get noCompleteShowingFound => 'Fant ingen fullstendig sending';

  @override
  String get keepAsComplete => 'Behold som fullstendig';

  @override
  String get keptAsComplete => 'Merket som fullført';

  @override
  String get unableToKeepAsComplete => 'Kunne ikke merke som fullført';

  @override
  String recordPromptTitle(String name) {
    return 'Ta opp $name';
  }

  @override
  String recordPromptStarted(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other:
          'Denne sendingen startet for $minutes minutter siden, så opptaket får ikke med starten.',
      one: 'Denne sendingen startet for 1 minutt siden, så opptaket får ikke med starten.',
    );
    return '$_temp0';
  }

  @override
  String get recordPromptAlsoRecordLater =>
      'Ta også opp fremtidige serier for å få et komplett opptak?';

  @override
  String get recordPromptSearchLater =>
      'Også ta opp fremtidige, når en er funnet for å få et komplett opptak';

  @override
  String get recordPromptNow => 'Nå';

  @override
  String get recordPromptLater => 'Fremtidig sending';

  @override
  String recordPromptAired(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes min allerede sendt',
      one: '1 min allerede sendt',
    );
    return '$_temp0';
  }

  @override
  String get recordPromptUncertainMatch =>
      'Bare matchet etter tittel og beskrivelse. Sjekk at det er samme program.';

  @override
  String get recordPromptDescriptionsDiffer =>
      'Beskrivelsene er ulike, så dette kan være et annet program.';

  @override
  String recordPromptSameEpisode(int season, int episode) {
    return 'Samme episode (S$season:E$episode)';
  }

  @override
  String get recordPromptAlreadyScheduled => 'Allerede satt til å ta opp';

  @override
  String get recordPromptTomorrow => 'I morgen';

  @override
  String get recordNowOnly => 'Ta opp kun nå';

  @override
  String recordNowAnd(String when) {
    return 'Ta opp nå og $when';
  }

  @override
  String get recordNowAndLater => 'Ta opp nå og fremtidig sending';

  @override
  String recordOnlyLater(String when) {
    return 'Ta opp kun $when';
  }

  @override
  String get recordLaterShowingOnly => 'Ta opp kun fremtidig sending';

  @override
  String get laterShowingOnlyRequested =>
      'Den fremtidige sendingen blir tatt opp.';

  @override
  String get unableToRequestLaterShowingOnly =>
      'Kunne ikke be om den kommende visningen, så ingenting blir tatt opp.';

  @override
  String get laterShowingRequested =>
      'Opptaket startet. En fremtidig sending blir også tatt opp.';

  @override
  String get unableToRequestLaterShowing =>
      'Opptaket startet, men kunne ikke be om en fremtidig sending.';

  @override
  String get siloCodeSignIn => 'Logg på med kode';

  @override
  String siloCodeSignInInstruction(String address) {
    return 'Skann QR-koden med telefonen din, eller gå til $address på en pålogget enhet og skriv inn denne koden:';
  }

  @override
  String get siloCodeSignInInstructionNoLink =>
      'Skriv inn denne koden i Silo på en enhet der du er logget på:';

  @override
  String get siloCodeSignInOpened =>
      'Koden ble funnet. Godkjenn påloggingen på den andre enheten din.';

  @override
  String get siloCodeSignInDenied => 'Denne påloggingen ble avvist.';

  @override
  String get siloCodeSignInNewCode => 'Hent en ny kode';

  @override
  String get siloCodeSignInOff =>
      'Pålogging med kode er slått av på denne serveren.';

  @override
  String get siloCodeSignInPasswordChangeRequired =>
      'Denne kontoen har et midlertidig passord. Logg på med passordet én gang for å erstatte det.';

  @override
  String get siloApproveSignIn => 'Godkjenn en pålogging';

  @override
  String get siloApproveSignInHint => 'Koden som vises på den andre enheten';

  @override
  String get siloApproveSignInApprove => 'Vedta';

  @override
  String get siloApproveSignInDone => 'Godkjent. Den andre enheten logger på.';

  @override
  String get siloApproveSignInNoRequest =>
      'Ingen pålogging venter med den koden. Sjekk den, eller hent en ny kode på den andre enheten.';

  @override
  String get siloNativeOfferTitle => 'Koble direkte til Silo?';

  @override
  String siloNativeOfferMessage(String serverName, String address) {
    return 'Denne adressen er den Jellyfin-kompatible tjenesten til $serverName. Moonfin kan koble direkte til Silo på $address, med Silos egne funksjoner.';
  }

  @override
  String get siloNativeOfferUse => 'Bruk Silo';

  @override
  String get siloNativeOfferKeep => 'Behold Jellyfin';

  @override
  String get siloAppUpdateRequired =>
      'Denne Silo-serveren krever en nyere versjon av Moonfin. Oppdater Moonfin for å bruke den.';

  @override
  String get siloServerUpdateRequired =>
      'Denne Silo-serveren er for gammel for denne versjonen av Moonfin. Oppdater Silo for å bruke den.';

  @override
  String get siloTooManyAttempts => 'For mange forsøk. Prøv igjen senere.';

  @override
  String siloTooManyAttemptsWait(String wait) {
    return 'For mange forsøk. Prøv igjen om $wait.';
  }

  @override
  String get siloServerBusy =>
      'Serveren er opptatt eller starter fortsatt. Prøv igjen senere.';

  @override
  String siloServerBusyWait(String wait) {
    return 'Serveren er opptatt eller starter fortsatt. Prøv igjen om $wait.';
  }

  @override
  String siloWaitSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sekunder',
      one: '1 sekund',
    );
    return '$_temp0';
  }

  @override
  String siloWaitMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minutter',
      one: '1 minutt',
    );
    return '$_temp0';
  }

  @override
  String get siloPlaybackUnavailable =>
      'Avspilling er ikke tilgjengelig på denne Silo-serveren.';

  @override
  String get siloPlaybackUpdateRequired =>
      'Denne Silo-serveren krever en nyere versjon av Moonfin for å spille av.';

  @override
  String get siloPlaybackEndedOnServer =>
      'Avspillingen ble avsluttet på Silo-serveren.';

  @override
  String get siloPlaybackStoppedOnServer =>
      'Avspillingen ble stoppet på Silo-serveren.';

  @override
  String siloPinTitle(String name) {
    return 'PIN-kode for $name';
  }

  @override
  String get siloPinHint => 'PIN';

  @override
  String get siloPinUnlock => 'Lås opp';

  @override
  String get siloPinRemember => 'Husk PIN på denne enheten';

  @override
  String get siloPinWrong => 'Feil PIN-kode.';

  @override
  String get siloPinLocked => 'For mange feil PIN-koder. Prøv igjen senere.';

  @override
  String siloPinLockedWait(String wait) {
    return 'For mange feil PIN-koder. Prøv igjen om $wait.';
  }

  @override
  String get siloPinFailed => 'Kunne ikke sjekke PIN-koden. Prøv igjen.';

  @override
  String trailerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count trailere',
      one: '1 trailer',
    );
    return '$_temp0';
  }

  @override
  String trailerNumber(int number) {
    return 'Trailer $number';
  }

  @override
  String get subtitled => 'Tekstet';

  @override
  String get rommAccount => 'RomM-konto';

  @override
  String get rommAccountIntro =>
      'Koble til RomM-kontoen din for å spille fra ditt eget RomM-bibliotek og beholde lagringsfilene dine i RomM.';

  @override
  String get rommLinkAccount => 'Koble til RomM-konto';

  @override
  String get rommLinkInstructions =>
      'Logg på RomM og skriv inn denne koden for å koble til kontoen din.';

  @override
  String rommLinkScanOrVisit(String url) {
    return 'Skann QR-koden med telefonen, eller gå til $url';
  }

  @override
  String get rommOpen => 'Åpne RomM';

  @override
  String get rommWaitingForApproval =>
      'Venter på at du skal godkjenne koden i RomM...';

  @override
  String rommLinkedAs(String username) {
    return 'Koblet til som $username';
  }

  @override
  String get rommLinked => 'RomM-kontoen din er koblet til.';

  @override
  String get rommUnlinkNote =>
      'Hvis du kobler fra, slutter Moonfin å bruke RomM-nøkkelen din. Nøkkelen blir værende i RomM til du fjerner den under API-tokener der.';

  @override
  String get rommUnlink => 'Koble fra';

  @override
  String get rommLinkExpired =>
      'Koden utløp før den ble godkjent. Koble til på nytt for å få en ny.';

  @override
  String get rommLinkDenied => 'Tilkoblingen ble avvist i RomM.';

  @override
  String get rommUnreachable =>
      'Moonfin fikk ikke kontakt med RomM. Prøv igjen om et øyeblikk.';

  @override
  String get rommNotAvailable => 'Denne serveren har ikke noe RomM-bibliotek.';

  @override
  String get rommAccountLoadFailed => 'Kunne ikke laste inn RomM-kontoen din.';

  @override
  String get reviews => 'Anmeldelser';

  @override
  String get detailSectionReviews => 'Anmeldelser';

  @override
  String spotlightReviewsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count anmeldelser',
      one: '1 anmeldelse',
    );
    return '$_temp0';
  }

  @override
  String get readOnTmdb => 'Les på TMDB';

  @override
  String get addServerButtonSubtitle =>
      'Med adresse, eller med en Plex- eller Emby Connect-konto';

  @override
  String get addServerChooseHow => 'Velg hvordan du vil koble til.';

  @override
  String get addServerAddressChoice =>
      'Jellyfin, Emby eller Silo på nettverket ditt eller på nett';

  @override
  String get addServerPlexChoice =>
      'Bruk Plex-kontoen din til å finne serverne';

  @override
  String get addServerAddressHelp =>
      'Samme adresse som du åpner i en nettleser, inkludert porten.';

  @override
  String get addServerDetectNote =>
      'Fungerer med Jellyfin, Emby og Silo. En Plex-adresse åpner Plex-påloggingen.';

  @override
  String addServerChecking(String address) {
    return 'Sjekker $address';
  }

  @override
  String get addServerUnreachableDetail =>
      'Sjekk adressen og porten, og at serveren kjører.';

  @override
  String get addServerFound => 'Server funnet';

  @override
  String get addServerFoundNote =>
      'Fortsett for å velge hvem som skal logge på.';

  @override
  String get addServerUseDifferentAddress => 'Bruk en annen adresse';

  @override
  String musicArtistCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count artister',
      one: '1 artist',
    );
    return '$_temp0';
  }

  @override
  String musicSongCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sanger',
      one: '1 sang',
    );
    return '$_temp0';
  }

  @override
  String musicPlaylistCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count spillelister',
      one: '1 spilleliste',
    );
    return '$_temp0';
  }

  @override
  String musicPlayCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count avspillinger',
      one: '1 avspilling',
    );
    return '$_temp0';
  }

  @override
  String get allArtists => 'Alle artister';

  @override
  String get libraryZToA => 'Å til A';

  @override
  String get musicSortYear => 'År';

  @override
  String get musicFilter => 'Filtrer';

  @override
  String get musicGenreFilterTitle => 'Filtrer etter sjanger';

  @override
  String get openAlbum => 'Åpne album';

  @override
  String get openPlaylist => 'Åpne spilleliste';

  @override
  String get allSongsAToZ => 'Alle sanger fra A til Å';

  @override
  String get musicMix => 'Miks';

  @override
  String get musicMixEverything => 'Alt';

  @override
  String get musicMixEverythingSubtitle => '300 tilfeldige sanger';

  @override
  String get mostPlayed => 'Mest spilt';

  @override
  String get musicMixMostPlayedSubtitle => 'Dine topp 100';

  @override
  String get musicMixFreshArrivals => 'Ferske tilskudd';

  @override
  String get musicMixFreshArrivalsSubtitle => 'De 100 nyeste sangene';

  @override
  String get musicMixRediscover => 'Gjenoppdag';

  @override
  String get musicMixRediscoverSubtitle =>
      'Favoritter du ikke har spilt av på en stund';

  @override
  String get musicSortMostAlbums => 'Flest album';

  @override
  String bookSeriesPosition(int index, int total) {
    return 'Bok $index av $total';
  }

  @override
  String bookFavoriteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count favoritter',
      one: '1 favoritt',
    );
    return '$_temp0';
  }

  @override
  String get bookSortZToA => 'Å til A';

  @override
  String get bookSortMostTitles => 'Flest titler';

  @override
  String get bookSurpriseMe => 'Overrask meg';

  @override
  String get bookShuffleAudiobooks => 'Tilfeldig lydbok';

  @override
  String get bookStartReading => 'Begynn å lese';

  @override
  String get bookOtherBooks => 'Andre bøker';

  @override
  String get bookDiscoverSearchBooks => 'Søk i Open Library';

  @override
  String get bookDiscoverSearchAudiobooks => 'Søk i LibriVox';

  @override
  String get bookDiscoverFeatured => 'Fremhevet';

  @override
  String get bookReaderControlsAutoHide => 'Kontrollene skjules automatisk';

  @override
  String get bookReaderControlsStayVisible => 'Kontrollene forblir synlige';

  @override
  String get settingsLivePreview => 'Direkte forhåndsvisning';

  @override
  String get settingsHide => 'Hide settings';

  @override
  String get settingsShow => 'Show settings';

  @override
  String settingsPreviewShowsOn(String screen) {
    return 'Vises i forhåndsvisningen for $screen';
  }

  @override
  String get settingsPreviewNotShown => 'Vises ikke i forhåndsvisningen';

  @override
  String settingsPreviewAudioRowsOffInHomeRows(String group, String disabled) {
    return 'Album, Artister og Lydspillelister er alle slått av. For å vise én av dem går du til Rader, åpner $group under $disabled og slår den på.';
  }

  @override
  String settingsPreviewAudioRowsOffInHomeRowsSwitchOff(
    String setting,
    String group,
    String disabled,
  ) {
    return 'For å se Album, Artister eller Lydspillelister på Hjem må du først slå på $setting. Gå deretter til Rader, åpne $group under $disabled og slå på én av dem.';
  }

  @override
  String settingsPreviewCollectionsOffInHomeRows(
    String group,
    String disabled,
  ) {
    return 'Samlingsraden er slått av. For å vise den går du til Rader, åpner $group under $disabled og slår den på.';
  }

  @override
  String settingsPreviewCollectionsOffInHomeRowsSwitchOff(
    String setting,
    String group,
    String disabled,
  ) {
    return 'For å se samlingsraden på Hjem må du først slå på $setting. Gå deretter til Rader, åpne $group under $disabled og slå den på.';
  }

  @override
  String get settingsPreviewRowsOffInKidsMode =>
      'Barnemodus skjuler disse radene på Hjem, så disse innstillingene har ingen effekt.';

  @override
  String settingsPreviewNeedsRowInRows(String disabled) {
    return 'Slå på en rad i Rader, under $disabled';
  }

  @override
  String settingsPreviewNeedsSwitchAndRow(String setting) {
    return 'Slå på $setting, og slå deretter på en rad under Rader';
  }

  @override
  String get settingsPreviewKeptOffByKidsMode =>
      'Barnemodus skjuler dette på Hjem';

  @override
  String get settingsPreviewAudioRowsEmpty =>
      'Det er ingen musikk å vise, så Hjem utelater disse radene.';

  @override
  String get settingsPreviewRowsEmpty =>
      'Det er ingenting å vise i disse radene, så de utelates fra Hjem.';

  @override
  String get settingsPreviewCollectionsEmpty =>
      'Det er ingen samlinger å vise, så Hjem utelater denne raden.';

  @override
  String get settingsPreviewShowEpisodesNote =>
      'Dette endrer bare rader for enkeltsamlinger som er lagt til under Rader. Samlingsraden ser lik ut.';

  @override
  String get settingsPreviewSaved => 'Lagret';

  @override
  String get smartSearch => 'Smartsøk';

  @override
  String smartSearchOnSeerr(String seerr) {
    return 'Smartsøk på $seerr';
  }

  @override
  String get calendar => 'Kalender';

  @override
  String get showCalendarButton => 'Vis kalenderknapp';

  @override
  String get showCalendarButtonSubtitle =>
      'Vis kalenderen med kommende episoder og filmer i navigasjonslinjen';

  @override
  String get calendarFullCalendar => 'Full kalender';

  @override
  String get calendarUpcoming => 'Kommende';

  @override
  String get calendarRecentlyAired => 'Nylig sendt';

  @override
  String get calendarRemindMe => 'Påminn meg';

  @override
  String get calendarReminderSet => 'Påminnelse satt';

  @override
  String get calendarReminderFailed => 'Kunne ikke lagre påminnelsen';

  @override
  String get calendarReadyToWatch => 'Klar til å se';

  @override
  String get calendarComingUpThisWeek => 'Kommer denne uken';

  @override
  String get calendarNothingUpcoming => 'Ingenting planlagt';

  @override
  String get calendarNothingRecent => 'Ingenting sendt nylig';

  @override
  String get calendarEmptyDay => 'Ingenting denne dagen';

  @override
  String get calendarStartsIn => 'Starter om';

  @override
  String get calendarUnitDays => 'dager';

  @override
  String get calendarUnitHours => 't';

  @override
  String get calendarUnitMinutes => 'min';

  @override
  String calendarDayAtTime(String day, String time) {
    return '$day kl. $time';
  }

  @override
  String get calendarAllDay => 'Hele dagen';

  @override
  String get calendarBadgeSeriesPremiere => 'Seriepremiere';

  @override
  String get calendarBadgeSeasonPremiere => 'Ny sesong';

  @override
  String get calendarBadgeSeasonFinale => 'Finale';

  @override
  String get calendarBadgeMidseasonFinale => 'Midtsesongfinale';

  @override
  String get calendarBadgeSeriesFinale => 'Seriefinale';

  @override
  String get calendarBadgeNew => 'NY';

  @override
  String get calendarStatusInLibrary => 'I biblioteket';

  @override
  String get calendarNotMonitored => 'Ikke overvåket';

  @override
  String get calendarMovieDetails => 'Filmdetaljer';

  @override
  String get calendarProblemAdminsOnly =>
      'Kalenderen er begrenset til administratorer på denne serveren.';

  @override
  String get calendarProblemNeedsSeerr =>
      'En administrator må logge på Seerr i Moonfin før kalenderen kan lastes inn.';

  @override
  String get calendarProblemNotConfigured =>
      'Ingen Sonarr- eller Radarr-server er koblet til ennå.';

  @override
  String get calendarProblemFailed => 'Kunne ikke laste inn kalenderen.';

  @override
  String get calendarSettingsSubtitle =>
      'Stil, filtre og handlinger for kalenderen';

  @override
  String get calendarSettingsView => 'Utsikt';

  @override
  String get calendarSettingsStyle => 'Kalenderstil';

  @override
  String get calendarSettingsStyleDescription =>
      'Hva Kalender-knappen åpner. Hele måneden er ett trykk unna i begge.';

  @override
  String get calendarSettingsStyleAgenda => 'Agenda';

  @override
  String get calendarSettingsStyleCountdown => 'Nedtelling';

  @override
  String get calendarSettingsWeekStart => 'Uken starter på';

  @override
  String get calendarSettingsWhatShows => 'Hva som vises';

  @override
  String get calendarSettingsScope => 'Vis';

  @override
  String get calendarSettingsScopeDescription =>
      '«Mine serier» beholder seriene du har lagt til i favoritter eller begynt å se';

  @override
  String get calendarSettingsScopeEverything => 'Alt';

  @override
  String get calendarSettingsScopeMyShows => 'Mine serier';

  @override
  String get calendarSettingsUnmonitored => 'Inkluder uovervåkede';

  @override
  String get calendarSettingsUnmonitoredSubtitle =>
      'Også list episoder og filmer Sonarr og Radarr ikke laster ned';

  @override
  String get calendarSettingsSpecials => 'Spesialtilbud';

  @override
  String get calendarSettingsSpecialsSubtitle =>
      'Sesong 0-episoder, som ekstramateriale og høytidsspesialer';

  @override
  String get calendarSettingsBadges => 'Premiere- og finalemerker';

  @override
  String get calendarSettingsBadgesSubtitle =>
      'Merk premierer, finaler og nye sesonger';

  @override
  String get calendarSettingsColorBy => 'Fargelegg etter';

  @override
  String get calendarSettingsColorByDescription =>
      'Type skiller episoder fra filmer. Status viser hva som finnes i biblioteket, kommer snart eller mangler.';

  @override
  String get calendarSettingsColorByType => 'Type';

  @override
  String get calendarSettingsImageType => 'Kortbilde';

  @override
  String get calendarSettingsImageTypeDescription =>
      'Bildene på nedtellingsradene';

  @override
  String get calendarSettingsSpoilerSafe => 'Spoilerfri';

  @override
  String get calendarSettingsSpoilerSafeSubtitle =>
      'Skjul episodetitler og stillbilder for serier du ligger etter med';

  @override
  String get calendarSettingsActions => 'Handlinger';

  @override
  String get calendarSettingsSelectAction => 'Når du velger et element';

  @override
  String get calendarSettingsSelectActionDescription =>
      'Hva OK eller et trykk gjør på noe som allerede finnes i biblioteket ditt';

  @override
  String get calendarSettingsSelectDetails => 'Åpne detaljer';

  @override
  String get calendarSettingsSelectPlay =>
      'Spill av når tilgjengelig i biblioteket';

  @override
  String get calendarSettingsRequestButton => 'Forespørselsknapp';

  @override
  String get calendarSettingsRequestButtonSubtitle =>
      'Vis forespørselsknappen for Seerr på manglende filmer og sesonger';

  @override
  String get calendarSettingsReminders => 'Påminnelser';

  @override
  String get calendarSettingsRemindersSubtitle =>
      'Vis «Påminn meg», som sender et varsel når en tittel legges til i biblioteket ditt';

  @override
  String get calendarRowSeeAll => '«Se alle»-kort';

  @override
  String get calendarRowSeeAllSubtitle =>
      'Avslutt radene for kommende innhold med et kort som åpner kalenderen';

  @override
  String get showNextAirDate => 'Neste sendedato på slutten';

  @override
  String get showNextAirDateSubtitle =>
      'Når neste episode ikke er i biblioteket ditt ennå, viser kortet på slutten av episoden når den sendes';

  @override
  String get afterHoursTitle => 'After Hours';

  @override
  String get afterHoursUnlocked => 'After Hours låst opp';

  @override
  String afterHoursPressesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count trykk til',
      one: '1 trykk til',
    );
    return '$_temp0';
  }

  @override
  String afterHoursTapsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count trykk til',
      one: '1 trykk til',
    );
    return '$_temp0';
  }

  @override
  String get afterHoursPlay => 'Spill av';

  @override
  String get afterHoursLeaderboards => 'Topplister';

  @override
  String get afterHoursTop3 => 'Topp 3';

  @override
  String afterHoursScoresFrom(String server) {
    return 'Poengsummer fra $server';
  }

  @override
  String get afterHoursScoresOnDevice => 'Poengsummer på denne enheten';

  @override
  String get afterHoursGameOver => 'Spillet er over';

  @override
  String afterHoursNewRank(int rank) {
    return 'Ny #$rank på topplisten';
  }

  @override
  String get afterHoursPlayAgain => 'Spill igjen';

  @override
  String get afterHoursBackToArcade => 'Tilbake til arkaden';

  @override
  String get afterHoursArcade => 'Arkade';

  @override
  String get afterHoursLandscapeNote => 'Roterer til liggende mens du spiller';

  @override
  String get afterHoursTouch => 'Berøring';

  @override
  String get afterHoursNewTag => 'NY';

  @override
  String get afterHoursNoScores => 'Ingen poengsummer ennå';

  @override
  String get afterHoursPerfect => 'PERFEKT';

  @override
  String get afterHoursBoxSet => 'SAMLEBOKS';

  @override
  String get afterHoursBufferRun => 'Bufferløp';

  @override
  String get afterHoursBufferRunGenre =>
      'Endeløst løpespill med snudd tyngdekraft';

  @override
  String get afterHoursBufferRunPitch =>
      'Løperen fra lasteskjermen har endelig fått et sted å løpe. Dobbelthopp snur tyngdekraften og sender den opp i taket.';

  @override
  String get afterHoursBufferRunRemote =>
      'OK hopper, igjen i luften for å bytte side. Ned sklir. I taket bytter Opp og Ned plass.';

  @override
  String get afterHoursBufferRunTouch =>
      'Trykk for å hoppe, og igjen i luften for å snu. Sveip mot siden du løper på for å skli.';

  @override
  String get afterHoursFastForward => 'Hurtigspoling';

  @override
  String get afterHoursFastForwardGenre => 'Løpespill med tre felt';

  @override
  String get afterHoursFastForwardPitch =>
      'En spurt nedover tre midtganger i kinofoajeen. Hopp over det lave, og husk at popkornvognene ikke viker for noen.';

  @override
  String get afterHoursFastForwardRemote =>
      'Opp og ned bytter felt. OK hopper.';

  @override
  String get afterHoursFastForwardTouch =>
      'Sveip opp eller ned for å bytte bane. Trykk for å hoppe.';

  @override
  String get afterHoursCableCrawl => 'Kabelkryp';

  @override
  String get afterHoursCableCrawlGenre => 'Krypespill på rutenett';

  @override
  String get afterHoursCableCrawlPitch =>
      'Styr en HDMI-kabel bak TV-benken og koble den til signalet. Hver signalstrek gjør den lengre.';

  @override
  String get afterHoursCableCrawlRemote =>
      'Piltastene svinger. Kabelen stopper aldri.';

  @override
  String get afterHoursCableCrawlTouch => 'Sveip for å svinge.';

  @override
  String get afterHoursCaseStack => 'Coverstabel';

  @override
  String get afterHoursCaseStackGenre => 'Stablespill med én knapp';

  @override
  String get afterHoursCaseStackPitch =>
      'Bygg et hyllehøyt tårn av Blu-ray-etuier, hvert med en tittel fra ditt eget bibliotek. Alt som stikker utenfor kanten, blir kuttet av, så treff helt presist.';

  @override
  String get afterHoursCaseStackRemote => 'OK slipper coveret.';

  @override
  String get afterHoursCaseStackTouch => 'Trykk hvor som helst for å slippe.';

  @override
  String get afterHoursPixelPurge => 'Pikselrens';

  @override
  String get afterHoursPixelPurgeGenre => 'Blokk-knuser';

  @override
  String get afterHoursPixelPurgePitch =>
      'En dårlig koding fylte bildet med blokkartefakter som kryper litt nedover hvert sekund. Sprett avspillingsknappen opp med søkelinjen for å fjerne dem før de når den.';

  @override
  String get afterHoursPixelPurgeRemote =>
      'Venstre og høyre flytter søkelinjen. Ballen skytes ut av seg selv.';

  @override
  String get afterHoursPixelPurgeTouch => 'Dra for å flytte søkelinjen.';

  @override
  String get afterHoursHowToPlay => 'Slik spiller du';

  @override
  String get afterHoursStart => 'Start';

  @override
  String get afterHoursBackToGame => 'Tilbake til spillet';

  @override
  String get afterHoursEnemies => 'Fiender';

  @override
  String get afterHoursObstacles => 'Hindringer';

  @override
  String get afterHoursPowerups => 'Kraftbonuser';

  @override
  String get afterHoursCastShieldLine => 'Et skjold som tåler ett treff.';

  @override
  String get afterHoursCastPointsLine => '25 poeng per stykk.';

  @override
  String get afterHoursCastLagBat => 'Lag-flaggermus';

  @override
  String get afterHoursCastLagBatLine => 'Stuper i hodehøyde. Skli under den.';

  @override
  String get afterHoursCastGremlin => 'Støytroll';

  @override
  String get afterHoursCastGremlinLine =>
      'Hopper langs gulv eller tak mot deg. Hopp over.';

  @override
  String get afterHoursCastCable => 'Kabelkveil';

  @override
  String get afterHoursCastCableLine =>
      'Lavt på gulvet eller i taket. Hopp over.';

  @override
  String get afterHoursCastBanner => 'Bufferskilt';

  @override
  String get afterHoursCastBannerLine =>
      'Skli under skiltet. Stangen er en vegg på andre siden.';

  @override
  String get afterHoursCastSkipIntro => 'Hopp over intro';

  @override
  String get afterHoursCastSkipIntroLine =>
      'Tre sekunders spurt som knuser alt.';

  @override
  String get afterHoursCastPopcorn => 'Popkorn';

  @override
  String get afterHoursCastRollingReel => 'Løs filmrull';

  @override
  String get afterHoursCastRollingReelLine =>
      'Ruller i feltet ditt raskere enn du løper. Hopp over.';

  @override
  String get afterHoursCastUsher => 'Kinovakt';

  @override
  String get afterHoursCastUsherLine => 'Går mot deg og bytter felt én gang.';

  @override
  String get afterHoursCastVelvetRope => 'Fløyelstau';

  @override
  String get afterHoursCastVelvetRopeLine => 'Lavt. Hopp over eller bytt felt.';

  @override
  String get afterHoursCastPopcornCart => 'Popkornvogn';

  @override
  String get afterHoursCastPopcornCartLine =>
      'For høy til å hoppe over. Bytt felt.';

  @override
  String get afterHoursCastFrontRowPass => 'Førsteradspass';

  @override
  String get afterHoursCastMagnet => 'Magnet';

  @override
  String get afterHoursCastMagnetLine =>
      'Trekker til seg billetter fra alle felt i åtte sekunder.';

  @override
  String get afterHoursCastTicket => 'Billett';

  @override
  String get afterHoursCastBug => 'Støykryp';

  @override
  String get afterHoursCastBugLine => 'Vandrer tilfeldig rundt.';

  @override
  String get afterHoursCastTangle => 'Floke';

  @override
  String get afterHoursCastTangleLine => 'Jager pluggen din sakte.';

  @override
  String get afterHoursCastStatic => 'Statisk';

  @override
  String get afterHoursCastStaticLine =>
      'En død rute. Det dukker opp én for hvert tredje signal.';

  @override
  String get afterHoursCastBrick => 'Strømkloss';

  @override
  String get afterHoursCastBrickLine => 'En 2×2-blokk for hvert femte signal.';

  @override
  String get afterHoursCastGhost => 'Spøkelse';

  @override
  String get afterHoursCastGhostLine =>
      'Fem sekunder der du går rett gjennom alt utenom kanten.';

  @override
  String get afterHoursCastSnip => 'Klipp';

  @override
  String get afterHoursCastSnipLine => 'Kutter kabelen i to for bonuspoeng.';

  @override
  String get afterHoursCastSignal => 'Signal';

  @override
  String get afterHoursCastSignalLine => 'Poeng, og to ekstra ledd.';

  @override
  String get afterHoursCastShelfCat => 'Hyllekatt';

  @override
  String get afterHoursCastShelfCatLine =>
      'Slår til et cover på vei inn, så det glir raskere.';

  @override
  String get afterHoursCastBluCase => 'Blu-ray-cover';

  @override
  String get afterHoursCastBluCaseLine =>
      'En tittel fra biblioteket ditt. Overhenget kuttes av.';

  @override
  String get afterHoursCastSteelbook => 'Steelbook';

  @override
  String get afterHoursCastSteelbookLine =>
      'Hvert tiende cover. Sklir mye raskere.';

  @override
  String get afterHoursCastPerfect => 'Perfekt slipp';

  @override
  String get afterHoursCastPerfectLine =>
      'Treff helt presist, så blir stabelen litt bredere.';

  @override
  String get afterHoursCastBoxSet => 'Samleboks';

  @override
  String get afterHoursCastBoxSetLine =>
      'Tre perfekte slipp på rad gjør det mye bredere.';

  @override
  String get afterHoursCastDeadPixel => 'Død piksel';

  @override
  String get afterHoursCastDeadPixelLine =>
      'Faller fra knuste blokker. Fanges den, krymper tidslinjen.';

  @override
  String get afterHoursCastMacroblock => 'Makroblokk';

  @override
  String get afterHoursCastMacroblockLine => 'Ett treff fjerner den.';

  @override
  String get afterHoursCastKeyframe => 'Nøkkelbilde';

  @override
  String get afterHoursCastKeyframeLine =>
      'Tåler tre treff og slipper en kraftbonus.';

  @override
  String get afterHoursCastHdrLine =>
      'Dobler bredden på tidslinjen i åtte sekunder.';

  @override
  String get afterHoursCastBufferNet => 'Buffer';

  @override
  String get afterHoursCastBufferNetLine =>
      'Et nett under tidslinjen som redder én bom.';

  @override
  String get afterHoursBufferRunCardTouch =>
      'Trykk for å hoppe, igjen i luften for å bytte side. Sveip mot siden din for å skli.';

  @override
  String get afterHoursPixelPurgeCardRemote =>
      'Venstre og høyre flytter tidslinjen.';

  @override
  String get remoteMediaNotificationTitle => 'Varsel for fjernavspilling';

  @override
  String get remoteMediaNotificationSubtitle =>
      'Vis systemets mediekontroller når du ser på en annen enhet';

  @override
  String get remoteActivityWatching => 'Ser på Moonfin';

  @override
  String get remoteActivityListening => 'Lytter på Moonfin';

  @override
  String get clickpadSeeking => 'Tillat spoling med klikkfelt';

  @override
  String get clickpadSeekingDescription =>
      'Når venstre, høyre og sveip på berøringsflaten kan spole. Ellers viser det første kontrollene.';

  @override
  String get clickpadSeekingControlsVisible => 'Når kontrollene vises';

  @override
  String get clickpadSeekingPausedOnly => 'Bare mens avspillingen er på pause';

  @override
  String get topNavbarStyle => 'Stil på topplinje';

  @override
  String get topNavbarStyleClassic => 'Klassisk';

  @override
  String get topNavbarStyleTabline => 'Fanelinje';

  @override
  String get topNavbarStyleAtlas => 'Atlas';

  @override
  String get topNavbarStyleClassicHint => 'Standard topplinje';

  @override
  String get topNavbarStyleTablineHint =>
      'Tekstfaner med understrek, uten bakgrunn';

  @override
  String get topNavbarStyleAtlasHint =>
      'Faner åpner et panel med snarveier og bilder';

  @override
  String get sidebarStyle => 'Stil på sidemeny';

  @override
  String get sidebarStyleClassic => 'Klassisk';

  @override
  String get sidebarStyleReel => 'Filmrull';

  @override
  String get sidebarStyleMosaic => 'Mosaikk';

  @override
  String get sidebarStyleClassicHint => 'Standard sidemeny';

  @override
  String get sidebarStyleReelHint => 'Et hjul som roterer gjennom valgene';

  @override
  String get sidebarStyleMosaicHint =>
      'Et panel med fliser og bilder fra biblioteket';

  @override
  String navContinueIn(String section) {
    return 'Fortsett i $section';
  }

  @override
  String navFeatured(String title) {
    return 'Utvalgt: $title';
  }

  @override
  String get navOpenMenu => 'Åpne meny';

  @override
  String get navReelSwipeHint =>
      'Sveip for å dreie den, trykk i midten for å gå dit';

  @override
  String siloSectionBecauseYouEnjoy(String genres) {
    return 'Fordi du liker $genres';
  }

  @override
  String get siloSectionBecauseYouWatched => 'Fordi du så';

  @override
  String siloSectionBecauseYouWatchedTitle(String title) {
    return 'Fordi du så $title';
  }

  @override
  String get siloSectionForYou => 'For deg';

  @override
  String get siloSectionHiddenGems => 'Skjulte perler';

  @override
  String get siloSectionHighlyRatedInLibrary =>
      'Høyt vurdert i biblioteket ditt';

  @override
  String get siloSectionNextInYourSeries => 'Neste i seriene dine';

  @override
  String get siloSectionPickedFromYourHistory => 'Valgt ut fra historikken din';

  @override
  String get siloSectionPopularOnServer => 'Populært på denne serveren';

  @override
  String get siloSectionProfilesLikeYouEnjoyed => 'Likt av profiler som deg';

  @override
  String get siloSectionRandomPicks => 'Tilfeldige valg';

  @override
  String get siloSectionRecentlyAddedAudiobooks => 'Nylig tillagte lydbøker';

  @override
  String get siloSectionRecentlyAddedEbooks => 'Nylig tillagte e-bøker';

  @override
  String siloSectionRecentlyAddedIn(String library) {
    return 'Nylig lagt til i $library';
  }

  @override
  String get siloSectionRecentlyAddedManga => 'Nylig tillagt manga';

  @override
  String get siloSectionRecentlyAddedMovies => 'Nylig tillagte filmer';

  @override
  String get siloSectionRecentlyAddedTv => 'Nylig tillagte TV-serier';

  @override
  String get siloSectionRecentlyReleasedAudiobooks => 'Nylig utgitte lydbøker';

  @override
  String get siloSectionRecentlyReleasedEbooks => 'Nylig utgitte e-bøker';

  @override
  String siloSectionRecentlyReleasedEpisodesIn(String library) {
    return 'Nylig utgitte episoder i $library';
  }

  @override
  String siloSectionRecentlyReleasedIn(String library) {
    return 'Nylig utgitt i $library';
  }

  @override
  String get siloSectionRecentlyReleasedManga => 'Nylig utgitt manga';

  @override
  String get siloSectionRecentlyReleasedMovies => 'Nylig utgitte filmer';

  @override
  String get siloSectionRecommendedForYou => 'Anbefalt for deg';

  @override
  String get siloSectionReturningShows => 'Serier som er tilbake';

  @override
  String get siloSectionSeasonalChristmasClassics => 'Juleklassikere';

  @override
  String get siloSectionSeasonalChristmasComedies => 'Julekomedier';

  @override
  String get siloSectionSeasonalChristmasFamily => 'Familiejul';

  @override
  String get siloSectionSeasonalChristmasFavorites => 'Julefavoritter';

  @override
  String get siloSectionSeasonalChristmasHallmark => 'Hallmark-jul';

  @override
  String get siloSectionSeasonalChristmasRomcoms => 'Romantiske julekomedier';

  @override
  String get siloSectionSeasonalEasterFaith => 'Påskehistorier';

  @override
  String get siloSectionSeasonalEasterFamily => 'Påskefilmer';

  @override
  String get siloSectionSeasonalFamilyMovieNightFavorites =>
      'Familiefavoritter';

  @override
  String get siloSectionSeasonalFamilyMovieNight => 'Filmkveld for familien';

  @override
  String get siloSectionSeasonalHalloweenAnimated => 'Animert Halloween';

  @override
  String get siloSectionSeasonalHalloweenFamily => 'Halloween for familien';

  @override
  String get siloSectionSeasonalHalloweenFavorites => 'Halloween-favoritter';

  @override
  String get siloSectionSeasonalHalloweenHorror => 'Halloween-grøss';

  @override
  String get siloSectionSeasonalHalloweenTv => 'Halloween-serier';

  @override
  String get siloSectionSeasonalNewYearFavorites => 'Nyttårsfilmer';

  @override
  String get siloSectionSeasonalSaturdayMorningCartoons =>
      'Tegnefilmer lørdag morgen';

  @override
  String get siloSectionSeasonalSaturdayMorningModern =>
      'Favoritter lørdag morgen';

  @override
  String get siloSectionSeasonalSaturdayMorningNineties =>
      '90-tallets lørdagsmorgen';

  @override
  String get siloSectionSeasonalStPatricksIrishFilm => 'Irsk film';

  @override
  String get siloSectionSeasonalStPatricksIrishTv => 'Irsk TV';

  @override
  String get siloSectionSeasonalSummerBlockbusters => 'Sommerens storfilmer';

  @override
  String get siloSectionSeasonalSummerClassicSummer => 'Klassiske sommerfilmer';

  @override
  String get siloSectionSeasonalSummerNostalgia => 'Sommernostalgi';

  @override
  String get siloSectionSeasonalThanksgivingFavorites => 'Thanksgiving-filmer';

  @override
  String get siloSectionSeasonalThanksgivingFeelGood => 'Feelgood-favoritter';

  @override
  String get siloSectionSeasonalValentinesFavorites => 'Valentinsfavoritter';

  @override
  String get siloSectionSeasonalValentinesLoveStories =>
      'Klassiske kjærlighetshistorier';

  @override
  String get siloSectionSeasonalValentinesRomanticDramas =>
      'Romantiske dramaer';

  @override
  String get siloSectionSeasonalValentinesRomcoms =>
      'Romantiske komedier til valentinsdagen';

  @override
  String get siloSectionSeasonalPicks => 'Sesongens anbefalinger';

  @override
  String siloSectionTopGenre(String genre) {
    return 'Beste $genre';
  }

  @override
  String get siloSectionTopPicksToday => 'Dagens utvalgte';

  @override
  String get siloSectionTopRated => 'Høyest vurdert';

  @override
  String get siloSectionTopRatedMovies => 'Høyest vurderte filmer';

  @override
  String get siloSectionTopRatedTv => 'Høyest vurderte serier';

  @override
  String get siloSectionTrendingOnServer => 'Populært på serveren';

  @override
  String get siloSectionTrendingThisWeek => 'Populært denne uken';

  @override
  String get recordingsScopeMine => 'Mine';

  @override
  String get recordingsScopeEveryone => 'Alle';

  @override
  String get myRecordings => 'Mine opptak';

  @override
  String get myRecordingsEmpty => 'Opptak du planlegger, vises her.';

  @override
  String get addToMyRecordings => 'Legg til i mine opptak';

  @override
  String get addedToMyRecordings => 'Lagt til i mine opptak';

  @override
  String get addSeriesToMyRecordings => 'Legg til serien i mine opptak';

  @override
  String ownerRecordingOne(String name) {
    return '$name tar opp dette';
  }

  @override
  String ownerRecordingTwo(String first, String second) {
    return '$first og $second tar opp dette';
  }

  @override
  String ownerRecordingMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count andre brukere tar opp dette',
    );
    return '$_temp0';
  }

  @override
  String ownerWaitingOne(String name) {
    return '$name venter også på dette';
  }

  @override
  String ownerWaitingTwo(String first, String second) {
    return '$first og $second venter også på dette';
  }

  @override
  String ownerWaitingMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count andre brukere venter også på dette',
    );
    return '$_temp0';
  }

  @override
  String sharedCancelOne(String name) {
    return '$name har også dette i Mine opptak. Hvis du avbryter, stoppes det for alle.';
  }

  @override
  String sharedCancelTwo(String first, String second) {
    return '$first og $second har også dette i Mine opptak. Hvis du avbryter, stoppes det for alle.';
  }

  @override
  String sharedCancelMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count andre brukere har også dette i Mine opptak. Hvis du avbryter det, stoppes det for alle.',
    );
    return '$_temp0';
  }

  @override
  String sharedDeleteOne(String name) {
    return '$name har også dette i Mine opptak. Hvis du sletter det, fjernes det for alle.';
  }

  @override
  String sharedDeleteTwo(String first, String second) {
    return '$first og $second har også dette i Mine opptak. Hvis du sletter det, fjernes det for alle.';
  }

  @override
  String sharedDeleteMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count andre brukere har også dette i Mine opptak. Hvis du sletter det, fjernes det for alle.',
    );
    return '$_temp0';
  }

  @override
  String get sharedKeep => 'Beholde';

  @override
  String get sharedCancelForEveryone => 'Avbryt for alle';

  @override
  String get sharedDeleteForEveryone => 'Slett for alle';

  @override
  String get sharedSeriesChange =>
      'Andre brukere tar også opp denne serien. Endringer gjelder for alle.';

  @override
  String get sharedKeepAsIs => 'Behold som det er';

  @override
  String get sharedChangeForEveryone => 'Endre for alle';

  @override
  String get showOriginalTitle => 'Vis originaltittel';

  @override
  String get showOriginalTitleDetailsDescription =>
      'Vis originaltittelen på detaljsider når den skiller seg fra den lokale tittelen';

  @override
  String get showOriginalTitleLibraryDescription =>
      'Vis originaltittelen på elementer i biblioteket når den skiller seg fra den lokale tittelen';

  @override
  String get originalTitleModeOff => 'Av';

  @override
  String get originalTitleModeReplace => 'Vis originaltittel';

  @override
  String get originalTitleModeSubtitle => 'Vis som undertittel';

  @override
  String get originalTitleModeParentheses => 'Vis i parentes';

  @override
  String get readerLayoutSingle => 'Enkeltside';

  @override
  String get readerLayoutTwoPage => 'Dobbeltside';

  @override
  String get readerLayoutVertical => 'Vertikal';

  @override
  String get readerRightToLeft => 'Høyre til venstre (manga)';

  @override
  String get readerLeftToRight => 'Venstre til høyre';

  @override
  String get readerThumbnails => 'Miniatyrbilder';

  @override
  String get readerHighlight => 'Uthev';

  @override
  String get readerHighlightSaved => 'Utheving lagret';

  @override
  String get readerTextSelected => 'Tekst markert';

  @override
  String get readerSearchInDocument => 'Søk i dokument';

  @override
  String get readerContents => 'Innhold';

  @override
  String get readerHighlights => 'Uthevinger';

  @override
  String get readerNoHighlights => 'Ingen uthevinger ennå';

  @override
  String get readerSettings => 'Leseinnstillinger';

  @override
  String get readerThemeOriginal => 'Opprinnelig';

  @override
  String get readerThemePaper => 'Papir';

  @override
  String get readerThemeQuiet => 'Dempet';

  @override
  String get readerThemeCalm => 'Rolig';

  @override
  String get readerThemeNight => 'Natt';

  @override
  String get readerFontSystem => 'System';

  @override
  String get readerFontSerif => 'Serif';

  @override
  String get readerFontSans => 'Sans';

  @override
  String get readerFontMono => 'Mono';

  @override
  String get readerJustify => 'Blokkjuster';

  @override
  String get readerBold => 'Fet';

  @override
  String get readerScroll => 'Rull';

  @override
  String get readerInvertColors => 'Inverter farger';

  @override
  String get readerMarkRead => 'Merk som lest';

  @override
  String get readerReload => 'Last inn på nytt';

  @override
  String get readerFontBook => 'Bok';

  @override
  String get readerLinkFailed => 'Kunne ikke åpne denne lenken';

  @override
  String get readerFitPage => 'Tilpass side';

  @override
  String get readerFitWidth => 'Tilpass bredde';

  @override
  String get readerFitHeight => 'Tilpass høyde';

  @override
  String get readerZoom => 'Zoom';

  @override
  String get readerReadNextIssue => 'Les neste utgave';

  @override
  String get readerPdfWrongPassword => 'Passordet åpner ikke denne PDF-filen';

  @override
  String get shufflePickBadge => 'HJELP MEG Å VELGE';

  @override
  String shufflePickProgress(int current, int total) {
    return 'Spørsmål $current av $total';
  }

  @override
  String shufflePickProgressShort(int current, int total) {
    return '$current av $total';
  }

  @override
  String get shufflePickYourAnswers => 'SVARENE DINE';

  @override
  String get shufflePickChange => 'Endre';

  @override
  String shufflePickQuestionCaption(int number) {
    return 'SPØRSMÅL $number';
  }

  @override
  String get shufflePickTypeTitle => 'Film eller serie?';

  @override
  String get shufflePickTypeSub => 'Velg én, eller la begge være med.';

  @override
  String get shufflePickMovie => 'En film';

  @override
  String get shufflePickShow => 'En serie';

  @override
  String get shufflePickEither => 'Begge deler';

  @override
  String get shufflePickAnythingGoes => 'Hva som helst';

  @override
  String get shufflePickMovieOrShow => 'Film eller serie';

  @override
  String shufflePickMovieCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString filmer',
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
      other: '$countString serier',
      one: '1 serie',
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
      other: '$countString titler',
      one: '1 tittel',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickLibraryTitle => 'Hvilket bibliotek?';

  @override
  String get shufflePickLibrarySubMovies =>
      'Bare biblioteker med filmer vises.';

  @override
  String get shufflePickLibrarySubShows => 'Bare biblioteker med serier vises.';

  @override
  String get shufflePickLibrarySubBoth =>
      'Bare biblioteker med filmer eller serier vises.';

  @override
  String get shufflePickAllLibraries => 'Alle biblioteker';

  @override
  String get shufflePickGenreTitle => 'Noen sjanger i tankene?';

  @override
  String get shufflePickGenreSub => 'Velg én, eller la det stå åpent.';

  @override
  String get shufflePickAnyGenre => 'Alle sjangre';

  @override
  String get shufflePickTimeTitle => 'Hvor god tid har du?';

  @override
  String get shufflePickTimeSub => 'Vi velger bare filmer som passer.';

  @override
  String get shufflePickTimeShort => 'Under 90 minutter';

  @override
  String get shufflePickTimeShortHint => 'Noe kjapt';

  @override
  String get shufflePickTimeNormal => 'Rundt 2 timer';

  @override
  String get shufflePickTimeNormalHint => 'En vanlig filmkveld';

  @override
  String get shufflePickTimeLong => 'Et epos';

  @override
  String get shufflePickTimeLongHint => 'Lange filmer er velkomne';

  @override
  String get shufflePickDoesntMatter => 'Spiller ingen rolle';

  @override
  String get shufflePickAnyLength => 'Uansett lengde';

  @override
  String get shufflePickSeenTitle => 'Sett den før?';

  @override
  String get shufflePickSeenSub =>
      'Hold deg til noe nytt, eller se en gammel favoritt på nytt.';

  @override
  String get shufflePickSomethingNew => 'Noe nytt';

  @override
  String get shufflePickSomethingNewHint => 'Ikke sett før';

  @override
  String get shufflePickRewatch => 'Et gjensyn';

  @override
  String get shufflePickRewatchHint => 'En gammel favoritt';

  @override
  String get shufflePickSeenOrNot => 'Sett eller ikke';

  @override
  String get shufflePickProgressTitle => 'Noe nytt, eller fortsette å se?';

  @override
  String get shufflePickProgressSub =>
      'Start på en ny serie, eller fortsett der du slapp.';

  @override
  String get shufflePickStartNew => 'Start noe nytt';

  @override
  String get shufflePickStartNewHint => 'Serier du ikke har begynt på';

  @override
  String get shufflePickKeepWatching => 'Fortsett å se';

  @override
  String get shufflePickKeepWatchingHint => 'Fortsett der du slapp';

  @override
  String get shufflePickNewOrStarted => 'Ny eller påbegynt';

  @override
  String get shufflePickSurprise => 'Overrask meg';

  @override
  String get shufflePickPicked => 'VALGT FOR DEG';

  @override
  String get shufflePickClosest => 'NÆRMESTE TREFF';

  @override
  String shufflePickRelaxed(int count, String answers) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Ingenting ga treff på alle svarene, så dette valget ser bort fra svarene dine for $answers.',
      one:
          'Ingenting ga treff på alle svarene, så dette valget ser bort fra svaret ditt for $answers.',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickRelaxSeen => 'sett før';

  @override
  String get shufflePickRelaxProgress => 'ny eller påbegynt';

  @override
  String get shufflePickRelaxTime => 'tid';

  @override
  String get shufflePickRelaxGenre => 'sjanger';

  @override
  String get shufflePickRelaxLibrary => 'bibliotek';

  @override
  String shufflePickAnd(String first, String second) {
    return '$first og $second';
  }

  @override
  String get shufflePickMoreInfo => 'Mer info';

  @override
  String get shufflePickNotThisOne => 'Ikke denne';

  @override
  String get shufflePickShuffleAgain => 'Bland på nytt';

  @override
  String get shufflePickStartOver => 'Start på nytt';

  @override
  String shufflePickCount(int current, int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: 'Forslag $current av $totalString treff',
      one: 'Forslag $current av 1 treff',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickAlsoFits => 'PASSER OGSÅ';

  @override
  String get shufflePickInProgress => 'Påbegynt';

  @override
  String get shufflePickNothing => 'Ingenting å velge mellom';

  @override
  String get shufflePickLoadFailed => 'Kunne ikke laste inn fra serveren.';

  @override
  String get subtitleSyncTitle => 'Synkroniser med lyd';

  @override
  String get subtitleSyncAction => 'Synkroniser';

  @override
  String get subtitleSyncReset => 'Tilbakestill timing';

  @override
  String get subtitleSyncOriginalTiming => 'Opprinnelig timing';

  @override
  String get subtitleSyncHint =>
      'Serveren lytter til lyden og flytter undertekstene så de passer. På en lang video kan dette ta noen minutter.';

  @override
  String get subtitleSyncQueued => 'Venter på serveren';

  @override
  String get subtitleSyncAnalyzing => 'Lytter til lyden';

  @override
  String get subtitleSyncMatching => 'Tilpasser undertekstene';

  @override
  String get subtitleSyncAlreadySynced =>
      'Undertekstene stemmer allerede med lyden.';

  @override
  String get subtitleSyncNoMatch =>
      'Disse undertekstene stemmer ikke med lyden. De er sannsynligvis laget for en annen utgivelse.';

  @override
  String get subtitleSyncNoAudio =>
      'Serveren kan ikke lese lyden i denne videoen.';

  @override
  String get subtitleSyncUnavailable =>
      'Serveren kan ikke synkronisere undertekster akkurat nå. Prøv igjen senere.';

  @override
  String get subtitleSyncChanged =>
      'Undertekstene ble endret mens de ble synkronisert. Prøv igjen.';

  @override
  String get subtitleSyncFailed => 'Undertekstene kunne ikke synkroniseres.';

  @override
  String get subtitleSyncResetDone => 'Opprinnelig timing gjenopprettet.';

  @override
  String get subtitleSyncError =>
      'Fikk ikke kontakt med serverens synkronisering av undertekster.';

  @override
  String get subtitleSyncForbidden =>
      'Denne kontoen kan ikke synkronisere undertekster.';

  @override
  String subtitleSyncSynced(String offset) {
    return 'Synkronisert ($offset)';
  }

  @override
  String get subtitleSyncStillRunning =>
      'Serveren synkroniserer fortsatt. Den nye timingen vises neste gang undertekstene lastes inn.';

  @override
  String get favoriteMoviesRow => 'Favorittfilmer';

  @override
  String get favoriteSeriesRow => 'Favorittserier';

  @override
  String get favoriteEpisodesRow => 'Favorittepisoder';

  @override
  String get favoritePeopleRow => 'Favorittpersoner';

  @override
  String get favoriteArtistsRow => 'Favorittartister';

  @override
  String get favoriteMusicVideosRow => 'Favorittmusikkvideoer';

  @override
  String get favoriteAlbumsRow => 'Favorittalbum';

  @override
  String get favoriteSongsRow => 'Favorittsanger';

  @override
  String get imdbListsTitle => 'IMDb-lister';

  @override
  String get imdbListsSubtitle => 'Sorter topplisteradene fra IMDb.';

  @override
  String get tmdbListsTitle => 'TMDB-lister';

  @override
  String get tmdbListsSubtitle => 'Sorter topplisteradene fra TMDB.';

  @override
  String get tmdbListsNeedsKey =>
      'En API-nøkkel for TMDB må konfigureres i Moonbase-innstillingene for å bruke denne funksjonen.';

  @override
  String get seerrRowsTitle => 'Seerr-rader';

  @override
  String get seerrRowsSubtitle => 'Tilpass oppdagelsesrader fra Seerr.';

  @override
  String get customRowsTitle => 'Egendefinerte rader';

  @override
  String get customRowsSubtitle =>
      'AVANSERT: Konfigurer tilpassede rader på Hjem fra ulike kilder.';

  @override
  String get mediaTypeBadgesTitle => 'Merker for medietype';

  @override
  String get mediaTypeBadgesSubtitle =>
      'Vis FILM / SERIE-merker på kort i eksterne rader på Hjem-skjermen';

  @override
  String get refreshCustomRowsTitle => 'Oppdater egendefinerte rader';

  @override
  String get refreshCustomRowsSubtitle =>
      'Tving en fullstendig oppdatering av hurtigbufferne for egendefinerte rader.';

  @override
  String get refreshCustomRowsProgressTitle => 'Oppdaterer egendefinerte rader';

  @override
  String get refreshCustomRowsProgressBody =>
      'Oppdaterer de egendefinerte radene dine og hurtigbufferne deres...';

  @override
  String get refreshCustomRowsDone =>
      'De egendefinerte radene dine er oppdatert.';

  @override
  String refreshCustomRowsFailed(String detail) {
    return 'Kunne ikke oppdatere egendefinerte rader: $detail';
  }

  @override
  String get rewatchRowTitle => 'Se på nytt';

  @override
  String get displayRewatchRow => 'Vis «Se på nytt»-rad';

  @override
  String get displayRewatchRowSubtitle =>
      'Vis «Se på nytt»-rad i Hjem-seksjoner.';

  @override
  String get rewatchSortDescription =>
      'Velg sorteringsmetode for fullførte elementer';

  @override
  String get rewatchSortRecentlyWatched => 'Nylig sett';

  @override
  String get rewatchSortRandom => 'Tilfeldig';

  @override
  String get rewatchIncludeMovies => 'Inkluder filmer';

  @override
  String get rewatchIncludeMoviesSubtitle =>
      'Vis sette filmer i «Se på nytt»-raden';

  @override
  String get rewatchIncludeShows => 'Inkluder serier';

  @override
  String get rewatchIncludeShowsSubtitle =>
      'Vis sette TV-serier i «Se på nytt»-raden';

  @override
  String get rewatchIncludeCollections => 'Inkluder samlinger';

  @override
  String get rewatchIncludeCollectionsSubtitle =>
      'Vis sette samlinger i «Se på nytt»-raden';

  @override
  String get homeRowKindCollections => 'Samlingsrad';

  @override
  String homeRowKindCollectionsFrom(String server) {
    return 'Samlingsrad fra $server';
  }

  @override
  String get homeRowKindGenres => 'Sjangerrad';

  @override
  String get homeRowKindPlaylists => 'Spillelisterad';

  @override
  String get homeRowKindAudio => 'Lydrad';

  @override
  String get stillWatchingPromptDescription =>
      'Spør om du vil fortsette å se etter X episoder på rad.';

  @override
  String get audioRedetectTitle => 'Gjenkjenn på nytt og bruk anbefalte';

  @override
  String get audioRedetectSubtitle =>
      'Kjør lydgjenkjenning på nytt og tilbakestill til anbefalte innstillinger.';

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
