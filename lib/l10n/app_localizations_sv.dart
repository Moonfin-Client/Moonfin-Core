// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Swedish (`sv`).
class AppLocalizationsSv extends AppLocalizations {
  AppLocalizationsSv([String locale = 'sv']) : super(locale);

  @override
  String get appTitle => 'Moonfin';

  @override
  String get animeMarkerFiller => 'Utfyllnadsavsnitt';

  @override
  String get animeMarkerMixed => 'Mixat';

  @override
  String get animeMarkerAnimeCanon => 'Animekanon';

  @override
  String get animeMarkerMangaCanon => 'Mangakanon';

  @override
  String get animeMarkerSubbed => 'Undertextad';

  @override
  String get animeMarkerDubbed => 'Dubbad';

  @override
  String get animeMarkerSubbedAndDubbed => 'Undertextad/dubbad';

  @override
  String get animeMarkerSubbedShort => 'Textad';

  @override
  String get animeMarkerDubbedShort => 'Dubbad';

  @override
  String get animeMarkerSubbedAndDubbedShort => 'Text/dubb';

  @override
  String get animeMarkerPending => 'Väntar';

  @override
  String get animeMarkerRecap => 'Sammanfattning';

  @override
  String get interfaceLanguage => 'Gränssnittsspråk';

  @override
  String get systemLanguageDefault => 'Systemstandard';

  @override
  String get signIn => 'Logga in';

  @override
  String get signingIn => 'Loggar in...';

  @override
  String get empty => 'Tom';

  @override
  String connectingToServer(String serverName) {
    return 'Ansluter till $serverName';
  }

  @override
  String get quickConnect => 'Snabbanslutning';

  @override
  String get password => 'Lösenord';

  @override
  String get username => 'Användarnamn';

  @override
  String get email => 'E-post';

  @override
  String get quickConnectInstruction =>
      'Ange koden i serverns webbaserade kontrollpanel:';

  @override
  String get quickConnectScanHint =>
      'Eller skanna den här koden med en telefon som är inloggad på din server';

  @override
  String get quickConnectTapOrScanHint =>
      'Tryck för att godkänna i din webbläsare, eller skanna den här koden med en annan enhet';

  @override
  String get timesUpTitle => 'Tiden är ute';

  @override
  String get timesUpMessage => 'Det här kontot är inte tillgängligt just nu.';

  @override
  String timesUpMessageNamed(String name) {
    return '${name}s konto är inte tillgängligt just nu.';
  }

  @override
  String timesUpBackIn(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Tillbaka om $minutes minuter',
      one: 'Tillbaka om 1 minut',
    );
    return '$_temp0';
  }

  @override
  String timesUpResumesToday(String time) {
    return 'Du kan använda den igen i dag kl. $time.';
  }

  @override
  String timesUpResumesTomorrow(String time) {
    return 'Du kan använda den igen imorgon kl. $time.';
  }

  @override
  String timesUpResumesOn(String day, String time) {
    return 'Du kan använda den igen den $day kl. $time.';
  }

  @override
  String get waitingForAuthorization => 'Väntar på behörighet...';

  @override
  String get back => 'Tillbaka';

  @override
  String get serverUnavailable => 'Servern är inte tillgänglig';

  @override
  String get loginFailed => 'Inloggningen misslyckades';

  @override
  String get loginForbidden =>
      'Det går inte att logga in med det här kontot just nu. Det kan bero på att det är utanför de tillåtna tiderna, att kontot är spärrat eller inaktiverat. Försök igen senare eller kontakta en administratör.';

  @override
  String quickConnectUnavailable(String detail) {
    return 'Quick Connect är inte tillgängligt: $detail';
  }

  @override
  String quickConnectUnavailableWithStatus(String status, String detail) {
    return 'Quick Connect är inte tillgängligt ($status): $detail';
  }

  @override
  String get whosWatching => 'Vem tittar?';

  @override
  String get signedInOnThisDevice => 'Inloggad på den här enheten';

  @override
  String get pinRequired => 'PIN-kod krävs';

  @override
  String get passwordRequired => 'Lösenord krävs';

  @override
  String continueAsUser(String name) {
    return 'Fortsätt som $name';
  }

  @override
  String switchToUser(String name) {
    return 'Byt till $name';
  }

  @override
  String signedInAsOnServer(String user, String server) {
    return 'Inloggad som $user på $server';
  }

  @override
  String get accountActive => 'Aktiv';

  @override
  String get profilePictureChange => 'Byt bild';

  @override
  String get profilePictureRemove => 'Ta bort bilden';

  @override
  String get profilePictureEditHint => 'Byt profilbild';

  @override
  String profilePictureUnsupported(String server) {
    return 'Den här bilden kan inte användas som profilbild på $server';
  }

  @override
  String get profilePictureFailed => 'Det gick inte att uppdatera profilbilden';

  @override
  String get avatarPickerTitle => 'Välj en profilbild';

  @override
  String get avatarPickerSubtitle =>
      'Detta blir din profilbild på den här servern.';

  @override
  String get avatarPickerPeople => 'Personer';

  @override
  String get avatarPickerAnimals => 'Djur';

  @override
  String get avatarPickerUse => 'Använd den här profilbilden';

  @override
  String get avatarPickerUpdated => 'Profilbild uppdaterad';

  @override
  String get avatarPickerUploadPhoto => 'Ladda upp ett foto';

  @override
  String get avatarPickerNow => 'Nu';

  @override
  String get avatarPickerNew => 'Ny';

  @override
  String get avatarPickerYourPicture => 'Din bild nu';

  @override
  String get avatarPickerKeepCurrent => 'Behåll din nuvarande bild';

  @override
  String get addUser => 'Lägg till användare';

  @override
  String get selectServer => 'Välj server';

  @override
  String appVersionFooter(String version) {
    return 'Moonfin version $version';
  }

  @override
  String get savedServers => 'Sparade servrar';

  @override
  String get discoveredServers => 'Upptäckta servrar';

  @override
  String get noneFound => 'Ingen hittades';

  @override
  String get unableToConnectToServer => 'Det går inte att ansluta till servern';

  @override
  String get addServer => 'Lägg till server';

  @override
  String get embyConnect => 'Emby Connect';

  @override
  String get removeServer => 'Ta bort server';

  @override
  String removeServerConfirmation(String serverName) {
    return 'Ta bort \"$serverName\" från dina servrar?';
  }

  @override
  String get cancel => 'Avbryt';

  @override
  String get remove => 'Ta bort';

  @override
  String get connectToServer => 'Anslut till server';

  @override
  String get serverAddress => 'Serveradress';

  @override
  String get serverAddressHint => 'https://your-server.example.com';

  @override
  String get connect => 'Anslut';

  @override
  String get secureStorageUnavailable => 'Säker lagring är inte tillgänglig';

  @override
  String get secureStorageUnavailableMessage =>
      'Moonfin kunde inte komma åt systemets nyckelring. Du kan fortsätta logga in, men dina åtkomsttoken kanske inte kan lagras säkert förrän nyckelringen har låsts upp.';

  @override
  String get ok => 'OK';

  @override
  String get settingsAppearanceTheme => 'Apptema';

  @override
  String get detailScreenStyle => 'Stil för detaljsida';

  @override
  String get detailScreenStyleSubtitle =>
      'Hur en film eller serie ser ut när man öppnar den.';

  @override
  String detailScreenStyleTreeDescription(String themeName) {
    return 'Används för musik, böcker och spellistor när temat $themeName är aktiverat';
  }

  @override
  String get detailScreenStyleMoonfin => 'Klassisk';

  @override
  String get detailScreenStyleModern => 'Modern';

  @override
  String get detailScreenStyleSpotlight => 'Strålkastare';

  @override
  String get spotlightMoreActions => 'Fler åtgärder';

  @override
  String get spotlightCastCrewStudios =>
      'Skådespelare, filmteam och produktionsbolag';

  @override
  String get spotlightChaptersExtras => 'Kapitel och extramaterial';

  @override
  String get spotlightFileDetails => 'Filinformation';

  @override
  String get spotlightSimilarRecommendations => 'Liknande och rekommendationer';

  @override
  String get spotlightSeasonsEpisodes => 'Säsonger och avsnitt';

  @override
  String get spotlightMoreEpisodes => 'Fler avsnitt';

  @override
  String get spotlightFilmography => 'Filmografi';

  @override
  String get spotlightCollectionsCard => 'Samlingar';

  @override
  String get spotlightPlaylistOrder => 'Spellistans ordning';

  @override
  String get spotlightMoviesAndShows => 'Filmer och serier';

  @override
  String get spotlightSimilarSeerr => 'Liknande (Seerr)';

  @override
  String get spotlightRecommendationsSeerr => 'Rekommendationer (Seerr)';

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
      other: '$count faktauppgifter',
      one: '1 faktauppgift',
    );
    return '$_temp0';
  }

  @override
  String spotlightTagsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count taggar',
      one: '1 tagg',
    );
    return '$_temp0';
  }

  @override
  String spotlightStudiosCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count studior',
      one: '1 studio',
    );
    return '$_temp0';
  }

  @override
  String spotlightChaptersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kapitel',
      one: '1 kapitel',
    );
    return '$_temp0';
  }

  @override
  String spotlightExtrasCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count extrainslag',
      one: '1 extrainslag',
    );
    return '$_temp0';
  }

  @override
  String spotlightSeasonsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count säsonger',
      one: '1 säsong',
    );
    return '$_temp0';
  }

  @override
  String spotlightEpisodesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count avsnitt',
      one: '1 avsnitt',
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
      other: '$count spår',
      one: '1 spår',
    );
    return '$_temp0';
  }

  @override
  String spotlightItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count objekt',
      one: '1 objekt',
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
      other: '$count samlingar',
      one: '1 samling',
    );
    return '$_temp0';
  }

  @override
  String spotlightTitlesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count titlar',
      one: '1 titel',
    );
    return '$_temp0';
  }

  @override
  String get detailScreenStyleNouveau => 'Nouveau';

  @override
  String get detailScreenStyleMinimalist => 'Minimalistisk';

  @override
  String get detailScreenStyleStage => 'Stage';

  @override
  String get detailScreenStylePremiere => 'Premiär';

  @override
  String get detailScreenStyleQuickLook => 'Översikt';

  @override
  String get detailScreenStyleFrost => 'Frost';

  @override
  String get detailScreenStyleMarquee => 'Marquee';

  @override
  String get quickLookOpenFullPage => 'Öppna helsida';

  @override
  String get quickLookBackToClose => 'Tryck på Tillbaka för att stänga';

  @override
  String quickLookSeasonPlayed(int played, int total) {
    return '$played av $total';
  }

  @override
  String get expandedTabs => 'Expanderade flikar';

  @override
  String get expandedTabsSubtitle =>
      'Visa flikinnehåll automatiskt när du bläddrar bland flikarna. Stäng av för att öppna och stänga varje flik manuellt.';

  @override
  String get showTechnicalDetails => 'Visa tekniska detaljer';

  @override
  String get showTechnicalDetailsSubtitle =>
      'Visa kodek, upplösning och ströminformation i bannerns sammanfattning';

  @override
  String get detailShowFullDate => 'Visa hela datumet';

  @override
  String get detailShowFullDateSubtitle =>
      'Visa det fullständiga utgivnings- eller sändningsdatumet istället för bara året på informationssidorna';

  @override
  String get recommendationSystem => 'Rekommendationssystem';

  @override
  String get recommendationSystemSubtitle =>
      'Välj ”Moonfin rekommenderar” för förslag från ditt lokala bibliotek, ”Servern rekommenderar” för förslag från medieservern eller TMDb för likhetsbaserade förslag online. Förslag online kräver Seerr.';

  @override
  String get recommendationSystemMoonfin => 'Moonfin rekommenderar';

  @override
  String get recommendationSystemJellyfin => 'Servern rekommenderar';

  @override
  String get recommendationSystemTmdb => 'TMDb-likhet';

  @override
  String get recommendationSystemHybrid => 'Hybrid';

  @override
  String get recommendationsApplyParentalRatingCap =>
      'Använd åldersgränsen för rekommendationer';

  @override
  String get recommendationsApplyParentalRatingCapSubtitle =>
      'Begränsa förslagen från Moonfin rekommenderar efter innehållets åldersgräns';

  @override
  String get interfaceStyle => 'Gränssnittsstil';

  @override
  String get interfaceStyleSubtitle =>
      'I automatiskt läge följer utseendet din enhet. Välj Apple eller Material för att använda en viss stil.';

  @override
  String get appIcon => 'Appikon';

  @override
  String get appIconClassic => 'Klassisk';

  @override
  String get appIconDeepSea => 'Djuphavet';

  @override
  String get appIconPearl => 'Pärla';

  @override
  String get appIconAurora => 'Aurora';

  @override
  String get appIconDusk => 'Skymning';

  @override
  String get appIconEmber => 'Ember';

  @override
  String get appIconLagoon => 'Lagoon';

  @override
  String get appIconGilded => 'Förgylld';

  @override
  String get appIconNeon => 'Neon';

  @override
  String get appIconGraphite => 'Grafit';

  @override
  String get appIconBlossom => 'Blossom';

  @override
  String get appIconStarlight => 'Starlight';

  @override
  String get appIconAndroidCloses =>
      'Moonfin kommer att stängas för att byta ikon. Öppna den igen via den nya ikonen.';

  @override
  String get interfaceStyleAutomatic => 'Automatiskt';

  @override
  String get interfaceStyleApple => 'Apple';

  @override
  String get interfaceStyleMaterial => 'Material';

  @override
  String get interfaceLayout => 'Gränssnittets utformning';

  @override
  String get interfaceLayoutSubtitle =>
      'Åsidosätt den upptäckta layouten om enheten avläses felaktigt. Starta om Moonfin för att ändringarna ska träda i kraft.';

  @override
  String get interfaceLayoutAutomatic => 'Automatiskt';

  @override
  String get interfaceLayoutTv => 'TV';

  @override
  String get interfaceLayoutDesktop => 'Skrivbord';

  @override
  String get interfaceLayoutPhone => 'Telefon';

  @override
  String get glassQuality => 'Glaskvalitet';

  @override
  String get oledMode => 'OLED-läge';

  @override
  String get oledModeSubtitle =>
      'Förstärk svarta nyanser och ge bilderna mer djup. Fungerar bäst på OLED-skärmar.';

  @override
  String get oledModeSubtle => 'Subtil';

  @override
  String get oledModeVivid => 'Livfull';

  @override
  String get glassQualitySubtitle =>
      'I automatiskt läge väljs den glaseffekt som passar enheten bäst. Full ger bakgrundsoskärpa. Reducerad ger en enklare glaseffekt som avlastar grafikprocessorn.';

  @override
  String get glassQualityAuto => 'Auto';

  @override
  String get glassQualityFull => 'Full';

  @override
  String get glassQualityReduced => 'Reducerad';

  @override
  String get performanceMode => 'Prestanda';

  @override
  String get performanceModeSubtitle =>
      'I automatiskt läge anpassas prestandan efter enheten. På enheter med lite minne sparas färre bilder i minnet och trailrar visas som stillbilder. Ändringen får full effekt vid nästa start.';

  @override
  String get performanceModeAuto => 'Auto';

  @override
  String get performanceModeStandard => 'Standard';

  @override
  String get performanceModeReduced => 'Reducerad';

  @override
  String get rendererMode => 'Renderare';

  @override
  String get rendererModeSubtitle =>
      'Auto använder Impeller på enheter där grafiken körs smidigt och Skia på alla andra enheter. Välj Skia om animationer eller video ser fel ut. Träder i kraft vid nästa start.';

  @override
  String get rendererModeAuto => 'Auto';

  @override
  String get rendererModeSkia => 'Skia';

  @override
  String get trailerPreviewHeldBack =>
      'Avstängd eftersom prestandan är inställd på ”Reducerad” för den här enheten';

  @override
  String get settingsAppearanceThemeSubtitle =>
      'Välj ett eget tema och växla mellan ett gränssnitt inspirerat av Apple och ett inspirerat av Material.';

  @override
  String get customThemeTitle => 'Anpassat tema';

  @override
  String get customThemeSubtitle =>
      'Anpassade teman ändrar visuella element i hela Moonfin. Välj ett av alternativen som passar din stil.';

  @override
  String get keyboardStyle => 'Tangentbordsstil';

  @override
  String get keyboardStyleDescription =>
      'Inbyggt använder tv:ns eget tangentbord. Klassiskt är Moonfins ursprungliga tangentbord. Glas har större tangenter på en panel som liknar frostat glas. Dockat fyller nedre delen av skärmen och visar det du skriver ovanför tangenterna.';

  @override
  String get keyboardStyleNative => 'Inbyggt';

  @override
  String get keyboardStyleClassic => 'Klassisk';

  @override
  String get keyboardStyleGlass => 'Glas';

  @override
  String get keyboardStyleDocked => 'Dockat';

  @override
  String get keyboardSpace => 'mellanslag';

  @override
  String get keyboardHoldForAccents => 'håll ned för att välja accenttecken';

  @override
  String get keyboardClose => 'stäng';

  @override
  String get controller => 'Styrenhet';

  @override
  String get gamepadNavigation => 'Navigering med spelkontroll';

  @override
  String get gamepadNavigationDescription =>
      'Låt en ansluten spelkontroll flytta fokus och välja objekt';

  @override
  String get themeMoonfin => 'Moonfin';

  @override
  String get themeMoonfinSubtitle =>
      'Moonfins ursprungliga, avskalade standardtema.';

  @override
  String get themeNeonPulse => 'Neon Pulse';

  @override
  String get themeNeonPulseSubtitle =>
      'Synthwave-inspirerat tema med magentasken, cyanblå text och tydligare kontrast i gränssnittet';

  @override
  String get themeGlass => 'Glas';

  @override
  String get themeGlassSubtitle =>
      'Liquid glass-stil med drivande gradientbakgrund, frostade ytor och Apple-blå accentfärg';

  @override
  String get theme8BitHero => '8-bit Hero';

  @override
  String get theme8BitHeroSubtitle =>
      'Retro pixelkonst med kraftig palett, blockiga kanter, hårda skuggor och pixelteckensnitt';

  @override
  String get embyConnectSignInSubtitle =>
      'Logga in med ditt Emby Connect-konto';

  @override
  String get emailOrUsername => 'E-postadress eller användarnamn';

  @override
  String get selectAServer => 'Välj en server';

  @override
  String get tryAgain => 'Försök igen';

  @override
  String get noLinkedServers =>
      'Inga servrar länkade till detta Emby Connect-konto';

  @override
  String get invalidEmbyConnectCredentials => 'Ogiltiga Emby Connect-uppgifter';

  @override
  String get invalidEmbyConnectLogin =>
      'Ogiltigt användarnamn eller lösenord för Emby Connect';

  @override
  String get embyConnectExchangeNotSupported =>
      'Servern stöder inte Emby Connect-utbyte';

  @override
  String get embyConnectNetworkError =>
      'Nätverksfel vid kontakt med Emby Connect eller den valda servern';

  @override
  String get signInWithPlex => 'Logga in med Plex';

  @override
  String get plexLinkInstructions =>
      'Gå till plex.tv/link på valfri enhet och ange den här koden';

  @override
  String get plexOpenLink => 'Öppna plex.tv/link';

  @override
  String get plexWaitingForApproval => 'Väntar på att du ska godkänna koden...';

  @override
  String get plexSignInWithPassword => 'Logga in med lösenord';

  @override
  String get plexVerificationCode => 'Bekräftelsekod';

  @override
  String get plexNoServers => 'Inga Plex-servrar hittades för detta konto';

  @override
  String get loadingLinkedServers => 'Laddar länkade servrar...';

  @override
  String get connectingToServerEllipsis => 'Ansluter till server...';

  @override
  String get noReachableAddress => 'Ingen av de angivna adresserna gick att nå';

  @override
  String get invalidServerExchangeResponse =>
      'Ogiltigt svar från serverns slutpunkt för utbyte av inloggningsuppgifter';

  @override
  String unableToConnectTo(String target) {
    return 'Kan inte ansluta till $target';
  }

  @override
  String get exitApp => 'Vill du avsluta Moonfin?';

  @override
  String get exitAppConfirmation => 'Är du säker på att du vill avsluta?';

  @override
  String get exit => 'Avsluta';

  @override
  String get gameMenu => 'Meny';

  @override
  String get gamePaused => 'Pausad';

  @override
  String get gameSaveState => 'Spara tillstånd';

  @override
  String get games => 'Spel';

  @override
  String get gameLoadState => 'Ladda tillstånd';

  @override
  String get gameFastForward => 'Snabbspolning framåt';

  @override
  String get gameOrientation => 'Skärmorientering för spel';

  @override
  String get gameOrientationSubtitle =>
      'Skärmens orientering när du spelar spel';

  @override
  String get landscape => 'Liggande';

  @override
  String get portrait => 'Stående';

  @override
  String get gameEmulatorSettings => 'Emulatorinställningar';

  @override
  String get gameNoCoreOptions =>
      'Den här kärnan har inga justerbara alternativ.';

  @override
  String get gameHoldToOpenMenu => 'Håll in för att öppna menyn';

  @override
  String get gameKeepPlaying => 'Fortsätt spela';

  @override
  String get gameSaveAndExit => 'Spara och avsluta';

  @override
  String get gameExitGame => 'Avsluta spelet';

  @override
  String get gameSavingBeforeExit => 'Sparar…';

  @override
  String get gameSaveFailedStillPlaying =>
      'Det gick inte att spara speltillståndet. Spelet pågår fortfarande.';

  @override
  String get gamePlaybackUnsupported =>
      'Spel stöds inte på den här enheten än.';

  @override
  String get noHomeRowsLoaded =>
      'Det gick inte att läsa in några rader på startskärmen';

  @override
  String get noHomeRowsHint =>
      'Försök uppdatera eller visa färre avsnitt på startskärmen.';

  @override
  String get retryHomeRows => 'Läs in startskärmens rader igen';

  @override
  String get guide => 'Tablå';

  @override
  String get recordings => 'Inspelningar';

  @override
  String get schedule => 'Schema';

  @override
  String get series => 'Serier';

  @override
  String get noItemsFound => 'Inga objekt hittades';

  @override
  String get home => 'Hem';

  @override
  String get browseAll => 'Bläddra bland alla';

  @override
  String get genres => 'Genrer';

  @override
  String get collectionPlaceholder => 'Samlingsobjekt kommer att visas här';

  @override
  String get browseByLetter => 'Bläddra efter bokstav';

  @override
  String get alphabeticalBrowsePlaceholder => 'Alfabetisk bläddring visas här';

  @override
  String get suggestions => 'Förslag';

  @override
  String get suggestionsPlaceholder => 'Föreslagna objekt visas här';

  @override
  String get failedToLoadLibraries => 'Det gick inte att läsa in bibliotek';

  @override
  String get noLibrariesFound => 'Inga bibliotek hittades';

  @override
  String get library => 'Bibliotek';

  @override
  String get displaySettings => 'Visningsinställningar';

  @override
  String get allGenres => 'Alla genrer';

  @override
  String get noGenresFound => 'Inga genrer hittades';

  @override
  String failedToLoadFolderError(String error) {
    return 'Kunde inte läsa in mappen: $error';
  }

  @override
  String get thisFolderIsEmpty => 'Den här mappen är tom';

  @override
  String itemCountLabel(int count) {
    return '$count objekt';
  }

  @override
  String get failedToLoadFavorites => 'Det gick inte att läsa in favoriter';

  @override
  String get retry => 'Försök igen';

  @override
  String get noFavoritesYet => 'Inga favoriter än';

  @override
  String get favorites => 'Favoriter';

  @override
  String totalCountItems(int count) {
    return '$count objekt';
  }

  @override
  String get continuing => 'Pågående';

  @override
  String get ended => 'Avslutad';

  @override
  String get seriesStatusUnreleased => 'Ej släppt';

  @override
  String get sortAndFilter => 'Sortera och filtrera';

  @override
  String get type => 'Typ';

  @override
  String get sortBy => 'Sortera efter';

  @override
  String get display => 'Visa';

  @override
  String get imageType => 'Bildtyp';

  @override
  String get posterSize => 'Affischstorlek';

  @override
  String get small => 'Liten';

  @override
  String get medium => 'Mellan';

  @override
  String get large => 'Stor';

  @override
  String get extraLarge => 'Extra stor';

  @override
  String get uiScaleGrandparents => 'Mor- och farföräldrar';

  @override
  String get uiScaleGreatGrandparents => 'Mor- och farföräldrars föräldrar';

  @override
  String get scrollDirection => 'Rullningsriktning';

  @override
  String get scrollDirectionVertical => 'Lodrät';

  @override
  String get scrollDirectionHorizontal => 'Vågrät';

  @override
  String libraryGenresTitle(String name) {
    return '$name — Genrer';
  }

  @override
  String get views => 'Vyer';

  @override
  String get albums => 'Album';

  @override
  String get albumArtists => 'Albumartister';

  @override
  String get artists => 'Artister';

  @override
  String get bookmarks => 'Bokmärken';

  @override
  String get noSavedBookmarks => 'Inga sparade bokmärken för denna titel ännu.';

  @override
  String get openBook => 'Öppna boken';

  @override
  String get chapter => 'Kapitel';

  @override
  String get page => 'Sida';

  @override
  String get bookmark => 'Bokmärke';

  @override
  String get justNow => 'Just nu';

  @override
  String minutesAgo(int count) {
    return '$count min sedan';
  }

  @override
  String hoursAgo(int count) {
    return '$count tim sedan';
  }

  @override
  String daysAgo(int count) {
    return '$count d sedan';
  }

  @override
  String get discoverySubjects => 'Ämnen att upptäcka';

  @override
  String get apply => 'Tillämpa';

  @override
  String get openLink => 'Öppna länken';

  @override
  String get scanWithYourPhone => 'Skanna med din telefon';

  @override
  String get audiobookGenres => 'Ljudboksgenrer';

  @override
  String get scrollLeft => 'Bläddra åt vänster';

  @override
  String get scrollRight => 'Bläddra åt höger';

  @override
  String get scrollToTop => 'Rulla högst upp';

  @override
  String get couldNotLoadGenre =>
      'Det gick inte att ladda den här genren just nu.';

  @override
  String get continueReading => 'Fortsätt läsa';

  @override
  String get savedHighlights => 'Sparade markeringar';

  @override
  String get continueListening => 'Fortsätt lyssna';

  @override
  String get listen => 'Lyssna';

  @override
  String get resume => 'Återuppta';

  @override
  String get failedToLoadLibrary => 'Det gick inte att läsa in biblioteket';

  @override
  String get popularNow => 'Populärt just nu';

  @override
  String get savedForLater => 'Sparat till senare';

  @override
  String get topListens => 'Mest lyssnat';

  @override
  String get unreadDiscoveries => 'Olästa upptäckter';

  @override
  String get pickUpAgain => 'Fortsätt där du slutade';

  @override
  String get bookHighlightsDescription =>
      'Dina böcker med markeringar, favoriter eller påbörjad läsning.';

  @override
  String get handPickedFromLibrary => 'Handplockat från ditt bibliotek.';

  @override
  String get handPickedFromListeningQueue =>
      'Handplockat från din lyssningskö.';

  @override
  String get booksWithHighlights =>
      'Böcker med markeringar, favoriter eller påbörjad läsning.';

  @override
  String get jumpBackNarration => 'Fortsätt lyssna precis där du slutade.';

  @override
  String get unreadBooksReady => 'Olästa böcker redo för nästa tysta timme.';

  @override
  String get quickAccessFavorites =>
      'Snabb tillgång till böckerna du återkommer till.';

  @override
  String get searchAudiobooks => 'Sök ljudböcker';

  @override
  String get searchYourLibrary => 'Sök i ditt bibliotek';

  @override
  String get pickUpStory => 'Fortsätt berättelsen där du slutade';

  @override
  String get savedPlacesChapters =>
      'Dina sparade platser och oavslutade kapitel';

  @override
  String authorsCount(int count) {
    return '$count författare';
  }

  @override
  String genresCount(int count) {
    return '$count genrer';
  }

  @override
  String percentCompleted(int percent) {
    return '$percent % klart';
  }

  @override
  String get readyWhenYouAre => 'Redo när du är det';

  @override
  String get details => 'Detaljer';

  @override
  String get listeningRoom => 'Lyssningsrum';

  @override
  String get bookmarksAndProgress => 'Bokmärken och framsteg';

  @override
  String titlesArrangedForBrowsing(int count) {
    return 'Bläddra bland $count titlar och välj vad du vill läsa.';
  }

  @override
  String get titles => 'Titlar';

  @override
  String get allTitles => 'Alla titlar';

  @override
  String get authors => 'Författare';

  @override
  String get browseByAuthor => 'Bläddra efter författare';

  @override
  String get browseByGenre => 'Bläddra efter genre';

  @override
  String get discover => 'Upptäck';

  @override
  String get noBookmarkedItems => 'Inga bokmärkta objekt ännu';

  @override
  String get nothingMatchesSection =>
      'Inget matchar det här avsnittet ännu. Försök med en annan flik eller kom tillbaka efter att bibliotekssynkroniseringen är klar.';

  @override
  String get audiobooks => 'Ljudböcker';

  @override
  String noLabelFound(String label) {
    return 'Inga $label hittades';
  }

  @override
  String get folder => 'Mapp';

  @override
  String get filters => 'Filter';

  @override
  String get readingStatus => 'Lässtatus';

  @override
  String get playedStatus => 'Uppspelningsstatus';

  @override
  String get readStatus => 'Läst';

  @override
  String get watched => 'Sedd';

  @override
  String get unread => 'Oläst';

  @override
  String get unwatched => 'Osedd';

  @override
  String get seriesStatus => 'Seriestatus';

  @override
  String get allLibraries => 'Alla bibliotek';

  @override
  String get books => 'Böcker';

  @override
  String get latestBooks => 'Senaste böckerna';

  @override
  String get latestAudiobooks => 'Senaste ljudböckerna';

  @override
  String get latestComics => 'Senaste serietidningarna';

  @override
  String get comics => 'Serietidningar';

  @override
  String bookSeriesItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count böcker',
      one: '1 bok',
    );
    return '$_temp0';
  }

  @override
  String get bookFormatBook => 'Bok';

  @override
  String get bookFormatAudiobook => 'Ljudbok';

  @override
  String get bookFormatComic => 'Serietidning';

  @override
  String get noBooksFound => 'Inga böcker hittades';

  @override
  String get noBooksFoundDescription =>
      'Det här biblioteket innehåller ännu inga böcker, ljudböcker eller serietidningar.';

  @override
  String bookPercentRead(int percent) {
    return '$percent % läst';
  }

  @override
  String bookTimeLeft(String time) {
    return '$time kvar';
  }

  @override
  String get bookHeroRead => 'Läs';

  @override
  String get bookHeroListen => 'Lyssna';

  @override
  String get author => 'Författare';

  @override
  String get unknownAuthor => 'Okänd författare';

  @override
  String get uncategorized => 'Okategoriserad';

  @override
  String get overview => 'Översikt';

  @override
  String get noLibrivoxDescription =>
      'LibriVox har ännu ingen beskrivning av den här titeln.';

  @override
  String get readers => 'Inläsare';

  @override
  String get openLinks => 'Öppna länkar';

  @override
  String get librivoxPage => 'Sida på LibriVox';

  @override
  String get internetArchive => 'Internetarkivet';

  @override
  String get rssFeed => 'RSS-flöde';

  @override
  String get downloadZip => 'Ladda ner zip-fil';

  @override
  String sectionCountLabel(int count) {
    return '$count delar';
  }

  @override
  String firstPublished(int year) {
    return 'Först utgiven $year';
  }

  @override
  String get noOpenLibraryOverview =>
      'Open Library har ännu ingen beskrivning av den här titeln.';

  @override
  String get subjects => 'Ämnen';

  @override
  String get all => 'Alla';

  @override
  String booksCount(int count) {
    return '$count böcker';
  }

  @override
  String get couldNotLoadSubject =>
      'Det gick inte att ladda detta ämne just nu.';

  @override
  String get audiobookDetails => 'Information om ljudboken';

  @override
  String authorsCountTitle(int count) {
    return '$count författare';
  }

  @override
  String audiobookCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ljudböcker',
      one: '1 ljudbok',
    );
    return '$_temp0';
  }

  @override
  String get trackList => 'Låtlista';

  @override
  String get itemListPlaceholder => 'Objektlistan kommer att visas här';

  @override
  String get failedToLoad => 'Det gick inte att ladda';

  @override
  String get delete => 'Radera';

  @override
  String get save => 'Spara';

  @override
  String get moreLikeThis => 'Mer sånt här';

  @override
  String get castAndCrew => 'Skådespelare och filmteam';

  @override
  String get collection => 'Samling';

  @override
  String get episodes => 'Avsnitt';

  @override
  String get nextUp => 'Näst på tur';

  @override
  String get seasons => 'Säsonger';

  @override
  String get chapters => 'Kapitel';

  @override
  String get features => 'Extramaterial';

  @override
  String get movies => 'Filmer';

  @override
  String get musicVideos => 'Musikvideor';

  @override
  String get other => 'Övrigt';

  @override
  String get discography => 'Diskografi';

  @override
  String get similarArtists => 'Liknande artister';

  @override
  String get tableOfContents => 'Innehållsförteckning';

  @override
  String get tracklist => 'Låtlista';

  @override
  String discNumber(int number) {
    return 'Skiva $number';
  }

  @override
  String get biography => 'Biografi';

  @override
  String get authorDetails => 'Författarinformation';

  @override
  String get noOverviewAvailable =>
      'Ingen översikt tillgänglig för denna titel ännu.';

  @override
  String get noBiographyAvailable =>
      'Ingen biografi tillgänglig för denna författare.';

  @override
  String get unableToLoadAuthorDetails =>
      'Det går inte att ladda författarinformation just nu.';

  @override
  String published(int year) {
    return 'Utgiven $year';
  }

  @override
  String get publicationDateUnknown => 'Publiceringsdatum okänt';

  @override
  String seasonCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count säsonger',
      one: '1 säsong',
    );
    return '$_temp0';
  }

  @override
  String endsAt(String time) {
    return 'Slutar $time';
  }

  @override
  String get items => 'Objekt';

  @override
  String get extras => 'Extramaterial';

  @override
  String get additionalParts => 'Ytterligare delar';

  @override
  String get behindTheScenes => 'Bakom kulisserna';

  @override
  String get deletedScenes => 'Borttagna scener';

  @override
  String get featurettes => 'Korta dokumentärer';

  @override
  String get interviews => 'Intervjuer';

  @override
  String get scenes => 'Scener';

  @override
  String get shorts => 'Kortfilmer';

  @override
  String get trailers => 'Trailrar';

  @override
  String timeRemaining(String time) {
    return '$time kvar';
  }

  @override
  String endsIn(String time) {
    return 'Slutar om $time';
  }

  @override
  String get view => 'Visa';

  @override
  String get resumeReading => 'Återuppta läsning';

  @override
  String get read => 'Läs';

  @override
  String resumeFrom(String position) {
    return 'Återuppta från $position';
  }

  @override
  String get play => 'Spela upp';

  @override
  String get startOver => 'Börja om från början';

  @override
  String get restart => 'Starta om';

  @override
  String get readOffline => 'Läs offline';

  @override
  String get playOffline => 'Spela upp offline';

  @override
  String get audio => 'Ljud';

  @override
  String get subtitles => 'Undertexter';

  @override
  String get version => 'Version';

  @override
  String get cast => 'Casta';

  @override
  String get castMembers => 'Medverkande';

  @override
  String get trailer => 'Trailer';

  @override
  String get finished => 'Färdig';

  @override
  String get favorited => 'Favoritmarkerad';

  @override
  String get favorite => 'Favorit';

  @override
  String get playlist => 'Spellista';

  @override
  String get downloaded => 'Nedladdat';

  @override
  String get finalizingDownload => 'Slutför…';

  @override
  String get queuedDownload => 'I kö';

  @override
  String queuedMoreCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ytterligare $count i kö',
      one: 'Ytterligare 1 i kö',
    );
    return '$_temp0';
  }

  @override
  String get downloadAll => 'Ladda ner alla';

  @override
  String get download => 'Ladda ner';

  @override
  String get deleteDownloaded => 'Ta bort nedladdade';

  @override
  String get goToSeries => 'Gå till serien';

  @override
  String get goToAlbum => 'Gå till albumet';

  @override
  String get goToArtist => 'Gå till artisten';

  @override
  String get goToAlbumOrArtist => 'Gå till albumet eller artisten';

  @override
  String get editMetadata => 'Redigera metadata';

  @override
  String get less => 'Mindre';

  @override
  String get more => 'Mer';

  @override
  String get deleteItem => 'Ta bort objekt';

  @override
  String get deletePlaylist => 'Ta bort spellista';

  @override
  String get deletePlaylistMessage =>
      'Ta bort den här spellistan från servern?';

  @override
  String get deleteItemMessage => 'Ta bort det här objektet från servern?';

  @override
  String get failedToDeletePlaylist => 'Det gick inte att ta bort spellistan';

  @override
  String get failedToDeleteItem => 'Det gick inte att ta bort objektet';

  @override
  String failedToDeleteItemWithError(String error) {
    return 'Borttagningen misslyckades med följande fel: $error';
  }

  @override
  String get renamePlaylist => 'Byt namn på spellistan';

  @override
  String get playlistName => 'Spellistans namn';

  @override
  String get deleteDownloadedAlbum => 'Ta bort nedladdat album';

  @override
  String deleteDownloadedTracksMessage(String title) {
    return 'Ta bort nedladdade spår för \"$title\"?';
  }

  @override
  String get downloadedTracksDeleted => 'Nedladdade spår raderade';

  @override
  String get downloadedTracksDeleteFailed =>
      'Vissa nedladdade spår kunde inte raderas';

  @override
  String get noTracksLoaded => 'Inga spår laddade';

  @override
  String noItemsLoaded(String itemLabel) {
    return 'Inga $itemLabel har lästs in';
  }

  @override
  String downloadingTitle(String title, int count) {
    return 'Laddar ner $title ($count objekt)...';
  }

  @override
  String deleteConfirmMessage(String name) {
    return 'Är du säker på att du vill ta bort \"$name\" från servern? Åtgärden kan inte ångras.';
  }

  @override
  String get itemDeleted => 'Objektet har tagits bort';

  @override
  String get noPlayableTrailerFound => 'Ingen spelbar trailer hittades.';

  @override
  String unsupportedBookFormat(String extension) {
    return 'Bokformatet stöds inte: .$extension';
  }

  @override
  String get audioTrack => 'Ljudspår';

  @override
  String get noOtherAudioTracks => 'Inga andra ljudspår';

  @override
  String get subtitleTrack => 'Undertextspår';

  @override
  String get none => 'Ingen';

  @override
  String get downloadSubtitlesLabel => 'Ladda ner undertexter...';

  @override
  String get searchOpenSubtitlesPlugin => 'Sök med OpenSubtitles';

  @override
  String get downloadSubtitles => 'Ladda ner undertexter';

  @override
  String get searchingSubtitles => 'Söker efter undertexter…';

  @override
  String get fetchingSubtitles => 'Hämtar undertexter';

  @override
  String get downloadingSubtitle => 'Hämtar undertexter…';

  @override
  String get selectedSubtitleInvalid => 'Den valda undertexten är ogiltig.';

  @override
  String subtitleDownloadedSelected(String name) {
    return 'Undertext nedladdad och vald: $name';
  }

  @override
  String get subtitleDownloadedPending =>
      'Undertext nedladdad. Det kan ta en stund innan Jellyfin uppdaterar objektet.';

  @override
  String noRemoteSubtitlesFound(String language) {
    return 'Inga fjärrundertexter hittades för $language.';
  }

  @override
  String get selectVersion => 'Välj version';

  @override
  String versionNumber(int number) {
    return 'Version $number';
  }

  @override
  String get downloadAllQuality => 'Ladda ner alla — kvalitet';

  @override
  String get downloadQuality => 'Nedladdningskvalitet';

  @override
  String get downloadQualityHigh => 'Hög';

  @override
  String get downloadQualityMedium => 'Mellan';

  @override
  String get downloadQualityLow => 'Låg';

  @override
  String get downloadQualityMobile => 'Mobil';

  @override
  String get originalFileNoReencoding => 'Originalfil, ingen omkodning';

  @override
  String get originalFilesNoReencoding => 'Originalfiler, ingen omkodning';

  @override
  String get noEpisodesLoaded => 'Inga avsnitt laddade';

  @override
  String get downloadScopeTitle => 'Vad du vill ladda ner';

  @override
  String get downloadAllEpisodes => 'Alla avsnitt';

  @override
  String get downloadUnwatchedEpisodes => 'Alla avsnitt som jag inte har sett';

  @override
  String get downloadAllMovies => 'Alla filmer';

  @override
  String get downloadUnwatchedMovies => 'Alla filmer jag inte har sett';

  @override
  String get downloadAllItems => 'Alla objekt';

  @override
  String get downloadUnwatchedItems => 'Alla olästa objekt';

  @override
  String get downloadScopeLoading => 'Laddar objekt...';

  @override
  String get downloadScopeLoadFailed =>
      'Det gick inte att läsa in listan över objekt att ladda ner';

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
    return '$count okänt';
  }

  @override
  String downloadingItem(String name, String quality) {
    return 'Laddar ner $name ($quality)...';
  }

  @override
  String get deleteDownloadedFiles => 'Ta bort nedladdade filer';

  @override
  String deleteLocalFilesMessage(String typeLabel) {
    return 'Ta bort lokala filer för $typeLabel?\n\nDet frigör lagringsutrymme. Du kan ladda ner dem igen senare.';
  }

  @override
  String get downloadedFilesDeleted => 'Nedladdade filer raderade';

  @override
  String get failedToDeleteFiles => 'Det gick inte att radera filer';

  @override
  String get deleteFiles => 'Ta bort filer';

  @override
  String get director => 'REGISSÖR';

  @override
  String get starring => 'I ROLLERNA';

  @override
  String get directors => 'REGISSÖRER';

  @override
  String get writer => 'MANUSFÖRFATTARE';

  @override
  String get writers => 'MANUSFÖRFATTARE';

  @override
  String get episodeDirector => 'Avsnittsregissör';

  @override
  String episodeDirectorWithRole(String role) {
    return '$role (avsnittsregissör)';
  }

  @override
  String get episodeWriter => 'Manusförfattare för avsnittet';

  @override
  String episodeWriterWithRole(String role) {
    return '$role (avsnittets manusförfattare)';
  }

  @override
  String get guestStar => 'Gästskådespelare';

  @override
  String guestStarWithRole(String role) {
    return '$role (gästroll)';
  }

  @override
  String get studio => 'STUDIO';

  @override
  String studioMoreCount(int count) {
    return '+$count till';
  }

  @override
  String totalEpisodes(int count) {
    return '$count avsnitt';
  }

  @override
  String episodeProgress(int watched, int total) {
    return '$watched / $total';
  }

  @override
  String episodeLabel(int number) {
    return 'Avsnitt $number';
  }

  @override
  String chapterNumber(int number) {
    return 'Kapitel $number';
  }

  @override
  String trackCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count spår',
      one: '1 spår',
    );
    return '$_temp0';
  }

  @override
  String chapterCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kapitel',
      one: '1 kapitel',
    );
    return '$_temp0';
  }

  @override
  String born(String date) {
    return 'Född $date';
  }

  @override
  String died(String date) {
    return 'Död $date';
  }

  @override
  String age(int age) {
    return '$age år';
  }

  @override
  String get showLess => 'Visa mindre';

  @override
  String get readMore => 'Läs mer';

  @override
  String get shuffle => 'Blanda';

  @override
  String get shuffleAll => 'Slumpa alla';

  @override
  String get shuffleAllMusic => 'Blanda all musik';

  @override
  String get carSignInPrompt => 'Logga in på Moonfin på din telefon';

  @override
  String get carServerUnreachable => 'Kan inte nå din server';

  @override
  String get carListenNow => 'Lyssna nu';

  @override
  String get carRecentlyPlayed => 'Senast spelade';

  @override
  String get carInstantMix => 'Direktmix';

  @override
  String downloadsCount(int count) {
    return '$count nedladdningar';
  }

  @override
  String get perfectMatch => 'Perfekt matchning';

  @override
  String get aiTranslated => 'Översatt med AI';

  @override
  String get machineTranslated => 'Maskinöversatt';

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
    return 'Du behöver behörighet att hantera undertexter i Jellyfin för att utföra åtgärden ”$action”.';
  }

  @override
  String remoteSubtitleNotFoundError(String action) {
    return 'Objektet hittades inte på servern när åtgärden ”$action” skulle utföras för externa undertexter.';
  }

  @override
  String remoteSubtitleDetailError(String action, String detail) {
    return 'Åtgärden ”$action” för externa undertexter misslyckades: $detail';
  }

  @override
  String remoteSubtitleHttpError(String action, int status) {
    return 'Åtgärden ”$action” för externa undertexter misslyckades (HTTP $status).';
  }

  @override
  String remoteSubtitleGenericError(String action) {
    return 'Åtgärden ”$action” för externa undertexter misslyckades.';
  }

  @override
  String deleteSeriesFiles(String name) {
    return 'alla nedladdade avsnitt för \"$name\"';
  }

  @override
  String get deleteSeasonFiles =>
      'alla nedladdade avsnitt under den här säsongen';

  @override
  String get stillWatching => 'Tittar du fortfarande?';

  @override
  String get unableToLoadTrailerStream => 'Det gick inte att läsa in trailern.';

  @override
  String get trailerTimedOut =>
      'Tidsgränsen för att läsa in trailern överskreds.';

  @override
  String get playbackFailedForTrailer =>
      'Uppspelningen misslyckades för den här trailern.';

  @override
  String photoCountOf(int current, int total) {
    return '$current / $total';
  }

  @override
  String get castingUnavailableOffline =>
      'Casting är inte tillgängligt under offlineuppspelning.';

  @override
  String castActionFailed(String label, String error) {
    return '$label-åtgärden misslyckades: $error';
  }

  @override
  String failedToSetCastVolume(String error) {
    return 'Kunde inte ställa in volymen för cast: $error';
  }

  @override
  String castControlsTitle(String label) {
    return '$label-kontroller';
  }

  @override
  String get deviceVolume => 'Enhetsvolym';

  @override
  String get unavailable => 'Inte tillgänglig';

  @override
  String get pause => 'Pausa';

  @override
  String get syncPosition => 'Synkronisera position';

  @override
  String stopCast(String label) {
    return 'Stoppa $label';
  }

  @override
  String get playerQueue => 'Uppspelningskö';

  @override
  String get playerPreviousQueueItem => 'Föregående i kön';

  @override
  String get playerNextQueueItem => 'Nästa i kön';

  @override
  String get queueIsEmpty => 'Kön är tom';

  @override
  String trackNumber(int number) {
    return 'Spår $number';
  }

  @override
  String get remotePlayback => 'Fjärruppspelning';

  @override
  String get castingToGoogleCast => 'Castar till Google Cast';

  @override
  String get castingViaAirPlay => 'Castar via AirPlay';

  @override
  String get castingViaDlna => 'Castar via DLNA';

  @override
  String secondsCount(int seconds) {
    return '$seconds sekunder';
  }

  @override
  String get longPressToUnlock => 'Håll ned för att låsa upp';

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
  String get audioDelay => 'Ljudfördröjning';

  @override
  String delayMinusMs(int value) {
    return '−$value ms';
  }

  @override
  String delayPlusMs(int value) {
    return '+$value ms';
  }

  @override
  String get subtitleDelay => 'Undertextfördröjning';

  @override
  String get reset => 'Återställ';

  @override
  String get unknown => 'Okänd';

  @override
  String get unknownSize => 'Okänd storlek';

  @override
  String get unknownCodec => 'Okänd kodek';

  @override
  String get playbackInformation => 'Uppspelningsinformation';

  @override
  String get showMpvStats => 'Visa mpv-statistik (Skift+I)';

  @override
  String get hideMpvStats => 'Dölj mpv-statistik (Skift+I)';

  @override
  String get showPlaybackStats => 'Visa uppspelningsstatistik';

  @override
  String get hidePlaybackStats => 'Dölj uppspelningsstatistik';

  @override
  String get playbackStatsNetworkActivity => 'Nätverksaktivitet';

  @override
  String get playbackStatsBufferHealth => 'Buffertstatus';

  @override
  String get playbackStatsBufferMemory => 'Buffertminne';

  @override
  String get playbackStatsRebuffers => 'Antal ombuffringar';

  @override
  String get keyboardShortcutsTitle => 'Tangentbordsgenvägar';

  @override
  String get keyboardShortcutsSubtitle =>
      'Tangenter för appen, videospelaren och läsaren';

  @override
  String get keyboardShortcutsPlayerHint =>
      'Tryck på ? eller F1 under uppspelningen för att visa listan utan att lämna spelaren.';

  @override
  String get keyboardShortcutsSectionApp => 'Överallt';

  @override
  String get keyboardShortcutsSectionAppScope => 'På vilken skärm som helst';

  @override
  String get keyboardShortcutsSectionPlayer => 'Videospelare';

  @override
  String get keyboardShortcutsSectionPlayerScope =>
      'När en video är öppen, spelas upp eller är pausad';

  @override
  String get keyboardShortcutsSectionReader => 'Bok- och serieläsare';

  @override
  String get keyboardShortcutsSectionReaderScope =>
      'När man läser en bok eller en serietidning';

  @override
  String get keyNameArrowKeys => 'Piltangenterna';

  @override
  String get keyNameSpace => 'Mellanslag';

  @override
  String get keyNameEnter => 'Enter';

  @override
  String get keyNameEsc => 'Esc';

  @override
  String get keyNameBackspace => 'Backsteg';

  @override
  String get keyNameDelete => 'Radera';

  @override
  String get keyNamePageUp => 'Page Up';

  @override
  String get keyNamePageDown => 'Page Down';

  @override
  String get keyNameHome => 'Hem';

  @override
  String get keyNameEnd => 'End';

  @override
  String get keyNameShift => 'Skift';

  @override
  String get keyNameCtrl => 'Ctrl';

  @override
  String get keyNameAlt => 'Alt';

  @override
  String get keyNameScrollWheel => 'Rullhjul';

  @override
  String get shortcutMoveFocus => 'Bläddra mellan objekten';

  @override
  String get shortcutActivate => 'Öppna det markerade objektet';

  @override
  String get shortcutGoBack => 'Gå tillbaka';

  @override
  String get shortcutToggleFullscreen =>
      'Aktivera eller inaktivera helskärmsläge';

  @override
  String get shortcutQuit => 'Avsluta Moonfin';

  @override
  String get shortcutPlayPause => 'Spela upp eller pausa';

  @override
  String get shortcutShowControlsOrPlayPause =>
      'Visa kontrollerna, eller växla mellan uppspelning och paus om de redan visas';

  @override
  String get shortcutSeekBack => 'Hoppa bakåt (håll ned för längre hopp)';

  @override
  String get shortcutSeekForward => 'Hoppa framåt (håll ned för längre hopp)';

  @override
  String get shortcutVolumeUp => 'Höj volymen';

  @override
  String get shortcutVolumeDown => 'Sänk volymen';

  @override
  String get shortcutMute => 'Stäng av eller slå på ljudet';

  @override
  String get shortcutToggleSubtitles => 'Slå på eller stäng av undertexter';

  @override
  String get shortcutSlower => 'Sänk uppspelningshastigheten';

  @override
  String get shortcutFaster => 'Höj uppspelningshastigheten';

  @override
  String get shortcutPlaybackInfo => 'Visa uppspelningsinformation';

  @override
  String get shortcutMpvStats => 'Visa eller dölj mpv-statistik';

  @override
  String get shortcutRecropBlackBars => 'Beskär svarta fält';

  @override
  String get shortcutLeaveFullscreenOrStop =>
      'Avsluta helskärmsläget eller stoppa uppspelningen om helskärmsläget är av';

  @override
  String get shortcutHideControls => 'Dölj kontrollerna';

  @override
  String get shortcutStopPlayback => 'Avbryt uppspelningen';

  @override
  String get shortcutNextItem => 'Nästa objekt';

  @override
  String get shortcutPreviousItem => 'Föregående objekt';

  @override
  String get shortcutSkipSegment =>
      'Hoppa över intro eller eftertexter när det erbjuds';

  @override
  String get shortcutShowShortcuts => 'Visa den här listan';

  @override
  String get shortcutNextPage => 'Nästa sida';

  @override
  String get shortcutPreviousPage => 'Föregående sida';

  @override
  String get shortcutScrollPage => 'Bläddra på sidan (e-böcker)';

  @override
  String get shortcutFirstPage => 'Första sidan eller början av kapitlet';

  @override
  String get shortcutLastPage => 'Sista sidan eller slutet av kapitlet';

  @override
  String get shortcutZoom => 'Zooma in eller ut (serier)';

  @override
  String get shortcutResetZoom => 'Återställ zoom (serier)';

  @override
  String get playback => 'Uppspelning';

  @override
  String get playMethod => 'Uppspelningsmetod';

  @override
  String get directPlay => 'Direktuppspelning';

  @override
  String get directStream => 'Direktströmning';

  @override
  String get transcoding => 'Omkodning';

  @override
  String get transcodeReasons => 'Orsaker till omkodning';

  @override
  String get player => 'Spelare';

  @override
  String get container => 'Behållare';

  @override
  String get bitrate => 'Bithastighet';

  @override
  String get video => 'Video';

  @override
  String get resolution => 'Upplösning';

  @override
  String get hdr => 'HDR';

  @override
  String get videoRenderer => 'Videorenderare';

  @override
  String get videoRendererDescription =>
      'Ett inbyggt fönster ger jämnast rörelser och skickar HDR-bilden till skärmen utan att bearbeta den. Prova ett annat alternativ om videon inte visas som den ska.';

  @override
  String get videoRendererNativeWindow => 'Inbyggt fönster (rekommenderas)';

  @override
  String get videoRendererNativeHdrOnly => 'Inbyggt fönster endast för HDR';

  @override
  String get videoRendererInApp => 'I appen (äldre version)';

  @override
  String get track => 'Spår';

  @override
  String get channels => 'Kanaler';

  @override
  String get format => 'Format';

  @override
  String get external => 'Extern';

  @override
  String get embedded => 'Inbäddad';

  @override
  String castSessionError(String protocol) {
    return '$protocol-sessionsfel';
  }

  @override
  String failedToLoadBookDetails(String error) {
    return 'Kunde inte läsa in bokinformation: $error';
  }

  @override
  String get epubUnavailableOnPlatform =>
      'EPUB-rendering i appen är inte tillgänglig på den här plattformen ännu.';

  @override
  String get bookReadingUnavailableTitle =>
      'Man kan inte läsa böcker på Apple TV';

  @override
  String get bookReadingUnavailableMessage =>
      'Öppna den i Moonfin på en mobil, surfplatta eller dator för att läsa den. Ljudböckerna kan fortfarande spelas upp här.';

  @override
  String formatCannotRenderInApp(String extension) {
    return 'Det här formatet (.$extension) kan inte visas i appen än.';
  }

  @override
  String get embeddedRenderingUnavailable =>
      'Inbäddad dokumentrendering är inte tillgänglig på den här plattformen.';

  @override
  String get couldNotOpenExternalViewer =>
      'Det gick inte att öppna ett externt visningsprogram.';

  @override
  String failedToOpenInAppReader(String error) {
    return 'Kunde inte öppna läsaren i appen: $error';
  }

  @override
  String bookmarkAlreadySaved(String label) {
    return 'Bokmärket är redan sparat vid $label.';
  }

  @override
  String bookmarkAdded(String label) {
    return 'Bokmärke tillagt: $label';
  }

  @override
  String get noBookmarksYet =>
      'Inga bokmärken än.\nTryck på bokmärkesikonen medan du läser för att spara din position.';

  @override
  String get noTableOfContentsAvailable =>
      'Ingen innehållsförteckning tillgänglig';

  @override
  String pageLabel(int number) {
    return 'Sida $number';
  }

  @override
  String get position => 'Position';

  @override
  String get bookReader => 'Bokläsare';

  @override
  String formatExtension(String extension) {
    return 'Format: .$extension';
  }

  @override
  String percentRead(String percent) {
    return '$percent % läst';
  }

  @override
  String get updating => 'Uppdaterar...';

  @override
  String get markUnread => 'Markera som oläst';

  @override
  String get markAsRead => 'Markera som läst';

  @override
  String get reloadReader => 'Läs in läsaren igen';

  @override
  String get noPagesFound => 'Inga sidor hittades.';

  @override
  String get failedToDecodePageImage => 'Det gick inte att avkoda sidbilden.';

  @override
  String resetZoom(String zoom) {
    return 'Återställ zoom (${zoom}x)';
  }

  @override
  String get singlePage => 'En sida';

  @override
  String get twoPageSpread => 'Uppslag';

  @override
  String get addBookmark => 'Lägg till bokmärke';

  @override
  String get bookmarksEllipsis => 'Bokmärken...';

  @override
  String get markedAsRead => 'Markerad som läst';

  @override
  String get markedAsUnread => 'Markerad som oläst';

  @override
  String failedToUpdateReadState(String error) {
    return 'Kunde inte uppdatera lässtatus: $error';
  }

  @override
  String get themeSystem => 'Tema: System';

  @override
  String get themeLight => 'Tema: Ljust';

  @override
  String get themeDark => 'Tema: Mörkt';

  @override
  String get themeSepia => 'Tema: Sepia';

  @override
  String get invertColorsFixedLayout => 'Invertera färger (fast layout)';

  @override
  String get invertColorsPdf => 'Invertera färger (PDF)';

  @override
  String get preparingInAppReader => 'Förbereder läsare i appen...';

  @override
  String get pdfDataNotAvailable => 'PDF-data är inte tillgängliga.';

  @override
  String get readerFallbackModeActive => 'Läsarens reservläge är aktivt';

  @override
  String platformCannotHostDocumentEngine(String extension) {
    return 'Den här plattformen kan inte köra den inbyggda dokumentmotorn för $extension-filer.';
  }

  @override
  String get reloadReaderPlatformHint =>
      'Välj ”Läs in läsaren igen” när du har bytt till en plattform som stöds (Android, iOS eller macOS).';

  @override
  String get openExternally => 'Öppna externt';

  @override
  String get noEpubChaptersFound => 'Inga EPUB-kapitel hittades.';

  @override
  String get readerNotReady => 'Läsaren är inte redo.';

  @override
  String get seriesRecordings => 'Serieinspelningar';

  @override
  String get now => 'Nu';

  @override
  String get sports => 'Sport';

  @override
  String get news => 'Nyheter';

  @override
  String get kids => 'Barn';

  @override
  String get premiere => 'Premiär';

  @override
  String get guideRepeatBadge => 'Repris';

  @override
  String get guideTimeline => 'Tablåns tidslinje';

  @override
  String failedToLoadGuide(String error) {
    return 'Kunde inte läsa in tablån: $error';
  }

  @override
  String get noChannelsFound => 'Inga kanaler hittades';

  @override
  String get noProgramData => 'Inga programuppgifter';

  @override
  String get liveBadge => 'DIREKT';

  @override
  String get liveTvJumpToLive => 'Gå till direktsändningen';

  @override
  String guideNextProgram(String time, String title) {
    return 'Nästa: $time  $title';
  }

  @override
  String guideMinutesLeft(int minutes) {
    return '$minutes min kvar';
  }

  @override
  String guideHoursLeft(int hours) {
    return '$hours tim kvar';
  }

  @override
  String guideHoursMinutesLeft(int hours, int minutes) {
    return '$hours tim $minutes min kvar';
  }

  @override
  String get movie => 'Film';

  @override
  String get removedFromFavoriteChannels => 'Borttagen från favoritkanaler';

  @override
  String get addedToFavoriteChannels => 'Tillagd till favoritkanaler';

  @override
  String get failedToUpdateFavoriteChannel =>
      'Det gick inte att uppdatera favoritkanalen';

  @override
  String get unfavoriteChannel => 'Ta bort kanalen från favoriter';

  @override
  String get favoriteChannel => 'Lägg till kanalen i favoriter';

  @override
  String get record => 'Spela in';

  @override
  String nextSeriesRecording(String dateTime) {
    return 'Nästa inspelning av serien: $dateTime';
  }

  @override
  String get noUpcomingSeriesRecording =>
      'Serien är schemalagd för inspelning, men i programguiden finns inga kommande avsnitt';

  @override
  String get seriesRecordingSkipsShowing =>
      'Den här sändningen hoppas över vid serieinspelningen';

  @override
  String get seriesRecordingEpisodesQuestion => 'Vilka avsnitt bör spelas in?';

  @override
  String get seriesRecordingAllEpisodes => 'Alla avsnitt';

  @override
  String get seriesRecordingAllEpisodesDescription =>
      'Varje sändning, inklusive repriser';

  @override
  String get seriesRecordingNotRecordedEpisodes =>
      'Avsnitt som ännu inte har spelats in';

  @override
  String get seriesRecordingNotRecordedEpisodesDescription =>
      'Hoppar över avsnitt som redan finns i ditt bibliotek och spelar in varje avsnitt en gång';

  @override
  String get seriesRecordingNewEpisodesOnly => 'Endast nya avsnitt';

  @override
  String get seriesRecordingNewEpisodesOnlyDescription =>
      'Endast första sändningar, inga repriser';

  @override
  String get seriesRecordingSettings => 'Serieinställningar';

  @override
  String get seriesRecordingUpdated => 'Serieinspelningen har uppdaterats';

  @override
  String get failedToUpdateSeriesRecording =>
      'Det går inte att uppdatera serieinspelningen';

  @override
  String get recordCurrentEpisode => 'Spela in det här avsnittet';

  @override
  String get recordCurrentProgram => 'Spela in det här programmet';

  @override
  String get cancelCurrentRecording => 'Avbryt denna inspelning';

  @override
  String get cancelRecordingAction => 'Avbryt inspelning';

  @override
  String get programSetToRecord => 'Programmet är inställt för inspelning';

  @override
  String get recordingCancelled => 'Inspelningen avbröts';

  @override
  String get unableToCreateRecording => 'Kunde inte skapa inspelning';

  @override
  String get recordSeries => 'Spela in serien';

  @override
  String get seriesSetToRecord => 'Serien är schemalagd för inspelning';

  @override
  String get seriesRecordingCancelled => 'Serieinspelningen har avbrutits';

  @override
  String get unableToCreateSeriesRecording =>
      'Det går inte att skapa en serieinspelning';

  @override
  String get watch => 'Titta';

  @override
  String get watchChannelLive => 'Se kanalen live';

  @override
  String get liveTvWatchFromStart => 'Titta från början';

  @override
  String get liveTvRecordingFromStartPrompt =>
      'Det här programmet spelas in, så du kan titta på det från början.';

  @override
  String get close => 'Stäng';

  @override
  String failedToPlayChannel(String name) {
    return 'Kunde inte spela upp $name';
  }

  @override
  String get playbackStreamLost =>
      'Uppspelningen avbröts och kunde inte återupptas.';

  @override
  String get playbackVideoUnsupported =>
      'Den här enheten kan inte spela upp den här videon på grund av formatet. Prova med en extern spelare.';

  @override
  String liveReconnecting(int attempt, int total) {
    return 'Återansluter … ($attempt av $total)';
  }

  @override
  String playerMatchingDisplayRate(String fps) {
    return 'Anpassar skärmens uppdateringsfrekvens till $fps bilder/s…';
  }

  @override
  String get playerLoadingStream => 'Läser in strömmen…';

  @override
  String get playerStoppingPrevious => 'Stoppar tidigare uppspelning...';

  @override
  String get playerRestoringPosition => 'Återställer position...';

  @override
  String get failedToLoadRecordings => 'Det gick inte att ladda inspelningar';

  @override
  String get scheduledInNext24Hours =>
      'Schemalagt under de kommande 24 timmarna';

  @override
  String get recentRecordings => 'Senaste inspelningar';

  @override
  String get tvSeries => 'TV-serie';

  @override
  String get failedToLoadSchedule => 'Det gick inte att läsa in schemat';

  @override
  String get noScheduledRecordings => 'Inga schemalagda inspelningar';

  @override
  String get cancelRecording => 'Vill du avbryta inspelningen?';

  @override
  String cancelScheduledRecordingOf(String name) {
    return 'Avbryta schemalagd inspelning av \"$name\"?';
  }

  @override
  String get no => 'Nej';

  @override
  String get yesCancel => 'Ja, avbryt';

  @override
  String get failedToCancelRecording =>
      'Det gick inte att avbryta inspelningen';

  @override
  String get failedToLoadSeriesRecordings =>
      'Det gick inte att ladda serieinspelningar';

  @override
  String get noSeriesRecordings => 'Inga serieinspelningar';

  @override
  String get cancelSeriesRecording => 'Avbryt serieinspelning';

  @override
  String get cancelSeriesRecordingQuestion =>
      'Vill du avbryta serieinspelningen?';

  @override
  String stopRecordingName(String name) {
    return 'Sluta spela in \"$name\"?';
  }

  @override
  String get failedToCancelSeriesRecording =>
      'Det gick inte att avbryta serieinspelning';

  @override
  String get searchThisLibrary => 'Sök i det här biblioteket...';

  @override
  String get searchEllipsis => 'Sök…';

  @override
  String noResultsForQuery(String query) {
    return 'Inga resultat för \"$query\"';
  }

  @override
  String searchFailedError(String error) {
    return 'Sökningen misslyckades: $error';
  }

  @override
  String searchStillSearching(String sources) {
    return 'Söker fortfarande i $sources';
  }

  @override
  String get seerr => 'Seerr';

  @override
  String get seerrAccountType => 'Kontotyp för Seerr';

  @override
  String get jellyfinAccount => 'Jellyfin';

  @override
  String get localAccount => 'Lokal';

  @override
  String get savedMedia => 'Nedladdningar';

  @override
  String get tvShows => 'TV-program';

  @override
  String get music => 'Musik';

  @override
  String get musicAlbums => 'Musikalbum';

  @override
  String get noMediaInFilter => 'Inga medier matchar filtret';

  @override
  String get noDownloadedMediaYet => 'Inga nedladdade medier ännu';

  @override
  String get browseLibrary => 'Bläddra i biblioteket';

  @override
  String get deleteDownload => 'Ta bort nedladdning';

  @override
  String removeItemAndFiles(String name) {
    return 'Ta bort \"$name\" och dess filer?';
  }

  @override
  String tracksCount(int count) {
    return '$count spår';
  }

  @override
  String get album => 'Album';

  @override
  String get playAlbum => 'Spela album';

  @override
  String failedToLoadAlbum(String error) {
    return 'Kunde inte läsa in albumet: $error';
  }

  @override
  String noDownloadedTracksForAlbum(String name) {
    return 'Inga nedladdade spår hittades för $name.';
  }

  @override
  String get season => 'Säsong';

  @override
  String get errorLoadingEpisodes => 'Det gick inte att läsa in avsnitt';

  @override
  String get noDownloadedEpisodes => 'Inga nedladdade avsnitt';

  @override
  String get deleteEpisode => 'Ta bort avsnitt';

  @override
  String removeName(String name) {
    return 'Ta bort \"$name\"?';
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
    return 'Avsnitt $number';
  }

  @override
  String episodeRangeLabel(int first, int last) {
    return 'Avsnitt $first-$last';
  }

  @override
  String get seriesNotFound => 'Serien hittades inte';

  @override
  String get errorLoadingSeries => 'Det gick inte att ladda serien';

  @override
  String get downloadedEpisodes => 'Nedladdade avsnitt';

  @override
  String seasonNumber(int number) {
    return 'Säsong $number';
  }

  @override
  String seasonChip(int number) {
    return 'S$number';
  }

  @override
  String get specials => 'Specialavsnitt';

  @override
  String get deleteSeason => 'Ta bort säsong';

  @override
  String deleteAllEpisodesInSeason(String season) {
    return 'Ta bort alla nedladdade avsnitt i $season?';
  }

  @override
  String episodeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count avsnitt',
      one: '1 avsnitt',
    );
    return '$_temp0';
  }

  @override
  String get storageManagement => 'Lagringshantering';

  @override
  String get storageBreakdown => 'Fördelning av lagringsutrymme';

  @override
  String get downloadedItems => 'Nedladdade objekt';

  @override
  String get activeDownloads => 'Aktiva nedladdningar';

  @override
  String savedMediaCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count objekt',
      one: '1 objekt',
    );
    return '$_temp0';
  }

  @override
  String savedMediaOfLimit(String used, String limit) {
    return '$used av $limit';
  }

  @override
  String get savedMediaSelectItems => 'Välj objekt';

  @override
  String get savedMediaNoDownloads => 'Inget har sparats ännu';

  @override
  String get savedMediaNoDownloadsDetail =>
      'Nedladdningar som du startar visas här och kan spelas upp utan internetanslutning.';

  @override
  String get savedMediaNoActiveDownloads =>
      'Det pågår ingen nedladdning just nu';

  @override
  String get savedMediaNoResults =>
      'Inga nedladdningar stämmer överens med den sökningen';

  @override
  String get savedMediaPlayFromStart => 'Spela från början';

  @override
  String get savedMediaGoToDetails => 'Gå till detaljer';

  @override
  String get savedMediaDeleteDownload => 'Ta bort nedladdning';

  @override
  String savedMediaDeleteSeason(String season) {
    return 'Ta bort $season';
  }

  @override
  String savedMediaDeleteEpisodes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ta bort $count avsnitt',
      one: 'Ta bort 1 avsnitt',
    );
    return '$_temp0';
  }

  @override
  String get savedMediaOpenShow => 'Öppna serien';

  @override
  String get savedMediaPlayNextUnwatched =>
      'Spela upp nästa som du inte har sett';

  @override
  String get savedMediaRead => 'Läs';

  @override
  String get savedMediaCancelDownload => 'Avbryt nedladdningen';

  @override
  String get sortBySize => 'Storlek';

  @override
  String get sortByName => 'Namn';

  @override
  String get sortByDateAdded => 'Datum tillagd';

  @override
  String get storageLimit => 'Lagringsgräns';

  @override
  String get noLimit => 'Ingen gräns';

  @override
  String get deleteAllDownloads => 'Ta bort alla nedladdningar';

  @override
  String get deleteAllDownloadsWarning =>
      'Detta tar bort alla nedladdade mediefiler och kan inte ångras.';

  @override
  String get deleteAll => 'Ta bort alla';

  @override
  String get deleteSelected => 'Ta bort markerade';

  @override
  String deleteSelectedCount(int count) {
    return 'Ta bort $count nedladdade objekt?';
  }

  @override
  String get musicAndAudiobooks => 'Musik och ljudböcker';

  @override
  String get images => 'Bilder';

  @override
  String get database => 'Databas';

  @override
  String ofStorageLimit(String limit) {
    return 'av gränsen $limit';
  }

  @override
  String get settings => 'Inställningar';

  @override
  String get settingsSearchHint => 'Sök bland inställningarna';

  @override
  String get authentication => 'Autentisering';

  @override
  String get autoLoginServerManagement =>
      'Automatisk inloggning, serverhantering';

  @override
  String get pinCode => 'PIN-kod';

  @override
  String get setUpPinCodeProtection => 'Ställ in PIN-kodsskydd';

  @override
  String get parentalControls => 'Föräldrakontroll';

  @override
  String get contentRatingRestrictions =>
      'Begränsningar efter åldersklassificering';

  @override
  String get bitRateResolutionBehavior => 'Bithastighet, upplösning, beteende';

  @override
  String get languageSizeAppearance => 'Språk, storlek, utseende';

  @override
  String get qualityStorage => 'Kvalitet, lagring';

  @override
  String get mediaRequestIntegration => 'Integration för medieförfrågningar';

  @override
  String get switchServer => 'Byt server';

  @override
  String get signOut => 'Logga ut';

  @override
  String get versionLicenses => 'Version, licenser';

  @override
  String get account => 'Konto';

  @override
  String get signInAndSecurity => 'Inloggning och säkerhet';

  @override
  String get administration => 'Administration';

  @override
  String get serverSettingsUsersLibraries =>
      'Serverinställningar, användare, bibliotek';

  @override
  String get customization => 'Anpassning';

  @override
  String get themeAndLayout => 'Tema och layout';

  @override
  String get videoAndSubtitles => 'Video och undertexter';

  @override
  String get pluginAndRequests => 'Tillägg och förfrågningar';

  @override
  String get customizeAccountPlaybackInterface =>
      'Anpassa konto, uppspelning och gränssnittsbeteende';

  @override
  String optionsCount(int count) {
    return '$count alternativ';
  }

  @override
  String get themeAndAppearance => 'Tema och utseende';

  @override
  String get focusBorderColor => 'Färg på fokusramen';

  @override
  String get focusColorThemeDefault => 'Temats standardfärg';

  @override
  String get watchedIndicators => 'Markering av sett innehåll';

  @override
  String get showPosterLabels => 'Etiketter för affischer';

  @override
  String get showPosterLabelsSubtitle =>
      'Visa märkningarna på affischerna, till exempel 4K eller HDR.';

  @override
  String get always => 'Alltid';

  @override
  String get mixedRowsOnly => 'Endast blandade rader';

  @override
  String get hideUnwatched => 'Dölj markering för osedda objekt';

  @override
  String get episodesOnly => 'Endast avsnitt';

  @override
  String get never => 'Aldrig';

  @override
  String get focusExpansionAnimation => 'Animering vid fokusexpansion';

  @override
  String get desktopUiScale => 'Gränssnittets skala';

  @override
  String get scaleFocusedCards =>
      'Förstora kort och rutor när de är i fokus eller när du håller pekaren över dem';

  @override
  String get seriesThumbnails => 'Serieminiatyrer';

  @override
  String get seriesThumbnailsDescription =>
      'Visa seriens huvudbild i stället för avsnittets miniatyrbild.';

  @override
  String get homeRowInfoOverlay => 'Information på startskärmens rader';

  @override
  String get showTitleMetadataOnHomeRows =>
      'Visa titel och metadata när du bläddrar bland raderna på startskärmen';

  @override
  String get clockDisplay => 'Klockvisning';

  @override
  String get inMenus => 'I menyer';

  @override
  String get inVideo => 'I video';

  @override
  String get seasonalEffects => 'Säsongseffekter';

  @override
  String get seasonalEffectsDescription =>
      'Visuella effekter och säsongsbetonade dekorationer';

  @override
  String get loadingAnimation => 'Laddningsanimation';

  @override
  String get loadingAnimationDescription =>
      'Anpassa de laddningsanimationer som används i hela Moonfin';

  @override
  String get loadingAnimationConfiguration =>
      'Konfiguration av laddningsanimation';

  @override
  String get loadingAnimationImage => 'Bild';

  @override
  String get loadingAnimationImageMoonfinLogo => 'Moonfin-logotypen';

  @override
  String get loadingAnimationImageSpinner => 'Spinner';

  @override
  String get loadingAnimationImageRunner => 'Löpare';

  @override
  String get loadingAnimationImageMoonPhases => 'Månfaser';

  @override
  String get loadingAnimationImageMoonfinPhases => 'Moonfin-faser';

  @override
  String get loadingAnimationImageNeonfinPhases => 'Neonfins faser';

  @override
  String get loadingAnimationSize => 'Animationens storlek';

  @override
  String get loadingAnimationSizeThumbnail => 'Miniatyrbild';

  @override
  String get loadingAnimationSizeSmall => 'Liten';

  @override
  String get loadingAnimationSizeMedium => 'Mellan';

  @override
  String get loadingAnimationSizeLarge => 'Stor';

  @override
  String get loadingAnimationPosition => 'Animationsposition';

  @override
  String get loadingAnimationPositionTopLeft => 'Övre vänstra hörnet';

  @override
  String get loadingAnimationPositionTopCenter => 'Övre mitten';

  @override
  String get loadingAnimationPositionTopRight => 'Övre högra hörnet';

  @override
  String get loadingAnimationPositionMiddleLeft => 'Mitten till vänster';

  @override
  String get loadingAnimationPositionMiddle => 'Mitten';

  @override
  String get loadingAnimationPositionMiddleRight => 'Mitten till höger';

  @override
  String get loadingAnimationPositionBottomLeft => 'Nederst till vänster';

  @override
  String get loadingAnimationPositionBottomCenter => 'Längst ner i mitten';

  @override
  String get loadingAnimationPositionBottomRight => 'Nederst till höger';

  @override
  String get loadingAnimationPositionBouncing => 'Studsande';

  @override
  String get loadingAnimationSpeed => 'Animationshastighet';

  @override
  String get loadingAnimationSpeedSlow => 'Långsamt';

  @override
  String get loadingAnimationSpeedModerate => 'Måttlig';

  @override
  String get loadingAnimationSpeedFast => 'Snabbt';

  @override
  String get loadingAnimationSpeedUltra => 'Ultra';

  @override
  String get showLoadingAnimationText => 'Visa text';

  @override
  String get loadingAnimationPreview => 'Förhandsgranskning';

  @override
  String get snow => 'Snö';

  @override
  String get fireworks => 'Fyrverkeri';

  @override
  String get confetti => 'Konfetti';

  @override
  String get fallingLeaves => 'Fallande löv';

  @override
  String get seasonalChristmas => 'Jul';

  @override
  String get seasonalPetals => 'Vårens blomblad';

  @override
  String get seasonalFireflies => 'Eldflugor';

  @override
  String get seasonalHalloween => 'Halloween';

  @override
  String get seasonalDensity => 'Täthet';

  @override
  String get seasonalDensityLight => 'Gles';

  @override
  String get seasonalDensityNormal => 'Normal';

  @override
  String get seasonalDensityHeavy => 'Tät';

  @override
  String get seasonalFollower => 'Följ markeringen';

  @override
  String get seasonalFollowerDescription =>
      'En högtidssymbol följer markeringen på startsidan, till exempel en ouijapekare till halloween';

  @override
  String get seasonalFollowerPointerDescription =>
      'En högtidssymbol ersätter muspekaren på startsidan, till exempel en ouijapekare till halloween';

  @override
  String get seasonalRow => 'Säsongsrad';

  @override
  String get seasonalRowDescription =>
      'Visa en rad med filmer för den aktuella högtiden från ditt bibliotek, med förslag från Seerr när sådana finns.';

  @override
  String get seasonalRowSubtitle => 'Säsongsbetonat';

  @override
  String get seasonalRowCountry => 'Land';

  @override
  String get seasonalRowCountryAuto => 'Automatiskt';

  @override
  String get countryUnitedStates => 'Förenta staterna';

  @override
  String get countryCanada => 'Kanada';

  @override
  String get seasonalRowCountryOther => 'Andra';

  @override
  String get seasonalRowHolidays => 'Helgdagar';

  @override
  String get seasonalRowHolidaysHint =>
      'Avmarkera en helgdag för att dölja raden med den.';

  @override
  String get seasonalRowAllYear => 'Visa hela året';

  @override
  String get seasonalRowAllYearDescription =>
      'Visa en rad med helgdagar även utanför helgdagarna, med en annan markerad helgdag för varje dag.';

  @override
  String get holidayNewYear => 'Nyår';

  @override
  String get holidayValentines => 'Alla hjärtans dag';

  @override
  String get holidayEaster => 'Påsk';

  @override
  String get holidayPride => 'Pride';

  @override
  String get holidayHalloween => 'Halloween';

  @override
  String get holidayThanksgiving => 'Tacksägelsedagen';

  @override
  String get holidayChristmas => 'Julfilmer';

  @override
  String get holidayLunarNewYear => 'Det kinesiska nyåret';

  @override
  String get holidayDiwali => 'Ljusfestivalen';

  @override
  String get themeMusic => 'Temamusik';

  @override
  String get playThemeMusicOnDetailPages => 'Spela temamusik på detaljsidor';

  @override
  String get themeMusicVolume => 'Temamusikens volym';

  @override
  String percentValue(int value) {
    return '$value %';
  }

  @override
  String get themeMusicOnHomeRows => 'Temamusik på startskärmen';

  @override
  String get playWhenBrowsingHomeScreen =>
      'Spela upp när du bläddrar på startskärmen';

  @override
  String get loopThemeMusic => 'Loopa temamusik';

  @override
  String get loopThemeMusicSubtitle =>
      'Upprepa spåret i stället för att spela det en gång';

  @override
  String get detailsBackgroundBlur => 'Bakgrundsoskärpa på detaljsidor';

  @override
  String get detailsBackgroundOpacity => 'Bakgrundsopacitet för detaljvy';

  @override
  String pixelValue(int value) {
    return '$value px';
  }

  @override
  String get browsingBackgroundBlur => 'Bakgrundsoskärpa vid bläddring';

  @override
  String get maxStreamingBitrate => 'Högsta bithastighet vid strömning';

  @override
  String get maxResolution => 'Högsta upplösning';

  @override
  String get playerZoomMode => 'Spelarens zoomläge';

  @override
  String get settingsScrollWheelAction => 'Rullhjul på musen';

  @override
  String get settingsScrollWheelActionDescription =>
      'Välj vad som händer när du rullar med mushjulet över videon under uppspelning.';

  @override
  String get scrollWheelActionOff => 'Av';

  @override
  String get scrollWheelActionSeek => 'Spola (framåt/bakåt)';

  @override
  String get scrollWheelActionVolume => 'Volym';

  @override
  String get playerTooltipVolume => 'Volym';

  @override
  String get fit => 'Anpassa till skärmen';

  @override
  String get autoCrop => 'Zooma för att fylla bilden';

  @override
  String get cropBlackBars => 'Beskär svarta fält';

  @override
  String get settingsCropBlackBarsDescription =>
      'Identifiera kodade letterbox-ränder efter att uppspelningen har startat, beskär dem och fyll sedan skärmen. Beskär på nytt med hjälp av spelarens zoomknapp.';

  @override
  String get cropBlackBarsRecropInterval => 'Beskärningsintervall';

  @override
  String get cropBlackBarsOnce => 'En gång vid start';

  @override
  String get cropBlackBarsEverySecond => 'Varje sekund';

  @override
  String get settingsCropBlackBarsIntervalDescription =>
      'Följ förändringar i bildförhållandet under uppspelningen.';

  @override
  String get playerRecroppingBlackBars => 'Ombeskärning av svarta fält';

  @override
  String get playerBlackBarsCropped => 'Svarta fält har beskärts';

  @override
  String get playerNoBlackBarsFound => 'Inga svarta fält hittades';

  @override
  String get playerBlackBarsNotDetected =>
      'Det gick inte att upptäcka svarta fält. Försök igen i en ljusare scen';

  @override
  String get stretch => 'Sträck ut';

  @override
  String get refreshRateSwitching => 'Byte av uppdateringsfrekvens';

  @override
  String get disabled => 'Inaktiverad';

  @override
  String get manual => 'Manuell';

  @override
  String get autoDetect => 'Automatisk detektering';

  @override
  String get scaleOnTv => 'Skala på TV';

  @override
  String get scaleOnDevice => 'Skala på enheten';

  @override
  String get trickPlay => 'Förhandsvisning vid spolning';

  @override
  String get showPreviewThumbnailsWhenSeeking =>
      'Visa miniatyrbilder när du spolar';

  @override
  String get trickplayDisplayStyleSingle => 'Enstaka miniatyrbild';

  @override
  String get trickplayDisplayStyleStrip => 'Filmremsa';

  @override
  String get trickplayModeFull => 'Helskärm';

  @override
  String get trickplaySettingsPreviewHint =>
      'Dra i reglaget för att förhandsvisa olika delar av videon';

  @override
  String get trickplayPreviewScale => 'Förhandsgranskningsstorlek';

  @override
  String get trickplayVerticalOffset => 'Avstånd från tidslinjen';

  @override
  String get trickplayFollowScrubPosition => 'Följ positionen på tidslinjen';

  @override
  String get trickplayFollowScrubPositionSubtitle =>
      'Förhandsgranska bilder längs tidslinjen när du drar, i stället för att förbli centrerad';

  @override
  String get trickplayPauseWhileScrubbing => 'Pausa när du drar i tidslinjen';

  @override
  String get trickplayPauseWhileScrubbingSubtitle =>
      'Uppspelningen pausas medan du söker och återupptas när du trycker på uppspelningsknappen. Stäng av den här funktionen för att fortsätta uppspelningen och hoppa direkt till den nya platsen';

  @override
  String get showDescriptionOnPause => 'Visa beskrivning vid paus';

  @override
  String get dimVideoShowOverview =>
      'Tona ned videon och visa beskrivningen när uppspelningen är pausad';

  @override
  String get showChapterMarkers => 'Kapitelmarkeringar';

  @override
  String get showChapterMarkersDescription =>
      'Markera var varje kapitel börjar på sökreglaget';

  @override
  String get osdLockButton => 'OSD-låsknapp';

  @override
  String get osdLockButtonDescription =>
      'Visa en låsknapp som blockerar beröringsinmatning tills den trycks ner länge';

  @override
  String get playerSwipeGestures => 'Svepgester för volym och ljusstyrka';

  @override
  String get playerSwipeGesturesDescription =>
      'Dra uppåt eller nedåt på spelaren för att justera ljusstyrkan till vänster och volymen till höger';

  @override
  String get playerSwipeSeek => 'Svep för att spola';

  @override
  String get playerSwipeSeekDescription =>
      'Svep åt vänster eller höger i spelaren för att spola bakåt eller framåt när kontrollerna är dolda';

  @override
  String get invertGestureIndicators => 'Vänd gestindikatorer';

  @override
  String get invertGestureIndicatorsDescription =>
      'Placera de visuella indikatorerna för ljusstyrka och volym på samma sida eller på motsatt sida av skärmen i förhållande till svepningen';

  @override
  String get gestureIndicatorSame => 'Samma';

  @override
  String get gestureIndicatorInverted => 'Omvända';

  @override
  String get osdButtons => 'Spelarknappar';

  @override
  String get osdButtonsDescription => 'Välj vilka knappar spelaren visar';

  @override
  String get osdButtonsSectionDescription =>
      'Uppspelningskontrollerna visas alltid. Allt nedanför är upp till dig, och varje typ av enhet sparar sin egen lista.';

  @override
  String get detailButtons => 'Åtgärdsknappar';

  @override
  String get detailButtonsDescription =>
      'Välj vilka knappar som ska visas i detaljvyn';

  @override
  String get detailButtonsSectionDescription =>
      '\"Spela upp\" visas alltid först och låsta knappar visas alltid. Allt annat är upp till dig, och varje typ av enhet sparar sin egen lista.';

  @override
  String get actionButtonsOnScreen => 'Åtgärdsknappar på skärmen';

  @override
  String get actionButtonsOnScreenDescription =>
      'Anpassa hur många åtgärdsknappar som ska visas innan de döljs i menyn ”Fler åtgärder”.';

  @override
  String get actionButtonsOnScreenCappedDescription =>
      'Stilen Stage visar högst 5 knappar och Översikt visar 6. Frost visar 5 eller 6 beroende på skärmen. Övriga knappar finns under Mer.';

  @override
  String get actionButtonsOnScreenAuto =>
      'Auto (standardinställning för temat)';

  @override
  String get actionButtonsOnScreenPlayOnly => '1 (Endast uppspelning)';

  @override
  String get actionButtonsOnScreenAll => 'Alla (horisontell rullning)';

  @override
  String get detailMetadata => 'Metadata-rad';

  @override
  String get detailMetadataDescription =>
      'Välj och ändra ordningen på vilka metadata som ska visas på informationsskärmen';

  @override
  String get detailMetadataSectionDescription =>
      'Aktivera eller inaktivera metadataobjekt och ange i vilken ordning de ska visas på detaljskärmen. Varje typ av enhet har sin egen lista.';

  @override
  String get detailMetadataYear => 'Utgivningsår';

  @override
  String get detailMetadataParentalRating => 'Åldersgräns';

  @override
  String get detailMetadataRuntimeAndSeasons => 'Speltid och säsonger';

  @override
  String get detailMetadataStatus => 'Seriestatus';

  @override
  String get detailMetadataStatusSubtitle =>
      'Visar om serien pågår, har avslutats eller kommer tillbaka';

  @override
  String get detailMetadataGenres => 'Genrer';

  @override
  String get detailMetadataSeerrAvailability => 'Seerrs tillgänglighet';

  @override
  String get detailMetadataSeerrAvailabilitySubtitle =>
      'Visar status för förfrågningar och medietillgänglighet från Seerr';

  @override
  String get detailMetadataUpcomingEpisodeDate => 'Kommande avsnitt';

  @override
  String get detailMetadataUpcomingEpisodeDateSubtitle =>
      'Använder Sonarr och TMDB för att visa kommande releasedatum';

  @override
  String get detailSections => 'Avsnitt';

  @override
  String get detailSectionsDescription =>
      'Välj vilka delar av skärmen ”Detaljer” som ska visas';

  @override
  String get detailSectionsScreenDescription =>
      'Endast de avsnitt som kan visas i den aktuella utformningen av detaljskärmen visas i listan. Om du döljer ett avsnitt döljs det i alla utformningar där det förekommer.';

  @override
  String get detailSectionGroupHeader => 'Rubrik';

  @override
  String get detailSectionGroupSections => 'Avsnitt';

  @override
  String get detailSectionGroupPerson => 'Personsidor';

  @override
  String get detailSectionGroupCollection => 'Samlingssidor';

  @override
  String get detailSectionGroupOther => 'Övrigt';

  @override
  String get detailSectionLogo => 'Logotyp';

  @override
  String get detailSectionLogoSubtitle =>
      'Visar titeln som text när den är avstängd';

  @override
  String get detailSectionTagline => 'Slogan';

  @override
  String get detailSectionPoster => 'Affisch';

  @override
  String get detailSectionVersionBadge => 'Versionsmärkning';

  @override
  String get detailSectionUpNext => 'Näst på tur';

  @override
  String get detailSectionLyrics => 'Låttexter';

  @override
  String get detailSectionCast => 'Rollista';

  @override
  String get detailSectionCastSubtitle => 'Även på samlingssidorna';

  @override
  String get detailSectionCrew => 'Regissörer & manusförfattare';

  @override
  String get detailSectionStudios => 'Studior';

  @override
  String get detailSectionChapters => 'Kapitel';

  @override
  String get detailSectionExtras => 'Extramaterial';

  @override
  String get detailSectionCollections => 'Samlingar';

  @override
  String get detailSectionMoreLikeThis => 'Mer sånt här';

  @override
  String get detailSectionMoreLikeThisSubtitle => 'Liknande album och artister';

  @override
  String get detailSectionMoreEpisodes => 'Fler avsnitt';

  @override
  String get detailSectionMoreEpisodesSubtitle => 'På avsnittssidorna';

  @override
  String get detailSectionMediaInfo => 'Medieinformation';

  @override
  String get detailSectionMediaInfoSubtitle =>
      'Kontroll av filer, strömmar och Direct Play';

  @override
  String get detailSectionSeerrGenresTags => 'Genrer & taggar';

  @override
  String get detailSectionSeerrStats => 'Statistik';

  @override
  String get detailSectionSeerrStreaming => 'Streamingtjänster';

  @override
  String get seerrStreamingOn => 'Streamas på';

  @override
  String get detailSectionSeerrRecommendations => 'Rekommendationer';

  @override
  String get detailSectionSeerrSimilar => 'Liknande titlar';

  @override
  String get detailSectionSeerrCollection => 'Samlingsbanner';

  @override
  String get detailSectionSeerrPersonAppearances => 'Medverkan';

  @override
  String get detailSectionSeerrPersonCrew => 'Medverkande';

  @override
  String get detailSectionPersonPagesSubtitle => 'På personsidor';

  @override
  String get detailSectionBiography => 'Biografi';

  @override
  String get detailSectionBirthplace => 'Födelseort';

  @override
  String get detailSectionPersonLinks => 'Länkar';

  @override
  String get detailSectionPersonLinksSubtitle =>
      'IMDb, TMDB och sociala medier';

  @override
  String get detailSectionMinimalistFallbackSubtitle =>
      'Visas på de sidor där stilen Minimalistisk använder Spotlight';

  @override
  String get detailSectionGuestAppearances => 'Gästframträdanden';

  @override
  String get detailSectionMusicVideos => 'Musikvideor';

  @override
  String get detailSectionPlaylistOrder => 'Spellistans ordning';

  @override
  String get detailSectionBookGenres => 'Bokgenrer';

  @override
  String get detailSectionPhotoExif => 'Bildinformation';

  @override
  String upcomingEpisodeNext(String date, int season, int episode) {
    return 'Nästa: $date (S$season:E$episode)';
  }

  @override
  String get upcomingEpisodeToday => 'I dag';

  @override
  String get upcomingEpisodeTomorrow => 'I morgon';

  @override
  String get radarrCalendarRow => 'Kommande filmer (Radarr)';

  @override
  String get sonarrCalendarRow => 'Kommande TV-program (Sonarr)';

  @override
  String get mergedCalendarRow => 'Kommande utgåvor';

  @override
  String get arrCalendarsRowSubtitle => 'Radarr- och Sonarr-kalendrar';

  @override
  String get radarrCalendarRowSubtitle => 'Radarr-kalendern';

  @override
  String get sonarrCalendarRowSubtitle => 'Sonarr-kalendern';

  @override
  String calendarReleaseIn(int days, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Om $days dagar',
      one: 'I morgon',
      zero: 'I dag',
    );
    return '$_temp0 ($date)';
  }

  @override
  String get calendarReleaseCinema => 'Bio';

  @override
  String get calendarReleaseDigital => 'Digitalt';

  @override
  String get calendarReleasePhysical => 'Fysisk';

  @override
  String get upcomingCalendars => 'Kommande evenemang';

  @override
  String get upcomingCalendarsDescription =>
      'Välj vad som ska visas i Radarr- och Sonarr-raderna.';

  @override
  String get radarrCalendarShowCinema => 'Visa kommande biopremiärer';

  @override
  String get radarrCalendarShowDigital => 'Visa kommande digitala utgåvor';

  @override
  String get radarrCalendarShowPhysical => 'Visa kommande fysiska utgåvor';

  @override
  String get calendarShowReleaseDate => 'Visa utgivningsdatum på startskärmen';

  @override
  String get radarrCalendarHideDownloaded =>
      'Dölj filmer som redan finns på servern';

  @override
  String get sonarrCalendarShowEpisodeInfo => 'Visa information om avsnittet';

  @override
  String get sonarrCalendarHideDownloaded =>
      'Dölj avsnitt som redan finns på servern';

  @override
  String get mergeRadarrSonarrCalendars =>
      'Slå ihop Sonarr- och Radarr-kalendrarna';

  @override
  String get moveUp => 'Flytta upp';

  @override
  String get moveDown => 'Flytta ned';

  @override
  String get buttonOrderHint =>
      'Använd pilarna för att ändra ordningen. På en fjärrkontroll flyttar vänster och höger den markerade knappen. Om du inaktiverar en knapp hamnar den under de övriga.';

  @override
  String get buttonShownInSyncPlayGroup =>
      'Visas bara när du deltar i en tittargrupp';

  @override
  String get orientationLock => 'Skärmorienteringslås';

  @override
  String get fullscreen => 'Helskärm';

  @override
  String get audioBehavior => 'Ljudbeteende';

  @override
  String get downmixToStereo => 'Mixa ned till stereo';

  @override
  String get defaultAudioLanguage => 'Standardljudspråk';

  @override
  String get fallbackAudioLanguage => 'Reservspråk för ljud';

  @override
  String get preferDefaultAudioTrack => 'Föredra standardljudspår';

  @override
  String get preferFileDefaultAudioTrackDescription =>
      'Välj det spår som filen markerar som standard innan du matchar språk.';

  @override
  String get preferAudioDescription => 'Föredra syntolkningsspår';

  @override
  String get preferAudioDescriptionDescription =>
      'Föredra syntolkningsspår framför vanliga spår.';

  @override
  String get autoServerDefault => 'Auto (serverstandard)';

  @override
  String get english => 'engelska';

  @override
  String get spanish => 'spanska';

  @override
  String get french => 'franska';

  @override
  String get german => 'tyska';

  @override
  String get italian => 'italienska';

  @override
  String get portuguese => 'portugisiska';

  @override
  String get japanese => 'japanska';

  @override
  String get korean => 'koreanska';

  @override
  String get chinese => 'kinesiska';

  @override
  String get russian => 'ryska';

  @override
  String get arabic => 'arabiska';

  @override
  String get hindi => 'hindi';

  @override
  String get dutch => 'nederländska';

  @override
  String get swedish => 'svenska';

  @override
  String get norwegian => 'norska';

  @override
  String get danish => 'danska';

  @override
  String get finnish => 'finska';

  @override
  String get polish => 'polska';

  @override
  String get ac3Passthrough => 'Direktöverföring av AC3';

  @override
  String get dtsPassthrough => 'Direktöverföring av DTS';

  @override
  String get trueHdSupport => 'TrueHD-stöd';

  @override
  String get enableDtsPassthrough =>
      'Bitstream DTS-ljud endast till AVR; kräver stöd från mottagaren och DTS-källspår';

  @override
  String get settingsAudioFallbackCodec => 'Reservcodec för ljud';

  @override
  String get settingsAudioFallbackCodecDescription =>
      'Välj målformatet för omkodning av flerkanaligt ljud när källströmmen inte kan direktspelas eller skickas vidare.';

  @override
  String get transcodeAudioCodecs => 'Omkodning av ljudkodekar';

  @override
  String get transcodeAudioCodecsDescription =>
      'Servern omvandlar ljud i dessa format istället för att skicka det som det är.';

  @override
  String get settingsAudioFallbackCodecAuto =>
      'Identifiera automatiskt\n(Rekommenderas)';

  @override
  String get settingsAudioFallbackCodecAac => 'AAC\n(Standard)';

  @override
  String get settingsAudioFallbackCodecAc3 => 'AC3\n(Dolby Digital)';

  @override
  String get settingsAudioFallbackCodecEac3 => 'EAC3\n(Dolby Digital Plus)';

  @override
  String get settingsAudioFallbackCodecMp3 => 'MP3\n(Endast stereo)';

  @override
  String get settingsAudioFallbackCodecOpus => 'Opus\n(Effektiv)';

  @override
  String get settingsAudioFallbackCodecFlac => 'FLAC\n(Förlustfritt)';

  @override
  String get settingsMaxAudioChannels => 'Max antal ljudkanaler';

  @override
  String get settingsMaxAudioChannelsDescription =>
      'Ställ in det maximala antalet kanaler för din ljudanläggning. Flerkanalsströmmar som överskrider gränsen nedmixas eller omkodas.';

  @override
  String get settingsMaxAudioChannelsAuto =>
      'Identifiera automatiskt\n(Hårdvarustandard)';

  @override
  String get settingsMaxAudioChannelsMono => '1.0 Mono';

  @override
  String get settingsMaxAudioChannelsStereo => '2.0 Stereo';

  @override
  String get settingsMaxAudioChannels3_0 => '3.0 / 2.1 Surround';

  @override
  String get settingsMaxAudioChannels4_0 => '4.0 / 3.1 Quadrofoni';

  @override
  String get settingsMaxAudioChannels5_0 => '5.0 / 4.1 Surround';

  @override
  String get settingsMaxAudioChannels5_1 => '5.1 Surround';

  @override
  String get settingsMaxAudioChannels6_1 => '6.1 Surround';

  @override
  String get settingsMaxAudioChannels7_1 => '7.1 Surround';

  @override
  String get settingsAudioPassthroughAdvanced => 'Direktöverföring (avancerat)';

  @override
  String get settingsAudioCodecPassthrough => 'Direktöverföring per ljudformat';

  @override
  String get settingsAudioCodecPassthroughDescription =>
      'Aktivera endast format som din AVR eller HDMI-mottagare stöder.';

  @override
  String get settingsAudioEac3Passthrough => 'Direktöverföring av EAC3';

  @override
  String get settingsAudioDtsCorePassthrough => 'Direktöverföring av DTS Core';

  @override
  String get settingsAudioDtsHdPassthrough => 'Direktöverföring av DTS-HD MA';

  @override
  String get settingsAudioPassthroughMode => 'Direktöverföring av ljud';

  @override
  String get settingsAudioPassthroughModeDescription =>
      'Hur komprimerat surroundljud når din TV eller din receiver.';

  @override
  String get settingsAudioDelayDecoded => 'Ljudfördröjning (avkodat ljud)';

  @override
  String get settingsAudioDelayDecodedDescription =>
      'Gäller alla videor när enheten avkodar ljudet. Ett negativt värde gör att ljudet spelas upp tidigare.';

  @override
  String get settingsAudioDelayPassthrough =>
      'Ljudfördröjning (genomströmning)';

  @override
  String get settingsAudioDelayPassthroughDescription =>
      'Gäller alla videor när ljudet skickas vidare till tv:n eller receivern utan avkodning. Ett negativt värde gör att ljudet spelas upp tidigare.';

  @override
  String get settingsAudioPassthroughModeDisabled =>
      'Inaktiverat (avkoda alltid på den här enheten)';

  @override
  String get settingsAudioPassthroughModeAuto =>
      'Automatiskt (efter enhetens formatstöd)';

  @override
  String get settingsAudioPassthroughModeManual =>
      'Manuellt (välj format nedan)';

  @override
  String get settingsAudioPassthroughSystemNote =>
      'Din Apple-enhet avgör vilket ljud som skickas oförändrat till receivern. DTS och TrueHD avkodas alltid först på enheten.';

  @override
  String get settingsAudioPassthroughOutput =>
      'Utmatning vid ljudgenomströmning';

  @override
  String get settingsAudioPassthroughOutputDescription =>
      'Välj vad som paketerar bitströmmen för HDMI. Prova att låta appen göra det om ljudet uteblir eller hackar vid genomströmning på enheten.';

  @override
  String get settingsAudioPassthroughOutputPlatform =>
      'Automatiskt, systemet paketerar (AudioTrack RAW)';

  @override
  String get settingsAudioPassthroughOutputIec =>
      'Appen paketerar (AudioTrack IEC)';

  @override
  String get settingsAudioPassthroughOutputIecLabel => 'App (IEC)';

  @override
  String get settingsAudioPassthroughOutputIecTrueHd =>
      'Låt appen paketera enbart TrueHD';

  @override
  String get settingsAudioPassthroughOutputIecTrueHdLabel =>
      'App (endast TrueHD)';

  @override
  String get settingsAudioPassthroughOutputPlatformHint =>
      'Fungerar med de flesta TV-apparater och mottagare. Börja här.';

  @override
  String get settingsAudioPassthroughOutputIecHint =>
      'Prova det här om direktöverföringen ger tyst eller hackigt ljud i automatiskt läge.';

  @override
  String get settingsAudioPassthroughOutputIecTrueHdHint =>
      'Prova det här om TrueHD spelas upp utan Atmos i automatiskt läge och andra format inte fungerar när appen paketerar ljudet.';

  @override
  String get settingsAudioPassthroughFallback =>
      'Avkoda ljudet om inget hörs vid direktöverföring';

  @override
  String get settingsAudioPassthroughFallbackDescription =>
      'Om ljudutgången inte kan spela upp ett direktöverfört spår och ljudet uteblir, avkodas spåret på enheten i stället.';

  @override
  String get settingsDownmixToStereoDescription =>
      'Mixa ner allt avkodat ljud till två kanaler.';

  @override
  String get settingsAudioEac3IncludesAtmos =>
      'Skicka E-AC-3 som bitström, inklusive Dolby Atmos (JOC).';

  @override
  String get settingsAudioDtsHdIncludesDtsX =>
      'Skicka DTS-HD som bitström, inklusive DTS:X.';

  @override
  String get settingsAudioTrueHdIncludesAtmos =>
      'Skicka TrueHD som bitström, inklusive Dolby Atmos.';

  @override
  String get settingsAudioTrueHdPassthrough => 'Direktöverföring av TrueHD';

  @override
  String get settingsDetectedAudioCapabilities =>
      'Identifierade ljudfunktioner';

  @override
  String get settingsDetectedAudioCapabilitiesUnavailable =>
      'Enhetens ljudfunktioner har ännu inte kunnat avläsas.';

  @override
  String get settingsAudioRouteLabel => 'Ljudväg';

  @override
  String get settingsAudioDecodeLabel => 'Avkodning';

  @override
  String get settingsAudioPassthroughLabel => 'Direktöverföring';

  @override
  String get settingsAudioHdRoute => 'HD-ljudväg';

  @override
  String get settingsAudioRouteHdmi => 'HDMI';

  @override
  String get settingsAudioRouteArc => 'ARC';

  @override
  String get settingsAudioRouteEarc => 'eARC';

  @override
  String get settingsAudioRouteBluetooth => 'Bluetooth';

  @override
  String get settingsAudioRouteSpeaker => 'Högtalare';

  @override
  String get settingsAudioRouteHeadphones => 'Hörlurar';

  @override
  String settingsAudioPcmChannels(int count) {
    return 'PCM med $count kanaler';
  }

  @override
  String get nightMode => 'Nattläge';

  @override
  String get compressDynamicRange => 'Komprimera ljudets dynamiska omfång';

  @override
  String get advancedMpv => 'Avancerat mpv';

  @override
  String get enableCustomMpvConf => 'Aktivera anpassad mpv.conf';

  @override
  String get applyMpvConfBeforePlayback =>
      'Använd en användarspecificerad mpv.conf innan uppspelningen startar';

  @override
  String get unsafeAdvancedMpvOptions => 'Osäkra avancerade mpv-alternativ';

  @override
  String get unsafeMpvOptionsDescription =>
      'Tillåt fler mpv-alternativ. Vissa kan göra att uppspelningen slutar fungera.';

  @override
  String get hardwareDecoding => 'Hårdvaruavkodning';

  @override
  String get hardwareDecodingSubtitle =>
      'Kan förbättra prestandan men kan orsaka uppspelningsproblem på vissa enheter.';

  @override
  String get nextUpAndQueuing => 'Näst på tur och uppspelningskö';

  @override
  String get nextUpDisplay => 'Visning av Näst på tur';

  @override
  String get extended => 'Utökad';

  @override
  String get minimal => 'Minimal';

  @override
  String get nextUpTimeout => 'Tidsgräns för Näst på tur';

  @override
  String secondsValue(int value) {
    return '$value s';
  }

  @override
  String get mediaQueuing => 'Uppspelningskö';

  @override
  String get autoQueueNextEpisodes =>
      'Lägg automatiskt till nästa avsnitt i kön';

  @override
  String get stillWatchingPrompt => 'Fråga om du fortfarande tittar';

  @override
  String afterEpisodesAndHours(int episodes, double hours) {
    return 'Efter $episodes avsnitt / $hours tim';
  }

  @override
  String get resumeAndSkip => 'Återuppta och hoppa över';

  @override
  String get resumeRewind => 'Spola tillbaka när uppspelningen återupptas';

  @override
  String get unpauseRewind => 'Spola tillbaka efter paus';

  @override
  String get fiveSeconds => '5 sekunder';

  @override
  String get tenSeconds => '10 sekunder';

  @override
  String get fifteenSeconds => '15 sekunder';

  @override
  String get thirtySeconds => '30 sekunder';

  @override
  String get skipBackLength => 'Längd på hopp bakåt';

  @override
  String get skipForwardLength => 'Längd på hopp framåt';

  @override
  String get customMpvConfPath => 'Sökväg till egen mpv.conf';

  @override
  String get notSetMpvConf =>
      'Ingen sökväg har angetts. Moonfin söker efter mpv.conf i app- och datamapparna.';

  @override
  String get selectMpvConf => 'Välj mpv.conf';

  @override
  String get pathToMpvConf => '/sökväg/till/mpv.conf';

  @override
  String get subtitleStyleDescription =>
      'Stilinställningarna (storlek, färg och förskjutning) gäller textbaserade undertexter (SRT, VTT, TTML). ASS/SSA-undertexter använder sin inbyggda stil när ”Direktuppspelning av ASS/SSA” är aktiverat. Bildbaserade undertexter (PGS, DVB, VobSub) har en fast stil.';

  @override
  String get defaultSubtitleLanguage => 'Standardspråk för textning';

  @override
  String get subtitleDownloadLanguages =>
      'Språk för nedladdning av undertexter';

  @override
  String get subtitleDownloadLanguagesDescription =>
      'Språk att söka efter vid nedladdning av undertexter, upp till 5. Systemet söker automatiskt efter ett språk som väljs utifrån ditt standardspråk för undertexter eller videon.';

  @override
  String get preferredSecondarySubtitleLanguage =>
      'Föredraget språk för det andra undertextspåret';

  @override
  String get secondarySubtitlesEnabledSubtitle =>
      'Visa ett andra undertextspår samtidigt. Undertextmenyn frågar då efter det primära eller sekundära spåret först';

  @override
  String get defaultToNoSubtitles => 'Inga undertexter som standard';

  @override
  String get turnOffSubtitlesByDefault => 'Stäng av undertexter som standard';

  @override
  String get subtitleSize => 'Undertextstorlek';

  @override
  String get primarySubtitleSlot => 'Primärt spår';

  @override
  String get secondarySubtitleSlot => 'Andra spåret';

  @override
  String get secondarySubtitleTrack => 'Sekundära undertexter';

  @override
  String get secondaryDelayAdjustment =>
      'Justera fördröjningen för det andra undertextspåret';

  @override
  String decreaseValue(String setting) {
    return 'Minska $setting';
  }

  @override
  String increaseValue(String setting) {
    return 'Öka $setting';
  }

  @override
  String get textFillColor => 'Textfärg';

  @override
  String get backgroundColor => 'Bakgrundsfärg';

  @override
  String get textStrokeColor => 'Textens konturfärg';

  @override
  String get subtitleCustomization => 'Anpassning av undertexter';

  @override
  String get subtitleCustomizationDescription =>
      'Anpassa undertexternas utseende';

  @override
  String get subtitleMode => 'Undertextläge';

  @override
  String get subtitleModeFlagged => 'Flaggade';

  @override
  String get subtitleModeAlways => 'Alltid';

  @override
  String get subtitleModeForeign => 'Främmande språk';

  @override
  String get subtitleModeForced => 'Tvingade';

  @override
  String get subtitleModeFlaggedDescription =>
      'Spelar spår som internt är flaggade som \"default\" eller \"forced\" i mediefilens metadata.';

  @override
  String get subtitleModeAlwaysDescription =>
      'Läser automatiskt in och visar undertexter varje gång en video startar.';

  @override
  String get subtitleModeForeignDescription =>
      'Slår automatiskt på undertexter om standardljudspåret är på ett främmande språk.';

  @override
  String get subtitleModeForcedDescription =>
      'Läser bara in undertexter som uttryckligen är märkta med flaggan forced.';

  @override
  String get subtitleModeNoneDescription =>
      'Inaktiverar automatisk inläsning av undertexter helt.';

  @override
  String get fallbackSubtitleLanguage => 'Reservspråk för undertexter';

  @override
  String get subtitleStream => 'Undertextström';

  @override
  String get subtitlePreviewText =>
      'Den kvicka bruna räven hoppar över den lata hunden';

  @override
  String get verticalOffset => 'Vertikal förskjutning';

  @override
  String get pgsDirectPlay => 'Direktuppspelning av PGS';

  @override
  String get directPlayPgsSubtitles => 'Spela PGS-undertexter direkt';

  @override
  String get assSsaDirectPlay => 'Direktuppspelning av ASS/SSA';

  @override
  String get directPlayAssSsaSubtitles =>
      'Spela upp ASS/SSA-undertexter direkt';

  @override
  String get white => 'Vit';

  @override
  String get black => 'Svart';

  @override
  String get yellow => 'Gul';

  @override
  String get green => 'Grön';

  @override
  String get cyan => 'Cyan';

  @override
  String get red => 'Röd';

  @override
  String get transparent => 'Transparent';

  @override
  String get semiTransparentBlack => 'Halvgenomskinlig svart';

  @override
  String get semiTransparentWhite => 'Halvgenomskinligt vitt';

  @override
  String get lightGray => 'Ljusgrå';

  @override
  String get darkGray => 'Mörkgrå';

  @override
  String get blue => 'Blå';

  @override
  String get magenta => 'Magenta';

  @override
  String get global => 'Global';

  @override
  String get desktop => 'Skrivbord';

  @override
  String get mobile => 'Mobil';

  @override
  String get tv => 'TV';

  @override
  String loadedProfileSettings(String profile) {
    return 'Inställningar för profilen $profile har lästs in.';
  }

  @override
  String failedToLoadProfileSettings(String profile) {
    return 'Kunde inte läsa in inställningar för profilen $profile.';
  }

  @override
  String syncedSettingsToProfile(String profile) {
    return 'Lokala inställningar har synkats till profilen $profile.';
  }

  @override
  String get syncing => 'Synkroniseras...';

  @override
  String resetProfileTitle(String profile) {
    return 'Återställ $profile?';
  }

  @override
  String resetProfileDescription(String profile) {
    return 'Detta raderar profilen $profile från servern och återställer alla synkroniserade inställningar på den här enheten till standard.';
  }

  @override
  String get resetGlobalProfileDescription =>
      'Detta raderar alla sparade profiler från servern och återställer alla synkroniserade inställningar på den här enheten till standard.';

  @override
  String profileReset(String profile) {
    return 'Standardinställningarna för profilen $profile har återställts.';
  }

  @override
  String get resetRatingsTitle => 'Återställ betyg?';

  @override
  String get resetRatingsDescription =>
      'Alla betygsinställningar återställs till sina standardvärden, även vilka källor som visas och i vilken ordning.';

  @override
  String get ratingsReset => 'Betygsinställningarna har återställts.';

  @override
  String failedToResetProfile(String profile) {
    return 'Misslyckades med att återställa profilen $profile.';
  }

  @override
  String get profileSyncHidden => 'Profilsynkronisering dold';

  @override
  String get enablePluginSyncDescription =>
      'Aktivera synkronisering med servertillägget i tilläggsinställningarna för att visa profilalternativen här.';

  @override
  String get quality => 'Kvalitet';

  @override
  String get defaultDownloadQuality => 'Förvald nedladdningskvalitet';

  @override
  String get network => 'Nätverk';

  @override
  String get wifiOnlyDownloads => 'Ladda bara ner via wifi';

  @override
  String get tvOfflineDownloads => 'Tillåt nedladdning för visning offline';

  @override
  String get tvOfflineDownloadsSubtitle =>
      'Visa nedladdningsalternativ på objektens detaljsidor';

  @override
  String get reportDownloadsActivity => 'Visa nedladdningar på servern';

  @override
  String get reportDownloadsActivitySubtitle =>
      'Låt serveradministratören se dina omkodade nedladdningar i kontrollpanelen';

  @override
  String get onlyDownloadOnWifi =>
      'Ladda bara ner när enheten är ansluten till wifi';

  @override
  String get storage => 'Lagring';

  @override
  String get storageUsed => 'Använt lagringsutrymme';

  @override
  String get manage => 'Hantera';

  @override
  String get calculating => 'Beräknar…';

  @override
  String get downloadLocation => 'Nedladdningsplats';

  @override
  String get defaultLabel => 'Standard';

  @override
  String get sdCard => 'SD-kort';

  @override
  String get downloadLocationLimitedByAndroid =>
      'Android tillåter endast Moonfin att skriva till de mappar som appen äger, och den här enheten har inget utbytbart lagringsutrymme. Aktivera alternativet ”Spara i mappen Nedladdningar” ovan för att spara nedladdningar på en plats som andra appar kan komma åt.';

  @override
  String get saveToDownloadsFolder => 'Spara i mappen ”Nedladdningar”';

  @override
  String get downloadsVisibleToOtherApps =>
      'Nedladdningar/Moonfin — synlig för andra appar';

  @override
  String get dangerZone => 'Riskzon';

  @override
  String get clearAllDownloads => 'Rensa alla nedladdningar';

  @override
  String get original => 'Original';

  @override
  String get changeDownloadLocation => 'Ändra nedladdningsplats';

  @override
  String get changeDownloadLocationDescription =>
      'Nya nedladdningar sparas i den valda mappen. Befintliga nedladdningar kommer att finnas kvar på sin nuvarande plats och kan hanteras från lagringsinställningarna.';

  @override
  String get confirm => 'Bekräfta';

  @override
  String get cannotWriteToFolder =>
      'Det går inte att skriva till den valda mappen. Välj en annan plats eller ge lagringsbehörigheter.';

  @override
  String get saveToDownloadsFolderQuestion => 'Spara i mappen Nedladdningar?';

  @override
  String get saveToDownloadsFolderDescription =>
      'Nedladdade media kommer att sparas till Downloads/Moonfin på din enhet. Dessa filer kommer att vara synliga för andra appar som ditt galleri eller din musikspelare.\n\nBefintliga nedladdningar kommer att finnas kvar på sin nuvarande plats.';

  @override
  String get transcodingTimeRemainingUnavailable =>
      'Omkodning: Återstående tid ej tillgänglig';

  @override
  String get enable => 'Aktivera';

  @override
  String get clearAllDownloadsWarning =>
      'Detta kommer att radera alla nedladdade media och kan inte ångras.';

  @override
  String get clearAll => 'Rensa alla';

  @override
  String get navigationStyle => 'Navigationsstil';

  @override
  String get topBar => 'Övre fält';

  @override
  String get leftSidebar => 'Vänster sidofält';

  @override
  String get showShuffleButton => 'Visa knappen Överraska mig';

  @override
  String get showGenresButton => 'Visa knappen Genrer';

  @override
  String get showFavoritesButton => 'Visa knappen Favoriter';

  @override
  String get showLiveTvButton => 'Visa knappen Direktsänd TV';

  @override
  String get showDownloadsButton => 'Visa knappen Nedladdningar';

  @override
  String get showLibrariesInButton => 'Visa bibliotek knapp';

  @override
  String get showLibrariesIndividually =>
      'Visa varje bibliotek som en egen knapp';

  @override
  String get showLibrariesIndividuallySubtitle =>
      'Visa varje bibliotek som en egen knapp i navigeringsfältet istället för i menyn ”Bibliotek”';

  @override
  String get navbarAlwaysExpanded =>
      'Visa alltid etiketter i navigeringsfältet';

  @override
  String get showSeerrButton => 'Visa Seerr-knappen';

  @override
  String get navbarOpacity => 'Navigeringsfältets opacitet';

  @override
  String get navbarColor => 'Navigeringsfältets färg';

  @override
  String get mediaBarOverlayColor => 'Överläggets färg';

  @override
  String get mediaBarOverlayOpacity => 'Överläggets opacitet';

  @override
  String get gray => 'Grå';

  @override
  String get darkBlue => 'Mörkblå';

  @override
  String get purple => 'Purpur';

  @override
  String get teal => 'Blågrön';

  @override
  String get navy => 'Marinblå';

  @override
  String get charcoal => 'Kolgrå';

  @override
  String get brown => 'Brun';

  @override
  String get darkRed => 'Mörkröd';

  @override
  String get darkGreen => 'Mörkgrön';

  @override
  String get slate => 'Skiffergrå';

  @override
  String get indigo => 'Indigo';

  @override
  String get libraryDisplay => 'Biblioteksvisning';

  @override
  String get posterLabel => 'Affisch';

  @override
  String get thumbnailLabel => 'Miniatyrbild';

  @override
  String get bannerLabel => 'Baner';

  @override
  String get overridePerLibrarySettings =>
      'Åsidosätt inställningarna per bibliotek';

  @override
  String get applyImageTypeToAllLibraries =>
      'Tillämpa bildtyp på alla bibliotek';

  @override
  String get multiServerLibraries => 'Bibliotek med flera servrar';

  @override
  String get showLibrariesFromAllServers =>
      'Visa bibliotek från alla anslutna servrar';

  @override
  String get mergeLibrariesByType => 'Slå ihop film- och TV-seriebiblioteken';

  @override
  String get mergeLibrariesByTypeDescription =>
      'När bibliotek med flera servrar är aktiverat visas ett filmbibliotek och ett TV-seriebibliotek för alla servrar. En titel som finns på flera servrar listas endast en gång.';

  @override
  String mergedServerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'På $count servrar',
      one: 'På $count server',
    );
    return '$_temp0';
  }

  @override
  String mergedCopiesNotChanged(String servers) {
    return 'Ändrades inte på $servers';
  }

  @override
  String get recentlyAddedAndReleased => 'Nyligen tillagda och släppta';

  @override
  String get hideWatchedInRecentRows => 'Dölj visade';

  @override
  String get hideWatchedInRecentRowsDescription =>
      'Dölj visat innehåll från raderna Nyligen tillagda och Nyligen släppta på startsidan.';

  @override
  String get mergeRecentRowsByType => 'Slå ihop de senaste raderna efter typ';

  @override
  String get mergeRecentRowsByTypeDescription =>
      'Slå ihop separata bibliotek av samma typ för raderna Nyligen tillagda och Nyligen släppta på startsidan.';

  @override
  String get libraryView => 'Biblioteksvy';

  @override
  String get libraryStyle => 'Stil för videobiblioteket';

  @override
  String get libraryStyleDescription =>
      'Klassiskt visar det ursprungliga sidhuvudet med ikonknappar. Modernt samlar sökning och textknappar för sortering, gruppering och filtrering i ett fält. Dockat placerar reglagen och bokstäverna i en sidopanel.';

  @override
  String get libraryStyleDescriptionPhone =>
      'Klassiskt visar det ursprungliga sidhuvudet med ikonknappar. Modernt har knappar för sortering, gruppering och filtrering under sökfältet. Dockat placerar reglagen i ett fält längst ned på skärmen.';

  @override
  String get libraryStyleClassic => 'Klassisk';

  @override
  String get libraryStyleModern => 'Modern';

  @override
  String get libraryStyleDocked => 'Dockad';

  @override
  String get bookLibraryStyle => 'Bokbibliotekets stil';

  @override
  String get bookLibraryStyleDescription =>
      'Klassiskt visar de ursprungliga bokhyllorna under en utvald titel. Läsesalen visar det du läser just nu på stora kort. I Bokhandel kan du bläddra i hela biblioteket i ett rutnät.';

  @override
  String get bookLibraryStyleClassic => 'Klassisk';

  @override
  String get bookLibraryStyleReadingRoom => 'Läsesalen';

  @override
  String get bookLibraryStyleBookstore => 'Bokhandel';

  @override
  String get musicLibraryStyle => 'Musikbibliotekets stil';

  @override
  String get musicLibraryStyleDescription =>
      'Klassiskt visar de ursprungliga raderna under kortet Fortsätt lyssna. Snabbåtkomst börjar med dina senaste album och spellistor i ett rutnät. Uppslukande lyfter fram det album du lyssnar på.';

  @override
  String get musicLibraryStyleClassic => 'Klassisk';

  @override
  String get musicLibraryStyleQuickAccess => 'Snabbåtkomst';

  @override
  String get musicLibraryStyleImmersive => 'Uppslukande';

  @override
  String get jumpBackIn => 'Fortsätt lyssna';

  @override
  String get yourPlaylists => 'Dina spellistor';

  @override
  String get fromThisAlbum => 'Från detta album';

  @override
  String get searchMusic => 'Sök efter musik';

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
    return '$count pågår';
  }

  @override
  String bookBrowseAllTitles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Bläddra bland alla $count titlar',
      one: 'Bläddra bland 1 titel',
    );
    return '$_temp0';
  }

  @override
  String get searchBooks => 'Sök efter böcker';

  @override
  String get libraryShowLabel => 'Visa';

  @override
  String get libraryAToZ => 'A till Z';

  @override
  String get libraryJumpToLetter => 'Gå till bokstaven';

  @override
  String get groupItemsIntoCollections => 'Gruppera objekt i samlingar';

  @override
  String get hideCollectionAssociatedItems =>
      'Dölj biblioteksobjekt som hör till en samling när du bläddrar i bibliotek';

  @override
  String get groupItemsIntoCollectionsDialogTitle => 'Om biblioteksgruppering';

  @override
  String get groupItemsIntoCollectionsDialogMessage =>
      'Aktivera ”Gruppera filmer i samlingar” eller ”Gruppera serier i samlingar”, eller båda, i bibliotekets visningsinställningar på din Jellyfin- eller Emby-server.';

  @override
  String get libraryVisibility => 'Bibliotekets synlighet';

  @override
  String get libraryVisibilityDescription =>
      'Välj vilka bibliotek som ska visas på startskärmen. Starta om Moonfin för att ändringarna ska börja gälla.';

  @override
  String get showInNavigation => 'Visa i navigering';

  @override
  String get showInLatestMedia => 'Visa bland nyligen tillagda/släppta medier';

  @override
  String get libraryOrder => 'Bibliotekens ordning';

  @override
  String get libraryOrderSubtitle =>
      'Välj i vilken ordning dina bibliotek ska visas';

  @override
  String get libraryOrderDescription =>
      'Dina bibliotek visas i den här ordningen på ”Mina medier”, i raderna med nyligen tillagda objekt och i navigeringsfältet. Ordningen sparas på ditt serverkonto, så andra appar som du loggar in på använder den också.';

  @override
  String get libraryOrderTvHint =>
      'Tryck åt vänster eller höger för att flytta det markerade biblioteket.';

  @override
  String get libraryOrderSaveFailed =>
      'Det gick inte att spara bibliotekens ordning';

  @override
  String get sourceLibraries => 'Källbibliotek';

  @override
  String get sourceCollections => 'Källsamlingar';

  @override
  String get excludedGenres => 'Exkluderade genrer';

  @override
  String get selectAll => 'Markera alla';

  @override
  String itemsSelected(int count) {
    return '$count valda';
  }

  @override
  String get mediaBar => 'Mediefält';

  @override
  String get mediaSources => 'Mediekällor';

  @override
  String get behavior => 'Beteende';

  @override
  String get seconds => 'sekunder';

  @override
  String get mediaBarMode => 'Mediefältets stil';

  @override
  String get mediaBarModeDescription =>
      'Välj mellan olika mediefältsstilar eller stäng av mediefältet';

  @override
  String get peekHomeRows => 'Visa en del av första raden';

  @override
  String get peekHomeRowsDescription =>
      'Visa den övre halvan av den första raden längst ner på mediefältet';

  @override
  String get mediaBarModeMoonfin => 'Moonfin';

  @override
  String get mediaBarModeMakd => 'MakD';

  @override
  String get mediaBarModeOff => 'Av';

  @override
  String get mediaBarModeBookshelf => 'Bokhylla';

  @override
  String get mediaBarModeGallery => 'Galleri';

  @override
  String get mediaBarModeBanner => 'Baner';

  @override
  String get mediaBarModeAya => 'Aya';

  @override
  String get enableMediaBar => 'Aktivera mediefältet';

  @override
  String get showFeaturedContentSlideshow =>
      'Visa ett bildspel med utvalt innehåll på startskärmen';

  @override
  String get contentType => 'Innehållstyp';

  @override
  String get mediaBarSourceType => 'Källa';

  @override
  String get mediaBarSourceRandom => 'Slumpmässigt';

  @override
  String get mediaBarSortOrder => 'Sorteringsordning';

  @override
  String get mediaBarSortOrderDescription =>
      'Ordning i vilken de valda bilderna i mediefältet visas';

  @override
  String get mediaBarSortDefault => 'Källans standardordning';

  @override
  String get mediaBarSortRandom => 'Slumpmässigt';

  @override
  String get mediaBarSortDateAddedNewest => 'Datum tillagt (nyast först)';

  @override
  String get mediaBarSortDateAddedOldest => 'Datum tillagt (äldst först)';

  @override
  String get mediaBarSortReleaseDateNewest => 'Utgivningsdatum (nyaste först)';

  @override
  String get mediaBarSortReleaseDateOldest => 'Utgivningsdatum (äldsta först)';

  @override
  String get mediaBarNewReleaseBanner => 'Banner för ny release';

  @override
  String get mediaBarNewReleaseDaysDescription =>
      'Hur länge efter att ett avsnitt har sänts räknas det fortfarande som nytt.';

  @override
  String get mediaBarNewSeries => 'Ny serie';

  @override
  String get mediaBarNewSeason => 'Ny säsong';

  @override
  String get mediaBarNewEpisode => 'Nytt avsnitt';

  @override
  String get mediaBarNewEpisodes => 'Nya avsnitt';

  @override
  String get mediaBarNewMovie => 'Ny film';

  @override
  String get mediaBarNewReleasesSection => 'Nya utgåvor';

  @override
  String get mediaBarSourceNewReleasesAll => 'Nya utgåvor';

  @override
  String get mediaBarNewReleaseBannerAllDescription =>
      'Markera nya serier, säsonger, avsnitt och filmer.';

  @override
  String get mediaBarNewReleaseKinds => 'Etiketter';

  @override
  String get mediaBarNewEpisodeDays => 'Hur länge avsnitt räknas som nya';

  @override
  String get mediaBarNewMovieDays => 'Hur länge filmer räknas som nya';

  @override
  String get mediaBarNewMovieDaysDescription =>
      'Hur länge en film förblir ny efter premiären. Biofilmer läggs ofta upp på servrarna en tid efter premiären, så räkna med en längre tid än för tv-avsnitt.';

  @override
  String get mediaBarNewMovieDetail => 'Visa slogan';

  @override
  String get mediaBarNewMovieDetailDescription =>
      'Under ”Ny film” visas filmens slogan. Om det inte finns någon slogan visas endast rubriken.';

  @override
  String get mediaBarFollowedFirst => 'Följda serier först';

  @override
  String get mediaBarFollowedFirstDescription =>
      'Serier som du har börjat titta på eller markerat som favoriter visas först.';

  @override
  String get moviesAndTvShows => 'Filmer och TV-program';

  @override
  String get moviesOnly => 'Endast filmer';

  @override
  String get tvShowsOnly => 'Endast TV-program';

  @override
  String get itemCount => 'Antal objekt';

  @override
  String get noneSelected => 'Ingen vald';

  @override
  String get noneExcluded => 'Ingen utesluten';

  @override
  String get autoAdvance => 'Automatisk förflyttning';

  @override
  String get autoAdvanceSlides => 'Gå automatiskt vidare till nästa bild';

  @override
  String get autoAdvanceInterval => 'Tid mellan bildbyten';

  @override
  String get trailerPreview => 'Förhandsvisning av trailer';

  @override
  String get autoPlayTrailers =>
      'Spela upp trailrar automatiskt i mediefältet efter 3 sekunder';

  @override
  String get trailerAudio => 'Trailerljud';

  @override
  String get enableTrailerAudio => 'Aktivera ljud för trailers i mediefältet';

  @override
  String get trailerVolume => 'Trailerns volym';

  @override
  String get trailerVolumeDescription => 'Volym för trailrar i mediefältet';

  @override
  String get trailerCaptions => 'Undertexter till trailern';

  @override
  String get trailerCaptionsDescription =>
      'Visa undertexter i YouTube-trailers';

  @override
  String get episodePreview => 'Förhandsvisning av avsnitt';

  @override
  String get mediaPreview => 'Medieförhandsvisning';

  @override
  String get episodePreviewDescription =>
      'Visa en 30 sekunder lång förhandsvisning direkt på kortet när du fokuserar på det, håller pekaren över det eller trycker länge på det';

  @override
  String get mediaPreviewDescription =>
      'Visa en 30 sekunder lång förhandsvisning direkt på kortet när du fokuserar på det, håller pekaren över det eller trycker länge på det';

  @override
  String get previewAudio => 'Förhandsgranska ljud';

  @override
  String get enablePreviewAudio => 'Aktivera ljud för medieförhandsvisningar';

  @override
  String get previewVolume => 'Volym för förhandsvisningar';

  @override
  String get previewVolumeDescription =>
      'Volymen för medieförhandsvisningar på korten';

  @override
  String get latestMedia => 'Nyligen tillagda medier';

  @override
  String get recentlyReleased => 'Nyligen släppt';

  @override
  String get recentlyReleasedSeriesType =>
      'Nyligen släppta serier – sortera efter';

  @override
  String get recentlyReleasedSeriesTypeDescription =>
      'Sortera de senaste serierna på startsidan efter serie, senaste säsong eller sändningsdatum för det senaste avsnittet';

  @override
  String get myMedia => 'Mina medier';

  @override
  String get myMediaSmall => 'Mina medier (liten vy)';

  @override
  String get continueWatching => 'Fortsätt titta';

  @override
  String get resumeAudio => 'Fortsätt lyssna';

  @override
  String get resumeBooks => 'Fortsätt läsa';

  @override
  String get activeRecordings => 'Aktiva inspelningar';

  @override
  String get playlists => 'Spellistor';

  @override
  String get liveTV => 'Direktsänd TV';

  @override
  String get favoriteChannels => 'Favoritkanaler';

  @override
  String get resetToDefaults => 'Återställ till standardinställningar';

  @override
  String get homeRowPosterSize => 'Affischstorlek på startskärmens rader';

  @override
  String get configureImageTypeForEachRow =>
      'Välj bildtyp för varje aktiv rad på startskärmen';

  @override
  String get mergeContinueWatchingAndNextUp =>
      'Slå ihop Fortsätt titta och Näst på tur';

  @override
  String get combineBothRows =>
      'Visa båda raderna som ett avsnitt på startskärmen';

  @override
  String get continueWatchingDefaultAction => 'Standardåtgärd';

  @override
  String get continueWatchingDefaultActionDescription =>
      'Vad som händer när du väljer en titel under Fortsätt titta eller Näst på tur';

  @override
  String get goToDetailsScreen => 'Gå till detaljer';

  @override
  String get playImmediately => 'Spela direkt';

  @override
  String get nextUpMaxDays => 'Högsta antal dagar i Näst på tur';

  @override
  String get nextUpMaxDaysDescription =>
      'Hur länge en serie finns kvar i Näst på tur efter att du har sett ett avsnitt';

  @override
  String daysValue(int days) {
    return '$days dagar';
  }

  @override
  String get fullScreenRows => 'Utökade rader';

  @override
  String get fullScreenRowsDescription => 'Visa en rad i taget på startskärmen';

  @override
  String get homeRowsPadding => 'Radavstånd';

  @override
  String get homeRowsPaddingDescription =>
      'Anpassa avståndet mellan hemraderna';

  @override
  String get homeRowsPaddingClassic => 'Avstånd mellan klassiska rader';

  @override
  String get homeRowsPaddingModern => 'Avstånd mellan moderna rader';

  @override
  String get homeRowsGenresAndStudios => 'Genrer och studior';

  @override
  String get homeRowsExternalLists => 'Externa listor';

  @override
  String get homeRowsStreamingServices => 'Streamingtjänster';

  @override
  String get perRowSettings => 'Inställningar per rad';

  @override
  String get autoLogin => 'Automatisk inloggning';

  @override
  String get lastUser => 'Senaste användare';

  @override
  String get currentUser => 'Nuvarande användare';

  @override
  String get alwaysAuthenticate => 'Autentisera alltid';

  @override
  String get requirePasswordWithToken => 'Kräv lösenord även med lagrad token';

  @override
  String get confirmExit => 'Bekräfta avslut';

  @override
  String get showConfirmationBeforeExiting =>
      'Visa bekräftelse innan du avslutar';

  @override
  String get blockContentWithRatings =>
      'Blockera innehåll med följande åldersklassificeringar:';

  @override
  String get noContentRatingsFound =>
      'Inga innehållsklassificeringar har hittats på den här servern ännu.';

  @override
  String get couldNotLoadServerRatings =>
      'Det gick inte att läsa in serverns åldersklassificeringar. Endast sparade klassificeringar visas.';

  @override
  String get couldNotRefreshRatings =>
      'Det gick inte att uppdatera åldersklassificeringarna från servern. Sparade klassificeringar visas.';

  @override
  String get enablePinCode => 'Aktivera PIN-kod';

  @override
  String get pinSynced => 'PIN-kod synkroniserad';

  @override
  String get pinResetFailed =>
      'PIN-koden på servern kunde inte raderas. Om den fortfarande är inställd, be en serveradministratör att ta bort den.';

  @override
  String get requirePinToAccess =>
      'Kräv en PIN-kod för att komma åt ditt konto';

  @override
  String get changePin => 'Ändra PIN-kod';

  @override
  String get setNewPinCode => 'Ställ in en ny PIN-kod';

  @override
  String get removePin => 'Ta bort PIN-koden';

  @override
  String get removePinProtection => 'Ta bort PIN-kodsskyddet';

  @override
  String get screensaver => 'Skärmsläckare';

  @override
  String get inAppScreensaver => 'Skärmsläckare i appen';

  @override
  String get enableBuiltInScreensaver => 'Aktivera den inbyggda skärmsläckaren';

  @override
  String get mode => 'Läge';

  @override
  String get libraryArt => 'Bilder från biblioteket';

  @override
  String get logo => 'Logotyp';

  @override
  String get clock => 'Klocka';

  @override
  String get timeout => 'Tidsgräns';

  @override
  String minutesShort(int minutes) {
    return '$minutes min';
  }

  @override
  String get dimmingLevel => 'Nedtoning';

  @override
  String get screensaverDuringAudio => 'Visa under musik och ljudböcker';

  @override
  String get screensaverDuringAudioDescription =>
      'Låt skärmsläckaren starta medan ljudet spelas upp, så att skivomslaget inte ligger kvar på skärmen i timmar.';

  @override
  String get sleepAfterIdle => 'Låt TV:n stängas av efter';

  @override
  String get sleepAfterIdleDescriptionAndroid =>
      'Stäng Moonfin efter en så lång tid utan att du tryckt på någon knapp, så att TV:ns egen skärmsläckare och vilolägesinställning kan ta över. Allt som är pausat avbryts först, så att återupptagningspunkten bevaras.';

  @override
  String get sleepAfterIdleDescriptionAppleTv =>
      'Efter en längre tid utan att du tryckt på någon knapp återgår skärmen till Apple TV:s egen skärmsläckare och viloläge. Moonfin förblir öppet, så du kan fortsätta precis där du slutade.';

  @override
  String get maxAgeRating => 'Högsta tillåtna åldersgräns';

  @override
  String get any => 'Valfri';

  @override
  String agePlusValue(int age) {
    return '$age+';
  }

  @override
  String get requireAgeRating => 'Kräv åldersklassificering';

  @override
  String get onlyShowRatedContent => 'Visa endast åldersklassificerat innehåll';

  @override
  String get displayClockDuringScreensaver =>
      'Visa klockan under skärmsläckare';

  @override
  String get clockModeStatic => 'Statisk';

  @override
  String get clockModeBouncing => 'Studsande';

  @override
  String get screensaverGeneralSettings => 'Allmänna inställningar';

  @override
  String get screensaverVisualComponents => 'Visuella komponenter';

  @override
  String get screensaverLibraryContent => 'Bibliotekets innehåll';

  @override
  String get screensaverBackdrop => 'Bakgrund';

  @override
  String get screensaverBackdropBlack => 'Svart';

  @override
  String get screensaverBackdropMoonfin => 'Moonfin';

  @override
  String get screensaverBackdropCalm => 'Lugn';

  @override
  String get screensaverBackdropNeonPulse => 'Neon Pulse';

  @override
  String get screensaverBackdropAurora => 'Aurora';

  @override
  String get screensaverAdditionalComponent => 'Tilläggskomponent';

  @override
  String get screensaverComponentMoonfinLogo => 'Moonfin-logotypen';

  @override
  String get screensaverComponentRunner => 'Löpare';

  @override
  String get screensaverComponentMovement => 'Komponentens rörelse';

  @override
  String get screensaverComponentPosition => 'Komponentens placering';

  @override
  String get screensaverComponentSize => 'Komponentstorlek';

  @override
  String get screensaverSourceLibrariesDefault => 'Alla (standard)';

  @override
  String get rottenTomatoesCritics => 'Rotten Tomatoes (Kritiker)';

  @override
  String get rottenTomatoesAudience => 'Rotten Tomatoes (publik)';

  @override
  String get imdb => 'IMDb';

  @override
  String get tmdb => 'TMDB';

  @override
  String get metacritic => 'Metacritic';

  @override
  String get metacriticUser => 'Metacritic (användare)';

  @override
  String get trakt => 'Trakt';

  @override
  String get letterboxd => 'Letterboxd';

  @override
  String get myAnimeList => 'MyAnimeList';

  @override
  String get aniList => 'AniList';

  @override
  String get communityRating => 'Användarbetyg';

  @override
  String get ratings => 'Betyg';

  @override
  String get additionalRatings => 'Ytterligare betyg';

  @override
  String get mdblistWatchingNow => 'Tittar på MDBList';

  @override
  String watchingNowWatchersCount(int count) {
    return '$count tittar just nu';
  }

  @override
  String watchingNowLiveSummary(String users, String movies, String shows) {
    return '$users tittar nu · $movies filmer · $shows serier';
  }

  @override
  String watchingNowLiveSummaryToday(
    String users,
    String movies,
    String shows,
  ) {
    return '$users har tittat i dag · $movies filmer · $shows serier';
  }

  @override
  String get showMdbListAndTmdbRatings => 'Visa MDBList- och TMDB-betyg';

  @override
  String get ratingLabels => 'Betygsetiketter';

  @override
  String get showLabelsNextToIcons => 'Visa etiketter bredvid betygsikoner';

  @override
  String get ratingBadges => 'Betygsmärken';

  @override
  String get showDecorativeBadges => 'Visa dekorativa märken bakom betyg';

  @override
  String get episodeRatings => 'Avsnittsbetyg';

  @override
  String get showRatingsOnEpisodes => 'Visa betyg på enskilda avsnitt';

  @override
  String get ratingSources => 'Betygskällor';

  @override
  String get ratingSourcesDescription =>
      'Aktivera och ändra ordning på betygskällorna som visas i appen';

  @override
  String get pluginDetected => 'Tillägget hittades';

  @override
  String get pluginNotDetected => 'Tillägget hittades inte';

  @override
  String get pluginNotDetectedDescription =>
      'Servertillägget hittades inte. De lokala inställningarna använder sparade värden eller inbyggda standardvärden.';

  @override
  String get moonbaseAddress => 'Adress till Moonbase';

  @override
  String get pluginConnected => 'Ansluten';

  @override
  String pluginConnectedVersion(String version) {
    return 'Ansluten, version $version';
  }

  @override
  String get pluginSyncOn => 'Synkronisering på';

  @override
  String get pluginSyncOff => 'Synkronisering avstängd';

  @override
  String get syncProfileDescription =>
      'Den här enheten synkroniseras med den profil du väljer tills du väljer en annan.';

  @override
  String get profileAppliesEverywhere => 'Gäller överallt';

  @override
  String get profileOverridesGlobal => 'Åsidosätter globala inställningar';

  @override
  String get profileThisDevice => 'Denna enhet';

  @override
  String get profileLoad => 'Ladda';

  @override
  String get profileLoadSubtitle => 'Server till den här enheten';

  @override
  String get profileSaveSubtitle => 'Denna enhet till servern';

  @override
  String resetNamedProfile(String profile) {
    return 'Återställ profilen $profile';
  }

  @override
  String get recentRequests => 'Senaste förfrågningar';

  @override
  String get recentlyAdded => 'Nyligen tillagt';

  @override
  String get trending => 'Trendigt';

  @override
  String get popularMovies => 'Populära filmer';

  @override
  String get movieGenres => 'Filmgenrer';

  @override
  String get upcomingMovies => 'Kommande filmer';

  @override
  String get studios => 'Studior';

  @override
  String get popularSeries => 'Populära serier';

  @override
  String get seriesGenres => 'Seriegenrer';

  @override
  String get upcomingSeries => 'Kommande serier';

  @override
  String get networks => 'Nätverk';

  @override
  String get tags => 'Taggar';

  @override
  String get genresAndTags => 'Genrer och taggar';

  @override
  String get seerrDiscoveryRows => 'Upptäcktsrader i Seerr';

  @override
  String get seerrDiscoverSliders => 'Seerr Discover reglage';

  @override
  String get yourWatchlist => 'Din bevakningslista';

  @override
  String get resetRowsToDefaults => 'Återställ rader till standardvärden';

  @override
  String get enableSeerr => 'Aktivera Seerr';

  @override
  String get showSeerrInNavigation =>
      'Visa Seerr i navigeringen (kräver servertillägget)';

  @override
  String get seerrUnavailable =>
      'Seerr är inte tillgängligt eftersom stödet har stängts av i servertillägget.';

  @override
  String get nsfwFilter => 'NSFW-filter';

  @override
  String get hideAdultContent => 'Dölj barnförbjudet innehåll i resultaten';

  @override
  String get showMissingCollectionItems => 'Visa saknade objekt i samlingen';

  @override
  String get showMissingCollectionItemsDesc =>
      'Visa även de objekt som saknas på samlingssidorna';

  @override
  String get showSeerrAvailabilityBadges => 'Visa Seerrs tillgänglighetsmärken';

  @override
  String get showSeerrAvailabilityBadgesDescription =>
      'Visa Seerr-statusen på affischer och säsonger i hela appen';

  @override
  String get seerrBadgeStyle => 'Märkets utseende';

  @override
  String get seerrBadgeStyleDescription =>
      'Med Märke visas Seerrs statusprick i ett hörn. Med Banderoll visas statusen längs affischens överkant.';

  @override
  String get seerrBadgeStyleBadge => 'Märke';

  @override
  String get seerrNotificationsSection => 'Aviseringar';

  @override
  String get seerrNotifyNewRequestsTitle => 'Meddelanden om nya förfrågningar';

  @override
  String get seerrNotifyNewRequestsSubtitle =>
      'Meddela mig när någon skickar en förfrågan';

  @override
  String get seerrNotifyLibraryAddedTitle => 'Uppdateringar om förfrågningar';

  @override
  String get seerrNotifyLibraryAddedSubtitle =>
      'Godkända, nekade och tillagda i ditt bibliotek';

  @override
  String get seerrNotifyIssuesTitle => 'Uppdateringar om ärendet';

  @override
  String get seerrNotifyIssuesSubtitle => 'Nya problem, svar och lösningar';

  @override
  String get seerrNotifyNewMediaTitle => 'Nya medier har lagts till';

  @override
  String get seerrNotifyNewMediaSubtitle =>
      'När något nytt läggs till i serverbiblioteket';

  @override
  String get seerrTestNotification => 'Skicka testmeddelande';

  @override
  String get seerrTestNotificationDesc =>
      'Kontrollera leveransen av push-meddelanden i appen och i bakgrunden';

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
    return 'Skickades till $_temp0.';
  }

  @override
  String get seerrTestNotificationPushDisabled =>
      'En avisering har skickats via appen. Serverpush är inte aktiverat.';

  @override
  String get seerrTestNotificationFailed =>
      'Det gick inte att skicka testmeddelandet';

  @override
  String get seerrPushServerStatus => 'Pushaviseringar från servern';

  @override
  String get seerrPushDeviceStatus => 'Pushaviseringar på enheten';

  @override
  String get seerrPushDeviceRegistered => 'Registrerad';

  @override
  String get seerrPushDeviceNotRegistered => 'Inte registrerad';

  @override
  String get notificationsTitle => 'Aviseringar';

  @override
  String get notificationsSettingsSubtitle =>
      'Aviseringar från din server, tysta timmar och historik';

  @override
  String get notificationsSeerrLink =>
      'Välj vilka aviseringar om förfrågningar, ärenden och bibliotek som du vill ha';

  @override
  String get notificationsLibrarySection => 'Bibliotek';

  @override
  String get notificationsNewEpisodes => 'Nya avsnitt';

  @override
  String get notificationsNewEpisodesDescription =>
      'Filmer skickar alltid aviseringar. Serier du tittar på är sådana du har favoritmärkt eller påbörjat.';

  @override
  String get notificationsNewEpisodesAll => 'Alla program';

  @override
  String get notificationsNewEpisodesWatching => 'Endast program jag följer';

  @override
  String get notificationsRecordings => 'Inspelningar';

  @override
  String get notificationsRecordingsSubtitle =>
      'När en schemalagd inspelning avslutas eller misslyckas';

  @override
  String get notificationsOtherSection => 'Övrigt';

  @override
  String get quietHours => 'Stör ej-tider';

  @override
  String get quietHoursSubtitle =>
      'Pausa telefonnotiser och skicka en sammanfattning när de upphör';

  @override
  String get quietHoursStart => 'Börjar';

  @override
  String get quietHoursEnd => 'Slut';

  @override
  String get notificationHistory => 'Aviseringshistorik';

  @override
  String notificationHistoryUnread(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString olästa',
      one: '1 oläst',
      zero: 'Inga olästa',
    );
    return '$_temp0';
  }

  @override
  String get notificationHistoryEmpty => 'Inga aviseringar ännu';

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
    return 'Skickat till $_temp0.';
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
          '$countString enheter är inte längre registrerade och har tagits bort.',
      one: '1 enhet är inte längre registrerad och har tagits bort.',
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
      other: '$countString enheter kunde inte nås.',
      one: '1 enhet kunde inte nås.',
    );
    return '$_temp0';
  }

  @override
  String get testNotificationNoDevices =>
      'In-app-notis skickad. Inga enheter är registrerade för push-notiser.';

  @override
  String get notificationChannelGeneral => 'Allmänt';

  @override
  String get notificationChannelRequests => 'Nya förfrågningar';

  @override
  String get notificationChannelRequestUpdates => 'Begär uppdateringar';

  @override
  String get notificationChannelIssues => 'Problem';

  @override
  String get notificationChannelNewMedia => 'Ny media';

  @override
  String get notificationChannelReminders => 'Påminnelser';

  @override
  String get notificationChannelMessages => 'Servermeddelanden';

  @override
  String get notificationChannelWatchParty => 'Watch parties';

  @override
  String get notificationChannelRecordings => 'Inspelningar';

  @override
  String loggedInAs(String username) {
    return 'Inloggad som: $username';
  }

  @override
  String get discoverRows => 'Upptäck i Seerr';

  @override
  String get discoverRowsDescriptionPlugin =>
      'Aktivera raderna du vill se på Seerrs startsida. Dra för att ändra ordning. Den anpassade ordningen synkroniseras med Moonbase.';

  @override
  String get discoverRowsDescription =>
      'Aktivera raderna du vill se på Seerrs startsida. Dra för att ändra ordning. Den anpassade ordningen synkroniseras med Moonbase.';

  @override
  String get enabled => 'Aktiverad';

  @override
  String get hidden => 'Dold';

  @override
  String get aboutTitle => 'Om';

  @override
  String versionValue(String version) {
    return 'Version $version';
  }

  @override
  String get openSourceLicenses => 'Licenser för öppen källkod';

  @override
  String get sourceCode => 'Källkod';

  @override
  String get sourceCodeUrl => 'https://github.com/Moonfin-Client/Moonfin-Core';

  @override
  String get checkForUpdatesNow => 'Sök efter uppdateringar nu';

  @override
  String get checksLatestDesktopRelease =>
      'Kontrollerar senaste skrivbordsversionen för den här plattformen';

  @override
  String get youAreUpToDate => 'Du har den senaste versionen.';

  @override
  String get couldNotCheckForUpdates =>
      'Det gick inte att söka efter uppdateringar just nu.';

  @override
  String get noCompatibleUpdate =>
      'Inget kompatibelt uppdateringspaket hittades för den här plattformen.';

  @override
  String get updateChecksNotSupported =>
      'Uppdateringskontroller stöds inte på den här plattformen.';

  @override
  String get updateNotificationsDisabled =>
      'Uppdateringsmeddelanden är inaktiverade.';

  @override
  String get pleaseWaitBeforeChecking => 'Vänta innan du kontrollerar igen.';

  @override
  String get latestUpdateAlreadyShown => 'Senaste uppdateringen visades redan.';

  @override
  String get updateAvailable => 'Uppdatering tillgänglig.';

  @override
  String updateAvailableVersion(String version) {
    return 'Uppdatering tillgänglig: v$version';
  }

  @override
  String get updateNotifications => 'Aviseringar om uppdateringar';

  @override
  String get showWhenUpdatesAvailable =>
      'Visa när uppdateringar är tillgängliga';

  @override
  String updateAvailableTitle(String version) {
    return 'v$version finns tillgänglig';
  }

  @override
  String get readReleaseNotes => 'Läs versionsinformationen';

  @override
  String get downloadingUpdate => 'Laddar ned uppdatering...';

  @override
  String get updateDownloadFailed =>
      'Uppdateringsnedladdningen misslyckades. Försök igen.';

  @override
  String get openReleasesPage => 'Öppna versionssidan';

  @override
  String get navigation => 'Navigering';

  @override
  String get watchedIndicatorsBackdrops =>
      'Markering av sett innehåll, bakgrundsbilder';

  @override
  String get focusColorWatchedIndicatorsBackdrops =>
      'Fokusfärg, markering av sett innehåll, bakgrundsbilder';

  @override
  String get navbarStyleToolbarAppearance =>
      'Navigeringsfältets stil, knappar i verktygsfältet och utseende';

  @override
  String get featuredContentAppearance => 'Utvalt innehåll, utseende';

  @override
  String gbValue(String value) {
    return '$value GB';
  }

  @override
  String mbValue(int value) {
    return '$value MB';
  }

  @override
  String get imageCacheLimit => 'Gräns för bildcache';

  @override
  String get clearImageCache => 'Rensa bildcache';

  @override
  String get imageCacheCleared => 'Bildcachen har rensats';

  @override
  String get clear => 'Rensa';

  @override
  String get browse => 'Bläddra';

  @override
  String get noResults => 'Inga resultat';

  @override
  String get seerrAvailableStatus => 'Tillgänglig';

  @override
  String get seerrRequestedStatus => 'Efterfrågad';

  @override
  String get seerrDownloading => 'Laddar ner';

  @override
  String seerrDownloadingSize(String done, String total) {
    return 'Hämtar · $done / $total';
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
    return 'Laddar ner · $percent %';
  }

  @override
  String get seerrImportingStatus => 'Importerar';

  @override
  String get seerrWaitingForImport => 'Hämtad, väntar på import';

  @override
  String get seerrDownloadStalled => 'Fastnat';

  @override
  String get seerrDownloadFailed => 'Nedladdningen misslyckades';

  @override
  String get seerrImportBlocked => 'Importen har blockerats';

  @override
  String get seerrNotFoundYet => 'Har inte hittats ännu';

  @override
  String get seerrSearchingIndexers => 'Söker hos indexerare';

  @override
  String seerrNotFoundYetSearched(String when) {
    return 'Ingen träff ännu · senaste sökning: $when';
  }

  @override
  String get seerrNotAvailableYet => 'Finns inte ännu';

  @override
  String seerrAvailableOn(String date) {
    return 'Finns tillgängligt $date';
  }

  @override
  String seerrNextEpisodeOn(String date) {
    return 'Nästa avsnitt $date';
  }

  @override
  String get seerrGetDifferentRelease => 'Hämta en annan version';

  @override
  String seerrGetDifferentReleaseConfirm(String service, String release) {
    return '$service kommer att ta bort $release från nedladdningsklienten, blockera den så att den inte hämtas igen och söka efter en annan version.';
  }

  @override
  String seerrGetDifferentReleaseDone(String service) {
    return 'Borttagen. $service letar efter ytterligare en utgåva.';
  }

  @override
  String get seerrGetDifferentReleaseFailed =>
      'Det gick inte att ta bort nedladdningen';

  @override
  String itemsCount(int count) {
    return '$count objekt';
  }

  @override
  String get seerrSettings => 'Seerr-inställningar';

  @override
  String get requestMore => 'Begär mer';

  @override
  String get requestMore4k => 'Begär mer i 4K';

  @override
  String get request => 'Efterfråga';

  @override
  String get request4k => 'Begär 4K';

  @override
  String get requested4k => '4K begärt';

  @override
  String get cancelRequest => 'Avbryt begäran';

  @override
  String get cancelRequest4k => 'Avbryt 4K-begäran';

  @override
  String get playInMoonfin => 'Spela i Moonfin';

  @override
  String get requestedByLabel => 'Begärd av';

  @override
  String requestedByName(String name) {
    return 'Efterfrågad av $name';
  }

  @override
  String get manageRequests => 'Hantera förfrågningar';

  @override
  String get watchlist => 'Bevakningslista';

  @override
  String get onWatchlist => 'På bevakningslistan';

  @override
  String get approve => 'Godkänn';

  @override
  String get declineAction => 'Avslå';

  @override
  String get similar => 'Liknande';

  @override
  String get recommendations => 'Rekommendationer';

  @override
  String cancelRequestForTitle(String title) {
    return 'Avbryta förfrågan om \"$title\"?';
  }

  @override
  String cancelCountRequestsForTitle(int count, String title) {
    return 'Avbryta $count förfrågningar om \"$title\"?';
  }

  @override
  String get keep => 'Behåll';

  @override
  String get removeRequest => 'Ta bort förfrågan';

  @override
  String removeFailedRequestForTitle(String title) {
    return 'Din misslyckade begäran om ”$title” kommer att raderas. Du kan begära den igen senare.';
  }

  @override
  String get removeFailedRequestRefused =>
      'Begäran togs inte bort. Den skickades på nytt, eller så kom åtminstone en del av den fram.';

  @override
  String removeOthersFailedRequestForTitle(String title, String name) {
    return 'Den misslyckade begäran om ”$title” från $name kommer att raderas. Hen kan begära den igen senare.';
  }

  @override
  String get removeFailedRequestError =>
      'Det gick inte att ta bort begäran. Försök igen.';

  @override
  String get itemNotFoundInLibrary =>
      'Objektet hittades inte i ditt Moonfin-bibliotek';

  @override
  String get errorSearchingLibrary => 'Det gick inte att söka i biblioteket';

  @override
  String budgetAmount(String amount) {
    return 'Budget: \$$amount';
  }

  @override
  String revenueAmount(String amount) {
    return 'Intäkter: \$$amount';
  }

  @override
  String seasonsCount(int count, String label) {
    return '$count $label';
  }

  @override
  String requestSeriesOrMovie(String type) {
    return 'Efterfråga $type';
  }

  @override
  String requestSeriesOrMovie4k(String type) {
    return 'Begär $type i 4K';
  }

  @override
  String get submitRequest => 'Skicka in förfrågan';

  @override
  String get allSeasons => 'Alla säsonger';

  @override
  String get seerrSeriesContinuing =>
      'Serien fortsätter · Framtida säsonger kan beställas';

  @override
  String get seerrSeriesMatchDescription =>
      'Vi kunde inte matcha den här serien automatiskt. Välj rätt alternativ nedan.';

  @override
  String get seerrSeriesNoMatch =>
      'Vi kunde inte hitta någon matchning för den här serien, så den går inte att beställa.';

  @override
  String get seerrSeriesMatchFailed =>
      'Sonarr kunde inte hitta någon träff för den här serien, eller gick inte att nå. Försök igen, eller kolla serien på Seerr.';

  @override
  String get advancedOptions => 'Avancerade alternativ';

  @override
  String get noServiceServersConfigured =>
      'Inga tjänstservrar har konfigurerats';

  @override
  String get server => 'Server';

  @override
  String get qualityProfile => 'Kvalitetsprofil';

  @override
  String get rootFolder => 'Rotmapp';

  @override
  String get showMore => 'Visa mer';

  @override
  String get appearances => 'Medverkan';

  @override
  String get crewSection => 'Filmteam';

  @override
  String get noRequests => 'Inga förfrågningar';

  @override
  String get pendingStatus => 'Väntar på godkännande';

  @override
  String get declinedStatus => 'Avslagen';

  @override
  String get partiallyAvailable => 'Delvis tillgänglig';

  @override
  String get downloadingStatus => 'Laddar ner';

  @override
  String get approvedStatus => 'Godkänd';

  @override
  String get notRequestedStatus => 'Ej efterfrågad';

  @override
  String get blocklistedStatus => 'Blockerad';

  @override
  String get deletedStatus => 'Raderad';

  @override
  String get failedStatus => 'Misslyckades';

  @override
  String get processingStatus => 'Bearbetas';

  @override
  String modifiedByName(String name) {
    return 'Ändrad av $name';
  }

  @override
  String get completedStatus => 'Slutförd';

  @override
  String get requestErrorDuplicate => 'Titeln har redan efterfrågats';

  @override
  String get requestErrorQuota => 'Gränsen för förfrågningar har nåtts';

  @override
  String get requestErrorBlocklisted => 'Titeln är blockerad';

  @override
  String get requestErrorNoSeasons => 'Inga säsonger kvar att efterfråga';

  @override
  String get requestErrorPermission =>
      'Du har inte behörighet att göra den här förfrågan';

  @override
  String get seerrRequestsTitle => 'Förfrågningar';

  @override
  String get seerrIssuesTitle => 'Problem';

  @override
  String get sortNewest => 'Nyast';

  @override
  String get sortLastModified => 'Senast ändrad';

  @override
  String get noIssues => 'Inga problem';

  @override
  String movieQuotaRemaining(int remaining, int limit) {
    return '$remaining av $limit filmförfrågningar kvar';
  }

  @override
  String seasonQuotaRemaining(int remaining, int limit) {
    return '$remaining av $limit säsongsförfrågningar kvar';
  }

  @override
  String partOfCollectionName(String name) {
    return 'Del av $name';
  }

  @override
  String get viewCollection => 'Visa samling';

  @override
  String get requestCollection => 'Efterfråga samling';

  @override
  String requestMoviesCount(int count) {
    return 'Efterfråga $count filmer';
  }

  @override
  String requestingProgress(int current, int total) {
    return 'Efterfrågar $current av $total...';
  }

  @override
  String requestedMoviesCount(int count) {
    return 'Efterfrågade $count filmer';
  }

  @override
  String requestedMoviesPartial(int ok, int total) {
    return 'Efterfrågade $ok av $total filmer';
  }

  @override
  String get reportIssue => 'Rapportera problem';

  @override
  String get issueTypeVideo => 'Video';

  @override
  String get issueTypeAudio => 'Ljud';

  @override
  String get issueTypeMetadata => 'Information eller bilder';

  @override
  String get issueTypeVersion => 'Fel version eller utgåva';

  @override
  String get issueDetailsOptional => 'Beskrivning (valfritt)';

  @override
  String get issueDetailsRequiredHint =>
      'Beskriv problemet om du vill rapportera det under Övrigt.';

  @override
  String issueDetailsTooLong(int max) {
    return 'Använd högst $max tecken.';
  }

  @override
  String get issueReportPrivate =>
      'Bara du och administratörerna kan se din rapport.';

  @override
  String get issueReportSharedWithTracker =>
      'Bara du och administratörerna kan se rapporten i Silo. Rapporten skickas även med ditt namn till administratörernas ärendehanteringssystem.';

  @override
  String get issueReported => 'Problemet har rapporterats';

  @override
  String get issueStatusDismissed => 'Avfärdad';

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
    return 'Rapporterad av $name och $count till';
  }

  @override
  String get issueCommentSharedWithTracker =>
      'Kommentarer skickas även till det ärendehanteringssystem som din servers administratörer använder.';

  @override
  String get withdrawIssueAction => 'Dra tillbaka ärende';

  @override
  String get withdrawIssueConfirm =>
      'Vill du dra tillbaka detta ärende? Din rapport och dina kommentarer kommer att raderas.';

  @override
  String get deleteSiloIssueConfirm =>
      'Vill du ta bort det här ärendet? Dess rapporter och tidslinje kommer att raderas. Eventuell text i ärendehanteraren sparas.';

  @override
  String get issueReportDisabled =>
      'Felrapportering är avstängd på den här servern.';

  @override
  String get issueReportUnavailable =>
      'Du har inte längre tillgång till den här titeln.';

  @override
  String get issueReportQuota =>
      'Du har för många öppna ärenden. Du kan rapportera fler problem när några av ärendena är lösta.';

  @override
  String get issueReportLater =>
      'Du kan inte rapportera fler problem just nu. Försök igen senare.';

  @override
  String get issueReportFailed =>
      'Det gick inte att rapportera problemet. Försök igen.';

  @override
  String get issueActionFailed =>
      'Det gick inte att uppdatera ärendet. Försök igen.';

  @override
  String get whatsWrong => 'Vad är fel?';

  @override
  String get allEpisodes => 'Alla avsnitt';

  @override
  String get episode => 'Avsnitt';

  @override
  String get openStatus => 'Öppen';

  @override
  String get resolvedStatus => 'Löst';

  @override
  String get resolveAction => 'Lös';

  @override
  String get reopenAction => 'Öppna igen';

  @override
  String reportedByName(String name) {
    return 'Rapporterat av $name';
  }

  @override
  String commentsCount(int count) {
    return '$count kommentarer';
  }

  @override
  String get addComment => 'Lägg till en kommentar';

  @override
  String get deleteIssueConfirm => 'Ta bort det här problemet?';

  @override
  String get submitReport => 'Skicka rapport';

  @override
  String get tmdbScore => 'TMDB-poäng';

  @override
  String get releaseDateLabel => 'Releasedatum';

  @override
  String get firstAirDateLabel => 'Första sändningsdatum';

  @override
  String get revenueLabel => 'Intäkter';

  @override
  String get runtimeLabel => 'Speltid';

  @override
  String get budgetLabel => 'Budget';

  @override
  String get originalLanguageLabel => 'Originalspråk';

  @override
  String get seasonsLabel => 'Säsonger';

  @override
  String get episodesLabel => 'Avsnitt';

  @override
  String get access => 'Åtkomst';

  @override
  String get add => 'Lägg till';

  @override
  String get address => 'Adress';

  @override
  String get analytics => 'Analys';

  @override
  String get catalog => 'Katalog';

  @override
  String get content => 'Innehåll';

  @override
  String get copy => 'Kopiera';

  @override
  String get create => 'Skapa';

  @override
  String get disable => 'Inaktivera';

  @override
  String get done => 'Klar';

  @override
  String get edit => 'Redigera';

  @override
  String get encoding => 'Kodning';

  @override
  String get error => 'Fel';

  @override
  String get forward => 'Framåt';

  @override
  String get general => 'Allmänt';

  @override
  String get go => 'Gå';

  @override
  String get install => 'Installera';

  @override
  String get installed => 'Installerad';

  @override
  String get interval => 'Intervall';

  @override
  String get name => 'Namn';

  @override
  String get networking => 'Nätverk';

  @override
  String get next => 'Nästa';

  @override
  String get path => 'Sökväg';

  @override
  String get paused => 'Pausad';

  @override
  String get permissions => 'Behörigheter';

  @override
  String get processing => 'Bearbetning';

  @override
  String get profile => 'Profil';

  @override
  String get provider => 'Leverantör';

  @override
  String get refresh => 'Uppdatera';

  @override
  String get remote => 'Fjärrkontroll';

  @override
  String get rename => 'Byt namn';

  @override
  String get revoke => 'Återkalla';

  @override
  String get role => 'Roll';

  @override
  String get root => 'Rot';

  @override
  String get run => 'Kör';

  @override
  String get search => 'Sök';

  @override
  String get select => 'Välj';

  @override
  String get send => 'Skicka';

  @override
  String get sessions => 'Sessioner';

  @override
  String get set => 'Ange';

  @override
  String get status => 'Status';

  @override
  String get stop => 'Stoppa';

  @override
  String get streaming => 'Strömning';

  @override
  String get time => 'Tid';

  @override
  String get trickplay => 'Förhandsvisning vid spolning';

  @override
  String get uninstall => 'Avinstallera';

  @override
  String get up => 'Upp';

  @override
  String get update => 'Uppdatera';

  @override
  String get upload => 'Ladda upp';

  @override
  String get unmute => 'Slå på ljudet';

  @override
  String get mute => 'Stäng av ljudet';

  @override
  String get branding => 'Varumärke';

  @override
  String get adminDrawerDashboard => 'Kontrollpanel';

  @override
  String get adminDrawerAnalytics => 'Analys';

  @override
  String get adminDrawerSettings => 'Inställningar';

  @override
  String get adminDrawerBranding => 'Varumärke';

  @override
  String get adminDrawerUsers => 'Användare';

  @override
  String get adminDrawerLibraries => 'Bibliotek';

  @override
  String get adminDrawerDisplay => 'Visning';

  @override
  String get adminDrawerMetadata => 'Metadata';

  @override
  String get adminDrawerNfo => 'NFO-inställningar';

  @override
  String get adminDrawerTranscoding => 'Omkodning';

  @override
  String get adminDrawerResume => 'Återuppta';

  @override
  String get adminDrawerStreaming => 'Strömning';

  @override
  String get adminDrawerTrickplay => 'Förhandsvisning vid spolning';

  @override
  String get adminDrawerDevices => 'Enheter';

  @override
  String get adminDrawerActivity => 'Aktivitet';

  @override
  String get adminDrawerNetworking => 'Nätverk';

  @override
  String get adminDrawerApiKeys => 'API-nycklar';

  @override
  String get adminDrawerBackups => 'Säkerhetskopior';

  @override
  String get adminDrawerLogs => 'Loggar';

  @override
  String get adminDrawerScheduledTasks => 'Schemalagda uppgifter';

  @override
  String get adminDrawerPlugins => 'Tillägg';

  @override
  String get adminDrawerRepositories => 'Paketförråd';

  @override
  String get adminDrawerLiveTv => 'Direktsänd TV';

  @override
  String get adminExitTooltip => 'Lämna administrationen';

  @override
  String get adminPremiereNoteLiveTv =>
      'För att kunna se direktsänd TV krävs Emby Premiere. Utan det importerar servern varken kanaler eller spelar in något.';

  @override
  String get adminPremiereNoteBackups =>
      'Funktionen ”Säkerhetskopiering och återställning” kräver Emby Premiere när provperioden löper ut.';

  @override
  String get adminGeneralRunAtStartup => 'Starta servern vid uppstart';

  @override
  String get adminGeneralLaunchWebApp =>
      'Öppna webbappen i en webbläsare när servern startar';

  @override
  String get adminGeneralBannerText => 'Text i bannern på startsidan';

  @override
  String get adminGeneralBannerTextHelp =>
      'Visas för alla användare på deras startskärm';

  @override
  String get adminGeneralSectionMaintenance => 'Underhållsläge';

  @override
  String get adminGeneralMaintenanceMode => 'Sätt servern i underhållsläge';

  @override
  String get adminGeneralMaintenanceModeHelp =>
      'Användarna ser endast underhållsmeddelandet.';

  @override
  String get adminGeneralMaintenanceMessage => 'Underhållsmeddelande';

  @override
  String get adminGeneralMaintenanceMessageHelp =>
      'Lämna fältet tomt om du vill visa ett allmänt meddelande på varje användares språk.';

  @override
  String get adminGeneralSectionUpdates => 'Automatiska uppdateringar';

  @override
  String get adminGeneralAutoUpdate => 'Uppdatera servern automatiskt';

  @override
  String get adminGeneralAutoRestart =>
      'Starta om automatiskt för att installera uppdateringarna';

  @override
  String get adminGeneralAutoRestartHelp =>
      'Servern startas om endast när inga användare är aktiva.';

  @override
  String adminTaskTriggerSystemEvent(String event) {
    return 'Efter en systemhändelse ($event)';
  }

  @override
  String get adminPluginNeedsPremiere =>
      'Kräver Emby Premiere efter en 14-dagars gratis provperiod';

  @override
  String get adminEmbyBackupsHelp =>
      'Emby säkerhetskopierar via tillägget ”Backup & Restore”.';

  @override
  String get adminEmbyBackupsNoPlugin =>
      'Tillägget ”Backup & Restore” är inte installerat. Installera det från tilläggskatalogen för att säkerhetskopiera den här servern.';

  @override
  String get adminEmbyBackupNow => 'Säkerhetskopiera nu';

  @override
  String get adminEmbyFullBackup => 'Fullständig säkerhetskopiering';

  @override
  String get adminEmbyLightBackups => 'Säkerhetskopior av databasen';

  @override
  String adminEmbyBackupServerVersion(String version) {
    return 'Emby $version';
  }

  @override
  String adminEmbyRestoreConfirm(String name) {
    return 'Återställ $name? Den ersätter serverns bibliotek, inställningar, användare och lösenord, och servern stängs av när processen är klar. Du kan behöva starta om den själv.';
  }

  @override
  String get adminEmbyRestoreServerId => 'Återställ serverns ID';

  @override
  String get adminEmbyRestoreServerIdHelp =>
      'Stäng av den här funktionen när du återställer samma säkerhetskopia på fler än en server.';

  @override
  String get adminEmbyRestoreShuttingDown =>
      'Återställningen är klar och servern stängs av. Starta den igen om den inte startar om av sig själv.';

  @override
  String get adminHiddenRemotely =>
      'Dölj användaren på inloggningsskärmen vid fjärranslutning';

  @override
  String get adminHiddenFromUnusedDevices =>
      'Dölj användaren på inloggningsskärmen på enheter där användaren aldrig har loggat in';

  @override
  String get adminSimultaneousStreamLimitHelp =>
      'Begränsar hur många videoklipp den här användaren kan spela upp samtidigt.';

  @override
  String get adminUnlimited => 'Obegränsat';

  @override
  String get adminAutoRemoteQuality =>
      'Automatisk kvalitet vid fjärruppspelning (Mbit/s)';

  @override
  String get adminAutoRemoteQualityHelp =>
      'Används vid fjärruppspelning när spelaren är inställd på automatisk kvalitet. Lämna tomt för automatisk identifiering.';

  @override
  String get adminAllowCameraUpload => 'Tillåt uppladdning via kamera';

  @override
  String get adminAllowSubtitleDownloading =>
      'Tillåt nedladdning av undertexter';

  @override
  String get adminAllowMediaConversion => 'Tillåt mediekonvertering';

  @override
  String get adminAllowSyncTranscoding =>
      'Tillåt nedladdningar som kräver omkodning';

  @override
  String get adminAllowSharingPersonalItems =>
      'Tillåt delning av spellistor med andra användare';

  @override
  String get adminAllowPreferenceAccess =>
      'Tillåt användarna att ändra sitt eget lösenord och sin profilbild';

  @override
  String get adminTagMode => 'Taggläge';

  @override
  String get adminEmbyConnect => 'Emby Connect';

  @override
  String get adminEmbyConnectUser =>
      'Användarnamn eller e-postadress för Emby Connect';

  @override
  String get adminEmbyConnectHelp =>
      'Gör det möjligt för den här användaren att logga in från vilken Emby-app som helst utan att känna till serveradressen.';

  @override
  String get adminEmbyConnectLink => 'Koppla konto';

  @override
  String get adminEmbyConnectUnlink => 'Ta bort länken';

  @override
  String get adminEmbyConnectLinked => 'Kopplat till Emby Connect';

  @override
  String get adminEmbyConnectPending =>
      'Inbjudan har skickats. Länken aktiveras så snart de accepterar den.';

  @override
  String get adminEmbyConnectUnlinked =>
      'Länken till Emby Connect har tagits bort';

  @override
  String get adminEmbyConnectNotFound =>
      'Det finns inget Emby Connect-konto med det användarnamnet eller den e-postadressen.';

  @override
  String get adminLibImportPlaylists => 'Importera spellistfiler';

  @override
  String get adminLibExcludeFromSearch => 'Uteslut från den globala sökningen';

  @override
  String get adminLibForcedSubtitlesOnly =>
      'Ladda endast ner tvingade undertexter';

  @override
  String get adminLibImportCollections =>
      'Importera samlingar från metadata-nedladdare';

  @override
  String get adminLibThumbnailInterval =>
      'Intervall för förhandsgranskningsminiatyrer';

  @override
  String adminLibThumbnailEverySeconds(int count) {
    return 'Intervall: $count sekunder';
  }

  @override
  String get adminLibThumbnailAtChapters => 'Vid kapitelmarkeringarna';

  @override
  String get adminLibSaveThumbnailsWithMedia =>
      'Spara förhandsgranskningsminiatyrer i mediemappar';

  @override
  String get adminLibrarySectionMarkers => 'Inledningsmarkörer';

  @override
  String get adminLibIntroDetection => 'Upptäck intro';

  @override
  String get adminLibIntroDetectionDuringScan =>
      'Upptäck introer under genomsökningen av biblioteket';

  @override
  String get adminProviderEmbyGuide => 'Emby Guide Data';

  @override
  String get adminLiveTvEmbyGuideSelectLineup =>
      'Välj ett programutbud. Om inga visas, kontrollera postnumret. Programutbud kräver Emby Premiere.';

  @override
  String get adminLiveTvWakeServer => 'Väck servern för inspelningar';

  @override
  String get adminDrawerLiveTvChannels => 'Live-TV-kanaler';

  @override
  String get adminPageDescLiveTvChannels =>
      'Aktivera eller inaktivera kanaler och ändra deras ordning';

  @override
  String get adminLiveTvChannelsEmpty =>
      'Det finns inga kanaler ännu. De visas här så snart en tuner har konfigurerats och servern har importerat sina kanaler.';

  @override
  String get adminTranscodingHwaAdvanced => 'Avancerat';

  @override
  String get adminTranscodingHwaHelp =>
      'Med alternativet ”Avancerat” kan du välja och ordna hårdvarukodekerna.';

  @override
  String get adminTranscodingHwDecoders => 'Föredragna hårdvaruavkodare';

  @override
  String get adminTranscodingHwEncoders => 'Föredragna hårdvarukodare';

  @override
  String get adminTranscodingTempPathHelp =>
      'Var transkodaren sparar sina arbetsfiler. Lämna fältet tomt för att använda serverns datamapp.';

  @override
  String get adminTranscodingThrottleHelp =>
      'Saktar ner omkodningen när tillräckligt mycket har buffrats, för att minska CPU-användningen.';

  @override
  String get adminTranscodingDownmixHelp =>
      'Höjer volymen när ljudet nedmixas. 1 behåller den ursprungliga volymen.';

  @override
  String get adminTranscodingFontExtraction =>
      'Tillåt att inbäddade teckensnitt extraheras under uppspelning';

  @override
  String get adminTranscodingMaxResolution =>
      'Högsta upplösning vid transkodning';

  @override
  String get adminTranscodingMaxResolutionHelp =>
      'En gräns för varje omkodning, oavsett vilken kvalitet appen begär.';

  @override
  String get adminTranscodingToneMapSoftware =>
      'Tonmappning vid programvarubaserad omkodning';

  @override
  String get adminTranscodingToneMapHardware =>
      'Tonmappning vid hårdvarubaserad omkodning';

  @override
  String get adminTranscodingToneMapHelp =>
      'Förhindrar att HDR-video ser mörk och blek ut när den omkodas.';

  @override
  String get adminNetworkingLocalAddress => 'Lokal IP-adress';

  @override
  String get adminNetworkingLocalAddressHelp =>
      'Den lokala adress som servern uppger för appar. Lämna fältet tomt för automatisk identifiering.';

  @override
  String get adminNetworkingBehindProxy => 'HTTPS hanteras av en omvänd proxy';

  @override
  String get adminNetworkingExternalDomain => 'Extern domän';

  @override
  String get adminNetworkingExternalDomainHelp =>
      'En domän eller ett dynamiskt DNS-namn för fjärranslutningar, utan angivande av protokoll eller port. Ett anpassat certifikat kräver detta.';

  @override
  String get adminNetworkingUpnp => 'Aktivera automatisk portmappning';

  @override
  String get adminNetworkingUpnpHelp =>
      'Försöker koppla den offentliga porten till den lokala porten med hjälp av UPnP. Vissa routrar stöder inte detta.';

  @override
  String get adminNetworkingProxyHeaders =>
      'Läs proxy-rubrikerna för klientadresserna';

  @override
  String get adminNetworkingProxyHeadersHelp =>
      'Använder rubriker som X-Forwarded-For för att hitta varje klients adress. Aktivera endast denna funktion bakom en omvänd proxy.';

  @override
  String get adminNetworkingProxyHeadersRemote =>
      'Endast när de har fjärradresser';

  @override
  String get adminNetworkingIpv4Only =>
      'Använd IPv4 för utgående förfrågningar';

  @override
  String get adminNetworkingIpv4OnlyHelp =>
      'När metadataleverantörer och andra tjänster inte kan nås via IPv6.';

  @override
  String get adminOnePerLine => 'En per rad';

  @override
  String get adminStreamingStreamLimit =>
      'Maximalt antal samtidiga videoströmmar';

  @override
  String get adminStreamingStreamLimitHelp =>
      'Hur många videoklipp som kan spelas upp samtidigt på servern. 0 betyder att det inte finns någon begränsning.';

  @override
  String get adminSyncJobsConversions => 'Konverteringsjobb';

  @override
  String get adminSyncJobsDownloads => 'Nedladdningsjobb';

  @override
  String get adminSyncJobsEmpty => 'Inga jobb';

  @override
  String get adminSyncJobCancel => 'Avbryt jobbet';

  @override
  String adminSyncJobCancelConfirm(String name) {
    return 'Vill du avbryta jobbet $name och ta bort det från listan?';
  }

  @override
  String get adminSyncJobConverting => 'Konvertering';

  @override
  String get adminSyncJobReady => 'Redo för överföring';

  @override
  String get adminSyncJobTransferring => 'Överföring';

  @override
  String get adminSyncJobCompletedWithError => 'Slutfört med fel';

  @override
  String adminSyncJobItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count objekt',
      one: '1 objekt',
    );
    return '$_temp0';
  }

  @override
  String get adminDrawerDatabase => 'Databas';

  @override
  String get adminPageDescDatabase => 'Cache-storlek och underhåll';

  @override
  String get adminDatabaseWarning =>
      'Detta är avancerade inställningar. Låt dem vara på standardinställningarna om du inte har någon anledning att ändra dem.';

  @override
  String get adminDatabaseCacheSize => 'Databasens cacheminne (MB)';

  @override
  String get adminDatabaseCacheSizeHelp =>
      'Hur stor del av varje databasfil som servern lagrar i minnet. En högre värde kan göra servern snabbare. Träder i kraft efter en omstart.';

  @override
  String get adminDatabaseOptimize =>
      'Optimera databasen när servern stängs av';

  @override
  String get adminDatabaseOptimizeHelp =>
      'Vanligtvis händer ingenting, men då och då körs en analys som underlättar serverns sökningar. Avstängningen kan ta längre tid.';

  @override
  String get adminDatabaseAnalysisLimit => 'Högsta antal rader att analysera';

  @override
  String get adminDatabaseAnalysisLimitHelp =>
      'Ungefär hur många rader av varje index som optimeringssteget läser in. Fler rader ger bättre resultat men kan göra avstängningarna långsammare.';

  @override
  String get adminDatabaseVacuum =>
      'Utför vakuumering av databasen vid nästa start';

  @override
  String get adminDatabaseVacuumHelp =>
      'Återuppbygger databasfilen så att den tar upp så lite utrymme som möjligt, vilket kan förbättra prestandan. Servern kan inte användas medan processen pågår och ingen förloppsindikator visas, så stäng inte ner den med våld. Den stängs av automatiskt efter den här uppstarten.';

  @override
  String get adminDrawerCinemaIntros => 'Filmintroduktioner';

  @override
  String get adminPageDescCinemaIntros =>
      'Trailers och introklipp före uppspelning';

  @override
  String get adminCinemaIntrosPlayBefore => 'Spela upp intron innan';

  @override
  String get adminCinemaIntrosUpcoming =>
      'Ta med trailrar från nya och kommande filmer';

  @override
  String get adminCinemaIntrosOlder => 'Ta med trailrar från äldre filmer';

  @override
  String get adminCinemaIntrosLibrary =>
      'Ta med trailrar från filmer i mina bibliotek';

  @override
  String get adminCinemaIntrosLibraryHelp => 'Kräver lokala trailrar.';

  @override
  String get adminCinemaIntrosCount => 'Antal trailrar som ska spelas upp';

  @override
  String get adminCinemaIntrosParental => 'Smart föräldrakontroll';

  @override
  String get adminCinemaIntrosParentalHelp =>
      'Väljer bara trailrar med samma eller lägre åldersgräns än det du tittar på.';

  @override
  String get adminCinemaIntrosUnwatchedOnly =>
      'Spela endast upp inledningssekvenser före innehåll som inte har visats tidigare';

  @override
  String get adminCinemaIntrosSimilarOnly =>
      'Visa endast trailrar som liknar det som just nu visas';

  @override
  String get adminCinemaIntrosSimilarOnlyHelp =>
      'Baserat på gemensamma genrer, taggar, studior och så vidare.';

  @override
  String get adminCinemaIntrosCustom => 'Anpassade intron';

  @override
  String get adminCinemaIntrosCustomPath => 'Mapp för anpassade intron';

  @override
  String get adminCinemaIntrosCustomPathHelp =>
      'En mapp med videoklipp. Ett av dem väljs slumpmässigt och spelas upp efter trailrarna.';

  @override
  String get adminCinemaIntrosCodecPath => 'Mappen ”Codec intros”';

  @override
  String get adminCinemaIntrosCodecPathHelp =>
      'En mapp med videoklipp. Ett videoklipp vars filnamn stämmer överens med videokodeken, ljudkodeken, ljudprofilen eller en tagg spelas upp före huvudfilmen.';

  @override
  String get adminDrawerDlna => 'DLNA';

  @override
  String get adminPageDescDlna => 'Play To och DLNA-servern';

  @override
  String get adminDlnaPlayTo => 'Aktivera DLNA Play To';

  @override
  String get adminDlnaPlayToHelp =>
      'Emby kan upptäcka enheter i ditt nätverk och styra dem på distans.';

  @override
  String get adminDlnaServer => 'Aktivera DLNA-servern';

  @override
  String get adminDlnaServerHelp =>
      'Gör det möjligt för servern att strömma media till DLNA-enheter.';

  @override
  String get adminDlnaDefaultUser => 'Standardanvändare';

  @override
  String get adminDlnaDefaultUserHelp =>
      'Vilka bibliotek de anslutna enheterna ser. En enhetsprofil kan åsidosätta detta.';

  @override
  String get adminDlnaDebugLog => 'Aktivera DLNA-felsökningsloggning';

  @override
  String get adminDlnaDebugLogHelp =>
      'Skapar stora loggfiler. Aktivera endast funktionen vid felsökning.';

  @override
  String get adminDrawerCameraUpload => 'Kameraöverföring';

  @override
  String get adminPageDescCameraUpload =>
      'Var bilder från mobiltelefoner sparas';

  @override
  String get adminCameraUploadPath => 'Mapp för bilduppladdning';

  @override
  String get adminCameraUploadPathHelp =>
      'Lämna fältet tomt för att använda standardmappen. En anpassad mapp måste också läggas till som ett bibliotek.';

  @override
  String get adminCameraUploadSubfolders =>
      'Skapa en undermapp för varje enhet';

  @override
  String get adminDrawerConversions => 'Konverteringar';

  @override
  String get adminPageDescConversions =>
      'Konverterade mediefiler och nedladdningar';

  @override
  String get adminConversionsTempPath => 'Mapp för tillfälliga filer';

  @override
  String get adminConversionsTempPathHelp =>
      'Här sparas mediefilerna under konverteringen.';

  @override
  String get adminConversionsFullSpeed => 'Konvertera i full fart';

  @override
  String get adminConversionsFullSpeedHelp =>
      'Konverteringar körs som standard i långsam takt för att minska belastningen.';

  @override
  String get adminDrawerPremiere => 'Emby Premiere';

  @override
  String get adminPageDescPremiere => 'Licensstatus och nyckel';

  @override
  String get adminPremiereActive => 'Premiere är aktivt på den här servern.';

  @override
  String get adminPremiereInactive =>
      'Den här servern har ingen Premiere-nyckel.';

  @override
  String get adminPremiereKeyInvalid =>
      'En nyckel har angetts men är inte aktiv. Den kan vara felaktigt angiven eller ha gått ut.';

  @override
  String get adminPremiereCurrentKey => 'Aktuell nyckel';

  @override
  String get adminPremiereNewKey => 'Ny nyckel';

  @override
  String get adminPremiereNewKeyHint =>
      'Klistra in nyckeln från ditt e-postmeddelande från Emby Premiere.';

  @override
  String get adminPremiereSaveKey => 'Spara nyckeln';

  @override
  String get adminPremiereRemoveKey => 'Ta bort nyckel';

  @override
  String get adminPremiereKeyRejected =>
      'Emby sparade nyckeln men godkände den inte.';

  @override
  String get adminPremiereLoadFailed =>
      'Det gick inte att ladda statusen för Premiere';

  @override
  String get embyPremiereRequiredTitle => 'Emby Premiere krävs';

  @override
  String get embyPremiereRequiredBody =>
      'Detta kräver ett aktivt Emby Premiere-abonnemang på servern.';

  @override
  String get embyPremiereRequiredSaveBody =>
      'Detta kräver ett aktivt Emby Premiere-abonnemang. Emby sparar inställningen men använder den inte förrän Premiere är aktivt.';

  @override
  String get embyPremiereLearnMore => 'Läs mer';

  @override
  String get embyPremiereSaveAnyway => 'Spara ändå';

  @override
  String get embyPremiereEnterKey => 'Ange nyckeln';

  @override
  String get adminPremiereNote =>
      'Kräver Emby Premiere. Servern sparar denna inställning men använder den inte förrän Premiere är aktivt.';

  @override
  String adminExternalIdLabel(String name) {
    return '$name Id';
  }

  @override
  String get adminExternalIdTypePerson => 'Person';

  @override
  String get adminExternalIdTypeArtist => 'Artist';

  @override
  String get adminExternalIdTypeAlbumArtist => 'Albumartist';

  @override
  String get adminExternalIdTypeOtherArtist => 'Andra artister';

  @override
  String get adminExternalIdTypeReleaseGroup => 'Utgivningsgrupp';

  @override
  String get adminExternalIdTypeBook => 'Bok';

  @override
  String get adminPlaybackHwAccelWarning =>
      'Hårdvaruacceleration kan vara instabil på vissa system. Se till att operativsystemet och grafikkortsdrivrutinerna är uppdaterade, och ställ in detta till ”Ingen” om videon slutar spelas upp.';

  @override
  String get adminLibMetadataChangeHelp =>
      'Ändringar av metadatainställningarna gäller för nytt innehåll. För att uppdatera befintligt innehåll kan du uppdatera det från dess detaljsida eller uppdatera biblioteket.';

  @override
  String get adminLibFetcherSettings => 'Inställningar för metadatahämtning';

  @override
  String adminLibImageOptionsTitle(String type) {
    return 'Bildinställningar för $type';
  }

  @override
  String get adminLibFetchImages => 'Hämta bilder';

  @override
  String get adminLibMaxBackdrops => 'Högsta antal bakgrundsbilder per objekt';

  @override
  String get adminLibMinBackdropWidth =>
      'Minsta bredd för nedladdad bakgrundsbild';

  @override
  String get adminImageTypeArt => 'Clearart';

  @override
  String get adminImageTypeBox => 'Förpackning';

  @override
  String get adminImageTypeBoxRear => 'Förpackning (baksida)';

  @override
  String get adminImageTypeDisc => 'Skiva';

  @override
  String get adminImageTypeMenu => 'Meny';

  @override
  String get adminActivityMediaDetails => 'Medieuppgifter';

  @override
  String get adminNetworkingOtherPublishedUriHint =>
      't.ex. 192.168.1.0/24=http://192.168.1.5:8096';

  @override
  String get adminMetadataFieldOriginalLanguage => 'Originalspråk';

  @override
  String get adminMetadataFieldDateAdded => 'Datum för tillägg';

  @override
  String get adminMetadataFieldArtists => 'Artister';

  @override
  String get adminMetadataFieldAlbumArtists => 'Albumartister';

  @override
  String get adminMetadataFieldAlbum => 'Album';

  @override
  String get adminMetadataFieldSeriesName => 'Seriens namn';

  @override
  String get adminMetadataFieldEpisodeNumber => 'Avsnittsnummer';

  @override
  String get adminMetadataFieldSeasonNumber => 'Säsongsnummer';

  @override
  String get adminMetadataFieldTrackNumber => 'Spårnummer';

  @override
  String get adminMetadataFieldDiscNumber => 'Skivnummer';

  @override
  String get adminMetadataFieldAirTime => 'Sändningstid';

  @override
  String get adminMetadataFieldRuntime => 'Speltid i minuter';

  @override
  String get adminMetadataFieldPlaceOfBirth => 'Födelseort';

  @override
  String get adminMetadataFieldBirthDate => 'Födelsedatum';

  @override
  String get adminMetadataFieldBirthYear => 'Födelseår';

  @override
  String get adminMetadataFieldDeathDate => 'Dödsdatum';

  @override
  String get adminMetadataFieldAspectRatio => 'Ursprungligt bildförhållande';

  @override
  String get adminMetadataFieldAirsBeforeSeason => 'Sänds före säsongen';

  @override
  String get adminMetadataFieldAirsAfterSeason => 'Sänds efter säsongen';

  @override
  String get adminMetadataFieldAirsBeforeEpisode => 'Sänds före avsnittet';

  @override
  String get adminMetadataNamesHelp => 'Avskilj flera namn med semikolon.';

  @override
  String get adminMetadataSectionRatings => 'Betyg';

  @override
  String get adminMetadataItemLocked =>
      'Metadata för denna post är låsta. Lås upp dem innan du identifierar posten.';

  @override
  String get adminMetadataNameOrIdRequired =>
      'Ange ett namn eller ett externt ID.';

  @override
  String get adminLibMetadataReaders => 'Metadataläsare';

  @override
  String adminLibSimilarProvidersFor(String type) {
    return 'Källor till förslag på liknande objekt: $type';
  }

  @override
  String get adminLibMediaSegmentProviders => 'Källor för mediesegment';

  @override
  String get adminLibEnableLibrary => 'Aktivera biblioteket';

  @override
  String get adminLibEnableLibraryHelp =>
      'Om du inaktiverar biblioteket döljs det från alla användarvyer.';

  @override
  String get adminLibSaveLyricsWithMedia => 'Spara låttexter i mediemappar';

  @override
  String get adminLibUseCustomTagDelimiters => 'Använd anpassad taggavgränsare';

  @override
  String get adminLibCustomTagDelimiters => 'Anpassad taggavgränsare';

  @override
  String get adminLibCustomTagDelimitersHelp =>
      'Tecken som ska betraktas som avgränsare mellan taggar.';

  @override
  String get adminLibDelimiterWhitelist => 'Vitlista för avgränsningstecken';

  @override
  String get adminLibDelimiterWhitelistHelp =>
      'Objekt som ska uteslutas vid taggdelning, ett per rad.';

  @override
  String get adminLibDownloadLanguages => 'Språk för nedladdning';

  @override
  String get adminLibraryFolderRequired =>
      'Lägg till minst en mapp i det här biblioteket.';

  @override
  String get adminRenameLibraryWarning =>
      'Om du byter namn på ett bibliotek går all dess metadata förlorad. Var försiktig.';

  @override
  String adminDeleteLibraryConfirm(String name) {
    return 'Ta bort biblioteket \"$name\"? Filerna på disken raderas inte.';
  }

  @override
  String get adminDeleteLibraryLocations =>
      'Följande sökvägar tas bort från biblioteket:';

  @override
  String get adminRefreshMode => 'Uppdateringsläge';

  @override
  String get adminRefreshModeScan => 'Sök efter nya och uppdaterade filer';

  @override
  String get adminRefreshModeMissing => 'Sök efter saknade metadata';

  @override
  String get adminReplaceTrickplayImages =>
      'Ersätt befintliga bilder i trickplay-sekvenserna';

  @override
  String get adminRefreshDialogHelp =>
      'Metadata uppdateras utifrån de inställningar och internettjänster som är aktiverade i kontrollpanelen.';

  @override
  String adminActivityCount(String shown, String total) {
    return '$shown av $total';
  }

  @override
  String get adminLiveTvTabSources => 'Tv-mottagare och programguide';

  @override
  String get adminLiveTvTabRecordings => 'Inspelningar';

  @override
  String get adminLiveTvAddTuner => 'Lägg till tv-mottagare';

  @override
  String get adminLiveTvEditTuner => 'Redigera tv-mottagare';

  @override
  String get adminLiveTvTunerType => 'Typ av tv-mottagare';

  @override
  String get adminLiveTvDetectDevices => 'Hitta mina enheter';

  @override
  String get adminLiveTvNoNewDevices => 'Inga nya enheter hittades';

  @override
  String get adminLiveTvDrmNote => 'Kanaler med DRM importeras inte.';

  @override
  String get adminLiveTvTunerSaved => 'Tv-mottagaren har sparats';

  @override
  String get adminLiveTvDeleteTuner => 'Ta bort tv-mottagare';

  @override
  String get adminLiveTvDeleteTunerConfirm =>
      'Vill du ta bort den här tv-mottagaren?';

  @override
  String get adminLiveTvDeleteProvider => 'Ta bort leverantör av programguide';

  @override
  String get adminLiveTvDeleteProviderConfirm =>
      'Vill du ta bort den här leverantören av programguiden?';

  @override
  String get adminLiveTvProviderSaved =>
      'Leverantören av programguiden har sparats';

  @override
  String get adminLiveTvAddProvider => 'Lägg till leverantör';

  @override
  String get adminLiveTvRefreshGuide => 'Uppdatera guidens data';

  @override
  String get adminLiveTvMapChannels => 'Koppla kanaler';

  @override
  String get adminLiveTvNoTunerChannels => 'Inga kanaler hittades';

  @override
  String get adminLiveTvXmltvPathHelp =>
      'En sökväg eller URL till en XMLTV-fil. Servern läser filen och kontrollerar om det finns uppdateringar. Det är du som ansvarar för att skapa och uppdatera filen.';

  @override
  String adminLiveTvSdCreateAccount(String url) {
    return 'Skapa ett konto på $url';
  }

  @override
  String get adminLiveTvSdSignIn => 'Logga in';

  @override
  String get adminLiveTvSdLineup => 'Kanalutbud';

  @override
  String get adminLiveTvSdSelectLineup =>
      'Välj ett programutbud. Om inga alternativ visas, kontrollera ditt användarnamn, lösenord och postnummer.';

  @override
  String get adminLiveTvGuideDays =>
      'Antal dagar med guidedata som ska laddas ner';

  @override
  String get adminLiveTvGuideDaysHelp =>
      'Ju fler dagar du väljer, desto längre fram i tiden kan du planera och se fler program, men nedladdningen tar längre tid. Funktionen ”Automatisk” väljer ett värde utifrån antalet kanaler.';

  @override
  String get adminLiveTvRecordingPath => 'Standardsökväg för inspelningar';

  @override
  String get adminLiveTvRecordingPathHelp =>
      'Där inspelningarna sparas. Om fältet är tomt används serverns programdatamapp.';

  @override
  String get adminLiveTvStartWhenPossible => 'Starta om möjligt';

  @override
  String get adminLiveTvStopWhenPossible => 'Stoppa om möjligt';

  @override
  String get adminLiveTvMinutesBefore => 'minuter före';

  @override
  String get adminLiveTvMinutesAfter => 'minuter efter';

  @override
  String get adminLiveTvSectionGuide => 'Programguidedata';

  @override
  String get adminLiveTvSectionDefaultRecording =>
      'Standardinställningar för inspelning';

  @override
  String get adminLiveTvSectionMetadata => 'Metadata för inspelningar';

  @override
  String adminUserLastActivity(String time) {
    return 'Senaste aktivitet $time';
  }

  @override
  String get adminCurrentPassword => 'Nuvarande lösenord';

  @override
  String get adminChannelAccess => 'Kanalåtkomst';

  @override
  String get adminDeviceAccess => 'Enhetsåtkomst';

  @override
  String get adminDeleteFromAllLibraries => 'Alla bibliotek';

  @override
  String get adminUserDisabledBanner =>
      'Den här användaren är inaktiverad. Avmarkera alternativet ”Inaktiverad” under ”Behörigheter” för att låta användaren logga in igen.';

  @override
  String get adminNewPasswordEmpty => 'Det nya lösenordet får inte vara tomt';

  @override
  String get adminScheduleStartBeforeEnd =>
      'Starttiden måste ligga före sluttiden';

  @override
  String get adminDashboardAlerts => 'Varningar';

  @override
  String get adminSessionGoHome => 'Gå till startskärmen';

  @override
  String get adminPlayMethodRemux => 'Remuxning';

  @override
  String get adminPlayMethodDirectStream => 'Direktströmning';

  @override
  String get adminPlayMethodDirectPlay => 'Direktuppspelning';

  @override
  String get adminLogLevelTrace => 'Spår';

  @override
  String get adminLogLevelDebug => 'Felsökning';

  @override
  String get adminLogLevelInformation => 'Information';

  @override
  String get adminLogLevelWarning => 'Varning';

  @override
  String get adminLogLevelError => 'Fel';

  @override
  String get adminLogLevelCritical => 'Kritisk';

  @override
  String get adminLogLevelNone => 'Ingen';

  @override
  String get adminActivityAllUsers => 'Alla användare';

  @override
  String adminTaskLastRan(String time, String duration) {
    return 'Senaste körning: $time. Tidsåtgång: $duration.';
  }

  @override
  String get adminTaskResultFailed => 'Misslyckades';

  @override
  String get adminTaskResultCancelled => 'Avbruten';

  @override
  String get adminTaskResultAborted =>
      'Avbrutet på grund av att servern stängdes av';

  @override
  String adminDurationSecondsShort(String seconds) {
    return '$seconds s';
  }

  @override
  String get adminDeleteTaskTrigger => 'Ta bort utlösare för uppgift';

  @override
  String get adminDeleteTaskTriggerConfirm =>
      'Är du säker på att du vill ta bort den här uppgiftsutlösaren?';

  @override
  String adminTaskTriggerEveryMinutes(String minutes) {
    return 'Intervall: $minutes minuter';
  }

  @override
  String adminTaskTriggerEveryHours(String hours) {
    return 'Intervall: $hours timmar';
  }

  @override
  String adminTaskMinutesValue(String minutes) {
    return '$minutes minuter';
  }

  @override
  String adminTaskHoursValue(String hours) {
    return '$hours timmar';
  }

  @override
  String get adminTimeLimitHours => 'Tidsgräns (timmar)';

  @override
  String get adminTranscodingDecodingFor => 'Aktivera hårdvaruavkodning för';

  @override
  String get adminTranscodingThreadCountHelp =>
      'Det maximala antalet trådar som en omkodning kan använda. Färre trådar minskar CPU-användningen men kan göra uppspelningen för långsam för att fungera smidigt.';

  @override
  String get adminTranscodingThreadMax => 'Max';

  @override
  String get adminTranscodingFfmpegPath => 'FFmpeg-sökväg';

  @override
  String get adminTranscodingFfmpegPathHelp =>
      'Den version av FFmpeg som servern kör. Den konfigureras på servern, inte här.';

  @override
  String get adminTranscodingAudioSeek => 'Hantering av ljud vid spolning';

  @override
  String get adminTranscodingAudioSeekHelp =>
      'Hur servern hanterar ljudet när du hoppar framåt eller bakåt i en HLS-ström.';

  @override
  String get adminTranscodingTrimCopiedAudio => 'Trimma det kopierade ljudet';

  @override
  String get adminTranscodingTranscodeAudio => 'Omkoda ljud';

  @override
  String get adminResumeMinAudiobookMinutes =>
      'Minsta uppspelade tid för att återuppta en ljudbok (minuter)';

  @override
  String get adminResumeMinAudiobookHelp =>
      'Ljudböcker som avbröts före denna tidpunkt räknas som ospelade.';

  @override
  String get adminResumeAudiobookRemaining =>
      'Minsta återstående tid för att återuppta en ljudbok (minuter)';

  @override
  String get adminResumeAudiobookRemainingHelp =>
      'Ljudböcker som avbryts när det återstår färre minuter än detta räknas som spelade.';

  @override
  String get adminBrandingSplashSection => 'Startskärm';

  @override
  String get adminBrandingSectionWebClient => 'Webbklient';

  @override
  String get adminBrandingSplashSizeHint =>
      'Anpassade bilder ska ha bildförhållandet 16:9 och en minsta storlek på 1920x1080.';

  @override
  String get adminNetworkingSectionServerAddress =>
      'Inställningar för serveradress';

  @override
  String get adminNetworkingSectionHttps => 'HTTPS-inställningar';

  @override
  String get adminNetworkingSectionRemoteAccess =>
      'Inställningar för fjärråtkomst';

  @override
  String get adminNetworkingSectionIpProtocols => 'IP-protokoll';

  @override
  String get adminNetworkingSectionDiscovery => 'Nätverksupptäckt';

  @override
  String get adminNetworkingSectionFirewall =>
      'Brandväggs- och proxyinställningar';

  @override
  String get adminNetworkingLocalHttpPort => 'Lokalt HTTP-portnummer';

  @override
  String get adminNetworkingLocalHttpPortHelp =>
      'TCP-portnumret för HTTP-servern.';

  @override
  String get adminNetworkingEnableHttpsHelp =>
      'Lyssna på HTTPS-porten. Ett giltigt certifikat måste också konfigureras för att detta ska träda i kraft.';

  @override
  String get adminNetworkingLocalHttpsPort => 'Lokalt HTTPS-portnummer';

  @override
  String get adminNetworkingLocalHttpsPortHelp =>
      'TCP-portnumret för HTTPS-servern.';

  @override
  String get adminNetworkingBaseUrlHelp =>
      'Lägger till en underkatalog i serverns URL, till exempel https://example.com/jellyfin.';

  @override
  String get adminNetworkingBindAddress =>
      'Koppla till en lokal nätverksadress';

  @override
  String get adminNetworkingBindAddressHelp =>
      'Åsidosätter HTTP-serverns lokala IP-adress. Lämna fältet tomt för att binda till alla adresser. En ändring kräver omstart.';

  @override
  String get adminNetworkingLanNetworksHelp =>
      'IP-adresser eller IP-/nätmaskposter för nätverk som betraktas som lokala när det gäller bandbredds- och fjärråtkomstbegränsningar. Lämna fältet tomt för att betrakta alla RFC1918-adresser som lokala.';

  @override
  String get adminNetworkingKnownProxiesHelp =>
      'IP-adresser eller värdnamn för proxyservrarna som ligger framför denna server. Krävs för att kunna läsa X-Forwarded-For-rubriker. En ändring kräver omstart.';

  @override
  String get adminNetworkingCustomCertPath =>
      'Anpassad sökväg till SSL-certifikat';

  @override
  String get adminNetworkingCertPathHelp =>
      'Sökväg till en PKCS #12-fil med ett certifikat och en privat nyckel, för TLS på en anpassad domän.';

  @override
  String get adminNetworkingCertPasswordHelp =>
      'Ange lösenordet om ditt certifikat kräver ett sådant.';

  @override
  String get adminNetworkingAllowRemote =>
      'Tillåt fjärranslutningar till denna server';

  @override
  String get adminNetworkingAllowRemoteHelp =>
      'När funktionen är avstängd blockeras alla fjärranslutningar.';

  @override
  String get adminNetworkingRemoteIpFilterHelp =>
      'IP-adresser eller IP-/nätmaskposter för fjärrnätverk. Lämna fältet tomt för att tillåta alla fjärradresser.';

  @override
  String get adminNetworkingRemoteIpFilterMode =>
      'Filterläge för fjärr-IP-adresser';

  @override
  String get adminNetworkingPublicHttpPortHelp =>
      'Den offentliga porten är kopplad till den lokala HTTP-porten.';

  @override
  String get adminNetworkingPublicHttpsPortHelp =>
      'Den offentliga porten är kopplad till den lokala HTTPS-porten.';

  @override
  String get adminNetworkingAutoDiscoveryLabel =>
      'Aktivera automatisk upptäckt';

  @override
  String get adminNetworkingAutoDiscoveryHelp =>
      'Låter apparna hitta den här servern på UDP-port 7359.';

  @override
  String get adminNetworkingSamePublishedUri =>
      'Använd samma publicerade server-URI för både intern och extern åtkomst';

  @override
  String get adminNetworkingPublishedUri => 'Publicerad server-URI';

  @override
  String get adminNetworkingPublishedUriHelp =>
      'Åsidosätter den URI som servern skickar ut, beroende på gränssnittet eller klientens IP-adress.';

  @override
  String get adminNetworkingInternalUri => 'Intern URI';

  @override
  String get adminNetworkingInternalUriHelp =>
      'Publicerad server-URI för intern åtkomst.';

  @override
  String get adminNetworkingExternalUri => 'Extern URI';

  @override
  String get adminNetworkingExternalUriHelp =>
      'Publicerad server-URI för extern åtkomst.';

  @override
  String get adminNetworkingOtherPublishedUris => 'Andra publicerade URI:er';

  @override
  String get adminNetworkingOtherPublishedUrisHelp =>
      'URI:er för ett subnät eller gränssnitt, skrivna i formatet subnät=URI.';

  @override
  String get adminBackupsHelp =>
      'Skapa och återställ ögonblicksbilder av din server. De kan omfatta databasen, metadata, undertexter och trickplay-bilder.';

  @override
  String get adminBackupDisclaimer =>
      'Beroende på hur stort ditt bibliotek är kan säkerhetskopieringen ta en stund.';

  @override
  String get adminBackupTasksWarningTitle => 'Schemalagda uppgifter körs';

  @override
  String get adminBackupTasksWarning =>
      'Avbryt dessa uppgifter eller vänta tills de är klara innan du skapar en säkerhetskopia.';

  @override
  String get adminBackupArchiveNotFound =>
      'Servern kunde inte hitta detta säkerhetskopieringsarkiv.';

  @override
  String get adminRestoreInProgress => 'Återställning pågår';

  @override
  String get adminRestoreWaitingForServer =>
      'Väntar på att servern ska komma igång igen.';

  @override
  String get adminRestoreSucceeded => 'Återställningen är klar';

  @override
  String get adminLogWatch => 'Titta';

  @override
  String get adminLogStopWatching => 'Sluta följa loggen';

  @override
  String get adminPluginInstallConfirmTitle =>
      'Bekräfta installationen av tillägget';

  @override
  String get adminPluginInstallDisclaimer =>
      'Att installera ett plugin från tredje part medför risker. Det kan innehålla instabil eller skadlig kod och kan ändras när som helst. Installera endast plugins från utvecklare du litar på, och se till att du vet vad de kan göra, till exempel att göra förfrågningar till externa tjänster, bromsa bibliotekssökningar eller lägga till bakgrundsprocesser.';

  @override
  String get adminGroupOverview => 'Översikt';

  @override
  String get adminGroupLibrary => 'Bibliotek';

  @override
  String get adminGroupPlayback => 'Uppspelning';

  @override
  String get adminGroupPeople => 'Personer';

  @override
  String get adminGroupSystem => 'System';

  @override
  String get adminAreasLabel => 'Administratörsområden';

  @override
  String get adminPagesLabel => 'Sidor';

  @override
  String get adminPageDescDashboard =>
      'Serverns status, sessioner och senaste aktivitet';

  @override
  String get adminPageDescAnalytics =>
      'Bibliotekens storlek, kodekar och format';

  @override
  String get adminPageDescActivity => 'Allt som hände på servern';

  @override
  String get adminPageDescTasks =>
      'Skanningar, rensningar och vad som utlöser dem';

  @override
  String get adminPageDescLibraries =>
      'Mappar, skannrar och verktyg för hämtning av metadata';

  @override
  String get adminPageDescDisplay => 'Hur biblioteken visas för användarna';

  @override
  String get adminPageDescMetadata =>
      'Standardinställningar för språk, land och bilder';

  @override
  String get adminPageDescNfo => 'Läsa och spara NFO-filer i Kodi';

  @override
  String get adminPageDescLiveTv =>
      'Tuners, programinformation och inspelningar';

  @override
  String get adminPageDescTranscoding =>
      'Hårdvaruacceleration, kodare, tonmappning';

  @override
  String get adminPageDescResume =>
      'När objekt räknas som påbörjade eller spelade';

  @override
  String get adminPageDescStreaming =>
      'Begränsning av bithastigheten vid fjärranslutning';

  @override
  String get adminPageDescTrickplay => 'Förhandsvisningsbilder vid spolning';

  @override
  String get adminPageDescUsers => 'Konton, åtkomst och föräldrakontroll';

  @override
  String get adminPageDescDevices => 'Inloggade enheter och deras namn';

  @override
  String get adminPageDescApiKeys => 'Nycklar för appar och skript';

  @override
  String get adminPageDescSettings => 'Servernamn, språk, sökvägar, prestanda';

  @override
  String get adminPageDescBranding =>
      'Inloggningsmeddelande, anpassad CSS, startskärm';

  @override
  String get adminPageDescNetworking => 'Portar, HTTPS, LAN och fjärråtkomst';

  @override
  String get adminPageDescPlugins => 'Installerade tillägg och katalogen';

  @override
  String get adminPageDescRepositories => 'Källor för tillägg';

  @override
  String get adminPageDescBackups =>
      'Skapa och återställ säkerhetskopior av servern';

  @override
  String get adminPageDescLogs => 'Serverloggfiler';

  @override
  String adminSearchSettingsHint(int count) {
    return 'Sök $count inställningar';
  }

  @override
  String get adminSearchNoResults => 'Inga inställningar stämmer överens';

  @override
  String get adminSearchClear => 'Rensa sökningen';

  @override
  String get adminUnsavedChanges => 'Osparade ändringar';

  @override
  String get adminDiscard => 'Förkasta';

  @override
  String get adminLeaveTitle => 'Vill du förkasta de osparade ändringarna?';

  @override
  String get adminLeaveMessage =>
      'Ändringarna på den här sidan har inte sparats än.';

  @override
  String get adminKeepEditing => 'Fortsätt redigera';

  @override
  String get adminDashboardLoadFailed =>
      'Det gick inte att läsa in kontrollpanelen';

  @override
  String get adminMediaOverview => 'Medieöversikt';

  @override
  String get adminMediaTotalsError =>
      'Det gick inte att läsa in totalsiffrorna för serverns medieinnehåll.';

  @override
  String get adminMediaOverviewSubtitle =>
      'Här ser du hur mycket innehåll som finns på servern.';

  @override
  String adminPluginUpdatesAvailable(int count) {
    return 'Tillgängliga tilläggsuppdateringar: $count';
  }

  @override
  String adminPluginsRequiringRestart(int count) {
    return 'Tillägg som kräver omstart: $count';
  }

  @override
  String adminFailedScheduledTasks(int count) {
    return 'Misslyckade schemalagda uppgifter: $count';
  }

  @override
  String get analyticsMediaDistribution => 'Fördelning av medieinnehåll';

  @override
  String get analyticsVideoCodecs => 'Videokodekar';

  @override
  String get analyticsAudioCodecs => 'Ljudkodekar';

  @override
  String get analyticsContainers => 'Behållare';

  @override
  String get analyticsTopGenres => 'Toppgenrer';

  @override
  String get analyticsReleaseYears => 'Utgivningsår';

  @override
  String get analyticsContentRatings => 'Innehållsklassificeringar';

  @override
  String get analyticsRuntimeBuckets => 'Speltidsintervall';

  @override
  String get analyticsFileFormats => 'Filformat';

  @override
  String get analyticsNoData => 'Ingen data tillgänglig.';

  @override
  String get adminServerInfo => 'Serverinfo';

  @override
  String get adminRestartPending => 'Omstart väntar';

  @override
  String get adminServerPaths => 'Sökvägar på servern';

  @override
  String get adminServerActions => 'Serveråtgärder';

  @override
  String get adminRestartServer => 'Starta om servern';

  @override
  String get adminShutdownServer => 'Stäng av servern';

  @override
  String get adminLibraryScanStarted => 'Biblioteksskanning startade';

  @override
  String errorGeneric(String error) {
    return 'Fel: $error';
  }

  @override
  String get adminServerRebootInProgress => 'Serverns omstart pågår';

  @override
  String get adminServerRebootMessage =>
      'Serverns omstart pågår, starta om Moonfin';

  @override
  String get adminActiveSessions => 'Aktiva sessioner';

  @override
  String get adminSessionsLoadFailed => 'Det gick inte att läsa in sessioner';

  @override
  String get adminNoActiveSessions => 'Inga aktiva sessioner';

  @override
  String get adminRecentActivity => 'Senaste aktivitet';

  @override
  String get adminNoRecentActivity => 'Ingen aktivitet på sistone';

  @override
  String adminCommandFailed(String error) {
    return 'Kommandot misslyckades: $error';
  }

  @override
  String get adminSendMessage => 'Skicka meddelande';

  @override
  String get adminMessageTextHint => 'Meddelandetext';

  @override
  String get adminSetVolume => 'Ställ in volym';

  @override
  String get sessionPrev => 'Föregående';

  @override
  String get sessionRewind => 'Spola tillbaka';

  @override
  String get sessionForward => 'Spola framåt';

  @override
  String get sessionNext => 'Nästa';

  @override
  String get sessionVolumeDown => 'Vol –';

  @override
  String get sessionVolumeUp => 'Vol +';

  @override
  String get uhd4k => '4K';

  @override
  String get nowPlaying => 'Spelar nu';

  @override
  String get volume => 'Volym';

  @override
  String get actions => 'Åtgärder';

  @override
  String get videoCodec => 'Videocodec';

  @override
  String get audioCodec => 'Ljudcodec';

  @override
  String get hwAccel => 'Hårdvaruacceleration';

  @override
  String get completion => 'Uppspelad andel';

  @override
  String get adminClearDates => 'Rensa datum';

  @override
  String get adminActivitySeverityAll => 'Alla allvarlighetsgrader';

  @override
  String get adminActivityDateRange => 'Datumintervall';

  @override
  String adminActivityLoadFailed(String error) {
    return 'Kunde inte läsa in aktivitetsloggen: $error';
  }

  @override
  String get adminNoActivityEntries => 'Inga aktivitetsposter';

  @override
  String get adminEditDeviceName => 'Redigera enhetsnamn';

  @override
  String get adminCustomName => 'Anpassat namn';

  @override
  String get adminDeviceNameUpdated => 'Enhetsnamnet har uppdaterats';

  @override
  String adminDeviceUpdateFailed(String error) {
    return 'Kunde inte uppdatera enheten: $error';
  }

  @override
  String get adminDeleteDevice => 'Ta bort enhet';

  @override
  String get adminDeviceDeleted => 'Enheten har tagits bort';

  @override
  String adminDeviceDeleteFailed(String error) {
    return 'Kunde inte ta bort enheten: $error';
  }

  @override
  String adminRemoveDeviceConfirm(String name) {
    return 'Ta bort enheten \"$name\"? Användaren måste logga in igen på den här enheten.';
  }

  @override
  String get adminDeleteAllDevices => 'Ta bort alla enheter';

  @override
  String adminDeleteAllDevicesConfirm(int count) {
    return 'Ta bort $count enheter? Berörda användare måste logga in igen. Din nuvarande enhet påverkas inte.';
  }

  @override
  String get adminDevicesDeletedAll => 'Enheterna har tagits bort';

  @override
  String adminDevicesDeletedPartial(int count) {
    return 'Några enheter togs bort. Antal som inte kunde tas bort: $count.';
  }

  @override
  String get adminDevicesLoadFailed => 'Det gick inte att läsa in enheter';

  @override
  String get adminSearchDevices => 'Sök enheter';

  @override
  String get adminThisDevice => 'Denna enhet';

  @override
  String get adminEditName => 'Redigera namn';

  @override
  String get adminLibrariesLoadFailed => 'Det gick inte att läsa in bibliotek';

  @override
  String get adminNoLibraries => 'Inga bibliotek har konfigurerats';

  @override
  String get adminScanAllLibraries => 'Skanna alla bibliotek';

  @override
  String get adminAddLibrary => 'Lägg till bibliotek';

  @override
  String adminScanFailed(String error) {
    return 'Kunde inte starta genomsökningen: $error';
  }

  @override
  String get adminRenameLibrary => 'Byt namn på bibliotek';

  @override
  String get adminNewName => 'Nytt namn';

  @override
  String adminLibraryRenamed(String name) {
    return 'Biblioteket har bytt namn till \"$name\"';
  }

  @override
  String adminRenameFailed(String error) {
    return 'Kunde inte byta namn: $error';
  }

  @override
  String get adminDeleteLibrary => 'Ta bort bibliotek';

  @override
  String adminLibraryDeleted(String name) {
    return 'Biblioteket \"$name\" har tagits bort';
  }

  @override
  String adminLibraryDeleteFailed(String error) {
    return 'Kunde inte ta bort biblioteket: $error';
  }

  @override
  String adminAddPathFailed(String error) {
    return 'Kunde inte lägga till sökvägen: $error';
  }

  @override
  String get adminRemovePath => 'Ta bort sökväg';

  @override
  String adminRemovePathConfirm(String path) {
    return 'Ta bort \"$path\" från det här biblioteket?';
  }

  @override
  String adminRemovePathFailed(String error) {
    return 'Kunde inte ta bort sökvägen: $error';
  }

  @override
  String get adminLibraryLoadFailed => 'Det gick inte att läsa in biblioteket';

  @override
  String get adminNoMediaPaths => 'Inga sökvägar till medier har angetts';

  @override
  String get adminAddPath => 'Lägg till sökväg';

  @override
  String get adminBrowseFilesystem => 'Bläddra i serverns filsystem:';

  @override
  String get adminPreferredMetadataLanguage => 'Önskat metadataspråk';

  @override
  String get adminMetadataLanguageHint => 'till exempel sv, de, fr';

  @override
  String get adminMetadataCountryCode => 'Landskod för metadata';

  @override
  String get adminMetadataCountryHint => 'till exempel SE, FI, US';

  @override
  String get adminLibraryTabPaths => 'Sökvägar';

  @override
  String get adminLibraryTabOptions => 'Alternativ';

  @override
  String get adminLibraryTabDownloaders => 'Nedladdare';

  @override
  String get adminLibMetadataSavers => 'Metadatasparare';

  @override
  String get adminLibSubtitleDownloaders => 'Undertextnedladdare';

  @override
  String get adminLibLyricDownloaders => 'Låttextnedladdare';

  @override
  String adminLibMetadataDownloadersFor(String type) {
    return 'Metadatanedladdare: $type';
  }

  @override
  String adminLibImageFetchersFor(String type) {
    return 'Bildhämtare: $type';
  }

  @override
  String get adminLibNoDownloaders =>
      'Servern erbjuder inga nedladdare för den här bibliotekstypen.';

  @override
  String get adminLibrarySectionGeneral => 'Allmänt';

  @override
  String get adminLibrarySectionMetadata => 'Metadata';

  @override
  String get adminLibrarySectionEmbedded => 'Inbäddad information';

  @override
  String get adminLibrarySectionSubtitles => 'Undertexter';

  @override
  String get adminLibrarySectionImages => 'Bilder';

  @override
  String get adminLibrarySectionSeries => 'Serier';

  @override
  String get adminLibrarySectionMusic => 'Musik';

  @override
  String get adminLibrarySectionMovies => 'Filmer';

  @override
  String get adminLibRealtimeMonitor => 'Aktivera realtidsövervakning';

  @override
  String get adminLibRealtimeMonitorHint =>
      'Upptäck filändringar och behandla dem automatiskt.';

  @override
  String get adminLibEnablePhotos => 'Visa foton';

  @override
  String get adminLibSaveLocalMetadata => 'Spara omslagsbilder i mediemapparna';

  @override
  String get adminLibRefreshInterval => 'Automatisk uppdatering av metadata';

  @override
  String get adminLibRefreshNever => 'Aldrig';

  @override
  String get adminLibDefault => 'Standard';

  @override
  String get adminLibDisplayTitle => 'Visning';

  @override
  String get adminLibDisplaySection => 'Biblioteksvisning';

  @override
  String get adminLibFolderView => 'Visa en mappvy för vanliga mediemappar';

  @override
  String get adminLibSpecialsInSeasons =>
      'Visa specialavsnitt i den säsong de sändes';

  @override
  String get adminLibGroupMovies => 'Gruppera filmer i samlingar';

  @override
  String get adminLibGroupShows => 'Gruppera serier i samlingar';

  @override
  String get adminLibExternalSuggestions =>
      'Visa externt innehåll bland förslagen';

  @override
  String get adminLibDateAddedSection => 'Beteende för tillagt datum';

  @override
  String get adminLibDateAddedLabel => 'Hämta tillagt datum från';

  @override
  String get adminLibDateAddedImport =>
      'Datum då filen skannades in i biblioteket';

  @override
  String get adminLibDateAddedFile => 'Datum då filen skapades';

  @override
  String get adminLibMetadataTitle => 'Metadata och bilder';

  @override
  String get adminLibMetadataLangSection => 'Föredraget metadataspråk';

  @override
  String get adminLibChaptersSection => 'Kapitel';

  @override
  String get adminLibDummyChapterDuration =>
      'Längd på genererade kapitel (sekunder)';

  @override
  String get adminLibDummyChapterDurationHint =>
      'Längden på kapitel som genereras för media som saknar kapitel. Ange 0 för att inaktivera.';

  @override
  String get adminLibChapterImageResolution => 'Upplösning för kapitelbilder';

  @override
  String get adminLibNfoTitle => 'NFO-inställningar';

  @override
  String get adminLibNfoHelp =>
      'NFO-metadata är kompatibel med Kodi och liknande klienter. Inställningarna gäller alla bibliotek som sparar NFO-metadata.';

  @override
  String get adminLibKodiUser =>
      'Användare vars visningsdata sparas i NFO-filer';

  @override
  String get adminLibSaveImagePaths => 'Spara bildsökvägar i NFO-filer';

  @override
  String get adminLibPathSubstitution =>
      'Aktivera sökvägsersättning för bildsökvägar i NFO';

  @override
  String get adminLibExtraThumbs =>
      'Kopiera extrafanart-bilder till en extrathumbs-mapp';

  @override
  String get adminLibNone => 'Ingen';

  @override
  String adminLibRefreshDays(int days) {
    return '$days dagar';
  }

  @override
  String get adminLibEmbeddedTitles => 'Använd inbäddade titlar';

  @override
  String get adminLibEmbeddedExtrasTitles =>
      'Använd inbäddade titlar för extramaterial';

  @override
  String get adminLibEmbeddedEpisodeInfos =>
      'Använd inbäddad avsnittsinformation';

  @override
  String get adminLibAllowEmbeddedSubtitles => 'Tillåt inbäddade undertexter';

  @override
  String get adminLibEmbeddedAllowAll => 'Tillåt alla';

  @override
  String get adminLibEmbeddedAllowText => 'Endast text';

  @override
  String get adminLibEmbeddedAllowImage => 'Endast bild';

  @override
  String get adminLibEmbeddedAllowNone => 'Ingen';

  @override
  String get adminLibSkipIfEmbeddedSubs =>
      'Hoppa över nedladdning om inbäddade undertexter finns';

  @override
  String get adminLibSkipIfAudioMatches =>
      'Hoppa över nedladdning om ljudspåret matchar nedladdningsspråket';

  @override
  String get adminLibRequirePerfectMatch =>
      'Kräv en perfekt undertextmatchning';

  @override
  String get adminLibSaveSubtitlesWithMedia =>
      'Spara undertexter i mediemapparna';

  @override
  String get adminLibChapterImageExtraction => 'Extrahera kapitelbilder';

  @override
  String get adminLibChapterImagesDuringScan =>
      'Extrahera kapitelbilder under biblioteksgenomsökningen';

  @override
  String get adminLibTrickplayExtraction =>
      'Skapa förhandsvisningsbilder för spolning';

  @override
  String get adminLibTrickplayDuringScan =>
      'Skapa förhandsvisningsbilder för spolning när biblioteket genomsöks';

  @override
  String get adminLibSaveTrickplayWithMedia =>
      'Spara förhandsvisningsbilder för spolning i mediemapparna';

  @override
  String get adminLibAutomaticSeriesGrouping =>
      'Slå automatiskt ihop serier som är utspridda över flera mappar';

  @override
  String get adminLibSeasonZeroName => 'Visningsnamn för säsong noll';

  @override
  String get adminLibLufsScan =>
      'Aktivera LUFS-genomsökning för ljudnormalisering';

  @override
  String get adminLibPreferNonstandardArtist =>
      'Föredra icke-standardtaggen för artister';

  @override
  String get adminLibAutoAddToCollection =>
      'Lägg automatiskt till filmer i samlingar';

  @override
  String get adminLibraryNameRequired => 'Bibliotekets namn krävs';

  @override
  String adminLibraryCreateFailed(String error) {
    return 'Kunde inte skapa biblioteket: $error';
  }

  @override
  String get adminLibraryName => 'Bibliotekets namn';

  @override
  String get adminSelectedPaths => 'Valda sökvägar:';

  @override
  String get adminCreateLibrary => 'Skapa bibliotek';

  @override
  String get paths => 'Sökvägar:';

  @override
  String get adminDisableUser => 'Inaktivera användare';

  @override
  String get adminEnableUser => 'Aktivera användare';

  @override
  String adminDisableUserConfirm(String name) {
    return 'Inaktivera $name? Användaren kommer inte att kunna logga in.';
  }

  @override
  String adminEnableUserConfirm(String name) {
    return 'Aktivera $name? Användaren kommer att kunna logga in igen.';
  }

  @override
  String adminUserDisabled(String name) {
    return 'Användaren \"$name\" har inaktiverats';
  }

  @override
  String adminUserEnabled(String name) {
    return 'Användaren \"$name\" har aktiverats';
  }

  @override
  String adminUserPolicyUpdateFailed(String error) {
    return 'Kunde inte uppdatera användarpolicyn: $error';
  }

  @override
  String get adminUsersLoadFailed => 'Det gick inte att läsa in användare';

  @override
  String get adminSearchUsers => 'Sök användare';

  @override
  String get adminEditUser => 'Redigera användare';

  @override
  String get adminAddUser => 'Lägg till användare';

  @override
  String adminUserCreateFailed(String error) {
    return 'Kunde inte skapa användaren: $error';
  }

  @override
  String get adminCreateUser => 'Skapa användare';

  @override
  String get adminPasswordOptional => 'Lösenord (valfritt)';

  @override
  String get adminUsernameRequired => 'Användarnamnet får inte vara tomt';

  @override
  String adminSaveFailed(String error) {
    return 'Kunde inte spara: $error';
  }

  @override
  String get adminPasswordsMismatch => 'Lösenorden stämmer inte överens';

  @override
  String adminFailed(String error) {
    return 'Misslyckades: $error';
  }

  @override
  String get adminUserLoadFailed => 'Det gick inte att läsa in användaren';

  @override
  String get adminDeleteUser => 'Ta bort användare';

  @override
  String get admin => 'Administratör';

  @override
  String get adminFullAccessWarning =>
      'Administratörer har fullständig åtkomst till servern. Bevilja med försiktighet.';

  @override
  String get administrator => 'Administratör';

  @override
  String get adminHiddenUser => 'Dold användare';

  @override
  String get adminAllowMediaPlayback => 'Tillåt mediauppspelning';

  @override
  String get adminAllowAudioTranscoding => 'Tillåt omkodning av ljud';

  @override
  String get adminAllowVideoTranscoding => 'Tillåt videoomkodning';

  @override
  String get adminAllowRemuxing =>
      'Tillåt byte av behållarformat utan omkodning';

  @override
  String get adminForceRemoteTranscoding => 'Tvinga omkodning av fjärrkälla';

  @override
  String get adminAllowContentDownloading => 'Tillåt nedladdning av innehåll';

  @override
  String get adminAllowPublicSharing => 'Tillåt offentlig delning';

  @override
  String get adminAllowRemoteControl =>
      'Tillåt fjärrstyrning av andra användare';

  @override
  String get adminAllowSharedDeviceControl => 'Tillåt delad enhetskontroll';

  @override
  String get adminAllowRemoteAccess => 'Tillåt fjärråtkomst';

  @override
  String get adminLeaveEmptyNoLimit => 'Lämna tomt för obegränsat';

  @override
  String get adminMaxActiveSessions => 'Max aktiva sessioner';

  @override
  String get adminAllowLiveTvAccess => 'Tillåt åtkomst till direktsänd tv';

  @override
  String get adminAllowLiveTvManagement => 'Tillåt hantering av direktsänd tv';

  @override
  String get adminAllowCollectionManagement => 'Tillåt samlingshantering';

  @override
  String get adminAllowSubtitleManagement => 'Tillåt undertexthantering';

  @override
  String get adminAllowLyricManagement => 'Tillåt hantering av låttexter';

  @override
  String get adminEnableAllLibraryAccess =>
      'Aktivera åtkomst till alla bibliotek';

  @override
  String get adminChangePassword => 'Ändra lösenord';

  @override
  String get adminNewPassword => 'Nytt lösenord';

  @override
  String get adminConfirmPassword => 'Bekräfta lösenord';

  @override
  String get adminSetPassword => 'Ange lösenord';

  @override
  String get adminResetPassword => 'Återställ lösenord';

  @override
  String get adminPasswordReset => 'Lösenordsåterställning';

  @override
  String get adminPasswordUpdated => 'Lösenordet uppdaterat';

  @override
  String get adminUserSettings => 'Användarinställningar';

  @override
  String get adminLibraryAccess => 'Tillgång till bibliotek';

  @override
  String get adminEnableAllDevices => 'Aktivera åtkomst till alla enheter';

  @override
  String get adminEnableAllChannels => 'Aktivera åtkomst till alla kanaler';

  @override
  String get adminParentalControl => 'Föräldrakontroll';

  @override
  String get adminMaxParentalRating => 'Högsta tillåtna åldersgräns';

  @override
  String get adminMaxParentalRatingHint =>
      'Innehåll med en högre åldersgräns döljs för den här användaren.';

  @override
  String get adminParentalRatingNone => 'Ingen';

  @override
  String get adminBlockUnratedItems =>
      'Blockera objekt utan eller med okänd åldersgräns';

  @override
  String get adminUnratedBook => 'Böcker';

  @override
  String get adminUnratedChannelContent => 'Kanaler';

  @override
  String get adminUnratedLiveTvChannel => 'Live-TV';

  @override
  String get adminUnratedMovie => 'Filmer';

  @override
  String get adminUnratedMusic => 'Musik';

  @override
  String get adminUnratedTrailer => 'Trailrar';

  @override
  String get adminUnratedSeries => 'Serier';

  @override
  String get adminAccessSchedules => 'Åtkomstscheman';

  @override
  String get adminAccessSchedulesHint =>
      'Tillåt åtkomst endast under de schemalagda tiderna nedan. Åtkomst tillåts hela dygnet när inget schema är angett.';

  @override
  String get adminAddSchedule => 'Lägg till schema';

  @override
  String get adminScheduleDay => 'Dag';

  @override
  String get adminScheduleStart => 'Start';

  @override
  String get adminScheduleEnd => 'Slut';

  @override
  String get adminDayEveryday => 'Varje dag';

  @override
  String get adminDayWeekday => 'Vardag';

  @override
  String get adminDayWeekend => 'Helg';

  @override
  String get adminDaySunday => 'Söndag';

  @override
  String get adminDayMonday => 'Måndag';

  @override
  String get adminDayTuesday => 'Tisdag';

  @override
  String get adminDayWednesday => 'Onsdag';

  @override
  String get adminDayThursday => 'Torsdag';

  @override
  String get adminDayFriday => 'Fredag';

  @override
  String get adminDaySaturday => 'Lördag';

  @override
  String get adminAllowedTags => 'Tillåtna taggar';

  @override
  String get adminAllowedTagsHint =>
      'Endast innehåll med dessa taggar visas. Lämna tomt för att tillåta allt.';

  @override
  String get adminBlockedTags => 'Blockerade taggar';

  @override
  String get adminBlockedTagsHint =>
      'Innehåll med dessa taggar döljs för den här användaren.';

  @override
  String get adminAddTag => 'Lägg till tagg';

  @override
  String get adminAuthProvider => 'Autentiseringsleverantör';

  @override
  String get adminPasswordResetProvider =>
      'Leverantör för lösenordsåterställning';

  @override
  String get adminLoginAttemptsBeforeLockout =>
      'Högsta antal misslyckade inloggningsförsök innan kontot låses';

  @override
  String get adminLoginAttemptsHint =>
      'Ange 0 för standardvärdet eller -1 för att stänga av kontolåsning.';

  @override
  String get adminSyncPlayAccess => 'SyncPlay-åtkomst';

  @override
  String get adminSyncPlayCreateAndJoin =>
      'Tillåt att skapa och gå med i grupper';

  @override
  String get adminSyncPlayJoin => 'Tillåt att gå med i grupper';

  @override
  String get adminSyncPlayNone => 'Ingen åtkomst';

  @override
  String get adminContentDeletionFolders =>
      'Tillåt borttagning av innehåll från';

  @override
  String get adminResetPasswordWarning =>
      'Detta tar bort lösenordet. Användaren kommer att kunna logga in utan lösenord.';

  @override
  String adminServerReturnedHttp(int status) {
    return 'Servern svarade med HTTP $status';
  }

  @override
  String adminDeleteUserConfirm(String name) {
    return 'Är du säker på att du vill ta bort $name?';
  }

  @override
  String adminUserDeleted(String name) {
    return 'Användaren \"$name\" har tagits bort';
  }

  @override
  String adminUserDeleteFailed(String error) {
    return 'Kunde inte ta bort användaren: $error';
  }

  @override
  String get adminCreateApiKey => 'Skapa API-nyckel';

  @override
  String get adminAppName => 'Appens namn';

  @override
  String get adminApiKeyCreated => 'API-nyckel skapad';

  @override
  String get adminApiKeyCreatedNoToken =>
      'Nyckeln skapades, men servern skickade inte tillbaka någon åtkomsttoken. Kontrollera serverns API-nycklar.';

  @override
  String get adminKeyCopied => 'Nyckel kopierad till urklipp';

  @override
  String adminApiKeyCreateFailed(String error) {
    return 'Kunde inte skapa nyckeln: $error';
  }

  @override
  String get adminKeyTokenMissing => 'Nyckeltoken saknas från serversvaret';

  @override
  String get adminRevokeApiKey => 'Återkalla API-nyckel';

  @override
  String adminRevokeKeyConfirm(String name) {
    return 'Återkalla nyckeln för $name?';
  }

  @override
  String get adminApiKeyRevoked => 'API-nyckel återkallad';

  @override
  String adminApiKeyRevokeFailed(String error) {
    return 'Kunde inte återkalla nyckeln: $error';
  }

  @override
  String get adminApiKeysLoadFailed => 'Det gick inte att läsa in API-nycklar';

  @override
  String get adminApiKeysTitle => 'API-nycklar';

  @override
  String get adminCreateKey => 'Skapa nyckel';

  @override
  String get adminNoApiKeys => 'Inga API-nycklar hittades';

  @override
  String get adminUnknownApp => 'Okänd app';

  @override
  String adminApiKeyTokenCreated(String token, String created) {
    return 'Token: $token\\nSkapad: $created';
  }

  @override
  String get adminBackupOptionsTitle => 'Skapa säkerhetskopia';

  @override
  String get adminBackupDatabase => 'Databas';

  @override
  String get adminBackupDatabaseAlways => 'Ingår alltid';

  @override
  String get adminBackupMetadata => 'Metadata';

  @override
  String get adminBackupSubtitles => 'Undertexter';

  @override
  String get adminBackupTrickplay => 'Förhandsvisningsbilder för spolning';

  @override
  String get adminCreatingBackup => 'Skapar säkerhetskopia...';

  @override
  String get adminBackupCreated => 'Säkerhetskopian har skapats';

  @override
  String adminBackupCreateFailed(String error) {
    return 'Kunde inte skapa säkerhetskopian: $error';
  }

  @override
  String get adminBackupPathMissing =>
      'Sökvägen till säkerhetskopian saknas i serversvaret';

  @override
  String adminBackupManifest(String name) {
    return 'Manifest: $name';
  }

  @override
  String adminManifestLoadFailed(String error) {
    return 'Kunde inte läsa in manifestet: $error';
  }

  @override
  String get adminConfirmRestore => 'Bekräfta återställning';

  @override
  String get adminRestoringBackup => 'Återställer säkerhetskopian...';

  @override
  String adminRestoreFailed(String error) {
    return 'Kunde inte återställa säkerhetskopian: $error';
  }

  @override
  String get adminBackupsLoadFailed =>
      'Det gick inte att läsa in säkerhetskopior';

  @override
  String get adminCreateBackup => 'Skapa säkerhetskopia';

  @override
  String get adminNoBackups => 'Inga säkerhetskopior hittades';

  @override
  String get adminViewDetails => 'Visa detaljer';

  @override
  String get restore => 'Återställ';

  @override
  String get adminLogsLoadFailed => 'Det gick inte att läsa in serverloggar';

  @override
  String get adminNoLogFiles => 'Inga loggfiler hittades';

  @override
  String get adminLogCopied => 'Loggen har kopierats till urklipp';

  @override
  String get adminSaveLogFile => 'Spara loggfil';

  @override
  String adminSavedTo(String path) {
    return 'Sparad till $path';
  }

  @override
  String adminFileSaveFailed(String error) {
    return 'Kunde inte spara filen: $error';
  }

  @override
  String adminLogFileLoadFailed(String fileName) {
    return 'Kunde inte läsa in $fileName';
  }

  @override
  String get adminSearchInLog => 'Sök i logg';

  @override
  String get adminNoMatchingLines => 'Inga matchande rader';

  @override
  String adminTasksLoadFailed(String error) {
    return 'Kunde inte läsa in uppgifterna: $error';
  }

  @override
  String get adminNoScheduledTasks => 'Inga schemalagda uppgifter hittades';

  @override
  String get adminNoTasksMatchFilter =>
      'Inga uppgifter matchar det aktuella filtret';

  @override
  String adminTaskStartFailed(String error) {
    return 'Kunde inte starta uppgiften: $error';
  }

  @override
  String adminTaskStopFailed(String error) {
    return 'Kunde inte stoppa uppgiften: $error';
  }

  @override
  String adminTaskLoadFailed(String error) {
    return 'Kunde inte läsa in uppgiften: $error';
  }

  @override
  String get adminRunNow => 'Kör nu';

  @override
  String adminTriggerRemoveFailed(String error) {
    return 'Kunde inte ta bort utlösaren: $error';
  }

  @override
  String adminTriggerAddFailed(String error) {
    return 'Kunde inte lägga till utlösaren: $error';
  }

  @override
  String get adminLastExecution => 'Senaste körning';

  @override
  String get adminTriggers => 'Utlösare';

  @override
  String get adminAddTrigger => 'Lägg till utlösare';

  @override
  String get adminNoTriggers => 'Inga utlösare har konfigurerats';

  @override
  String get adminTriggerType => 'Typ av utlösare';

  @override
  String get adminNoLimit => 'Ingen gräns';

  @override
  String adminHours(String hours) {
    return '$hours tim';
  }

  @override
  String get adminDayOfWeek => 'Veckodag';

  @override
  String get adminSearchPlugins => 'Sök efter tillägg…';

  @override
  String adminPluginToggleFailed(String error) {
    return 'Kunde inte ändra tilläggets aktiveringsstatus: $error';
  }

  @override
  String get adminUninstallPlugin => 'Avinstallera tillägg';

  @override
  String adminUninstallPluginConfirm(String name) {
    return 'Är du säker på att du vill avinstallera \"$name\"?';
  }

  @override
  String adminPluginUninstallFailed(String error) {
    return 'Kunde inte avinstallera tillägget: $error';
  }

  @override
  String adminPackageInstallFailed(String error) {
    return 'Kunde inte installera paketet: $error';
  }

  @override
  String adminPluginUpdateFailed(String error) {
    return 'Kunde inte installera uppdateringen: $error';
  }

  @override
  String adminPluginsLoadFailed(String error) {
    return 'Kunde inte läsa in tilläggen: $error';
  }

  @override
  String get adminNoPluginsMatchSearch => 'Inga tillägg matchar sökningen';

  @override
  String get adminNoPluginsInstalled => 'Inga tillägg installerade';

  @override
  String adminInstallUpdate(String version) {
    return 'Installera uppdatering (v$version)';
  }

  @override
  String adminCatalogLoadFailed(String error) {
    return 'Kunde inte läsa in katalogen: $error';
  }

  @override
  String get adminNoPackagesMatchSearch => 'Inga paket matchar din sökning';

  @override
  String get adminNoPackagesAvailable => 'Inga paket tillgängliga';

  @override
  String get adminExperimentalIntegration => 'Experimentell integration';

  @override
  String get adminExperimentalWarning =>
      'Stödet för tilläggsinställningar är fortfarande experimentellt. Vissa inställningssidor kan visas fel.';

  @override
  String get continueAction => 'Fortsätt';

  @override
  String adminPluginRemoveAfterRestart(String name) {
    return '\"$name\" tas bort efter att servern startats om';
  }

  @override
  String adminUninstallFailed(String error) {
    return 'Kunde inte avinstallera: $error';
  }

  @override
  String adminPluginUpdating(String name, String version) {
    return 'Uppdaterar \"$name\" till v$version...';
  }

  @override
  String adminPluginLoadFailed(String error) {
    return 'Kunde inte läsa in tillägget: $error';
  }

  @override
  String get adminPluginNotFound => 'Tillägget hittades inte';

  @override
  String adminPluginVersion(String version) {
    return 'Version $version';
  }

  @override
  String get adminEnablePlugin => 'Aktivera tillägg';

  @override
  String get adminPluginSettingsPage => 'Tilläggets inställningssida';

  @override
  String get adminRevisionHistory => 'Revisionshistorik';

  @override
  String get adminNoChangelog => 'Ingen ändringslogg tillgänglig.';

  @override
  String get adminRemoveRepository => 'Ta bort paketförråd';

  @override
  String adminRemoveRepositoryConfirm(String name) {
    return 'Är du säker på att du vill ta bort \"$name\"?';
  }

  @override
  String adminRepositoriesSaveFailed(String error) {
    return 'Kunde inte spara paketförråden: $error';
  }

  @override
  String adminRepositoriesLoadFailed(String error) {
    return 'Kunde inte läsa in paketförråden: $error';
  }

  @override
  String get adminRepositoryNameHint => 'till exempel Jellyfin Stable';

  @override
  String get adminRepositoryUrl => 'Paketförrådets webbadress';

  @override
  String get adminAddEntry => 'Lägg till post';

  @override
  String get adminInvalidUrl => 'Ogiltig URL';

  @override
  String adminPluginSettingsLoadFailed(String error) {
    return 'Kunde inte läsa in tilläggsinställningarna: $error';
  }

  @override
  String adminCouldNotOpenUrl(String uri) {
    return 'Kunde inte öppna $uri';
  }

  @override
  String get adminOpenInBrowser => 'Öppna i webbläsare';

  @override
  String get adminOpenExternally => 'Öppna externt';

  @override
  String get adminGeneralSettings => 'Allmänna inställningar';

  @override
  String get adminServerName => 'Servernamn';

  @override
  String get adminPreferredMetadataCountry => 'Önskat land för metadata';

  @override
  String get adminCachePath => 'Sökväg till cachen';

  @override
  String get adminMetadataPath => 'Metadatasökväg';

  @override
  String get adminLibraryScanConcurrency =>
      'Antal samtidiga biblioteksgenomsökningar';

  @override
  String get adminParallelImageEncodingLimit =>
      'Högsta antal samtidiga bildkodningar';

  @override
  String get adminSlowResponseThreshold => 'Tröskel för långsamt svar (ms)';

  @override
  String get adminBrandingLoadFailed =>
      'Det gick inte att läsa in varumärkesinställningar';

  @override
  String get adminLoginDisclaimer => 'Ansvarsfriskrivning för inloggning';

  @override
  String get adminLoginDisclaimerHint =>
      'HTML visas under inloggningsformuläret';

  @override
  String get adminCustomCss => 'Anpassad CSS';

  @override
  String get adminCustomCssHint => 'Anpassad CSS tillämpas på webbgränssnittet';

  @override
  String get adminEnableSplashScreen => 'Aktivera startskärm';

  @override
  String get adminStreamingLoadFailed =>
      'Det gick inte att läsa in strömningsinställningarna';

  @override
  String get adminStreamingDescription =>
      'Ange en gemensam gräns för bithastigheten vid strömning till fjärrklienter.';

  @override
  String get adminRemoteBitrateLimitMbps =>
      'Högsta bithastighet för fjärrklienter (Mbit/s)';

  @override
  String get adminLeaveEmptyForUnlimited => 'Lämna tomt eller 0 för obegränsat';

  @override
  String get adminPlaybackLoadFailed =>
      'Det gick inte att ladda uppspelningsinställningarna';

  @override
  String get adminHardwareAcceleration => 'Hårdvaruacceleration';

  @override
  String get adminVaapiDevice => 'VA-API-enhet';

  @override
  String get adminEnableHardwareEncoding => 'Aktivera hårdvarukodning';

  @override
  String get adminEnableHardwareDecoding => 'Aktivera hårdvaruavkodning för:';

  @override
  String get adminEncodingThreads => 'Antal kodningstrådar';

  @override
  String get adminAutomatic => '0 = automatisk';

  @override
  String get adminTranscodingTempPath =>
      'Sökväg för tillfälliga omkodningsfiler';

  @override
  String get adminEnableFallbackFont => 'Aktivera reservteckensnitt';

  @override
  String get adminFallbackFontPath => 'Sökväg till reservteckensnitt';

  @override
  String get adminAllowSegmentDeletion => 'Tillåt radering av segment';

  @override
  String get adminSegmentKeepSeconds => 'Tid att behålla segment (sekunder)';

  @override
  String get adminThrottleBuffering => 'Begränsa buffring';

  @override
  String get adminTrickplayLoadFailed =>
      'Det gick inte att läsa in inställningarna för förhandsvisning vid spolning';

  @override
  String get adminEnableHardwareAcceleration => 'Aktivera hårdvaruacceleration';

  @override
  String get adminEnableKeyFrameExtraction => 'Extrahera endast nyckelbilder';

  @override
  String get adminKeyFrameSubtitle => 'Snabbare men lägre noggrannhet';

  @override
  String get adminScanBehavior => 'Beteende vid genomsökning';

  @override
  String get adminProcessPriority => 'Processprioritet';

  @override
  String get adminImageSettings => 'Bildinställningar';

  @override
  String get adminIntervalMs => 'Intervall (ms)';

  @override
  String get adminCaptureFrameSubtitle => 'Hur ofta bildrutor hämtas';

  @override
  String get adminWidthResolutions => 'Bildbredder';

  @override
  String get adminTileWidth => 'Rutbredd';

  @override
  String get adminTileHeight => 'Ruthöjd';

  @override
  String get adminQualitySubtitle =>
      'Lägre värden = bättre kvalitet, större filer';

  @override
  String get adminProcessThreads => 'Antal bearbetningstrådar';

  @override
  String get adminResumeLoadFailed =>
      'Det gick inte att läsa in inställningarna för att återuppta uppspelning';

  @override
  String get adminResumeDescription =>
      'Konfigurera när innehåll ska markeras som delvis uppspelat eller helt uppspelat.';

  @override
  String get adminMinResumePercentage =>
      'Lägsta uppspelade andel för att återuppta';

  @override
  String get adminMinResumeSubtitle =>
      'Uppspelningspositionen sparas först när den här andelen har passerats';

  @override
  String get adminMaxResumePercentage =>
      'Högsta uppspelade andel för att återuppta';

  @override
  String get adminMaxResumeSubtitle =>
      'När den här andelen har passerats markeras innehållet som färdigspelat';

  @override
  String get adminMinResumeDuration =>
      'Minsta speltid för att kunna återuppta (sekunder)';

  @override
  String get adminMinResumeDurationSubtitle =>
      'Objekt som är kortare än detta går inte att återuppta';

  @override
  String get adminMinAudiobookResume =>
      'Lägsta uppspelade andel för att återuppta en ljudbok';

  @override
  String get adminMaxAudiobookResume =>
      'Högsta uppspelade andel för att återuppta en ljudbok';

  @override
  String get adminNetworkingLoadFailed =>
      'Det gick inte att läsa in nätverksinställningar';

  @override
  String get adminNetworkingWarning =>
      'Ändringar av nätverksinställningar kan kräva omstart av servern.';

  @override
  String get adminEnableRemoteAccess => 'Aktivera fjärråtkomst';

  @override
  String get ports => 'Portar';

  @override
  String get adminHttpPort => 'HTTP-port';

  @override
  String get adminHttpsPort => 'HTTPS-port';

  @override
  String get adminPublicHttpsPort => 'Publik HTTPS-port';

  @override
  String get adminBaseUrl => 'Bas-URL';

  @override
  String get adminBaseUrlHint => 'till exempel /jellyfin';

  @override
  String get https => 'HTTPS';

  @override
  String get adminEnableHttps => 'Aktivera HTTPS';

  @override
  String get adminLocalNetwork => 'Lokalt nätverk';

  @override
  String get adminLocalNetworkAddresses => 'Lokala nätverksadresser';

  @override
  String get adminKnownProxies => 'Kända proxyservrar';

  @override
  String get adminRemoteIpFilter => 'Filter för externa IP-adresser';

  @override
  String get adminRemoteIpFilterEntries => 'Filter för externa IP-adresser';

  @override
  String get adminCertificatePath => 'Certifikatsökväg';

  @override
  String get whitelist => 'Lista över tillåtna adresser';

  @override
  String get blacklist => 'Lista över blockerade adresser';

  @override
  String get notSet => 'Inte inställt';

  @override
  String adminMetadataLoadFailed(String error) {
    return 'Kunde inte läsa in metadata: $error';
  }

  @override
  String get adminRefreshMetadata => 'Uppdatera metadata';

  @override
  String get recursive => 'Rekursiv';

  @override
  String get adminReplaceAllMetadata => 'Ersätt all metadata';

  @override
  String get adminMetadataRefreshRequested => 'Metadatauppdatering har begärts';

  @override
  String adminMetadataRefreshFailed(String error) {
    return 'Kunde inte uppdatera metadata: $error';
  }

  @override
  String get adminNoRemoteMatches => 'Inga fjärrmatchningar hittades';

  @override
  String get adminRemoteResults => 'Fjärrresultat';

  @override
  String get adminRemoteMetadataApplied => 'Externa metadata har tillämpats';

  @override
  String adminRemoteSearchFailed(String error) {
    return 'Fjärrsökningen misslyckades: $error';
  }

  @override
  String get adminUpdateContentType => 'Uppdatera innehållstyp';

  @override
  String get adminContentType => 'Innehållstyp';

  @override
  String get adminContentTypeUpdated => 'Innehållstyp uppdaterad';

  @override
  String adminContentTypeUpdateFailed(String error) {
    return 'Kunde inte uppdatera innehållstypen: $error';
  }

  @override
  String get adminMetadataEditorLoadFailed =>
      'Det gick inte att läsa in metadataredigeraren';

  @override
  String get adminNoPeopleEntries => 'Inga personer har lagts till';

  @override
  String get adminNoExternalIds => 'Inga externa ID:n är tillgängliga';

  @override
  String adminImageUpdated(String imageType) {
    return '$imageType-bilden har uppdaterats';
  }

  @override
  String adminImageDownloadFailed(String error) {
    return 'Kunde inte ladda ner bilden: $error';
  }

  @override
  String get adminUnsupportedImageFormat => 'Bildformat som inte stöds';

  @override
  String get adminImageReadFailed => 'Det gick inte att läsa den valda bilden';

  @override
  String adminImageUploaded(String imageType) {
    return '$imageType-bilden har laddats upp';
  }

  @override
  String adminImageUploadFailed(String error) {
    return 'Kunde inte ladda upp bilden: $error';
  }

  @override
  String adminDeleteImage(String imageType) {
    return 'Ta bort $imageType-bilden';
  }

  @override
  String adminImageDeleted(String imageType) {
    return '$imageType-bilden har tagits bort';
  }

  @override
  String adminImageDeleteFailed(String error) {
    return 'Kunde inte ta bort bilden: $error';
  }

  @override
  String get adminAllProviders => 'Alla leverantörer';

  @override
  String get adminNoRemoteImages => 'Inga fjärrbilder hittades';

  @override
  String adminTunerDiscoveryFailed(String error) {
    return 'Sökningen efter tv-mottagare misslyckades: $error';
  }

  @override
  String get adminTunerTypeM3u => 'M3U-mottagare';

  @override
  String get adminTunerTypeHdHomerun => 'HDHomeRun';

  @override
  String get adminTunerFileOrUrl => 'Fil eller URL';

  @override
  String get adminTunerIpAddress => 'Tv-mottagarens IP-adress';

  @override
  String get adminTunerFriendlyName => 'Visningsnamn';

  @override
  String get adminTunerUserAgent => 'Användaragent';

  @override
  String get adminTunerCount => 'Gräns för samtidiga anslutningar';

  @override
  String get adminTunerCountHelp =>
      'Hur många samtidiga strömmar tv-mottagaren tillåter. Ange 0 för obegränsat antal.';

  @override
  String get adminTunerFallbackBitrate =>
      'Reservgräns för strömmens bithastighet';

  @override
  String get adminTunerImportFavoritesOnly => 'Importera endast favoritkanaler';

  @override
  String get adminTunerAllowHwTranscoding => 'Tillåt hårdvaruomkodning';

  @override
  String get adminTunerAllowFmp4 => 'Tillåt fMP4 som omkodningscontainer';

  @override
  String get adminTunerAllowStreamSharing => 'Tillåt delning av strömmar';

  @override
  String get adminTunerEnableStreamLooping => 'Aktivera loopning av strömmar';

  @override
  String get adminTunerIgnoreDts => 'Ignorera DTS';

  @override
  String get adminTunerReadAtNativeFramerate =>
      'Läs indata med ursprunglig bildfrekvens';

  @override
  String get adminProviderXmltv => 'XMLTV';

  @override
  String get adminProviderSchedulesDirect => 'Schedules Direct';

  @override
  String get adminXmltvPath => 'Fil eller URL';

  @override
  String get adminXmltvMoviePrefix => 'Filmprefix';

  @override
  String get adminXmltvMovieCategories => 'Filmkategorier';

  @override
  String get adminXmltvCategoriesHelp =>
      'Separera flera kategorier med ett lodstreck.';

  @override
  String get adminXmltvKidsCategories => 'Barnkategorier';

  @override
  String get adminXmltvNewsCategories => 'Nyhetskategorier';

  @override
  String get adminXmltvSportsCategories => 'Sportkategorier';

  @override
  String get adminSdUsername => 'Användarnamn';

  @override
  String get adminSdPassword => 'Lösenord';

  @override
  String get adminSdCountry => 'Land';

  @override
  String get adminSdCountrySelect => 'Välj ett land';

  @override
  String get adminSdPostalCode => 'Postnummer';

  @override
  String get adminEnableAllTuners => 'Aktivera alla tv-mottagare';

  @override
  String adminTunerRemoveFailed(String error) {
    return 'Kunde inte ta bort tv-mottagaren: $error';
  }

  @override
  String adminProviderRemoveFailed(String error) {
    return 'Kunde inte ta bort leverantören: $error';
  }

  @override
  String get adminSeriesRecordingPath => 'Sökväg för serieinspelningar';

  @override
  String get adminMovieRecordingPath => 'Sökväg för filminspelningar';

  @override
  String get adminGuideDaysAuto => 'Automatiskt';

  @override
  String get adminRecordingPostProcessor =>
      'Sökväg till efterbehandlingsprogram';

  @override
  String get adminRecordingPostProcessorArgs => 'Argument för efterbehandling';

  @override
  String get adminSaveRecordingNfo => 'Spara NFO-metadata för inspelningar';

  @override
  String get adminSaveRecordingImages => 'Spara bilder för inspelningar';

  @override
  String get adminLiveTvSectionPaths => 'Inspelningssökvägar';

  @override
  String get adminLiveTvSectionPostProcessing => 'Efterbehandling';

  @override
  String adminSettingsSaveFailed(String error) {
    return 'Kunde inte spara inställningarna: $error';
  }

  @override
  String get adminLiveTvLoadFailed =>
      'Det gick inte att läsa in administrationen för direktsänd tv';

  @override
  String get adminTunerDevices => 'Tv-mottagare';

  @override
  String get adminNoTunerHosts =>
      'Inga värdar för tv-mottagare har konfigurerats';

  @override
  String get adminGuideProviders => 'Tablåleverantörer';

  @override
  String get adminGuideRefreshStarted => 'Uppdatering av tablådata har startat';

  @override
  String get adminGuideRefreshUnavailable =>
      'Uppgiften för tablåuppdatering är inte tillgänglig på den här servern.';

  @override
  String get adminNoListingProviders =>
      'Inga tablåleverantörer har konfigurerats';

  @override
  String get adminSettingsSaved => 'Inställningar sparade';

  @override
  String get adminBackupsNotAvailable =>
      'Den här serverversionen stöder inte säkerhetskopiering.';

  @override
  String get adminRestoreWarning1 =>
      'En återställning ersätter ALLA befintliga serverdata med innehållet i säkerhetskopian.';

  @override
  String get adminRestoreWarning2 =>
      'Aktuella serverinställningar, användare och biblioteksdata kommer att skrivas över.';

  @override
  String get adminRestoreWarning3 =>
      'Servern kommer att starta om efter återställning.';

  @override
  String adminRestoreConfirmMessage(String name) {
    return 'Vill du återställa säkerhetskopian $name nu?';
  }

  @override
  String get adminBackupsTitle => 'Säkerhetskopior';

  @override
  String get adminUnknownDate => 'Okänt datum';

  @override
  String get adminUnnamedBackup => 'Namnlös säkerhetskopia';

  @override
  String get adminApply => 'Tillämpa';

  @override
  String get adminLogsTitle => 'Serverloggar';

  @override
  String get adminLogsNewestFirst => 'Nyaste först';

  @override
  String get adminLogsOldestFirst => 'Äldst först';

  @override
  String get adminLogsJustNow => 'Just nu';

  @override
  String adminLogsMinutesAgo(int minutes) {
    return '$minutes min sedan';
  }

  @override
  String adminLogsHoursAgo(int hours) {
    return '$hours tim sedan';
  }

  @override
  String adminLogsDaysAgo(int days) {
    return '$days d sedan';
  }

  @override
  String adminLogViewerLoadFailed(String fileName) {
    return 'Kunde inte läsa in $fileName';
  }

  @override
  String adminLogViewerMatches(int count) {
    return '$count träffar';
  }

  @override
  String get adminLogViewerNoMatches => 'Inga matchande rader';

  @override
  String get adminMetadataEditorTitle => 'Metadataredigerare';

  @override
  String get adminMetadataIdentify => 'Identifiera';

  @override
  String get adminMetadataType => 'Typ';

  @override
  String get adminMetadataDetails => 'Detaljer';

  @override
  String get adminMetadataExternalIds => 'Externa ID:n';

  @override
  String get adminMetadataImages => 'Bilder';

  @override
  String get adminMetadataFieldTitle => 'Titel';

  @override
  String get adminMetadataFieldSortTitle => 'Sorteringstitel';

  @override
  String get adminMetadataFieldOriginalTitle => 'Originaltitel';

  @override
  String get adminMetadataFieldPremiereDate => 'Premiärdatum (ÅÅÅÅ-MM-DD)';

  @override
  String get adminMetadataFieldEndDate => 'Slutdatum (ÅÅÅÅ-MM-DD)';

  @override
  String get adminMetadataFieldProductionYear => 'Produktionsår';

  @override
  String get adminMetadataFieldOfficialRating =>
      'Officiell åldersklassificering';

  @override
  String get adminMetadataFieldCommunityRating => 'Användarbetyg';

  @override
  String get adminMetadataFieldCriticRating => 'Kritikerbetyg';

  @override
  String get adminMetadataFieldCustomRating => 'Anpassad åldersklassificering';

  @override
  String get adminMetadataFieldTagline => 'Slogan';

  @override
  String get adminMetadataFieldOverview => 'Översikt';

  @override
  String get adminMetadataFieldDisplayOrder => 'Visningsordning';

  @override
  String get adminMetadataDisplayOrderAired => 'Sändningsordning';

  @override
  String get adminMetadataDisplayOrderOriginalAirDate =>
      'Första sändningsdatum';

  @override
  String get adminMetadataDisplayOrderAbsolute => 'Absolut';

  @override
  String get adminMetadataDisplayOrderDvd => 'DVD';

  @override
  String get adminMetadataDisplayOrderDigital => 'Digitalt';

  @override
  String get adminMetadataDisplayOrderStoryArc => 'Handlingsbåge';

  @override
  String get adminMetadataDisplayOrderProduction => 'Produktion';

  @override
  String get adminMetadataDisplayOrderTv => 'TV';

  @override
  String get adminMetadataDisplayOrderAlternate => 'Alternativ';

  @override
  String get adminMetadataDisplayOrderRegional => 'Regionalt';

  @override
  String get adminMetadataDisplayOrderAlternateDvd => 'Alternativ DVD';

  @override
  String get adminMetadataDisplayOrderDateModified => 'Ändringsdatum';

  @override
  String get adminMetadataDisplayOrderSortName => 'Sorteringsnamn';

  @override
  String get adminMetadataDisplayOrderReleaseDate => 'Utgivningsdatum';

  @override
  String get adminMetadataSettings => 'Inställningar för metadata';

  @override
  String get adminMetadataDownloadLanguage => 'Önskat språk för nedladdning';

  @override
  String get adminMetadataCountryRegion => 'Land/Region';

  @override
  String get adminMetadataInheritHelp =>
      'Låt detta stå på Standard för att ärva inställningen från ett överordnat objekt eller från serverns standardinställning.';

  @override
  String get adminMetadataField3DFormat => '3D-format';

  @override
  String get adminMetadataPersonKindActor => 'Skådespelare';

  @override
  String get adminMetadataPersonKindDirector => 'Regissör';

  @override
  String get adminMetadataPersonKindComposer => 'Kompositör';

  @override
  String get adminMetadataPersonKindWriter => 'Författare';

  @override
  String get adminMetadataPersonKindGuestStar => 'Gästskådespelare';

  @override
  String get adminMetadataPersonKindProducer => 'Producent';

  @override
  String get adminMetadataPersonKindConductor => 'Dirigent';

  @override
  String get adminMetadataPersonKindLyricist => 'Textförfattare';

  @override
  String get adminMetadataPersonKindArranger => 'Arrangör';

  @override
  String get adminMetadataPersonKindEngineer => 'Ljudtekniker';

  @override
  String get adminMetadataPersonKindMixer => 'Ljudmixare';

  @override
  String get adminMetadataPersonKindRemixer => 'Remixare';

  @override
  String get adminMetadataPersonKindCreator => 'Skapare';

  @override
  String get adminMetadataPersonKindArtist => 'Artist';

  @override
  String get adminMetadataPersonKindAlbumArtist => 'Albumartist';

  @override
  String get adminMetadataPersonKindAuthor => 'Författare';

  @override
  String get adminMetadataPersonKindIllustrator => 'Illustratör';

  @override
  String get adminMetadataPersonKindPenciller => 'Tecknare';

  @override
  String get adminMetadataPersonKindInker => 'Tuschare';

  @override
  String get adminMetadataPersonKindColorist => 'Färgläggare';

  @override
  String get adminMetadataPersonKindLetterer => 'Textare';

  @override
  String get adminMetadataPersonKindCoverArtist => 'Omslagsillustratör';

  @override
  String get adminMetadataPersonKindEditor => 'Redaktör';

  @override
  String get adminMetadataPersonKindTranslator => 'Översättare';

  @override
  String get adminMetadataPersonKindNarrator => 'Berättare';

  @override
  String get adminMetadataAirDays => 'Sändningsdagar';

  @override
  String get adminMetadataLockItem =>
      'Lås den här posten för att förhindra framtida ändringar av metadata';

  @override
  String get adminMetadataEnabledFields => 'Aktiverade fält';

  @override
  String get adminMetadataEnabledFieldsHelp =>
      'Avmarkera ett fält för att låsa det och förhindra att uppgifterna i det ändras.';

  @override
  String get adminMetadataLockFieldName => 'Namn';

  @override
  String get adminMetadataLockFieldOverview => 'Översikt';

  @override
  String get adminMetadataLockFieldGenres => 'Genrer';

  @override
  String get adminMetadataLockFieldOfficialRating => 'Åldersgräns';

  @override
  String get adminMetadataLockFieldCast => 'Personer';

  @override
  String get adminMetadataLockFieldProductionLocations => 'Produktionsplatser';

  @override
  String get adminMetadataLockFieldBirthLocation => 'Födelseort';

  @override
  String get adminMetadataLockFieldRuntime => 'Speltid';

  @override
  String get adminMetadataLockFieldStudios => 'Studior';

  @override
  String get adminMetadataLockFieldTags => 'Taggar';

  @override
  String get adminMetadataGenres => 'Genrer';

  @override
  String get adminMetadataTags => 'Taggar';

  @override
  String get adminMetadataStudios => 'Studior';

  @override
  String get adminMetadataPeople => 'Personer';

  @override
  String get adminMetadataAddGenre => 'Lägg till genre';

  @override
  String get adminMetadataAddTag => 'Lägg till tagg';

  @override
  String get adminMetadataAddStudio => 'Lägg till studio';

  @override
  String get adminMetadataAddPerson => 'Lägg till person';

  @override
  String get adminMetadataEditPerson => 'Redigera person';

  @override
  String get adminMetadataRole => 'Roll';

  @override
  String get adminMetadataImagePrimary => 'Primär';

  @override
  String get adminMetadataImageBackdrop => 'Bakgrund';

  @override
  String get adminMetadataImageLogo => 'Logotyp';

  @override
  String get adminMetadataImageBanner => 'Baner';

  @override
  String get adminMetadataImageThumb => 'Miniatyrbild';

  @override
  String get adminMetadataProvider => 'Leverantör';

  @override
  String adminMetadataImageUpdated(String imageType) {
    return '$imageType-bilden har uppdaterats';
  }

  @override
  String adminMetadataImageUploaded(String imageType) {
    return '$imageType-bilden har laddats upp';
  }

  @override
  String adminMetadataImageDeleted(String imageType) {
    return '$imageType-bilden har tagits bort';
  }

  @override
  String adminMetadataImageDownloadFailed(String error) {
    return 'Kunde inte ladda ner bilden: $error';
  }

  @override
  String get adminMetadataImageReadFailed =>
      'Det gick inte att läsa den valda bilden';

  @override
  String adminMetadataImageUploadFailed(String error) {
    return 'Kunde inte ladda upp bilden: $error';
  }

  @override
  String adminMetadataDeleteImageTitle(String imageType) {
    return 'Ta bort $imageType-bilden';
  }

  @override
  String get adminMetadataDeleteImageContent =>
      'Detta tar bort den aktuella bilden från objektet.';

  @override
  String adminMetadataImageDeleteFailed(String error) {
    return 'Kunde inte ta bort bilden: $error';
  }

  @override
  String adminMetadataChooseImage(String imageType) {
    return 'Välj $imageType-bild';
  }

  @override
  String get adminMetadataUpload => 'Ladda upp';

  @override
  String get adminMetadataUpdate => 'Uppdatera';

  @override
  String get adminMetadataRemoteImage => 'Fjärrbild';

  @override
  String get adminPluginsInstalled => 'Installerad';

  @override
  String get adminPluginsCatalog => 'Katalog';

  @override
  String get adminPluginsActive => 'Aktiv';

  @override
  String get adminPluginsRestart => 'Starta om';

  @override
  String get adminPluginsRestartRequired => 'Omstart krävs';

  @override
  String get adminPluginsNoSearchResults => 'Inga tillägg matchar sökningen';

  @override
  String get adminPluginsNoneInstalled => 'Inga tillägg installerade';

  @override
  String get adminPluginsNoneActive => 'Inga aktiva tillägg';

  @override
  String get adminPluginsNoneRequireRestart =>
      'Inga tillägg kräver att servern startas om';

  @override
  String adminPluginsUpdateAvailable(String version) {
    return 'Uppdatering tillgänglig: v$version';
  }

  @override
  String get adminPluginsUpdateAvailableGeneric => 'Uppdatering tillgänglig';

  @override
  String get adminPluginsPendingRemoval =>
      'Väntar på borttagning efter omstart';

  @override
  String get adminPluginsChangesPending => 'Ändringar väntar på omstart';

  @override
  String get adminPluginsEnable => 'Aktivera';

  @override
  String get adminPluginsDisable => 'Inaktivera';

  @override
  String get adminPluginsInstallUpdate => 'Installera uppdatering';

  @override
  String adminPluginsInstallUpdateVersioned(String version) {
    return 'Installera uppdatering (v$version)';
  }

  @override
  String get adminPluginsCatalogNoSearchResults =>
      'Inga paket matchar din sökning';

  @override
  String get adminPluginsCatalogEmpty => 'Inga paket tillgängliga';

  @override
  String adminPluginsInstalling(String name) {
    return '\"$name\" installeras...';
  }

  @override
  String get adminPluginDetailExperimental => 'Experimentell integration';

  @override
  String get adminPluginDetailExperimentalContent =>
      'Stödet för tilläggsinställningar är fortfarande experimentellt. Vissa fält och sidlayouter kan visas fel.';

  @override
  String get adminPluginDetailToggle404 =>
      'Det gick inte att ändra tilläggets aktiveringsstatus. Servern hittade inte den här versionen av tillägget. Uppdatera listan med tillägg och försök igen.';

  @override
  String get adminPluginDetailToggleDioError =>
      'Det gick inte att ändra tilläggets aktiveringsstatus. Mer information finns i serverloggarna.';

  @override
  String adminPluginDetailSettingsTitle(String name) {
    return 'Inställningar för $name';
  }

  @override
  String get adminPluginDetailDetails => 'Detaljer';

  @override
  String get adminPluginDetailDeveloper => 'Utvecklare';

  @override
  String get adminPluginDetailRepository => 'Paketförråd';

  @override
  String get adminPluginDetailBundled => 'Medföljer';

  @override
  String get adminPluginDetailEnablePlugin => 'Aktivera tillägg';

  @override
  String get adminPluginDetailRestartRequired =>
      'En omstart av servern krävs för att ändringarna ska träda i kraft.';

  @override
  String get adminPluginDetailRemovalPending =>
      'Tillägget tas bort när servern startas om.';

  @override
  String get adminPluginDetailMalfunctioned =>
      'Ett fel har uppstått i tillägget och det kanske inte fungerar som det ska.';

  @override
  String get adminPluginDetailNotSupported =>
      'Den här serverversionen stöder inte tillägget.';

  @override
  String get adminPluginDetailSuperseded =>
      'En nyare version har ersatt det här tillägget.';

  @override
  String adminReposLoadFailed(String error) {
    return 'Kunde inte läsa in paketförråden: $error';
  }

  @override
  String get adminReposRemoveTitle => 'Ta bort paketförråd';

  @override
  String adminReposRemoveConfirm(String name) {
    return 'Är du säker på att du vill ta bort \"$name\"?';
  }

  @override
  String get adminReposRemove => 'Ta bort';

  @override
  String adminReposSaveFailed(String error) {
    return 'Kunde inte spara paketförråden: $error';
  }

  @override
  String get adminReposEmpty => 'Inga paketförråd har konfigurerats';

  @override
  String get adminReposEmptySubtitle =>
      'Lägg till ett paketförråd för att se vilka tillägg som finns';

  @override
  String get adminReposUnnamed => '(namnlös)';

  @override
  String get adminReposEditTitle => 'Redigera paketförråd';

  @override
  String get adminReposAddTitle => 'Lägg till paketförråd';

  @override
  String get adminReposUrl => 'Paketförrådets webbadress';

  @override
  String get adminReposNameHint => 'till exempel Jellyfin Stable';

  @override
  String get adminPluginSettingsInvalidUrl => 'Ogiltig URL';

  @override
  String get adminGeneralSettingsTitle => 'Allmänna inställningar';

  @override
  String get adminGeneralMetadataLanguage => 'Önskat metadataspråk';

  @override
  String get adminGeneralMetadataLanguageHint => 'till exempel sv, de, fr';

  @override
  String get adminGeneralMetadataCountry => 'Önskat land för metadata';

  @override
  String get adminGeneralMetadataCountryHint => 'till exempel SE, FI, US';

  @override
  String get adminGeneralLibraryScanConcurrency =>
      'Antal samtidiga biblioteksgenomsökningar';

  @override
  String get adminGeneralImageEncodingLimit =>
      'Högsta antal samtidiga bildkodningar';

  @override
  String get adminUnknownError => 'Okänt fel';

  @override
  String get adminBrowse => 'Bläddra';

  @override
  String get adminCloseBrowser => 'Stäng webbläsaren';

  @override
  String get adminNetworkingTitle => 'Nätverk';

  @override
  String get adminNetworkingRestartWarning =>
      'Ändringar av nätverksinställningar kan kräva omstart av servern.';

  @override
  String get adminNetworkingEnableHttps => 'Aktivera HTTPS';

  @override
  String get adminNetworkingAddressHint => 'till exempel 192.168.1.0/24';

  @override
  String get adminNetworkingKnownProxies => 'Kända proxyservrar';

  @override
  String get adminNetworkingProxyHint => 'till exempel 10.0.0.1';

  @override
  String get adminNetworkingWhitelist => 'Lista över tillåtna adresser';

  @override
  String get adminNetworkingBlacklist => 'Lista över blockerade adresser';

  @override
  String get adminNetworkingAddEntry => 'Lägg till post';

  @override
  String get adminBrandingTitle => 'Varumärke';

  @override
  String get adminBrandingLoginDisclaimer =>
      'Ansvarsfriskrivning för inloggning';

  @override
  String get adminBrandingLoginDisclaimerHint =>
      'HTML visas under inloggningsformuläret';

  @override
  String get adminBrandingCustomCss => 'Anpassad CSS';

  @override
  String get adminBrandingCustomCssHint =>
      'Anpassad CSS tillämpas på webbgränssnittet';

  @override
  String get adminBrandingEnableSplash => 'Aktivera startskärm';

  @override
  String get adminBrandingSplashUpload => 'Ladda upp bild';

  @override
  String get adminBrandingSplashUploaded => 'Startskärmen har uppdaterats';

  @override
  String get adminBrandingSplashUploadFailed =>
      'Kunde inte ladda upp startskärmen';

  @override
  String get adminBrandingSplashDeleted => 'Startskärmen har tagits bort';

  @override
  String get adminBrandingNoSplash => 'Ingen anpassad startskärm';

  @override
  String get adminPlaybackHwAccel => 'Hårdvaruacceleration';

  @override
  String get adminPlaybackHwAccelLabel => 'Hårdvaruacceleration';

  @override
  String get adminPlaybackEnableHwEncoding => 'Aktivera hårdvarukodning';

  @override
  String get adminPlaybackQsvDevice => 'QSV-enhet';

  @override
  String get adminPlaybackEnhancedNvdec => 'Aktivera förbättrad NVDEC-avkodare';

  @override
  String get adminPlaybackPreferNativeDecoder =>
      'Föredra systemets inbyggda hårdvaruavkodare';

  @override
  String get adminPlaybackColorDepth10Hevc => '10-bitars HEVC-avkodning';

  @override
  String get adminPlaybackColorDepth10Vp9 => '10-bitars VP9-avkodning';

  @override
  String get adminPlaybackColorDepth10HevcRext =>
      'HEVC RExt 8/10-bitars avkodning';

  @override
  String get adminPlaybackColorDepth12HevcRext =>
      'HEVC RExt 12-bitars avkodning';

  @override
  String get adminPlaybackHwEncodingSection => 'Hårdvarukodning';

  @override
  String get adminPlaybackAllowHevcEncoding => 'Tillåt HEVC-kodning';

  @override
  String get adminPlaybackAllowAv1Encoding => 'Tillåt AV1-kodning';

  @override
  String get adminPlaybackIntelLowPowerH264 =>
      'Aktivera Intels lågeffekts-H.264-kodare';

  @override
  String get adminPlaybackIntelLowPowerHevc =>
      'Aktivera Intels lågeffekts-HEVC-kodare';

  @override
  String get adminPlaybackToneMapping => 'Tonmappning';

  @override
  String get adminPlaybackEnableTonemapping => 'Aktivera tonmappning';

  @override
  String get adminPlaybackEnableVppTonemapping => 'Aktivera VPP-tonmappning';

  @override
  String get adminPlaybackEnableVtTonemapping =>
      'Aktivera VideoToolbox-tonmappning';

  @override
  String get adminPlaybackTonemappingAlgorithm => 'Algoritm för tonmappning';

  @override
  String get adminPlaybackTonemappingMode => 'Läge för tonmappning';

  @override
  String get adminPlaybackTonemappingRange => 'Omfång för tonmappning';

  @override
  String get adminPlaybackTonemappingDesat => 'Avmättnad vid tonmappning';

  @override
  String get adminPlaybackTonemappingPeak => 'Topp för tonmappning';

  @override
  String get adminPlaybackTonemappingParam => 'Parameter för tonmappning';

  @override
  String get adminPlaybackVppTonemappingBrightness =>
      'Ljusstyrka för VPP-tonmappning';

  @override
  String get adminPlaybackVppTonemappingContrast =>
      'Kontrast för VPP-tonmappning';

  @override
  String get adminPlaybackEncoderPreset => 'Förinställning för kodare';

  @override
  String get adminPlaybackH264Crf => 'CRF för H.264-kodning';

  @override
  String get adminPlaybackH265Crf => 'CRF för H.265 (HEVC)-kodning';

  @override
  String get adminPlaybackDeinterlaceMethod => 'Avflätningsmetod';

  @override
  String get adminPlaybackDeinterlaceDoubleRate =>
      'Fördubbla bildfrekvensen vid avflätning';

  @override
  String get adminPlaybackAudioSection => 'Ljud';

  @override
  String get adminPlaybackEnableAudioVbr => 'Aktivera VBR-kodning för ljud';

  @override
  String get adminPlaybackDownmixBoost => 'Förstärkning vid nedmixning av ljud';

  @override
  String get adminPlaybackDownmixAlgorithm =>
      'Algoritm för nedmixning till stereo';

  @override
  String get adminPlaybackMaxMuxingQueue => 'Max storlek på muxningskön';

  @override
  String get adminPlaybackAutoOption => 'Auto';

  @override
  String get adminPlaybackEncoding => 'Kodning';

  @override
  String get adminPlaybackEncodingThreads => 'Antal kodningstrådar';

  @override
  String get adminPlaybackFallbackFont => 'Aktivera reservteckensnitt';

  @override
  String get adminPlaybackFallbackFontPath => 'Sökväg till reservteckensnitt';

  @override
  String get adminPlaybackStreaming => 'Strömning';

  @override
  String get adminResumeVideo => 'Video';

  @override
  String get adminResumeAudiobooks => 'Ljudböcker';

  @override
  String get adminStreamingBitrateLimit =>
      'Högsta bithastighet för fjärrklienter (Mbit/s)';

  @override
  String get adminStreamingBitrateLimitHint =>
      'Lämna tomt eller 0 för obegränsat';

  @override
  String get adminTrickplayHwAccel => 'Aktivera hårdvaruacceleration';

  @override
  String get adminTrickplayHwEncoding => 'Aktivera hårdvarukodning';

  @override
  String get adminTrickplayKeyFrameOnly => 'Extrahera endast nyckelbilder';

  @override
  String get adminTrickplayKeyFrameOnlySubtitle =>
      'Snabbare men lägre noggrannhet';

  @override
  String get adminTrickplayNonBlocking => 'Icke-blockerande';

  @override
  String get adminTrickplayBlocking => 'Blockerande';

  @override
  String get adminTrickplayPriorityHigh => 'Hög';

  @override
  String get adminTrickplayPriorityAboveNormal => 'Över normal';

  @override
  String get adminTrickplayPriorityNormal => 'Normal';

  @override
  String get adminTrickplayPriorityBelowNormal => 'Under normal';

  @override
  String get adminTrickplayPriorityIdle => 'Endast vid inaktivitet';

  @override
  String get adminTrickplayImageSettings => 'Bildinställningar';

  @override
  String get adminTrickplayInterval => 'Intervall (ms)';

  @override
  String get adminTrickplayIntervalSubtitle => 'Hur ofta bildrutor hämtas';

  @override
  String get adminTrickplayWidthResolutionsHint =>
      'Kommaseparerade pixelbredder (t.ex. 320)';

  @override
  String get adminTrickplayQuality => 'Kvalitet';

  @override
  String get adminTrickplayQScale => 'Kvalitetsskala';

  @override
  String get adminTrickplayQScaleSubtitle =>
      'Lägre värden = bättre kvalitet, större filer';

  @override
  String get adminTrickplayJpegQuality => 'JPEG-kvalitet';

  @override
  String get adminTrickplayProcessing => 'Bearbetning';

  @override
  String get adminTasksEmpty => 'Inga schemalagda uppgifter hittades';

  @override
  String get adminTasksNoFilterMatch =>
      'Inga uppgifter matchar det aktuella filtret';

  @override
  String get adminTaskCancelling => 'Avbryter…';

  @override
  String get adminTaskRunning => 'Körs…';

  @override
  String get adminTaskNeverRun => 'Har aldrig körts';

  @override
  String get adminTaskStop => 'Stoppa';

  @override
  String get adminRunningTasks => 'Pågående uppgifter';

  @override
  String get adminTaskRun => 'Kör';

  @override
  String get adminTaskDetailLastExecution => 'Senaste körning';

  @override
  String get adminTaskDetailStarted => 'Starttid';

  @override
  String get adminTaskDetailEnded => 'Sluttid';

  @override
  String get adminTaskDetailDuration => 'Varaktighet';

  @override
  String get adminTaskDetailErrorLabel => 'Fel:';

  @override
  String adminTaskTriggerDaily(String time) {
    return 'Dagligen kl. $time';
  }

  @override
  String adminTaskTriggerWeekly(String day, String time) {
    return 'Varje $day kl. $time';
  }

  @override
  String get adminTaskTriggerStartup => 'När appen startar';

  @override
  String get adminTaskTriggerTypeDaily => 'Dagligen';

  @override
  String get adminTaskTriggerTypeWeekly => 'Varje vecka';

  @override
  String get adminTaskTriggerTypeInterval => 'Med jämna mellanrum';

  @override
  String get adminTaskTriggerIntervalLabel => 'Intervall';

  @override
  String get adminTaskTriggerEveryHour => 'Varje timme';

  @override
  String adminTaskTriggerHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count timmar',
      one: '1 timme',
    );
    return '$_temp0';
  }

  @override
  String get adminTaskTriggerTime => 'Tid';

  @override
  String get adminActivityJustNow => 'Just nu';

  @override
  String get adminActivityLastHour => 'Senaste timmen';

  @override
  String get adminActivityToday => 'I dag';

  @override
  String get adminActivityYesterday => 'I går';

  @override
  String get adminActivityOlder => 'Äldre';

  @override
  String adminActivityDaysAgo(int days) {
    return '$days d sedan';
  }

  @override
  String adminActivityHoursAgo(int hours) {
    return '$hours tim sedan';
  }

  @override
  String adminActivityMinutesAgo(int minutes) {
    return '$minutes min sedan';
  }

  @override
  String get adminActivityNow => 'nu';

  @override
  String adminActivityMinutesShort(int minutes) {
    return '$minutes min';
  }

  @override
  String adminActivityHoursShort(int hours) {
    return '$hours tim';
  }

  @override
  String adminActivityDaysShort(int days) {
    return '$days d';
  }

  @override
  String adminActivityDateShort(int month, int day) {
    return '$day/$month';
  }

  @override
  String get adminTrickplayDescription =>
      'Välj hur miniatyrbilder för förhandsvisning vid spolning ska skapas.';

  @override
  String get adminNetworkingPublicHttpsPort => 'Publik HTTPS-port';

  @override
  String get adminNetworkingBaseUrl => 'Bas-URL';

  @override
  String get adminNetworkingBaseUrlHint => 'till exempel /jellyfin';

  @override
  String get adminNetworkingPublicHttpPort => 'Publik HTTP-port';

  @override
  String get adminNetworkingRequireHttps => 'Kräv HTTPS';

  @override
  String get adminNetworkingRequireHttpsHint =>
      'Omdirigera alla externa anrop till HTTPS. Inställningen har ingen effekt om servern saknar ett giltigt certifikat.';

  @override
  String get adminNetworkingCertPassword => 'Certifikatlösenord';

  @override
  String get adminNetworkingEnableIpv4 => 'Aktivera IPv4';

  @override
  String get adminNetworkingEnableIpv6 => 'Aktivera IPv6';

  @override
  String get adminNetworkingLocalSubnets => 'LAN-nätverk';

  @override
  String get adminNetworkingRemoteIpFilterLabel =>
      'Filter för externa IP-adresser';

  @override
  String get adminPlaybackVaapiDevice => 'VA-API-enhet';

  @override
  String get adminPlaybackAutomatic => '0 = automatisk';

  @override
  String get adminPlaybackTranscodeTempPath =>
      'Sökväg för tillfälliga omkodningsfiler';

  @override
  String get adminPlaybackSegmentDeletion => 'Tillåt radering av segment';

  @override
  String get adminPlaybackSegmentKeep => 'Tid att behålla segment (sekunder)';

  @override
  String get adminPlaybackThrottleBuffering => 'Begränsa buffring';

  @override
  String get adminPlaybackThrottleDelay =>
      'Fördröjning för strypning (sekunder)';

  @override
  String get adminPlaybackEnableSubtitleExtraction =>
      'Tillåt extrahering av undertexter i realtid';

  @override
  String get adminResumeMinPct => 'Lägsta uppspelade andel för att återuppta';

  @override
  String get adminResumeMinPctSubtitle =>
      'Uppspelningspositionen sparas först när den här andelen har passerats';

  @override
  String get adminResumeMaxPct => 'Högsta uppspelade andel för att återuppta';

  @override
  String get adminResumeMaxPctSubtitle =>
      'När den här andelen har passerats markeras innehållet som färdigspelat';

  @override
  String get adminResumeMinDuration =>
      'Minsta speltid för att kunna återuppta (sekunder)';

  @override
  String get adminResumeMinDurationSubtitle =>
      'Objekt som är kortare än detta går inte att återuppta';

  @override
  String get adminTrickplayScanBehavior => 'Beteende vid genomsökning';

  @override
  String get adminTrickplayProcessPriority => 'Processprioritet';

  @override
  String get adminTrickplayTileWidth => 'Rutbredd';

  @override
  String get adminTrickplayTileHeight => 'Ruthöjd';

  @override
  String get adminTrickplayProcessThreads => 'Antal bearbetningstrådar';

  @override
  String get adminTrickplayWidthResolutions => 'Bildbredder';

  @override
  String get adminMetadataDefault => 'Standard';

  @override
  String get adminMetadataContentTypeUpdated => 'Innehållstyp uppdaterad';

  @override
  String adminMetadataContentTypeFailed(String error) {
    return 'Kunde inte uppdatera innehållstypen: $error';
  }

  @override
  String get adminGeneralSlowResponseThreshold =>
      'Tröskel för långsamt svar (ms)';

  @override
  String get adminGeneralEnableSlowResponse =>
      'Aktivera varningar om långsamma svar';

  @override
  String get adminGeneralQuickConnect => 'Aktivera Quick Connect';

  @override
  String get adminGeneralSectionServer => 'Server';

  @override
  String get adminGeneralSectionMetadata => 'Metadata';

  @override
  String get adminGeneralSectionPaths => 'Sökvägar';

  @override
  String get adminGeneralSectionPerformance => 'Prestanda';

  @override
  String get adminGeneralCachePath => 'Sökväg till cachen';

  @override
  String get adminGeneralMetadataPath => 'Metadatasökväg';

  @override
  String get adminGeneralServerName => 'Servernamn';

  @override
  String get adminGeneralDisplayLanguage => 'Föredraget visningsspråk';

  @override
  String get adminSettingsLoadFailed =>
      'Det gick inte att läsa in inställningarna';

  @override
  String adminChannelMappingsUpdateFailed(String error) {
    return 'Kunde inte uppdatera mappningarna: $error';
  }

  @override
  String adminTimeLimitDuration(String duration) {
    return 'Tidsgräns: $duration';
  }

  @override
  String get folders => 'Mappar';

  @override
  String get libraries => 'Bibliotek';

  @override
  String get syncPlay => 'SyncPlay';

  @override
  String get syncPlayDisabledTitle => 'SyncPlay är inaktiverat';

  @override
  String get syncPlayDisabledMessage =>
      'Aktivera SyncPlay i Inställningar för att använda synkroniserad uppspelning.';

  @override
  String get syncPlayServerUnsupportedTitle => 'Servern stöds inte';

  @override
  String get syncPlayServerUnsupportedMessage =>
      'SyncPlay kräver en Jellyfin-server. Den aktuella servern stöder inte det.';

  @override
  String get syncPlayGroupFallbackName => 'SyncPlay-grupp';

  @override
  String get syncPlayGroupTooltip => 'SyncPlay-grupp';

  @override
  String syncPlayParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count deltagare',
      one: '$count deltagare',
    );
    return '$_temp0';
  }

  @override
  String get syncPlayIgnoreWait => 'Hoppa över väntetiden';

  @override
  String get syncPlayIgnoreWaitSubtitle =>
      'Låt gruppen fortsätta medan den här enheten buffrar';

  @override
  String get syncPlayContinueLocallyNoWait =>
      'Fortsätt uppspelningen här utan att vänta på deltagare som ligger efter';

  @override
  String get syncPlayRepeat => 'Upprepa';

  @override
  String get syncPlayRepeatSubtitle => 'Upprepa ett objekt eller hela kön';

  @override
  String get syncPlayRepeatOne => 'En';

  @override
  String get syncPlayShuffleSubtitle =>
      'Spela upp kön i ordning eller blanda den';

  @override
  String get syncPlayShuffleModeShuffled => 'Blandad';

  @override
  String get syncPlayShuffleModeSorted => 'Sorterad';

  @override
  String get syncPlayParticipantYou => 'Du';

  @override
  String syncPlayGroupSubtitle(String participants, String detail) {
    return '$participants · $detail';
  }

  @override
  String get syncPlayNothingQueued => 'Inget i kön ännu';

  @override
  String get syncPlayOthersCanJoinHint =>
      'Andra kan ansluta sig via sin SyncPlay-skärm så länge gruppen finns kvar.';

  @override
  String get syncPlaySyncCurrentQueue => 'Synkronisera aktuell uppspelningskö';

  @override
  String get syncPlaySyncCurrentQueueSubtitle =>
      'Ersätt gruppens kö med det som spelas upp på den här enheten';

  @override
  String get syncPlayLeaveGroup => 'Lämna gruppen';

  @override
  String get syncPlayGroupQueue => 'Gruppkö';

  @override
  String syncPlayQueueItemFallback(int index) {
    return 'Objekt $index';
  }

  @override
  String get syncPlayPlayNow => 'Spela nu';

  @override
  String get syncPlayCreateNewGroup => 'Skapa en ny grupp';

  @override
  String get syncPlayCreateGroupSubtitle =>
      'Titta tillsammans med alla som ansluter';

  @override
  String get syncPlayGroupName => 'Gruppnamn';

  @override
  String get syncPlayDefaultGroupName => 'Min SyncPlay-grupp';

  @override
  String get syncPlayCreateGroup => 'Skapa grupp';

  @override
  String get syncPlayAvailableGroups => 'Tillgängliga grupper';

  @override
  String syncPlayAvailableGroupsCount(int count) {
    return 'Tillgängliga grupper · $count';
  }

  @override
  String get syncPlayNoGroupsAvailable => 'Inga grupper tillgängliga';

  @override
  String get syncPlayNoGroupsAvailableHint =>
      'Grupper som andra personer skapar på den här servern kommer att visas här.';

  @override
  String get syncPlayJoinGroupQuestion => 'Gå med i SyncPlay-gruppen?';

  @override
  String get syncPlayJoinGroupWarning =>
      'Att gå med i en SyncPlay-grupp kan ersätta din nuvarande uppspelningskö. Fortsätta?';

  @override
  String get syncPlayJoinReplacesQueueNote =>
      'Om du går med i en grupp kan det hända att din nuvarande uppspelningskö ersätts.';

  @override
  String get syncPlayJoin => 'Gå med';

  @override
  String get syncPlayStateIdle => 'Inaktiv';

  @override
  String get syncPlayStateWaiting => 'Väntar';

  @override
  String get syncPlayStatePaused => 'Pausad';

  @override
  String get syncPlayStatePlaying => 'Spelar';

  @override
  String syncPlayUserJoinedGroup(String userName) {
    return '$userName gick med i SyncPlay-gruppen';
  }

  @override
  String syncPlayUserLeftGroup(String userName) {
    return '$userName lämnade SyncPlay-gruppen';
  }

  @override
  String get syncPlayAccessDeniedTitle => 'Åtkomst till SyncPlay nekades';

  @override
  String get syncPlayAccessDeniedMessage =>
      'Du saknar åtkomst till ett eller flera objekt i den här SyncPlay-gruppen. Be gruppägaren kontrollera biblioteksbehörigheterna eller välja en annan kö.';

  @override
  String syncPlaySyncingPlaybackToGroup(String groupName) {
    return 'Synkar uppspelningen till $groupName';
  }

  @override
  String get voiceSearchUnavailable => 'Röstsökning är inte tillgänglig.';

  @override
  String get dolbyVisionDirectPlayFailedTitle =>
      'Direktuppspelning av Dolby Vision misslyckades';

  @override
  String get dolbyVisionDirectPlayFailedMessage =>
      'Direktuppspelningen av den här Dolby Vision-strömmen kunde inte starta. Vill du försöka igen med omkodning på servern?';

  @override
  String get retryWithTranscode => 'Försök igen med omkodning';

  @override
  String get dolbyVisionNotSupportedTitle => 'Dolby Vision stöds inte';

  @override
  String get dolbyVisionNotSupportedMessage =>
      'Den här enheten kan inte avkoda Dolby Vision-innehåll direkt. Spela upp i HDR10 eller begär omkodning på servern.';

  @override
  String get rememberMyChoice => 'Kom ihåg mitt val';

  @override
  String get playHdr10Fallback => 'Spela upp i HDR10';

  @override
  String get requestTranscode => 'Begär omkodning';

  @override
  String integrationRowsDiscoveredCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# rader hittade',
      one: '# rad hittad',
    );
    return '$_temp0';
  }

  @override
  String get seeAll => 'Se alla';

  @override
  String get noItems => 'Inga objekt';

  @override
  String get switchUser => 'Byt användare';

  @override
  String get remoteControl => 'Fjärrkontroll';

  @override
  String get mediaBarLoading => 'Läser in mediefältet…';

  @override
  String get mediaBarError => 'Det gick inte att läsa in mediefältet';

  @override
  String get offlineServerUnavailable =>
      'Ansluten till internet, men den aktuella servern är inte tillgänglig.';

  @override
  String get offlineNoInternet =>
      'Du är offline. Endast nedladdat innehåll är tillgängligt.';

  @override
  String get offlineFileNotAvailable => 'Filen är inte tillgänglig';

  @override
  String get offlineSwitchServer => 'Byt server';

  @override
  String get offlineSavedMedia => 'Nedladdningar';

  @override
  String get offlineBannerTitle => 'Du är offline';

  @override
  String get offlineBannerSubtitle => 'Visar dina nedladdningar';

  @override
  String get serverUnreachableBannerTitle => 'Kan inte nå din server';

  @override
  String get serverUnreachableBannerSubtitle =>
      'Spelar från nedladdningar tills den är tillbaka';

  @override
  String get castGoogleCast => 'Google Cast';

  @override
  String get castAirPlay => 'AirPlay';

  @override
  String get castDlna => 'DLNA';

  @override
  String get castRemotePlayback => 'Fjärruppspelning';

  @override
  String castControlFailed(String error) {
    return 'Cast-kontrollen misslyckades: $error';
  }

  @override
  String castKindControls(String kind) {
    return '$kind-kontroller';
  }

  @override
  String get castDeviceVolume => 'Enhetsvolym';

  @override
  String get castVolumeUnavailable => 'Inte tillgänglig';

  @override
  String castStopKind(String kind) {
    return 'Stoppa $kind';
  }

  @override
  String get audioLabel => 'Ljud';

  @override
  String get subtitlesLabel => 'Undertexter';

  @override
  String get pinConfirmTitle => 'Bekräfta PIN-koden';

  @override
  String get pinSetTitle => 'Ställ in PIN-kod';

  @override
  String get pinEnterTitle => 'Ange PIN-kod';

  @override
  String get pinReenterToConfirm => 'Ange din PIN-kod igen för att bekräfta';

  @override
  String pinEnterNDigit(int length) {
    return 'Ange en $length-siffrig PIN-kod';
  }

  @override
  String pinEnterYourNDigit(int length) {
    return 'Ange din $length-siffriga PIN-kod';
  }

  @override
  String get kidsMode => 'Barnläge';

  @override
  String get kidsModeSubtitle =>
      'Förenkla appen och kräv en PIN-kod för att lämna barnläget';

  @override
  String get kidsModeExit => 'Avsluta barnläget';

  @override
  String get kidsModeExitSubtitle =>
      'Ange din PIN-kod för att få tillgång till hela appen igen';

  @override
  String get kidsModeNoPin =>
      'Det finns ingen PIN-kod för Barnläge på den här enheten, så Barnläget förblir aktiverat. Du stänger av det genom att rensa appens data.';

  @override
  String get kidsShowsTitle => 'Mina program';

  @override
  String get kidsShowsSayIt => 'Säg det';

  @override
  String get kidsShowsSpellIt => 'Stav det';

  @override
  String get kidsShowsEmpty => 'Inga visningar här än';

  @override
  String get kidsSpellPickLetter => 'Välj en bokstav';

  @override
  String kidsSpellNoMatch(String letters) {
    return 'Inget som heter ”$letters”';
  }

  @override
  String get kidsSpellTryAnother =>
      'Prova en annan bokstav eller välj en av dessa';

  @override
  String get kidsMoviesTitle => 'Mina filmer';

  @override
  String get kidsMoviesEmpty => 'Inga filmer här ännu';

  @override
  String get kidsGamesTitle => 'Mina spel';

  @override
  String get kidsGamesEmpty => 'Inga spel här än';

  @override
  String kidsHomeGreeting(String name) {
    return 'Hej, $name!';
  }

  @override
  String kidsModeAsk(String names) {
    return 'Fråga $names';
  }

  @override
  String get kidsModeAskSubtitle =>
      'Skickar ett meddelande till dem om att stänga av Barnläge';

  @override
  String kidsModeAskOr(String first, String last) {
    return '$first eller $last';
  }

  @override
  String kidsModeAskWaiting(String names) {
    return 'Väntar på svar från $names';
  }

  @override
  String kidsModeAskYes(String title) {
    return '$title sa ja';
  }

  @override
  String kidsModeAskNo(String title) {
    return '$title sa inte nu';
  }

  @override
  String get kidsModeAskEnded => 'Ingen svarade. Du kan fråga igen senare.';

  @override
  String get kidsModeAskFailed => 'Meddelandet skickades inte. Försök igen.';

  @override
  String kidsAskTitle(String name) {
    return '$name vill lämna barnläget';
  }

  @override
  String kidsAskBody(String name) {
    return 'Genom att godkänna stängs Barnläge av på enheten som $name använder.';
  }

  @override
  String kidsAskApproved(String name) {
    return 'Barnläge stängs av för $name';
  }

  @override
  String kidsAskDenied(String name) {
    return 'Barnläge är aktiverat för $name';
  }

  @override
  String kidsAskAlreadyAnswered(String title) {
    return '$title har redan svarat';
  }

  @override
  String get kidsAskGone => 'Denna begäran har avslutats';

  @override
  String get kidsAskInKidsMode =>
      'Den här enheten är i Barnläge, så en vuxen måste svara på sin egen enhet.';

  @override
  String kidsModePinToSwitchUser(String name) {
    return 'Ange PIN-koden för barnläget för att växla till $name';
  }

  @override
  String get kidsPlayerWords => 'Text på skärmen';

  @override
  String get kidsPlayerAlmostDone => 'Nästan klar!';

  @override
  String get pinIncorrect => 'Felaktig PIN-kod';

  @override
  String pinTryAgainIn(String wait) {
    return 'För många försök. Försök igen om $wait.';
  }

  @override
  String get pinMismatch => 'PIN-koderna stämmer inte överens';

  @override
  String get pinForgot => 'Glömt PIN-koden?';

  @override
  String get pinClear => 'Rensa';

  @override
  String get pinBackspace => 'Backsteg';

  @override
  String get quickConnectAuthorized => 'Quick Connect-begäran godkänd.';

  @override
  String get quickConnectInvalidOrExpired =>
      'Quick Connect-koden är ogiltig eller har löpt ut.';

  @override
  String get quickConnectNotSupported =>
      'Quick Connect stöds inte på den här servern.';

  @override
  String get quickConnectAuthorizeFailed =>
      'Det gick inte att auktorisera Quick Connect-koden.';

  @override
  String get quickConnectDisabled =>
      'Quick Connect är inaktiverat på den här servern.';

  @override
  String get quickConnectForbidden =>
      'Ditt konto kan inte godkänna denna Quick Connect-begäran.';

  @override
  String get quickConnectNotFound =>
      'Quick Connect-koden hittades inte. Prova en ny kod.';

  @override
  String quickConnectFailedWithMessage(String message) {
    return 'Quick Connect misslyckades: $message';
  }

  @override
  String get quickConnectEnterCode => 'Ange kod';

  @override
  String get quickConnectAuthorize => 'Godkänn';

  @override
  String remoteCommandFailed(String error) {
    return 'Kommandot misslyckades: $error';
  }

  @override
  String get remoteControlTitle => 'Fjärrkontroll';

  @override
  String get remoteFailedToLoadSessions =>
      'Det gick inte att läsa in sessioner';

  @override
  String get remoteNoSessions => 'Det finns inga sessioner att fjärrstyra';

  @override
  String get remoteStartPlayback => 'Starta uppspelning på en annan enhet';

  @override
  String get unknownUser => 'Okänd';

  @override
  String get unknownItem => 'Okänd';

  @override
  String get remoteNothingPlaying => 'Inget spelas upp i den här sessionen';

  @override
  String get castingStarted => 'Castningen startade på den valda enheten';

  @override
  String castingFailed(String error) {
    return 'Kunde inte starta cast: $error';
  }

  @override
  String get noRemoteDevices => 'Inga fjärruppspelningsenheter tillgängliga.';

  @override
  String get noRemoteDevicesIos =>
      'Inga fjärruppspelningsenheter tillgängliga.\n\nPå iOS kan AirPlay-mål vara otillgängliga i simulatorn.';

  @override
  String get trackActionPlayNext => 'Spela härnäst';

  @override
  String get trackActionViewDetails => 'Visa detaljer';

  @override
  String get trackActionAddToQueue => 'Lägg till i kö';

  @override
  String get trackActionAddToPlaylist => 'Lägg till i spellista';

  @override
  String get trackActionCancelDownload => 'Avbryt nedladdning';

  @override
  String get trackActionDeleteFromPlaylist => 'Ta bort från spellistan';

  @override
  String get trackActionMoveUp => 'Flytta upp';

  @override
  String get trackActionMoveDown => 'Flytta ner';

  @override
  String get trackActionRemoveFromFavorites => 'Ta bort från favoriter';

  @override
  String get trackActionAddToFavorites => 'Lägg till i favoriter';

  @override
  String get trackActionGoToAlbum => 'Gå till albumet';

  @override
  String get trackActionGoToArtist => 'Gå till artisten';

  @override
  String trackActionDownloading(String name) {
    return 'Laddar ner $name...';
  }

  @override
  String get trackActionDeletedFile => 'Den nedladdade filen har tagits bort';

  @override
  String get trackActionDeleteFileFailed =>
      'Det gick inte att ta bort den nedladdade filen';

  @override
  String get shuffleBy => 'Blanda efter';

  @override
  String get shuffleLibrary => 'Bibliotek';

  @override
  String get shuffleGenre => 'Genre';

  @override
  String get posterDisplayTitle => 'Visa';

  @override
  String get posterImageType => 'Bildtyp';

  @override
  String get imageTypePoster => 'Affisch';

  @override
  String get imageTypeThumbnail => 'Miniatyrbild';

  @override
  String get imageTypeBanner => 'Baner';

  @override
  String get playlistAddFailed =>
      'Det gick inte att lägga till objektet i spellistan';

  @override
  String get playlistCreateFailed => 'Det gick inte att skapa spellista';

  @override
  String get playlistNew => 'Ny spellista';

  @override
  String get playlistCreate => 'Skapa';

  @override
  String get playlistCreateNew => 'Skapa ny spellista';

  @override
  String get playlistNoneFound => 'Inga spellistor hittades';

  @override
  String get addToPlaylist => 'Lägg till i spellista';

  @override
  String get removeFromPlaylist => 'Ta bort från spellistan';

  @override
  String removeFromPlaylistConfirm(String item, String playlist) {
    return 'Ta bort $item från $playlist?';
  }

  @override
  String get removeFromPlaylistFailed =>
      'Det gick inte att ta bort från spellistan';

  @override
  String get lyricsNotAvailable => 'Inga låttexter tillgängliga';

  @override
  String get upNext => 'Näst på tur';

  @override
  String get playNext => 'Spela härnäst';

  @override
  String get stillWatchingContent =>
      'Uppspelningen har pausats. Tittar du fortfarande?';

  @override
  String get stillWatchingStop => 'Stoppa';

  @override
  String get stillWatchingContinue => 'Fortsätt';

  @override
  String skipSegment(String segment) {
    return 'Hoppa över $segment';
  }

  @override
  String get liveTv => 'Direktsänd TV';

  @override
  String get continueWatchingAndNextUp => 'Fortsätt titta och Näst på tur';

  @override
  String downloadingBatchProgress(int current, int total, String fileName) {
    return 'Laddar ner $current/$total — $fileName';
  }

  @override
  String downloadingFile(String fileName) {
    return 'Laddar ner $fileName';
  }

  @override
  String get nextEpisode => 'Nästa avsnitt';

  @override
  String get moreFromThisSeason => 'Mer från den här säsongen';

  @override
  String get playerTooltipPlaybackSpeed => 'Uppspelningshastighet';

  @override
  String get playerTooltipCastControls => 'Cast-kontroller';

  @override
  String get playerTooltipPlaybackQuality => 'Bithastighet';

  @override
  String get playerTooltipEnterFullscreen => 'Öppna helskärm';

  @override
  String get playerTooltipExitFullscreen => 'Avsluta helskärm';

  @override
  String get playerTooltipFloatOnTop => 'Visa överst';

  @override
  String get playerTooltipExitFloatOnTop => 'Sluta visa överst';

  @override
  String get playerTooltipPictureInPicture => 'Bild-i-bild';

  @override
  String get playerTooltipExitPictureInPicture => 'Avsluta bild-i-bild-läget';

  @override
  String get playerPlayingInPictureInPicture => 'Spelas upp i bild-i-bild-läge';

  @override
  String get playerTooltipLockLandscape => 'Lås till liggande läge';

  @override
  String get playerTooltipUnlockOrientation => 'Tillåt rotation';

  @override
  String get playerTooltipPrevious => 'Föregående';

  @override
  String get playerTooltipSeekBack => 'Spola bakåt';

  @override
  String get playerTooltipSeekForward => 'Spola framåt';

  @override
  String get playerTooltipMinimize => 'Minimera spelaren';

  @override
  String get miniPlayerOpenPlayer => 'Öppna spelaren';

  @override
  String get contextMenuMarkWatched => 'Markera som sedd';

  @override
  String get contextMenuMarkUnwatched => 'Markera som ej sedd';

  @override
  String get contextMenuAddToFavorites => 'Lägg till i favoriter';

  @override
  String get contextMenuRemoveFromFavorites => 'Ta bort från favoriter';

  @override
  String get contextMenuGoToSeason => 'Gå till säsong';

  @override
  String get contextMenuGoToSeries => 'Gå till serien';

  @override
  String get contextMenuHideFromContinueWatching => 'Dölj från Fortsätt titta';

  @override
  String get contextMenuHideFromNextUp => 'Dölj från Näst på tur';

  @override
  String get contextMenuAddToCollection => 'Lägg till i samling';

  @override
  String get contextMenuRemoveFromCollection => 'Ta bort från samlingen';

  @override
  String removeFromCollectionConfirm(String item, String collection) {
    return 'Ta bort $item från $collection? Objektet finns kvar i ditt bibliotek.';
  }

  @override
  String get removeFromCollectionFailed =>
      'Det gick inte att ta bort från samlingen';

  @override
  String get settingsAdministrationSubtitle =>
      'Öppna serveradministrationspanelen';

  @override
  String get settingsDynamicContent => 'Dynamiskt innehåll';

  @override
  String get settingsDynamicContentSubtitle =>
      'Mediefält och visuella överlägg';

  @override
  String get settingsAboutSubtitle =>
      'Appversion, juridisk information och medverkande';

  @override
  String get settingsSortServersBy => 'Sortera servrar efter';

  @override
  String get settingsLastUsed => 'Senast använd';

  @override
  String get settingsAlphabetical => 'Alfabetisk';

  @override
  String get settingsAllowSelfSignedCerts => 'Tillåt självsignerade certifikat';

  @override
  String get settingsAllowSelfSignedCertsSubtitle =>
      'Lita på servrar som använder självsignerade TLS-certifikat eller certifikat från en privat CA. Aktivera bara för servrar du själv styr. Det här inaktiverar certifikatvalidering för alla anslutningar.';

  @override
  String get untrustedServerCertificate =>
      'Den här serverns certifikat är inte betrott. Om det är din egen server och den använder ett självsignerat eller privat certifikat kan du godkänna det här.';

  @override
  String get clientCertTitle => 'Klientcertifikat';

  @override
  String clientCertHost(String host) {
    return 'Certifikat för $host';
  }

  @override
  String get clientCertChooseFile => 'Välj fil';

  @override
  String get clientCertPassword => 'Lösenord för certifikatet';

  @override
  String get clientCertStartUpload => 'Skicka från telefonen';

  @override
  String get clientCertUploadHint =>
      'Skanna den här koden med din mobil, eller öppna adressen i webbläsaren, välj sedan filen och ange lösenordet.';

  @override
  String get clientCertStopUpload => 'Sluta vänta';

  @override
  String get clientCertNoFileData =>
      'Det gick inte att läsa filen. Försök igen.';

  @override
  String get clientCertPickFailed => 'Det gick inte att öppna filväljaren.';

  @override
  String get clientCertUploadFailed =>
      'Det gick inte att öppna uppladdningssidan. Försök igen.';

  @override
  String get clientCertNoSecureStorage =>
      'Den här enheten har inget säkert lagringsutrymme, så certifikatet kan inte sparas. Under Linux ska du installera libsecret och försöka igen.';

  @override
  String get clientCertDecodeFailed =>
      'Det gick inte att läsa den filen som ett certifikat. Se till att den har filändelsen .p12 eller .pfx.';

  @override
  String get clientCertWrongPassword =>
      'Det lösenordet låser inte upp det här certifikatet.';

  @override
  String get clientCertRequired =>
      'Den här servern kräver ett klientcertifikat (mTLS). Lägg till ett för den här värden för att fortsätta.';

  @override
  String clientCertExpired(String date) {
    return 'Certifikatet för denna server löpte ut den $date. Byt ut det för att kunna fortsätta.';
  }

  @override
  String get clientCertAddButton => 'Lägg till klientcertifikat';

  @override
  String get settingsClientCertificates => 'Klientcertifikat';

  @override
  String get settingsClientCertificatesSubtitle =>
      'Certifikat som den här appen visar upp för servrar som kräver ett sådant (mTLS)';

  @override
  String get clientCertSubject => 'Ämne';

  @override
  String clientCertExpires(String date) {
    return 'Går ut $date';
  }

  @override
  String get clientCertReplace => 'Ersätt';

  @override
  String get clientCertAdd => 'Lägg till certifikat';

  @override
  String get clientCertAddHostPrompt =>
      'Vilken server ska använda klientcertifikatet?';

  @override
  String get itemBlockedByParentalControls => 'Det här finns inte tillgängligt';

  @override
  String get blockedRatingsCeilingHint =>
      'Om du blockerar en åldersklassificering blockeras även alla högre åldersklassificeringar.';

  @override
  String get blockedRatingsUnrankedSection => 'Blockerar endast sig själv';

  @override
  String get settingsHomePage => 'Startsida';

  @override
  String get settingsTwentyFourHourClock => '24-timmarsklocka';

  @override
  String get settingsTwentyFourHourClockSubtitle =>
      'Visa klockslag i 24-timmarsformat överallt i appen';

  @override
  String get settingsDateFormat => 'Datumformat';

  @override
  String get settingsDateFormatDescription =>
      'Välj mellan månad-dag, dag-månad eller lokala standardinställningar för kalender- och utgivningsdatum';

  @override
  String get dateFormatSystem => 'Standardinställning för språk';

  @override
  String get dateFormatMonthDay => 'Månad/dag (nov 10)';

  @override
  String get dateFormatDayMonth => 'Dag/månad (10 nov)';

  @override
  String get settingsShowShuffleButtonInNavigation =>
      'Visa knappen Överraska mig i navigeringsfältet';

  @override
  String get settingsShowGenresButtonInNavigation =>
      'Visa genreknappen i navigeringsfältet';

  @override
  String get settingsShowFavoritesButtonInNavigation =>
      'Visa favoritknappen i navigeringsfältet';

  @override
  String get settingsShowLiveTvButtonInNavigation =>
      'Visa knappen ”Live-TV” i navigeringsfältet när servern har ett Live-TV-bibliotek';

  @override
  String get settingsShowLibrariesButtonInNavigation =>
      'Visa biblioteksknappen i navigeringsfältet';

  @override
  String get settingsShowSeerrButtonInNavigation =>
      'Visa Seerr-knappen i navigeringsfältet';

  @override
  String get settingsAlwaysExpandNavbarLabels =>
      'Visa alltid textetiketter i det övre navigeringsfältet';

  @override
  String get settingsLibraryVisibilitySubtitle =>
      'Välj vilka bibliotek som ska visas på startskärmen. Starta om Moonfin för att ändringarna ska börja gälla.';

  @override
  String get settingsMediaBarAndLocalPreviews =>
      'Mediefält och lokala förhandsvisningar';

  @override
  String get settingsVisualOverlays => 'Visuella överlägg';

  @override
  String get settingsSeasonalSurprise => 'Säsongsbetonad överraskning';

  @override
  String get useNativeEmulator => 'Inbyggd emulering';

  @override
  String get useNativeEmulatorSubtitle =>
      'Spela spel med inbyggda kärnor istället för webbspelaren EmulatorJS';

  @override
  String get emulatorCores => 'Emulatorkärnor';

  @override
  String get emulatorCoresSubtitle =>
      'Ladda ner system för att spela spel direkt';

  @override
  String get emulatorCoresDescription =>
      'Välj vilka system du vill installera. Kärnorna tillhandahålls av Libretro-projektet och gör det möjligt att köra spel direkt istället för i en webbläsarvy.';

  @override
  String get emulatorCoreDownloading => 'Laddar ner';

  @override
  String get emulatorCoreUnavailable => 'Finns inte för den här enheten';

  @override
  String get emulatorCoreDownloadFailed =>
      'Det gick inte att ladda ner kärnan. Kontrollera din anslutning och försök igen.';

  @override
  String emulatorCoreResetSettings(String system) {
    return 'Återställ standardinställningarna för $system';
  }

  @override
  String get emulatorCoreSettingsReset =>
      'Inställningarna har återställts till standardvärdena.';

  @override
  String get emulatorCoreResetSettingsFailed =>
      'Det gick inte att återställa inställningarna. Kontrollera din anslutning och försök igen.';

  @override
  String get downloadedGames => 'Nedladdade spel';

  @override
  String get downloadedGamesSubtitle =>
      'Frigör utrymme som upptas av spelfiler';

  @override
  String get downloadedGamesDescription =>
      'Spelen kopieras till den här enheten innan de spelas. Ta bort de spel du har spelat klart för att frigöra utrymme. Spelstatusen sparas på servern och raderas inte.';

  @override
  String get downloadedGamesEmpty =>
      'Inga spel har laddats ner till den här enheten än.';

  @override
  String downloadedGamesTotal(int count, String size) {
    return '$count spel, $size';
  }

  @override
  String get removeAllDownloadedGames => 'Ta bort alla';

  @override
  String removeDownloadedGameConfirm(String title) {
    return 'Ta bort $title från den här enheten? Den kommer att laddas ner igen nästa gång du spelar den.';
  }

  @override
  String get removeAllDownloadedGamesConfirm =>
      'Vill du ta bort alla nedladdade spel från den här enheten? De kommer att laddas ner igen nästa gång du spelar dem.';

  @override
  String get settingsHigh => 'Hög';

  @override
  String get settingsLow => 'Låg';

  @override
  String get settingsCustomPath => 'Anpassad sökväg';

  @override
  String get settingsEnterDownloadFolderPath =>
      'Ange sökväg för nedladdningsmapp';

  @override
  String get settingsConcurrentDownloads => 'Samtidiga nedladdningar';

  @override
  String get settingsConcurrentDownloadsDescription =>
      'Maximalt antal objekt att ladda ner på en gång.';

  @override
  String get settingsAppInfo => 'APPINFO';

  @override
  String get settingsReportAnIssue => 'Rapportera ett problem';

  @override
  String get settingsReportAnIssueSubtitle =>
      'Öppna ärendehanteraren på GitHub';

  @override
  String get settingsJoinDiscord => 'Gå med i Discord';

  @override
  String get settingsJoinDiscordSubtitle =>
      'Chatta med andra Moonfin-användare';

  @override
  String get settingsJoinTheDiscord => 'Gå med i Discord';

  @override
  String get settingsSupportMoonfin => 'Stöd Moonfin';

  @override
  String get settingsSupportMoonfinSubtitle => 'Bjud utvecklaren på en kaffe';

  @override
  String get settingsLegal => 'JURIDISK INFORMATION';

  @override
  String get settingsLicenses => 'Licenser';

  @override
  String get settingsOpenSourceLicenseNotices =>
      'Licensinformation för programvara med öppen källkod';

  @override
  String get settingsPrivacyPolicy => 'Sekretesspolicy';

  @override
  String get settingsPrivacyPolicySubtitle => 'Hur Moonfin hanterar dina data';

  @override
  String get settingsCheckForUpdates => 'Sök efter uppdateringar';

  @override
  String get settingsCheckForUpdatesSubtitle =>
      'Sök efter den senaste versionen av Moonfin';

  @override
  String get settingsBoth => 'Båda';

  @override
  String get settingsShuffleContentTypeFilter => 'Innehållstyper vid blandning';

  @override
  String get settingsAudioPreferencesSubtitle =>
      'Inställningar för ljudspår, ljudbearbetning och direktöverföring';

  @override
  String get settingsAutomationAndQueueSubtitle =>
      'Automatisk uppspelning och uppspelningsordning';

  @override
  String get settingsSyncplaySubtitle =>
      'Titta tillsammans med vänner på servern med synkroniserad uppspelning';

  @override
  String get settingsSkipIntrosAndOutros =>
      'Hoppa över intron och avslutningar?';

  @override
  String settingsMediaSegmentTypeAction(String segment) {
    return 'Segment: $segment';
  }

  @override
  String get settingsMediaSegmentCountdown => 'Nedräkning för mediesegment';

  @override
  String get settingsProgressBar => 'Förloppsindikator';

  @override
  String get settingsTimer => 'Timer';

  @override
  String get settingsNone => 'Ingen';

  @override
  String get settingsSkipButtonAutoHide =>
      'Dölj knappen ”Hoppa över” automatiskt';

  @override
  String get settingsSkipButtonAutoHideDescription =>
      'Dölj automatiskt knappen för att hoppa över intro och outro efter några sekunder.';

  @override
  String get settingsPromptUser => 'Fråga användaren';

  @override
  String get settingsSkip => 'Hoppa över';

  @override
  String get settingsDoNothing => 'Gör ingenting';

  @override
  String get settingsMaxBitrateDescription =>
      'Begränsa strömningsbithastigheten. Innehåll över denna tröskel kommer att omkodas för att passa.';

  @override
  String get settingsMaxResolutionDescription =>
      'Begränsa den maximala upplösningen som spelaren kommer att begära. Innehåll med högre upplösning kommer att omkodas ned.';

  @override
  String get settingsPlayerZoomDescription =>
      'Välj hur videon anpassas till skärmen. ”Zooma för att fylla bilden” förstorar bilden så att den fyller skärmen och beskär kanterna. Svarta fält identifieras inte automatiskt.';

  @override
  String get settingsPlaybackEngineAndroidTv =>
      'Uppspelningsmotor (Android TV)';

  @override
  String get settingsPlaybackEngineAndroidTvDescription =>
      'Välj standarduppspelningsmotorn på Android TV-enheter. Ändringar gäller för nästa uppspelningssession.';

  @override
  String get settingsPlaybackEngineMedia3Recommended =>
      'Media3 (rekommenderas)';

  @override
  String get settingsPlaybackEngineMpvLegacy => 'mpv (äldre)';

  @override
  String get settingsRedetectDisplay => 'Identifiera skärmen på nytt';

  @override
  String get settingsRedetectDisplayDescription =>
      'Fråga TV:n igen vilka HDR-format den stöder. Använd detta om titlar i Dolby Vision eller HDR10 omkodas efter att TV:n eller mottagaren har slagits på sent.';

  @override
  String get settingsDisplayIsSdr => 'Min TV har inte HDR';

  @override
  String get settingsDisplayIsSdrDescription =>
      'Ange att skärmen saknar HDR-stöd. Använd bara detta om identifieringen upprepade gånger hittar HDR-format som tv:n inte kan visa.';

  @override
  String settingsDisplayRedetected(String formats) {
    return 'Skärmen har upptäckts på nytt: $formats';
  }

  @override
  String get settingsDisplayNoHdrDetected => 'Inga HDR-format har upptäckts';

  @override
  String get settingsDisplayMarkedSdr => 'Skärmen har sparats som SDR-skärm';

  @override
  String get settingsDolbyVisionFallback => 'Reservalternativ för Dolby Vision';

  @override
  String get settingsDolbyVisionFallbackDescription =>
      'Beteende för Dolby Vision-titlar på enheter utan Dolby Vision-avkodning.';

  @override
  String get settingsAskEachTime => 'Fråga varje gång';

  @override
  String get settingsPreferHdr10Fallback => 'Föredra HDR10';

  @override
  String get settingsPreferServerTranscode => 'Föredra omkodning på servern';

  @override
  String get settingsDolbyVisionProfile7DirectPlay =>
      'Direktuppspelning av Dolby Vision-profil 7';

  @override
  String get settingsDolbyVisionProfile7DirectPlayDescription =>
      'Välj om strömmar med Dolby Vision-profil 7 och ett förbättringslager ska spelas upp direkt.';

  @override
  String get settingsAutoAftkrtEnabled => 'Auto';

  @override
  String get settingsEnabledOnThisDevice => 'Aktiverad';

  @override
  String get settingsDisabledPreferTranscode => 'Av';

  @override
  String get settingsResumeRewindDescription =>
      'Hur många sekunder ska spelaren spola tillbaka när du återupptar uppspelningen från Fortsätt titta eller ett objekts detaljsida?';

  @override
  String get settingsUnpauseRewindDescription =>
      'Hur många sekunder ska spelaren spola tillbaka när du återupptar uppspelningen efter en paus?';

  @override
  String get settingsSkipBackLengthDescription =>
      'Hur många sekunder spelaren hoppar bakåt när du trycker på knappen för bakåtspolning.';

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
      'Hur många sekunder spelaren hoppar framåt när du trycker på knappen för framåtspolning.';

  @override
  String get settingsHideControlsAfter => 'Dölj kontrollerna efter';

  @override
  String get settingsHideControlsAfterDescription =>
      'Hur länge spelkontrollerna visas på skärmen efter att du senast tryckt på en knapp, pekat eller rört musen.';

  @override
  String get settingsHdrControlsDimming => 'Tona ned kontrollerna i HDR';

  @override
  String get settingsHdrControlsDimmingDescription =>
      'Vitt ser betydligt ljusare ut intill HDR-video. Inställningen avgör hur mycket kontrollerna tonas ned under uppspelningen.';

  @override
  String get settingsBitstreamAc3ToExternalDecoder =>
      'Skicka AC3-ljudet oförändrat till en extern avkodare';

  @override
  String get settingsCinemaMode => 'Bioläge';

  @override
  String get settingsCinemaModeSubtitle =>
      'Spela upp trailrar och förfilmer före huvudfilmen';

  @override
  String get settingsCinemaModeEpisodes => 'Biografläge för avsnitt';

  @override
  String get settingsCinemaModeEpisodesSubtitle =>
      'Spela även upp förfilmer före tv-avsnitt';

  @override
  String get settingsNextUpDisplayDescription =>
      'Utökad visar ett stort kort med avsnittsbild och beskrivning. Minimal visar en liten nedräkning. Med Inaktiverad visas inget meddelande.';

  @override
  String get settingsShort => 'Kort';

  @override
  String get settingsLong => 'Lång';

  @override
  String get settingsVeryLong => 'Mycket lång';

  @override
  String get settingsVideoStartDelay => 'Videostartfördröjning';

  @override
  String settingsMillisecondsValue(int value) {
    return '$value ms';
  }

  @override
  String get settingsLiveTvDirect => 'Direktsänd TV – direktuppspelning';

  @override
  String get settingsLiveTvDirectSubtitle =>
      'Aktivera direktuppspelning för live-tv';

  @override
  String get settingsOpenGroups => 'Öppna Titta tillsammans';

  @override
  String get settingsOpenGroupsSubtitle =>
      'Starta en tittargrupp eller gå med i en som redan är igång';

  @override
  String get settingsSyncplayEnabled => 'Titta tillsammans';

  @override
  String get settingsSyncplayEnabledSubtitle =>
      'Titta tillsammans med vänner på servern med synkroniserad uppspelning';

  @override
  String get settingsSyncplayButton => 'Visa knappen för Watch Parties';

  @override
  String get settingsSyncplayButtonSubtitle =>
      'Visa knappen Titta tillsammans i navigeringsfältet';

  @override
  String get settingsSyncplayAdvancedCorrection => 'Avancerad korrigering';

  @override
  String get settingsSyncplayAdvancedCorrectionSubtitle =>
      'Fördröjningar och extra tidsförskjutning';

  @override
  String get settingsSyncplaySyncCorrection => 'Synkroniseringskorrigering';

  @override
  String get settingsSyncplaySyncCorrectionSubtitle =>
      'Håll enhetens uppspelning synkroniserad med resten av gruppen';

  @override
  String get settingsSyncplaySpeedToSync =>
      'Justera hastigheten för att synkronisera';

  @override
  String get settingsSyncplaySpeedToSyncSubtitle =>
      'Spela lite snabbare eller långsammare för att hinna ikapp';

  @override
  String get settingsSyncplaySkipToSync => 'Hoppa framåt för att synkronisera';

  @override
  String get settingsSyncplaySkipToSyncSubtitle =>
      'Hoppa framåt när uppspelningen ligger för långt efter';

  @override
  String get settingsSyncplayMinimumSpeedDelay =>
      'Minsta tidsavvikelse för hastighetsjustering';

  @override
  String get settingsSyncplayMaximumSpeedDelay =>
      'Största tidsavvikelse för hastighetsjustering';

  @override
  String get settingsSyncplaySpeedDuration => 'Tid med justerad hastighet';

  @override
  String get settingsSyncplayMinimumSkipDelay =>
      'Minsta tidsavvikelse för att hoppa framåt';

  @override
  String get settingsSyncplayExtraOffset =>
      'Extra tidsförskjutning för SyncPlay';

  @override
  String get onNow => 'Sänds nu';

  @override
  String get collections => 'Samlingar';

  @override
  String get lastPlayed => 'Senast spelade';

  @override
  String libraryNameWithServer(String libraryName, String serverName) {
    return '$libraryName ($serverName)';
  }

  @override
  String latestLibraryName(String libraryName) {
    return 'Nyligen tillagt i $libraryName';
  }

  @override
  String recentlyReleasedLibraryName(String libraryName) {
    return 'Nyligen släppt i $libraryName';
  }

  @override
  String get autoplayNextEpisode => 'Spela nästa avsnitt automatiskt';

  @override
  String get autoplayNextEpisodeSubtitle =>
      'Spela automatiskt nästa avsnitt när det finns tillgängligt.';

  @override
  String get skipSilenceTitle => 'Hoppa över tystnaden';

  @override
  String get skipSilenceSubtitle =>
      'Hoppa automatiskt över tysta ljudavsnitt när strömmen stöder det.';

  @override
  String get allowExternalAudioEffectsTitle => 'Tillåt externa ljudeffekter';

  @override
  String get allowExternalAudioEffectsSubtitle =>
      'Låt equalizer- och effektappar (t.ex. Wavelet) koppla in sig på Media3-uppspelningssessioner.';

  @override
  String get disableTunnelingTitle => 'Inaktivera tunnling';

  @override
  String get disableTunnelingSubtitle =>
      'Tvinga fram uppspelning utan tunnling. Det kan hjälpa om ljudet eller bilden bryts när tunnling används.';

  @override
  String get enableTunnelingTitle => 'Aktivera tunnling';

  @override
  String get enableTunnelingSubtitle =>
      'Avancerat. Skickar ljud och video via en kopplad hårdvaruväg. Avstängt som standard eftersom det orsakar ljud-/videobortfall på vissa enheter.';

  @override
  String get mapDolbyVisionP7Title =>
      'Spela alltid upp Dolby Vision Profil 7 som HDR10';

  @override
  String get mapDolbyVisionP7Subtitle =>
      'Hoppa över konverteringen till profil 8 och omvandla Dolby Vision-strömmar med profil 7 till HDR10-kompatibelt HEVC. Använd detta om de konverterade strömmarna ser fel ut.';

  @override
  String get stripDolbyVisionHdr10PlusTitle =>
      'Spela upp Dolby Vision med HDR10+ som HDR10+';

  @override
  String get stripDolbyVisionHdr10PlusSubtitle =>
      'Ta bort Dolby Vision-lagret från videor som även har HDR10+. Aktivera den här inställningen om dessa videor spelas upp med ljud men med svart skärm.';

  @override
  String get subtitlesUseEmbeddedStyles => 'Använd inbyggda undertextstilar';

  @override
  String get subtitlesUseEmbeddedStylesSubtitle =>
      'Använd färger, teckensnitt och positionering som är inbäddade i undertextspåret. Inaktivera för att använda dina egna stilinställningar i stället.';

  @override
  String get subtitlesUseEmbeddedFontSizes =>
      'Använd undertextspårets inbyggda teckenstorlekar';

  @override
  String get subtitlesUseEmbeddedFontSizesSubtitle =>
      'Använd de teckenstorlekar som är inbäddade i undertextspåret. Inaktivera för att använda undertextstorleken från dina stilinställningar.';

  @override
  String get showMediaDetailsOnLibraryPage => 'Visa mediedetaljer';

  @override
  String get showMediaDetailsOnLibraryPageDescription =>
      'Visa detaljer om det valda objektet högst upp på bibliotekssidorna.';

  @override
  String get libraryCardTitles => 'Rubriker under affischer';

  @override
  String get libraryCardTitlesDescription =>
      'Visa varje objekts titel och information under dess omslagsbild i bibliotekets rutnät.';

  @override
  String get useDetailedSubHeadings => 'Använd detaljerade underrubriker';

  @override
  String get useDetailedSubHeadingsDescription =>
      'Visa en detaljerad eller minimal underrad på bibliotekssidorna.';

  @override
  String get savedThemesDeleteDialogTitle => 'Ta bort sparat tema?';

  @override
  String savedThemesDeleteDialogMessage(String themeName) {
    return 'Ta bort \"$themeName\" från den här enhetens cache?';
  }

  @override
  String get themeStore => 'Temabutik';

  @override
  String get themeStoreSubtitle =>
      'Bläddra bland och spara teman från communityn';

  @override
  String get themeStoreDescription =>
      'Spara ett tema för att använda det som dina andra sparade teman.';

  @override
  String get themeStoreEmpty => 'Inga teman är tillgängliga just nu.';

  @override
  String get themeStoreLoadFailed =>
      'Kunde inte läsa in Temabutiken. Kontrollera anslutningen och försök igen.';

  @override
  String get themeStoreSave => 'Spara';

  @override
  String get themeStoreSaveAndApply => 'Spara och använd';

  @override
  String get themeStoreSaved => 'Sparat';

  @override
  String get themeStoreInvalidMessage => 'Det här temat kunde inte läsas in.';

  @override
  String get themeStoreNetworkErrorMessage =>
      'Det gick inte att ladda detta tema. Kontrollera din nätverksanslutning och försök igen.';

  @override
  String themeStoreSavedMessage(String themeName) {
    return '\"$themeName\" har sparats.';
  }

  @override
  String savedThemesDeletedMessage(String themeName) {
    return '\"$themeName\" har tagits bort från den här enheten.';
  }

  @override
  String savedThemesDeleteFailedMessage(String themeName) {
    return 'Kunde inte ta bort \"$themeName\".';
  }

  @override
  String get savedThemesTitle => 'Sparade teman';

  @override
  String get savedThemesEmpty =>
      'Inga sparade teman hittades för den här servern.';

  @override
  String get savedThemesListDescription =>
      'Teman som kommer från din server samt teman som du har sparat från temabutiken. Här kan du endast ta bort teman som du har laddat ner från temabutiken.';

  @override
  String savedThemesCurrentThemeId(String themeId) {
    return '$themeId • Används nu';
  }

  @override
  String get savedThemesDeleteTooltip => 'Ta bort sparat tema';

  @override
  String get savedThemesManageSubtitle =>
      'Hantera teman som har laddats ner från tillägget till den här enheten';

  @override
  String get themePreview => 'Förhandsgranskning';

  @override
  String get themePreviewKeep => 'Behåll';

  @override
  String get themePreviewRevert => 'Återställ';

  @override
  String themeLayoutPromptTitle(String themeName) {
    return '$themeName har en egen layout';
  }

  @override
  String themeLayoutPromptMessage(String settings) {
    return 'Vill du använda temats layout även på den här enheten? Följande inställningar ändras: $settings.';
  }

  @override
  String get themeLayoutUse => 'Använd den layouten';

  @override
  String get themeLayoutKeepMine => 'Behåll min layout';

  @override
  String get themeLayoutRestore => 'Återställ föregående layout';

  @override
  String get themeLayoutScreens => 'Layout för informationssida';

  @override
  String get themeLayoutMediaBar => 'Mediefältets layout';

  @override
  String get themeScreenLayouts => 'Använd temats layout';

  @override
  String themeMediaBarLayoutSubtitle(String themeName) {
    return '$themeName placerar ut mediefältet på sitt eget sätt, i stället för läget ovan';
  }

  @override
  String themeScreenLayoutsSubtitle(String themeName) {
    return '$themeName formger den här sidan på sitt eget sätt, i stället för stilen ovan';
  }

  @override
  String get themeEditor => 'Temaredigerare';

  @override
  String get themeEditorSubtitle =>
      'Öppna Moonfins temaredigerare i webbläsaren';

  @override
  String get homeScreen => 'Startskärm';

  @override
  String get bottomBar => 'Nedre fält';

  @override
  String get homeRowsStyleClassic => 'Klassisk';

  @override
  String get homeRowsStyleModern => 'Modern';

  @override
  String get homeRowsStyleCarousel => 'Karusell';

  @override
  String get homeRowsSection => 'Rader på startskärmen';

  @override
  String get rowsType => 'Radtyp';

  @override
  String get rowsTypeDescription =>
      'I läget ”Klassisk” behålls bildtypen och informationsöverlägget per rad. I läget ”Modern” används rader med porträttbilder som bakgrund. I läget ”Karusell” läggs en detaljpanel till under varje rad.';

  @override
  String get modernCardsOnMyMediaRow => 'Moderna kort i raden ”Mina medier”';

  @override
  String get modernCardsOnMyMediaRowDescription =>
      'Visa anpassningsbara affischer som förstoras när de får fokus. Stäng av för att alltid visa liggande miniatyrbilder.';

  @override
  String get homeRowsAllRows => 'Alla rader';

  @override
  String get homeRowsAllRowsTypeDescription =>
      'Används för rader där du har valt Följ inställningen för alla rader';

  @override
  String get homeRowsAllRowsImageTypeDescription =>
      'Bild på korten i rader där du har valt Följ inställningen för alla rader';

  @override
  String get homeRowTypeCarouselDescription => 'Informationspanel under raden';

  @override
  String get homeRowTypeModernDescription => 'Kort inforad under kortet';

  @override
  String get homeRowTypeClassicDescription =>
      'Välj en bildtyp, detaljer högst upp på Hem';

  @override
  String get homeRowTypeClassicPlainDescription =>
      'Korten behåller sin form, inga detaljer';

  @override
  String get homeRowFollowAllRows => 'Följ inställningen för alla rader';

  @override
  String homeRowFollowAllRowsNow(String type) {
    return 'Just nu: $type';
  }

  @override
  String homeRowFollowAllRowsLine(String type) {
    return 'Följ inställningen för alla rader ($type)';
  }

  @override
  String get homeRowDetailsOn => 'Detaljer visas';

  @override
  String get homeRowDetailsOff => 'Detaljer dolda';

  @override
  String get homeRowDetailsCarouselDescription =>
      'Visa information om det markerade objektet i panelen under raden';

  @override
  String get homeRowDetailsModernDescription =>
      'Visa betyg och beskrivning under det markerade kortet';

  @override
  String get homeRowDetailsClassicDescription =>
      'Visa information om det markerade objektet högst upp på startsidan';

  @override
  String get homeRowImageTypeDescription => 'Bild på korten i den här raden';

  @override
  String get homeRowOptions => 'Alternativ';

  @override
  String get homeRowShowOnHome => 'Visa på startsidan';

  @override
  String get homeRowMusicNote =>
      'Musikrader har alltid kvadratiska omslag och visar inga detaljer. Därför kan du inte välja karusell, bildtyp eller detaljer här.';

  @override
  String get homeRowMyMediaNote =>
      'Mina medier visar biblioteksrutorna utan detaljer. Därför kan du inte välja karusell, bildtyp eller detaljer här.';

  @override
  String get homeRowMergedNextUpNote =>
      'Raden har slagits ihop med Fortsätt titta och använder samma utseende.';

  @override
  String get sortOrder => 'Sorteringsordning';

  @override
  String get ascending => 'Stigande';

  @override
  String get descending => 'Fallande';

  @override
  String get displayFavoritesRows => 'Visa favoritrader';

  @override
  String get displayFavoritesRowsSubtitle =>
      'Visa favoritfilmer, favoritserier och andra favoritrader på startskärmen.';

  @override
  String get favoritesRowSorting => 'Sortering av favoritrader';

  @override
  String get favoritesRowSortingDescription =>
      'Sortera favoritrader efter tillagt datum, releasedatum, alfabetiskt och mer.';

  @override
  String get favoritesRowSortOrderDescription =>
      'Sortera raderna i Favoriter i stigande eller fallande ordning.';

  @override
  String get displayCollectionsRows => 'Visa samlingsrader';

  @override
  String get displayCollectionsRowsSubtitle =>
      'Visa rader med samlingar på startskärmen.';

  @override
  String get collectionsRowSorting => 'Sortering av samlingsrader';

  @override
  String get collectionsRowSortingDescription =>
      'Sortera samlingsrader efter tillagt datum, releasedatum, alfabetiskt och mer.';

  @override
  String get collectionsRowSortOrderDescription =>
      'Sortera raderna i samlingarna i stigande eller fallande ordning.';

  @override
  String get collectionsRowShowEpisodes => 'Visa enskilda avsnitt';

  @override
  String get collectionsRowShowEpisodesSubtitle =>
      'Visa TV-serier i utökat läge för att visa varje avsnitt separat.';

  @override
  String get displayGenresRows => 'Visa genrerader';

  @override
  String get displayGenresRowsSubtitle =>
      'Visa rader med genrer på startskärmen.';

  @override
  String get genresRowSorting => 'Sortering av genrerader';

  @override
  String get genresRowSortingDescription =>
      'Sortera genrerader efter tillagt datum, releasedatum, alfabetiskt och mer.';

  @override
  String get genresRowSortOrderDescription =>
      'Sortera raderna efter genre i stigande eller fallande ordning.';

  @override
  String get genresRowItems => 'Objekt på genrerader';

  @override
  String get genresRowItemsDescription =>
      'Visa filmer, serier eller båda på genrerader.';

  @override
  String get displayStudiosRows => 'Visa studioraden';

  @override
  String get displayStudiosRowsSubtitle => 'Visa studioraden på startsidan.';

  @override
  String get sinceYouWatched => 'Eftersom du tittade på';

  @override
  String get sinceYouWatchedRowTitle => 'Eftersom du tittade på';

  @override
  String sinceYouWatchedItemRowTitle(String title) {
    return 'Eftersom du tittade på ”$title”';
  }

  @override
  String sinceYouWatchedRowNumber(int number) {
    return 'Rad $number i ”Eftersom du tittade på”';
  }

  @override
  String get displaySinceYouWatchedRows =>
      'Visa rader med ”Eftersom du tittade på”';

  @override
  String get displaySinceYouWatchedRowsSubtitle =>
      'Visa och anpassa raderna ”Eftersom du tittade på” på startsidan.';

  @override
  String get sinceYouWatchedSource => 'Källa till rekommendationen';

  @override
  String get sinceYouWatchedSourceDescription =>
      'Välj mellan Moonfins egna lokala rekommendationer, rekommendationer från din medieserver eller TMDb:s likhetsmått. För rekommendationer online krävs Seerr.';

  @override
  String get sinceYouWatchedSourceLocal => 'Moonfin rekommenderar';

  @override
  String get sinceYouWatchedSourceServer => 'Servern rekommenderar';

  @override
  String get sinceYouWatchedSourceOnline => 'TMDb-likhet';

  @override
  String get sinceYouWatchedSourceType => 'Källtyp';

  @override
  String get sinceYouWatchedSourceTypeDescription =>
      'Välj vilken typ av innehåll som ska rekommenderas';

  @override
  String get sinceYouWatchedSourceItem => 'Källobjekt';

  @override
  String get sinceYouWatchedSourceItemDescription =>
      'Välj vilket källobjekt rekommendationerna ska baseras på';

  @override
  String get sinceYouWatchedRecentlyWatched => 'Senast visade';

  @override
  String get sinceYouWatchedNumRows => 'Antal rader som ska läggas till';

  @override
  String get sinceYouWatchedNumRowsDescription =>
      'Välj hur många rader med ”Eftersom du tittade på” som ska visas (1–5)';

  @override
  String get sinceYouWatchedIncludeWatched => 'Inkludera tidigare visade';

  @override
  String get sinceYouWatchedIncludeWatchedSubtitle =>
      'Inkludera titlar som du har sett i rekommendationerna';

  @override
  String get studiosRowSorting => 'Sortering av studioraden';

  @override
  String get studiosRowSortingDescription =>
      'Sortera studioraden efter namn, senast tillagda med mera.';

  @override
  String get studiosRowSortOrderDescription =>
      'Välj sorteringsordning: stigande eller fallande.';

  @override
  String get selectStudiosToInclude => 'Välj vilka studior som ska ingå';

  @override
  String get selectStudiosToIncludeDescription =>
      'Välj vilka studior som ska visas på startsidan.';

  @override
  String get selectAllStudios => 'Markera alla';

  @override
  String get deselectAllStudios => 'Avmarkera alla';

  @override
  String get tvStudiosFilter => 'TV-studior';

  @override
  String get movieStudiosFilter => 'Filmstudior';

  @override
  String get selectedStudiosFilter => 'Utvalda studior';

  @override
  String get unselectedStudiosFilter => 'Studior som inte har valts';

  @override
  String get filtersHeader => 'Filter';

  @override
  String get showHeader => 'Visa';

  @override
  String get displayPlaylistsRows => 'Visa spellisterader';

  @override
  String get displayPlaylistsRowsSubtitle =>
      'Visa rader med spellistor på startskärmen.';

  @override
  String get playlistsRowSorting => 'Sortering av spellisterader';

  @override
  String get playlistsRowSortingDescription =>
      'Sortera spellisterader efter tillagt datum, releasedatum, alfabetiskt och mer.';

  @override
  String get playlistsRowSortOrderDescription =>
      'Sortera spellisteraderna i stigande eller fallande ordning.';

  @override
  String get playlistsRowShowEpisodes => 'Visa enskilda avsnitt';

  @override
  String get playlistsRowShowEpisodesSubtitle =>
      'Visa TV-serier i utvidgad vy för att visa varje avsnitt separat.';

  @override
  String get displayAudioRows => 'Visa ljudrader';

  @override
  String get displayAudioRowsSubtitle => 'Visa rader med ljud på startskärmen.';

  @override
  String get audioRowsSorting => 'Sortering av ljudrader';

  @override
  String get audioRowsSortingDescription =>
      'Sortera ljudrader efter tillagt datum, releasedatum, alfabetiskt och mer.';

  @override
  String get audioRowsSortOrderDescription =>
      'Sortera ljudraderna i stigande eller fallande ordning.';

  @override
  String get sorting => 'Sortering';

  @override
  String get imdbRowsSorting => 'Sortering av rader på IMDb';

  @override
  String get imdbRowsSortingDescription =>
      'Sortera raderna på IMDb efter namn, utgivningsdatum, betyg och annat.';

  @override
  String get imdbRowsSortOrderDescription =>
      'Sortera IMDb-raderna i stigande eller fallande ordning.';

  @override
  String get tmdbRowsSorting => 'Sortering av rader i TMDB';

  @override
  String get tmdbRowsSortingDescription =>
      'Sortera TMDB-rader efter namn, utgivningsdatum, betyg och mer.';

  @override
  String get tmdbRowsSortOrderDescription =>
      'Sortera TMDB-raderna i stigande eller fallande ordning.';

  @override
  String get seerrRowsSorting => 'Seerr-radsortering';

  @override
  String get seerrRowsSortingDescription =>
      'Sortera raderna i Seerr efter namn, utgivningsdatum, betyg och mer.';

  @override
  String get seerrRowsSortOrderDescription =>
      'Sortera Seerr-raderna i stigande eller fallande ordning.';

  @override
  String get externalRowSortDefault => 'Standard (lista)';

  @override
  String get externalRowSortName => 'Namn';

  @override
  String get externalRowSortReleaseDate => 'Utgivningsdatum';

  @override
  String get externalRowSortRating => 'Betyg';

  @override
  String get externalRowSortPopularity => 'Popularitet';

  @override
  String get externalRowSortShuffle => 'Blanda';

  @override
  String get audioPlaylists => 'Ljudspellistor';

  @override
  String get appearance => 'Utseende';

  @override
  String get layout => 'Layout';

  @override
  String get theme => 'Tema';

  @override
  String get keyboard => 'Tangentbord';

  @override
  String get navButtons => 'Knappar';

  @override
  String get rendering => 'Rendering';

  @override
  String get mpvConfiguration => 'MPV-konfiguration';

  @override
  String get cardSize => 'Kortstorlek';

  @override
  String get externalPlayerApp => 'App för extern spelare';

  @override
  String get externalPlayerAppDescription =>
      'Ange en extern spelare för att aktivera uppspelning vid långtryck';

  @override
  String get externalPlayerAskEachTimeSubtitle =>
      'Visa appväljaren när uppspelningen startar.';

  @override
  String get loadingInstalledPlayers => 'Läser in installerade spelare...';

  @override
  String get connection => 'Anslutning';

  @override
  String get locallyDecodedCodecs => 'Lokalt avkodade kodekar';

  @override
  String get transcodeTargetCodecs => 'Målkodekar för omkodning';

  @override
  String get passthrough => 'Direktöverföring';

  @override
  String get supportedOnThisDevice => 'Stöds på den här enheten';

  @override
  String get notSupportedOnThisDevice => 'Stöds inte på den här enheten';

  @override
  String get mediaPlayerBehavior => 'Mediespelarens beteende';

  @override
  String get playbackEnhancements => 'Uppspelningsförbättringar';

  @override
  String get alwaysOn => 'Alltid på.';

  @override
  String get replaceSkipOutroWithNextUpDisplay =>
      'Ersätt Hoppa över outro med Näst på tur';

  @override
  String get replaceSkipOutroWithNextUpDisplaySubtitle =>
      'Visa överlägget Näst på tur i stället för knappen Hoppa över outro.';

  @override
  String get playerRouting => 'Val av spelare';

  @override
  String get preferSoftwareDecoders => 'Föredra programvarubaserade avkodare';

  @override
  String get preferSoftwareDecodersSubtitle =>
      'Använd FFmpeg (ljud) och libgav1 (AV1) i första hand. Stäng av alternativet om direktöverföring av ljud via HDMI slutar fungera.';

  @override
  String get hevcSoftwareDirectPlay =>
      'Direktuppspelning av HEVC (mjukvaruavkodning)';

  @override
  String get hevcSoftwareDirectPlaySubtitle =>
      'Spela upp HEVC i upp till 1080p direkt från originalfilen istället för att be servern att omkoda den. Denna Apple TV avkodar filen programvarumässigt, vilket innebär att tunga 10-bitarsfiler eller filer med hög bithastighet kan hacka.';

  @override
  String get av1SoftwareUhdDirectPlay =>
      'Direktuppspelning av 4K AV1 (programvaruavkodning)';

  @override
  String get av1SoftwareUhdDirectPlaySubtitle =>
      'Spela upp AV1 i upplösning över 1080p, inklusive HDR10, direkt från originalfilen istället för att be servern att omkoda den. Den här enheten avkodar AV1 programvarumässigt, vilket innebär att tunga 4K-filer eller filer med hög bithastighet kan hacka.';

  @override
  String get cadenceSlowdown => 'Jämn bild med 24 fps på en 60 Hz-TV';

  @override
  String get cadenceSlowdownSubtitle =>
      'När funktionen ”Match Frame Rate” är avstängd spelas videon med 24 fps upp 0,1 % långsammare så att den passar TV:n utan att bildrutor går förlorade. Används inte när ljudet skickas vidare till en receiver.';

  @override
  String get upscaleLowResolutionVideo =>
      'Skala upp video med lägre upplösning än 1080p';

  @override
  String get upscaleLowResolutionVideoSubtitle =>
      'Ger skarpare bild när SD- eller 720p-video skalas upp till din skärm. Kräver iOS, tvOS eller macOS 26 och drar mer ström. HDR och Dolby Vision spelas upp som vanligt.';

  @override
  String get upscaleFullHdVideo => 'Skala upp 1080p-video';

  @override
  String get upscaleFullHdVideoSubtitle =>
      'Ger skarpare bild för 1080p-video på skärmar med högre upplösning, till exempel en 4K-tv. Kräver iOS, tvOS eller macOS 26 och drar mer ström. På Apple TV spelas Dolby Atmos i Dolby Digital Plus upp som vanligt surroundljud.';

  @override
  String get upscaleAnimationLineArt => 'Skala upp linjetecknad anime';

  @override
  String get upscaleAnimationLineArtSubtitle =>
      'Använder en skalare avsedd för tecknad animation i animerade serier och allt inom anime-genren, upp till 1080p. Kräver iOS, tvOS eller macOS 26 och förbrukar mer ström.';

  @override
  String get hdrToneMapping => 'HDR-tonmappning';

  @override
  String get hdrToneMappingDescription =>
      'Ange skärmens maximala ljusstyrka. För HDR10-titlar som mastrats för högre ljusstyrka sköter då Moonfin tonmappningen i stället för skärmen. Kräver tvOS eller macOS 26. Dolby Vision och HDR10+ spelas upp som vanligt. På Apple TV spelas Dolby Atmos i Dolby Digital Plus upp som vanligt surroundljud.';

  @override
  String get binauralHeadphones => 'Binauralt ljud för hörlurar';

  @override
  String get binauralHeadphonesSubtitle =>
      'Spelar upp 5.1- och 7.1-ljud som 3D-stereo, så att surroundljudet kommer från alla håll runt dig. Fungerar endast när hörlurar är anslutna.';

  @override
  String get atmosSpeakerLayout => 'Placering av Atmos-högtalare';

  @override
  String get atmosSpeakerLayoutDescription =>
      'Behåller stöd för Dolby Atmos i videor som Apple TV avkodar själv, till exempel i AV1-format. Välj högtalarkonfigurationen för din receiver eller soundbar, eller lämna inställningen avstängd om enheten inte har stöd för Atmos.';

  @override
  String get loudnessTarget => 'Ljudstyrkemål';

  @override
  String get loudnessTargetDescription =>
      'Höjer volymen i lågt mixade filmer och serier så att de når en jämn ljudstyrka. Inget ljud sänks. När funktionen är aktiv spelas Atmos upp som vanligt surroundljud och direktöverföringen är avstängd.';

  @override
  String get loudnessTargetStandard => 'Standard (-24 LUFS)';

  @override
  String get loudnessTargetLoud => 'Hög (-16 LUFS)';

  @override
  String get bufferAhead => 'Buffring i förväg';

  @override
  String get bufferAheadDescription =>
      'Hur mycket av videon som läses in i förväg under uppspelningen. Ett högre värde kan hjälpa vid svag anslutning men kräver mer lagringsutrymme. Direktsänd tv och omkodade videor påverkas inte.';

  @override
  String get bufferAheadWholeVideo => 'Hela videon';

  @override
  String get cadenceTipTitle => 'Aktivera anpassning till bildfrekvens';

  @override
  String get cadenceTipMessage =>
      'Den här videon kan inte spelas upp smidigt med din TV:s nuvarande uppdateringsfrekvens. Öppna Inställningar > Video och ljud > Anpassa innehåll på din Apple TV och aktivera Anpassa bildfrekvens.';

  @override
  String get cadenceTipSlowdownHint =>
      'Du kan också aktivera ”Jämn bild med 24 fps på en 60 Hz-TV” i Moonfin under Uppspelning > Kvalitet och avkodning.';

  @override
  String get useExternalPlayer => 'Använd alltid en extern spelare';

  @override
  String get useExternalPlayerSubtitle =>
      'Öppna videouppspelning i din valda externa app på Android TV.';

  @override
  String get externalPlayerLiveTvOnly => 'Endast direktsänd TV';

  @override
  String get externalPlayerLiveTvOnlySubtitle =>
      'Använd den externa spelaren för direktsänd TV och behåll allt annat i den inbyggda spelaren.';

  @override
  String get automaticQueuing => 'Automatisk köhantering';

  @override
  String get preferSdhSubtitles => 'Föredra SDH-undertexter';

  @override
  String get preferSdhSubtitlesSubtitle =>
      'Prioritera SDH-/CC-undertextspår vid automatiskt val.';

  @override
  String get preferTextSubtitles => 'Föredra textbaserade undertexter';

  @override
  String get preferTextSubtitlesSubtitle =>
      'Prioritera textbaserade undertexter (SRT, VTT) framför bildbaserade format (PGS, VobSub).';

  @override
  String get preferExternalSubtitles => 'Föredra externa undertexter';

  @override
  String get preferExternalSubtitlesSubtitle =>
      'Prioritera externa undertextfiler framför inbäddade spår.';

  @override
  String get rewindSubtitles => 'Visa undertexter vid kort tillbakaspolning';

  @override
  String get rewindSubtitlesDescription =>
      'Om undertexterna är avstängda visas de när man spolar tillbaka 30 sekunder eller mindre, tills uppspelningen hinner ikapp.';

  @override
  String get quickSubtitleToggle => 'Snabbväxling av undertexter';

  @override
  String get quickSubtitleToggleDescriptionTv =>
      'Tryck på uppåtknappen när kontrollerna är dolda eller tryck kort på fjärrkontrollens CC-knapp för att slå på eller av undertexterna. Håll ned CC för att välja undertextspår.';

  @override
  String get quickSubtitleToggleDescriptionMobile =>
      'Tryck på undertextknappen för att slå på eller av undertexterna. Håll ned knappen för att välja undertextspår.';

  @override
  String get quickSubtitleToggleDescriptionDesktop =>
      'Tryck på C eller klicka på undertextknappen för att slå på eller av undertexterna. Håll ned knappen för att välja undertextspår.';

  @override
  String get quickSubtitleToggleToast =>
      'Meddelande om att visa eller dölja undertexter';

  @override
  String get quickSubtitleToggleToastDescription =>
      'Visa ett kort meddelande när undertexterna snabbt slås på eller av.';

  @override
  String get playerSubtitlesOff => 'Undertexter: Avstängda';

  @override
  String playerSubtitlesOn(String track) {
    return 'Undertexter: $track';
  }

  @override
  String get playerNoSubtitlesAvailable =>
      'Det finns inga undertexter tillgängliga';

  @override
  String get webDiagnostics => 'Webbdiagnostik';

  @override
  String get webDiagnosticsTitle => 'Moonfin webbdiagnostik';

  @override
  String get webDiagnosticsIntro =>
      'Använd den här sidan för att felsöka anslutningsproblem i webbläsaren (CORS, blandat innehåll och identifieringsinställningar).';

  @override
  String get webDiagnosticsDetectedMixedContentFailure =>
      'Fel med blandat innehåll upptäckt';

  @override
  String get webDiagnosticsDetectedCorsPreflightFailure =>
      'CORS-/preflight-fel upptäckt';

  @override
  String get webDiagnosticsMixedContentFailureBody =>
      'Moonfin upptäckte att en HTTPS-sida försöker anropa en server-URL över HTTP. Webbläsare blockerar sådana anrop innan de når din server.';

  @override
  String get webDiagnosticsCorsFailureBody =>
      'Moonfin upptäckte ett anropsfel på webbläsarnivå som vanligtvis beror på att CORS- eller preflight-huvuden saknas på mediaservern.';

  @override
  String webDiagnosticsTargetUrl(String url) {
    return 'Mål-URL: $url';
  }

  @override
  String webDiagnosticsDetail(String detail) {
    return 'Detaljer: $detail';
  }

  @override
  String get webDiagnosticsCurrentRuntimeContext => 'Aktuell körtidskontext';

  @override
  String get webDiagnosticsOrigin => 'Ursprung';

  @override
  String get webDiagnosticsScheme => 'Schema';

  @override
  String get webDiagnosticsPluginMode => 'Tilläggsläge';

  @override
  String get webDiagnosticsWebRtcScan => 'WebRTC-genomsökning';

  @override
  String get webDiagnosticsForcedServerUrl => 'Framtvingad server-URL';

  @override
  String get webDiagnosticsDefaultServerUrl => 'Standard-URL för server';

  @override
  String get webDiagnosticsDiscoveryProxyUrl => 'URL till identifieringsproxy';

  @override
  String get notConfigured => 'inte konfigurerad';

  @override
  String get webDiagnosticsMixedContent => 'Blandat innehåll';

  @override
  String get webDiagnosticsMixedContentDetected =>
      'Den här sidan läses in över HTTPS, men en eller flera konfigurerade URL:er använder HTTP. Webbläsare blockerar HTTPS-sidor från att anropa HTTP-API:er.';

  @override
  String get webDiagnosticsMixedContentFix =>
      'Åtgärd: publicera din mediaserver eller proxyslutpunkt via HTTPS, eller läs in Moonfin över HTTP endast på betrodda lokala nätverk.';

  @override
  String get webDiagnosticsNoMixedContentDetected =>
      'Ingen uppenbar konfiguration med blandat innehåll upptäcktes utifrån de aktuella körtidsinställningarna.';

  @override
  String get webDiagnosticsCorsChecklist => 'CORS-checklista';

  @override
  String get webDiagnosticsCorsChecklistItem1 =>
      '• Tillåt webbläsarens ursprung i Access-Control-Allow-Origin.';

  @override
  String get webDiagnosticsCorsChecklistItem2 =>
      '• Inkludera Authorization, X-Emby-Authorization och X-Emby-Token i Access-Control-Allow-Headers.';

  @override
  String get webDiagnosticsCorsChecklistItem3 =>
      '• Exponera Content-Range och Accept-Ranges för streaming och spolning.';

  @override
  String get webDiagnosticsCorsChecklistItem4 =>
      '• Svara med 204 på OPTIONS-preflight-förfrågningar.';

  @override
  String get webDiagnosticsHeaderSnippetTitle =>
      'Exempel på headerkod (nginx-stil)';

  @override
  String get note => 'Obs';

  @override
  String get webDiagnosticsNonWebNote =>
      'Den här diagnostiksidan är avsedd för webbversioner. Om du ser den på en annan plattform kanske kontrollerna inte är relevanta.';

  @override
  String get backToServerSelect => 'Tillbaka till serverval';

  @override
  String get signOutAllUsers => 'Logga ut alla användare';

  @override
  String get voiceSearchPermissionPermanentlyDenied =>
      'Behörighet till mikrofonen är permanent nekad. Aktivera den i systeminställningarna.';

  @override
  String get voiceSearchPermissionRequired =>
      'Behörighet till mikrofonen krävs för röstsökning.';

  @override
  String get voiceSearchNoMatch => 'Uppfattade inte det. Försök igen.';

  @override
  String get voiceSearchNoSpeechDetected => 'Inget tal upptäcktes.';

  @override
  String get voiceSearchMicrophoneError => 'Mikrofonfel.';

  @override
  String get voiceSearchNeedsInternet => 'Röstsökning kräver internet.';

  @override
  String get voiceSearchServiceBusy => 'Rösttjänsten är upptagen. Försök igen.';

  @override
  String get microphonePermissionPermanentlyDenied =>
      'Behörighet till mikrofonen är permanent nekad.';

  @override
  String get microphonePermissionDenied =>
      'Behörighet till mikrofonen är nekad.';

  @override
  String get speechRecognitionUnavailable =>
      'Taligenkänning är inte tillgänglig på den här enheten.';

  @override
  String get openIosRoutePicker => 'Välj uppspelningsenhet i iOS';

  @override
  String get airPlayRoutePickerUnavailable =>
      'Det går inte att välja AirPlay-enhet på den här enheten.';

  @override
  String get videos => 'Videor';

  @override
  String get programs => 'Program';

  @override
  String get songs => 'Låtar';

  @override
  String get photoAlbums => 'Fotoalbum';

  @override
  String get photos => 'Foton';

  @override
  String get people => 'Personer';

  @override
  String get recentlyReleasedEpisodes => 'Nyligen släppta avsnitt';

  @override
  String get watchAgain => 'Se igen';

  @override
  String get guestAppearances => 'Gästframträdanden';

  @override
  String get appearancesSeerr => 'Medverkanden (Seerr)';

  @override
  String get crewContributionsSeerr => 'Produktionsmedverkan (Seerr)';

  @override
  String get personWebsite => 'Officiell webbplats';

  @override
  String get watchWithGroup => 'Titta tillsammans med gruppen';

  @override
  String get watchPartyGroupSubtitles => 'Undertexter för alla';

  @override
  String get watchPartyOwnSubtitles => 'Varje persons val';

  @override
  String get watchPartyLobby => 'I lobbyn';

  @override
  String get watchPartyUpNextLabel => 'Nästa';

  @override
  String get watchPartyRoomSettings => 'Rumsinställningar';

  @override
  String get watchPartyCodeOrLink => 'Rumskod eller inbjudningslänk';

  @override
  String get watchPartyCopyInvite => 'Kopiera inbjudningslänken';

  @override
  String get watchPartyInviteCopied => 'Inbjudningslänken har kopierats';

  @override
  String get watchPartyLetEveryoneVote => 'Låt alla rösta om filmer';

  @override
  String get watchPartyVoteHelp =>
      'Lägg till filmer som alla kan rösta på, och spela sedan upp den du vill se. TV-avsnitt väljer du fortfarande själv.';

  @override
  String get watchPartyGuestVoteHelp =>
      'Rösta på det du vill se. Värden väljer vad som ska spelas upp.';

  @override
  String get watchPartySearchMovies => 'Sök efter filmer';

  @override
  String get watchPartyNoSuggestions =>
      'Det finns inga filmer att rösta på än.';

  @override
  String get watchPartySuggested => 'Tillagd i tittargruppens omröstning';

  @override
  String watchPartyVoteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count röster',
      one: '$count röst',
    );
    return '$_temp0';
  }

  @override
  String get watchParty => 'Titta tillsammans';

  @override
  String get watchPartyUnavailable =>
      'Den här servern stöder inte Titta tillsammans.';

  @override
  String get watchPartyRoomCode => 'Rumskod';

  @override
  String get watchPartyStart => 'Starta en tittargrupp';

  @override
  String get watchPartyPickTitle =>
      'Öppna en titel och välj ”Titta tillsammans med gruppen” för att bestämma vad alla ska titta på.';

  @override
  String get watchPartyWaitingForHost =>
      'Väntar på att värden ska välja något.';

  @override
  String get watchPartyShareCode =>
      'Andra kan ansluta med den här koden under Titta tillsammans.';

  @override
  String get watchPartyReconnecting => 'Återansluter...';

  @override
  String get watchPartyOffline => 'offline';

  @override
  String get watchPartyStartForEveryone => 'Starta för alla';

  @override
  String watchPartyResumeAt(String time) {
    return 'Fortsätt från $time';
  }

  @override
  String get watchPartyStartFromBeginning => 'Börja från början';

  @override
  String watchPartyResumeWhere(String name) {
    return 'Där $name slutade. Det är den tidigaste positionen någon i gruppen har nått.';
  }

  @override
  String get watchPartyResumeEarliest =>
      'Den tidigaste tidpunkten som någon här har nått.';

  @override
  String get watchPartyResumeYours => 'Där du slutade. Alla börjar där.';

  @override
  String watchPartyResumeNotStarted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count personer har inte börjat titta än.',
      one: '1 person har inte börjat titta än.',
    );
    return '$_temp0';
  }

  @override
  String get watchPartyBackToLobby => 'Tillbaka till lobbyn';

  @override
  String get watchPartyGuestsCanPause => 'Gästerna kan spela upp och pausa';

  @override
  String get watchPartyEnd => 'Avsluta för alla';

  @override
  String get watchPartyEnded => 'Tittargruppen har avslutats.';

  @override
  String get watchPartyStaged => 'Vald för tittargruppen';

  @override
  String watchPartyUpNext(String title) {
    return 'Nästa: $title';
  }

  @override
  String get watchParties => 'Titta tillsammans';

  @override
  String get watchPartyStartWith => 'Starta tittargrupper med';

  @override
  String get watchPartyServiceMoonbaseHint =>
      'Chatt, reaktioner och omröstningar via Moonbase.';

  @override
  String get watchPartyServiceSyncPlayHint =>
      'Jellyfins egen. Vänner som använder andra Jellyfin-appar kan gå med.';

  @override
  String get watchPartyServiceNote =>
      'Du kan gå med i båda typerna av rum. Det här avgör endast vilket du startar.';

  @override
  String get watchPartyDuringParty => 'När ni tittar tillsammans';

  @override
  String get watchPartyChatOverlay => 'Visa chatten över videon';

  @override
  String get watchPartyChatOverlaySubtitle =>
      'Nya meddelanden visas i några sekunder';

  @override
  String get watchPartyAlerts => 'Aviseringar om tittargrupper';

  @override
  String get watchPartyAlertsSubtitle =>
      'Meddela mig när någon på den här servern startar en tittargrupp';

  @override
  String get watchPartyJoinWithCode => 'Anslut med kod';

  @override
  String get watchPartyOnThisServer => 'På den här servern';

  @override
  String watchPartyCountOnServer(int count) {
    return '$count på den här servern';
  }

  @override
  String get watchPartyRoomsHint =>
      'Du måste ha tillgång till objektet för att kunna delta. Ett rum stängs när den sista personen lämnar det.';

  @override
  String get watchPartyRoomsEmpty =>
      'Här visas tittargrupper som du kan gå med i. Har du fått en kod? Välj ”Anslut med kod”.';

  @override
  String get watchPartyPasteHint =>
      'Du kan även klistra in en inbjudningslänk här. På mobilen öppnar länken tittargruppen direkt i Moonfin.';

  @override
  String watchPartyWatchingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tittar',
      one: '$count tittar',
    );
    return '$_temp0';
  }

  @override
  String watchPartyHostsParty(String name) {
    return 'Tittargrupp med $name';
  }

  @override
  String get watchPartyEveryoneControlsShort => 'Alla bestämmer';

  @override
  String get watchPartyVotingNow => 'Omröstning om vad vi ska titta på';

  @override
  String get watchPartyNeedsMoonbase =>
      'Den här servern behöver Moonbase för Titta tillsammans';

  @override
  String get watchPartyNeedsMoonbaseHint =>
      'Be den som sköter servern att installera Moonbase-pluginet. I Jellyfin fungerar SyncPlay fortfarande utan det.';

  @override
  String get watchPartyWrongPin => 'Den PIN-koden fungerade inte. Försök igen.';

  @override
  String get watchPartyTooManyTries => 'För många försök. Vänta lite.';

  @override
  String get watchPartyFull => 'Tittargruppen är full.';

  @override
  String get watchPartyNoSuchCode => 'Inget rum har den koden.';

  @override
  String get watchPartyNoAccess =>
      'Du har inte tillgång till det de tittar på.';

  @override
  String get watchPartyRemoved =>
      'Värden har tagit bort dig från tittargruppen.';

  @override
  String get watchPartyYours => 'Din tittargrupp';

  @override
  String get watchPartyInviteHint =>
      'Klistra in den i valfri chatt. Då öppnas en sida på den här servern med en knapp som heter ”Öppna i Moonfin”.';

  @override
  String get watchPartySendInvite => 'Skicka inbjudan';

  @override
  String get watchPartyScanInvite =>
      'Skanna med din mobil för att få inbjudningslänken och skicka den sedan därifrån. Eller dela helt enkelt koden.';

  @override
  String get watchPartyStartsTogether =>
      'Uppspelningen väntar i högst tio sekunder på att allas spelare ska bli redo. Sedan börjar nedräkningen: 3, 2, 1.';

  @override
  String get watchPartyStatusInSync => 'I synk';

  @override
  String get watchPartyStatusCatchingUp => 'Kommer ikapp';

  @override
  String get watchPartyStatusBuffering => 'Buffring';

  @override
  String get watchPartyStatusNotWatching => 'Tittar inte';

  @override
  String get watchPartyStatusReady => 'Klar';

  @override
  String get watchPartyStatusJoining => 'Ansluter';

  @override
  String get watchPartyHost => 'Värd';

  @override
  String watchPartyWaitingFor(String name) {
    return 'Väntar på spelaren hos $name';
  }

  @override
  String watchPartyWaitingForCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Väntar på $count spelare',
      one: 'Väntar på $count spelare',
    );
    return '$_temp0';
  }

  @override
  String watchPartyStartingAnyway(int seconds) {
    return 'Startar ändå om $seconds s';
  }

  @override
  String get watchPartyStartingTogether => 'Startar samtidigt';

  @override
  String watchPartyToastPaused(String name) {
    return '$name pausade';
  }

  @override
  String watchPartyToastResumed(String name) {
    return '$name återupptog uppspelningen';
  }

  @override
  String watchPartyToastSkipped(String name, String time) {
    return '$name hoppade till $time';
  }

  @override
  String watchPartyToastJoined(String name) {
    return '$name anslöt sig';
  }

  @override
  String watchPartyToastLeft(String name) {
    return '$name lämnade gruppen';
  }

  @override
  String watchPartyToastSwitched(String name, String title) {
    return '$name bytte till $title';
  }

  @override
  String get watchPartyToastYouAreHost => 'Nu är det du som är värd';

  @override
  String watchPartyToastNewHost(String name) {
    return '$name är nu värd';
  }

  @override
  String get watchPartyToastEveryoneControls =>
      'Nu kan alla styra uppspelningen';

  @override
  String get watchPartyToastHostControls =>
      'Nu är det bara värden som styr uppspelningen';

  @override
  String get watchPartyOnlyHostControls =>
      'Endast värden kan styra uppspelningen.';

  @override
  String get watchPartyToastReconnecting => 'Återansluter till tittargruppen …';

  @override
  String get watchPartyToastReconnected => 'Tillbaka i tittargruppen';

  @override
  String watchPartyToastEnded(String name) {
    return '$name avslutade tittargruppen';
  }

  @override
  String get watchPartyChat => 'Chatt';

  @override
  String get watchPartySendToParty => 'Skicka till tittargruppen';

  @override
  String get watchPartyBackToClose => 'Tryck på Tillbaka för att stänga';

  @override
  String get watchPartyType => 'Typ';

  @override
  String get watchPartyReplyHaha => 'Haha';

  @override
  String get watchPartyReplyNoWay => 'Icke då';

  @override
  String get watchPartyReplyPausePlease => 'Pausa, tack';

  @override
  String get watchPartyReplyBrb => 'Strax tillbaka';

  @override
  String get watchPartyReplyAgain => 'Igen!';

  @override
  String get watchPartyReactionLove => 'Kärlek';

  @override
  String get watchPartyReactionHaha => 'Haha';

  @override
  String get watchPartyReactionWow => 'Wow';

  @override
  String get watchPartyReactionSad => 'Ledsen';

  @override
  String get watchPartyReactionFire => 'Eld';

  @override
  String get watchPartyReactionPopcorn => 'Popcorn';

  @override
  String get watchPartyMakeHost => 'Utse till värd';

  @override
  String get watchPartyEveryoneControls => 'Alla kan styra uppspelningen';

  @override
  String get watchPartyEveryoneControlsHint =>
      'Vem som helst kan spela upp, pausa och hoppa över';

  @override
  String get watchPartyRoomPin => 'Rums-PIN-kod';

  @override
  String get watchPartyRoomPinHint =>
      'Be om en PIN-kod innan någon ansluter sig';

  @override
  String get watchPartyPinDigits => '4 till 8 siffror';

  @override
  String get watchPartyLeave => 'Lämna';

  @override
  String watchPartyLeaveHandsOver(String name) {
    return 'Lämna · $name blir värd';
  }

  @override
  String watchPartyStartedBy(String name) {
    return '$name startade en tittargrupp';
  }

  @override
  String watchPartyInLobbyCount(String title, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$title · $count i lobbyn',
      one: '$title · $count i lobbyn',
    );
    return '$_temp0';
  }

  @override
  String get watchPartyFirstOnHome =>
      'Den visas först under Titta tillsammans på startsidan';

  @override
  String watchPartyAddServerQuestion(String address) {
    return 'Inbjudan gäller en server som du ännu inte har lagt till, $address. Lägg till servern och logga in för att gå med.';
  }

  @override
  String get disk => 'Disk';

  @override
  String get openInBrowser => 'Öppna i webbläsaren';

  @override
  String get achievementBadges => 'Prestationsmärken';

  @override
  String get achievementBadgesSubtitle =>
      'Märken, nivåer och uppdrag som du låser upp genom att titta';

  @override
  String get achievementsBadges => 'Märken';

  @override
  String achievementsBadgeCount(int unlocked, int total) {
    return '$unlocked av $total märken';
  }

  @override
  String get achievementsUnlockToasts => 'Aviseringar om upplåsta märken';

  @override
  String get achievementsUnlockToastsSubtitle =>
      'Visa en avisering när du låser upp ett märke';

  @override
  String get achievementsUnlockedNotification => 'Prestation upplåst';

  @override
  String achievementsUnlockedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count prestationer upplåsta',
      one: '$count prestation upplåst',
    );
    return '$_temp0';
  }

  @override
  String achievementsUnlockedMore(int count) {
    return '+$count till';
  }

  @override
  String get achievementsQuests => 'Uppdrag';

  @override
  String achievementsQuestCount(int count) {
    return 'Avklarade uppdrag: $count';
  }

  @override
  String get achievementsLeaderboard => 'Resultatlista';

  @override
  String get achievementsLeaderboardSubtitle =>
      'Hur du ligger till jämfört med andra användare på den här servern';

  @override
  String get achievementsRecap => 'Sammanfattning';

  @override
  String get achievementsRecapSubtitle => 'Vad du har tittat på nyligen';

  @override
  String get achievementsLibraryCompletion =>
      'Hur mycket du har sett i biblioteken';

  @override
  String achievementsLibraryCount(int count) {
    return '$count bibliotek';
  }

  @override
  String achievementsScore(int score) {
    return '$score poäng';
  }

  @override
  String get achievementsScoreLabel => 'Poäng';

  @override
  String get achievementsTopRank => 'Högsta nivån uppnådd';

  @override
  String achievementsPointsToNextRank(int points, String tier) {
    return '$points poäng kvar till $tier';
  }

  @override
  String achievementsCurrentStreak(int days) {
    return '$days dagar i rad';
  }

  @override
  String achievementsBestStreak(int days) {
    return 'Bäst: $days dagar';
  }

  @override
  String get achievementsShowcase => 'Utvalda märken';

  @override
  String get achievementsUnlocked => 'Upplåst';

  @override
  String get achievementsLocked => 'Låst';

  @override
  String get achievementsNothingHere => 'Det finns inget här än.';

  @override
  String get achievementsHiddenBadge => 'Dold prestation';

  @override
  String achievementsUnlockedOn(String date) {
    return 'Upplåst $date';
  }

  @override
  String achievementsPoints(int points) {
    return '$points poäng';
  }

  @override
  String get achievementsDailyQuests => 'Dagligen';

  @override
  String get achievementsWeeklyQuests => 'Varje vecka';

  @override
  String achievementsQuestReward(int points) {
    return '+$points';
  }

  @override
  String get achievementsRerollDaily => 'Byt ut dagens uppdrag';

  @override
  String get achievementsRerollWeekly => 'Byt ut veckans uppdrag';

  @override
  String get achievementsRerollOffer =>
      'Byt ut den här uppsättningen mot en annan';

  @override
  String get achievementsRerollSpentDaily =>
      'Använd idag, återställs vid midnatt UTC';

  @override
  String get achievementsRerollSpentWeekly =>
      'Används i veckan, kommer tillbaka måndag UTC';

  @override
  String get achievementsRerollConfirm => 'Vill du byta ut de här uppdragen?';

  @override
  String get achievementsRerollConfirmBody =>
      'Du kan byta dagsuppdrag en gång per dag och veckouppdrag en gång per vecka. Bytet för den här perioden förbrukas när du bekräftar.';

  @override
  String get achievementsRerollFailed => 'Det gick inte att byta ut uppdragen.';

  @override
  String get achievementsSuggested => 'Förslag på saker att titta på';

  @override
  String get achievementsNoSuggestions =>
      'Inget att föreslå för den här utmärkelsen.';

  @override
  String get achievementsProgressLabel => 'Framsteg';

  @override
  String get achievementsLoadout => 'Utrustning';

  @override
  String get achievementsLoadoutSubtitle =>
      'Poäng att spendera och de förstärkningar du har';

  @override
  String get achievementsAppearance => 'Utseende';

  @override
  String get achievementsAppearanceSubtitle =>
      'Avataren och titeln på din profil';

  @override
  String get achievementsAvatars => 'Avatarer';

  @override
  String get achievementsTitles => 'Titlar';

  @override
  String get achievementsEquipped => 'Utrustad';

  @override
  String get achievementsOwned => 'I din samling';

  @override
  String achievementsEarnedAt(int score) {
    return 'Låses upp vid totalt $score poäng';
  }

  @override
  String get achievementsAppearanceEmpty =>
      'Den här servern har inga avatarer eller titlar att använda.';

  @override
  String get achievementsAppearanceFailed =>
      'Det gick inte att ändra profilens utseende.';

  @override
  String get achievementsPowerUps => 'Förstärkningar';

  @override
  String get achievementsStats => 'Statistik';

  @override
  String get achievementsStatsSubtitle =>
      'Dina personliga rekord och statistik för servern';

  @override
  String get achievementsStatsWatched => 'Sett';

  @override
  String get achievementsStatsBests => 'Personliga rekord';

  @override
  String get achievementsStatsHabits => 'Vanor';

  @override
  String get achievementsStatsVariety => 'Variation';

  @override
  String get achievementsStatsServer => 'Den här servern';

  @override
  String get achievementsStatsClock => 'När på dygnet du tittar';

  @override
  String get achievementsStatItems => 'Sedda titlar';

  @override
  String get achievementsStatMovies => 'Sedda filmer';

  @override
  String get achievementsStatSeries => 'Färdigtittade serier';

  @override
  String get achievementsStatHours => 'Tittartid i timmar';

  @override
  String get achievementsStatDays => 'Antal visningsdagar';

  @override
  String get achievementsStatRewatches => 'Omtittningar';

  @override
  String get achievementsStatBestWatchStreak =>
      'Flest dagar med tittande i rad';

  @override
  String get achievementsStatBestLoginStreak => 'Längsta inloggningssviten';

  @override
  String get achievementsStatMostEpisodes => 'Flest avsnitt per dag';

  @override
  String get achievementsStatMostMovies => 'Flest filmer på en dag';

  @override
  String get achievementsStatLongestItem => 'Längsta speltid för en titel';

  @override
  String get achievementsStatBestCombo => 'Bästa kombinationen';

  @override
  String get achievementsStatLateNight => 'Sena kvällssessioner';

  @override
  String get achievementsStatEarlyMorning =>
      'Tittartillfällen tidigt på morgonen';

  @override
  String get achievementsStatWeekend => 'Tittartillfällen på helger';

  @override
  String get achievementsStatDaysSignedIn => 'Antal inloggningsdagar';

  @override
  String get achievementsStatLibraries => 'Besökta bibliotek';

  @override
  String get achievementsStatGenres => 'Genrer du har sett';

  @override
  String get achievementsStatDecades =>
      'Årtionden representerade i det du sett';

  @override
  String get achievementsStatCountries => 'Länder representerade i det du sett';

  @override
  String get achievementsStatLanguages => 'Språk representerade i det du sett';

  @override
  String get achievementsStatUsers => 'Användare';

  @override
  String get achievementsStatBadgesUnlocked => 'Upplåsta märken';

  @override
  String get achievementsStatScoreEarned => 'Intjänade poäng';

  @override
  String get achievementsStatCommonBadge => 'Vanligaste märket';

  @override
  String get achievementsActivity => 'Aktivitet';

  @override
  String get achievementsActivitySubtitle =>
      'Vad servern har låst upp på sistone';

  @override
  String achievementsActivityUnlocked(String user, String badge) {
    return '$user låste upp $badge';
  }

  @override
  String get achievementsShop => 'Butik';

  @override
  String get achievementsShopSubtitle =>
      'Använd poängen till fler förstärkningar';

  @override
  String achievementsShopPack(String name, int count) {
    return '$name ×$count';
  }

  @override
  String get achievementsShopEmpty => 'Det finns inget till salu just nu.';

  @override
  String get achievementsBuyConfirm => 'Vill du köpa den här?';

  @override
  String get achievementsBuyConfirmBody =>
      'Poängen dras direkt från ditt poängsaldo.';

  @override
  String get achievementsBuyFailed => 'Köpet misslyckades.';

  @override
  String get achievementsScoreBank => 'Poängsaldo';

  @override
  String get achievementsBoost => 'XP-bonus';

  @override
  String get achievementsBoostBody =>
      'Ger dubbla poäng i en timme. Använder du förstärkningen igen börjar timmen om.';

  @override
  String get achievementsDoubleCredit => 'Dubbel tillgodoräkning';

  @override
  String get achievementsDoubleCreditBody =>
      'Nästa titel du ser klart räknas dubbelt när du samlar märken.';

  @override
  String get achievementsStreakFreeze => 'Svitfrysning';

  @override
  String get achievementsStreakFreezeBody =>
      'Skyddar din svit om du missar en dag. Du kan bara spara ett skydd åt gången.';

  @override
  String achievementsPowerUpHeld(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Du har $count',
      one: 'Du har 1',
      zero: 'Du har inga',
    );
    return '$_temp0';
  }

  @override
  String get achievementsPowerUpActive => 'Pågår just nu';

  @override
  String get achievementsUsePowerUp =>
      'Vill du använda den här förstärkningen?';

  @override
  String get achievementsUsePowerUpBody =>
      'Förstärkningen förbrukas så snart du bekräftar.';

  @override
  String get achievementsPowerUpFailed =>
      'Det gick inte att använda förstärkningen.';

  @override
  String get achievementsHours => 'Timmar';

  @override
  String get achievementsStreak => 'Svit';

  @override
  String get achievementsPeriodWeek => 'Vecka';

  @override
  String get achievementsPeriodMonth => 'Månad';

  @override
  String get achievementsPeriodYear => 'År';

  @override
  String achievementsDaysWatched(int count) {
    return 'Tittardagar: $count';
  }

  @override
  String achievementsBadgesEarned(int count) {
    return 'Intjänade märken: $count';
  }

  @override
  String get achievementsTopDirectors => 'Toppregissörer';

  @override
  String get achievementsTopActors => 'Toppskådespelare';

  @override
  String get achievementsLoadFailed =>
      'Det gick inte att ladda dina prestationer.';

  @override
  String get friends => 'Vänner';

  @override
  String get friendsSubtitle =>
      'Se vilka som är online och chatta med användarna på den här servern';

  @override
  String get friendsShowButton => 'Visa knappen Vänner';

  @override
  String get friendsShowButtonSubtitle =>
      'Vänner och chatt – från tillägget ”Achievement Badges”';

  @override
  String get friendsMessages => 'Meddelanden';

  @override
  String friendsUnreadCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count olästa meddelanden',
      one: '1 oläst meddelande',
      zero: 'Inga olästa meddelanden',
    );
    return '$_temp0';
  }

  @override
  String get friendsRequests => 'Vänförfrågningar';

  @override
  String friendsRequestCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count väntande förfrågningar',
      one: '1 väntande förfrågan',
      zero: 'Inga väntande förfrågningar',
    );
    return '$_temp0';
  }

  @override
  String get friendsAdd => 'Lägg till vänner';

  @override
  String get friendsAddSubtitle => 'Hitta personer på den här servern';

  @override
  String get friendsPrivacy => 'Integritet';

  @override
  String get friendsPrivacySubtitle => 'Vad dina vänner kan se';

  @override
  String get friendsOnline => 'Online';

  @override
  String get friendsOffline => 'Offline';

  @override
  String get friendsNone =>
      'Inga vänner än. Lägg till personer från den här servern för att se dem här.';

  @override
  String friendsWatching(String title) {
    return 'Tittar på $title';
  }

  @override
  String friendsLastWatched(String title) {
    return 'Såg senast $title';
  }

  @override
  String friendsLastSeen(String time) {
    return 'Senast aktiv $time';
  }

  @override
  String get friendsLoadFailed =>
      'Det gick inte att ladda detta. Kontrollera din anslutning och försök igen.';

  @override
  String get friendsActionFailed => 'Det gick inte. Försök igen om en stund.';

  @override
  String get friendsIncoming => 'Väntar på dig';

  @override
  String get friendsOutgoing => 'Skickat av dig';

  @override
  String get friendsNoRequests => 'Inga vänförfrågningar.';

  @override
  String get friendsAccept => 'Godkänn';

  @override
  String get friendsDecline => 'Avböj';

  @override
  String get friendsCancelRequest => 'Avbryt begäran';

  @override
  String friendsRequestFrom(String name) {
    return '$name vill bli vän med dig';
  }

  @override
  String friendsCancelRequestBody(String name) {
    return 'Vill du återkalla den förfrågan du skickade till $name?';
  }

  @override
  String get friendsSearchHint => 'Sök efter personer';

  @override
  String get friendsNoMatches => 'Det finns ingen som heter så.';

  @override
  String friendsRequestSent(String name) {
    return 'Förfrågan skickad till $name';
  }

  @override
  String get friendsSendRequest => 'Lägg till som vän';

  @override
  String get friendsSendMessage => 'Skicka meddelande';

  @override
  String friendsOpenItem(String title) {
    return 'Öppna $title';
  }

  @override
  String get friendsRemove => 'Ta bort vän';

  @override
  String friendsRemoveBody(String name) {
    return 'Vill du ta bort $name från dina vänner? Du kan lägga till dem igen senare.';
  }

  @override
  String get friendsBlock => 'Blockera';

  @override
  String get friendsUnblock => 'Avblockera';

  @override
  String friendsBlockBody(String name) {
    return 'Blockera $name? Ingen av er kommer att kunna skicka meddelanden direkt till den andra. De gruppchattar ni delar förblir öppna.';
  }

  @override
  String friendsUnblockBody(String name) {
    return 'Avblockera $name?';
  }

  @override
  String get friendsBlocked => 'Blockerade användare';

  @override
  String friendsProfileHidden(String name) {
    return '$name har ställt in sin profil som privat.';
  }

  @override
  String get friendsAppearOffline => 'Visa som offline';

  @override
  String get friendsAppearOfflineSubtitle =>
      'Dina vänner ser dig alltid som offline';

  @override
  String get friendsHideNowPlaying => 'Dölj vad jag tittar på';

  @override
  String get friendsHideNowPlayingSubtitle =>
      'Dina vänner ser fortfarande att du är online, men vad du tittar på är dolt';

  @override
  String get friendsHideLastWatched => 'Dölj ”Senast visade”';

  @override
  String get friendsHideLastWatchedSubtitle =>
      'Dina vänner kommer inte att kunna se vad du tittade på senast när du är offline';

  @override
  String get friendsMessageNotifications => 'Meddelandeaviseringar';

  @override
  String get friendsMessageNotificationsSubtitle =>
      'Visa en banner när en vän skickar ett meddelande till dig';

  @override
  String get friendsMuteDuringPlayback => 'Dölj aviseringar under uppspelning';

  @override
  String get friendsMuteDuringPlaybackSubtitle =>
      'Dölj meddelandebanderoller när du tittar på video eller spelar spel';

  @override
  String get friendsSaveFailed => 'Det gick inte att spara dina inställningar.';

  @override
  String get chatNew => 'Nytt meddelande';

  @override
  String get chatNewSubtitle => 'Starta en chatt med en vän';

  @override
  String get chatNewGroup => 'Ny grupp';

  @override
  String get chatNewGroupSubtitle => 'Chatta med flera vänner samtidigt';

  @override
  String get chatNone => 'Inga meddelanden än.';

  @override
  String get chatYou => 'Du';

  @override
  String chatYouSaid(String text) {
    return 'Du: $text';
  }

  @override
  String get chatPhoto => 'Foto';

  @override
  String get chatEmoji => 'Emoji';

  @override
  String get chatEmojiSearch => 'Sök emoji';

  @override
  String get chatNoRecentEmoji => 'Inga nyligen använda emojier';

  @override
  String get chatViewPhoto => 'Visa foto';

  @override
  String get chatHint => 'Skriv ett meddelande';

  @override
  String get chatAttach => 'Skicka en bild';

  @override
  String get chatEdited => 'redigerad';

  @override
  String get chatSeen => 'Sett';

  @override
  String get chatSent => 'Skickat';

  @override
  String get chatEditing => 'Redigera meddelande';

  @override
  String get chatMessageOptions => 'Meddelandealternativ';

  @override
  String get chatDeleteBody => 'Ska det här meddelandet raderas för alla?';

  @override
  String get chatClear => 'Rensa konversationen';

  @override
  String get chatClearBody =>
      'Vill du radera alla meddelanden i den här chatten för alla deltagare?';

  @override
  String get chatGroupInfo => 'Gruppinformation';

  @override
  String get chatGroupName => 'Gruppnamn';

  @override
  String chatMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count medlemmar',
      one: '1 medlem',
    );
    return '$_temp0';
  }

  @override
  String get chatOwner => 'Ägare';

  @override
  String get chatAdmin => 'Administratör';

  @override
  String get chatMakeAdmin => 'Gör till administratör';

  @override
  String get chatRemoveAdmin => 'Ta bort administratörsrollen';

  @override
  String get chatRemoveMember => 'Ta bort från gruppen';

  @override
  String get chatAddMember => 'Lägg till personer';

  @override
  String get chatNobodyToAdd => 'Det finns ingen kvar att lägga till.';

  @override
  String get chatLeave => 'Lämna gruppen';

  @override
  String get chatLeaveBody =>
      'Vill du lämna den här gruppen? Då måste någon lägga till dig igen för att du ska kunna gå med igen.';

  @override
  String get chatCreate => 'Skapa grupp';

  @override
  String get chatPickMembers => 'Välj minst två vänner';

  @override
  String chatNewMessageFrom(String name) {
    return 'Nytt meddelande från $name';
  }

  @override
  String get chatImageTooLarge => 'Den bilden är över 8 MB stor.';

  @override
  String get chatImageUnsupported =>
      'Endast bilder i formaten PNG, JPEG, GIF och WebP kan skickas.';

  @override
  String get embeddedBrowserNotAvailable =>
      'Den inbyggda webbläsaren är inte tillgänglig på den här plattformen.';

  @override
  String get adminRestartServerConfirmation =>
      'Är du säker på att du vill starta om servern?';

  @override
  String get adminShutdownServerConfirmation =>
      'Är du säker på att du vill stänga av servern? Du måste starta den manuellt igen.';

  @override
  String get internal => 'Intern';

  @override
  String get idle => 'Inaktiv';

  @override
  String get os => 'OS';

  @override
  String get adminNoUsersFound => 'Inga användare hittades';

  @override
  String get adminNoUsersMatchSearch => 'Inga användare matchar din sökning';

  @override
  String get adminNoDevicesFound => 'Inga enheter hittades';

  @override
  String get adminNoDevicesMatchCurrentFilters =>
      'Inga enheter matchar de aktuella filtren';

  @override
  String get remoteAccess => 'Fjärråtkomst';

  @override
  String get localOnly => 'Endast lokalt';

  @override
  String get adminMediaAnalyticsLoadFailed =>
      'Kunde inte läsa in mediaanalysen';

  @override
  String get analyticsCombinedAcrossLibraries =>
      'Sammanslagen analys för alla mediebibliotek.';

  @override
  String get analyticsTopArtists => 'Toppartister';

  @override
  String get analyticsTopAuthors => 'Toppförfattare';

  @override
  String get analyticsTopContributors => 'Främsta bidragsgivare';

  @override
  String analyticsLibrariesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bibliotek',
      one: '1 bibliotek',
    );
    return '$_temp0';
  }

  @override
  String get analyticsNoIndexedMediaTotals =>
      'Inga indexerade mediesummor är tillgängliga för det här valet än.';

  @override
  String get analyticsLibraryDetails => 'Biblioteksdetaljer';

  @override
  String get analyticsLibraryBreakdown => 'Fördelning per bibliotek';

  @override
  String get analyticsNoLibrariesAvailable => 'Inga bibliotek är tillgängliga.';

  @override
  String get analyticsLibraryShare => 'Fördelning av objekt per bibliotek';

  @override
  String get analyticsTopRating => 'Vanligaste betyget';

  @override
  String get analyticsTypicalRuntime => 'Typisk speltid';

  @override
  String analyticsShareOfItems(String percent) {
    return '$percent % av objekten';
  }

  @override
  String get adminServerAdministrationTitle => 'Serveradministration';

  @override
  String get adminServerPathData => 'Data';

  @override
  String get adminServerPathImageCache => 'Bildcache';

  @override
  String get adminServerPathCache => 'Cache';

  @override
  String get adminServerPathLogs => 'Loggar';

  @override
  String get adminServerPathMetadata => 'Metadata';

  @override
  String get adminServerPathTranscode => 'Omkodning';

  @override
  String get adminServerPathWeb => 'Webb';

  @override
  String get adminNoServerPathsReturned => 'Servern returnerade inga sökvägar.';

  @override
  String adminPercentUsed(int percent) {
    return '$percent % använt';
  }

  @override
  String get userActivity => 'Användaraktivitet';

  @override
  String get systemEvents => 'Systemhändelser';

  @override
  String get needsAttention => 'Kräver åtgärd';

  @override
  String get homeVideos => 'Hemvideor';

  @override
  String get mixedContent => 'Blandat innehåll';

  @override
  String get homeVideosAndPhotos => 'Hemvideor och foton';

  @override
  String get mixedMoviesAndShows => 'Blandade filmer och serier';

  @override
  String get dolbyVision => 'Dolby Vision';

  @override
  String get noRecordingsFound => 'Inga inspelningar hittades';

  @override
  String noImagePagesFoundInArchive(String extension) {
    return 'Inga bildsidor hittades i .$extension-arkivet.';
  }

  @override
  String embeddedRendererFailed(int code, String description) {
    return 'Den inbyggda renderaren misslyckades ($code): $description';
  }

  @override
  String epubRendererFailed(int code, String description) {
    return 'EPUB-renderaren misslyckades ($code): $description';
  }

  @override
  String missingLocalFileForReader(String uri) {
    return 'Lokal fil saknas för läsaren: $uri';
  }

  @override
  String httpStatusWhileOpeningBookData(int status, String uri) {
    return 'HTTP $status när bokdata skulle öppnas från $uri';
  }

  @override
  String get noReadableBookEndpointAvailable =>
      'Ingen tillgänglig källa för att läsa boken';

  @override
  String unsupportedComicArchiveFormat(String extension) {
    return 'Serietidningsarkivet stöds inte: .$extension';
  }

  @override
  String get cbrExtractionPluginUnavailable =>
      'Tillägget för att packa upp CBR-arkiv är inte tillgängligt på den här plattformen.';

  @override
  String get failedToExtractCbrArchive => 'Kunde inte extrahera .cbr-arkivet.';

  @override
  String get cb7ExtractionUnavailable =>
      'CB7-extrahering är inte tillgänglig på den här plattformen.';

  @override
  String get cb7ExtractionPluginUnavailable =>
      'Tillägget för att packa upp CB7-arkiv är inte tillgängligt på den här plattformen.';

  @override
  String get autoHdrSwitching => 'Automatisk HDR-växling';

  @override
  String get autoHdrSwitchingDescription =>
      'Aktivera HDR automatiskt vid uppspelning av HDR-video och återställ visningsläget när du avslutar.';

  @override
  String get whenFullscreen => 'I helskärm';

  @override
  String get changeArtwork => 'Byt omslagsbild';

  @override
  String get missing => 'Saknas';

  @override
  String get clearAllArtworkButton => 'Rensa alla omslagsbilder?';

  @override
  String get clearAllArtworkWarning =>
      'Är du säker på att du vill rensa alla nedladdade omslagsbilder?';

  @override
  String get confirmClear => 'Bekräfta rensning';

  @override
  String confirmClearMessage(String itemType) {
    return 'Är du säker på att du vill rensa $itemType?';
  }

  @override
  String get uploadButton => 'Ladda upp?';

  @override
  String get resolutionLabel => 'Upplösning: ';

  @override
  String get onlyShowInterfaceLanguage =>
      'Visa endast omslagsbilder på gränssnittsspråket';

  @override
  String get confirmClearAll => 'Bekräfta att alla bilder ska tas bort';

  @override
  String get imageUploadSuccess => 'Bilden har laddats upp!';

  @override
  String imageUploadFailed(String error) {
    return 'Kunde inte ladda upp bilden: $error';
  }

  @override
  String imageDownloadFailed(String error) {
    return 'Kunde inte ange bilden: $error';
  }

  @override
  String imageDeleteFailed(String error) {
    return 'Kunde inte ta bort bilden: $error';
  }

  @override
  String clearAllArtworkFailed(String error) {
    return 'Kunde inte rensa alla omslagsbilder: $error';
  }

  @override
  String get yes => 'Ja';

  @override
  String get posterCategory => 'Affisch';

  @override
  String get backdropsCategory => 'Bakgrundsbilder';

  @override
  String get bannerCategory => 'Banner';

  @override
  String get logoCategory => 'Logotyp';

  @override
  String get thumbnailCategory => 'Miniatyrbild';

  @override
  String get artCategory => 'Grafik';

  @override
  String get discArtCategory => 'Skivgrafik';

  @override
  String get screenshotCategory => 'Skärmbild';

  @override
  String get boxCoverCategory => 'Omslag';

  @override
  String get boxRearCoverCategory => 'Baksidesomslag';

  @override
  String get menuArtCategory => 'Menygrafik';

  @override
  String get confirmItemPoster => 'affischen';

  @override
  String get confirmItemBackdrop => 'bakgrundsbilden';

  @override
  String get confirmItemBanner => 'bannern';

  @override
  String get confirmItemLogo => 'logotypen';

  @override
  String get confirmItemThumbnail => 'miniatyrbilden';

  @override
  String get confirmItemArt => 'grafiken';

  @override
  String get confirmItemDiscArt => 'skivgrafiken';

  @override
  String get confirmItemScreenshot => 'skärmbilden';

  @override
  String get confirmItemBoxCover => 'omslaget';

  @override
  String get confirmItemBoxRearCover => 'baksidesomslaget';

  @override
  String get confirmItemMenuArt => 'menygrafiken';

  @override
  String get resolutionAll => 'Alla';

  @override
  String get resolutionHigh => 'Hög (1080p+)';

  @override
  String get resolutionMedium => 'Mellan (720p)';

  @override
  String get resolutionLow => 'Låg (<720p)';

  @override
  String get sources => 'Källor';

  @override
  String get audiobookChapters => 'Kapitel';

  @override
  String get audiobookBookmarks => 'Bokmärken';

  @override
  String get audiobookNotes => 'Anteckningar';

  @override
  String get audiobookQueue => 'Kö';

  @override
  String get audiobookTimeline => 'Tidslinje';

  @override
  String get audiobookTimelineEmpty => 'Tidslinjen är tom';

  @override
  String get audiobookFocusedTimeline => 'Fokuserad tidslinje';

  @override
  String get audiobookFullTimeline => 'Fullständig tidslinje';

  @override
  String get audiobookExportBookmarks => 'Exportera bokmärken';

  @override
  String get audiobookExportNotes => 'Exportera anteckningar';

  @override
  String get audiobookExportAll => 'Exportera allt';

  @override
  String audiobookExportSuccess(String path) {
    return 'Exporterat till $path';
  }

  @override
  String audiobookExportFailed(String error) {
    return 'Exporten misslyckades: $error';
  }

  @override
  String get audiobookLyrics => 'Låttexter';

  @override
  String get audiobookAddBookmark => 'Lägg till bokmärke';

  @override
  String get audiobookAddNote => 'Lägg till anteckning';

  @override
  String get audiobookEditNote => 'Redigera anteckning';

  @override
  String get audiobookNoteHint => 'Skriv en anteckning för det här stället';

  @override
  String get audiobookSleepTimer => 'Insomningstimer';

  @override
  String get audiobookSleepOff => 'Av';

  @override
  String get audiobookSleepEndOfChapter => 'Slutet av kapitlet';

  @override
  String get audiobookSleepCustom => 'Anpassad';

  @override
  String audiobookSleepRemaining(String remaining) {
    return '$remaining kvar';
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
  String get audiobookPlaybackSpeed => 'Uppspelningshastighet';

  @override
  String get audiobookRemainingTime => 'Återstår';

  @override
  String get audiobookElapsedTime => 'Förfluten tid';

  @override
  String audiobookSkipBackSeconds(int seconds) {
    return '$seconds s bakåt';
  }

  @override
  String audiobookSkipForwardSeconds(int seconds) {
    return '$seconds s framåt';
  }

  @override
  String get audiobookPreviousChapter => 'Föregående kapitel';

  @override
  String get audiobookNextChapter => 'Nästa kapitel';

  @override
  String audiobookChapterIndicator(int current, int total) {
    return 'Kapitel $current av $total';
  }

  @override
  String get audiobookNoChapters => 'Inga kapitel';

  @override
  String get audiobookNoBookmarks => 'Inga bokmärken än';

  @override
  String get audiobookNoNotes => 'Inga anteckningar än';

  @override
  String audiobookBookmarkAdded(String position) {
    return 'Bokmärke tillagt vid $position';
  }

  @override
  String get audiobookSpeedReset => 'Återställ till normal hastighet (1,0×)';

  @override
  String audiobookSpeedCustomLabel(String value) {
    return '$value×';
  }

  @override
  String get audiobookSave => 'Spara';

  @override
  String get audiobookCancel => 'Avbryt';

  @override
  String get audiobookDelete => 'Radera';

  @override
  String get subtitlePreferencesDescription =>
      'Ändra undertextlägen, standardspråk, utseende och renderingsalternativ.';

  @override
  String get subtitleRendering => 'Undertextrendering';

  @override
  String get displayOptions => 'Visningsalternativ';

  @override
  String get releaseDateAscending => 'Releasedatum (stigande)';

  @override
  String get releaseDateDescending => 'Releasedatum (fallande)';

  @override
  String get groupContributions => 'Gruppera bidrag';

  @override
  String get groupMultipleRoles => 'Gruppera flera roller';

  @override
  String get libraryWriteAccessWarningTitle =>
      'Varning om skrivåtkomst till biblioteket';

  @override
  String get libraryWriteAccessHowToFix => 'Så här åtgärdar du det:';

  @override
  String get libraryWriteAccessFixSteps =>
      '1. Ge Jellyfins tjänsteanvändare skrivbehörighet till mediebibliotekets mappar på servern (t.ex. användaren jellyfin eller det användar- och grupp-ID som angetts med PUID/PGID i Docker).\n\n2. Du kan också öppna Bibliotek i Jellyfins kontrollpanel, redigera biblioteket och stänga av ”Spara omslagsbilder i mediemapparna”. Då lagras bilderna i Jellyfins interna databas.';

  @override
  String get dismiss => 'Stäng';

  @override
  String libraryWriteAccessProactiveBody(
    String libraryName,
    String failedPath,
  ) {
    return 'Inställningen ”Spara omslagsbilder i mediemapparna” är aktiverad för biblioteket ”$libraryName”. Jellyfin har testat skrivåtkomsten och saknar behörighet att skriva till den här mappen:\n\n$failedPath';
  }

  @override
  String get libraryWriteAccessReactiveBody =>
      'Jellyfin verkar inte ha kunnat uppdatera omslagsbilden. Inställningen ”Spara omslagsbilder i mediemapparna” är aktiverad för biblioteket. Felet uppstår oftast när Jellyfins serverprocess saknar skrivbehörighet till mediemapparna.';

  @override
  String get replay => 'Spela upp igen';

  @override
  String get fileInformation => 'Filinformation';

  @override
  String fileSizeFormat(Object size, Object format) {
    return 'Storlek: $size  •  Format: $format';
  }

  @override
  String dateCreatedFormat(Object date) {
    return 'Datum för tillägg: $date';
  }

  @override
  String showAllAudioTracks(int count) {
    return 'Visa alla ($count) ljudspår';
  }

  @override
  String showAllSubtitleTracks(int count) {
    return 'Visa alla ($count) undertextspår';
  }

  @override
  String get checkingDirectPlay => 'Kontrollerar stöd för direktuppspelning...';

  @override
  String get directPlayCapabilityLabel => 'Stöd för direktuppspelning: ';

  @override
  String get forced => 'Tvingad';

  @override
  String get transcodeContainerNotSupported =>
      'Containerformatet stöds inte av spelaren.';

  @override
  String get transcodeVideoCodecNotSupported => 'Videocodec stöds inte.';

  @override
  String get transcodeAudioCodecNotSupported => 'Ljudcodec stöds inte.';

  @override
  String get transcodeSubtitleCodecNotSupported =>
      'Undertextformatet stöds inte (kräver inbränning).';

  @override
  String get transcodeAudioProfileNotSupported => 'Ljudprofilen stöds inte.';

  @override
  String get transcodeVideoProfileNotSupported => 'Videoprofilen stöds inte.';

  @override
  String get transcodeVideoLevelNotSupported => 'Videonivån stöds inte.';

  @override
  String get transcodeVideoResolutionNotSupported =>
      'Videoupplösningen stöds inte av den här enheten.';

  @override
  String get transcodeVideoBitDepthNotSupported =>
      'Videons bitdjup stöds inte.';

  @override
  String get transcodeVideoFramerateNotSupported =>
      'Videons bildfrekvens stöds inte.';

  @override
  String get transcodeContainerBitrateExceedsLimit =>
      'Filens bithastighet överskrider strömningsgränsen.';

  @override
  String get transcodeVideoBitrateExceedsLimit =>
      'Videons bithastighet överskrider streaminggränsen.';

  @override
  String get transcodeAudioBitrateExceedsLimit =>
      'Ljudets bithastighet överskrider streaminggränsen.';

  @override
  String get transcodeAudioChannelsNotSupported =>
      'Antalet ljudkanaler stöds inte.';

  @override
  String transcodeAudioCodecWithCodec(String codec) {
    return 'Ljudkodek ($codec) stöds inte direkt.';
  }

  @override
  String transcodeAudioCodecHintPassthrough(String codec) {
    return 'Tips: Om din receiver eller soundbar stöder $codec kan du aktivera direktöverföring i ljudinställningarna.';
  }

  @override
  String transcodeAudioChannelsExceeded(int channels) {
    return 'Ljudspårets $channels kanaler är fler än spelaren stöder.';
  }

  @override
  String get transcodeAudioChannelsHint =>
      'Tips: Justera ”Max antal ljudkanaler” eller nedmixningen av flerkanalsljud i ljudinställningarna.';

  @override
  String get transcodeSubtitleBurnInAssDisabled =>
      'Undertexter i ASS/SSA-format måste omkodas eftersom direktuppspelning är inaktiverad.';

  @override
  String get transcodeSubtitleBurnInAssHint =>
      'Tips: Aktivera ”Direktuppspelning av ASS/SSA” i uppspelningsinställningarna för att spela upp utan omkodning.';

  @override
  String get transcodeSubtitleBurnInPgsDisabled =>
      'PGS-undertexter måste omkodas eftersom direktuppspelning är inaktiverad.';

  @override
  String get transcodeSubtitleBurnInPgsHint =>
      'Tips: Aktivera ”Direktuppspelning av PGS” i uppspelningsinställningarna för att spela upp utan omkodning.';

  @override
  String transcodeSubtitleNotSupportedWithCodec(String codec) {
    return 'Undertextformatet ($codec) stöds inte direkt och måste brännas in.';
  }

  @override
  String transcodeBitrateExceededWithValues(
    String fileBitrate,
    String maxBitrate,
  ) {
    return 'Filens bithastighet ($fileBitrate) överskrider den inställda strömningsgränsen ($maxBitrate).';
  }

  @override
  String transcodeServerBitrateExceededWithValues(
    String fileBitrate,
    String maxBitrate,
  ) {
    return 'Filens bithastighet ($fileBitrate) överskrider strömningsgränsen som har angetts på servern ($maxBitrate).';
  }

  @override
  String get transcodeBitrateHint =>
      'Tips: Öka \"Max streamingbitrate\" i uppspelningsinställningarna för att tillåta direktsaming.';

  @override
  String get transcodeResolutionHint =>
      'Tips: Höj ”Högsta upplösning” i uppspelningsinställningarna för att tillåta direktströmning.';

  @override
  String get transcodeVideoRangeNotSupported =>
      'Dynamiskt omfång för video (t.ex. Dolby Vision/HDR) stöds inte av denna skärm.';

  @override
  String get transcodeDolbyVisionProfile7ElDisabled =>
      'Direktuppspelning av förbättringslagret i Dolby Vision-profil 7 är inaktiverad.';

  @override
  String get transcodeDolbyVisionProfile7ElHint =>
      'Tips: Aktivera ”Direktuppspelning av Dolby Vision-profil 7” i uppspelningsinställningarna om skärmen stöder det.';

  @override
  String get transcodeDolbyVisionFallbackPreferenceTranscode =>
      'Omkodning är valt som reservalternativ för Dolby Vision.';

  @override
  String get transcodeDolbyVisionFallbackHint =>
      'Tips: Välj HDR10 som reservalternativ för Dolby Vision i uppspelningsinställningarna för att undvika omkodning.';

  @override
  String get transcodeDisplayReportsNoHdr =>
      'Den anslutna skärmen anger inte att den stöder HDR eller Dolby Vision.';

  @override
  String get transcodeDisplayLacksHdr10ForFallback =>
      'Den anslutna skärmen saknar det HDR10-stöd som krävs för att spela upp Dolby Vision-innehållet i HDR10.';

  @override
  String get transcodeAudioSampleRateNotSupported =>
      'Ljudets samplingsfrekvens stöds inte.';

  @override
  String get transcodeAudioBitDepthNotSupported =>
      'Ljudets bitdjup stöds inte.';

  @override
  String get transcodeRefFramesNotSupported =>
      'Videon har fler referensbilder än spelaren stöder.';

  @override
  String get transcodeAnamorphicVideoNotSupported =>
      'Anamorfisk video stöds inte.';

  @override
  String get transcodeInterlacedVideoNotSupported =>
      'Sammanflätad video stöds inte.';

  @override
  String get transcodeSecondaryAudioNotSupported =>
      'Den sekundära ljudströmmen måste omkodas.';

  @override
  String get transcodeDirectPlayError =>
      'Direktuppspelning stöds inte för detta medieformat.';

  @override
  String get sortServerOrder => 'Serverns sorteringsordning';

  @override
  String get sortAlphabetical => 'Alfabetisk';

  @override
  String get sortReleaseAscending => 'Utgivningsordning (stigande)';

  @override
  String get sortReleaseDescending => 'Utgivningsordning (fallande)';

  @override
  String get sortCustomDragDrop => 'Anpassad (dra och släpp)';

  @override
  String sortCurrent(String option) {
    return 'Sortera: $option';
  }

  @override
  String get playlistSortOptions => 'Sorteringsalternativ för spellistor';

  @override
  String playlistSortPill(String sort) {
    return 'Sortera: $sort';
  }

  @override
  String playlistFilterPill(String filter) {
    return 'Filter: $filter';
  }

  @override
  String get resetSort => 'Återställ sortering';

  @override
  String rewatchSeasonEpisode(int season, int episode) {
    return 'Se om S$season:E$episode';
  }

  @override
  String get rewatchPlaylist => 'Se om spellistan';

  @override
  String get noSubtitlesFound => 'Inga undertexter hittades.';

  @override
  String get adminControls => 'Administratörskontroller';

  @override
  String get impellerRendering => 'Renderingsmotor (Impeller)';

  @override
  String get impellerRenderingSubtitle =>
      'Impeller är Flutters moderna GPU-renderare som ger mjukare animationer och mindre hackande. På vissa TV-boxar och äldre GPU:er kan den orsaka grafikfel eller svart video – stäng av den om du ser sådant. Automatiskt väljer det bästa standardvärdet för din enhet. Starta om Moonfin för att tillämpa ändringen.';

  @override
  String get impellerAuto => 'Automatiskt';

  @override
  String get impellerOn => 'På';

  @override
  String get impellerOff => 'Av';

  @override
  String get impellerRestartTitle => 'Omstart krävs';

  @override
  String get impellerRestartMessage =>
      'Moonfin måste startas om för att byta renderingsmotor. Stäng appen nu och öppna den igen för att tillämpa ändringen.';

  @override
  String get impellerCloseNow => 'Stäng appen nu';

  @override
  String get adminRefreshLibrary => 'Uppdatera bibliotek';

  @override
  String get adminRefreshAllLibraries => 'Uppdatera alla bibliotek';

  @override
  String get adminRepoSortDateOldest => 'Datum tillagt (äldst först)';

  @override
  String get adminRepoSortDateNewest => 'Datum tillagt (nyast först)';

  @override
  String get adminRepoSortNameAsc => 'Alfabetiskt (A till Ö)';

  @override
  String get adminRepoSortNameDesc => 'Alfabetiskt (Ö till A)';

  @override
  String adminAnalyticsLoadingProgress(int percentage) {
    return 'Läser in serverstatistik… $percentage %';
  }

  @override
  String get adminLibChapterImageResolutionMatchSource => 'Matcha källan';

  @override
  String get imdbTop250Movies => 'De 250 högst betygsatta filmerna på IMDb';

  @override
  String get imdbTop250TvShows => 'De 250 högst betygsatta tv-serierna på IMDb';

  @override
  String get imdbMostPopularMovies => 'De populäraste filmerna på IMDb';

  @override
  String get imdbMostPopularTvShows => 'De populäraste tv-serierna på IMDb';

  @override
  String get imdbLowestRatedMovies => 'De lägst betygsatta filmerna på IMDb';

  @override
  String get imdbTopEnglishMovies =>
      'De högst betygsatta engelskspråkiga filmerna på IMDb';

  @override
  String get addToWatchlist => 'Lägg till i bevakningslistan';

  @override
  String get removeFromWatchlist => 'Ta bort från bevakningslistan';

  @override
  String get watchlistUpdateFailed =>
      'Det gick inte att uppdatera bevakningslistan';

  @override
  String get adminSearchParameters => 'Sökparametrar';

  @override
  String get adminCurrentMetadata => 'Aktuella metadata';

  @override
  String get adminLabelYear => 'År';

  @override
  String get adminReplaceImages => 'Ersätt befintliga bilder';

  @override
  String get adminBackToSearch => 'Tillbaka till sökkriterierna';

  @override
  String get grouping => 'Gruppering';

  @override
  String get groupByType => 'Gruppera efter typ';

  @override
  String get playlistTypes => 'Typer av spellistor';

  @override
  String get playlistTypeVideo => 'Video';

  @override
  String get playlistTypeMusicVideo => 'Musikvideo';

  @override
  String get playlistTypeAudio => 'Ljud (musik)';

  @override
  String get playlistTypeAudiobook => 'Ljudbok';

  @override
  String get playlistTypeBook => 'Bok';

  @override
  String get playlistTypePhoto => 'Foto';

  @override
  String get playlistTypeMixed => 'Mixat';

  @override
  String get videoPlaylistsSection => 'Spellistor (video)';

  @override
  String get musicVideoPlaylistsSection => 'Spellistor med musikvideor';

  @override
  String get audioPlaylistsSection => 'Spellistor (ljud)';

  @override
  String get audiobookPlaylistsSection => 'Spellistor (ljudböcker)';

  @override
  String get bookPlaylistsSection => 'Spellistor (böcker)';

  @override
  String get photoPlaylistsSection => 'Spellistor (foton)';

  @override
  String get mixedPlaylistsSection => 'Spellistor (blandat)';

  @override
  String get currentTime => 'Aktuell tid';

  @override
  String get playbackTimeDisplay => 'Tidsvisning vid förloppsindikatorn';

  @override
  String get settingsPlaybackTimeDisplayDescription =>
      'Välj vilka tidsmarkeringar som ska visas runt uppspelningsindikatorn.';

  @override
  String get playbackTimeTotal => 'Total speltid';

  @override
  String get playbackTimeRemaining => 'Återstående tid';

  @override
  String get playbackTimeEndsAt => 'Slutar vid';

  @override
  String get playbackTimeElapsed => 'Förfluten tid';

  @override
  String get playbackTimeVideoSection => 'Videospelare';

  @override
  String get playbackTimeMusicSection => 'Musikspelare';

  @override
  String get playbackTimeSlotDescription =>
      'Välj vad som ska visas här, eller dölj det.';

  @override
  String get playbackTimeAboveBarLeft => 'Ovanför stapeln, till vänster';

  @override
  String get playbackTimeAboveBarCenter => 'Ovanför stapeln, i mitten';

  @override
  String get playbackTimeAboveBarRight => 'Ovanför stapeln, till höger';

  @override
  String get playbackTimeBelowBarLeft => 'Under stapeln, till vänster';

  @override
  String get playbackTimeBelowBarCenter => 'Under stapeln, i mitten';

  @override
  String get playbackTimeBelowBarRight => 'Under stapeln, till höger';

  @override
  String get settingsMusicPlaybackTimeDescription =>
      'Välj vad som ska visas till höger om musikens förloppsindikator.';

  @override
  String get groupByTitle => 'Gruppera efter';

  @override
  String get groupByDecade => 'Årtionde';

  @override
  String get groupByParentalRating => 'Åldersgräns';

  @override
  String get groupByStudio => 'Studio';

  @override
  String get showAlphabeticalFilters => 'Visa alfabetet';

  @override
  String get libraryFolderView => 'Mappvy';

  @override
  String get personalRatingStyle => 'Personlig betygsättningsstil';

  @override
  String get personalRatingThumbs => 'Gilla / ogilla';

  @override
  String get personalRatingStars => '5 stjärnor';

  @override
  String get personalRatingNumeric => 'Betyg på en skala från 1 till 10';

  @override
  String get personalRatingIntervals => 'Betygsintervall';

  @override
  String get personalRatingIntervalWhole => 'Hela poäng (1)';

  @override
  String get personalRatingIntervalHalf => 'Halva poäng (0,5)';

  @override
  String get personalRatingIntervalQuarter => 'Kvartspoäng (0,25)';

  @override
  String get rate => 'Sätt betyg';

  @override
  String get like => 'Gilla';

  @override
  String get dislike => 'Ogilla';

  @override
  String get personalRatingClear => 'Ta bort betyget';

  @override
  String get personalRatingRated => 'Betygsatt';

  @override
  String get personalRatingMine => 'Mitt betyg';

  @override
  String get personalRatingSaveFailed => 'Det gick inte att spara betyget';

  @override
  String get increase => 'Öka';

  @override
  String get decrease => 'Minska';

  @override
  String personalRatingOutOfTen(String rating) {
    return '$rating / 10';
  }

  @override
  String personalRatingOutOfFive(String rating) {
    return '$rating / 5';
  }

  @override
  String get filterInProgress => 'Pågår';

  @override
  String get filterUnreleased => 'Ej släppt';

  @override
  String get filterTrailers => 'Trailrar';

  @override
  String get filterExtras => 'Extramaterial';

  @override
  String get filterThemeSongs => 'Temasånger';

  @override
  String get filterThemeVideos => 'Temavideor';

  @override
  String get source => 'Källa';

  @override
  String get years => 'Årtal';

  @override
  String get audioLanguage => 'Ljudspråk';

  @override
  String get subtitleLanguage => 'Språk på undertexterna';

  @override
  String get clearFilters => 'Rensa filter';

  @override
  String get seerrShortcutsRow => 'Bläddra i Seerr';

  @override
  String get seerrReleased => 'Släppt';

  @override
  String get seerrMinRating => 'Lägsta betyg';

  @override
  String get seerrMinVotes => 'Minsta antal röster';

  @override
  String get seerrOriginalLanguage => 'Originalspråk';

  @override
  String get seerrRuntime => 'Speltid';

  @override
  String get seerrStatusReturning => 'Återkommer';

  @override
  String get seerrStatusPlanned => 'Planerad';

  @override
  String get seerrStatusInProduction => 'Under produktion';

  @override
  String get seerrStatusCanceled => 'Avbruten';

  @override
  String get seerrStatusPilot => 'Pilotavsnitt';

  @override
  String seerrReleasedDecade(int year) {
    return '${year}s';
  }

  @override
  String seerrReleasedBefore(int year) {
    return 'Före $year';
  }

  @override
  String seerrMinimumValue(int value) {
    return '$value+';
  }

  @override
  String seerrRuntimeUnder(String duration) {
    return 'Under tiden $duration';
  }

  @override
  String seerrRuntimeBetween(String from, String to) {
    return '$from till $to';
  }

  @override
  String seerrRuntimeOver(String duration) {
    return 'Över $duration';
  }

  @override
  String get subtitleHdrSeparate => 'Separat HDR-stil';

  @override
  String get subtitleHdrSeparateSubtitle =>
      'Vitt är betydligt ljusare i HDR än i SDR, så en mörkare inställning här förhindrar bländning';

  @override
  String get subtitleBold => 'Fet text';

  @override
  String get subtitleStrokeWidth => 'Textkonturens bredd';

  @override
  String get subtitleFont => 'Teckensnitt';

  @override
  String get subtitleFontDescription =>
      'Teckensnitt hämtas från Google Fonts första gången du väljer dem';

  @override
  String subtitleFontDownloadFailed(String font) {
    return 'Det gick inte att ladda ner $font';
  }

  @override
  String get subtitleShadow => 'Textskugga';

  @override
  String get subtitleShadowIntensity => 'Skuggintensitet';

  @override
  String get subtitleShadowOffset => 'Skuggförskjutning';

  @override
  String get subtitleShadowBlur => 'Skuggans oskärpa';

  @override
  String get scrollSensitivity => 'Rullningskänslighet';

  @override
  String get scrollSensitivitySubtitle =>
      'Hur långt man bläddrar per steg på mushjulet';

  @override
  String get mediaDetailsAndSpoilers => 'Information om medier och spoilers';

  @override
  String get openTrailersExternally => 'Öppna trailrar i en extern app';

  @override
  String get openTrailersExternallySubtitle =>
      'Trailers öppnas i YouTube-appen eller i webbläsaren istället för i den inbyggda spelaren';

  @override
  String get hideDetailsMediaDescription => 'Dölj mediebeskrivningen';

  @override
  String get hideDetailsMediaDescriptionSubtitle =>
      'Dölj beskrivningen av filmen eller avsnittet.';

  @override
  String get toggleMediaDescriptionVisibility =>
      'Visa/dölj beskrivningen av mediet';

  @override
  String get toggleMediaDescriptionVisibilityDescription =>
      'Dölj mediebeskrivningar på olika detaljsidor.';

  @override
  String get mediaDescriptionVisibilityTitle => 'Visning av mediebeskrivningar';

  @override
  String get hideMediaDescriptionMovie => 'Filmsidor';

  @override
  String get hideMediaDescriptionMovieSubtitle =>
      'Dölj beskrivningar på filmsidorna';

  @override
  String get hideMediaDescriptionShow => 'Seriesidor';

  @override
  String get hideMediaDescriptionShowSubtitle =>
      'Dölj beskrivningar på seriernas detaljsidor';

  @override
  String get hideMediaDescriptionSeason => 'Säsongssidor';

  @override
  String get hideMediaDescriptionSeasonSubtitle =>
      'Dölj beskrivningarna på säsongsöversiktssidorna';

  @override
  String get hideMediaDescriptionEpisode => 'Avsnittssidor';

  @override
  String get hideMediaDescriptionEpisodeSubtitle =>
      'Dölj beskrivningar på avsnittssidor, i säsongernas avsnittslistor och i spelarens sidopanel';

  @override
  String get hideMediaDescriptionBoxSet => 'Samlingssidor';

  @override
  String get hideMediaDescriptionBoxSetSubtitle =>
      'Dölj beskrivningarna på sidorna för samlingar och boxset';

  @override
  String get detailUseSeriesThumbnails => 'Använd miniatyrbilder för serier';

  @override
  String get detailUseSeriesThumbnailsSubtitle =>
      'Ersätt alla miniatyrbilder på den klassiska detaljsidan med seriens miniatyrbild';

  @override
  String get minimalistEpisodeDetails => 'Minimalistiska avsnittsdetaljer';

  @override
  String get minimalistEpisodeDetailsSubtitle =>
      'Visa varje avsnitts beskrivning, speltid och förlopp på Minimalists avsnittskort.';

  @override
  String get hideHomeMediaDescription => 'Dölj mediebeskrivningen';

  @override
  String get hideHomeMediaDescriptionSubtitle =>
      'Dölj beskrivningen av filmen eller avsnittet.';

  @override
  String get hideHomeWatchProgress => 'Dölj framstegsindikatorn';

  @override
  String get hideHomeWatchProgressSubtitle =>
      'Dölj förloppsindikatorn på affischen för titlar du har börjat titta på.';

  @override
  String get hideHomeUnwatchedCount => 'Dölj antalet osedda avsnitt';

  @override
  String get hideHomeUnwatchedCountSubtitle =>
      'Dölj ikonen som visar hur många avsnitt som återstår att titta på.';

  @override
  String get continueWatchingAndNextUpHeader =>
      'Fortsätt titta och Näst på tur';

  @override
  String get setupSkip => 'Hoppa över konfigurationen';

  @override
  String get setupNavbarQuestion => 'Var ska navigeringen visas?';

  @override
  String get setupMediaBarQuestion =>
      'Hur ska den övre delen av din startskärm se ut?';

  @override
  String get setupHomeRowsQuestion => 'Hur ska dina rader se ut?';

  @override
  String get setupDetailQuestion =>
      'Hur ska en film eller serie visas när du öppnar den?';

  @override
  String get setupTourQuestion =>
      'Nu är du klar. Här är fler funktioner att upptäcka.';

  @override
  String get setupPlaybackLanguages => 'Språk för uppspelning';

  @override
  String get setupOptional => 'Valfritt';

  @override
  String get setupStyleClassic => 'Klassisk';

  @override
  String get setupStyleModern => 'Modern';

  @override
  String get setupRowsClassicHint =>
      'Kompakt. Fler rader syns på skärmen samtidigt.';

  @override
  String get setupRowsModernHint => 'Större kort med rubriker under.';

  @override
  String get setupRowsCarouselHint =>
      'Affischer med en stor informationsruta längst ner.';

  @override
  String get setupDetailClassicHint => 'Allt samlat i en enda stapel.';

  @override
  String get setupDetailModernHint =>
      'Filmisk vy med flikar för medverkande och extramaterial.';

  @override
  String get setupStyleSpotlight => 'Spotlight';

  @override
  String get setupDetailSpotlightHint =>
      'Stor titelbild i fokus, med popupkort för medverkande och extramaterial.';

  @override
  String get setupStyleNouveau => 'Nouveau';

  @override
  String get setupDetailNouveauHint =>
      'Helskärm, där avsnitten visas staplade istället för som flikar.';

  @override
  String get setupStyleMinimalist => 'Minimalistisk';

  @override
  String get setupDetailMinimalistHint =>
      'Omslagsbild, en uppspelningsknapp och avsnitten.';

  @override
  String get setupStyleStage => 'Stage';

  @override
  String get setupDetailStageHint =>
      'Affischen i förgrunden, med uppspelningsknappen under och informationen bredvid.';

  @override
  String get setupStylePremiere => 'Premiär';

  @override
  String get setupDetailPremiereHint =>
      'Titeln visas mitt på en bakgrundsbild i helskärm. All annan information finns längre ner på sidan.';

  @override
  String get setupStyleQuickLook => 'Översikt';

  @override
  String get setupDetailQuickLookHint =>
      'En panel öppnas över den aktuella vyn med en uppspelningsknapp och grundläggande information. Hela detaljsidan finns ett tryck bort.';

  @override
  String get setupStyleFrost => 'Frost';

  @override
  String get setupDetailFrostHint =>
      'Titeln visas i ett glasfönster mot en suddig bakgrundsbild. Flikarna ligger under knapparna.';

  @override
  String get setupStyleMarquee => 'Marquee';

  @override
  String get setupDetailMarqueeHint =>
      'Upplysta flikar ovanför titeln, en biobiljett för att starta uppspelningen och en egen flik för varje del av sidan.';

  @override
  String get marqueeNowShowing => 'Visas nu';

  @override
  String get marqueeDirectorsWriters => 'Regissörer och manusförfattare';

  @override
  String get marqueePartOf => 'Del av';

  @override
  String marqueeEpisodeNumber(int episode) {
    return 'A$episode';
  }

  @override
  String marqueeEpisodeRange(int first, int last) {
    return 'E$first-$last';
  }

  @override
  String get marqueeDirectPlayYes => 'Kan spelas upp direkt på den här enheten';

  @override
  String get marqueeEpisodeDetails => 'Avsnittsinformation';

  @override
  String get marqueeOpenSeason => 'Öppna säsongen';

  @override
  String get marqueeNowReading => 'Läser nu';

  @override
  String marqueeSeriesBook(String series, int number) {
    return '$series, bok $number';
  }

  @override
  String marqueeChapterOf(int number, int count) {
    return 'Kapitel $number av $count';
  }

  @override
  String get marqueePerson => 'Person';

  @override
  String marqueeInTitles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'I $count titlar',
      one: 'I 1 titel',
    );
    return '$_temp0';
  }

  @override
  String get marqueeComingSoon => 'Kommer snart';

  @override
  String get marqueeNotInLibrary => 'Finns inte i ditt bibliotek';

  @override
  String marqueeRequestedOn(String date) {
    return 'Begärdes $date';
  }

  @override
  String get marqueeArtist => 'Artist';

  @override
  String marqueeItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count objekt',
      one: '1 objekt',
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
    return '$count i ditt bibliotek';
  }

  @override
  String get marqueeDirectPlayNo => 'Kräver omkodning för den här enheten';

  @override
  String get setupNavbarStyleQuestion => 'Hur ska det nedre fältet se ut?';

  @override
  String get setupTopNavbarStyleQuestion => 'Hur ska den övre menyraden se ut?';

  @override
  String get setupSidebarStyleQuestion => 'Hur ska sidomenyn se ut?';

  @override
  String get setupNavbarStyleDockHint =>
      'Ett flytande, rundat fält med text under varje flik.';

  @override
  String get setupNavbarStyleSplitHint =>
      'Sökfunktionen får en egen knapp, och fältet krymper när du bläddrar.';

  @override
  String get setupNavbarStyleStripHint =>
      'Ett fält längs hela skärmens nederkant.';

  @override
  String get setupPickALook => 'Välj en stil';

  @override
  String get setupTourMoreHeader =>
      'Det finns mer att upptäcka under Inställningar';

  @override
  String get setupTourBulletRequests => 'Seerr-förfrågningar';

  @override
  String get setupTourBulletThemes => 'Anpassade teman';

  @override
  String get setupTourBulletDownloads => 'Nedladdningar offline';

  @override
  String get setupTourBulletMore => 'Och mycket mer';

  @override
  String setupStepOf(int current, int total) {
    return 'Steg $current av $total';
  }

  @override
  String get setupCurrent => 'Aktuell';

  @override
  String get setupMoonbaseTitle => 'Lägg till Moonbase på din server';

  @override
  String get setupMoonbaseHint =>
      'Ett kostnadsfritt servertillägg som ger Moonfin fler funktioner';

  @override
  String get setupMoonbaseIntro =>
      'Moonbase är gratis och körs på din server. Med det får Moonfin:';

  @override
  String get setupMoonbaseAskAdmin =>
      'Bara en serveradministratör kan installera tillägget. Skicka länken till administratören.';

  @override
  String get setupMoonbaseManualSteps =>
      'Det krävs några steg på din server för att installera programmet. Du hittar dem alla via den här länken.';

  @override
  String get setupMoonbaseInstalling => 'Installerar Moonbase...';

  @override
  String get setupMoonbaseInstalled =>
      'Moonbase är installerat. Det startas när servern startas om, vilket gör att allt som spelas upp just nu avbryts.';

  @override
  String get setupMoonbaseRestarting =>
      'Servern startas om. Moonbase startas när den är igång igen.';

  @override
  String get moonbaseFeatureSync =>
      'Inställningarna synkroniseras mellan dina enheter';

  @override
  String get moonbaseFeatureRatings =>
      'Ytterligare betyg och recensioner på TMDB';

  @override
  String get moonbaseFeatureRows => 'Anpassade rader från dina favoritlistor';

  @override
  String get moonbaseFeatureGames => 'Retrospel med synkroniserade spardata';

  @override
  String get moonbaseFeatureCalendar => 'En kalender över kommande evenemang';

  @override
  String get moonbaseFeatureCollections =>
      'Egen sorteringsordning för varje samling';

  @override
  String get moonbaseFeatureMessages =>
      'Meddelanden från din serveradministratör';

  @override
  String setupMoonbaseInstallFailed(String error) {
    return 'Moonbase kunde inte installeras. $error';
  }

  @override
  String get setupTvHint =>
      'Upp och ner för att förhandsgranska · OK för att välja · Två gånger tillbaka för att hoppa över';

  @override
  String get setupNavbarTopHint => 'Flikar längst upp på skärmen.';

  @override
  String get setupNavbarLeftHint =>
      'En smal rad med ikoner längs vänster sida.';

  @override
  String get setupNavbarBottomHint =>
      'Flikar längs nederkanten, inom bekvämt räckhåll för tummen.';

  @override
  String get setupMediaBarMoonfinHint =>
      'Stor omslagsbild med titel, information och beskrivning ovanpå.';

  @override
  String get setupMediaBarMakdHint =>
      'Stor omslagsbild med titellogotypen i fokus.';

  @override
  String get setupMediaBarBookshelfHint =>
      'Titlarna är placerade på hyllan med bokryggarna utåt, och den utvalda boken är vänd med framsidan utåt.';

  @override
  String get setupMediaBarGalleryHint =>
      'Den utvalda titeln är utfälld, med de följande titlarna på rad bredvid.';

  @override
  String get setupMediaBarBannerHint =>
      'En lägre banner ovanför raderna gör att fler rader får plats på skärmen.';

  @override
  String get setupMediaBarAyaHint =>
      'Omslagsbilden visas först i en inramad panel, med raderna direkt under.';

  @override
  String get setupMediaBarOffHint =>
      'Startskärmen visar dina rader direkt, utan något område för utvalda titlar.';

  @override
  String get runSetupAgain => 'Kör inställningsguiden igen';

  @override
  String get serverMessages => 'Meddelanden';

  @override
  String get serverMessagesEmpty => 'Inga meddelanden från din server ännu';

  @override
  String get serverMessagesMarkAllRead => 'Markera alla som lästa';

  @override
  String get serverMessagesShowButton => 'Visa knappen Meddelanden';

  @override
  String get serverMessagesShowButtonSubtitle =>
      'Lägger till en knapp i menyn för meddelanden som skickats av din serveradministratör';

  @override
  String get showBookDiscoverTab =>
      'Visa fliken Upptäck i bok- och ljudboksbibliotek';

  @override
  String get showBookDiscoverTabDescription =>
      'Bläddra bland titlar från Open Library och LibriVox i dina bok- och ljudboksbibliotek';

  @override
  String get bookFoldersAsSeries => 'Behandla bokmappar som serier';

  @override
  String get bookFoldersAsSeriesDescription =>
      'Behandla mappar som innehåller böcker som serier istället för att förlita sig på de enskilda böckernas metadata';

  @override
  String get autoDownloadNewEpisodes => 'Ladda ner nya avsnitt automatiskt';

  @override
  String get autoDownloadStop => 'Stäng av automatisk nedladdning';

  @override
  String autoDownloadKeepUnwatchedSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Laddar ner nya avsnitt, med högst $count osedda avsnitt i taget',
      one: 'Laddar ner nya avsnitt, med högst ett osett avsnitt i taget',
      zero: 'Laddar ner varje nytt avsnitt',
    );
    return '$_temp0';
  }

  @override
  String autoDownloadStopSubtitle(String quality) {
    return 'På • $quality';
  }

  @override
  String get autoDownloadTranscodedForegroundNote =>
      'Omkodade versioner laddas endast ner medan Moonfin är öppet. Originalversionen laddas också ner i bakgrunden.';

  @override
  String get autoDownloadTranscodedRunningNote =>
      'Nedladdningar med omkodad kvalitet kan inte återupptas efter ett avbrott utan måste börja om från början. Nedladdningar i originalkvalitet kan återupptas.';

  @override
  String get autoDownloadForegroundOnly =>
      'Nedladdningar sker endast när Moonfin är öppet';

  @override
  String get autoDownloadQualityTitle => 'Kvalitet vid automatisk nedladdning';

  @override
  String autoDownloadEnabledFor(String title) {
    return 'Automatisk nedladdning aktiverad för $title';
  }

  @override
  String autoDownloadStoppedFor(String title) {
    return 'Den automatiska nedladdningen av $title har avbrutits';
  }

  @override
  String get smartDownloadsSection => 'Smarta nedladdningar';

  @override
  String get smartDownloadsEnable => 'Ladda ner kommande avsnitt';

  @override
  String get smartDownloadsEnableDescription =>
      'När du har sett klart ett avsnitt på vilken enhet som helst laddar Moonfin ner de följande avsnitten. De avsnitt som laddas ner raderas så snart du har sett dem.';

  @override
  String get smartDownloadsKeepReady => 'Avsnitt att spara';

  @override
  String smartDownloadsKeepReadySubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'De närmaste $count avsnitten hålls nedladdade',
      one: 'Nästa avsnitt hålls nedladdat',
    );
    return '$_temp0';
  }

  @override
  String get smartDownloadsKeepReadyLowered =>
      'Avsnitt som redan har laddats ner sparas på din enhet. Den nya gränsen gäller för framtida nedladdningar.';

  @override
  String get autoDownloadSection => 'Automatiska nedladdningar';

  @override
  String get autoDownloadEnable => 'Aktivera automatiska nedladdningar';

  @override
  String get autoDownloadEnableSubtitle =>
      'Laddar ner nya avsnitt av de serier du följer. Befintliga avsnitt kan fortfarande laddas ner manuellt.';

  @override
  String get autoDownloadKeepUnwatched => 'Spara avsnitt som du inte har sett';

  @override
  String get autoDownloadKeepAll => 'Alla';

  @override
  String get autoDownloadDelete => 'Ta bort nedladdade avsnitt';

  @override
  String get autoDownloadDeleteFollowedSubtitle =>
      'Välj när automatiskt nedladdade avsnitt i serier du följer ska tas bort efter att du har sett dem';

  @override
  String get removeWatchedDownloads =>
      'Ta bort nedladdningar som du har tittat på';

  @override
  String get removeWatchedDownloadsSubtitle =>
      'När ska avsnitt och filmer som du själv har laddat ner tas bort? Endast de som du tittar på efter att du har aktiverat den här funktionen tas bort';

  @override
  String get removeWatchedAsk => 'Fråga mig';

  @override
  String get deleteFinishedDownloadTitle =>
      'Vill du ta bort den här nedladdningen?';

  @override
  String deleteFinishedDownloadMessage(String title) {
    return 'Du har sett klart $title. Ta bort den nedladdade kopian för att frigöra utrymme eller behåll den för att slippa frågan igen.';
  }

  @override
  String get notNow => 'Inte nu';

  @override
  String get keepDownloaded => 'Behåll nedladdningen';

  @override
  String get keepDownloadedSubtitle =>
      'Ta aldrig bort detta automatiskt efter att du har tittat på det';

  @override
  String get autoDownloadDeleteNever => 'Aldrig';

  @override
  String get autoDownloadDeleteImmediately => 'Direkt efter visning';

  @override
  String get autoDownloadDeleteAfterDay => 'En dag efter visning';

  @override
  String get autoDownloadDeleteAfterWeek => 'En vecka efter visning';

  @override
  String get autoDownloadBackgroundRefresh => 'Kontrollera i bakgrunden';

  @override
  String get autoDownloadBackgroundRefreshSubtitle =>
      'Låt systemet regelbundet söka efter nya avsnitt även när Moonfin är stängt';

  @override
  String get autoDownloadBackgroundRefreshDenied =>
      'Bakgrundsuppdatering av appar är inaktiverad för Moonfin. Aktivera den i iOS-inställningarna.';

  @override
  String get autoDownloadBackgroundRestrictedAndroid =>
      'Bakgrundsanvändningen är begränsad för Moonfin i Android-inställningarna.';

  @override
  String get autoDownloadCheckNow => 'Kontrollera nu';

  @override
  String get autoDownloadChecking => 'Kontrollerar...';

  @override
  String get autoDownloadNeverChecked => 'Har inte kontrollerats ännu';

  @override
  String autoDownloadLastCheck(String when, int queued) {
    String _temp0 = intl.Intl.pluralLogic(
      queued,
      locale: localeName,
      other: '$queued avsnitt lades i kön',
      one: '1 avsnitt lades i kön',
      zero: 'inget nytt',
    );
    return 'Senaste kontrollen $when: $_temp0';
  }

  @override
  String autoDownloadLastCheckFailed(String when, String error) {
    return 'Senaste kontrollen $when misslyckades: $error';
  }

  @override
  String get autoDownloadFollowedSeries => 'Serier jag följer';

  @override
  String get autoDownloadNoSubscriptions =>
      'Öppna en serie och välj ”Ladda ner nya avsnitt automatiskt” i nedladdningsmenyn';

  @override
  String get autoDownloadRemove => 'Sluta följa';

  @override
  String get autoDownloadStorageFull => 'För lite lagringsutrymme';

  @override
  String get autoDownloadWaitingForWifi => 'Väntar på WiFi';

  @override
  String get downloadNotificationRunning => 'Laddar ner';

  @override
  String downloadNotificationRunningBatch(int done, int total) {
    return 'Hämtar ($done/$total)';
  }

  @override
  String downloadNotificationProgress(String name, int percent) {
    return '$name – $percent %';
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
      other: 'Nedladdningarna är klara',
      one: 'Nedladdningen är klar',
    );
    return '$_temp0';
  }

  @override
  String downloadNotificationSaved(String name) {
    return '$name sparat för användning offline';
  }

  @override
  String downloadNotificationSavedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count objekt sparade för offlinebruk',
      one: '1 objekt sparat för offlinebruk',
    );
    return '$_temp0';
  }

  @override
  String downloadNotificationSeriesEpisodes(String series, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count avsnitt',
      one: '1 avsnitt',
    );
    return '$series: $_temp0';
  }

  @override
  String get downloadNotificationFailedTitle => 'Nedladdningen misslyckades';

  @override
  String downloadNotificationFailedBody(String name, String error) {
    return '$name: $error';
  }

  @override
  String get serverMessagesNotificationTitle => 'Fjärrmeddelande';

  @override
  String get serverMessagesNotificationReceived => 'Meddelande mottaget';

  @override
  String get downloadStorageLimitReached =>
      'Lagringsgränsen har nåtts. Frigör utrymme eller höj gränsen.';

  @override
  String downloadNotEnoughStorage(String needed, String free) {
    return 'För lite lagringsutrymme: $needed behövs, $free är ledigt';
  }

  @override
  String get autoDownloadStorageFullTitle =>
      'För lite lagringsutrymme för nya avsnitt';

  @override
  String autoDownloadStorageFullBody(int count, String name, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count avsnitt väntar på ledigt utrymme.',
      one: '$name behöver $size.',
    );
    return '$_temp0 Frigör utrymme eller höj nedladdningsgränsen.';
  }

  @override
  String get pageTransitions => 'Sidövergångar';

  @override
  String get pageTransitionsSubtitle =>
      'Justerar övergångstiden vid navigering mellan sidor';

  @override
  String get navigationSpeed => 'Navigeringshastighet';

  @override
  String get navigationSpeedSubtitle =>
      'Ställer in hur snabbt fokusindikatorn rör sig mellan objekt och rader';

  @override
  String get modernCardsTransitionSpeed =>
      'Övergångshastighet för moderna kort';

  @override
  String get modernCardsTransitionSpeedSubtitle =>
      'Justerar animationshastigheten när man expanderar moderna kort som är i fokus';

  @override
  String get animationSpeedExtraSlow => 'Extra långsamt';

  @override
  String get animationSpeedSlow => 'Långsamt';

  @override
  String get animationSpeedMedium => 'Mellan';

  @override
  String get animationSpeedFast => 'Snabbt';

  @override
  String get animationSpeedOff => 'Av';

  @override
  String get pageTransitionFadeNone => 'Ingen toning';

  @override
  String get pageTransitionFadeShort => 'Kort toning';

  @override
  String get pageTransitionFadeMedium => 'Medellång toning';

  @override
  String get pageTransitionFadeLong => 'Lång toning';

  @override
  String get siriRemoteSwipeSensitivity => 'Känslighet vid svep på pekplattan';

  @override
  String get siriRemoteSwipeSensitivityDescription =>
      'Hur långt fokus flyttas vid varje svep på Siri Remote-pekplattan';

  @override
  String get appleTvHomeScreen => 'Apple TV:s startskärm';

  @override
  String get topShelf => 'Översta hyllan';

  @override
  String get topShelfDescription =>
      'Det som visas på Apple TV:s startskärm ovanför Moonfin-ikonen när den väljs. Denna inställning sparas på den här enheten.';

  @override
  String get topShelfLatestMedia => 'Senaste medier';

  @override
  String get topShelfAppBanner => 'Moonfin-banner';

  @override
  String get keepVideoClearOfDynamicIsland =>
      'Håll videobilden fri från Dynamic Island';

  @override
  String get keepVideoClearOfDynamicIslandDescription =>
      'I liggande läge täcker kamerahuset ena kanten av skärmen. Detta gör att bilden inte sträcker sig ända fram till kanten, vilket endast påverkar videoklipp som är tillräckligt breda för att nå så långt.';

  @override
  String get bottomNavbarStyle => 'Stil på nedre fältet';

  @override
  String get bottomNavbarStyleDock => 'Docka';

  @override
  String get bottomNavbarStyleSplit => 'Delat';

  @override
  String get bottomNavbarStyleStrip => 'Heltäckande';

  @override
  String get bottomNavbarTabs => 'Flikar i nedre fältet';

  @override
  String get bottomNavbarTabsDescription =>
      'Du kan fästa upp till tre flikar mellan ”Hem” och ”Du”. Allt annat finns i navigeringsfältet längst ner.';

  @override
  String get bottomNavbarTabsAutomatic => 'Automatiskt';

  @override
  String get bottomNavbarTabsPinned => 'Fäst';

  @override
  String get bottomNavbarTabsAvailable => 'Tillgänglig';

  @override
  String get bottomNavbarTabsReset => 'Återställ till automatisk inställning';

  @override
  String get bottomNavbarTabsLimit =>
      'Du kan fästa upp till tre flikar. Ta bort en för att fästa en annan.';

  @override
  String get bottomNavbarTabTurnedOff => 'Avstängt under ”Knappar”';

  @override
  String get bottomNavbarSplitSearchNote =>
      'Med stilen ”Delat” har sökningen alltid en egen knapp.';

  @override
  String get bottomNavbarButtonsNote =>
      'Dessa avgör vad som visas i navigeringsfältet längst ned och vilka flikar du kan fästa i det nedre fältet. Flikar som redan finns i fältet visas inte här.';

  @override
  String get navYou => 'Du';

  @override
  String get cinemaSkipPrerolls => 'Hoppknapp i bioläge';

  @override
  String get cinemaSkipPrerollsDescription =>
      'Visa knappen Hoppa över under trailrar, reklam och andra förfilmer i bioläge.';

  @override
  String get detailsPage => 'Detaljsida';

  @override
  String get storageAndDownloads => 'Lagring och nedladdningar';

  @override
  String get integrations => 'Integrationer';

  @override
  String get settingsSync => 'Synkronisering av inställningar';

  @override
  String get settingsSyncSubtitle =>
      'Synkronisering med Moonbase-tillägget och profiler för anpassning';

  @override
  String get navigationBar => 'Navigeringsfält';

  @override
  String get homeRows => 'Rader';

  @override
  String get arrangeRows => 'Ordna rader';

  @override
  String get arrangeRowsSubtitle =>
      'Visa eller dölj rader och flytta dem med vänster- och högerknapparna';

  @override
  String get homeRowsSubtitle =>
      'Aktivera eller inaktivera rader och ändra deras ordning';

  @override
  String get rowOptions => 'Radalternativ';

  @override
  String get rowOptionsSubtitle => 'Sortering och innehåll för varje rad';

  @override
  String get imageTypePerRow => 'Bildtyp per rad';

  @override
  String get externalSources => 'Externa källor';

  @override
  String get qualityAndDecoding => 'Kvalitet och avkodning';

  @override
  String get qualityAndDecodingSubtitle =>
      'Bithastighet, upplösning, avkodning, HDR och Dolby Vision';

  @override
  String get skippingAndAutoplay => 'Överhoppning och automatisk uppspelning';

  @override
  String get advancedPlayback => 'Avancerad uppspelning';

  @override
  String get advancedPlaybackSubtitle =>
      'Val av spelare, externa spelare och mpv';

  @override
  String get advancedPlaybackOpenInExternalPlayer => 'Öppna i extern spelare';

  @override
  String get advancedPlaybackTranscodeHigh =>
      'Transkodningsström: Hög kvalitet (1080p)';

  @override
  String get advancedPlaybackTranscodeMedium =>
      'Omkodningsström: Medium kvalitet (720p)';

  @override
  String get advancedPlaybackTranscodeLow =>
      'Transkodningsström: Låg kvalitet (480p)';

  @override
  String get settingsAccountSubtitle =>
      'Inloggning, PIN-kod, barnläge, föräldrakontroll och synkronisering av inställningar';

  @override
  String get settingsGeneralSubtitle =>
      'Språk, klocka, inmatning och prestanda';

  @override
  String get settingsAppearanceSubtitle =>
      'Navigering, startskärm, bibliotek, informationssida och teman';

  @override
  String get settingsHomeScreenSubtitle =>
      'Rader, mediefält, utseende och externa källor';

  @override
  String get settingsLibrariesEntrySubtitle =>
      'Vilka bibliotek som visas, deras ordning och bibliotekssidorna';

  @override
  String get settingsDetailsPageSubtitle =>
      'Layout, knappar, avsnitt, betyg och temamusik';

  @override
  String get settingsPlaybackSubtitle =>
      'Spelare, kvalitet, ljud, undertexter, överhoppning och Titta tillsammans';

  @override
  String get settingsStorageSubtitle =>
      'Nedladdningar, lagringsplats och bildcachen';

  @override
  String get settingsServicesSubtitle => 'Seerr och prestationsmärken';

  @override
  String get settingsSignInSection => 'Inloggning';

  @override
  String get settingsFamilySection => 'Familj';

  @override
  String get settingsServersSection => 'Servrar';

  @override
  String get settingsLanguageSection => 'Språk';

  @override
  String get settingsInputSection => 'Inmatning';

  @override
  String get settingsMotionSection => 'Rörelse';

  @override
  String get settingsContentsSection => 'Innehåll';

  @override
  String get settingsLooksSection => 'Utseende';

  @override
  String get settingsAudioAndSubtitlesSection => 'Ljud och undertexter';

  @override
  String get settingsSkippingAndQueueSection =>
      'Överhoppning och uppspelningskö';

  @override
  String get settingsWatchTogetherSection => 'Titta tillsammans';

  @override
  String get settingsAdvancedSection => 'Avancerat';

  @override
  String get settingsDecodingAndRenderingSection => 'Avkodning och återgivning';

  @override
  String get settingsAudioStreamSection => 'Ljudström';

  @override
  String get settingsAudioOutputSection => 'Ljudutgång';

  @override
  String get settingsPassthroughSettingsSection =>
      'Inställningar för direktöverföring';

  @override
  String get settingsSeerrHomePageRowsSection => 'Rader på Seerrs startsida';

  @override
  String get settingsSavedCustomHomeRowsSection =>
      'Sparade anpassade rader på startskärmen';

  @override
  String get settingsRewatchSection => 'Se om';

  @override
  String get favoritesSwitchViewSection => 'Byt vy';

  @override
  String get playerSettingsSubtitle =>
      'Kontroller, spolning, spelarknappar och förhandsvisning vid spolning';

  @override
  String get siloPasswordChangeTitle => 'Välj ett nytt lösenord';

  @override
  String get siloPasswordChangeMessage =>
      'Det här kontot har ett tillfälligt lösenord. Välj ett nytt lösenord för att slutföra inloggningen.';

  @override
  String get siloPasswordChangeNew => 'Nytt lösenord';

  @override
  String get siloPasswordChangeConfirm => 'Bekräfta nytt lösenord';

  @override
  String get siloPasswordChangeSubmit => 'Ändra lösenord';

  @override
  String siloPasswordChangeTooShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Använd minst $count tecken',
      one: 'Använd minst 1 tecken',
    );
    return '$_temp0';
  }

  @override
  String get siloPasswordChangeTooLong => 'Det lösenordet är för långt';

  @override
  String get siloPasswordChangeMismatch => 'Lösenorden stämmer inte överens';

  @override
  String get siloPasswordChangeSameAsTemporary =>
      'Välj ett lösenord som skiljer sig från det tillfälliga';

  @override
  String get siloPasswordChangeFailed =>
      'Det gick inte att ändra lösenordet. Försök igen.';

  @override
  String get siloPasswordChangeUnavailable =>
      'Det här kontot har ett tillfälligt lösenord, och den här servern tillåter inte att man ändrar det här. Ändra det i Silos webbapp och logga sedan in igen.';

  @override
  String get siloPasswordChangedSignInAgain =>
      'Ditt lösenord har ändrats. Logga in med det nya lösenordet.';

  @override
  String get siloServerRowSubtitle => 'Från din server';

  @override
  String get playlistSortReleaseDate => 'Utgivningsdatum';

  @override
  String get playlistSortCriticRating => 'Kritikerbetyg';

  @override
  String get playlistSortRuntime => 'Speltid';

  @override
  String get playlistSortLastPlayed => 'Senast spelade';

  @override
  String get playlistSortPlayCount => 'Antal uppspelningar';

  @override
  String get playlistSortRandom => 'Slumpmässigt';

  @override
  String playlistFilterActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aktiva filter',
      one: '1 aktivt filter',
    );
    return '$_temp0';
  }

  @override
  String get playlistNoMatchingTracks => 'Inga spår matchar de aktiva filtren';

  @override
  String get librarySortPlaylistOrder => 'Spellistans ordning';

  @override
  String get librarySortDateAdded => 'Datum tillagd';

  @override
  String get librarySortDateEpisodeAdded => 'Datum avsnitt lades till';

  @override
  String get librarySortParentalRating => 'Åldersgräns';

  @override
  String get librarySortMyRating => 'Mitt betyg';

  @override
  String get librarySortAlbumArtist => 'Albumartist';

  @override
  String get librarySortAlbum => 'Album';

  @override
  String get librarySortArtist => 'Artist';

  @override
  String get librarySortTrackNumber => 'Spårnummer';

  @override
  String get librarySortGenre => 'Genre';

  @override
  String get librarySortFoldersFirst => 'Mappar först';

  @override
  String get librarySortLength => 'Längd';

  @override
  String get homeScreenBackdrop => 'Bakgrund på startskärmen';

  @override
  String get homeScreenBackdropFullScreen => 'Helskärm';

  @override
  String get homeScreenBackdropCorner => 'Hörn';

  @override
  String get homeScreenBackdropTop => 'Överkant';

  @override
  String get detailsScreenBackdrop => 'Bakgrund på detaljsidan';

  @override
  String get shuffleBackdrops => 'Blanda bakgrundsbilder';

  @override
  String get shuffleBackdropsDescription =>
      'Visa bakgrunder i serverordning eller slumpmässig ordning';

  @override
  String get backdropDuration => 'Visningstid per bakgrundsbild';

  @override
  String get detailsBackdropSize => 'Bakgrundens storlek';

  @override
  String get detailsBackdropFullScreen => 'Helskärm';

  @override
  String get detailsBackdropFit => 'Visa hela bilden';

  @override
  String get libraryBackdrops => 'Biblioteksbakgrunder';

  @override
  String get playbackInfoChannel => 'Kanal';

  @override
  String get playbackInfoProgram => 'Program';

  @override
  String get playbackInfoWhy => 'Varför';

  @override
  String get playbackInfoServerCompatibilityCheck =>
      'Kontroll av serverkompatibilitet';

  @override
  String get playbackInfoBitrateUnavailable => 'Bithastighet saknas';

  @override
  String get playbackInfoQualityLimit => 'Kvalitetsgräns';

  @override
  String get playbackInfoFrameRate => 'Bildfrekvens';

  @override
  String get playbackInfoDelivery => 'Leverans';

  @override
  String get playbackInfoFile => 'Fil';

  @override
  String get playbackInfoTechnical => 'Tekniskt';

  @override
  String get playbackInfoDevice => 'Enhet';

  @override
  String get playbackInfoAudioRoute => 'Ljudväg';

  @override
  String get playbackInfoSurround51 => '5.1 surround';

  @override
  String get playbackInfoSurround71 => '7.1 surround';

  @override
  String playbackInfoChannelCount(int count) {
    return '$count kanaler';
  }

  @override
  String get playbackInfoBurnedIn => 'Inbränt av servern';

  @override
  String playbackInfoOriginal(String value, String original) {
    return '$value (original $original)';
  }

  @override
  String playbackInfoConvertedFrom(String value, String source) {
    return '$value (omkodat från $source)';
  }

  @override
  String playbackInfoResolutionConverted(
    String name,
    String size,
    String source,
  ) {
    return '$name ($size, omkodat från $source)';
  }

  @override
  String get playbackInfoNoteDirectPlay =>
      'Spelar upp originalfilen som den är.';

  @override
  String get playbackInfoNoteDirectStream =>
      'Servern packar om filen utan att konvertera den.';

  @override
  String get playbackInfoNoteLiveRelay =>
      'Servern vidarebefordrar kanalen utan att omvandla den.';

  @override
  String playbackInfoFrameRateFrom(String rate, String source) {
    return '$rate fps ($source)';
  }

  @override
  String get playbackInfoRateSourceHeader => 'strömhuvud';

  @override
  String get playbackInfoRateSourceMeasured => 'uppmätt';

  @override
  String get playbackInfoRateSourceServer => 'server';

  @override
  String get playbackInfoServerFrameRate => 'Serverns bildfrekvens';

  @override
  String get playbackInfoScan => 'Bildavsökning';

  @override
  String get playbackInfoProgressive => 'Progressiv';

  @override
  String get playbackInfoInterlaced => 'Sammanflätad';

  @override
  String get playbackInfoRepeatedFields => 'Telecine (upprepade halvbilder)';

  @override
  String get playbackInfoHdmiOutput => 'HDMI-utgång';

  @override
  String playbackInfoDisplayMode(String width, String height, String rate) {
    return '$width×$height @ $rate Hz';
  }

  @override
  String get playbackInfoRateCorrections =>
      'Justeringar av uppdateringsfrekvensen';

  @override
  String get playbackInfoAudioOutput => 'Utdata';

  @override
  String playbackInfoPassthroughOf(String codec) {
    return 'Direktöverföring ($codec)';
  }

  @override
  String playbackInfoDecodedTo(String channels) {
    return 'Avkodad ($channels)';
  }

  @override
  String get playbackInfoNoteTranscodeVideo =>
      'Servern konverterar videon så att den här enheten kan spela upp den.';

  @override
  String get playbackInfoNoteTranscodeAudio =>
      'Servern omvandlar ljudet så att den här enheten kan spela upp det.';

  @override
  String get playbackInfoNoteTranscodeBoth =>
      'Servern kodar om bilden och ljudet så att den här enheten kan spela upp dem.';

  @override
  String get playbackInfoNoteTranscodeUnknown =>
      'Servern konverterar den här filen så att den här enheten kan spela upp den.';

  @override
  String get playbackInfoNoteTranscodeVideoBitrate =>
      'Servern konverterar videon för att hålla sig inom strömningsgränsen.';

  @override
  String get playbackInfoNoteTranscodeAudioBitrate =>
      'Servern konverterar ljudet för att hålla sig inom strömningsgränsen.';

  @override
  String get playbackInfoNoteTranscodeBothBitrate =>
      'Servern konverterar videon och ljudet för att hålla sig inom strömningsgränsen.';

  @override
  String get playbackInfoNoteTranscodeUnknownBitrate =>
      'Servern konverterar den här filen för att hålla sig under strömningsgränsen.';

  @override
  String get playbackInfoNoteOffline => 'Spelar en nedladdad kopia.';

  @override
  String get playbackInfoWhyForced =>
      'Omkodning tvingas fram i inställningarna';

  @override
  String get playbackInfoWhyBitrate =>
      'Bithastigheten överskrider gränsen för strömning';

  @override
  String get playbackInfoWhyContainer =>
      'Den här enheten kan inte spela upp den här filtypen';

  @override
  String get playbackInfoWhyVideo =>
      'Den här enheten kan inte spela upp det här videoformatet';

  @override
  String get playbackInfoWhyHdr =>
      'Den här enheten kan inte visa det här HDR-formatet';

  @override
  String get playbackInfoWhyAudio =>
      'Den här enheten kan inte spela upp det här ljudformatet';

  @override
  String get playbackInfoWhySubtitles => 'Undertexterna bränns in i videon';

  @override
  String get playbackInfoWhyOther => 'Filen kunde inte spelas upp direkt';

  @override
  String playbackInfoWhyBitrateLimit(String bitrate, String limit) {
    return '$bitrate överskrider strömningsgränsen $limit';
  }

  @override
  String playbackInfoWhyContainerName(String container) {
    return 'Den här enheten kan inte öppna $container-filer';
  }

  @override
  String playbackInfoWhyVideoCodec(String codec) {
    return 'Den här enheten kan inte spela upp video i $codec';
  }

  @override
  String playbackInfoWhyVideoProfileUnknown(String codec) {
    return 'Servern kunde inte verifiera $codec-profilen för denna ström.';
  }

  @override
  String playbackInfoWhyVideoProfile(String codec, String profile) {
    return 'Den här enheten kan inte spela upp video i $codec $profile';
  }

  @override
  String playbackInfoWhyVideoLevel(String codec, String level) {
    return 'Den här enheten kan inte spela upp video med $codec på nivå $level';
  }

  @override
  String playbackInfoWhyVideoBitDepth(int bits) {
    return 'Den här enheten kan inte spela upp $bits-bitars video';
  }

  @override
  String playbackInfoWhyVideoResolution(String resolution) {
    return 'Den här enheten kan inte spela upp video med upplösningen $resolution';
  }

  @override
  String playbackInfoWhyVideoFrameRate(String fps) {
    return 'Den här enheten kan inte spela upp video med $fps fps';
  }

  @override
  String get playbackInfoWhyInterlaced =>
      'Den här enheten kan inte spela upp sammanflätad video';

  @override
  String get playbackInfoWhyAnamorphic =>
      'Den här enheten kan inte spela upp anamorfisk video';

  @override
  String playbackInfoWhyHdrName(String range) {
    return 'Den här enheten kan inte visa $range';
  }

  @override
  String playbackInfoWhyAudioCodec(String format) {
    return 'Den här enheten kan inte spela upp ljud i $format';
  }

  @override
  String playbackInfoWhyAudioProfile(String fullFormat) {
    return 'Den här enheten kan inte spela upp $fullFormat';
  }

  @override
  String playbackInfoWhyAudioChannels(String channels) {
    return 'Den här enheten stöder inte ljud med kanalkonfigurationen $channels';
  }

  @override
  String playbackInfoWhyAudioSampleRate(String rate) {
    return 'Den här enheten kan inte spela upp ljud med $rate kHz';
  }

  @override
  String playbackInfoWhyAudioBitDepth(int bits) {
    return 'Den här enheten kan inte spela upp $bits-bitars ljud';
  }

  @override
  String get playbackInfoWhyAudioExternal =>
      'Ljudspåret finns i en separat fil';

  @override
  String get playbackInfoWhySecondaryAudio =>
      'Den här enheten kan endast spela upp det första ljudspåret';

  @override
  String playbackInfoWhySubtitleFormat(String format) {
    return 'Undertexterna i formatet $format bränns in i videon';
  }

  @override
  String get playbackInfoDroppedFrames => 'Förlorade bildrutor';

  @override
  String get playFromServer => 'Spela från servern';

  @override
  String get settingsApplePlayerUi => 'Videospelare';

  @override
  String get settingsApplePlayerUiStandard => 'Standard';

  @override
  String get settingsApplePlayerUiNative => 'Apples egen stil';

  @override
  String get playerTransportPosition => 'Uppspelningsknappar';

  @override
  String get playerTransportPositionDescription =>
      'Visa knapparna för uppspelning, hopp och spolning mitt i videon eller i det nedre fältet';

  @override
  String get playerTransportOnScreen => 'På skärmen';

  @override
  String get playerTransportDocked => 'Dockade';

  @override
  String get incompleteRecording => 'Ofullständig';

  @override
  String incompleteRecordingMinutes(int recorded, int expected) {
    return '$recorded av $expected min';
  }

  @override
  String completeShowingScheduled(String dateTime) {
    return 'Inspelning av hela sändningen är schemalagd till $dateTime';
  }

  @override
  String completeCopyRecorded(String dateTime) {
    return 'Hela sändningen spelades in $dateTime';
  }

  @override
  String get noCompleteShowingFound => 'Ingen fullständig sändning hittades';

  @override
  String get keepAsComplete => 'Behåll som fullständig';

  @override
  String get keptAsComplete => 'Markerad som fullständig';

  @override
  String get unableToKeepAsComplete =>
      'Det gick inte att markera inspelningen som fullständig';

  @override
  String recordPromptTitle(String name) {
    return 'Spela in $name';
  }

  @override
  String recordPromptStarted(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other:
          'Sändningen började för $minutes minuter sedan. Början kommer att saknas i inspelningen.',
      one: 'Sändningen började för 1 minut sedan. Början kommer att saknas i inspelningen.',
    );
    return '$_temp0';
  }

  @override
  String get recordPromptAlsoRecordLater =>
      'Vill du också spela in den kommande sändningen för att få med hela programmet?';

  @override
  String get recordPromptSearchLater =>
      'Vill du också spela in en senare sändning automatiskt när en hittas, så att du får med hela programmet?';

  @override
  String get recordPromptNow => 'Nu';

  @override
  String get recordPromptLater => 'Kommande sändning';

  @override
  String recordPromptAired(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minuter har redan sänts',
      one: '1 minut har redan sänts',
    );
    return '$_temp0';
  }

  @override
  String get recordPromptUncertainMatch =>
      'Sökningen baseras endast på titel och beskrivning. Kontrollera att det är samma program.';

  @override
  String get recordPromptDescriptionsDiffer =>
      'Beskrivningarna skiljer sig åt, så det kan röra sig om ett annat program.';

  @override
  String recordPromptSameEpisode(int season, int episode) {
    return 'Samma avsnitt (S$season:E$episode)';
  }

  @override
  String get recordPromptAlreadyScheduled => 'Redan inställd på inspelning';

  @override
  String get recordPromptTomorrow => 'I morgon';

  @override
  String get recordNowOnly => 'Spela bara in nu';

  @override
  String recordNowAnd(String when) {
    return 'Spela in nu och $when';
  }

  @override
  String get recordNowAndLater => 'Spela in nu och vid en senare sändning';

  @override
  String recordOnlyLater(String when) {
    return 'Spela bara in $when';
  }

  @override
  String get recordLaterShowingOnly => 'Spela bara in den senare sändningen';

  @override
  String get laterShowingOnlyRequested =>
      'Den senare sändningen kommer att spelas in.';

  @override
  String get unableToRequestLaterShowingOnly =>
      'Det gick inte att schemalägga den senare sändningen. Inget kommer att spelas in.';

  @override
  String get laterShowingRequested =>
      'Inspelningen har startat. En senare sändning kommer också att spelas in.';

  @override
  String get unableToRequestLaterShowing =>
      'Inspelningen har startat, men det gick inte att schemalägga en senare sändning.';

  @override
  String get siloCodeSignIn => 'Logga in med en kod';

  @override
  String siloCodeSignInInstruction(String address) {
    return 'Skanna QR-koden med din mobil, eller gå till $address på valfri enhet där du är inloggad och ange följande kod:';
  }

  @override
  String get siloCodeSignInInstructionNoLink =>
      'Ange den här koden i Silo på en enhet där du är inloggad:';

  @override
  String get siloCodeSignInOpened =>
      'Koden har hittats. Godkänn inloggningen på din andra enhet.';

  @override
  String get siloCodeSignInDenied => 'Denna inloggning avvisades.';

  @override
  String get siloCodeSignInNewCode => 'Hämta en ny kod';

  @override
  String get siloCodeSignInOff =>
      'Inloggning med kod är inaktiverad på den här servern.';

  @override
  String get siloCodeSignInPasswordChangeRequired =>
      'Det här kontot har ett tillfälligt lösenord. Logga in med lösenordet en gång för att byta ut det.';

  @override
  String get siloApproveSignIn => 'Godkänn en inloggning';

  @override
  String get siloApproveSignInHint => 'Koden som visas på den andra enheten';

  @override
  String get siloApproveSignInApprove => 'Godkänn';

  @override
  String get siloApproveSignInDone => 'Godkänt. Den andra enheten loggar in.';

  @override
  String get siloApproveSignInNoRequest =>
      'Det finns ingen inloggning som väntar med den koden. Kontrollera den eller hämta en ny kod på den andra enheten.';

  @override
  String get siloNativeOfferTitle => 'Ansluta direkt till Silo?';

  @override
  String siloNativeOfferMessage(String serverName, String address) {
    return 'Den här adressen är $serverName:s Jellyfin-kompatibla tjänst. Moonfin kan ansluta direkt till Silo via $address och utnyttja Silos egna funktioner.';
  }

  @override
  String get siloNativeOfferUse => 'Använd Silo';

  @override
  String get siloNativeOfferKeep => 'Behåll Jellyfin';

  @override
  String get siloAppUpdateRequired =>
      'Den här Silo-servern kräver en nyare version av Moonfin. Uppdatera Moonfin för att kunna använda den.';

  @override
  String get siloServerUpdateRequired =>
      'Den här Silo-servern är för gammal för den här versionen av Moonfin. Uppdatera Silo för att kunna använda den.';

  @override
  String get siloTooManyAttempts => 'För många försök. Försök igen senare.';

  @override
  String siloTooManyAttemptsWait(String wait) {
    return 'För många försök. Försök igen om $wait.';
  }

  @override
  String get siloServerBusy =>
      'Servern är upptagen eller håller fortfarande på att starta. Försök igen senare.';

  @override
  String siloServerBusyWait(String wait) {
    return 'Servern är upptagen eller håller fortfarande på att starta. Försök igen om $wait.';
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
      other: '$count minuter',
      one: '1 minut',
    );
    return '$_temp0';
  }

  @override
  String get siloPlaybackUnavailable =>
      'Uppspelning är inte tillgänglig på den här Silo-servern.';

  @override
  String get siloPlaybackUpdateRequired =>
      'Uppdatera Moonfin för att kunna spela upp innehåll från den här Silo-servern.';

  @override
  String get siloPlaybackEndedOnServer =>
      'Uppspelningen avslutades på Silo-servern.';

  @override
  String get siloPlaybackStoppedOnServer =>
      'Uppspelningen avbröts på Silo-servern.';

  @override
  String siloPinTitle(String name) {
    return 'PIN-kod för $name';
  }

  @override
  String get siloPinHint => 'PIN-kod';

  @override
  String get siloPinUnlock => 'Lås upp';

  @override
  String get siloPinRemember => 'Spara PIN-koden på den här enheten';

  @override
  String get siloPinWrong => 'Den PIN-koden stämmer inte.';

  @override
  String get siloPinLocked =>
      'För många felaktiga PIN-koder. Försök igen senare.';

  @override
  String siloPinLockedWait(String wait) {
    return 'För många felaktiga PIN-koder. Försök igen om $wait.';
  }

  @override
  String get siloPinFailed => 'PIN-koden kunde inte verifieras. Försök igen.';

  @override
  String trailerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count trailrar',
      one: '1 trailer',
    );
    return '$_temp0';
  }

  @override
  String trailerNumber(int number) {
    return 'Trailer $number';
  }

  @override
  String get subtitled => 'Med undertexter';

  @override
  String get rommAccount => 'RomM-konto';

  @override
  String get rommAccountIntro =>
      'Koppla ditt RomM-konto för att spela från ditt eget RomM-bibliotek och lagra dina spardata i RomM.';

  @override
  String get rommLinkAccount => 'Koppla RomM-konto';

  @override
  String get rommLinkInstructions =>
      'Logga in på RomM och ange den här koden för att koppla ihop ditt konto.';

  @override
  String rommLinkScanOrVisit(String url) {
    return 'Skanna QR-koden med din mobil eller gå till $url';
  }

  @override
  String get rommOpen => 'Öppna RomM';

  @override
  String get rommWaitingForApproval =>
      'Väntar på att du ska godkänna koden i RomM...';

  @override
  String rommLinkedAs(String username) {
    return 'Länkad som $username';
  }

  @override
  String get rommLinked => 'Ditt RomM-konto är kopplat.';

  @override
  String get rommUnlinkNote =>
      'Om du tar bort kopplingen kan Moonfin inte längre använda din RomM-nyckel. Nyckeln finns kvar i RomM tills du tar bort den från dina API-tokens där.';

  @override
  String get rommUnlink => 'Ta bort länken';

  @override
  String get rommLinkExpired =>
      'Koden löpte ut innan den godkändes. Starta kopplingen på nytt för att få en ny kod.';

  @override
  String get rommLinkDenied => 'Begäran om att koppla kontot avslogs i RomM.';

  @override
  String get rommUnreachable =>
      'Moonfin kunde inte nå RomM. Försök igen om en stund.';

  @override
  String get rommNotAvailable => 'Den här servern har inget RomM-bibliotek.';

  @override
  String get rommAccountLoadFailed =>
      'Det gick inte att ladda ditt RomM-konto.';

  @override
  String get reviews => 'Omdömen';

  @override
  String get detailSectionReviews => 'Omdömen';

  @override
  String spotlightReviewsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count recensioner',
      one: '1 recension',
    );
    return '$_temp0';
  }

  @override
  String get readOnTmdb => 'Läs mer på TMDB';

  @override
  String get addServerButtonSubtitle =>
      'Via adress eller med ett Plex- eller Emby Connect-konto';

  @override
  String get addServerChooseHow => 'Välj hur du vill ansluta.';

  @override
  String get addServerAddressChoice =>
      'Jellyfin, Emby eller Silo i ditt nätverk eller online';

  @override
  String get addServerPlexChoice =>
      'Använd ditt Plex-konto för att hitta dess servrar';

  @override
  String get addServerAddressHelp =>
      'Samma adress som du skulle öppna i en webbläsare, inklusive portnumret.';

  @override
  String get addServerDetectNote =>
      'Fungerar med Jellyfin, Emby och Silo. En Plex-adress öppnar inloggningssidan för Plex.';

  @override
  String addServerChecking(String address) {
    return 'Kontrollerar $address';
  }

  @override
  String get addServerUnreachableDetail =>
      'Kontrollera adressen och porten, samt att servern är igång.';

  @override
  String get addServerFound => 'Servern hittades';

  @override
  String get addServerFoundNote =>
      'Fortsätt för att välja vem som ska logga in.';

  @override
  String get addServerUseDifferentAddress => 'Använd en annan adress';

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
      other: '$count låtar',
      one: '1 låt',
    );
    return '$_temp0';
  }

  @override
  String musicPlaylistCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count spellistor',
      one: '1 spellista',
    );
    return '$_temp0';
  }

  @override
  String musicPlayCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count uppspelningar',
      one: '1 uppspelning',
    );
    return '$_temp0';
  }

  @override
  String get allArtists => 'Alla artister';

  @override
  String get libraryZToA => 'Ö till A';

  @override
  String get musicSortYear => 'År';

  @override
  String get musicFilter => 'Filter';

  @override
  String get musicGenreFilterTitle => 'Filtrera efter genre';

  @override
  String get openAlbum => 'Öppna albumet';

  @override
  String get openPlaylist => 'Öppna spellistan';

  @override
  String get allSongsAToZ => 'Alla låtar från A till Ö';

  @override
  String get musicMix => 'Mix';

  @override
  String get musicMixEverything => 'Allt';

  @override
  String get musicMixEverythingSubtitle => '300 slumpmässigt valda låtar';

  @override
  String get mostPlayed => 'Mest spelade';

  @override
  String get musicMixMostPlayedSubtitle => 'Dina 100 mest spelade';

  @override
  String get musicMixFreshArrivals => 'Nyheter';

  @override
  String get musicMixFreshArrivalsSubtitle => 'De 100 senaste låtarna';

  @override
  String get musicMixRediscover => 'Upptäck på nytt';

  @override
  String get musicMixRediscoverSubtitle =>
      'Favoriter som du inte har spelat på sistone';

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
      other: '$count favoriter',
      one: '1 favorit',
    );
    return '$_temp0';
  }

  @override
  String get bookSortZToA => 'Ö till A';

  @override
  String get bookSortMostTitles => 'Flest titlar';

  @override
  String get bookSurpriseMe => 'Överraska mig';

  @override
  String get bookShuffleAudiobooks =>
      'Spela upp ljudböcker i slumpmässig ordning';

  @override
  String get bookStartReading => 'Börja läsa';

  @override
  String get bookOtherBooks => 'Andra böcker';

  @override
  String get bookDiscoverSearchBooks => 'Sök i Open Library';

  @override
  String get bookDiscoverSearchAudiobooks => 'Sök i LibriVox';

  @override
  String get bookDiscoverFeatured => 'I fokus';

  @override
  String get bookReaderControlsAutoHide => 'Kontrollerna döljs automatiskt';

  @override
  String get bookReaderControlsStayVisible => 'Kontrollerna förblir synliga';

  @override
  String get settingsLivePreview => 'Förhandsgranskning i realtid';

  @override
  String get settingsHide => 'Dölj inställningar';

  @override
  String get settingsShow => 'Visa inställningar';

  @override
  String settingsPreviewShowsOn(String screen) {
    return 'Visas i förhandsvisningen av $screen';
  }

  @override
  String get settingsPreviewNotShown => 'Visas inte i förhandsvisningen';

  @override
  String settingsPreviewAudioRowsOffInHomeRows(String group, String disabled) {
    return 'Album, artister och ljudspellistor är avstängda. Visa en rad genom att gå till Rader, öppna $group under $disabled och aktivera raden.';
  }

  @override
  String settingsPreviewAudioRowsOffInHomeRowsSwitchOff(
    String setting,
    String group,
    String disabled,
  ) {
    return 'Aktivera först $setting för att kunna visa album, artister eller ljudspellistor på startskärmen. Gå sedan till Rader, öppna $group under $disabled och aktivera en rad.';
  }

  @override
  String settingsPreviewCollectionsOffInHomeRows(
    String group,
    String disabled,
  ) {
    return 'Raden ”Samlingar” är inaktiverad. För att visa den, gå till ”Rader” och öppna $group under $disabled, och slå på den.';
  }

  @override
  String settingsPreviewCollectionsOffInHomeRowsSwitchOff(
    String setting,
    String group,
    String disabled,
  ) {
    return 'För att se raden ”Samlingar” på startsidan måste du först aktivera $setting. Gå sedan till ”Rader” och öppna $group under $disabled, och slå på den.';
  }

  @override
  String get settingsPreviewRowsOffInKidsMode =>
      'I barnläget visas inte dessa rader på startsidan, så dessa inställningar påverkar inte den.';

  @override
  String settingsPreviewNeedsRowInRows(String disabled) {
    return 'Markera en rad i ”Rader”, under $disabled';
  }

  @override
  String settingsPreviewNeedsSwitchAndRow(String setting) {
    return 'Slå på $setting, aktivera sedan en rad i Rader';
  }

  @override
  String get settingsPreviewKeptOffByKidsMode =>
      'Barnläget döljer detta på startskärmen';

  @override
  String get settingsPreviewAudioRowsEmpty =>
      'De här raderna är dolda på startskärmen eftersom det inte finns någon musik att visa.';

  @override
  String get settingsPreviewRowsEmpty =>
      'De här raderna är dolda på startskärmen eftersom de saknar innehåll.';

  @override
  String get settingsPreviewCollectionsEmpty =>
      'Raden är dold på startskärmen eftersom det inte finns några samlingar att visa.';

  @override
  String get settingsPreviewShowEpisodesNote =>
      'Detta ändrar endast raderna för en enskild samling som lagts till i ”Rader”. Raden ”Samlingar” ser oförändrad ut.';

  @override
  String get settingsPreviewSaved => 'Sparat';

  @override
  String get smartSearch => 'Smart sökning';

  @override
  String smartSearchOnSeerr(String seerr) {
    return 'Smart sökning på $seerr';
  }

  @override
  String get calendar => 'Kalender';

  @override
  String get showCalendarButton => 'Visa kalenderknappen';

  @override
  String get showCalendarButtonSubtitle =>
      'Visa kalendern med kommande avsnitt och filmer i navigeringsfältet';

  @override
  String get calendarFullCalendar => 'Fullständig kalender';

  @override
  String get calendarUpcoming => 'Kommande';

  @override
  String get calendarRecentlyAired => 'Nyligen sända';

  @override
  String get calendarRemindMe => 'Påminn mig';

  @override
  String get calendarReminderSet => 'Påminnelsen har sparats';

  @override
  String get calendarReminderFailed => 'Det gick inte att spara påminnelsen';

  @override
  String get calendarReadyToWatch => 'Finns att titta på';

  @override
  String get calendarComingUpThisWeek => 'På programmet den här veckan';

  @override
  String get calendarNothingUpcoming => 'Inget på gång';

  @override
  String get calendarNothingRecent => 'Inget har sänts på sistone';

  @override
  String get calendarEmptyDay => 'Inget denna dag';

  @override
  String get calendarStartsIn => 'Börjar om';

  @override
  String get calendarUnitDays => 'dagar';

  @override
  String get calendarUnitHours => 'tim';

  @override
  String get calendarUnitMinutes => 'min';

  @override
  String calendarDayAtTime(String day, String time) {
    return '$day vid $time';
  }

  @override
  String get calendarAllDay => 'Hela dagen';

  @override
  String get calendarBadgeSeriesPremiere => 'Seriens premiär';

  @override
  String get calendarBadgeSeasonPremiere => 'Ny säsong';

  @override
  String get calendarBadgeSeasonFinale => 'Final';

  @override
  String get calendarBadgeMidseasonFinale =>
      'Sista avsnittet före säsongsuppehållet';

  @override
  String get calendarBadgeSeriesFinale => 'Seriefinal';

  @override
  String get calendarBadgeNew => 'NYTT';

  @override
  String get calendarStatusInLibrary => 'I biblioteket';

  @override
  String get calendarNotMonitored => 'Övervakas inte';

  @override
  String get calendarMovieDetails => 'Filmuppgifter';

  @override
  String get calendarProblemAdminsOnly =>
      'Kalendern är endast tillgänglig för administratörer på denna server.';

  @override
  String get calendarProblemNeedsSeerr =>
      'En administratör måste logga in på Seerr i Moonfin innan kalendern kan laddas.';

  @override
  String get calendarProblemNotConfigured =>
      'Ingen Sonarr- eller Radarr-server är kopplad ännu.';

  @override
  String get calendarProblemFailed => 'Det gick inte att ladda kalendern.';

  @override
  String get calendarSettingsSubtitle =>
      'Stil, filter och åtgärder för kalendern';

  @override
  String get calendarSettingsView => 'Vy';

  @override
  String get calendarSettingsStyle => 'Kalenderstil';

  @override
  String get calendarSettingsStyleDescription =>
      'Vad som öppnas när man klickar på kalenderknappen. I båda fallen är det bara ett klick bort till hela månaden.';

  @override
  String get calendarSettingsStyleAgenda => 'Kalenderlista';

  @override
  String get calendarSettingsStyleCountdown => 'Nedräkning';

  @override
  String get calendarSettingsWeekStart => 'Veckans första dag';

  @override
  String get calendarSettingsWhatShows => 'Vad som visas';

  @override
  String get calendarSettingsScope => 'Visa';

  @override
  String get calendarSettingsScopeDescription =>
      '”Mina serier” visar serier som du har favoritmarkerat eller börjat titta på';

  @override
  String get calendarSettingsScopeEverything => 'Allt';

  @override
  String get calendarSettingsScopeMyShows => 'Mina serier';

  @override
  String get calendarSettingsUnmonitored => 'Visa även sådant som inte bevakas';

  @override
  String get calendarSettingsUnmonitoredSubtitle =>
      'Visa även avsnitt och filmer som Sonarr och Radarr inte är inställda på att ladda ner';

  @override
  String get calendarSettingsSpecials => 'Specialavsnitt';

  @override
  String get calendarSettingsSpecialsSubtitle =>
      'Avsnitt från säsong 0, till exempel extramaterial och julspecialer';

  @override
  String get calendarSettingsBadges => 'Taggar för premiär och final';

  @override
  String get calendarSettingsBadgesSubtitle =>
      'Markera premiärer, finalavsnitt och nya säsonger';

  @override
  String get calendarSettingsColorBy => 'Färglägg efter';

  @override
  String get calendarSettingsColorByDescription =>
      'I fältet ”Typ” anges om det rör sig om avsnitt eller filmer. I fältet ”Status” visas vad som finns i ditt bibliotek, vad som är på gång eller vad som saknas.';

  @override
  String get calendarSettingsColorByType => 'Typ';

  @override
  String get calendarSettingsImageType => 'Kortbild';

  @override
  String get calendarSettingsImageTypeDescription =>
      'Illustrationerna i raderna med nedräkningen';

  @override
  String get calendarSettingsSpoilerSafe => 'Spoilerfritt';

  @override
  String get calendarSettingsSpoilerSafeSubtitle =>
      'Dölj avsnittstitlar och stillbilder för serier som du ligger efter med';

  @override
  String get calendarSettingsActions => 'Åtgärder';

  @override
  String get calendarSettingsSelectAction => 'När du väljer ett objekt';

  @override
  String get calendarSettingsSelectActionDescription =>
      'Vad knappen ”OK” eller ett tryck gör med något som redan finns i ditt bibliotek';

  @override
  String get calendarSettingsSelectDetails => 'Visa detaljer';

  @override
  String get calendarSettingsSelectPlay =>
      'Spela upp om titeln finns i biblioteket';

  @override
  String get calendarSettingsRequestButton => 'Knappen Efterfråga';

  @override
  String get calendarSettingsRequestButtonSubtitle =>
      'Visa Seerrs knapp för att efterfråga filmer och säsonger som saknas';

  @override
  String get calendarSettingsReminders => 'Påminnelser';

  @override
  String get calendarSettingsRemindersSubtitle =>
      'Visa ”Påminn mig”, som skickar ett meddelande när en titel läggs till i ditt bibliotek';

  @override
  String get calendarRowSeeAll => 'Kortet Visa alla';

  @override
  String get calendarRowSeeAllSubtitle =>
      'Avsluta raderna med kommande titlar med ett kort som öppnar kalendern';

  @override
  String get showNextAirDate => 'Nästa sändningsdatum anges i slutet';

  @override
  String get showNextAirDateSubtitle =>
      'Om nästa avsnitt saknas i biblioteket visas sändningstiden på kortet i slutet av det föregående avsnittet';

  @override
  String get afterHoursTitle => 'Efter stängning';

  @override
  String get afterHoursUnlocked => 'Efter stängning har låsts upp';

  @override
  String afterHoursPressesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count knapptryckningar kvar',
      one: '1 knapptryckning kvar',
    );
    return '$_temp0';
  }

  @override
  String afterHoursTapsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tryck kvar',
      one: '1 tryck kvar',
    );
    return '$_temp0';
  }

  @override
  String get afterHoursPlay => 'Spela upp';

  @override
  String get afterHoursLeaderboards => 'Topplistor';

  @override
  String get afterHoursTop3 => 'Topp 3';

  @override
  String afterHoursScoresFrom(String server) {
    return 'Resultat från $server';
  }

  @override
  String get afterHoursScoresOnDevice => 'Poäng på den här enheten';

  @override
  String get afterHoursGameOver => 'Spelet är slut';

  @override
  String afterHoursNewRank(int rank) {
    return 'Ny placering på topplistan: $rank';
  }

  @override
  String get afterHoursPlayAgain => 'Spela igen';

  @override
  String get afterHoursBackToArcade => 'Tillbaka till spelhallen';

  @override
  String get afterHoursArcade => 'Spelhall';

  @override
  String get afterHoursLandscapeNote =>
      'Skärmen växlar till liggande läge medan du spelar';

  @override
  String get afterHoursTouch => 'Pekskärm';

  @override
  String get afterHoursNewTag => 'NYTT';

  @override
  String get afterHoursNoScores => 'Inga resultat ännu';

  @override
  String get afterHoursPerfect => 'PERFEKT';

  @override
  String get afterHoursBoxSet => 'SAMLINGSBOX';

  @override
  String get afterHoursBufferRun => 'Buffertloppet';

  @override
  String get afterHoursBufferRunGenre =>
      'Löp så långt du kan och vänd gravitationen';

  @override
  String get afterHoursBufferRunPitch =>
      'Löparen från laddningsskärmen får äntligen springa någonstans. Hoppa en gång till i luften för att vända gravitationen och springa i taket.';

  @override
  String get afterHoursBufferRunRemote =>
      'OK hoppar, tryck igen i luften för att byta sida. Ned glider. I taket byts upp och ned.';

  @override
  String get afterHoursBufferRunTouch =>
      'Tryck för hopp, igen i luften för att byta sida. Svep mot underlaget för att glida.';

  @override
  String get afterHoursFastForward => 'Spola framåt';

  @override
  String get afterHoursFastForwardGenre => 'Löpning i tre banor';

  @override
  String get afterHoursFastForwardPitch =>
      'En sprint genom tre gångar i foajén. Hoppa över de låga hindren, och kom ihåg att popcornvagnarna inte flyttar på sig för någon.';

  @override
  String get afterHoursFastForwardRemote =>
      'Byt bana med upp och ned. Hoppa med OK.';

  @override
  String get afterHoursFastForwardTouch =>
      'Svep uppåt eller nedåt för att byta fil. Tryck för att hoppa.';

  @override
  String get afterHoursCableCrawl => 'Kabelkryp';

  @override
  String get afterHoursCableCrawlGenre => 'Ormspel på rutnät';

  @override
  String get afterHoursCableCrawlPitch =>
      'Styr HDMI-kabeln bakom tv-bänken och samla signalstaplar. Varje stapel gör kabeln längre.';

  @override
  String get afterHoursCableCrawlRemote =>
      'Styr med pilarna. Kabeln stannar aldrig.';

  @override
  String get afterHoursCableCrawlTouch => 'Svep för att svänga.';

  @override
  String get afterHoursCaseStack => 'Fodraltornet';

  @override
  String get afterHoursCaseStackGenre => 'Stapla med en knapp';

  @override
  String get afterHoursCaseStackPitch =>
      'Bygg ett torn av Blu-ray-fodral som når upp till hyllans överkant, där varje fodral innehåller en titel från din egen samling. Allt som hänger över kanten skärs bort, så se till att placera dem precis rätt.';

  @override
  String get afterHoursCaseStackRemote =>
      'Tryck på OK för att släppa fodralet.';

  @override
  String get afterHoursCaseStackTouch => 'Tryck var som helst för att släppa.';

  @override
  String get afterHoursPixelPurge => 'Pixelrensning';

  @override
  String get afterHoursPixelPurgeGenre => 'Krossa block med ett slagträ';

  @override
  String get afterHoursPixelPurgePitch =>
      'En dålig videokodning har fyllt bilden med block som kryper nedåt varje sekund. Studsa uppspelningsknappen mot spolreglaget för att slå bort blocken innan de når det.';

  @override
  String get afterHoursPixelPurgeRemote =>
      'Flytta spolreglaget med vänster och höger. Bollen startar automatiskt.';

  @override
  String get afterHoursPixelPurgeTouch => 'Dra för att flytta spolreglaget.';

  @override
  String get afterHoursHowToPlay => 'Så spelar du';

  @override
  String get afterHoursStart => 'Start';

  @override
  String get afterHoursBackToGame => 'Tillbaka till spelet';

  @override
  String get afterHoursEnemies => 'Fiender';

  @override
  String get afterHoursObstacles => 'Hinder';

  @override
  String get afterHoursPowerups => 'Förstärkningar';

  @override
  String get afterHoursCastShieldLine => 'En sköld som tål en träff.';

  @override
  String get afterHoursCastPointsLine => '25 poäng vardera.';

  @override
  String get afterHoursCastLagBat => 'Laggfladdermus';

  @override
  String get afterHoursCastLagBatLine =>
      'Den dyker ner i huvudhöjd. Glid under den.';

  @override
  String get afterHoursCastGremlin => 'Brusgremlin';

  @override
  String get afterHoursCastGremlinLine =>
      'Hoppar längs golvet eller taket mot dig. Hoppa över den.';

  @override
  String get afterHoursCastCable => 'Kabelrulle';

  @override
  String get afterHoursCastCableLine =>
      'Ligger lågt på golvet eller i taket. Hoppa över den.';

  @override
  String get afterHoursCastBanner => 'Buffringsbanner';

  @override
  String get afterHoursCastBannerLine =>
      'Glid under skylten. På andra sidan är stolpen i vägen.';

  @override
  String get afterHoursCastSkipIntro => 'Hoppa över introduktionen';

  @override
  String get afterHoursCastSkipIntroLine =>
      'Tre sekunders sprint som krossar allt.';

  @override
  String get afterHoursCastPopcorn => 'Popcorn';

  @override
  String get afterHoursCastRollingReel => 'Lös filmrulle';

  @override
  String get afterHoursCastRollingReelLine =>
      'Den rullar längs din fil snabbare än du springer. Hoppa över den.';

  @override
  String get afterHoursCastUsher => 'Biografvakt';

  @override
  String get afterHoursCastUsherLine => 'Går mot dig och byter fil en gång.';

  @override
  String get afterHoursCastVelvetRope => 'Sammetsrep';

  @override
  String get afterHoursCastVelvetRopeLine =>
      'Lågt. Hoppa över det eller byt fil.';

  @override
  String get afterHoursCastPopcornCart => 'Popcornvagn';

  @override
  String get afterHoursCastPopcornCartLine =>
      'För hög för att hoppa över. Byt bana.';

  @override
  String get afterHoursCastFrontRowPass => 'Biljett till första raden';

  @override
  String get afterHoursCastMagnet => 'Magnet';

  @override
  String get afterHoursCastMagnetLine =>
      'Drar till sig biljetter från alla banor i åtta sekunder.';

  @override
  String get afterHoursCastTicket => 'Biljett';

  @override
  String get afterHoursCastBug => 'Störningskryp';

  @override
  String get afterHoursCastBugLine => 'Vandrar omkring på måfå.';

  @override
  String get afterHoursCastTangle => 'Kabeltrassel';

  @override
  String get afterHoursCastTangleLine => 'Följer långsamt efter din kontakt.';

  @override
  String get afterHoursCastStatic => 'Statisk';

  @override
  String get afterHoursCastStaticLine =>
      'En död ruta dyker upp för var tredje signal.';

  @override
  String get afterHoursCastBrick => 'Nätadapter';

  @override
  String get afterHoursCastBrickLine =>
      'Ett block på 2 × 2 rutor för var femte signal.';

  @override
  String get afterHoursCastGhost => 'Spöke';

  @override
  String get afterHoursCastGhostLine =>
      'Fem sekunder då man passerar genom allt utom kanten.';

  @override
  String get afterHoursCastSnip => 'Kabelklipp';

  @override
  String get afterHoursCastSnipLine =>
      'Skär av kabeln på mitten för extrapoäng.';

  @override
  String get afterHoursCastSignal => 'Signal';

  @override
  String get afterHoursCastSignalLine =>
      'Ger poäng och förlänger kabeln med två segment.';

  @override
  String get afterHoursCastShelfCat => 'Hyllkatten';

  @override
  String get afterHoursCastShelfCatLine =>
      'Slår till ett fodral med tassen så att det glider snabbare.';

  @override
  String get afterHoursCastBluCase => 'Blu-ray-fodral';

  @override
  String get afterHoursCastBluCaseLine =>
      'En titel ur ditt bibliotek. Det som sticker ut kapas av.';

  @override
  String get afterHoursCastSteelbook => 'Steelbook';

  @override
  String get afterHoursCastSteelbookLine =>
      'Vart tionde fodral. Glider mycket snabbare.';

  @override
  String get afterHoursCastPerfect => 'Perfekt placering';

  @override
  String get afterHoursCastPerfectLine =>
      'Träffar du precis rätt blir stapeln lite bredare.';

  @override
  String get afterHoursCastBoxSet => 'Samlingsbox';

  @override
  String get afterHoursCastBoxSetLine =>
      'Tre perfekta placeringar i rad gör stapeln mycket bredare.';

  @override
  String get afterHoursCastDeadPixel => 'Död pixel';

  @override
  String get afterHoursCastDeadPixelLine =>
      'Faller från krossade block. Tar du den krymper spolreglaget.';

  @override
  String get afterHoursCastMacroblock => 'Makroblock';

  @override
  String get afterHoursCastMacroblockLine =>
      'Det räcker med en träff för att slå bort blocket.';

  @override
  String get afterHoursCastKeyframe => 'Nyckelbild';

  @override
  String get afterHoursCastKeyframeLine =>
      'Kräver tre träffar och släpper en förstärkning.';

  @override
  String get afterHoursCastHdrLine =>
      'Spolreglaget blir dubbelt så brett i åtta sekunder.';

  @override
  String get afterHoursCastBufferNet => 'Buffert';

  @override
  String get afterHoursCastBufferNetLine =>
      'Ett nät under spolreglaget räddar en miss.';

  @override
  String get afterHoursBufferRunCardTouch =>
      'Tryck för att hoppa, igen i luften för att byta sida. Svep mot underlaget för att glida.';

  @override
  String get afterHoursPixelPurgeCardRemote =>
      'Flytta spolreglaget med vänster och höger.';

  @override
  String get remoteMediaNotificationTitle => 'Meddelande om fjärruppspelning';

  @override
  String get remoteMediaNotificationSubtitle =>
      'Visa systemets mediekontroller när du tittar på en annan enhet';

  @override
  String get remoteActivityWatching => 'Tittar i Moonfin';

  @override
  String get remoteActivityListening => 'Lyssnar i Moonfin';

  @override
  String get clickpadSeeking => 'Tillåt spolning med klickplattan';

  @override
  String get clickpadSeekingDescription =>
      'Välj när vänster, höger och svep på pekplattan spolar i videon. Annars visar första trycket eller svepet kontrollerna.';

  @override
  String get clickpadSeekingControlsVisible => 'När kontrollerna visas';

  @override
  String get clickpadSeekingPausedOnly => 'Endast när den är pausad';

  @override
  String get topNavbarStyle => 'Det övre fältets utseende';

  @override
  String get topNavbarStyleClassic => 'Klassisk';

  @override
  String get topNavbarStyleTabline => 'Flikrad';

  @override
  String get topNavbarStyleAtlas => 'Atlas';

  @override
  String get topNavbarStyleClassicHint => 'Standardfältet';

  @override
  String get topNavbarStyleTablineHint =>
      'Textflikar med understrykning, utan rundad bakgrund';

  @override
  String get topNavbarStyleAtlasHint =>
      'Flikarna öppnar en panel med genvägar och illustrationer';

  @override
  String get sidebarStyle => 'Sidfältets utseende';

  @override
  String get sidebarStyleClassic => 'Klassisk';

  @override
  String get sidebarStyleReel => 'Reel';

  @override
  String get sidebarStyleMosaic => 'Mosaik';

  @override
  String get sidebarStyleClassicHint => 'Standardsidofältet';

  @override
  String get sidebarStyleReelHint =>
      'Ett hjul där du bläddrar mellan menyalternativen';

  @override
  String get sidebarStyleMosaicHint =>
      'En panel med rutor som visar bilder från biblioteken';

  @override
  String navContinueIn(String section) {
    return 'Fortsätt i $section';
  }

  @override
  String navFeatured(String title) {
    return 'I fokus: $title';
  }

  @override
  String get navOpenMenu => 'Öppna menyn';

  @override
  String get navReelSwipeHint =>
      'Svep för att vrida den, tryck i mitten för att gå vidare';

  @override
  String siloSectionBecauseYouEnjoy(String genres) {
    return 'Eftersom du gillar $genres';
  }

  @override
  String get siloSectionBecauseYouWatched => 'Baserat på vad du har sett';

  @override
  String siloSectionBecauseYouWatchedTitle(String title) {
    return 'Eftersom du såg $title';
  }

  @override
  String get siloSectionForYou => 'Till dig';

  @override
  String get siloSectionHiddenGems => 'Dolda pärlor';

  @override
  String get siloSectionHighlyRatedInLibrary => 'Högt rankade i ditt bibliotek';

  @override
  String get siloSectionNextInYourSeries => 'Nästa del i din serie';

  @override
  String get siloSectionPickedFromYourHistory => 'Hämtat från din historik';

  @override
  String get siloSectionPopularOnServer => 'Populärt på den här servern';

  @override
  String get siloSectionProfilesLikeYouEnjoyed =>
      'Populärt bland tittare med liknande smak';

  @override
  String get siloSectionRandomPicks => 'Slumpmässiga val';

  @override
  String get siloSectionRecentlyAddedAudiobooks =>
      'Nyligen tillagda ljudböcker';

  @override
  String get siloSectionRecentlyAddedEbooks => 'Nyligen tillagda e-böcker';

  @override
  String siloSectionRecentlyAddedIn(String library) {
    return 'Nyligen tillagt i $library';
  }

  @override
  String get siloSectionRecentlyAddedManga => 'Nyligen tillagd manga';

  @override
  String get siloSectionRecentlyAddedMovies => 'Nyligen tillagda filmer';

  @override
  String get siloSectionRecentlyAddedTv => 'Nyligen tillagda TV-program';

  @override
  String get siloSectionRecentlyReleasedAudiobooks =>
      'Nyligen utgivna ljudböcker';

  @override
  String get siloSectionRecentlyReleasedEbooks => 'Nyligen utgivna e-böcker';

  @override
  String siloSectionRecentlyReleasedEpisodesIn(String library) {
    return 'Nyligen släppta avsnitt i $library';
  }

  @override
  String siloSectionRecentlyReleasedIn(String library) {
    return 'Nyligen släppt i $library';
  }

  @override
  String get siloSectionRecentlyReleasedManga => 'Nyutgiven manga';

  @override
  String get siloSectionRecentlyReleasedMovies => 'Nyligen släppta filmer';

  @override
  String get siloSectionRecommendedForYou => 'Rekommendationer för dig';

  @override
  String get siloSectionReturningShows => 'Serier som återkommer';

  @override
  String get siloSectionSeasonalChristmasClassics => 'Julklassiker';

  @override
  String get siloSectionSeasonalChristmasComedies => 'Julkomedier';

  @override
  String get siloSectionSeasonalChristmasFamily => 'Familjejul';

  @override
  String get siloSectionSeasonalChristmasFavorites => 'Julfavoriter';

  @override
  String get siloSectionSeasonalChristmasHallmark => 'Hallmark-jul';

  @override
  String get siloSectionSeasonalChristmasRomcoms => 'Romantiska julkomedier';

  @override
  String get siloSectionSeasonalEasterFaith => 'Påskberättelser';

  @override
  String get siloSectionSeasonalEasterFamily => 'Påskfilmer';

  @override
  String get siloSectionSeasonalFamilyMovieNightFavorites =>
      'Familjens favoriter';

  @override
  String get siloSectionSeasonalFamilyMovieNight => 'Filmkväll med familjen';

  @override
  String get siloSectionSeasonalHalloweenAnimated => 'Animerad Halloween';

  @override
  String get siloSectionSeasonalHalloweenFamily => 'Halloween med familjen';

  @override
  String get siloSectionSeasonalHalloweenFavorites => 'Halloween-favoriter';

  @override
  String get siloSectionSeasonalHalloweenHorror => 'Halloween-skräck';

  @override
  String get siloSectionSeasonalHalloweenTv => 'Halloween på TV';

  @override
  String get siloSectionSeasonalNewYearFavorites => 'Nyårsfilmer';

  @override
  String get siloSectionSeasonalSaturdayMorningCartoons =>
      'Tecknade filmer på lördagsmorgonen';

  @override
  String get siloSectionSeasonalSaturdayMorningModern =>
      'Favoriter på lördagsmorgonen';

  @override
  String get siloSectionSeasonalSaturdayMorningNineties =>
      'Lördagsmorgnar på 90-talet';

  @override
  String get siloSectionSeasonalStPatricksIrishFilm => 'Irländsk film';

  @override
  String get siloSectionSeasonalStPatricksIrishTv => 'Irländsk TV';

  @override
  String get siloSectionSeasonalSummerBlockbusters => 'Sommarens storfilmer';

  @override
  String get siloSectionSeasonalSummerClassicSummer => 'Klassiska sommarfilmer';

  @override
  String get siloSectionSeasonalSummerNostalgia => 'Sommarnostalgi';

  @override
  String get siloSectionSeasonalThanksgivingFavorites =>
      'Filmer om Thanksgiving';

  @override
  String get siloSectionSeasonalThanksgivingFeelGood =>
      'Favoriter som ger en skön känsla';

  @override
  String get siloSectionSeasonalValentinesFavorites =>
      'Favoriter till alla hjärtans dag';

  @override
  String get siloSectionSeasonalValentinesLoveStories =>
      'Klassiska kärlekshistorier';

  @override
  String get siloSectionSeasonalValentinesRomanticDramas => 'Romantiska draman';

  @override
  String get siloSectionSeasonalValentinesRomcoms =>
      'Romantiska komedier till alla hjärtans dag';

  @override
  String get siloSectionSeasonalPicks => 'Säsongens favoriter';

  @override
  String siloSectionTopGenre(String genre) {
    return 'Topp $genre';
  }

  @override
  String get siloSectionTopPicksToday => 'Dagens bästa val';

  @override
  String get siloSectionTopRated => 'Högst betygsatt';

  @override
  String get siloSectionTopRatedMovies => 'Filmer med högst betyg';

  @override
  String get siloSectionTopRatedTv => 'Tv-serier med högst betyg';

  @override
  String get siloSectionTrendingOnServer => 'Trender på servern';

  @override
  String get siloSectionTrendingThisWeek => 'Veckans trender';

  @override
  String get recordingsScopeMine => 'Mina';

  @override
  String get recordingsScopeEveryone => 'Alla';

  @override
  String get myRecordings => 'Mina inspelningar';

  @override
  String get myRecordingsEmpty =>
      'De inspelningar du bokar kommer att visas här.';

  @override
  String get addToMyRecordings => 'Lägg till i Mina inspelningar';

  @override
  String get addedToMyRecordings => 'Tillagd i Mina inspelningar';

  @override
  String get addSeriesToMyRecordings => 'Lägg till serien i Mina inspelningar';

  @override
  String ownerRecordingOne(String name) {
    return '$name spelar in detta';
  }

  @override
  String ownerRecordingTwo(String first, String second) {
    return '$first och $second spelar in detta';
  }

  @override
  String ownerRecordingMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count andra användare spelar in detta',
    );
    return '$_temp0';
  }

  @override
  String ownerWaitingOne(String name) {
    return '$name väntar också på detta';
  }

  @override
  String ownerWaitingTwo(String first, String second) {
    return '$first och $second väntar också på detta';
  }

  @override
  String ownerWaitingMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count andra användare väntar också på detta',
    );
    return '$_temp0';
  }

  @override
  String sharedCancelOne(String name) {
    return '$name har också programmet i Mina inspelningar. Om du avbryter inspelningen stoppas den för alla.';
  }

  @override
  String sharedCancelTwo(String first, String second) {
    return '$first och $second har också programmet i Mina inspelningar. Om du avbryter inspelningen stoppas den för alla.';
  }

  @override
  String sharedCancelMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count andra användare har också programmet i Mina inspelningar. Om du avbryter inspelningen stoppas den för alla.',
    );
    return '$_temp0';
  }

  @override
  String sharedDeleteOne(String name) {
    return '$name har också programmet i Mina inspelningar. Om du tar bort inspelningen försvinner den för alla.';
  }

  @override
  String sharedDeleteTwo(String first, String second) {
    return '$first och $second har också programmet i Mina inspelningar. Om du tar bort inspelningen försvinner den för alla.';
  }

  @override
  String sharedDeleteMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count andra användare har också programmet i Mina inspelningar. Om du tar bort inspelningen försvinner den för alla.',
    );
    return '$_temp0';
  }

  @override
  String get sharedKeep => 'Behåll';

  @override
  String get sharedCancelForEveryone => 'Avbryt för alla';

  @override
  String get sharedDeleteForEveryone => 'Ta bort för alla';

  @override
  String get sharedSeriesChange =>
      'Även andra användare spelar in den här serien. Ändringarna gäller alla.';

  @override
  String get sharedKeepAsIs => 'Behåll som det är';

  @override
  String get sharedChangeForEveryone => 'Ändra för alla';

  @override
  String get showOriginalTitle => 'Visa originaltitel';

  @override
  String get showOriginalTitleDetailsDescription =>
      'Visa den ursprungliga titeln på detaljsidorna när den skiljer sig från den lokaliserade titeln';

  @override
  String get showOriginalTitleLibraryDescription =>
      'Visa originaltiteln på biblioteksobjekten när den skiljer sig från den lokaliserade titeln';

  @override
  String get originalTitleModeOff => 'Av';

  @override
  String get originalTitleModeReplace => 'Visa originaltiteln';

  @override
  String get originalTitleModeSubtitle => 'Visa som underrubrik';

  @override
  String get originalTitleModeParentheses => 'Visa inom parentes';

  @override
  String get readerLayoutSingle => 'En sida';

  @override
  String get readerLayoutTwoPage => 'Uppslag';

  @override
  String get readerLayoutVertical => 'Vertikal';

  @override
  String get readerRightToLeft => 'Från höger till vänster (manga)';

  @override
  String get readerLeftToRight => 'Från vänster till höger';

  @override
  String get readerThumbnails => 'Miniatyrbilder';

  @override
  String get readerHighlight => 'Markera text';

  @override
  String get readerHighlightSaved => 'Markeringen har sparats';

  @override
  String get readerTextSelected => 'Markerad text';

  @override
  String get readerSearchInDocument => 'Sök i dokumentet';

  @override
  String get readerContents => 'Innehåll';

  @override
  String get readerHighlights => 'Textmarkeringar';

  @override
  String get readerNoHighlights => 'Inga textmarkeringar än';

  @override
  String get readerSettings => 'Läsinställningar';

  @override
  String get readerThemeOriginal => 'Original';

  @override
  String get readerThemePaper => 'Papper';

  @override
  String get readerThemeQuiet => 'Dämpat';

  @override
  String get readerThemeCalm => 'Lugn';

  @override
  String get readerThemeNight => 'Natt';

  @override
  String get readerFontSystem => 'System';

  @override
  String get readerFontSerif => 'Serif';

  @override
  String get readerFontSans => 'Sans-serif';

  @override
  String get readerFontMono => 'Mono';

  @override
  String get readerJustify => 'Marginaljustera';

  @override
  String get readerBold => 'Fetstil';

  @override
  String get readerScroll => 'Bläddra';

  @override
  String get readerInvertColors => 'Vänd på färgerna';

  @override
  String get readerMarkRead => 'Markera som läst';

  @override
  String get readerReload => 'Ladda om';

  @override
  String get readerFontBook => 'Bok';

  @override
  String get readerLinkFailed => 'Den här länken kunde inte öppnas';

  @override
  String get readerFitPage => 'Anpassa sidan';

  @override
  String get readerFitWidth => 'Anpassa till bredden';

  @override
  String get readerFitHeight => 'Anpassa till höjden';

  @override
  String get readerZoom => 'Zoom';

  @override
  String get readerReadNextIssue => 'Läs nästa nummer';

  @override
  String get readerPdfWrongPassword =>
      'Det lösenordet öppnar inte den här PDF-filen';

  @override
  String get shufflePickBadge => 'HJÄLP MIG ATT VÄLJA';

  @override
  String shufflePickProgress(int current, int total) {
    return 'Fråga $current av $total';
  }

  @override
  String shufflePickProgressShort(int current, int total) {
    return '$current av $total';
  }

  @override
  String get shufflePickYourAnswers => 'DINA SVAR';

  @override
  String get shufflePickChange => 'Ändra';

  @override
  String shufflePickQuestionCaption(int number) {
    return 'FRÅGA $number';
  }

  @override
  String get shufflePickTypeTitle => 'Film eller serie?';

  @override
  String get shufflePickTypeSub => 'Välj en typ eller lämna valet öppet.';

  @override
  String get shufflePickMovie => 'En film';

  @override
  String get shufflePickShow => 'En serie';

  @override
  String get shufflePickEither => 'Vilket som';

  @override
  String get shufflePickAnythingGoes => 'Vad som helst';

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
      other: '$countString titlar',
      one: '1 titel',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickLibraryTitle => 'Vilket bibliotek?';

  @override
  String get shufflePickLibrarySubMovies =>
      'Här visas bara bibliotek med filmer.';

  @override
  String get shufflePickLibrarySubShows =>
      'Här visas bara bibliotek med serier.';

  @override
  String get shufflePickLibrarySubBoth =>
      'Här visas bara bibliotek med filmer eller serier.';

  @override
  String get shufflePickAllLibraries => 'Alla bibliotek';

  @override
  String get shufflePickGenreTitle => 'Har du någon genre i åtanke?';

  @override
  String get shufflePickGenreSub => 'Välj en genre eller lämna valet öppet.';

  @override
  String get shufflePickAnyGenre => 'Valfri genre';

  @override
  String get shufflePickTimeTitle => 'Hur mycket tid har du?';

  @override
  String get shufflePickTimeSub => 'Vi väljer bara filmer som du hinner se.';

  @override
  String get shufflePickTimeShort => 'Under 90 minuter';

  @override
  String get shufflePickTimeShortHint => 'Något kort';

  @override
  String get shufflePickTimeNormal => 'Ungefär 2 timmar';

  @override
  String get shufflePickTimeNormalHint => 'En vanlig filmkväll';

  @override
  String get shufflePickTimeLong => 'En riktig långfilm';

  @override
  String get shufflePickTimeLongHint => 'Långa filmer går bra';

  @override
  String get shufflePickDoesntMatter => 'Spelar ingen roll';

  @override
  String get shufflePickAnyLength => 'Valfri längd';

  @override
  String get shufflePickSeenTitle => 'Har du sett den förut?';

  @override
  String get shufflePickSeenSub =>
      'Välj något du inte sett eller återse en gammal favorit.';

  @override
  String get shufflePickSomethingNew => 'Något nytt';

  @override
  String get shufflePickSomethingNewHint => 'Som jag inte har sett';

  @override
  String get shufflePickRewatch => 'Se något igen';

  @override
  String get shufflePickRewatchHint => 'En gammal favorit';

  @override
  String get shufflePickSeenOrNot => 'Sett eller osett';

  @override
  String get shufflePickProgressTitle =>
      'Börja på något nytt eller fortsätta titta?';

  @override
  String get shufflePickProgressSub =>
      'Börja på en ny serie eller fortsätt där du slutade.';

  @override
  String get shufflePickStartNew => 'Börja på något nytt';

  @override
  String get shufflePickStartNewHint => 'Serier du inte har börjat titta på';

  @override
  String get shufflePickKeepWatching => 'Fortsätt titta';

  @override
  String get shufflePickKeepWatchingHint => 'Fortsätt där du slutade';

  @override
  String get shufflePickNewOrStarted => 'Ny eller påbörjad';

  @override
  String get shufflePickSurprise => 'Överraska mig';

  @override
  String get shufflePickPicked => 'UTVALT FÖR DIG';

  @override
  String get shufflePickClosest => 'NÄRMASTE TRÄFF';

  @override
  String shufflePickRelaxed(int count, String answers) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Inget matchade alla dina svar. Förslaget bortser därför från följande svar: $answers.',
      one:
          'Inget matchade alla dina svar. Förslaget bortser därför från ett svar: $answers.',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickRelaxSeen => 'redan sett';

  @override
  String get shufflePickRelaxProgress => 'ny eller påbörjad';

  @override
  String get shufflePickRelaxTime => 'tid';

  @override
  String get shufflePickRelaxGenre => 'genre';

  @override
  String get shufflePickRelaxLibrary => 'bibliotek';

  @override
  String shufflePickAnd(String first, String second) {
    return '$first och $second';
  }

  @override
  String get shufflePickMoreInfo => 'Mer information';

  @override
  String get shufflePickNotThisOne => 'Inte den här';

  @override
  String get shufflePickShuffleAgain => 'Slumpa igen';

  @override
  String get shufflePickStartOver => 'Börja om';

  @override
  String shufflePickCount(int current, int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: 'Förslag $current av $totalString träffar',
      one: 'Förslag $current av 1 träff',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickAlsoFits => 'PASSAR OCKSÅ';

  @override
  String get shufflePickInProgress => 'Påbörjad';

  @override
  String get shufflePickNothing => 'Inget att välja bland';

  @override
  String get shufflePickLoadFailed => 'Det gick inte att läsa in från servern.';

  @override
  String get subtitleSyncTitle => 'Synka till ljud';

  @override
  String get subtitleSyncAction => 'Synka';

  @override
  String get subtitleSyncReset => 'Återställ tidsinställning';

  @override
  String get subtitleSyncOriginalTiming => 'Ursprunglig tidssättning';

  @override
  String get subtitleSyncHint =>
      'Servern lyssnar på ljudet och synkroniserar undertexterna. För en lång video kan detta ta några minuter.';

  @override
  String get subtitleSyncQueued => 'Väntar på servern';

  @override
  String get subtitleSyncAnalyzing => 'Lyssnar på ljudet';

  @override
  String get subtitleSyncMatching => 'Matchar undertexterna';

  @override
  String get subtitleSyncAlreadySynced => 'Undertexterna matchar redan ljudet.';

  @override
  String get subtitleSyncNoMatch =>
      'De här undertexterna stämmer inte överens med ljudet. De är förmodligen till en annan version.';

  @override
  String get subtitleSyncNoAudio => 'Servern kan inte läsa upp videons ljud.';

  @override
  String get subtitleSyncUnavailable =>
      'Servern kan inte synkronisera undertexterna just nu. Försök igen senare.';

  @override
  String get subtitleSyncChanged =>
      'Undertexterna ändrades medan de synkades. Försök igen.';

  @override
  String get subtitleSyncFailed => 'Undertexterna kunde inte synkroniseras.';

  @override
  String get subtitleSyncResetDone => 'Ursprunglig tidsinställning återställd.';

  @override
  String get subtitleSyncError =>
      'Det gick inte att nå serverns synkronisering av undertexter.';

  @override
  String get subtitleSyncForbidden =>
      'Det här kontot kan inte synka undertexter.';

  @override
  String subtitleSyncSynced(String offset) {
    return 'Synkroniserad ($offset)';
  }

  @override
  String get subtitleSyncStillRunning =>
      'Servern synkroniserar fortfarande. Den nya tidsinställningen visar nästa gång undertexterna laddas in.';

  @override
  String get favoriteMoviesRow => 'Favoritfilmer';

  @override
  String get favoriteSeriesRow => 'Favoritserier';

  @override
  String get favoriteEpisodesRow => 'Favoritavsnitt';

  @override
  String get favoritePeopleRow => 'Favoritpersoner';

  @override
  String get favoriteArtistsRow => 'Favoritartister';

  @override
  String get favoriteMusicVideosRow => 'Favoritmusikvideor';

  @override
  String get favoriteAlbumsRow => 'Favoritalbum';

  @override
  String get favoriteSongsRow => 'Favoritlåtar';

  @override
  String get imdbListsTitle => 'IMDb-listor';

  @override
  String get imdbListsSubtitle => 'Sortera raderna med topplistor från IMDb.';

  @override
  String get tmdbListsTitle => 'TMDB-listor';

  @override
  String get tmdbListsSubtitle => 'Sortera raderna med topplistor från TMDB.';

  @override
  String get tmdbListsNeedsKey =>
      'TMDB-API-nyckeln måste konfigureras i Moonbase-inställningarna för att använda den här funktionen.';

  @override
  String get seerrRowsTitle => 'Seerr rader';

  @override
  String get seerrRowsSubtitle => 'Anpassa upptäcktsraderna från Seerr.';

  @override
  String get customRowsTitle => 'Egna rader';

  @override
  String get customRowsSubtitle =>
      'AVANCERAT: Konfigurera anpassade hemmappar från en mängd olika källor.';

  @override
  String get mediaTypeBadgesTitle => 'Mediatypbrickor';

  @override
  String get mediaTypeBadgesSubtitle =>
      'Visa FLM / SERIE-etiketter på externa startskärmskortn korteilla';

  @override
  String get refreshCustomRowsTitle => 'Uppdatera Anpassade Rader';

  @override
  String get refreshCustomRowsSubtitle =>
      'Tvinga fram en fullständig uppdatering av cacheminnena för de anpassade raderna.';

  @override
  String get refreshCustomRowsProgressTitle => 'Uppdaterar Anpassade Rader';

  @override
  String get refreshCustomRowsProgressBody =>
      'Uppdaterar dina anpassade rader och uppdaterar deras cacher...';

  @override
  String get refreshCustomRowsDone => 'Dina anpassade rader har uppdaterats.';

  @override
  String refreshCustomRowsFailed(String detail) {
    return 'Det gick inte att uppdatera anpassade rader: $detail';
  }

  @override
  String get rewatchRowTitle => 'Se om';

  @override
  String get displayRewatchRow => 'Visa raden Se igen';

  @override
  String get displayRewatchRowSubtitle =>
      'Visa raden Titta igen i hemsektionerna.';

  @override
  String get rewatchSortDescription =>
      'Välj hur färdigsedda titlar ska sorteras';

  @override
  String get rewatchSortRecentlyWatched => 'Senast visade';

  @override
  String get rewatchSortRandom => 'Slumpmässigt';

  @override
  String get rewatchIncludeMovies => 'Ta med filmer';

  @override
  String get rewatchIncludeMoviesSubtitle =>
      'Visa sedda filmer i raden Se igen';

  @override
  String get rewatchIncludeShows => 'Ta med serier';

  @override
  String get rewatchIncludeShowsSubtitle =>
      'Visa sedda tv-serier i raden Se igen';

  @override
  String get rewatchIncludeCollections => 'Ta med samlingar';

  @override
  String get rewatchIncludeCollectionsSubtitle =>
      'Visa sedda samlingar i raden Se igen';

  @override
  String get homeRowKindCollections => 'Samlingsrad';

  @override
  String homeRowKindCollectionsFrom(String server) {
    return 'Samlingsrad från $server';
  }

  @override
  String get homeRowKindGenres => 'Genrerad';

  @override
  String get homeRowKindPlaylists => 'Spellisterad';

  @override
  String get homeRowKindAudio => 'Ljudrad';

  @override
  String get stillWatchingPromptDescription =>
      'Fråga om du vill fortsätta titta efter X avsnitt i följd.';

  @override
  String get audioRedetectTitle =>
      'Identifiera på nytt & tillämpa rekommenderade';

  @override
  String get audioRedetectSubtitle =>
      'Kör ljudidentifiering igen och återställ till rekommenderade inställningar.';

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
