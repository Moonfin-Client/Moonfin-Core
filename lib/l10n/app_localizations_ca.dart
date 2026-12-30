// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Catalan Valencian (`ca`).
class AppLocalizationsCa extends AppLocalizations {
  AppLocalizationsCa([String locale = 'ca']) : super(locale);

  @override
  String get appTitle => 'Moonfin';

  @override
  String get animeMarkerFiller => 'Filler';

  @override
  String get animeMarkerMixed => 'Mixt';

  @override
  String get animeMarkerAnimeCanon => 'Cànon anime';

  @override
  String get animeMarkerMangaCanon => 'Cànon manga';

  @override
  String get animeMarkerSubbed => 'Sub';

  @override
  String get animeMarkerDubbed => 'Dub';

  @override
  String get animeMarkerSubbedAndDubbed => 'Sub/Dub';

  @override
  String get animeMarkerSubbedShort => 'SUB';

  @override
  String get animeMarkerDubbedShort => 'DUB';

  @override
  String get animeMarkerSubbedAndDubbedShort => 'SUB/DUB';

  @override
  String get animeMarkerPending => 'Pendent';

  @override
  String get animeMarkerRecap => 'Resum';

  @override
  String get interfaceLanguage => 'Idioma de la interfície';

  @override
  String get systemLanguageDefault => 'Predeterminat del sistema';

  @override
  String get signIn => 'Iniciar sessió';

  @override
  String get signingIn => 'S\'està iniciant la sessió...';

  @override
  String get empty => 'Buit';

  @override
  String connectingToServer(String serverName) {
    return 'S\'està connectant a $serverName';
  }

  @override
  String get quickConnect => 'Quick Connect';

  @override
  String get password => 'Contrasenya';

  @override
  String get username => 'Nom d\'usuari';

  @override
  String get email => 'Correu electrònic';

  @override
  String get quickConnectInstruction =>
      'Introduïu aquest codi al tauler web del vostre servidor:';

  @override
  String get quickConnectScanHint =>
      'O escaneja-ho amb un telèfon que tingui la sessió iniciada al teu servidor';

  @override
  String get quickConnectTapOrScanHint =>
      'Toca per aprovar-ho al navegador, o escaneja-ho amb un altre dispositiu';

  @override
  String get timesUpTitle => 'S\'ha acabat el temps';

  @override
  String get timesUpMessage => 'Aquest compte no està disponible ara mateix.';

  @override
  String timesUpMessageNamed(String name) {
    return 'El compte de $name no està disponible ara mateix.';
  }

  @override
  String timesUpBackIn(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Disponible d\'aquí a $minutes minuts',
      one: 'Disponible d\'aquí a 1 minut',
    );
    return '$_temp0';
  }

  @override
  String timesUpResumesToday(String time) {
    return 'El podràs tornar a fer servir avui a les $time.';
  }

  @override
  String timesUpResumesTomorrow(String time) {
    return 'El podràs tornar a fer servir demà a les $time.';
  }

  @override
  String timesUpResumesOn(String day, String time) {
    return 'El podràs tornar a fer servir el $day a les $time.';
  }

  @override
  String get waitingForAuthorization => 'Esperant l\'autorització...';

  @override
  String get back => 'Enrere';

  @override
  String get serverUnavailable => 'El servidor no està disponible';

  @override
  String get loginFailed => 'No s\'ha pogut iniciar la sessió';

  @override
  String get loginForbidden =>
      'Aquest compte no pot iniciar sessió ara mateix. Pot ser que sigui fora del seu horari permès, o que estigui bloquejat o desactivat. Torna-ho a provar més tard o demana-ho a un administrador.';

  @override
  String quickConnectUnavailable(String detail) {
    return 'QuickConnect no disponible: $detail';
  }

  @override
  String quickConnectUnavailableWithStatus(String status, String detail) {
    return 'QuickConnect no disponible ($status): $detail';
  }

  @override
  String get whosWatching => 'Qui està mirant?';

  @override
  String get signedInOnThisDevice => 'Sessió iniciada en aquest dispositiu';

  @override
  String get pinRequired => 'Cal PIN';

  @override
  String get passwordRequired => 'Cal contrasenya';

  @override
  String continueAsUser(String name) {
    return 'Continua com a $name';
  }

  @override
  String switchToUser(String name) {
    return 'Canvia a $name';
  }

  @override
  String signedInAsOnServer(String user, String server) {
    return 'Sessió iniciada com a $user a $server';
  }

  @override
  String get accountActive => 'Actiu';

  @override
  String get profilePictureChange => 'Canvia la imatge';

  @override
  String get profilePictureRemove => 'Elimina la imatge';

  @override
  String get profilePictureEditHint => 'Canvia la imatge de perfil';

  @override
  String profilePictureUnsupported(String server) {
    return 'Aquesta imatge no es pot fer servir com a imatge de perfil a $server';
  }

  @override
  String get profilePictureFailed =>
      'No s\'ha pogut actualitzar la imatge de perfil';

  @override
  String get avatarPickerTitle => 'Tria un avatar';

  @override
  String get avatarPickerSubtitle =>
      'Aquesta serà la teva imatge de perfil en aquest servidor.';

  @override
  String get avatarPickerPeople => 'Gent';

  @override
  String get avatarPickerAnimals => 'Animals';

  @override
  String get avatarPickerUse => 'Fes servir aquest avatar';

  @override
  String get avatarPickerUpdated => 'Imatge de perfil actualitzada';

  @override
  String get avatarPickerUploadPhoto => 'Puja una foto';

  @override
  String get avatarPickerNow => 'Ara';

  @override
  String get avatarPickerNew => 'Nova';

  @override
  String get avatarPickerYourPicture => 'La teva imatge actual';

  @override
  String get avatarPickerKeepCurrent => 'Conserva la teva imatge actual';

  @override
  String get addUser => 'Afegeix usuari';

  @override
  String get selectServer => 'Seleccioneu Servidor';

  @override
  String appVersionFooter(String version) {
    return 'Moonfin versió $version';
  }

  @override
  String get savedServers => 'Servidors guardats';

  @override
  String get discoveredServers => 'Servidors descoberts';

  @override
  String get noneFound => 'No s\'ha trobat cap';

  @override
  String get unableToConnectToServer => 'No es pot connectar al servidor';

  @override
  String get addServer => 'Afegeix servidor';

  @override
  String get embyConnect => 'Emby Connect';

  @override
  String get removeServer => 'Elimina el servidor';

  @override
  String removeServerConfirmation(String serverName) {
    return 'Vols suprimir \"$serverName\" dels teus servidors?';
  }

  @override
  String get cancel => 'Cancel·la';

  @override
  String get remove => 'Elimina';

  @override
  String get connectToServer => 'Connecteu-vos al servidor';

  @override
  String get serverAddress => 'Adreça del servidor';

  @override
  String get serverAddressHint => 'https://el-teu-servidor.exemple.com';

  @override
  String get connect => 'Connecta\'t';

  @override
  String get secureStorageUnavailable => 'Emmagatzematge segur no disponible';

  @override
  String get secureStorageUnavailableMessage =>
      'Moonfin no ha pogut accedir al teu gestor de claus del sistema. L\'inici de sessió pot continuar, però és possible que l\'emmagatzematge de testimoni segur no estigui disponible fins que no es desbloquegi el gestor de claus.';

  @override
  String get ok => 'D\'acord';

  @override
  String get settingsAppearanceTheme => 'Tema de l\'aplicació';

  @override
  String get detailScreenStyle => 'Estil de la secció de detalls';

  @override
  String get detailScreenStyleSubtitle =>
      'Com es mostra una pel·lícula o una sèrie quan l\'obres.';

  @override
  String detailScreenStyleTreeDescription(String themeName) {
    return 'S\'utilitza per a la música, els llibres i les llistes de reproducció mentre el disseny de $themeName està activat';
  }

  @override
  String get detailScreenStyleMoonfin => 'Clàssic';

  @override
  String get detailScreenStyleModern => 'Modern';

  @override
  String get detailScreenStyleSpotlight => 'Spotlight';

  @override
  String get spotlightMoreActions => 'Més accions';

  @override
  String get spotlightCastCrewStudios => 'Repartiment, equip i estudis';

  @override
  String get spotlightChaptersExtras => 'Capítols i extres';

  @override
  String get spotlightFileDetails => 'Detalls del fitxer';

  @override
  String get spotlightSimilarRecommendations => 'Similars i recomanacions';

  @override
  String get spotlightSeasonsEpisodes => 'Temporades i episodis';

  @override
  String get spotlightMoreEpisodes => 'Més episodis';

  @override
  String get spotlightFilmography => 'Filmografia';

  @override
  String get spotlightCollectionsCard => 'Col·leccions';

  @override
  String get spotlightPlaylistOrder => 'Ordre de la llista de reproducció';

  @override
  String get spotlightMoviesAndShows => 'Pel·lícules i Sèries';

  @override
  String get spotlightSimilarSeerr => 'Similars (Seerr)';

  @override
  String get spotlightRecommendationsSeerr => 'Recomanacions (Seerr)';

  @override
  String spotlightPeopleCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count persones',
      one: '1 persona',
    );
    return '$_temp0';
  }

  @override
  String spotlightFactsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dades',
      one: '1 dada',
    );
    return '$_temp0';
  }

  @override
  String spotlightTagsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count etiquetes',
      one: '1 etiqueta',
    );
    return '$_temp0';
  }

  @override
  String spotlightStudiosCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count estudis',
      one: '1 estudi',
    );
    return '$_temp0';
  }

  @override
  String spotlightChaptersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count capítols',
      one: '1 capítol',
    );
    return '$_temp0';
  }

  @override
  String spotlightExtrasCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count extres',
      one: '1 extra',
    );
    return '$_temp0';
  }

  @override
  String spotlightSeasonsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count temporades',
      one: '1 temporada',
    );
    return '$_temp0';
  }

  @override
  String spotlightEpisodesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count episodis',
      one: '1 episodi',
    );
    return '$_temp0';
  }

  @override
  String spotlightMoviesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pel·lícules',
      one: '1 pel·lícula',
    );
    return '$_temp0';
  }

  @override
  String spotlightShowsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sèries',
      one: '1 sèrie',
    );
    return '$_temp0';
  }

  @override
  String spotlightTracksCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pistes',
      one: '1 pista',
    );
    return '$_temp0';
  }

  @override
  String spotlightItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elements',
      one: '1 element',
    );
    return '$_temp0';
  }

  @override
  String spotlightAlbumsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count àlbums',
      one: '1 àlbum',
    );
    return '$_temp0';
  }

  @override
  String spotlightCollectionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count col·leccions',
      one: '1 col·lecció',
    );
    return '$_temp0';
  }

  @override
  String spotlightTitlesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count títols',
      one: '1 títol',
    );
    return '$_temp0';
  }

  @override
  String get detailScreenStyleNouveau => 'Nouveau';

  @override
  String get detailScreenStyleMinimalist => 'Minimalista';

  @override
  String get detailScreenStyleStage => 'Escenari';

  @override
  String get detailScreenStylePremiere => 'Estrena';

  @override
  String get detailScreenStyleQuickLook => 'Vista ràpida';

  @override
  String get detailScreenStyleFrost => 'Esmerilat';

  @override
  String get detailScreenStyleMarquee => 'Marquesina';

  @override
  String get quickLookOpenFullPage => 'Obre la pàgina completa';

  @override
  String get quickLookBackToClose => 'Prem Enrere per tancar';

  @override
  String quickLookSeasonPlayed(int played, int total) {
    return '$played de $total';
  }

  @override
  String get expandedTabs => 'Pestanyes desplegades';

  @override
  String get expandedTabsSubtitle =>
      'Mostra automàticament el contingut de les pestanyes mentre hi navegues. Desactiva-ho per obrir i tancar cada pestanya manualment.';

  @override
  String get showTechnicalDetails => 'Mostra els detalls tècnics';

  @override
  String get showTechnicalDetailsSubtitle =>
      'Mostra el còdec, la resolució i la informació del flux al resum del bàner';

  @override
  String get detailShowFullDate => 'Mostra la data completa';

  @override
  String get detailShowFullDateSubtitle =>
      'Mostra la data completa d\'estrena o d\'emissió en lloc de només l\'any a les pàgines de detalls';

  @override
  String get recommendationSystem => 'Sistema de recomanacions';

  @override
  String get recommendationSystemSubtitle =>
      'Fes servir l\'algorisme de biblioteca local Recomanacions Moonfin, les Recomanacions del servidor, del teu servidor multimèdia, o les mètriques de similitud en línia de TMDb. Nota: les recomanacions en línia requereixen la integració amb Seerr.';

  @override
  String get recommendationSystemMoonfin => 'Recomanacions Moonfin';

  @override
  String get recommendationSystemJellyfin => 'Recomanacions del servidor';

  @override
  String get recommendationSystemTmdb => 'Similitud de TMDb';

  @override
  String get recommendationSystemHybrid => 'Híbrid';

  @override
  String get recommendationsApplyParentalRatingCap =>
      'Aplica el límit de classificació d\'edat a les recomanacions';

  @override
  String get recommendationsApplyParentalRatingCapSubtitle =>
      'Limita els suggeriments de Recomanacions Moonfin segons la classificació per edats del contingut de destinació';

  @override
  String get interfaceStyle => 'Estil de l\'interfaç';

  @override
  String get interfaceStyleSubtitle =>
      'Automàtic s\'adapta al teu dispositiu. Tria Apple o Material per forçar un aspecte concret.';

  @override
  String get appIcon => 'Icona de l\'aplicació';

  @override
  String get appIconClassic => 'Clàssic';

  @override
  String get appIconDeepSea => 'Fons marí';

  @override
  String get appIconPearl => 'Perla';

  @override
  String get appIconAurora => 'Aurora';

  @override
  String get appIconDusk => 'Capvespre';

  @override
  String get appIconEmber => 'Brasa';

  @override
  String get appIconLagoon => 'Llacuna';

  @override
  String get appIconGilded => 'Daurat';

  @override
  String get appIconNeon => 'Neó';

  @override
  String get appIconGraphite => 'Grafit';

  @override
  String get appIconBlossom => 'Flor';

  @override
  String get appIconStarlight => 'Llum d\'estels';

  @override
  String get appIconAndroidCloses =>
      'Moonfin es tancarà per canviar-ne la icona. Torna a obrir-la des de la icona nova.';

  @override
  String get interfaceStyleAutomatic => 'Automàtic';

  @override
  String get interfaceStyleApple => 'Apple';

  @override
  String get interfaceStyleMaterial => 'Material';

  @override
  String get interfaceLayout => 'Disposició de la interfície';

  @override
  String get interfaceLayoutSubtitle =>
      'Canvia el tipus de disposicó detectada si el teu dispositiu no es reconeix correctament. Reinicia Moonfin per aplicar els canvis.';

  @override
  String get interfaceLayoutAutomatic => 'Automàtic';

  @override
  String get interfaceLayoutTv => 'TV';

  @override
  String get interfaceLayoutDesktop => 'Escriptori';

  @override
  String get interfaceLayoutPhone => 'Mòbil';

  @override
  String get glassQuality => 'Qualitat de Glass';

  @override
  String get oledMode => 'Mode OLED';

  @override
  String get oledModeSubtitle =>
      'Profunditza els negres i enriqueix l\'art. Millor en pantalles OLED.';

  @override
  String get oledModeSubtle => 'Subtil';

  @override
  String get oledModeVivid => 'Viu';

  @override
  String get glassQualitySubtitle =>
      'Auto tria el millor efecte Glass per a aquest dispositiu. Complet força un desenfocament real; Reduït utilitza un efecte lleuger que estalvia energia de la GPU.';

  @override
  String get glassQualityAuto => 'Auto';

  @override
  String get glassQualityFull => 'Complet';

  @override
  String get glassQualityReduced => 'Reduït';

  @override
  String get performanceMode => 'Rendiment';

  @override
  String get performanceModeSubtitle =>
      'El mode automàtic avalua aquest dispositiu i es modera en aquells que van justos de memòria, cosa que manté menys imatges a la memòria i deixa els tràilers com a imatges fixes. Té ple efecte a partir del següent inici.';

  @override
  String get performanceModeAuto => 'Automàtic';

  @override
  String get performanceModeStandard => 'Estàndard';

  @override
  String get performanceModeReduced => 'Reduït';

  @override
  String get rendererMode => 'Renderitzador';

  @override
  String get rendererModeSubtitle =>
      'L\'opció Auto fa servir Impeller als dispositius on els gràfics hi funcionen amb fluïdesa, i Skia a la resta. Tria Skia si les animacions o el vídeo es veuen malament. S\'aplica a partir del següent inici.';

  @override
  String get rendererModeAuto => 'Auto';

  @override
  String get rendererModeSkia => 'Skia';

  @override
  String get trailerPreviewHeldBack =>
      'Desactivat perquè el Rendiment està configurat com a Reduït per a aquest dispositiu';

  @override
  String get settingsAppearanceThemeSubtitle =>
      'Aplica un tema totalment personalitzat i canvia entre una interfície d\'usuari inspirada en Apple o en Material.';

  @override
  String get customThemeTitle => 'Tema personalitzat';

  @override
  String get customThemeSubtitle =>
      'Els temes personalitzats modifiquen els elements visuals de tot Moonfin. Tria una d\'aquestes opcions segons el teu estil.';

  @override
  String get keyboardStyle => 'Estil del teclat';

  @override
  String get keyboardStyleDescription =>
      '«Natiu» fa servir el teclat de la teva TV. «Clàssic» és el teclat original de Moonfin. «Glass» és un panell esmerilat amb tecles més grans. «Acoblat» ocupa la part inferior de la pantalla i mostra el que escrius a sobre de les tecles.';

  @override
  String get keyboardStyleNative => 'Natiu';

  @override
  String get keyboardStyleClassic => 'Clàssic';

  @override
  String get keyboardStyleGlass => 'Glass';

  @override
  String get keyboardStyleDocked => 'Acoblat';

  @override
  String get keyboardSpace => 'Espai';

  @override
  String get keyboardHoldForAccents => 'mantén premut per als accents';

  @override
  String get keyboardClose => 'Tanca';

  @override
  String get controller => 'Controlador';

  @override
  String get gamepadNavigation => 'Navegació amb comandament';

  @override
  String get gamepadNavigationDescription =>
      'Permet que un comandament de joc connectat mogui el focus i seleccioni elements';

  @override
  String get themeMoonfin => 'Moonfin';

  @override
  String get themeMoonfinSubtitle => 'L\'aspecte original de Moonfin.';

  @override
  String get themeNeonPulse => 'Neon Pulse';

  @override
  String get themeNeonPulseSubtitle =>
      'Estil Synthwave amb resplendor magenta, text cian i contrast de crom més fort';

  @override
  String get themeGlass => 'Glass';

  @override
  String get themeGlassSubtitle =>
      'Estil Liquid Glass amb un fons de gradient en moviment, superfícies esmerilades i accent blau Apple';

  @override
  String get theme8BitHero => '8-bit Hero';

  @override
  String get theme8BitHeroSubtitle =>
      'Estil retro de pixel art amb una paleta contundent, vores quadrades, ombres marcades i una tipografia de píxels';

  @override
  String get embyConnectSignInSubtitle =>
      'Inicieu la sessió amb el vostre compte Emby Connect';

  @override
  String get emailOrUsername => 'Correu electrònic o nom d\'usuari';

  @override
  String get selectAServer => 'Seleccioneu un servidor';

  @override
  String get tryAgain => 'Torna-ho a provar';

  @override
  String get noLinkedServers =>
      'No hi ha cap servidor enllaçat a aquest compte Emby Connect';

  @override
  String get invalidEmbyConnectCredentials =>
      'Credencials Emby Connect no vàlides';

  @override
  String get invalidEmbyConnectLogin =>
      'El nom d\'usuari o la contrasenya de Emby Connect no són vàlids';

  @override
  String get embyConnectExchangeNotSupported =>
      'El servidor no admet l\'intercanvi Emby Connect';

  @override
  String get embyConnectNetworkError =>
      'Error de xarxa en contactar amb Emby Connect o amb el servidor seleccionat';

  @override
  String get signInWithPlex => 'Inicia la sessió amb Plex';

  @override
  String get plexLinkInstructions =>
      'Ves a plex.tv/link des de qualsevol dispositiu i introdueix aquest codi';

  @override
  String get plexOpenLink => 'Obre plex.tv/link';

  @override
  String get plexWaitingForApproval =>
      'S\'està esperant que aprovis el codi...';

  @override
  String get plexSignInWithPassword => 'Inicia la sessió amb una contrasenya';

  @override
  String get plexVerificationCode => 'Codi de verificació';

  @override
  String get plexNoServers =>
      'No s\'ha trobat cap servidor Plex en aquest compte';

  @override
  String get loadingLinkedServers =>
      'S\'estan carregant servidors enllaçats...';

  @override
  String get connectingToServerEllipsis => 'S\'està connectant al servidor...';

  @override
  String get noReachableAddress =>
      'No s\'ha proporcionat cap adreça accessible';

  @override
  String get invalidServerExchangeResponse =>
      'Resposta no vàlida del punt final d\'intercanvi de servidors';

  @override
  String unableToConnectTo(String target) {
    return 'No es pot connectar a $target';
  }

  @override
  String get exitApp => 'Sortir de Moonfin?';

  @override
  String get exitAppConfirmation => 'Esteu segur que voleu sortir?';

  @override
  String get exit => 'Sortida';

  @override
  String get gameMenu => 'Menú';

  @override
  String get gamePaused => 'En pausa';

  @override
  String get gameSaveState => 'Desa l’estat actual';

  @override
  String get games => 'Jocs';

  @override
  String get gameLoadState => 'Carregar estat';

  @override
  String get gameFastForward => 'Avançar';

  @override
  String get gameOrientation => 'Orientació en els jocs';

  @override
  String get gameOrientationSubtitle =>
      'Orientació de la pantalla mentre jugues';

  @override
  String get landscape => 'Horitzontal';

  @override
  String get portrait => 'Vertical';

  @override
  String get gameEmulatorSettings => 'Paràmetres de l\'emulador';

  @override
  String get gameNoCoreOptions => 'Aquest nucli no té opcions ajustables.';

  @override
  String get gameHoldToOpenMenu => 'Mantén premut per obrir el menú';

  @override
  String get gameKeepPlaying => 'Continua jugant';

  @override
  String get gameSaveAndExit => 'Desa i surt';

  @override
  String get gameExitGame => 'Surt del joc';

  @override
  String get gameSavingBeforeExit => 'S\'està desant…';

  @override
  String get gameSaveFailedStillPlaying =>
      'No s\'ha pogut desar l\'estat. Continues jugant.';

  @override
  String get gamePlaybackUnsupported =>
      'Encara no es poden executar jocs en aquest dispositiu.';

  @override
  String get noHomeRowsLoaded => 'No s\'ha pogut carregar cap fila inicial';

  @override
  String get noHomeRowsHint =>
      'Proveu d\'actualitzar o reduir les seccions de casa actives.';

  @override
  String get retryHomeRows => 'Torneu a provar les files d\'inici';

  @override
  String get guide => 'Guia';

  @override
  String get recordings => 'Enregistraments';

  @override
  String get schedule => 'Horari';

  @override
  String get series => 'Sèries';

  @override
  String get noItemsFound => 'No s\'han trobat elements';

  @override
  String get home => 'Inici';

  @override
  String get browseAll => 'Exploreu-ho tot';

  @override
  String get genres => 'Gèneres';

  @override
  String get collectionPlaceholder =>
      'Els elements de la col·lecció apareixeran aquí';

  @override
  String get browseByLetter => 'Navega per lletra';

  @override
  String get alphabeticalBrowsePlaceholder =>
      'La navegació alfabètica apareixerà aquí';

  @override
  String get suggestions => 'Suggeriments';

  @override
  String get suggestionsPlaceholder =>
      'Els elements suggerits apareixeran aquí';

  @override
  String get failedToLoadLibraries =>
      'No s\'han pogut carregar les biblioteques';

  @override
  String get noLibrariesFound => 'No s\'han trobat biblioteques';

  @override
  String get library => 'Biblioteca';

  @override
  String get displaySettings => 'Configuració de la pantalla';

  @override
  String get allGenres => 'Tots els Gèneres';

  @override
  String get noGenresFound => 'No s\'han trobat gèneres';

  @override
  String failedToLoadFolderError(String error) {
    return 'No s\'ha pogut carregar la carpeta: $error';
  }

  @override
  String get thisFolderIsEmpty => 'Aquesta carpeta està buida';

  @override
  String itemCountLabel(int count) {
    return '$count elements';
  }

  @override
  String get failedToLoadFavorites => 'No s\'han pogut carregar els preferits';

  @override
  String get retry => 'Torna-ho a provar';

  @override
  String get noFavoritesYet => 'Encara no hi ha cap preferit';

  @override
  String get favorites => 'Preferits';

  @override
  String totalCountItems(int count) {
    return '$count Elements';
  }

  @override
  String get continuing => 'Continuant';

  @override
  String get ended => 'S\'ha acabat';

  @override
  String get seriesStatusUnreleased => 'No publicat';

  @override
  String get sortAndFilter => 'Ordena i filtra';

  @override
  String get type => 'Tipus';

  @override
  String get sortBy => 'Ordena per';

  @override
  String get display => 'Mostra';

  @override
  String get imageType => 'Tipus d\'imatge';

  @override
  String get posterSize => 'Mida del pòster';

  @override
  String get small => 'Petit';

  @override
  String get medium => 'Mitjana';

  @override
  String get large => 'Gran';

  @override
  String get extraLarge => 'Extragran';

  @override
  String get uiScaleGrandparents => 'Per als avis';

  @override
  String get uiScaleGreatGrandparents => 'Per als besavis';

  @override
  String get scrollDirection => 'Direcció de desplaçament';

  @override
  String get scrollDirectionVertical => 'Vertical';

  @override
  String get scrollDirectionHorizontal => 'Horitzontal';

  @override
  String libraryGenresTitle(String name) {
    return '$name — Gèneres';
  }

  @override
  String get views => 'Vistes';

  @override
  String get albums => 'Àlbums';

  @override
  String get albumArtists => 'Artistes de l\'àlbum';

  @override
  String get artists => 'Artistes';

  @override
  String get bookmarks => 'Adreces d\'interès';

  @override
  String get noSavedBookmarks =>
      'Encara no hi ha cap marcador desat per a aquest títol.';

  @override
  String get openBook => 'Obrir llibre';

  @override
  String get chapter => 'Capítol';

  @override
  String get page => 'Pàgina';

  @override
  String get bookmark => 'Marcador';

  @override
  String get justNow => 'Just ara';

  @override
  String minutesAgo(int count) {
    return 'Fa ${count}m';
  }

  @override
  String hoursAgo(int count) {
    return 'Fa ${count}h';
  }

  @override
  String daysAgo(int count) {
    return 'Fa ${count}d';
  }

  @override
  String get discoverySubjects => 'Matèries de descoberta';

  @override
  String get apply => 'Aplica';

  @override
  String get openLink => 'Obriu l\'enllaç';

  @override
  String get scanWithYourPhone => 'Escaneja amb el teu telèfon';

  @override
  String get audiobookGenres => 'Gèneres d\'audiollibres';

  @override
  String get scrollLeft => 'Desplaça\'t cap a l\'esquerra';

  @override
  String get scrollRight => 'Desplaceu-vos cap a la dreta';

  @override
  String get scrollToTop => 'Torna a dalt';

  @override
  String get couldNotLoadGenre =>
      'No s\'ha pogut carregar aquest gènere en aquest moment.';

  @override
  String get continueReading => 'Continuar llegint';

  @override
  String get savedHighlights => 'Destacats';

  @override
  String get continueListening => 'Continuar escoltant';

  @override
  String get listen => 'Escolta';

  @override
  String get resume => 'Reprèn';

  @override
  String get failedToLoadLibrary => 'No s\'ha pogut carregar la biblioteca';

  @override
  String get popularNow => 'Populars ara';

  @override
  String get savedForLater => 'Guardat per a més tard';

  @override
  String get topListens => 'Àudiollibres populars';

  @override
  String get unreadDiscoveries => 'Descobriments no llegits';

  @override
  String get pickUpAgain => 'Tornar a recollir';

  @override
  String get bookHighlightsDescription =>
      'Els teus llibres amb els aspectes més destacats, els preferits o el progrés de la lectura.';

  @override
  String get handPickedFromLibrary => 'Triat a mà de la vostra biblioteca.';

  @override
  String get handPickedFromListeningQueue =>
      'Triat a mà de la vostra cua d\'escolta.';

  @override
  String get booksWithHighlights =>
      'Llibres amb aspectes destacats, preferits o progrés de lectura.';

  @override
  String get jumpBackNarration =>
      'Torna a la narració sense buscar el teu lloc.';

  @override
  String get unreadBooksReady =>
      'Llibres sense llegir preparats per a la propera hora tranquil·la.';

  @override
  String get quickAccessFavorites =>
      'Accés ràpid als llibres als quals continues tornant.';

  @override
  String get searchAudiobooks => 'Cerca audiollibres';

  @override
  String get searchYourLibrary => 'Cerca a la teva biblioteca';

  @override
  String get pickUpStory => 'Reprèn la història on ho vas deixar';

  @override
  String get savedPlacesChapters =>
      'Els vostres llocs desats i capítols sense acabar';

  @override
  String authorsCount(int count) {
    return '$count autors';
  }

  @override
  String genresCount(int count) {
    return '$count gèneres';
  }

  @override
  String percentCompleted(int percent) {
    return '$percent% completat';
  }

  @override
  String get readyWhenYouAre => 'A punt quan estiguis';

  @override
  String get details => 'Detalls';

  @override
  String get listeningRoom => 'Sala d\'escolta';

  @override
  String get bookmarksAndProgress => 'Adreces d\'interès i progrés';

  @override
  String titlesArrangedForBrowsing(int count) {
    return '$count Títols disposats per a la primera lectura.';
  }

  @override
  String get titles => 'Títols';

  @override
  String get allTitles => 'Tots els títols';

  @override
  String get authors => 'Autors';

  @override
  String get browseByAuthor => 'Navega per autor';

  @override
  String get browseByGenre => 'Navega per gènere';

  @override
  String get discover => 'Descobreix';

  @override
  String get noBookmarkedItems => 'Encara no hi ha cap element marcat';

  @override
  String get nothingMatchesSection =>
      'Encara no hi ha res que coincideixi amb aquesta secció. Prova una altra pestanya o torna quan finalitzi la sincronització de la biblioteca.';

  @override
  String get audiobooks => 'Audiollibres';

  @override
  String noLabelFound(String label) {
    return 'No s\'ha trobat cap $label';
  }

  @override
  String get folder => 'Carpeta';

  @override
  String get filters => 'Filtres';

  @override
  String get readingStatus => 'Estat de lectura';

  @override
  String get playedStatus => 'Estat de reproducció';

  @override
  String get readStatus => 'Llegeix';

  @override
  String get watched => 'Vist';

  @override
  String get unread => 'Sense llegir';

  @override
  String get unwatched => 'Sense veure';

  @override
  String get seriesStatus => 'Estat de la sèrie';

  @override
  String get allLibraries => 'Totes les Biblioteques';

  @override
  String get books => 'Llibres';

  @override
  String get latestBooks => 'Llibres afegits recentment';

  @override
  String get latestAudiobooks => 'Audiollibres afegits recentment';

  @override
  String get latestComics => 'Còmics afegits recentment';

  @override
  String get comics => 'Còmics';

  @override
  String bookSeriesItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count llibres',
      one: '1 llibre',
    );
    return '$_temp0';
  }

  @override
  String get bookFormatBook => 'Llibre';

  @override
  String get bookFormatAudiobook => 'Audiollibre';

  @override
  String get bookFormatComic => 'Còmic';

  @override
  String get noBooksFound => 'No s\'ha trobat cap llibre';

  @override
  String get noBooksFoundDescription =>
      'Aquesta biblioteca encara no conté cap llibre, audiollibre ni còmic.';

  @override
  String bookPercentRead(int percent) {
    return '$percent% llegit';
  }

  @override
  String bookTimeLeft(String time) {
    return 'Queden $time';
  }

  @override
  String get bookHeroRead => 'Llegeix';

  @override
  String get bookHeroListen => 'Escolta';

  @override
  String get author => 'Autor';

  @override
  String get unknownAuthor => 'Autor desconegut';

  @override
  String get uncategorized => 'Sense categoria';

  @override
  String get overview => 'Visió general';

  @override
  String get noLibrivoxDescription =>
      'LibriVox encara no ha proporcionat cap descripció per a aquest títol.';

  @override
  String get readers => 'Lectors';

  @override
  String get openLinks => 'Obriu Enllaços';

  @override
  String get librivoxPage => 'Pàgina de LibriVox';

  @override
  String get internetArchive => 'Arxiu d\'Internet';

  @override
  String get rssFeed => 'Feed RSS';

  @override
  String get downloadZip => 'Baixa Zip';

  @override
  String sectionCountLabel(int count) {
    return '$count seccions';
  }

  @override
  String firstPublished(int year) {
    return 'Publicat per primera vegada $year';
  }

  @override
  String get noOpenLibraryOverview =>
      'Encara no hi ha cap visió general disponible a Open Library per a aquest títol.';

  @override
  String get subjects => 'Matèries';

  @override
  String get all => 'Tots';

  @override
  String booksCount(int count) {
    return '$count llibres';
  }

  @override
  String get couldNotLoadSubject =>
      'No s\'ha pogut carregar aquest tema ara mateix.';

  @override
  String get audiobookDetails => 'Detalls del audiollibre';

  @override
  String authorsCountTitle(int count) {
    return '$count Autors';
  }

  @override
  String audiobookCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count audiollibres',
      one: '1 audiollibre',
    );
    return '$_temp0';
  }

  @override
  String get trackList => 'Llista de pistes';

  @override
  String get itemListPlaceholder => 'La llista d\'elements apareixerà aquí';

  @override
  String get failedToLoad => 'No s\'ha pogut carregar';

  @override
  String get delete => 'Suprimeix';

  @override
  String get save => 'Desa';

  @override
  String get moreLikeThis => 'Més així';

  @override
  String get castAndCrew => 'Repartiment i equip';

  @override
  String get collection => 'Col·lecció';

  @override
  String get episodes => 'Episodis';

  @override
  String get nextUp => 'A continuació';

  @override
  String get seasons => 'Temporades';

  @override
  String get chapters => 'Capítols';

  @override
  String get features => 'Característiques';

  @override
  String get movies => 'Pel·lícules';

  @override
  String get musicVideos => 'Vídeos musicals';

  @override
  String get other => 'Altres';

  @override
  String get discography => 'Discografia';

  @override
  String get similarArtists => 'Artistes similars';

  @override
  String get tableOfContents => 'Taula de continguts';

  @override
  String get tracklist => 'Llista de cançons';

  @override
  String discNumber(int number) {
    return 'Disc $number';
  }

  @override
  String get biography => 'Biografia';

  @override
  String get authorDetails => 'Detalls de l\'autor';

  @override
  String get noOverviewAvailable =>
      'Encara no hi ha cap descripció general disponible per a aquest títol.';

  @override
  String get noBiographyAvailable =>
      'No hi ha biografia disponible per a aquest autor.';

  @override
  String get unableToLoadAuthorDetails =>
      'No es poden carregar els detalls de l\'autor en aquest moment.';

  @override
  String published(int year) {
    return 'Publicat $year';
  }

  @override
  String get publicationDateUnknown => 'Data de publicació desconeguda';

  @override
  String seasonCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count temporades',
      one: '1 temporada',
    );
    return '$_temp0';
  }

  @override
  String endsAt(String time) {
    return 'Acaba a $time';
  }

  @override
  String get items => 'Elements';

  @override
  String get extras => 'Extres';

  @override
  String get additionalParts => 'Parts addicionals';

  @override
  String get behindTheScenes => 'Darrere les càmeres';

  @override
  String get deletedScenes => 'Escenes eliminades';

  @override
  String get featurettes => 'Reportatges';

  @override
  String get interviews => 'Entrevistes';

  @override
  String get scenes => 'Escenes';

  @override
  String get shorts => 'Curtmetratges';

  @override
  String get trailers => 'Tràilers';

  @override
  String timeRemaining(String time) {
    return 'Queden $time';
  }

  @override
  String endsIn(String time) {
    return 'Finalitza en $time';
  }

  @override
  String get view => 'Veure';

  @override
  String get resumeReading => 'Reprendre la lectura';

  @override
  String get read => 'Llegeix';

  @override
  String resumeFrom(String position) {
    return 'Resum de $position';
  }

  @override
  String get play => 'Reprodueix';

  @override
  String get startOver => 'Torna a començar';

  @override
  String get restart => 'Reinicieu';

  @override
  String get readOffline => 'Llegeix fora de línia';

  @override
  String get playOffline => 'Reproducció fora de línia';

  @override
  String get audio => 'Àudio';

  @override
  String get subtitles => 'Subtítols';

  @override
  String get version => 'Versió';

  @override
  String get cast => 'Emet';

  @override
  String get castMembers => 'Repartiment';

  @override
  String get trailer => 'Tràiler';

  @override
  String get finished => 'Acabat';

  @override
  String get favorited => 'Preferit';

  @override
  String get favorite => 'Preferit';

  @override
  String get playlist => 'Llista de reproducció';

  @override
  String get downloaded => 'Baixat';

  @override
  String get finalizingDownload => 'Finalitzant…';

  @override
  String get queuedDownload => 'En cua';

  @override
  String queuedMoreCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count més a la cua',
      one: '1 més a la cua',
    );
    return '$_temp0';
  }

  @override
  String get downloadAll => 'Baixa-ho tot';

  @override
  String get download => 'Baixar';

  @override
  String get deleteDownloaded => 'Suprimeix els baixats';

  @override
  String get goToSeries => 'Ves a la sèrie';

  @override
  String get goToAlbum => 'Vés a l\'àlbum';

  @override
  String get goToArtist => 'Vés a Artista';

  @override
  String get goToAlbumOrArtist => 'Ves a l\'àlbum o a l\'artista';

  @override
  String get editMetadata => 'Edita les metadades';

  @override
  String get less => 'Menys';

  @override
  String get more => 'Més';

  @override
  String get deleteItem => 'Suprimeix l\'element';

  @override
  String get deletePlaylist => 'Suprimeix la llista de reproducció';

  @override
  String get deletePlaylistMessage =>
      'Vols suprimir aquesta llista de reproducció del servidor?';

  @override
  String get deleteItemMessage => 'Vols suprimir aquest element del servidor?';

  @override
  String get failedToDeletePlaylist =>
      'No s\'ha pogut suprimir la llista de reproducció';

  @override
  String get failedToDeleteItem => 'No s\'ha pogut suprimir l\'element';

  @override
  String failedToDeleteItemWithError(String error) {
    return 'L\'operació d\'eliminació ha fallat amb l\'error següent: $error';
  }

  @override
  String get renamePlaylist => 'Canvia el nom de la llista de reproducció';

  @override
  String get playlistName => 'Nom de la llista de reproducció';

  @override
  String get deleteDownloadedAlbum => 'Suprimeix l\'àlbum baixat';

  @override
  String deleteDownloadedTracksMessage(String title) {
    return 'Vols suprimir les pistes baixades per a \"$title\"?';
  }

  @override
  String get downloadedTracksDeleted => 'S\'han suprimit les pistes baixades';

  @override
  String get downloadedTracksDeleteFailed =>
      'Algunes pistes baixades no s\'han pogut suprimir';

  @override
  String get noTracksLoaded => 'No s\'ha carregat cap pista';

  @override
  String noItemsLoaded(String itemLabel) {
    return 'No s\'ha carregat $itemLabel';
  }

  @override
  String downloadingTitle(String title, int count) {
    return 'S\'estan baixant elements $title ($count)...';
  }

  @override
  String deleteConfirmMessage(String name) {
    return 'Esteu segur que voleu suprimir \"$name\" del servidor? Aquesta acció no es pot desfer.';
  }

  @override
  String get itemDeleted => 'Element suprimit';

  @override
  String get noPlayableTrailerFound => 'No s\'ha trobat cap tràiler.';

  @override
  String unsupportedBookFormat(String extension) {
    return 'Format de llibre no compatible: .$extension';
  }

  @override
  String get audioTrack => 'Pista d\'àudio';

  @override
  String get noOtherAudioTracks => 'No hi ha cap altra pista d\'àudio';

  @override
  String get subtitleTrack => 'Pista de subtítols';

  @override
  String get none => 'Cap';

  @override
  String get downloadSubtitlesLabel => 'Baixa els subtítols...';

  @override
  String get searchOpenSubtitlesPlugin => 'Cerca amb OpenSubtitles';

  @override
  String get downloadSubtitles => 'Baixa els subtítols';

  @override
  String get searchingSubtitles => 'Cercant subtítols…';

  @override
  String get fetchingSubtitles => 'S\'estan obtenint els subtítols';

  @override
  String get downloadingSubtitle => 'Baixant subtítols…';

  @override
  String get selectedSubtitleInvalid => 'El subtítol seleccionat no és vàlid.';

  @override
  String subtitleDownloadedSelected(String name) {
    return 'Subtítol baixat i seleccionat: $name';
  }

  @override
  String get subtitleDownloadedPending =>
      'Subtítols baixats. Pot trigar un moment a aparèixer mentre Jellyfin actualitza l\'element.';

  @override
  String noRemoteSubtitlesFound(String language) {
    return 'No s\'han trobat subtítols remots per a $language.';
  }

  @override
  String get selectVersion => 'Seleccioneu Versió';

  @override
  String versionNumber(int number) {
    return 'Versió $number';
  }

  @override
  String get downloadAllQuality => 'Baixeu-ho tot — Qualitat';

  @override
  String get downloadQuality => 'Qualitat de baixada';

  @override
  String get downloadQualityHigh => 'Alta';

  @override
  String get downloadQualityMedium => 'Mitjana';

  @override
  String get downloadQualityLow => 'Baixa';

  @override
  String get downloadQualityMobile => 'Mòbil';

  @override
  String get originalFileNoReencoding => 'Fitxer original, sense recodificació';

  @override
  String get originalFilesNoReencoding =>
      'Fitxers originals, sense recodificació';

  @override
  String get noEpisodesLoaded => 'No s\'ha carregat cap capítol';

  @override
  String get downloadScopeTitle => 'Què baixar';

  @override
  String get downloadAllEpisodes => 'Tots els episodis';

  @override
  String get downloadUnwatchedEpisodes => 'Tots els episodis no vistos';

  @override
  String get downloadAllMovies => 'Totes les pel·lícules';

  @override
  String get downloadUnwatchedMovies => 'Totes les pel·lícules no vistes';

  @override
  String get downloadAllItems => 'Tots els elements';

  @override
  String get downloadUnwatchedItems => 'Tots els elements no vistos';

  @override
  String get downloadScopeLoading => 'S\'estan carregant els elements...';

  @override
  String get downloadScopeLoadFailed =>
      'No s\'han pogut carregar els elements per baixar';

  @override
  String downloadEstimateTotal(String size) {
    return '~$size en total';
  }

  @override
  String downloadBytesOfTotal(String received, String total) {
    return '$received de $total';
  }

  @override
  String downloadSpeed(String speed) {
    return '$speed/s';
  }

  @override
  String downloadSizeTotal(String size) {
    return '$size en total';
  }

  @override
  String downloadEstimateUnknownCount(int count) {
    return '$count desconeguts';
  }

  @override
  String downloadingItem(String name, String quality) {
    return 'S\'està baixant $name ($quality)...';
  }

  @override
  String get deleteDownloadedFiles => 'Suprimeix els fitxers baixats';

  @override
  String deleteLocalFilesMessage(String typeLabel) {
    return 'Vols suprimir els fitxers locals per a $typeLabel?\n\nAixò alliberarà espai d\'emmagatzematge. Podeu tornar a baixar-lo més tard.';
  }

  @override
  String get downloadedFilesDeleted => 'S\'han suprimit els fitxers baixats';

  @override
  String get failedToDeleteFiles => 'No s\'han pogut suprimir els fitxers';

  @override
  String get deleteFiles => 'Suprimeix fitxers';

  @override
  String get director => 'DIRECTOR';

  @override
  String get starring => 'PROTAGONISTES';

  @override
  String get directors => 'DIRECTORS';

  @override
  String get writer => 'GUIONISTA';

  @override
  String get writers => 'GUIONISTES';

  @override
  String get episodeDirector => 'Director de l\'episodi';

  @override
  String episodeDirectorWithRole(String role) {
    return '$role (Director de l\'episodi)';
  }

  @override
  String get episodeWriter => 'Escriptor de l\'episodi';

  @override
  String episodeWriterWithRole(String role) {
    return '$role (Escriptor de l\'episodi)';
  }

  @override
  String get guestStar => 'Estrella convidada';

  @override
  String guestStarWithRole(String role) {
    return '$role (Estrella convidada)';
  }

  @override
  String get studio => 'ESTUDI';

  @override
  String studioMoreCount(int count) {
    return '+$count més';
  }

  @override
  String totalEpisodes(int count) {
    return '$count Episodis';
  }

  @override
  String episodeProgress(int watched, int total) {
    return '$watched / $total';
  }

  @override
  String episodeLabel(int number) {
    return 'Episodi $number';
  }

  @override
  String chapterNumber(int number) {
    return 'Capítol $number';
  }

  @override
  String trackCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pistes',
      one: '1 pista',
    );
    return '$_temp0';
  }

  @override
  String chapterCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count capítols',
      one: '1 capítol',
    );
    return '$_temp0';
  }

  @override
  String born(String date) {
    return 'Nascut $date';
  }

  @override
  String died(String date) {
    return 'Mort $date';
  }

  @override
  String age(int age) {
    return 'Edat $age';
  }

  @override
  String get showLess => 'Mostra menys';

  @override
  String get readMore => 'Llegeix més';

  @override
  String get shuffle => 'Aleatori';

  @override
  String get shuffleAll => 'Barreja-ho tot';

  @override
  String get shuffleAllMusic => 'Barreja tota la música';

  @override
  String get carSignInPrompt => 'Inicia la sessió a Moonfin al teu telèfon';

  @override
  String get carServerUnreachable => 'No es pot connectar amb el teu servidor';

  @override
  String get carListenNow => 'Escolta ara';

  @override
  String get carRecentlyPlayed => 'Reproduït recentment';

  @override
  String get carInstantMix => 'Mescla instantània';

  @override
  String downloadsCount(int count) {
    return '$count baixades';
  }

  @override
  String get perfectMatch => 'Coincidència perfecte';

  @override
  String get aiTranslated => 'Traduït per IA';

  @override
  String get machineTranslated => 'Traduït automàticament';

  @override
  String get hearingImpaired => 'SDH';

  @override
  String framerateFps(String rate) {
    return '$rate fps';
  }

  @override
  String get mono => 'Mono';

  @override
  String get stereo => 'Estèreo';

  @override
  String remoteSubtitlePermissionError(String action) {
    return 'El subtítol remot $action requereix el permís de gestió de subtítols Jellyfin per a aquest usuari.';
  }

  @override
  String remoteSubtitleNotFoundError(String action) {
    return 'Aquest element no s\'ha pogut trobar al servidor per al subtítol remot $action.';
  }

  @override
  String remoteSubtitleDetailError(String action, String detail) {
    return 'El subtítol remot $action ha fallat: $detail';
  }

  @override
  String remoteSubtitleHttpError(String action, int status) {
    return 'El subtítol remot $action ha fallat (HTTP $status).';
  }

  @override
  String remoteSubtitleGenericError(String action) {
    return 'Error en $action subtítols remots.';
  }

  @override
  String deleteSeriesFiles(String name) {
    return 'tots els episodis baixats per a \"$name\"';
  }

  @override
  String get deleteSeasonFiles =>
      'tots els episodis baixats d\'aquesta temporada';

  @override
  String get stillWatching => 'Encara estàs mirant?';

  @override
  String get unableToLoadTrailerStream =>
      'No es pot carregar el flux del tràiler.';

  @override
  String get trailerTimedOut => 'El tràiler s\'ha esgotat durant la càrrega.';

  @override
  String get playbackFailedForTrailer =>
      'La reproducció d\'aquest tràiler ha fallat.';

  @override
  String photoCountOf(int current, int total) {
    return '$current / $total';
  }

  @override
  String get castingUnavailableOffline =>
      'L\'emissió no està disponible durant la reproducció fora de línia.';

  @override
  String castActionFailed(String label, String error) {
    return 'L\'acció $label ha fallat: $error';
  }

  @override
  String failedToSetCastVolume(String error) {
    return 'No s\'ha pogut establir el volum d\'emissió: $error';
  }

  @override
  String castControlsTitle(String label) {
    return 'Controls de $label';
  }

  @override
  String get deviceVolume => 'Volum del dispositiu';

  @override
  String get unavailable => 'No disponible';

  @override
  String get pause => 'Pausa';

  @override
  String get syncPosition => 'Posició de sincronització';

  @override
  String stopCast(String label) {
    return 'Atura $label';
  }

  @override
  String get playerQueue => 'Cua de reproducció';

  @override
  String get playerPreviousQueueItem => 'Element anterior de la cua';

  @override
  String get playerNextQueueItem => 'Element següent de la cua';

  @override
  String get queueIsEmpty => 'La cua està buida';

  @override
  String trackNumber(int number) {
    return 'Seguiment $number';
  }

  @override
  String get remotePlayback => 'Reproducció remota';

  @override
  String get castingToGoogleCast => 'Emet a Google Cast';

  @override
  String get castingViaAirPlay => 'Emissió mitjançant AirPlay';

  @override
  String get castingViaDlna => 'Emissió mitjançant DLNA';

  @override
  String secondsCount(int seconds) {
    return '$seconds segons';
  }

  @override
  String get longPressToUnlock => 'Mantingueu per a desbloquejar';

  @override
  String get off => 'Desactivat';

  @override
  String streamTypeFallback(String streamType, int number) {
    return '$streamType $number';
  }

  @override
  String get auto => 'Automàtic';

  @override
  String bitrateValueMbps(int mbps) {
    return '$mbps Mbps';
  }

  @override
  String bitrateValueKbps(int kbps) {
    return '$kbps kbps';
  }

  @override
  String get audioDelay => 'Retard d\'àudio';

  @override
  String delayMinusMs(int value) {
    return '-${value}ms';
  }

  @override
  String delayPlusMs(int value) {
    return '+${value}ms';
  }

  @override
  String get subtitleDelay => 'Retard dels subtítols';

  @override
  String get reset => 'Restableix';

  @override
  String get unknown => 'Desconegut';

  @override
  String get unknownSize => 'Mida desconeguda';

  @override
  String get unknownCodec => 'Còdec desconegut';

  @override
  String get playbackInformation => 'Informació de reproducció';

  @override
  String get showMpvStats => 'Mostra les estadístiques de mpv (Shift+I)';

  @override
  String get hideMpvStats => 'Amaga les estadístiques de mpv (Shift+I)';

  @override
  String get showPlaybackStats => 'Mostra les estadístiques de reproducció';

  @override
  String get hidePlaybackStats => 'Amaga les estadístiques de reproducció';

  @override
  String get playbackStatsNetworkActivity => 'Activitat de xarxa';

  @override
  String get playbackStatsBufferHealth => 'Estat del búfer';

  @override
  String get playbackStatsBufferMemory => 'Memòria del búfer';

  @override
  String get playbackStatsRebuffers => 'Recàrregues del búfer';

  @override
  String get keyboardShortcutsTitle => 'Dreceres de teclat';

  @override
  String get keyboardShortcutsSubtitle =>
      'Tecles per a l\'aplicació, el reproductor de vídeo i el lector';

  @override
  String get keyboardShortcutsPlayerHint =>
      'Prem ? o F1 mentre es reprodueix un vídeo per veure aquesta llista sense sortir del reproductor.';

  @override
  String get keyboardShortcutsSectionApp => 'A tot arreu';

  @override
  String get keyboardShortcutsSectionAppScope => 'A qualsevol pantalla';

  @override
  String get keyboardShortcutsSectionPlayer => 'Reproductor de vídeo';

  @override
  String get keyboardShortcutsSectionPlayerScope =>
      'Mentre hi ha un vídeo obert, reproduint-se o en pausa';

  @override
  String get keyboardShortcutsSectionReader => 'Lector de llibres i còmics';

  @override
  String get keyboardShortcutsSectionReaderScope =>
      'Mentre llegeixes un llibre o un còmic';

  @override
  String get keyNameArrowKeys => 'Tecles de fletxa';

  @override
  String get keyNameSpace => 'Espai';

  @override
  String get keyNameEnter => 'Enter';

  @override
  String get keyNameEsc => 'Esc';

  @override
  String get keyNameBackspace => 'Backspace';

  @override
  String get keyNameDelete => 'Delete';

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
  String get keyNameScrollWheel => 'Roda del ratolí';

  @override
  String get shortcutMoveFocus => 'Mou-te entre els elements';

  @override
  String get shortcutActivate => 'Obre l\'element seleccionat';

  @override
  String get shortcutGoBack => 'Torna enrere';

  @override
  String get shortcutToggleFullscreen =>
      'Activa o desactiva la pantalla completa';

  @override
  String get shortcutQuit => 'Surt de Moonfin';

  @override
  String get shortcutPlayPause => 'Reprodueix o posa en pausa';

  @override
  String get shortcutShowControlsOrPlayPause =>
      'Mostra els controls, o reprodueix/pausa si ja es veuen';

  @override
  String get shortcutSeekBack =>
      'Busca enrere (mantén premut per fer salts més grans)';

  @override
  String get shortcutSeekForward =>
      'Busca endavant (mantén premut per fer salts més grans)';

  @override
  String get shortcutVolumeUp => 'Puja el volum';

  @override
  String get shortcutVolumeDown => 'Baixa el volum';

  @override
  String get shortcutMute => 'Silencia o activa el so';

  @override
  String get shortcutToggleSubtitles => 'Activa o desactiva els subtítols';

  @override
  String get shortcutSlower => 'Redueix la velocitat';

  @override
  String get shortcutFaster => 'Augmenta la velocitat';

  @override
  String get shortcutPlaybackInfo => 'Mostra la informació de reproducció';

  @override
  String get shortcutMpvStats => 'Activa o desactiva les estadístiques de mpv';

  @override
  String get shortcutRecropBlackBars => 'Torna a retallar les bandes negres';

  @override
  String get shortcutLeaveFullscreenOrStop =>
      'Surt de la pantalla completa; si no hi ets, atura la reproducció';

  @override
  String get shortcutHideControls => 'Amaga els controls';

  @override
  String get shortcutStopPlayback => 'Atura la reproducció';

  @override
  String get shortcutNextItem => 'Element següent';

  @override
  String get shortcutPreviousItem => 'Element anterior';

  @override
  String get shortcutSkipSegment =>
      'Salta la intro o els crèdits quan s\'ofereixi';

  @override
  String get shortcutShowShortcuts => 'Mostra aquesta llista';

  @override
  String get shortcutNextPage => 'Pàgina següent';

  @override
  String get shortcutPreviousPage => 'Pàgina anterior';

  @override
  String get shortcutScrollPage => 'Desplaça la pàgina (llibres electrònics)';

  @override
  String get shortcutFirstPage => 'Primera pàgina, o inici del capítol';

  @override
  String get shortcutLastPage => 'Última pàgina, o final del capítol';

  @override
  String get shortcutZoom => 'Amplia o redueix el zoom (còmics)';

  @override
  String get shortcutResetZoom => 'Restableix el zoom (còmics)';

  @override
  String get playback => 'Reproducció';

  @override
  String get playMethod => 'Mètode de reproducció';

  @override
  String get directPlay => 'Reproducció nativa';

  @override
  String get directStream => 'Transmissió directa';

  @override
  String get transcoding => 'Transcodificació';

  @override
  String get transcodeReasons => 'Raons de transcodificació';

  @override
  String get player => 'Reproductor';

  @override
  String get container => 'Contenidor';

  @override
  String get bitrate => 'Taxa de bits';

  @override
  String get video => 'Vídeo';

  @override
  String get resolution => 'Resolució';

  @override
  String get hdr => 'HDR';

  @override
  String get videoRenderer => 'Renderitzador de vídeo';

  @override
  String get videoRendererDescription =>
      'La finestra nativa ofereix el moviment més fluid i envia l\'HDR a la pantalla sense modificar-lo. Prova una altra opció si el vídeo no funciona bé.';

  @override
  String get videoRendererNativeWindow => 'Finestra nativa (recomanada)';

  @override
  String get videoRendererNativeHdrOnly => 'Finestra nativa només per a HDR';

  @override
  String get videoRendererInApp => 'Dins de l\'aplicació (antic)';

  @override
  String get track => 'Pista';

  @override
  String get channels => 'Canals';

  @override
  String get format => 'Format';

  @override
  String get external => 'Extern';

  @override
  String get embedded => 'Incrustat';

  @override
  String castSessionError(String protocol) {
    return 'Error de sessió $protocol';
  }

  @override
  String failedToLoadBookDetails(String error) {
    return 'No s\'han pogut carregar els detalls del llibre: $error';
  }

  @override
  String get epubUnavailableOnPlatform =>
      'La representació d\'EPUB a l\'aplicació encara no està disponible en aquesta plataforma.';

  @override
  String get bookReadingUnavailableTitle =>
      'No es poden llegir llibres a l\'Apple TV';

  @override
  String get bookReadingUnavailableMessage =>
      'Obre\'l al Moonfin en un telèfon, una tauleta o un ordinador per llegir-lo. Els audiollibres sí que es poden reproduir aquí.';

  @override
  String formatCannotRenderInApp(String extension) {
    return 'Aquest format (.$extension) encara no es pot representar a l\'aplicació.';
  }

  @override
  String get embeddedRenderingUnavailable =>
      'La representació de documents incrustats no està disponible en aquesta plataforma.';

  @override
  String get couldNotOpenExternalViewer =>
      'No s\'ha pogut obrir el visualitzador extern.';

  @override
  String failedToOpenInAppReader(String error) {
    return 'No s\'ha pogut obrir el lector de l\'aplicació: $error';
  }

  @override
  String bookmarkAlreadySaved(String label) {
    return 'El marcador ja s\'ha desat a $label.';
  }

  @override
  String bookmarkAdded(String label) {
    return 'Marcador afegit: $label';
  }

  @override
  String get noBookmarksYet =>
      'Encara no hi ha cap marcador.\nToqueu la icona del marcador mentre llegiu per desar la vostra posició.';

  @override
  String get noTableOfContentsAvailable => 'No hi ha contingut disponible';

  @override
  String pageLabel(int number) {
    return 'Pàgina $number';
  }

  @override
  String get position => 'Posició';

  @override
  String get bookReader => 'Lector de llibres';

  @override
  String formatExtension(String extension) {
    return 'Format: .$extension';
  }

  @override
  String percentRead(String percent) {
    return '$percent% llegit';
  }

  @override
  String get updating => 'S\'està actualitzant...';

  @override
  String get markUnread => 'Marca com no llegit';

  @override
  String get markAsRead => 'Marca com a llegit';

  @override
  String get reloadReader => 'Torna a carregar el lector';

  @override
  String get noPagesFound => 'No s\'han trobat pàgines.';

  @override
  String get failedToDecodePageImage =>
      'No s\'ha pogut descodificar la imatge de la pàgina.';

  @override
  String resetZoom(String zoom) {
    return 'Restableix el zoom (${zoom}x)';
  }

  @override
  String get singlePage => 'Pàgina única';

  @override
  String get twoPageSpread => 'Difusió de dues pàgines';

  @override
  String get addBookmark => 'Afegeix un marcador';

  @override
  String get bookmarksEllipsis => 'Adreces d\'interès...';

  @override
  String get markedAsRead => 'Marcat com a llegit';

  @override
  String get markedAsUnread => 'Marcat com a no llegit';

  @override
  String failedToUpdateReadState(String error) {
    return 'No s\'ha pogut actualitzar l\'estat de lectura: $error';
  }

  @override
  String get themeSystem => 'Tema: Sistema';

  @override
  String get themeLight => 'Tema: Clar';

  @override
  String get themeDark => 'Tema: Fosc';

  @override
  String get themeSepia => 'Tema: Sèpia';

  @override
  String get invertColorsFixedLayout =>
      'Inverteix els colors (disposició fixa)';

  @override
  String get invertColorsPdf => 'Inverteix els colors (PDF)';

  @override
  String get preparingInAppReader =>
      'S\'està preparant el lector de l\'aplicació...';

  @override
  String get pdfDataNotAvailable => 'Dades PDF no disponibles.';

  @override
  String get readerFallbackModeActive => 'Mode de reserva del lector actiu';

  @override
  String platformCannotHostDocumentEngine(String extension) {
    return 'Aquesta plataforma no pot allotjar el motor de documents incrustat per als fitxers $extension.';
  }

  @override
  String get reloadReaderPlatformHint =>
      'Utilitzeu Reload Reader després de canviar a un objectiu de plataforma compatible (Android, iOS, macOS).';

  @override
  String get openExternally => 'Obrir Externament';

  @override
  String get noEpubChaptersFound => 'No s\'han trobat capítols EPUB.';

  @override
  String get readerNotReady => 'El lector no està preparat.';

  @override
  String get seriesRecordings => 'Enregistraments de sèries';

  @override
  String get now => 'Ara';

  @override
  String get sports => 'Esports';

  @override
  String get news => 'Notícies';

  @override
  String get kids => 'Infantil';

  @override
  String get premiere => 'Estrena';

  @override
  String get guideRepeatBadge => 'Repetiu';

  @override
  String get guideTimeline => 'Cronologia de la guia';

  @override
  String failedToLoadGuide(String error) {
    return 'No s\'ha pogut carregar la guia: $error';
  }

  @override
  String get noChannelsFound => 'No s\'han trobat canals';

  @override
  String get noProgramData => 'No hi ha dades del programa';

  @override
  String get liveBadge => 'En Viu';

  @override
  String get liveTvJumpToLive => 'Ves al directe';

  @override
  String guideNextProgram(String time, String title) {
    return 'A continuació: $time  $title';
  }

  @override
  String guideMinutesLeft(int minutes) {
    return '$minutes min restants';
  }

  @override
  String guideHoursLeft(int hours) {
    return '$hours h restants';
  }

  @override
  String guideHoursMinutesLeft(int hours, int minutes) {
    return '$hours h $minutes min restants';
  }

  @override
  String get movie => 'Pel·lícula';

  @override
  String get removedFromFavoriteChannels =>
      'S\'ha eliminat dels canals preferits';

  @override
  String get addedToFavoriteChannels => 'S\'ha afegit als canals preferits';

  @override
  String get failedToUpdateFavoriteChannel =>
      'No s\'ha pogut actualitzar el canal preferit';

  @override
  String get unfavoriteChannel => 'Desafavoreix el canal';

  @override
  String get favoriteChannel => 'Canal preferit';

  @override
  String get record => 'Enregistra';

  @override
  String nextSeriesRecording(String dateTime) {
    return 'Següent enregistrament de la sèrie: $dateTime';
  }

  @override
  String get noUpcomingSeriesRecording =>
      'L\'enregistrament de la sèrie està programat, però la guia no té cap episodi pròxim';

  @override
  String get seriesRecordingSkipsShowing =>
      'L\'enregistrament de la sèrie ometrà aquesta emissió';

  @override
  String get seriesRecordingEpisodesQuestion =>
      'Quins episodis s\'han d\'enregistrar?';

  @override
  String get seriesRecordingAllEpisodes => 'Tots els episodis';

  @override
  String get seriesRecordingAllEpisodesDescription =>
      'Totes les emissions, incloses les reposicions';

  @override
  String get seriesRecordingNotRecordedEpisodes =>
      'Episodis encara no enregistrats';

  @override
  String get seriesRecordingNotRecordedEpisodesDescription =>
      'Omet els episodis que ja són a la teva biblioteca i enregistra cada episodi una sola vegada';

  @override
  String get seriesRecordingNewEpisodesOnly => 'Només episodis nous';

  @override
  String get seriesRecordingNewEpisodesOnlyDescription =>
      'Només primeres emissions, sense reposicions';

  @override
  String get seriesRecordingSettings => 'Configuració de la sèrie';

  @override
  String get seriesRecordingUpdated =>
      'S\'ha actualitzat l\'enregistrament de la sèrie';

  @override
  String get failedToUpdateSeriesRecording =>
      'No s\'ha pogut actualitzar l\'enregistrament de la sèrie';

  @override
  String get recordCurrentEpisode => 'Enregistra aquest episodi';

  @override
  String get recordCurrentProgram => 'Enregistra aquest programa';

  @override
  String get cancelCurrentRecording => 'Cancel·la aquest enregistrament';

  @override
  String get cancelRecordingAction => 'Cancel·la la gravació';

  @override
  String get programSetToRecord => 'Programa configurat per gravar';

  @override
  String get recordingCancelled => 'Enregistrament cancel·lat';

  @override
  String get unableToCreateRecording => 'No es pot crear la gravació';

  @override
  String get recordSeries => 'Gravar Sèrie';

  @override
  String get seriesSetToRecord => 'Sèrie programada per gravar';

  @override
  String get seriesRecordingCancelled =>
      'S\'ha cancel·lat l\'enregistrament de la sèrie';

  @override
  String get unableToCreateSeriesRecording =>
      'No s\'ha pogut crear l\'enregistrament de sèrie';

  @override
  String get watch => 'Mira';

  @override
  String get watchChannelLive => 'Mira el canal en directe';

  @override
  String get liveTvWatchFromStart => 'Mira-ho des del principi';

  @override
  String get liveTvRecordingFromStartPrompt =>
      'S\'està enregistrant aquest programa, així que el pots veure des del principi.';

  @override
  String get close => 'Tanca';

  @override
  String failedToPlayChannel(String name) {
    return 'No s\'ha pogut reproduir $name';
  }

  @override
  String get playbackStreamLost =>
      'La reproducció s\'ha aturat i no s\'ha pogut recuperar.';

  @override
  String get playbackVideoUnsupported =>
      'Aquest dispositiu no pot reproduir el format d\'aquest vídeo. Prova un reproductor extern.';

  @override
  String liveReconnecting(int attempt, int total) {
    return 'S\'està reconnectant… ($attempt de $total)';
  }

  @override
  String playerMatchingDisplayRate(String fps) {
    return 'S\'està ajustant la pantalla a $fps fps…';
  }

  @override
  String get playerLoadingStream => 'S\'està carregant la transmissió...';

  @override
  String get playerStoppingPrevious =>
      'S\'està aturant la reproducció anterior...';

  @override
  String get playerRestoringPosition => 'S\'està restaurant la posició...';

  @override
  String get failedToLoadRecordings =>
      'No s\'han pogut carregar les gravacions';

  @override
  String get scheduledInNext24Hours => 'Programat en les properes 24 hores';

  @override
  String get recentRecordings => 'Enregistraments recents';

  @override
  String get tvSeries => 'Sèrie de televisió';

  @override
  String get failedToLoadSchedule => 'No s\'ha pogut carregar la programació';

  @override
  String get noScheduledRecordings => 'No hi ha enregistraments programats';

  @override
  String get cancelRecording => 'Cancel·lar la gravació?';

  @override
  String cancelScheduledRecordingOf(String name) {
    return 'Cancel·lar l\'enregistrament programat de \"$name\"?';
  }

  @override
  String get no => 'No';

  @override
  String get yesCancel => 'Sí, cancel·la';

  @override
  String get failedToCancelRecording => 'No s\'ha pogut cancel·lar la gravació';

  @override
  String get failedToLoadSeriesRecordings =>
      'No s\'han pogut carregar els enregistraments de la sèrie';

  @override
  String get noSeriesRecordings => 'No hi ha enregistraments de sèrie';

  @override
  String get cancelSeriesRecording => 'Cancel·la la gravació de la sèrie';

  @override
  String get cancelSeriesRecordingQuestion =>
      'Cancel·lar la gravació de la sèrie?';

  @override
  String stopRecordingName(String name) {
    return 'Voleu deixar de gravar \"$name\"?';
  }

  @override
  String get failedToCancelSeriesRecording =>
      'No s\'ha pogut cancel·lar la gravació de la sèrie';

  @override
  String get searchThisLibrary => 'Cerca en aquesta biblioteca...';

  @override
  String get searchEllipsis => 'Cerca...';

  @override
  String noResultsForQuery(String query) {
    return 'No hi ha resultats per a \"$query\"';
  }

  @override
  String searchFailedError(String error) {
    return 'La cerca ha fallat: $error';
  }

  @override
  String searchStillSearching(String sources) {
    return 'Encara s\'està cercant a $sources';
  }

  @override
  String get seerr => 'Seerr';

  @override
  String get seerrAccountType => 'Tipus de compte de Seerr';

  @override
  String get jellyfinAccount => 'Jellyfin';

  @override
  String get localAccount => 'Local';

  @override
  String get savedMedia => 'Baixades';

  @override
  String get tvShows => 'Sèries';

  @override
  String get music => 'Música';

  @override
  String get musicAlbums => 'Àlbums de música';

  @override
  String get noMediaInFilter =>
      'No hi ha contingut multimèdia en aquest filtre';

  @override
  String get noDownloadedMediaYet => 'Encara no s\'ha baixat cap mitjà';

  @override
  String get browseLibrary => 'Explora la biblioteca';

  @override
  String get deleteDownload => 'Suprimeix la baixada';

  @override
  String removeItemAndFiles(String name) {
    return 'Vols suprimir \"$name\" i els seus fitxers?';
  }

  @override
  String tracksCount(int count) {
    return '$count pistes';
  }

  @override
  String get album => 'Àlbum';

  @override
  String get playAlbum => 'Reprodueix l\'àlbum';

  @override
  String failedToLoadAlbum(String error) {
    return 'No s\'ha pogut carregar l\'àlbum: $error';
  }

  @override
  String noDownloadedTracksForAlbum(String name) {
    return 'No s\'han trobat cançons baixades per a $name.';
  }

  @override
  String get season => 'Temporada';

  @override
  String get errorLoadingEpisodes =>
      'S\'ha produït un error en carregar els episodis';

  @override
  String get noDownloadedEpisodes => 'No s\'ha baixat cap episodi';

  @override
  String get deleteEpisode => 'Suprimeix l\'episodi';

  @override
  String removeName(String name) {
    return 'Eliminar \"$name\"?';
  }

  @override
  String durationMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String seasonEpisodeLabel(int season, int episode) {
    return 'T$season:E$episode';
  }

  @override
  String seasonEpisodeRangeLabel(int season, int first, int last) {
    return 'S$season E$first-$last';
  }

  @override
  String episodeNumber(int number) {
    return 'Episodi $number';
  }

  @override
  String episodeRangeLabel(int first, int last) {
    return 'Episodis $first-$last';
  }

  @override
  String get seriesNotFound => 'No s\'ha trobat la sèrie';

  @override
  String get errorLoadingSeries =>
      'S\'ha produït un error en carregar la sèrie';

  @override
  String get downloadedEpisodes => 'Episodis baixats';

  @override
  String seasonNumber(int number) {
    return 'Temporada $number';
  }

  @override
  String seasonChip(int number) {
    return 'T$number';
  }

  @override
  String get specials => 'Especials';

  @override
  String get deleteSeason => 'Suprimeix la temporada';

  @override
  String deleteAllEpisodesInSeason(String season) {
    return 'Vols suprimir tots els episodis baixats a $season?';
  }

  @override
  String episodeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count episodis',
      one: '1 episodi',
    );
    return '$_temp0';
  }

  @override
  String get storageManagement => 'Gestió d\'emmagatzematge';

  @override
  String get storageBreakdown => 'Avaria de l\'emmagatzematge';

  @override
  String get downloadedItems => 'Elements baixats';

  @override
  String get activeDownloads => 'Baixades actives';

  @override
  String savedMediaCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elements',
      one: '1 element',
    );
    return '$_temp0';
  }

  @override
  String savedMediaOfLimit(String used, String limit) {
    return '$used de $limit';
  }

  @override
  String get savedMediaSelectItems => 'Selecciona elements';

  @override
  String get savedMediaNoDownloads => 'Encara no hi ha res desat';

  @override
  String get savedMediaNoDownloadsDetail =>
      'Les baixades que iniciïs apareixen aquí i es reprodueixen sense connexió.';

  @override
  String get savedMediaNoActiveDownloads => 'Ara mateix no s\'està baixant res';

  @override
  String get savedMediaNoResults => 'Cap baixada coincideix amb aquesta cerca';

  @override
  String get savedMediaPlayFromStart => 'Reprodueix des del principi';

  @override
  String get savedMediaGoToDetails => 'Ves als detalls';

  @override
  String get savedMediaDeleteDownload => 'Suprimeix la baixada';

  @override
  String savedMediaDeleteSeason(String season) {
    return 'Suprimeix $season';
  }

  @override
  String savedMediaDeleteEpisodes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Suprimeix $count episodis',
      one: 'Suprimeix 1 episodi',
    );
    return '$_temp0';
  }

  @override
  String get savedMediaOpenShow => 'Obre la sèrie';

  @override
  String get savedMediaPlayNextUnwatched => 'Reprodueix el següent no vist';

  @override
  String get savedMediaRead => 'Llegeix';

  @override
  String get savedMediaCancelDownload => 'Cancel·la la baixada';

  @override
  String get sortBySize => 'Mida';

  @override
  String get sortByName => 'Nom';

  @override
  String get sortByDateAdded => 'Data d\'afegiment';

  @override
  String get storageLimit => 'Límit d\'emmagatzematge';

  @override
  String get noLimit => 'Sense límit';

  @override
  String get deleteAllDownloads => 'Suprimeix totes les baixades';

  @override
  String get deleteAllDownloadsWarning =>
      'Això eliminarà tots els fitxers multimèdia baixats i no es pot desfer.';

  @override
  String get deleteAll => 'Suprimeix-ho tot';

  @override
  String get deleteSelected => 'Suprimeix el seleccionat';

  @override
  String deleteSelectedCount(int count) {
    return 'Vols suprimir $count els elements baixats?';
  }

  @override
  String get musicAndAudiobooks => 'Música i audiollibres';

  @override
  String get images => 'Imatges';

  @override
  String get database => 'Base de dades';

  @override
  String ofStorageLimit(String limit) {
    return 'del límit de $limit';
  }

  @override
  String get settings => 'Configuració';

  @override
  String get settingsSearchHint => 'Configuració de cerca';

  @override
  String get authentication => 'Autenticació';

  @override
  String get autoLoginServerManagement =>
      'Inici de sessió automàtic, gestió del servidor';

  @override
  String get pinCode => 'Codi PIN';

  @override
  String get setUpPinCodeProtection => 'Configura la protecció del codi PIN';

  @override
  String get parentalControls => 'Controls parentals';

  @override
  String get contentRatingRestrictions =>
      'Restriccions de classificació del contingut';

  @override
  String get bitRateResolutionBehavior => 'Bitrate, resolució, comportament';

  @override
  String get languageSizeAppearance => 'Llengua, mida, aparença';

  @override
  String get qualityStorage => 'Qualitat, emmagatzematge';

  @override
  String get mediaRequestIntegration => 'Integració de sol·licituds de mitjans';

  @override
  String get switchServer => 'Canvia de servidor';

  @override
  String get signOut => 'Tanca la sessió';

  @override
  String get versionLicenses => 'Versió, llicències';

  @override
  String get account => 'Compte';

  @override
  String get signInAndSecurity => 'Inici de sessió i seguretat';

  @override
  String get administration => 'Administració';

  @override
  String get serverSettingsUsersLibraries =>
      'Configuració del servidor, usuaris, biblioteques';

  @override
  String get customization => 'Personalització';

  @override
  String get themeAndLayout => 'Tema i maquetació';

  @override
  String get videoAndSubtitles => 'Vídeo i subtítols';

  @override
  String get pluginAndRequests => 'Connector i peticions';

  @override
  String get customizeAccountPlaybackInterface =>
      'Personalitza el comportament del compte, la reproducció i la interfície';

  @override
  String optionsCount(int count) {
    return '$count opcions';
  }

  @override
  String get themeAndAppearance => 'Tema i aparença';

  @override
  String get focusBorderColor => 'Color de la vora del focus';

  @override
  String get focusColorThemeDefault => 'Predeterminat del tema';

  @override
  String get watchedIndicators => 'Indicadors de contingut vist';

  @override
  String get showPosterLabels => 'Etiquetes dels pòsters';

  @override
  String get showPosterLabelsSubtitle =>
      'Mostra les etiquetes als pòsters, com ara 4K o HDR.';

  @override
  String get always => 'Sempre';

  @override
  String get mixedRowsOnly => 'Només files mixtes';

  @override
  String get hideUnwatched => 'Amaga sense veure';

  @override
  String get episodesOnly => 'Només episodis';

  @override
  String get never => 'Mai';

  @override
  String get focusExpansionAnimation => 'Animació d\'expansió del focus';

  @override
  String get desktopUiScale => 'Escala d\'interfície d\'usuari d\'escriptori';

  @override
  String get scaleFocusedCards =>
      'Escala targetes i fitxes enfocades o posades';

  @override
  String get seriesThumbnails => 'Miniatures de la sèrie';

  @override
  String get seriesThumbnailsDescription =>
      'Per a les sèries, utilitza l\'obra artística principal de la sèrie en lloc de la miniatura de l\'episodi.';

  @override
  String get homeRowInfoOverlay =>
      'Superposició d\'informació de la fila inicial';

  @override
  String get showTitleMetadataOnHomeRows =>
      'Mostra el títol i les metadades quan navegueu per les files d\'inici';

  @override
  String get clockDisplay => 'Visualització del rellotge';

  @override
  String get inMenus => 'En Menús';

  @override
  String get inVideo => 'En vídeo';

  @override
  String get seasonalEffects => 'Efectes estacionals';

  @override
  String get seasonalEffectsDescription =>
      'Efectes visuals i decoracions de temporada';

  @override
  String get loadingAnimation => 'Animació de càrrega';

  @override
  String get loadingAnimationDescription =>
      'Personalitza les animacions de càrrega que utilitza Moonfin';

  @override
  String get loadingAnimationConfiguration =>
      'Configuració de l\'animació de càrrega';

  @override
  String get loadingAnimationImage => 'Imatge';

  @override
  String get loadingAnimationImageMoonfinLogo => 'Logotip de Moonfin';

  @override
  String get loadingAnimationImageSpinner => 'Roda de càrrega';

  @override
  String get loadingAnimationImageRunner => 'Corredor';

  @override
  String get loadingAnimationImageMoonPhases => 'Fases lunars';

  @override
  String get loadingAnimationImageMoonfinPhases => 'Fases de Moonfin';

  @override
  String get loadingAnimationImageNeonfinPhases => 'Fases de Neonfin';

  @override
  String get loadingAnimationSize => 'Mida de l\'animació';

  @override
  String get loadingAnimationSizeThumbnail => 'Miniatura';

  @override
  String get loadingAnimationSizeSmall => 'Petit';

  @override
  String get loadingAnimationSizeMedium => 'Mitjana';

  @override
  String get loadingAnimationSizeLarge => 'Gran';

  @override
  String get loadingAnimationPosition => 'Posició de l\'animació';

  @override
  String get loadingAnimationPositionTopLeft => 'Superior esquerra';

  @override
  String get loadingAnimationPositionTopCenter => 'Superior centre';

  @override
  String get loadingAnimationPositionTopRight => 'Superior dreta';

  @override
  String get loadingAnimationPositionMiddleLeft => 'Centre esquerra';

  @override
  String get loadingAnimationPositionMiddle => 'Al mig';

  @override
  String get loadingAnimationPositionMiddleRight => 'Centre dreta';

  @override
  String get loadingAnimationPositionBottomLeft => 'Inferior esquerra';

  @override
  String get loadingAnimationPositionBottomCenter => 'Inferior centre';

  @override
  String get loadingAnimationPositionBottomRight => 'Inferior dreta';

  @override
  String get loadingAnimationPositionBouncing => 'Oscil·lant';

  @override
  String get loadingAnimationSpeed => 'Velocitat de l\'animació';

  @override
  String get loadingAnimationSpeedSlow => 'Lenta';

  @override
  String get loadingAnimationSpeedModerate => 'Moderada';

  @override
  String get loadingAnimationSpeedFast => 'Ràpida';

  @override
  String get loadingAnimationSpeedUltra => 'Ultra';

  @override
  String get showLoadingAnimationText => 'Mostra el text';

  @override
  String get loadingAnimationPreview => 'Vista prèvia';

  @override
  String get snow => 'Neu';

  @override
  String get fireworks => 'Focs artificials';

  @override
  String get confetti => 'Confeti';

  @override
  String get fallingLeaves => 'Fulles que cauen';

  @override
  String get seasonalChristmas => 'Nadal';

  @override
  String get seasonalPetals => 'Pètals de primavera';

  @override
  String get seasonalFireflies => 'Cuques de llum';

  @override
  String get seasonalHalloween => 'Halloween';

  @override
  String get seasonalDensity => 'Densitat';

  @override
  String get seasonalDensityLight => 'Lleuger';

  @override
  String get seasonalDensityNormal => 'Normal';

  @override
  String get seasonalDensityHeavy => 'Intens';

  @override
  String get seasonalFollower => 'Seguidor del focus';

  @override
  String get seasonalFollowerDescription =>
      'Una peça festiva, com la planxeta de Halloween, segueix el que selecciones a l\'inici';

  @override
  String get seasonalFollowerPointerDescription =>
      'Una peça festiva, com la planxeta de Halloween, substitueix el punter del ratolí a l\'inici';

  @override
  String get seasonalRow => 'Fila de temporada';

  @override
  String get seasonalRowDescription =>
      'Mostra una fila de pel·lícules de festivitats de la teva biblioteca, amb suggeriments de Seerr quan n\'hi hagi.';

  @override
  String get seasonalRowSubtitle => 'De temporada';

  @override
  String get seasonalRowCountry => 'País';

  @override
  String get seasonalRowCountryAuto => 'Automàtic';

  @override
  String get countryUnitedStates => 'Estats Units';

  @override
  String get countryCanada => 'Canada';

  @override
  String get seasonalRowCountryOther => 'Altres';

  @override
  String get seasonalRowHolidays => 'Festivitats';

  @override
  String get seasonalRowHolidaysHint =>
      'Desmarca una festivitat per amagar-ne la fila.';

  @override
  String get seasonalRowAllYear => 'Mostra tot l\'any';

  @override
  String get seasonalRowAllYearDescription =>
      'Mostra una fila de festes també fora de les dates festives, amb una festa marcada diferent cada dia.';

  @override
  String get holidayNewYear => 'Any nou';

  @override
  String get holidayValentines => 'Sant Valentí';

  @override
  String get holidayEaster => 'Pasqua';

  @override
  String get holidayPride => 'Orgull';

  @override
  String get holidayHalloween => 'Halloween';

  @override
  String get holidayThanksgiving => 'Acció de Gràcies';

  @override
  String get holidayChristmas => 'Pel·lícules de Nadal';

  @override
  String get holidayLunarNewYear => 'Any Nou Lunar';

  @override
  String get holidayDiwali => 'Diwali';

  @override
  String get themeMusic => 'Tema Música';

  @override
  String get playThemeMusicOnDetailPages =>
      'Reprodueix música temàtica a les pàgines de detalls';

  @override
  String get themeMusicVolume => 'Tema Música Volum';

  @override
  String percentValue(int value) {
    return '$value%';
  }

  @override
  String get themeMusicOnHomeRows => 'Música temàtica a Home Rows';

  @override
  String get playWhenBrowsingHomeScreen =>
      'Reprodueix quan navegues per la pantalla d\'inici';

  @override
  String get loopThemeMusic => 'Música del tema en bucle';

  @override
  String get loopThemeMusicSubtitle =>
      'Repeteix la pista en comptes de reproduir-la un sol cop';

  @override
  String get detailsBackgroundBlur => 'Desenfocament del fons';

  @override
  String get detailsBackgroundOpacity => 'Opacitat del fons';

  @override
  String pixelValue(int value) {
    return '${value}px';
  }

  @override
  String get browsingBackgroundBlur => 'Desenfocament de fons de navegació';

  @override
  String get maxStreamingBitrate => 'Taxa de bits de transmissió màxima';

  @override
  String get maxResolution => 'Resolució màxima';

  @override
  String get playerZoomMode => 'Mode de zoom del reproductor';

  @override
  String get settingsScrollWheelAction => 'Rodeta del ratolí';

  @override
  String get settingsScrollWheelActionDescription =>
      'Escolliu què fa la rodeta del ratolí durant la reproducció del vídeo.';

  @override
  String get scrollWheelActionOff => 'Desactivat';

  @override
  String get scrollWheelActionSeek => 'Salta (endavant / enrere)';

  @override
  String get scrollWheelActionVolume => 'Volum';

  @override
  String get playerTooltipVolume => 'Volum';

  @override
  String get fit => 'Ajustar';

  @override
  String get autoCrop => 'Ampliar per omplir';

  @override
  String get cropBlackBars => 'Retalla les bandes negres';

  @override
  String get settingsCropBlackBarsDescription =>
      'Detecta les bandes negres codificades quan comença la reproducció, retalla-les i omple la pantalla. Torna-les a retallar des del botó de zoom del reproductor.';

  @override
  String get cropBlackBarsRecropInterval => 'Interval per tornar a retallar';

  @override
  String get cropBlackBarsOnce => 'Un cop a l\'inici';

  @override
  String get cropBlackBarsEverySecond => 'Cada segon';

  @override
  String get settingsCropBlackBarsIntervalDescription =>
      'Segueix els canvis de relació d\'aspecte durant la reproducció.';

  @override
  String get playerRecroppingBlackBars =>
      'S\'estan tornant a retallar les bandes negres';

  @override
  String get playerBlackBarsCropped => 'S\'han retallat les bandes negres';

  @override
  String get playerNoBlackBarsFound => 'No s\'han trobat bandes negres';

  @override
  String get playerBlackBarsNotDetected =>
      'No s\'han pogut detectar les bandes negres. Torna-ho a provar en una escena més lluminosa';

  @override
  String get stretch => 'Estirar';

  @override
  String get refreshRateSwitching => 'Canvi de freqüència d\'actualització';

  @override
  String get disabled => 'Desactivat';

  @override
  String get manual => 'Manual';

  @override
  String get autoDetect => 'Detecció automàtica';

  @override
  String get scaleOnTv => 'Escala a la televisió';

  @override
  String get scaleOnDevice => 'Escala al dispositiu';

  @override
  String get trickPlay => 'Previsualització';

  @override
  String get showPreviewThumbnailsWhenSeeking =>
      'Mostra les miniatures de previsualització quan cerques';

  @override
  String get trickplayDisplayStyleSingle => 'Miniatura única';

  @override
  String get trickplayDisplayStyleStrip => 'Tira de fotogrames';

  @override
  String get trickplayModeFull => 'Pantalla completa';

  @override
  String get trickplaySettingsPreviewHint =>
      'Arrossega el control lliscant per previsualitzar la cerca';

  @override
  String get trickplayPreviewScale => 'Mida de les previsualitzacions';

  @override
  String get trickplayVerticalOffset =>
      'Distància respecte a la barra de cerca';

  @override
  String get trickplayFollowScrubPosition => 'Segueix la posició de cerca';

  @override
  String get trickplayFollowScrubPositionSubtitle =>
      'La previsualització es desplaça al llarg de la barra de cerca mentre cerques, en lloc de mantenir-se centrada';

  @override
  String get trickplayPauseWhileScrubbing => 'Pausa mentre es cerca';

  @override
  String get trickplayPauseWhileScrubbingSubtitle =>
      'La reproducció es posa en pausa mentre cerques i es reprèn quan prems reproduir. Desactiva-ho per continuar reproduint i saltar directament al punt nou';

  @override
  String get showDescriptionOnPause => 'Mostra la descripció a Pausa';

  @override
  String get dimVideoShowOverview =>
      'Atenua el vídeo i mostra el text general mentre estàs en pausa';

  @override
  String get showChapterMarkers => 'Marques de capítol';

  @override
  String get showChapterMarkersDescription =>
      'Marca on comença cada capítol a la barra de progrés';

  @override
  String get osdLockButton => 'Botó de bloqueig OSD';

  @override
  String get osdLockButtonDescription =>
      'Mostra un botó de bloqueig que bloqueja l\'entrada tàctil fins que estigui premut durant molt de temps';

  @override
  String get playerSwipeGestures => 'Desplaçaments de volum i brillantor';

  @override
  String get playerSwipeGesturesDescription =>
      'Desplaça el controlador cap amunt o cap avall per canviar la brillantor a l\'esquerra i el volum a la dreta';

  @override
  String get playerSwipeSeek => 'Llisca per avançar o retrocedir';

  @override
  String get playerSwipeSeekDescription =>
      'Llisca cap a l\'esquerra o cap a la dreta al reproductor per retrocedir o avançar mentre els controls estan amagats';

  @override
  String get invertGestureIndicators => 'Inverteix els indicadors de gestos';

  @override
  String get invertGestureIndicatorsDescription =>
      'Col·loca els indicadors visuals de brillantor i volum al mateix costat de la pantalla que el lliscament o al costat oposat';

  @override
  String get gestureIndicatorSame => 'Mateix costat';

  @override
  String get gestureIndicatorInverted => 'Costat oposat';

  @override
  String get osdButtons => 'Botons del reproductor';

  @override
  String get osdButtonsDescription => 'Tria quins botons mostra el reproductor';

  @override
  String get osdButtonsSectionDescription =>
      'Els controls de reproducció sempre es mostren. Tot el que hi ha a continuació depèn de tu, i cada tipus de dispositiu manté la seva pròpia llista.';

  @override
  String get detailButtons => 'Botons d\'acció';

  @override
  String get detailButtonsDescription =>
      'Tria quins botons mostra la pantalla de detalls';

  @override
  String get detailButtonsSectionDescription =>
      'El boto de reproduir sempre és el primer i els botons bloquejats sempre es mostren. La resta depèn de tu, i cada tipus de dispositiu manté la seva pròpia llista.';

  @override
  String get actionButtonsOnScreen => 'Botons d\'acció a la pantalla';

  @override
  String get actionButtonsOnScreenDescription =>
      'Personalitza quants botons d\'acció apareixen abans de plegar-se al menú Més accions.';

  @override
  String get actionButtonsOnScreenCappedDescription =>
      'Stage mostra com a màxim 5 botons, Quick Look 6 i Frost 5 o 6 segons la pantalla. La resta són a «Més».';

  @override
  String get actionButtonsOnScreenAuto => 'Auto (predeterminat del tema)';

  @override
  String get actionButtonsOnScreenPlayOnly => '1 (només Reprodueix)';

  @override
  String get actionButtonsOnScreenAll => 'Tots (desplaçament horitzontal)';

  @override
  String get detailMetadata => 'Fila de metadades';

  @override
  String get detailMetadataDescription =>
      'Tria i reordena quines metadades mostra la pantalla de detalls';

  @override
  String get detailMetadataSectionDescription =>
      'Activa o desactiva els elements de metadades i organitza l\'ordre en què apareixen a la pantalla de detalls. Cada tipus de dispositiu manté la seva pròpia llista.';

  @override
  String get detailMetadataYear => 'Any de llançament';

  @override
  String get detailMetadataParentalRating => 'Classificació per edats';

  @override
  String get detailMetadataRuntimeAndSeasons => 'Durada i temporades';

  @override
  String get detailMetadataStatus => 'Estat de la sèrie';

  @override
  String get detailMetadataStatusSubtitle =>
      'Mostra si la sèrie continua, ha acabat o torna';

  @override
  String get detailMetadataGenres => 'Gèneres';

  @override
  String get detailMetadataSeerrAvailability => 'Disponibilitat a Seerr';

  @override
  String get detailMetadataSeerrAvailabilitySubtitle =>
      'Mostra l\'estat de la sol·licitud i la disponibilitat dels mitjans segons Seerr';

  @override
  String get detailMetadataUpcomingEpisodeDate => 'Pròxims episodis';

  @override
  String get detailMetadataUpcomingEpisodeDateSubtitle =>
      'Fa servir Sonarr i TMDB per mostrar les pròximes dates d\'estrena';

  @override
  String get detailSections => 'Seccions';

  @override
  String get detailSectionsDescription =>
      'Tria quines parts de la pantalla de detalls es mostren';

  @override
  String get detailSectionsScreenDescription =>
      'Només es mostren les seccions que pot mostrar l\'estil actual de la pantalla de detalls. Si n\'amagues una, s\'amaga en tots els estils que la tenen.';

  @override
  String get detailSectionGroupHeader => 'Capçalera';

  @override
  String get detailSectionGroupSections => 'Seccions';

  @override
  String get detailSectionGroupPerson => 'Pàgines de persones';

  @override
  String get detailSectionGroupCollection => 'Pàgines de col·leccions';

  @override
  String get detailSectionGroupOther => 'Altres';

  @override
  String get detailSectionLogo => 'Logotip';

  @override
  String get detailSectionLogoSubtitle =>
      'Mostra el títol com a text quan està desactivat';

  @override
  String get detailSectionTagline => 'Eslogan';

  @override
  String get detailSectionPoster => 'Pòster';

  @override
  String get detailSectionVersionBadge => 'Insígnia de versió';

  @override
  String get detailSectionUpNext => 'Següent';

  @override
  String get detailSectionLyrics => 'Lletres';

  @override
  String get detailSectionCast => 'Repartiment';

  @override
  String get detailSectionCastSubtitle => 'També a les pàgines de col·leccions';

  @override
  String get detailSectionCrew => 'Direcció i guió';

  @override
  String get detailSectionStudios => 'Estudis';

  @override
  String get detailSectionChapters => 'Capítols';

  @override
  String get detailSectionExtras => 'Extres';

  @override
  String get detailSectionCollections => 'Col·leccions';

  @override
  String get detailSectionMoreLikeThis => 'Més així';

  @override
  String get detailSectionMoreLikeThisSubtitle =>
      'També àlbums i artistes similars';

  @override
  String get detailSectionMoreEpisodes => 'Més episodis';

  @override
  String get detailSectionMoreEpisodesSubtitle => 'A les pàgines d\'episodis';

  @override
  String get detailSectionMediaInfo => 'Informació multimèdia';

  @override
  String get detailSectionMediaInfoSubtitle =>
      'Fitxer, fluxos i comprovació de reproducció nativa';

  @override
  String get detailSectionSeerrGenresTags => 'Gèneres i etiquetes';

  @override
  String get detailSectionSeerrStats => 'Estadístiques';

  @override
  String get detailSectionSeerrStreaming => 'Serveis de streaming';

  @override
  String get seerrStreamingOn => 'Disponible a';

  @override
  String get detailSectionSeerrRecommendations => 'Recomanacions';

  @override
  String get detailSectionSeerrSimilar => 'Títols similars';

  @override
  String get detailSectionSeerrCollection => 'Bàner de la col·lecció';

  @override
  String get detailSectionSeerrPersonAppearances => 'Aparicions';

  @override
  String get detailSectionSeerrPersonCrew => 'Crèdits d\'equip tècnic';

  @override
  String get detailSectionPersonPagesSubtitle => 'A les pàgines de persones';

  @override
  String get detailSectionBiography => 'Biografia';

  @override
  String get detailSectionBirthplace => 'Lloc de naixement';

  @override
  String get detailSectionPersonLinks => 'Enllaços';

  @override
  String get detailSectionPersonLinksSubtitle => 'IMDb, TMDB i xarxes socials';

  @override
  String get detailSectionMinimalistFallbackSubtitle =>
      'Es mostra a les pàgines que Minimalista deixa a Spotlight';

  @override
  String get detailSectionGuestAppearances => 'Aparicions de convidats';

  @override
  String get detailSectionMusicVideos => 'Vídeos musicals';

  @override
  String get detailSectionPlaylistOrder => 'Ordre de la llista de reproducció';

  @override
  String get detailSectionBookGenres => 'Gèneres de llibres';

  @override
  String get detailSectionPhotoExif => 'Detalls de la foto';

  @override
  String upcomingEpisodeNext(String date, int season, int episode) {
    return 'Següent: $date (T$season:E$episode)';
  }

  @override
  String get upcomingEpisodeToday => 'Avui';

  @override
  String get upcomingEpisodeTomorrow => 'Demà';

  @override
  String get radarrCalendarRow => 'Properes pel·lícules (Radarr)';

  @override
  String get sonarrCalendarRow => 'Properes sèries (Sonarr)';

  @override
  String get mergedCalendarRow => 'Properes estrenes';

  @override
  String get arrCalendarsRowSubtitle => 'Calendaris de Radarr i Sonarr';

  @override
  String get radarrCalendarRowSubtitle => 'Calendari de Radarr';

  @override
  String get sonarrCalendarRowSubtitle => 'Calendari de Sonarr';

  @override
  String calendarReleaseIn(int days, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'D\'aquí a $days dies',
      one: 'Demà',
      zero: 'Avui',
    );
    return '$_temp0 ($date)';
  }

  @override
  String get calendarReleaseCinema => 'Cinema';

  @override
  String get calendarReleaseDigital => 'Digital';

  @override
  String get calendarReleasePhysical => 'Format físic';

  @override
  String get upcomingCalendars => 'Calendaris de properes estrenes';

  @override
  String get upcomingCalendarsDescription =>
      'Tria què mostren les files de Radarr i Sonarr.';

  @override
  String get radarrCalendarShowCinema =>
      'Mostra les properes estrenes al cinema';

  @override
  String get radarrCalendarShowDigital =>
      'Mostra les properes estrenes digitals';

  @override
  String get radarrCalendarShowPhysical =>
      'Mostra les properes estrenes en format físic';

  @override
  String get calendarShowReleaseDate =>
      'Mostra la data d\'estrena a la pantalla d\'inici';

  @override
  String get radarrCalendarHideDownloaded =>
      'Amaga les pel·lícules que ja són al servidor';

  @override
  String get sonarrCalendarShowEpisodeInfo =>
      'Mostra la informació de l\'episodi';

  @override
  String get sonarrCalendarHideDownloaded =>
      'Amaga els episodis que ja són al servidor';

  @override
  String get mergeRadarrSonarrCalendars =>
      'Combina els calendaris de Sonarr i Radarr';

  @override
  String get moveUp => 'Pujar';

  @override
  String get moveDown => 'Baixar';

  @override
  String get buttonOrderHint =>
      'Utilitza les fletxes per canviar l\'ordre. Amb el comandament a distància, mou cap a l\'esquerra i cap a la dreta el botó ressaltat. Apagar-ne un el fa caure per sota de la resta.';

  @override
  String get buttonShownInSyncPlayGroup =>
      'Només es mostra quan ets en una Watch Party';

  @override
  String get orientationLock => 'Bloqueig d\'orientació';

  @override
  String get fullscreen => 'Pantalla completa';

  @override
  String get audioBehavior => 'Comportament d\'àudio';

  @override
  String get downmixToStereo => 'Downmix a estèreo';

  @override
  String get defaultAudioLanguage => 'Idioma d\'àudio per defecte';

  @override
  String get fallbackAudioLanguage => 'Idioma d\'àudio alternatiu';

  @override
  String get preferDefaultAudioTrack =>
      'Prefereix la pista d\'àudio predeterminada';

  @override
  String get preferFileDefaultAudioTrackDescription =>
      'Tria la pista que el fitxer marca com a predeterminada abans de fer coincidir els idiomes.';

  @override
  String get preferAudioDescription =>
      'Prefereix les pistes d\'audiodescripció';

  @override
  String get preferAudioDescriptionDescription =>
      'Prefereix les pistes d\'audiodescripció en comptes de les normals.';

  @override
  String get autoServerDefault => 'Automàtic (Servidor per defecte)';

  @override
  String get english => 'Anglès';

  @override
  String get spanish => 'espanyol';

  @override
  String get french => 'francès';

  @override
  String get german => 'alemany';

  @override
  String get italian => 'italià';

  @override
  String get portuguese => 'portuguès';

  @override
  String get japanese => 'japonès';

  @override
  String get korean => 'coreà';

  @override
  String get chinese => 'xinès';

  @override
  String get russian => 'rus';

  @override
  String get arabic => 'àrab';

  @override
  String get hindi => 'hindi';

  @override
  String get dutch => 'holandès';

  @override
  String get swedish => 'suec';

  @override
  String get norwegian => 'noruec';

  @override
  String get danish => 'danès';

  @override
  String get finnish => 'finès';

  @override
  String get polish => 'polonès';

  @override
  String get ac3Passthrough => 'Passthrough AC3';

  @override
  String get dtsPassthrough => 'Passthrough DTS';

  @override
  String get trueHdSupport => 'Suport TrueHD';

  @override
  String get enableDtsPassthrough =>
      'Bitstream DTS d\'àudio només a AVR; requereix suport de receptor i pista font DTS';

  @override
  String get settingsAudioFallbackCodec => 'Còdec de reserva d\'àudio';

  @override
  String get settingsAudioFallbackCodecDescription =>
      'Tria el format de destinació per transcodificar l\'àudio multicanal quan el flux d\'origen no es pot reproduir de manera nativa ni transmetre directament.';

  @override
  String get transcodeAudioCodecs => 'Còdecs d\'àudio a transcodificar';

  @override
  String get transcodeAudioCodecsDescription =>
      'El servidor converteix l\'àudio en aquests formats en lloc d\'enviar-lo tal com és.';

  @override
  String get settingsAudioFallbackCodecAuto =>
      'Detecció automàtica\n(Recomanat)';

  @override
  String get settingsAudioFallbackCodecAac => 'AAC\n(Predeterminat)';

  @override
  String get settingsAudioFallbackCodecAc3 => 'AC3\n(Dolby Digital)';

  @override
  String get settingsAudioFallbackCodecEac3 => 'EAC3\n(Dolby Digital Plus)';

  @override
  String get settingsAudioFallbackCodecMp3 => 'MP3\n(Només estèreo)';

  @override
  String get settingsAudioFallbackCodecOpus => 'Opus\n(Eficient)';

  @override
  String get settingsAudioFallbackCodecFlac => 'FLAC\n(Sense perdua)';

  @override
  String get settingsMaxAudioChannels => 'Màxim de canals d\'àudio';

  @override
  String get settingsMaxAudioChannelsDescription =>
      'Configura el nombre màxim de canals de la teva configuració d’àudio. Els fluxos multicanal que superin aquest límit es reduiran a una versió mesclada o es transcodificaran.';

  @override
  String get settingsMaxAudioChannelsAuto =>
      'Detecció automàtica\n(Predeterminat del maquinari)';

  @override
  String get settingsMaxAudioChannelsMono => '1.0 Mono';

  @override
  String get settingsMaxAudioChannelsStereo => '2.0 Estèreo';

  @override
  String get settingsMaxAudioChannels3_0 => '3.0 / 2.1 Surround';

  @override
  String get settingsMaxAudioChannels4_0 => '4.0 / 3.1 Quadrafònic';

  @override
  String get settingsMaxAudioChannels5_0 => '5.0 / 4.1 Surround';

  @override
  String get settingsMaxAudioChannels5_1 => '5.1 Surround';

  @override
  String get settingsMaxAudioChannels6_1 => '6.1 Surround';

  @override
  String get settingsMaxAudioChannels7_1 => '7.1 Envoltant';

  @override
  String get settingsAudioPassthroughAdvanced => 'Passthrough (avançat)';

  @override
  String get settingsAudioCodecPassthrough => 'Passthrough del còdec';

  @override
  String get settingsAudioCodecPassthroughDescription =>
      'Activa només els formats que admet el teu AVR o HDMI.';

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
      'Com el so envoltant comprimit arriba al teu televisor o receptor.';

  @override
  String get settingsAudioDelayDecoded => 'Retard d\'àudio (descodificat)';

  @override
  String get settingsAudioDelayDecodedDescription =>
      'S\'aplica a tots els vídeos quan aquest dispositiu descodifica l\'àudio. Un valor negatiu reprodueix el so abans.';

  @override
  String get settingsAudioDelayPassthrough => 'Retard d\'àudio (passthrough)';

  @override
  String get settingsAudioDelayPassthroughDescription =>
      'S\'aplica a tots els vídeos quan l\'àudio es transmet en passthrough al teu televisor o receptor. Un valor negatiu reprodueix el so abans.';

  @override
  String get settingsAudioPassthroughModeDisabled =>
      'Deshabilitat (descodifica sempre en aquest dispositiu)';

  @override
  String get settingsAudioPassthroughModeAuto =>
      'Automàtic (detecta el suport de dispositius)';

  @override
  String get settingsAudioPassthroughModeManual =>
      'Manual (trieu els formats a continuació)';

  @override
  String get settingsAudioPassthroughSystemNote =>
      'El teu dispositiu Apple decideix pel seu compte quin àudio arriba intacte al teu receptor. DTS i TrueHD sempre es descodifiquen primer al dispositiu.';

  @override
  String get settingsAudioPassthroughOutput => 'Sortida del passthrough';

  @override
  String get settingsAudioPassthroughOutputDescription =>
      'Qui empaqueta els fluxos de bits per a l\'enllaç HDMI. Prova l\'empaquetador de l\'aplicació si el passthrough no té so o falla en aquest dispositiu.';

  @override
  String get settingsAudioPassthroughOutputPlatform =>
      'Automàtic, empaquetador del sistema (AudioTrack RAW)';

  @override
  String get settingsAudioPassthroughOutputIec =>
      'Empaquetador de l\'aplicació (AudioTrack IEC)';

  @override
  String get settingsAudioPassthroughOutputIecLabel => 'Aplicació (IEC)';

  @override
  String get settingsAudioPassthroughOutputIecTrueHd =>
      'Empaquetador de l\'app només per a TrueHD';

  @override
  String get settingsAudioPassthroughOutputIecTrueHdLabel =>
      'App (només TrueHD)';

  @override
  String get settingsAudioPassthroughOutputPlatformHint =>
      'Funciona amb la majoria de televisors i receptors. Comença per aquí.';

  @override
  String get settingsAudioPassthroughOutputIecHint =>
      'Prova-ho si el passthrough no fa so o falla amb «Automàtic».';

  @override
  String get settingsAudioPassthroughOutputIecTrueHdHint =>
      'Prova-ho si el TrueHD es reprodueix sense Atmos amb «Automàtic», però els altres formats no s\'inicien amb l\'empaquetador de l\'app.';

  @override
  String get settingsAudioPassthroughFallback =>
      'Descodifica el passthrough silenciós';

  @override
  String get settingsAudioPassthroughFallbackDescription =>
      'Si la sortida no pot reproduir una pista de passthrough i queda en silenci, descodifica-la en aquest dispositiu.';

  @override
  String get settingsDownmixToStereoDescription =>
      'Mescla tot l\'àudio descodificat en dos canals (Stereo).';

  @override
  String get settingsAudioEac3IncludesAtmos =>
      'Bitstream E-AC-3, incloent Dolby Atmos (JOC).';

  @override
  String get settingsAudioDtsHdIncludesDtsX =>
      'Bitstream DTS-HD, incloent DTS:X.';

  @override
  String get settingsAudioTrueHdIncludesAtmos =>
      'Bitstream TrueHD, incloent Dolby Atmos.';

  @override
  String get settingsAudioTrueHdPassthrough => 'Passthrough TrueHD';

  @override
  String get settingsDetectedAudioCapabilities =>
      'Capacitats d\'àudio detectades';

  @override
  String get settingsDetectedAudioCapabilitiesUnavailable =>
      'Encara no hi ha cap instantània de la capacitat d\'execució disponible.';

  @override
  String get settingsAudioRouteLabel => 'Ruta';

  @override
  String get settingsAudioDecodeLabel => 'Descodificar';

  @override
  String get settingsAudioPassthroughLabel => 'Passthrough';

  @override
  String get settingsAudioHdRoute => 'Ruta d\'àudio HD';

  @override
  String get settingsAudioRouteHdmi => 'HDMI';

  @override
  String get settingsAudioRouteArc => 'ARC';

  @override
  String get settingsAudioRouteEarc => 'eARC';

  @override
  String get settingsAudioRouteBluetooth => 'Bluetooth';

  @override
  String get settingsAudioRouteSpeaker => 'Altaveu';

  @override
  String get settingsAudioRouteHeadphones => 'Auriculars';

  @override
  String settingsAudioPcmChannels(int count) {
    return '$count can. PCM';
  }

  @override
  String get nightMode => 'Mode nocturn';

  @override
  String get compressDynamicRange => 'Comprimir el rang dinàmic';

  @override
  String get advancedMpv => 'mpv avançat';

  @override
  String get enableCustomMpvConf => 'Activa mpv.conf personalitzat';

  @override
  String get applyMpvConfBeforePlayback =>
      'Apliqueu un mpv.conf especificat per l\'usuari abans que comenci la reproducció';

  @override
  String get unsafeAdvancedMpvOptions => 'Opcions avançades mpv no segures';

  @override
  String get unsafeMpvOptionsDescription =>
      'Permet un conjunt més ampli d\'opcions mpv. Pot trencar el comportament de reproducció.';

  @override
  String get hardwareDecoding => 'Descodificació de maquinari';

  @override
  String get hardwareDecodingSubtitle =>
      'Pot millorar el rendiment, però pot causar problemes de reproducció en alguns dispositius.';

  @override
  String get nextUpAndQueuing => 'Següent i fent cua';

  @override
  String get nextUpDisplay => 'Visualització següent';

  @override
  String get extended => 'Estesa';

  @override
  String get minimal => 'Mínim';

  @override
  String get nextUpTimeout => 'Següent temps d\'espera';

  @override
  String secondsValue(int value) {
    return '${value}s';
  }

  @override
  String get mediaQueuing => 'Cua de mitjans';

  @override
  String get autoQueueNextEpisodes =>
      'Posa en cua automàticament els propers episodis';

  @override
  String get stillWatchingPrompt => 'Encara està mirant el missatge';

  @override
  String afterEpisodesAndHours(int episodes, double hours) {
    return 'Després dels episodis $episodes / ${hours}h';
  }

  @override
  String get resumeAndSkip => 'Reprendre i saltar';

  @override
  String get resumeRewind => 'Reprèn el rebobinat';

  @override
  String get unpauseRewind => 'Desactiva el rebobinat';

  @override
  String get fiveSeconds => '5 segons';

  @override
  String get tenSeconds => '10 segons';

  @override
  String get fifteenSeconds => '15 segons';

  @override
  String get thirtySeconds => '30 segons';

  @override
  String get skipBackLength => 'Saltar la longitud enrere';

  @override
  String get skipForwardLength => 'Saltar cap endavant';

  @override
  String get customMpvConfPath => 'Camí personalitzat mpv.conf';

  @override
  String get notSetMpvConf =>
      'No configurat. Moonfin provarà un mpv.conf predeterminat a les carpetes d\'aplicacions/dades.';

  @override
  String get selectMpvConf => 'Seleccioneu mpv.conf';

  @override
  String get pathToMpvConf => '/camí/a/mpv.conf';

  @override
  String get subtitleStyleDescription =>
      'Els paràmetres d\'estil (mida, color, desplaçament) s\'apliquen als subtítols basats en text (SRT, VTT, TTML). Els subtítols ASS/SSA utilitzen el seu propi estil incrustat tret que \"ASS/SSA Direct Play\" estigui desactivat. Els subtítols de mapes de bits (PGS, DVB, VobSub) no es poden modificar.';

  @override
  String get defaultSubtitleLanguage => 'Idioma dels subtítols per defecte';

  @override
  String get subtitleDownloadLanguages => 'Idiomes de baixada de subtítols';

  @override
  String get subtitleDownloadLanguagesDescription =>
      'Idiomes que es cerquen en baixar subtítols, fins a 5. Auto cerca un idioma triat a partir del teu idioma de subtítols predeterminat o del vídeo.';

  @override
  String get preferredSecondarySubtitleLanguage =>
      'Idioma preferit dels subtítols secundaris';

  @override
  String get secondarySubtitlesEnabledSubtitle =>
      'Mostra una segona pista de subtítols alhora. Aleshores, el menú de subtítols et demana primer si vols la pista principal o la secundària';

  @override
  String get defaultToNoSubtitles => 'Per defecte, Sense subtítols';

  @override
  String get turnOffSubtitlesByDefault =>
      'Desactiva els subtítols de manera predeterminada';

  @override
  String get subtitleSize => 'Mida del subtítol';

  @override
  String get primarySubtitleSlot => 'Pista principal';

  @override
  String get secondarySubtitleSlot => 'Pista secundària';

  @override
  String get secondarySubtitleTrack => 'Subtítols secundaris';

  @override
  String get secondaryDelayAdjustment => 'Ajust del retard secundari';

  @override
  String decreaseValue(String setting) {
    return 'Redueix $setting';
  }

  @override
  String increaseValue(String setting) {
    return 'Augmenta $setting';
  }

  @override
  String get textFillColor => 'Color de farciment de text';

  @override
  String get backgroundColor => 'Color de fons';

  @override
  String get textStrokeColor => 'Color del traç del text';

  @override
  String get subtitleCustomization => 'Personalització de subtítols';

  @override
  String get subtitleCustomizationDescription =>
      'Personalitza l\'aspecte dels subtítols';

  @override
  String get subtitleMode => 'Mode de subtítols';

  @override
  String get subtitleModeFlagged => 'Marcats';

  @override
  String get subtitleModeAlways => 'Sempre';

  @override
  String get subtitleModeForeign => 'Intel·ligent';

  @override
  String get subtitleModeForced => 'Forçat';

  @override
  String get subtitleModeFlaggedDescription =>
      'Reprodueix les pistes marcades internament a les metadades del fitxer com a \"predeterminada\" o \"forçada\".';

  @override
  String get subtitleModeAlwaysDescription =>
      'Carrega i mostra automàticament els subtítols cada vegada que comença un vídeo.';

  @override
  String get subtitleModeForeignDescription =>
      'Activa automàticament els subtítols si la pista d\'àudio predeterminada és en un idioma estranger.';

  @override
  String get subtitleModeForcedDescription =>
      'Només carrega els subtítols marcats explícitament amb l\'indicador de metadades \"forçat\".';

  @override
  String get subtitleModeNoneDescription =>
      'Desactiva completament la càrrega automàtica de subtítols.';

  @override
  String get fallbackSubtitleLanguage => 'Idioma de subtítols alternatiu';

  @override
  String get subtitleStream => 'Flux de subtítols';

  @override
  String get subtitlePreviewText =>
      'La ràpida guineu marró salta per sobre del gos mandrós';

  @override
  String get verticalOffset => 'Desplaçament vertical';

  @override
  String get pgsDirectPlay => 'Reproducció nativa de PGS';

  @override
  String get directPlayPgsSubtitles => 'Reproducció directa de subtítols PGS';

  @override
  String get assSsaDirectPlay => 'Reproducció nativa d\'ASS/SSA';

  @override
  String get directPlayAssSsaSubtitles =>
      'Reproducció directa de subtítols ASS/SSA';

  @override
  String get white => 'Blanc';

  @override
  String get black => 'Negre';

  @override
  String get yellow => 'groc';

  @override
  String get green => 'Verd';

  @override
  String get cyan => 'Cian';

  @override
  String get red => 'Vermell';

  @override
  String get transparent => 'Transparent';

  @override
  String get semiTransparentBlack => 'Negre semitransparent';

  @override
  String get semiTransparentWhite => 'Blanc semitransparent';

  @override
  String get lightGray => 'Gris clar';

  @override
  String get darkGray => 'Gris fosc';

  @override
  String get blue => 'Blau';

  @override
  String get magenta => 'Magenta';

  @override
  String get global => 'Global';

  @override
  String get desktop => 'Escriptori';

  @override
  String get mobile => 'Mòbil';

  @override
  String get tv => 'TV';

  @override
  String loadedProfileSettings(String profile) {
    return 'S\'ha carregat la configuració del perfil $profile.';
  }

  @override
  String failedToLoadProfileSettings(String profile) {
    return 'No s\'ha pogut carregar la configuració del perfil $profile.';
  }

  @override
  String syncedSettingsToProfile(String profile) {
    return 'S\'ha sincronitzat la configuració local amb el perfil $profile.';
  }

  @override
  String get syncing => 'S\'està sincronitzant...';

  @override
  String resetProfileTitle(String profile) {
    return 'Restaurar $profile?';
  }

  @override
  String resetProfileDescription(String profile) {
    return 'Això elimina el perfil $profile del servidor i restableix a les predeterminades totes les configuracions sincronitzades d\'aquest dispositiu.';
  }

  @override
  String get resetGlobalProfileDescription =>
      'Això elimina tots els perfils desats del servidor i restableix a la configuració per defecte totes les configuracions sincronitzades en aquest dispositiu.';

  @override
  String profileReset(String profile) {
    return 'Restabliu el perfil $profile als valors per defecte.';
  }

  @override
  String get resetRatingsTitle => 'Restablir les valoracions?';

  @override
  String get resetRatingsDescription =>
      'Això restableix tots els paràmetres de classificació als valors per defecte, incloent-hi quines fonts es mostren i l\'ordre en què apareixen.';

  @override
  String get ratingsReset =>
      'Restabliu les valoracions als valors per defecte.';

  @override
  String failedToResetProfile(String profile) {
    return 'Restauració del perfil $profile fallida.';
  }

  @override
  String get profileSyncHidden => 'Sincronització de perfils amagat';

  @override
  String get enablePluginSyncDescription =>
      'Activeu la sincronització del connector del servidor a la configuració del connector per mostrar els controls del perfil aquí.';

  @override
  String get quality => 'Qualitat';

  @override
  String get defaultDownloadQuality => 'Qualitat de baixada per defecte';

  @override
  String get network => 'Xarxa';

  @override
  String get wifiOnlyDownloads => 'Baixades només per a WiFi';

  @override
  String get tvOfflineDownloads => 'Habilita les baixades fora de línia';

  @override
  String get tvOfflineDownloadsSubtitle =>
      'Mostra accions de baixada a les pàgines d\'ítems';

  @override
  String get reportDownloadsActivity => 'Mostra les baixades al servidor';

  @override
  String get reportDownloadsActivitySubtitle =>
      'Permet que l\'administrador del servidor vegi les teves baixades transcodificades al tauler';

  @override
  String get onlyDownloadOnWifi => 'Baixa només quan està connectat a WiFi';

  @override
  String get storage => 'Emmagatzematge';

  @override
  String get storageUsed => 'Emmagatzematge utilitzat';

  @override
  String get manage => 'Gestionar';

  @override
  String get calculating => 'Calculant...';

  @override
  String get downloadLocation => 'Ubicació de les baixades';

  @override
  String get defaultLabel => 'Per defecte';

  @override
  String get sdCard => 'targeta SD';

  @override
  String get downloadLocationLimitedByAndroid =>
      'Android només permet que Moonfin escrigui a les carpetes que posseeix, i aquest dispositiu no té emmagatzematge extraïble. Activa la carpeta «Desar a Baixades» anterior per guardar les baixades en un lloc al qual les altres aplicacions puguin accedir.';

  @override
  String get saveToDownloadsFolder => 'Desa a la carpeta Baixades';

  @override
  String get downloadsVisibleToOtherApps =>
      'Baixades/Moonfin: visible per a altres aplicacions';

  @override
  String get dangerZone => 'Zona de perill';

  @override
  String get clearAllDownloads => 'Esborra totes les baixades';

  @override
  String get original => 'Original';

  @override
  String get changeDownloadLocation => 'Canvia la ubicació de les baixades';

  @override
  String get changeDownloadLocationDescription =>
      'Les baixades noves es desaran a la carpeta seleccionada. Les baixades existents romandran a la seva ubicació actual i es podran gestionar des de la configuració d\'emmagatzematge.';

  @override
  String get confirm => 'Confirmeu';

  @override
  String get cannotWriteToFolder =>
      'No es pot escriure a la carpeta seleccionada. Si us plau, trieu una ubicació diferent o concediu permisos d\'emmagatzematge.';

  @override
  String get saveToDownloadsFolderQuestion =>
      'Vols desar a la carpeta Baixades?';

  @override
  String get saveToDownloadsFolderDescription =>
      'Els mitjans baixats es desaran a Baixades/Moonfin al vostre dispositiu. Aquests fitxers seran visibles per a altres aplicacions, com ara la galeria o el reproductor de música.\n\nLes baixades existents es mantindran a la seva ubicació actual.';

  @override
  String get transcodingTimeRemainingUnavailable =>
      'Transcodificació: temps restant no disponible';

  @override
  String get enable => 'Activa';

  @override
  String get clearAllDownloadsWarning =>
      'Això suprimirà tots els mitjans baixats i no es pot desfer.';

  @override
  String get clearAll => 'Esborra-ho tot';

  @override
  String get navigationStyle => 'Estil de navegació';

  @override
  String get topBar => 'Barra superior';

  @override
  String get leftSidebar => 'Barra lateral esquerra';

  @override
  String get showShuffleButton => 'Mostra el botó «Sorprèn-me»';

  @override
  String get showGenresButton => 'Botó Mostra els gèneres';

  @override
  String get showFavoritesButton => 'Mostra el botó de Preferits';

  @override
  String get showLiveTvButton => 'Mostra el botó de TV en directe';

  @override
  String get showDownloadsButton => 'Mostra el botó de baixades';

  @override
  String get showLibrariesInButton => 'Mostra el botó de biblioteques';

  @override
  String get showLibrariesIndividually => 'Mostra les biblioteques per separat';

  @override
  String get showLibrariesIndividuallySubtitle =>
      'Mostra cada biblioteca com un botó propi a la barra de navegació en lloc de dins del menú «Biblioteques»';

  @override
  String get navbarAlwaysExpanded =>
      'Mostra sempre les etiquetes de la barra de navegació';

  @override
  String get showSeerrButton => 'Mostra botó de Seerr';

  @override
  String get navbarOpacity => 'Opacitat de la barra de navegació';

  @override
  String get navbarColor => 'Color de la barra de navegació';

  @override
  String get mediaBarOverlayColor => 'Color de la superposició';

  @override
  String get mediaBarOverlayOpacity => 'Opacitat de la superposició';

  @override
  String get gray => 'Gris';

  @override
  String get darkBlue => 'Blau fosc';

  @override
  String get purple => 'Lila';

  @override
  String get teal => 'Verd blavós';

  @override
  String get navy => 'Marina';

  @override
  String get charcoal => 'Carbó vegetal';

  @override
  String get brown => 'Marró';

  @override
  String get darkRed => 'Vermell fosc';

  @override
  String get darkGreen => 'Verd fosc';

  @override
  String get slate => 'Pissarra';

  @override
  String get indigo => 'Indi';

  @override
  String get libraryDisplay => 'Exhibició de la biblioteca';

  @override
  String get posterLabel => 'Pòster';

  @override
  String get thumbnailLabel => 'Miniatura';

  @override
  String get bannerLabel => 'Bàner';

  @override
  String get overridePerLibrarySettings =>
      'Substituïu la configuració per biblioteca';

  @override
  String get applyImageTypeToAllLibraries =>
      'Apliqueu el tipus d\'imatge a totes les biblioteques';

  @override
  String get multiServerLibraries => 'Biblioteques multiservidor';

  @override
  String get showLibrariesFromAllServers =>
      'Mostra les biblioteques de tots els servidors connectats';

  @override
  String get mergeLibrariesByType =>
      'Fusiona les biblioteques de pel·lícules i sèries';

  @override
  String get mergeLibrariesByTypeDescription =>
      'Amb les biblioteques multiservidor activades, mostra una sola biblioteca de pel·lícules i una de sèries per a tots els servidors. Un títol que tinguin diversos servidors només apareix una vegada.';

  @override
  String mergedServerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'A $count servidors',
    );
    return '$_temp0';
  }

  @override
  String mergedCopiesNotChanged(String servers) {
    return 'No s\'ha canviat a $servers';
  }

  @override
  String get recentlyAddedAndReleased => 'Afegit i publicat recentment';

  @override
  String get hideWatchedInRecentRows => 'Amaga el contingut vist';

  @override
  String get hideWatchedInRecentRowsDescription =>
      'Amaga el contingut vist de les files d\'inici «Afegit recentment» i «Publicat recentment».';

  @override
  String get mergeRecentRowsByType => 'Fusiona les files recents per tipus';

  @override
  String get mergeRecentRowsByTypeDescription =>
      'Combina biblioteques separades del mateix tipus per a les files d\'inici de «Afegit recentment» i «Publicat recentment».';

  @override
  String get libraryView => 'Vista de la biblioteca';

  @override
  String get libraryStyle => 'Estil de la biblioteca de vídeos';

  @override
  String get libraryStyleDescription =>
      'Clàssic és la capçalera original amb botons d\'icona. Modern posa la cerca i els botons d\'ordenació, agrupació i filtre amb etiquetes en una sola barra. Acoblat mou els controls i les lletres a un tauler lateral.';

  @override
  String get libraryStyleDescriptionPhone =>
      'Clàssic és la capçalera original amb botons d\'icona. Modern afegeix sota la cerca botons d\'ordenació, agrupació i filtre amb etiquetes. Acoblat manté els controls en una barra a la part inferior de la pantalla.';

  @override
  String get libraryStyleClassic => 'Clàssic';

  @override
  String get libraryStyleModern => 'Modern';

  @override
  String get libraryStyleDocked => 'Acoblat';

  @override
  String get bookLibraryStyle => 'Estil de la biblioteca de llibres';

  @override
  String get bookLibraryStyleDescription =>
      '«Clàssic» mostra els prestatges originals sota un títol destacat. «Sala de lectura» comença amb el que estàs llegint en targetes grans. «Llibreria» permet explorar tota la biblioteca en una graella.';

  @override
  String get bookLibraryStyleClassic => 'Clàssic';

  @override
  String get bookLibraryStyleReadingRoom => 'Sala de lectura';

  @override
  String get bookLibraryStyleBookstore => 'Llibreria';

  @override
  String get musicLibraryStyle => 'Estil de la biblioteca de música';

  @override
  String get musicLibraryStyleDescription =>
      'Clàssic són les files originals sota una targeta «Torna a escoltar». Accés ràpid comença amb una graella dels teus àlbums i llistes de reproducció recents. Immersiu comença amb l\'àlbum que estàs escoltant.';

  @override
  String get musicLibraryStyleClassic => 'Clàssic';

  @override
  String get musicLibraryStyleQuickAccess => 'Accés ràpid';

  @override
  String get musicLibraryStyleImmersive => 'Immersiu';

  @override
  String get jumpBackIn => 'Torna a escoltar';

  @override
  String get yourPlaylists => 'Les teves llistes de reproducció';

  @override
  String get fromThisAlbum => 'D\'aquest àlbum';

  @override
  String get searchMusic => 'Cerca música';

  @override
  String bookSeriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sèries',
      one: '1 sèrie',
    );
    return '$_temp0';
  }

  @override
  String bookInProgressCount(int count) {
    return '$count en curs';
  }

  @override
  String bookBrowseAllTitles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Explora els $count títols',
      one: 'Explora 1 títol',
    );
    return '$_temp0';
  }

  @override
  String get searchBooks => 'Cerca llibres';

  @override
  String get libraryShowLabel => 'Mostra';

  @override
  String get libraryAToZ => 'A-Z';

  @override
  String get libraryJumpToLetter => 'Salta a la lletra';

  @override
  String get groupItemsIntoCollections => 'Agrupa els elements en col·leccions';

  @override
  String get hideCollectionAssociatedItems =>
      'Amaga els elements associats a col·leccions en navegar per les biblioteques';

  @override
  String get groupItemsIntoCollectionsDialogTitle =>
      'Avís sobre l\'agrupació de biblioteques';

  @override
  String get groupItemsIntoCollectionsDialogMessage =>
      'Per utilitzar aquest paràmetre, assegura\'t que les opcions de biblioteca \"Agrupa les pel·lícules en col·leccions\" i/o \"Agrupa les sèries en col·leccions\" estiguin activades a la configuració de visualització de la teva biblioteca al servidor de Jellyfin o Emby.';

  @override
  String get libraryVisibility => 'Visibilitat de la biblioteca';

  @override
  String get libraryVisibilityDescription =>
      'Commuta la visibilitat de la pàgina d\'inici per biblioteca. Reinicieu Moonfin perquè els canvis tinguin efecte.';

  @override
  String get showInNavigation => 'Mostra a la navegació';

  @override
  String get showInLatestMedia =>
      'Mostra a contingut afegit/estrenat recentment';

  @override
  String get libraryOrder => 'Ordre de les biblioteques';

  @override
  String get libraryOrderSubtitle => 'Tria l\'ordre de les teves biblioteques';

  @override
  String get libraryOrderDescription =>
      'Les teves biblioteques apareixen en aquest ordre a «La meva biblioteca», a les files d\'afegits recentment i a la barra de navegació. L\'ordre es desa al teu compte del servidor, de manera que també el fan servir les altres aplicacions on iniciïs la sessió.';

  @override
  String get libraryOrderTvHint =>
      'Prem esquerra o dreta per moure la biblioteca seleccionada.';

  @override
  String get libraryOrderSaveFailed =>
      'No s\'ha pogut desar l\'ordre de les biblioteques';

  @override
  String get sourceLibraries => 'Biblioteques font';

  @override
  String get sourceCollections => 'Col·leccions font';

  @override
  String get excludedGenres => 'Gèneres exclosos';

  @override
  String get selectAll => 'Seleccioneu Tot';

  @override
  String itemsSelected(int count) {
    return '$count seleccionat';
  }

  @override
  String get mediaBar => 'Barra de mitjans';

  @override
  String get mediaSources => 'Fonts de mitjans';

  @override
  String get behavior => 'Comportament';

  @override
  String get seconds => 'segons';

  @override
  String get mediaBarMode => 'Estil de barra multimèdia';

  @override
  String get mediaBarModeDescription =>
      'Trieu entre Moonfin, MakD o desactiva la barra multimèdia';

  @override
  String get peekHomeRows => 'Avançament de les files d\'inici';

  @override
  String get peekHomeRowsDescription =>
      'Mostra la meitat superior de la primera fila a la part inferior de la barra multimèdia';

  @override
  String get mediaBarModeMoonfin => 'Moonfin';

  @override
  String get mediaBarModeMakd => 'MakD';

  @override
  String get mediaBarModeOff => 'Desactivat';

  @override
  String get mediaBarModeBookshelf => 'Llibreria';

  @override
  String get mediaBarModeGallery => 'Galeria';

  @override
  String get mediaBarModeBanner => 'Banner';

  @override
  String get mediaBarModeAya => 'Aya';

  @override
  String get enableMediaBar => 'Activa la barra multimèdia';

  @override
  String get showFeaturedContentSlideshow =>
      'Mostra la presentació de diapositives de contingut destacat a casa';

  @override
  String get contentType => 'Tipus de contingut';

  @override
  String get mediaBarSourceType => 'Font';

  @override
  String get mediaBarSourceRandom => 'Aleatori';

  @override
  String get mediaBarSortOrder => 'Ordre';

  @override
  String get mediaBarSortOrderDescription =>
      'Ordre en què es mostren les diapositives seleccionades de la barra multimèdia';

  @override
  String get mediaBarSortDefault => 'Per defecte de la font';

  @override
  String get mediaBarSortRandom => 'Aleatori';

  @override
  String get mediaBarSortDateAddedNewest =>
      'Data d\'addició (més recents primer)';

  @override
  String get mediaBarSortDateAddedOldest =>
      'Data d\'addició (més antigues primer)';

  @override
  String get mediaBarSortReleaseDateNewest =>
      'Data de llançament (més recents primer)';

  @override
  String get mediaBarSortReleaseDateOldest =>
      'Data de llançament (més antigues primer)';

  @override
  String get mediaBarNewReleaseBanner => 'Bàner de novetat';

  @override
  String get mediaBarNewReleaseDaysDescription =>
      'Quant de temps després de l\'emissió d\'un episodi encara es considera nou.';

  @override
  String get mediaBarNewSeries => 'Sèrie nova';

  @override
  String get mediaBarNewSeason => 'Temporada nova';

  @override
  String get mediaBarNewEpisode => 'Nou episodi';

  @override
  String get mediaBarNewEpisodes => 'Episodis nous';

  @override
  String get mediaBarNewMovie => 'Nova pel·lícula';

  @override
  String get mediaBarNewReleasesSection => 'Novetats';

  @override
  String get mediaBarSourceNewReleasesAll => 'Novetats';

  @override
  String get mediaBarNewReleaseBannerAllDescription =>
      'Marca com a novetat les sèries, temporades, episodis i pel·lícules recents.';

  @override
  String get mediaBarNewReleaseKinds => 'Etiquetes';

  @override
  String get mediaBarNewEpisodeDays => 'Període de novetat dels episodis';

  @override
  String get mediaBarNewMovieDays => 'Període de novetat de les pel·lícules';

  @override
  String get mediaBarNewMovieDaysDescription =>
      'Quant de temps es considera nova una pel·lícula després de l\'estrena. Les pel·lícules de cinema sovint arriben als servidors un temps després de l\'estrena, així que dona-li més temps que als episodis.';

  @override
  String get mediaBarNewMovieDetail => 'Mostra l\'eslogan';

  @override
  String get mediaBarNewMovieDetailDescription =>
      'Mostra l\'eslogan de la pel·lícula sota «Nova pel·lícula». Si no en té, l\'etiqueta es mostra sola.';

  @override
  String get mediaBarFollowedFirst => 'Primer les sèries seguides';

  @override
  String get mediaBarFollowedFirstDescription =>
      'Les sèries que has començat o que has marcat com a preferides apareixen primer.';

  @override
  String get moviesAndTvShows => 'Pel·lícules i Sèries';

  @override
  String get moviesOnly => 'Només pel·lícules';

  @override
  String get tvShowsOnly => 'Només Sèries';

  @override
  String get itemCount => 'Recompte d\'articles';

  @override
  String get noneSelected => 'Cap seleccionat';

  @override
  String get noneExcluded => 'Cap exclòs';

  @override
  String get autoAdvance => 'Avançament automàtic';

  @override
  String get autoAdvanceSlides =>
      'Avança automàticament a la diapositiva següent';

  @override
  String get autoAdvanceInterval => 'Interval d\'avanç automàtic';

  @override
  String get trailerPreview => 'Vista prèvia del tràiler';

  @override
  String get autoPlayTrailers =>
      'Reprodueix automàticament els tràilers a la barra multimèdia després de 3 segons';

  @override
  String get trailerAudio => 'Àudio dels tràilers';

  @override
  String get enableTrailerAudio =>
      'Activa l\'àudio dels tràilers a la barra multimèdia';

  @override
  String get trailerVolume => 'Volum dels tràilers';

  @override
  String get trailerVolumeDescription =>
      'Volum al qual es reprodueixen els tràilers de la barra multimèdia';

  @override
  String get trailerCaptions => 'Subtítols del Tràiler';

  @override
  String get trailerCaptionsDescription =>
      'Mostra els subtítols als tràilers de YouTube';

  @override
  String get episodePreview => 'Vista prèvia de l\'episodi';

  @override
  String get mediaPreview => 'Vista prèvia dels mitjans';

  @override
  String get episodePreviewDescription =>
      'Reprodueix una vista prèvia en línia de 30 segons en cartes centrades, posades al ratolí o premudes llargament';

  @override
  String get mediaPreviewDescription =>
      'Reprodueix una vista prèvia en línia de 30 segons en cartes centrades, posades al ratolí o premudes llargament';

  @override
  String get previewAudio => 'Vista prèvia d\'àudio';

  @override
  String get enablePreviewAudio =>
      'Activa l’àudio per a les previsualitzacions multimèdia';

  @override
  String get previewVolume => 'Volum de les vistes prèvies';

  @override
  String get previewVolumeDescription =>
      'Volum al qual es reprodueixen les vistes prèvies de les targetes';

  @override
  String get latestMedia => 'Continguts afegits recentment';

  @override
  String get recentlyReleased => 'Publicat recentment';

  @override
  String get recentlyReleasedSeriesType =>
      'Ordena per sèries recentment publicades';

  @override
  String get recentlyReleasedSeriesTypeDescription =>
      'Ordena les files de la pàgina d\'inici de les sèries recentment estrenades per sèrie, temporada o episodi més recent';

  @override
  String get myMedia => 'La meva biblioteca';

  @override
  String get myMediaSmall => 'La meva biblioteca (petit)';

  @override
  String get continueWatching => 'Continuar mirant';

  @override
  String get resumeAudio => 'Reprendre l\'àudio';

  @override
  String get resumeBooks => 'Continuar llegint';

  @override
  String get activeRecordings => 'Enregistraments actius';

  @override
  String get playlists => 'Llistes de reproducció';

  @override
  String get liveTV => 'TV en directe';

  @override
  String get favoriteChannels => 'Canals preferits';

  @override
  String get resetToDefaults => 'Restableix els valors predeterminats';

  @override
  String get homeRowPosterSize => 'Mida del pòster de la fila d\'inici';

  @override
  String get configureImageTypeForEachRow =>
      'Configura el tipus d\'imatge per a cada fila d\'inici activada';

  @override
  String get mergeContinueWatchingAndNextUp =>
      'Combina Continua mirant i Següent';

  @override
  String get combineBothRows =>
      'Combina les dues files en una sola secció d\'inici';

  @override
  String get continueWatchingDefaultAction => 'Acció predeterminada';

  @override
  String get continueWatchingDefaultActionDescription =>
      'Què passa quan selecciones un element de «Continuar mirant» o «Següent»';

  @override
  String get goToDetailsScreen => 'Ves als detalls';

  @override
  String get playImmediately => 'Reprodueix immediatament';

  @override
  String get nextUpMaxDays => 'Màxim de dies a \"A continuació\"';

  @override
  String get nextUpMaxDaysDescription =>
      'Quant de temps una sèrie roman a «Següent» després de l\'última vegada que la vas veure';

  @override
  String daysValue(int days) {
    return '$days dies';
  }

  @override
  String get fullScreenRows => 'Files ampliades';

  @override
  String get fullScreenRowsDescription => 'Limita a una sola fila per pantalla';

  @override
  String get homeRowsPadding => 'Separació de les files';

  @override
  String get homeRowsPaddingDescription =>
      'Personalitza la separació entre les fileres d\'inici';

  @override
  String get homeRowsPaddingClassic => 'Separació de les files clàssiques';

  @override
  String get homeRowsPaddingModern => 'Separació de les files modernes';

  @override
  String get homeRowsGenresAndStudios => 'Gèneres i estudis';

  @override
  String get homeRowsExternalLists => 'Llistes externes';

  @override
  String get homeRowsStreamingServices => 'Serveis de streaming';

  @override
  String get perRowSettings => 'Configuració per fila';

  @override
  String get autoLogin => 'Inici de sessió automàtic';

  @override
  String get lastUser => 'Últim usuari';

  @override
  String get currentUser => 'Usuari actual';

  @override
  String get alwaysAuthenticate => 'Autenticar-se sempre';

  @override
  String get requirePasswordWithToken =>
      'Requereix contrasenya fins i tot amb el testimoni emmagatzemat';

  @override
  String get confirmExit => 'Confirmeu la sortida';

  @override
  String get showConfirmationBeforeExiting =>
      'Mostra la confirmació abans de sortir';

  @override
  String get blockContentWithRatings =>
      'Bloqueja el contingut amb les classificacions següents:';

  @override
  String get noContentRatingsFound =>
      'Encara no s\'han trobat classificacions de contingut en aquest servidor.';

  @override
  String get couldNotLoadServerRatings =>
      'No s\'han pogut carregar les puntuacions del servidor. Es mostren només les puntuacions desades.';

  @override
  String get couldNotRefreshRatings =>
      'No s\'han pogut actualitzar les puntuacions del servidor. Es mostren les puntuacions desades.';

  @override
  String get enablePinCode => 'Activa el codi PIN';

  @override
  String get pinSynced => 'PIN sincronitzat';

  @override
  String get pinResetFailed =>
      'No s\'ha pogut esborrar el PIN del servidor. Si encara està definit, demana a un administrador del servidor que l\'elimini.';

  @override
  String get requirePinToAccess => 'Requereix un PIN per accedir al teu compte';

  @override
  String get changePin => 'Canvia el PIN';

  @override
  String get setNewPinCode => 'Establiu un codi PIN nou';

  @override
  String get removePin => 'Elimina el PIN';

  @override
  String get removePinProtection => 'Elimina la protecció del codi PIN';

  @override
  String get screensaver => 'Salvapantalles';

  @override
  String get inAppScreensaver => 'Salvapantalles a l\'aplicació';

  @override
  String get enableBuiltInScreensaver =>
      'Activa l\'estalvi de pantalla integrat';

  @override
  String get mode => 'Mode';

  @override
  String get libraryArt => 'Art de la Biblioteca';

  @override
  String get logo => 'Logotip';

  @override
  String get clock => 'Rellotge';

  @override
  String get timeout => 'Temps mort';

  @override
  String minutesShort(int minutes) {
    return '$minutes min';
  }

  @override
  String get dimmingLevel => 'Nivell d\'atenuació';

  @override
  String get screensaverDuringAudio =>
      'Mostra durant la música i els audiollibres';

  @override
  String get screensaverDuringAudioDescription =>
      'Permet que el salvapantalles s\'activi mentre es reprodueix àudio, perquè la portada no es quedi hores a la pantalla.';

  @override
  String get sleepAfterIdle =>
      'Deixa que el televisor entri en repòs després de';

  @override
  String get sleepAfterIdleDescriptionAndroid =>
      'Tanca Moonfin després d\'aquest temps sense prémer cap botó perquè el salvapantalles i el temporitzador de repòs del televisor puguin prendre el relleu. Abans s\'atura el que estigui en pausa, de manera que conserva el punt on es reprèn.';

  @override
  String get sleepAfterIdleDescriptionAppleTv =>
      'Després d\'aquest temps sense prémer cap botó, torna la pantalla al salvapantalles i a la configuració de repòs de l\'Apple TV. Moonfin es manté obert, de manera que continues just on ho havies deixat.';

  @override
  String get maxAgeRating => 'Classificació per edats màxima';

  @override
  String get any => 'Qualsevol';

  @override
  String agePlusValue(int age) {
    return '$age+';
  }

  @override
  String get requireAgeRating => 'Requereix classificació per edats';

  @override
  String get onlyShowRatedContent => 'Mostra només contingut classificat';

  @override
  String get displayClockDuringScreensaver =>
      'Mostra el rellotge durant l\'estalvi de pantalla';

  @override
  String get clockModeStatic => 'Estàtic';

  @override
  String get clockModeBouncing => 'Oscil·lant';

  @override
  String get screensaverGeneralSettings => 'Configuració general';

  @override
  String get screensaverVisualComponents => 'Components visuals';

  @override
  String get screensaverLibraryContent => 'Contingut de la biblioteca';

  @override
  String get screensaverBackdrop => 'Teló de fons';

  @override
  String get screensaverBackdropBlack => 'Negre';

  @override
  String get screensaverBackdropMoonfin => 'Moonfin';

  @override
  String get screensaverBackdropCalm => 'Calma';

  @override
  String get screensaverBackdropNeonPulse => 'Neon Pulse';

  @override
  String get screensaverBackdropAurora => 'Aurora';

  @override
  String get screensaverAdditionalComponent => 'Component addicional';

  @override
  String get screensaverComponentMoonfinLogo => 'Logotip de Moonfin';

  @override
  String get screensaverComponentRunner => 'Corredor';

  @override
  String get screensaverComponentMovement => 'Moviment del component';

  @override
  String get screensaverComponentPosition => 'Posició del component';

  @override
  String get screensaverComponentSize => 'Mida del component';

  @override
  String get screensaverSourceLibrariesDefault => 'Tot (predeterminat)';

  @override
  String get rottenTomatoesCritics => 'Rotten Tomatoes (crítics)';

  @override
  String get rottenTomatoesAudience => 'Rotten Tomatoes (Públic)';

  @override
  String get imdb => 'IMDb';

  @override
  String get tmdb => 'TMDB';

  @override
  String get metacritic => 'Metacrític';

  @override
  String get metacriticUser => 'Metacritic (usuari)';

  @override
  String get trakt => 'Trakt';

  @override
  String get letterboxd => 'Letterboxd';

  @override
  String get myAnimeList => 'MyAnimeList';

  @override
  String get aniList => 'AniList';

  @override
  String get communityRating => 'Valoració de la comunitat';

  @override
  String get ratings => 'Valoracions';

  @override
  String get additionalRatings => 'Valoracions addicionals';

  @override
  String get mdblistWatchingNow => 'Ara es mira a MDBList';

  @override
  String watchingNowWatchersCount(int count) {
    return '$count mirant';
  }

  @override
  String watchingNowLiveSummary(String users, String movies, String shows) {
    return '$users mirant ara · $movies pel·lícules · $shows sèries';
  }

  @override
  String watchingNowLiveSummaryToday(
    String users,
    String movies,
    String shows,
  ) {
    return '$users han mirat avui · $movies pel·lícules · $shows sèries';
  }

  @override
  String get showMdbListAndTmdbRatings =>
      'Mostra les classificacions MDBList i TMDB';

  @override
  String get ratingLabels => 'Etiquetes de qualificació';

  @override
  String get showLabelsNextToIcons =>
      'Mostra les etiquetes al costat de les icones de valoració';

  @override
  String get ratingBadges => 'Insígnies de valoració';

  @override
  String get showDecorativeBadges =>
      'Mostra insígnies decoratives darrere de les puntuacions';

  @override
  String get episodeRatings => 'Valoracions d\'episodis';

  @override
  String get showRatingsOnEpisodes =>
      'Mostra les puntuacions d\'episodis individuals';

  @override
  String get ratingSources => 'Fonts de valoració';

  @override
  String get ratingSourcesDescription =>
      'Activa i reordena les fonts de classificació que es mostren a l\'aplicació';

  @override
  String get pluginDetected => 'S\'ha detectat connector';

  @override
  String get pluginNotDetected => 'Connector no detectat';

  @override
  String get pluginNotDetectedDescription =>
      'Actualment no s\'ha detectat el connector del servidor. La configuració local encara utilitza els seus valors desats o els valors predeterminats integrats.';

  @override
  String get moonbaseAddress => 'Adreça de Moonbase';

  @override
  String get pluginConnected => 'Connectat';

  @override
  String pluginConnectedVersion(String version) {
    return 'Connectat, versió $version';
  }

  @override
  String get pluginSyncOn => 'Sincronització activada';

  @override
  String get pluginSyncOff => 'Sincronització desactivada';

  @override
  String get syncProfileDescription =>
      'Aquest dispositiu se sincronitza amb el perfil que triïs fins que en triïs un altre.';

  @override
  String get profileAppliesEverywhere => 'S\'aplica a tot arreu';

  @override
  String get profileOverridesGlobal => 'Substitueix Global';

  @override
  String get profileThisDevice => 'Aquest dispositiu';

  @override
  String get profileLoad => 'Carrega';

  @override
  String get profileLoadSubtitle => 'Del servidor a aquest dispositiu';

  @override
  String get profileSaveSubtitle => 'D\'aquest dispositiu al servidor';

  @override
  String resetNamedProfile(String profile) {
    return 'Restableix el perfil $profile';
  }

  @override
  String get recentRequests => 'Sol·licituds recents';

  @override
  String get recentlyAdded => 'Afegit recentment';

  @override
  String get trending => 'Tendències';

  @override
  String get popularMovies => 'Pel·lícules populars';

  @override
  String get movieGenres => 'Gèneres de pel·lícules';

  @override
  String get upcomingMovies => 'Pròximes pel·lícules';

  @override
  String get studios => 'Estudis';

  @override
  String get popularSeries => 'Sèrie Popular';

  @override
  String get seriesGenres => 'Gèneres de sèries';

  @override
  String get upcomingSeries => 'Pròximes Sèries';

  @override
  String get networks => 'Xarxes';

  @override
  String get tags => 'Etiquetes';

  @override
  String get genresAndTags => 'Gèneres i etiquetes';

  @override
  String get seerrDiscoveryRows => 'Fileres de descoberta Seerr';

  @override
  String get seerrDiscoverSliders => 'Carrusels de Descobreix de Seerr';

  @override
  String get yourWatchlist => 'La teva llista de seguiment';

  @override
  String get resetRowsToDefaults =>
      'Restableix les files als valors predeterminats';

  @override
  String get enableSeerr => 'Activa Seerr';

  @override
  String get showSeerrInNavigation =>
      'Mostra Seerr a la navegació (requereix un connector del servidor)';

  @override
  String get seerrUnavailable =>
      'No disponible perquè el suport de Seerr del connector del servidor està desactivat.';

  @override
  String get nsfwFilter => 'Filtre NSFW';

  @override
  String get hideAdultContent => 'Amaga contingut per a adults als resultats';

  @override
  String get showMissingCollectionItems =>
      'Mostra els elements que falten a les col·leccions';

  @override
  String get showMissingCollectionItemsDesc =>
      'Inclou els elements que falten a les pàgines de col·leccions';

  @override
  String get showSeerrAvailabilityBadges =>
      'Mostra les insígnies de disponibilitat de Seerr';

  @override
  String get showSeerrAvailabilityBadgesDescription =>
      'Mostra l\'estat de Seerr als pòsters i a les temporades de tota l\'aplicació';

  @override
  String get seerrBadgeStyle => 'Estil de la insígnia';

  @override
  String get seerrBadgeStyleDescription =>
      '«Insígnia» posa el punt de Seerr en una cantonada. «Bàner» mostra l\'estat a la part superior del pòster.';

  @override
  String get seerrBadgeStyleBadge => 'Insígnia';

  @override
  String get seerrNotificationsSection => 'Notificacions';

  @override
  String get seerrNotifyNewRequestsTitle =>
      'Notificacions de sol·licituds noves';

  @override
  String get seerrNotifyNewRequestsSubtitle =>
      'Avisa\'m quan algú enviï una sol·licitud';

  @override
  String get seerrNotifyLibraryAddedTitle => 'Actualitzacions de sol·licituds';

  @override
  String get seerrNotifyLibraryAddedSubtitle =>
      'Aprovades, rebutjades i afegides a la teva biblioteca';

  @override
  String get seerrNotifyIssuesTitle => 'Actualitzacions d\'incidències';

  @override
  String get seerrNotifyIssuesSubtitle =>
      'Incidències noves, respostes i resolucions';

  @override
  String get seerrNotifyNewMediaTitle => 'Nou contingut afegit';

  @override
  String get seerrNotifyNewMediaSubtitle =>
      'Qualsevol contingut multimèdia nou afegit a la biblioteca';

  @override
  String get seerrTestNotification => 'Envia una notificació de prova';

  @override
  String get seerrTestNotificationDesc =>
      'Comprova el lliurament de notificacions push dins de l\'aplicació i en segon pla';

  @override
  String seerrTestNotificationSentBody(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString dispositius',
      one: '1 dispositiu',
    );
    return 'S\'ha enviat a $_temp0.';
  }

  @override
  String get seerrTestNotificationPushDisabled =>
      'S\'ha enviat la notificació dins de l\'aplicació. Les notificacions push del servidor no estan activades.';

  @override
  String get seerrTestNotificationFailed =>
      'No s\'ha pogut enviar la notificació de prova';

  @override
  String get seerrPushServerStatus => 'Push del servidor';

  @override
  String get seerrPushDeviceStatus => 'Push del dispositiu';

  @override
  String get seerrPushDeviceRegistered => 'Registrat';

  @override
  String get seerrPushDeviceNotRegistered => 'No registrat';

  @override
  String get notificationsTitle => 'Notificacions';

  @override
  String get notificationsSettingsSubtitle =>
      'Alertes del teu servidor, hores de silenci i historial';

  @override
  String get notificationsSeerrLink =>
      'Tria quines alertes de sol·licituds, incidències i biblioteques reps';

  @override
  String get notificationsLibrarySection => 'Biblioteca';

  @override
  String get notificationsNewEpisodes => 'Episodis nous';

  @override
  String get notificationsNewEpisodesDescription =>
      'Les pel·lícules sempre envien notificacions. Les sèries que veus són les que has marcat com a preferides o que has començat.';

  @override
  String get notificationsNewEpisodesAll => 'Totes les sèries';

  @override
  String get notificationsNewEpisodesWatching => 'Només les sèries que veig';

  @override
  String get notificationsRecordings => 'Enregistraments';

  @override
  String get notificationsRecordingsSubtitle =>
      'Quan un enregistrament que has programat acaba o falla';

  @override
  String get notificationsOtherSection => 'Altres';

  @override
  String get quietHours => 'Hores de silenci';

  @override
  String get quietHoursSubtitle =>
      'Reté les notificacions del telèfon i envia un resum quan s\'acaben';

  @override
  String get quietHoursStart => 'Començarà';

  @override
  String get quietHoursEnd => 'Acaba';

  @override
  String get notificationHistory => 'Historial de notificacions';

  @override
  String notificationHistoryUnread(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString sense llegir',
      one: '1 sense llegir',
      zero: 'No hi ha res sense llegir',
    );
    return '$_temp0';
  }

  @override
  String get notificationHistoryEmpty => 'Encara no hi ha cap notificació';

  @override
  String testNotificationSent(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString dispositius',
      one: '1 dispositiu',
    );
    return 'S\'ha enviat a $_temp0.';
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
          '$countString dispositius ja no estan registrats i s\'han eliminat.',
      one: '1 dispositiu ja no està registrat i s\'ha eliminat.',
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
      other: 'No s\'ha pogut contactar amb $countString dispositius.',
      one: 'No s\'ha pogut contactar amb 1 dispositiu.',
    );
    return '$_temp0';
  }

  @override
  String get testNotificationNoDevices =>
      'S\'ha enviat la notificació dins l\'aplicació. No hi ha cap dispositiu registrat per a les notificacions push.';

  @override
  String get notificationChannelGeneral => 'General';

  @override
  String get notificationChannelRequests => 'Sol·licituds noves';

  @override
  String get notificationChannelRequestUpdates =>
      'Actualitzacions de sol·licituds';

  @override
  String get notificationChannelIssues => 'Incidències';

  @override
  String get notificationChannelNewMedia => 'Contingut nou';

  @override
  String get notificationChannelReminders => 'Recordatoris';

  @override
  String get notificationChannelMessages => 'Missatges del servidor';

  @override
  String get notificationChannelWatchParty => 'Watch Parties';

  @override
  String get notificationChannelRecordings => 'Enregistraments';

  @override
  String loggedInAs(String username) {
    return 'Inicieu sessió com a: $username';
  }

  @override
  String get discoverRows => 'Pàgina de descobriment de Seerr';

  @override
  String get discoverRowsDescriptionPlugin =>
      'Activeu les files que voleu veure a la pàgina principal de Seerr. Arrossegueu per reordenar. L\'ordre personalitzat es sincronitza amb Moonbase.';

  @override
  String get discoverRowsDescription =>
      'Activeu les files que voleu veure a la pàgina principal de Seerr. Arrossegueu per reordenar. L\'ordre personalitzat es sincronitza amb Moonbase.';

  @override
  String get enabled => 'Activat';

  @override
  String get hidden => 'Ocult';

  @override
  String get aboutTitle => 'Sobre';

  @override
  String versionValue(String version) {
    return 'Versió $version';
  }

  @override
  String get openSourceLicenses => 'Llicències de codi obert';

  @override
  String get sourceCode => 'Codi font';

  @override
  String get sourceCodeUrl => 'https://github.com/Moonfin-Client/Moonfin-Core';

  @override
  String get checkForUpdatesNow => 'Comproveu si hi ha actualitzacions ara';

  @override
  String get checksLatestDesktopRelease =>
      'Comprova la darrera versió d\'escriptori d\'aquesta plataforma';

  @override
  String get youAreUpToDate => 'Estàs al dia.';

  @override
  String get couldNotCheckForUpdates =>
      'No s\'han pogut comprovar si hi ha actualitzacions en aquest moment.';

  @override
  String get noCompatibleUpdate =>
      'No s\'ha trobat cap paquet d\'actualització compatible per a aquesta plataforma.';

  @override
  String get updateChecksNotSupported =>
      'Les comprovacions d\'actualització no són compatibles amb aquesta plataforma.';

  @override
  String get updateNotificationsDisabled =>
      'Les notificacions d\'actualització estan desactivades.';

  @override
  String get pleaseWaitBeforeChecking =>
      'Espereu abans de tornar a comprovar-ho.';

  @override
  String get latestUpdateAlreadyShown =>
      'Ja s\'ha mostrat la darrera actualització.';

  @override
  String get updateAvailable => 'Actualització disponible.';

  @override
  String updateAvailableVersion(String version) {
    return 'Actualització disponible: v$version';
  }

  @override
  String get updateNotifications => 'Notificacions d\'actualització';

  @override
  String get showWhenUpdatesAvailable =>
      'Mostra quan hi ha actualitzacions disponibles';

  @override
  String updateAvailableTitle(String version) {
    return 'v$version Disponible';
  }

  @override
  String get readReleaseNotes => 'Llegeix les notes de la versió';

  @override
  String get downloadingUpdate => 'S\'està baixant l\'actualització...';

  @override
  String get updateDownloadFailed =>
      'La baixada de l\'actualització ha fallat. Si us plau, torna-ho a provar.';

  @override
  String get openReleasesPage => 'Obriu la pàgina de versions';

  @override
  String get navigation => 'Navegació';

  @override
  String get watchedIndicatorsBackdrops =>
      'Indicadors de contingut vist, telons de fons';

  @override
  String get focusColorWatchedIndicatorsBackdrops =>
      'Color del focus, indicadors de contingut vist, fons';

  @override
  String get navbarStyleToolbarAppearance =>
      'Estil de la barra de navegació, botons de la barra d\'eines, aspecte';

  @override
  String get featuredContentAppearance => 'Contingut destacat, aparença';

  @override
  String gbValue(String value) {
    return '$value GB';
  }

  @override
  String mbValue(int value) {
    return '$value MB';
  }

  @override
  String get imageCacheLimit => 'Límit de la memòria cau d\'imatges';

  @override
  String get clearImageCache => 'Esborra la memòria cau d\'imatges';

  @override
  String get imageCacheCleared => 'S\'ha esborrat la memòria cau d\'imatges';

  @override
  String get clear => 'Neteja';

  @override
  String get browse => 'Navega';

  @override
  String get noResults => 'Sense resultats';

  @override
  String get seerrAvailableStatus => 'Disponible';

  @override
  String get seerrRequestedStatus => 'Sol·licitat';

  @override
  String get seerrDownloading => 'Baixant';

  @override
  String seerrDownloadingSize(String done, String total) {
    return 'Baixant · $done / $total';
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
    return 'Baixant · $percent%';
  }

  @override
  String get seerrImportingStatus => 'S\'està important';

  @override
  String get seerrWaitingForImport => 'Baixat, esperant la importació';

  @override
  String get seerrDownloadStalled => 'Encallat';

  @override
  String get seerrDownloadFailed => 'Ha fallat la baixada';

  @override
  String get seerrImportBlocked => 'Importació bloquejada';

  @override
  String get seerrNotFoundYet => 'Encara no s\'ha trobat';

  @override
  String get seerrSearchingIndexers => 'S\'està cercant als indexadors';

  @override
  String seerrNotFoundYetSearched(String when) {
    return 'Encara no s\'ha trobat · última cerca $when';
  }

  @override
  String get seerrNotAvailableYet => 'Encara no disponible';

  @override
  String seerrAvailableOn(String date) {
    return 'Disponible el $date';
  }

  @override
  String seerrNextEpisodeOn(String date) {
    return 'Següent episodi el $date';
  }

  @override
  String get seerrGetDifferentRelease => 'Obtén un altre llançament';

  @override
  String seerrGetDifferentReleaseConfirm(String service, String release) {
    return '$service eliminarà $release del client de baixades, el bloquejarà perquè no es torni a capturar i cercarà un altre llançament.';
  }

  @override
  String seerrGetDifferentReleaseDone(String service) {
    return 'S\'ha eliminat. $service està cercant un altre llançament.';
  }

  @override
  String get seerrGetDifferentReleaseFailed =>
      'No s\'ha pogut eliminar la baixada';

  @override
  String itemsCount(int count) {
    return '$count Elements';
  }

  @override
  String get seerrSettings => 'Configuració de Seerr';

  @override
  String get requestMore => 'Demana més';

  @override
  String get requestMore4k => 'Sol·licita més en 4K';

  @override
  String get request => 'Sol·licitud';

  @override
  String get request4k => 'Sol·licita en 4K';

  @override
  String get requested4k => '4K Sol·licitat';

  @override
  String get cancelRequest => 'Cancel·la la sol·licitud';

  @override
  String get cancelRequest4k => 'Cancel·la la sol·licitud de 4K';

  @override
  String get playInMoonfin => 'Reprodueix a Moonfin';

  @override
  String get requestedByLabel => 'Sol·licitat per';

  @override
  String requestedByName(String name) {
    return 'Sol·licitat per $name';
  }

  @override
  String get manageRequests => 'Gestiona sol·licituds';

  @override
  String get watchlist => 'Llista de seguiment';

  @override
  String get onWatchlist => 'A la llista de seguiment';

  @override
  String get approve => 'Aprovar';

  @override
  String get declineAction => 'Declinar';

  @override
  String get similar => 'Similars';

  @override
  String get recommendations => 'Recomanacions';

  @override
  String cancelRequestForTitle(String title) {
    return 'Cancel·lar la sol·licitud de \"$title\"?';
  }

  @override
  String cancelCountRequestsForTitle(int count, String title) {
    return 'Cancel·lar $count les sol·licituds de \"$title\"?';
  }

  @override
  String get keep => 'Mantenir';

  @override
  String get removeRequest => 'Elimina la sol·licitud';

  @override
  String removeFailedRequestForTitle(String title) {
    return 'La teva sol·licitud fallida de «$title» s\'eliminarà. La pots tornar a sol·licitar més tard.';
  }

  @override
  String get removeFailedRequestRefused =>
      'La sol·licitud no s\'ha eliminat. S\'ha tornat a provar o n\'ha arribat una part.';

  @override
  String removeOthersFailedRequestForTitle(String title, String name) {
    return 'La sol·licitud fallida de «$title» feta per $name s\'eliminarà. La podrà tornar a sol·licitar més tard.';
  }

  @override
  String get removeFailedRequestError =>
      'No s\'ha pogut eliminar la sol·licitud. Torna-ho a provar.';

  @override
  String get itemNotFoundInLibrary =>
      'No s\'ha trobat l\'element a la vostra biblioteca de Moonfin';

  @override
  String get errorSearchingLibrary =>
      'S\'ha produït un error en cercar la biblioteca';

  @override
  String budgetAmount(String amount) {
    return 'Pressupost: \$$amount';
  }

  @override
  String revenueAmount(String amount) {
    return 'Ingressos: \$$amount';
  }

  @override
  String seasonsCount(int count, String label) {
    return '$count $label';
  }

  @override
  String requestSeriesOrMovie(String type) {
    return 'Sol·licitud $type';
  }

  @override
  String requestSeriesOrMovie4k(String type) {
    return 'Sol·licitar $type 4K';
  }

  @override
  String get submitRequest => 'Enviar sol·licitud';

  @override
  String get allSeasons => 'Totes les temporades';

  @override
  String get seerrSeriesContinuing =>
      'La sèrie continua · Es poden sol·licitar temporades futures';

  @override
  String get seerrSeriesMatchDescription =>
      'No hem pogut trobar automàticament aquesta sèrie. Tria la correcta a continuació.';

  @override
  String get seerrSeriesNoMatch =>
      'No hem trobat cap coincidència per a aquesta sèrie, així que no es pot sol·licitar.';

  @override
  String get seerrSeriesMatchFailed =>
      'Sonarr no ha trobat cap coincidència per a aquesta sèrie o no s\'hi ha pogut connectar. Torna-ho a provar o comprova la sèrie a Seerr.';

  @override
  String get advancedOptions => 'Opcions avançades';

  @override
  String get noServiceServersConfigured =>
      'No s\'ha configurat cap servidor de servei';

  @override
  String get server => 'Servidor';

  @override
  String get qualityProfile => 'Perfil de qualitat';

  @override
  String get rootFolder => 'Carpeta arrel';

  @override
  String get showMore => 'Mostra\'n més';

  @override
  String get appearances => 'Aparicions';

  @override
  String get crewSection => 'Equip';

  @override
  String get noRequests => 'No hi ha peticions';

  @override
  String get pendingStatus => 'Pendent';

  @override
  String get declinedStatus => 'Declinat';

  @override
  String get partiallyAvailable => 'Disponible parcialment';

  @override
  String get downloadingStatus => 'Baixada';

  @override
  String get approvedStatus => 'Aprovat';

  @override
  String get notRequestedStatus => 'No sol·licitat';

  @override
  String get blocklistedStatus => 'A la llista de bloqueig';

  @override
  String get deletedStatus => 'S\'ha suprimit';

  @override
  String get failedStatus => 'Ha fallat';

  @override
  String get processingStatus => 'En procés';

  @override
  String modifiedByName(String name) {
    return 'Modificat per $name';
  }

  @override
  String get completedStatus => 'Completada';

  @override
  String get requestErrorDuplicate => 'Aquest títol ja s\'ha sol·licitat';

  @override
  String get requestErrorQuota => 'Has arribat al límit de sol·licituds';

  @override
  String get requestErrorBlocklisted =>
      'Aquest títol és a la llista de bloqueig';

  @override
  String get requestErrorNoSeasons => 'No queden temporades per sol·licitar';

  @override
  String get requestErrorPermission =>
      'No tens permís per fer aquesta sol·licitud';

  @override
  String get seerrRequestsTitle => 'Sol·licituds';

  @override
  String get seerrIssuesTitle => 'Incidències';

  @override
  String get sortNewest => 'Més recents';

  @override
  String get sortLastModified => 'Darrera modificació';

  @override
  String get noIssues => 'Cap incidència';

  @override
  String movieQuotaRemaining(int remaining, int limit) {
    return 'Et queden $remaining de $limit sol·licituds de pel·lícules';
  }

  @override
  String seasonQuotaRemaining(int remaining, int limit) {
    return 'Et queden $remaining de $limit sol·licituds de temporades';
  }

  @override
  String partOfCollectionName(String name) {
    return 'Forma part de $name';
  }

  @override
  String get viewCollection => 'Veure la col·lecció';

  @override
  String get requestCollection => 'Sol·licitar la col·lecció';

  @override
  String requestMoviesCount(int count) {
    return 'Sol·licita $count pel·lícules';
  }

  @override
  String requestingProgress(int current, int total) {
    return 'S\'està sol·licitant $current de $total...';
  }

  @override
  String requestedMoviesCount(int count) {
    return 'S\'han sol·licitat $count pel·lícules';
  }

  @override
  String requestedMoviesPartial(int ok, int total) {
    return 'S\'han sol·licitat $ok de $total pel·lícules';
  }

  @override
  String get reportIssue => 'Informar d\'una incidència';

  @override
  String get issueTypeVideo => 'Vídeo';

  @override
  String get issueTypeAudio => 'Àudio';

  @override
  String get issueTypeMetadata => 'Detalls o il·lustracions';

  @override
  String get issueTypeVersion => 'Versió o edició incorrecta';

  @override
  String get issueDetailsOptional => 'Detalls (opcional)';

  @override
  String get issueDetailsRequiredHint =>
      'Descriu la incidència per informar-ne a «Altres».';

  @override
  String issueDetailsTooLong(int max) {
    return 'Fes servir $max caràcters com a màxim.';
  }

  @override
  String get issueReportPrivate =>
      'Només tu i els administradors podeu veure el teu informe.';

  @override
  String get issueReportSharedWithTracker =>
      'Només tu i els administradors podeu veure el teu informe a Silo. També s\'envia, amb el teu nom, al sistema de seguiment d\'incidències que fan servir els administradors.';

  @override
  String get issueReported => 'S\'ha informat de la incidència';

  @override
  String get issueStatusDismissed => 'Descartada';

  @override
  String issueReportCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count informes',
      one: '1 informe',
    );
    return '$_temp0';
  }

  @override
  String reportedByNameAndOthers(String name, int count) {
    return 'Informat per $name i $count més';
  }

  @override
  String get issueCommentSharedWithTracker =>
      'Els comentaris també s\'envien al gestor d\'incidències que fan servir els administradors del teu servidor.';

  @override
  String get withdrawIssueAction => 'Retira la incidència';

  @override
  String get withdrawIssueConfirm =>
      'Vols retirar aquesta incidència? Se suprimiran el teu informe i els teus comentaris.';

  @override
  String get deleteSiloIssueConfirm =>
      'Vols suprimir aquesta incidència? Se suprimiran els seus informes i la cronologia. Qualsevol còpia al gestor d\'incidències es mantindrà.';

  @override
  String get issueReportDisabled =>
      'Les incidències estan desactivades en aquest servidor.';

  @override
  String get issueReportUnavailable =>
      'Aquest títol ja no està disponible per a tu.';

  @override
  String get issueReportQuota =>
      'Tens massa incidències obertes. Podràs informar-ne de més quan se n\'hagin resolt algunes.';

  @override
  String get issueReportLater =>
      'Ara mateix no pots informar de més incidències. Torna-ho a provar més tard.';

  @override
  String get issueReportFailed =>
      'No s\'ha pogut informar d\'aquesta incidència. Torna-ho a provar.';

  @override
  String get issueActionFailed =>
      'No s\'ha pogut actualitzar aquesta incidència. Torna-ho a provar.';

  @override
  String get whatsWrong => 'Què passa?';

  @override
  String get allEpisodes => 'Tots els episodis';

  @override
  String get episode => 'Episodi';

  @override
  String get openStatus => 'Obert';

  @override
  String get resolvedStatus => 'Resolta';

  @override
  String get resolveAction => 'Resoldre';

  @override
  String get reopenAction => 'Reobrir';

  @override
  String reportedByName(String name) {
    return 'Informat per $name';
  }

  @override
  String commentsCount(int count) {
    return '$count comentaris';
  }

  @override
  String get addComment => 'Afegeix un comentari';

  @override
  String get deleteIssueConfirm => 'Vols suprimir aquesta incidència?';

  @override
  String get submitReport => 'Enviar l\'informe';

  @override
  String get tmdbScore => 'Puntuació TMDB';

  @override
  String get releaseDateLabel => 'Data d\'estrena';

  @override
  String get firstAirDateLabel => 'Primera cita d\'emissió';

  @override
  String get revenueLabel => 'Ingressos';

  @override
  String get runtimeLabel => 'Duració';

  @override
  String get budgetLabel => 'Pressupost';

  @override
  String get originalLanguageLabel => 'Idioma original';

  @override
  String get seasonsLabel => 'Temporades';

  @override
  String get episodesLabel => 'Episodis';

  @override
  String get access => 'Accés';

  @override
  String get add => 'Afegeix';

  @override
  String get address => 'Adreça';

  @override
  String get analytics => 'Analítica';

  @override
  String get catalog => 'Catàleg';

  @override
  String get content => 'Contingut';

  @override
  String get copy => 'Còpia';

  @override
  String get create => 'Crear';

  @override
  String get disable => 'Desactivar';

  @override
  String get done => 'Fet';

  @override
  String get edit => 'Edita';

  @override
  String get encoding => 'Codificació';

  @override
  String get error => 'Error';

  @override
  String get forward => 'Endavant';

  @override
  String get general => 'General';

  @override
  String get go => 'Vés';

  @override
  String get install => 'Instal·lar';

  @override
  String get installed => 'Instal·lat';

  @override
  String get interval => 'Interval';

  @override
  String get name => 'Nom';

  @override
  String get networking => 'Treball en xarxa';

  @override
  String get next => 'Següent';

  @override
  String get path => 'Camí';

  @override
  String get paused => 'En pausa';

  @override
  String get permissions => 'Permisos';

  @override
  String get processing => 'Tramitació';

  @override
  String get profile => 'Perfil';

  @override
  String get provider => 'Proveïdor';

  @override
  String get refresh => 'Actualitzar';

  @override
  String get remote => 'Comandament';

  @override
  String get rename => 'Canvia el nom';

  @override
  String get revoke => 'Revocar';

  @override
  String get role => 'Rol';

  @override
  String get root => 'Arrel';

  @override
  String get run => 'Corre';

  @override
  String get search => 'Cerca';

  @override
  String get select => 'Seleccioneu';

  @override
  String get send => 'Enviar';

  @override
  String get sessions => 'Sessions';

  @override
  String get set => 'Set';

  @override
  String get status => 'Estat';

  @override
  String get stop => 'Atura';

  @override
  String get streaming => 'Transmissió en continu';

  @override
  String get time => 'Temps';

  @override
  String get trickplay => 'Trickplay';

  @override
  String get uninstall => 'Desinstal·la';

  @override
  String get up => 'Amunt';

  @override
  String get update => 'Actualització';

  @override
  String get upload => 'Carrega';

  @override
  String get unmute => 'Activa el so';

  @override
  String get mute => 'Silencia';

  @override
  String get branding => 'Marca';

  @override
  String get adminDrawerDashboard => 'Tauler de control';

  @override
  String get adminDrawerAnalytics => 'Analítica';

  @override
  String get adminDrawerSettings => 'Configuració';

  @override
  String get adminDrawerBranding => 'Marca';

  @override
  String get adminDrawerUsers => 'Usuaris';

  @override
  String get adminDrawerLibraries => 'Biblioteques';

  @override
  String get adminDrawerDisplay => 'Visualització';

  @override
  String get adminDrawerMetadata => 'Metadades';

  @override
  String get adminDrawerNfo => 'Configuració NFO';

  @override
  String get adminDrawerTranscoding => 'Transcodificació';

  @override
  String get adminDrawerResume => 'Reprèn';

  @override
  String get adminDrawerStreaming => 'Transmissió en continu';

  @override
  String get adminDrawerTrickplay => 'Trickplay';

  @override
  String get adminDrawerDevices => 'Dispositius';

  @override
  String get adminDrawerActivity => 'Activitat';

  @override
  String get adminDrawerNetworking => 'Treball en xarxa';

  @override
  String get adminDrawerApiKeys => 'Claus API';

  @override
  String get adminDrawerBackups => 'Còpies de seguretat';

  @override
  String get adminDrawerLogs => 'Registres';

  @override
  String get adminDrawerScheduledTasks => 'Tasques programades';

  @override
  String get adminDrawerPlugins => 'Connectors';

  @override
  String get adminDrawerRepositories => 'Repositoris';

  @override
  String get adminDrawerLiveTv => 'TV en directe';

  @override
  String get adminExitTooltip => 'Sortir de l\'administrador';

  @override
  String get adminPremiereNoteLiveTv =>
      'La TV en directe necessita Emby Premiere. Sense, el servidor no importa canals ni enregistra res.';

  @override
  String get adminPremiereNoteBackups =>
      'Backup & Restore necessita Emby Premiere un cop acaba el període de prova.';

  @override
  String get adminGeneralRunAtStartup =>
      'Executa el servidor en iniciar el sistema';

  @override
  String get adminGeneralLaunchWebApp =>
      'Obre l\'aplicació web en un navegador quan s\'iniciï el servidor';

  @override
  String get adminGeneralBannerText => 'Text del bàner de la pantalla d\'inici';

  @override
  String get adminGeneralBannerTextHelp =>
      'Es mostra a tots els usuaris a la seva pantalla d\'inici';

  @override
  String get adminGeneralSectionMaintenance => 'Mode de manteniment';

  @override
  String get adminGeneralMaintenanceMode =>
      'Posa el servidor en mode de manteniment';

  @override
  String get adminGeneralMaintenanceModeHelp =>
      'Els usuaris només veuen el missatge de manteniment.';

  @override
  String get adminGeneralMaintenanceMessage => 'Missatge de manteniment';

  @override
  String get adminGeneralMaintenanceMessageHelp =>
      'Deixa-ho en blanc per mostrar un missatge genèric en l\'idioma de cada usuari.';

  @override
  String get adminGeneralSectionUpdates => 'Actualitzacions automàtiques';

  @override
  String get adminGeneralAutoUpdate => 'Actualitza el servidor automàticament';

  @override
  String get adminGeneralAutoRestart =>
      'Reinicia automàticament per aplicar les actualitzacions';

  @override
  String get adminGeneralAutoRestartHelp =>
      'El servidor només es reinicia quan no hi ha cap usuari actiu.';

  @override
  String adminTaskTriggerSystemEvent(String event) {
    return 'Després d\'un esdeveniment del sistema ($event)';
  }

  @override
  String get adminPluginNeedsPremiere =>
      'Necessita Emby Premiere després d\'una prova gratuïta de 14 dies';

  @override
  String get adminEmbyBackupsHelp =>
      'Emby fa les còpies de seguretat amb el seu connector Backup & Restore.';

  @override
  String get adminEmbyBackupsNoPlugin =>
      'El connector Backup & Restore no està instal·lat. Instal·la\'l des del catàleg de connectors per fer còpies de seguretat d\'aquest servidor.';

  @override
  String get adminEmbyBackupNow => 'Fes una còpia ara';

  @override
  String get adminEmbyFullBackup => 'Còpia completa';

  @override
  String get adminEmbyLightBackups => 'Còpies de la base de dades';

  @override
  String adminEmbyBackupServerVersion(String version) {
    return 'Emby $version';
  }

  @override
  String adminEmbyRestoreConfirm(String name) {
    return 'Vols restaurar $name? Substitueix les biblioteques, la configuració, els usuaris i les contrasenyes d\'aquest servidor, i el servidor s\'atura quan acaba. Potser l\'hauràs de tornar a iniciar tu mateix.';
  }

  @override
  String get adminEmbyRestoreServerId => 'Restaura l\'ID del servidor';

  @override
  String get adminEmbyRestoreServerIdHelp =>
      'Desactiva-ho quan restauris la mateixa còpia en més d\'un servidor.';

  @override
  String get adminEmbyRestoreShuttingDown =>
      'La restauració ha acabat i el servidor s\'està aturant. Torna\'l a iniciar si no es reinicia sol.';

  @override
  String get adminHiddenRemotely =>
      'Amaga a les pantalles d\'inici de sessió en connexions remotes';

  @override
  String get adminHiddenFromUnusedDevices =>
      'Amaga a les pantalles d\'inici de sessió dels dispositius on no ha iniciat mai la sessió';

  @override
  String get adminSimultaneousStreamLimitHelp =>
      'Limita quants vídeos pot reproduir alhora aquest usuari.';

  @override
  String get adminUnlimited => 'Il·limitat';

  @override
  String get adminAutoRemoteQuality => 'Qualitat remota automàtica (Mbps)';

  @override
  String get adminAutoRemoteQualityHelp =>
      'S\'utilitza en remot quan el reproductor està configurat en qualitat automàtica. Deixa-ho buit per detectar-la.';

  @override
  String get adminAllowCameraUpload => 'Permet la pujada des de la càmera';

  @override
  String get adminAllowSubtitleDownloading => 'Permet la baixada de subtítols';

  @override
  String get adminAllowMediaConversion => 'Permet la conversió de mitjans';

  @override
  String get adminAllowSyncTranscoding =>
      'Permet les baixades que necessiten transcodificació';

  @override
  String get adminAllowSharingPersonalItems =>
      'Permet compartir llistes de reproducció amb altres usuaris';

  @override
  String get adminAllowPreferenceAccess =>
      'Permet canviar la pròpia contrasenya i la imatge de perfil';

  @override
  String get adminTagMode => 'Mode d\'etiquetes';

  @override
  String get adminEmbyConnect => 'Emby Connect';

  @override
  String get adminEmbyConnectUser =>
      'Nom d\'usuari o correu electrònic d\'Emby Connect';

  @override
  String get adminEmbyConnectHelp =>
      'Permet a aquest usuari iniciar la sessió des de qualsevol aplicació d\'Emby sense conèixer l\'adreça del servidor.';

  @override
  String get adminEmbyConnectLink => 'Enllaça';

  @override
  String get adminEmbyConnectUnlink => 'Desenllaça';

  @override
  String get adminEmbyConnectLinked => 'Enllaçat amb Emby Connect';

  @override
  String get adminEmbyConnectPending =>
      'S\'ha enviat la invitació. L\'enllaç es fa efectiu quan l\'acceptin.';

  @override
  String get adminEmbyConnectUnlinked =>
      'S\'ha eliminat l\'enllaç amb Emby Connect';

  @override
  String get adminEmbyConnectNotFound =>
      'Cap compte d\'Emby Connect no té aquest nom d\'usuari o correu electrònic.';

  @override
  String get adminLibImportPlaylists =>
      'Importa fitxers de llistes de reproducció';

  @override
  String get adminLibExcludeFromSearch => 'Exclou de la cerca global';

  @override
  String get adminLibForcedSubtitlesOnly => 'Baixa només els subtítols forçats';

  @override
  String get adminLibImportCollections =>
      'Importa col·leccions dels baixadors de metadades';

  @override
  String get adminLibThumbnailInterval =>
      'Interval de les miniatures de previsualització';

  @override
  String adminLibThumbnailEverySeconds(int count) {
    return 'Cada $count segons';
  }

  @override
  String get adminLibThumbnailAtChapters => 'A les marques de capítol';

  @override
  String get adminLibSaveThumbnailsWithMedia =>
      'Desa les miniatures de previsualització a les carpetes dels mitjans';

  @override
  String get adminLibrarySectionMarkers => 'Marcadors d\'intro';

  @override
  String get adminLibIntroDetection => 'Detecta les intros';

  @override
  String get adminLibIntroDetectionDuringScan =>
      'Detecta les intros durant l\'exploració de la biblioteca';

  @override
  String get adminProviderEmbyGuide => 'Emby Guide Data';

  @override
  String get adminLiveTvEmbyGuideSelectLineup =>
      'Selecciona una graella de canals. Si no n\'hi ha cap a la llista, comprova el codi postal. Les graelles de canals necessiten Emby Premiere.';

  @override
  String get adminLiveTvWakeServer =>
      'Desperta el servidor per als enregistraments';

  @override
  String get adminDrawerLiveTvChannels => 'Canals de TV en directe';

  @override
  String get adminPageDescLiveTvChannels =>
      'Activa i desactiva canals i defineix-ne l\'ordre';

  @override
  String get adminLiveTvChannelsEmpty =>
      'Encara no hi ha cap canal. Apareixeran aquí quan hi hagi un sintonitzador configurat i el servidor n\'hagi importat els canals.';

  @override
  String get adminTranscodingHwaAdvanced => 'Avançat';

  @override
  String get adminTranscodingHwaHelp =>
      'El mode Avançat et permet triar i ordenar els còdecs de maquinari.';

  @override
  String get adminTranscodingHwDecoders =>
      'Descodificadors de maquinari preferits';

  @override
  String get adminTranscodingHwEncoders =>
      'Codificadors de maquinari preferits';

  @override
  String get adminTranscodingTempPathHelp =>
      'On el transcodificador desa els fitxers de treball. Deixa-ho buit per utilitzar la carpeta de dades del servidor.';

  @override
  String get adminTranscodingThrottleHelp =>
      'Alenteix la transcodificació quan ja hi ha prou memòria intermèdia, per reduir l\'ús de la CPU.';

  @override
  String get adminTranscodingDownmixHelp =>
      'Augmenta el volum quan es fa downmix de l\'àudio. 1 manté el volum original.';

  @override
  String get adminTranscodingFontExtraction =>
      'Permet l\'extracció de tipus de lletra al moment';

  @override
  String get adminTranscodingMaxResolution =>
      'Resolució màxima de transcodificació';

  @override
  String get adminTranscodingMaxResolutionHelp =>
      'Un límit per a totes les transcodificacions, independentment de la qualitat que demani l\'aplicació.';

  @override
  String get adminTranscodingToneMapSoftware =>
      'Mapatge de tons a les transcodificacions per programari';

  @override
  String get adminTranscodingToneMapHardware =>
      'Mapatge de tons a les transcodificacions per maquinari';

  @override
  String get adminTranscodingToneMapHelp =>
      'Evita que el vídeo HDR es vegi fosc i esvaït quan es transcodifica.';

  @override
  String get adminNetworkingLocalAddress => 'Adreça IP local';

  @override
  String get adminNetworkingLocalAddressHelp =>
      'L\'adreça local que el servidor dona a les aplicacions. Deixa-ho buit per detectar-la automàticament.';

  @override
  String get adminNetworkingBehindProxy => 'Un proxy invers gestiona l\'HTTPS';

  @override
  String get adminNetworkingExternalDomain => 'Domini extern';

  @override
  String get adminNetworkingExternalDomainHelp =>
      'Un domini o nom de DNS dinàmic per a les connexions remotes, sense el protocol ni el port. Cal per a un certificat personalitzat.';

  @override
  String get adminNetworkingUpnp => 'Activa l\'assignació automàtica de ports';

  @override
  String get adminNetworkingUpnpHelp =>
      'Intenta assignar el port públic al port local amb UPnP. Alguns encaminadors no ho admeten.';

  @override
  String get adminNetworkingProxyHeaders =>
      'Llegeix les capçaleres del proxy per obtenir les adreces dels clients';

  @override
  String get adminNetworkingProxyHeadersHelp =>
      'Utilitza capçaleres com X-Forwarded-For per trobar l\'adreça de cada client. Activa-ho només darrere d\'un proxy invers.';

  @override
  String get adminNetworkingProxyHeadersRemote =>
      'Només quan contenen adreces remotes';

  @override
  String get adminNetworkingIpv4Only =>
      'Utilitza IPv4 per a les sol·licituds sortints';

  @override
  String get adminNetworkingIpv4OnlyHelp =>
      'Per quan no es pot accedir als proveïdors de metadades i altres serveis per IPv6.';

  @override
  String get adminOnePerLine => 'Un per línia';

  @override
  String get adminStreamingStreamLimit => 'Màxim de fluxos de vídeo simultanis';

  @override
  String get adminStreamingStreamLimitHelp =>
      'Quants vídeos es poden reproduir alhora a tot el servidor. 0 vol dir sense límit.';

  @override
  String get adminSyncJobsConversions => 'Tasques de conversió';

  @override
  String get adminSyncJobsDownloads => 'Tasques de baixada';

  @override
  String get adminSyncJobsEmpty => 'Cap tasca';

  @override
  String get adminSyncJobCancel => 'Cancel·la la tasca';

  @override
  String adminSyncJobCancelConfirm(String name) {
    return 'Vols cancel·lar $name i treure-la de la llista?';
  }

  @override
  String get adminSyncJobConverting => 'S\'està convertint';

  @override
  String get adminSyncJobReady => 'A punt per transferir';

  @override
  String get adminSyncJobTransferring => 'S\'està transferint';

  @override
  String get adminSyncJobCompletedWithError => 'Completada amb errors';

  @override
  String adminSyncJobItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elements',
      one: '1 element',
    );
    return '$_temp0';
  }

  @override
  String get adminDrawerDatabase => 'Base de dades';

  @override
  String get adminPageDescDatabase => 'Mida de la memòria cau i manteniment';

  @override
  String get adminDatabaseWarning =>
      'Són opcions avançades. Deixa-les amb els valors per defecte tret que tinguis un motiu per canviar-les.';

  @override
  String get adminDatabaseCacheSize =>
      'Mida de la memòria cau de la base de dades (MB)';

  @override
  String get adminDatabaseCacheSizeHelp =>
      'Quina part de cada fitxer de base de dades manté el servidor a la memòria. Més memòria pot fer el servidor més ràpid. S\'aplica després d\'un reinici.';

  @override
  String get adminDatabaseOptimize =>
      'Optimitza la base de dades quan el servidor s\'aturi';

  @override
  String get adminDatabaseOptimizeHelp =>
      'Normalment no fa res, però de tant en tant executa una anàlisi que ajuda les consultes del servidor. Les aturades poden trigar més.';

  @override
  String get adminDatabaseAnalysisLimit => 'Límit de files de l\'anàlisi';

  @override
  String get adminDatabaseAnalysisLimitHelp =>
      'Aproximadament quantes files de cada índex llegeix el pas d\'optimització. Més files funcionen millor, però poden alentir les aturades.';

  @override
  String get adminDatabaseVacuum =>
      'Compacta la base de dades en el proper inici';

  @override
  String get adminDatabaseVacuumHelp =>
      'Reconstrueix el fitxer de la base de dades perquè ocupi el mínim espai, cosa que pot millorar el rendiment. El servidor no es pot utilitzar mentre s\'executa i no mostra cap progrés, així que no el tanquis a la força. Es torna a desactivar sol després d\'aquell inici.';

  @override
  String get adminDrawerCinemaIntros => 'Introduccions de cinema';

  @override
  String get adminPageDescCinemaIntros =>
      'Tràilers i introduccions abans de la reproducció';

  @override
  String get adminCinemaIntrosPlayBefore => 'Reprodueix introduccions abans de';

  @override
  String get adminCinemaIntrosUpcoming =>
      'Inclou tràilers de pel·lícules noves i properes';

  @override
  String get adminCinemaIntrosOlder =>
      'Inclou tràilers de pel·lícules més antigues';

  @override
  String get adminCinemaIntrosLibrary =>
      'Inclou tràilers de pel·lícules de les meves biblioteques';

  @override
  String get adminCinemaIntrosLibraryHelp =>
      'Cal tenir configurats tràilers locals.';

  @override
  String get adminCinemaIntrosCount => 'Nombre de tràilers per reproduir';

  @override
  String get adminCinemaIntrosParental => 'Control parental intel·ligent';

  @override
  String get adminCinemaIntrosParentalHelp =>
      'Només tria tràilers amb una classificació igual o inferior a la del que s\'està mirant.';

  @override
  String get adminCinemaIntrosUnwatchedOnly =>
      'Reprodueix introduccions només abans de contingut sense veure';

  @override
  String get adminCinemaIntrosSimilarOnly =>
      'Reprodueix només tràilers semblants al que s\'està mirant';

  @override
  String get adminCinemaIntrosSimilarOnlyHelp =>
      'Segons els gèneres, les etiquetes, els estudis, etc. que tinguin en comú.';

  @override
  String get adminCinemaIntrosCustom => 'Introduccions personalitzades';

  @override
  String get adminCinemaIntrosCustomPath =>
      'Carpeta d\'introduccions personalitzades';

  @override
  String get adminCinemaIntrosCustomPathHelp =>
      'Una carpeta de vídeos. Se\'n tria un a l\'atzar i es reprodueix després dels tràilers.';

  @override
  String get adminCinemaIntrosCodecPath => 'Carpeta d\'introduccions de còdec';

  @override
  String get adminCinemaIntrosCodecPathHelp =>
      'Una carpeta de vídeos. Abans de la pel·lícula es reprodueix el que tingui un nom de fitxer que coincideixi amb el còdec de vídeo, el còdec d\'àudio, el perfil d\'àudio o una etiqueta.';

  @override
  String get adminDrawerDlna => 'DLNA';

  @override
  String get adminPageDescDlna => 'Play To i el servidor DLNA';

  @override
  String get adminDlnaPlayTo => 'Activa DLNA Play To';

  @override
  String get adminDlnaPlayToHelp =>
      'Emby pot trobar dispositius a la teva xarxa i controlar-los a distància.';

  @override
  String get adminDlnaServer => 'Activa el servidor DLNA';

  @override
  String get adminDlnaServerHelp =>
      'Permet que el servidor transmeti mitjans a dispositius DLNA.';

  @override
  String get adminDlnaDefaultUser => 'Usuari per defecte';

  @override
  String get adminDlnaDefaultUserHelp =>
      'L\'usuari les biblioteques del qual veuen els dispositius connectats. Un perfil de dispositiu ho pot substituir.';

  @override
  String get adminDlnaDebugLog => 'Activa el registre de depuració de DLNA';

  @override
  String get adminDlnaDebugLogHelp =>
      'Genera fitxers de registre grans. Activa-ho només mentre resols problemes.';

  @override
  String get adminDrawerCameraUpload => 'Pujada des de la càmera';

  @override
  String get adminPageDescCameraUpload => 'On es desen les fotos dels telèfons';

  @override
  String get adminCameraUploadPath => 'Carpeta de pujada des de la càmera';

  @override
  String get adminCameraUploadPathHelp =>
      'Deixa-ho en blanc per utilitzar la carpeta per defecte. Una carpeta personalitzada també s\'ha d\'afegir com a biblioteca.';

  @override
  String get adminCameraUploadSubfolders =>
      'Crea una subcarpeta per a cada dispositiu';

  @override
  String get adminDrawerConversions => 'Conversions';

  @override
  String get adminPageDescConversions => 'Mitjans convertits i baixades';

  @override
  String get adminConversionsTempPath => 'Carpeta de fitxers temporals';

  @override
  String get adminConversionsTempPathHelp =>
      'On es desen els mitjans mentre es converteixen.';

  @override
  String get adminConversionsFullSpeed => 'Converteix a màxima velocitat';

  @override
  String get adminConversionsFullSpeedHelp =>
      'Per defecte, les conversions s\'executen lentament per mantenir la càrrega baixa.';

  @override
  String get adminDrawerPremiere => 'Emby Premiere';

  @override
  String get adminPageDescPremiere => 'Estat de la llicència i clau';

  @override
  String get adminPremiereActive => 'Premiere està actiu en aquest servidor.';

  @override
  String get adminPremiereInactive =>
      'Aquest servidor no té cap clau de Premiere.';

  @override
  String get adminPremiereKeyInvalid =>
      'Hi ha una clau definida, però no està activa. Potser està mal escrita o ha caducat.';

  @override
  String get adminPremiereCurrentKey => 'Clau actual';

  @override
  String get adminPremiereNewKey => 'Clau nova';

  @override
  String get adminPremiereNewKeyHint =>
      'Enganxa la clau del correu electrònic d\'Emby Premiere.';

  @override
  String get adminPremiereSaveKey => 'Desa la clau';

  @override
  String get adminPremiereRemoveKey => 'Elimina la clau';

  @override
  String get adminPremiereKeyRejected =>
      'Emby ha desat la clau, però no l\'ha acceptada.';

  @override
  String get adminPremiereLoadFailed =>
      'No s\'ha pogut carregar l\'estat de Premiere';

  @override
  String get embyPremiereRequiredTitle => 'Cal Emby Premiere';

  @override
  String get embyPremiereRequiredBody =>
      'Això necessita una subscripció activa a Emby Premiere al servidor.';

  @override
  String get embyPremiereRequiredSaveBody =>
      'Això necessita una subscripció activa a Emby Premiere. Emby conserva la configuració, però no la farà servir fins que Premiere estigui actiu.';

  @override
  String get embyPremiereLearnMore => 'Més informació';

  @override
  String get embyPremiereSaveAnyway => 'Desa igualment';

  @override
  String get embyPremiereEnterKey => 'Introdueix la clau';

  @override
  String get adminPremiereNote =>
      'Necessita Emby Premiere. El servidor conserva aquesta configuració, però no la farà servir fins que Premiere estigui actiu.';

  @override
  String adminExternalIdLabel(String name) {
    return 'ID de $name';
  }

  @override
  String get adminExternalIdTypePerson => 'Persona';

  @override
  String get adminExternalIdTypeArtist => 'Artista';

  @override
  String get adminExternalIdTypeAlbumArtist => 'Artista de l\'àlbum';

  @override
  String get adminExternalIdTypeOtherArtist => 'Altre artista';

  @override
  String get adminExternalIdTypeReleaseGroup => 'Grup de llançaments';

  @override
  String get adminExternalIdTypeBook => 'Llibre';

  @override
  String get adminPlaybackHwAccelWarning =>
      'L\'acceleració de maquinari pot ser inestable en alguns sistemes. Mantén actualitzats el sistema operatiu i els controladors de vídeo, i torna a posar-la a «Cap» si el vídeo deixa de reproduir-se.';

  @override
  String get adminLibMetadataChangeHelp =>
      'Els canvis a la configuració de metadades s\'apliquen al contingut nou. Per actualitzar el contingut existent, actualitza\'l des de la seva pàgina de detalls o actualitza la biblioteca.';

  @override
  String get adminLibFetcherSettings => 'Configuració dels recuperadors';

  @override
  String adminLibImageOptionsTitle(String type) {
    return 'Opcions d\'imatge per a $type';
  }

  @override
  String get adminLibFetchImages => 'Obtén les imatges';

  @override
  String get adminLibMaxBackdrops =>
      'Nombre màxim de telons de fons per element';

  @override
  String get adminLibMinBackdropWidth =>
      'Amplada mínima de baixada dels telons de fons';

  @override
  String get adminImageTypeArt => 'Clearart';

  @override
  String get adminImageTypeBox => 'Caixa';

  @override
  String get adminImageTypeBoxRear => 'Caixa (part posterior)';

  @override
  String get adminImageTypeDisc => 'Disc';

  @override
  String get adminImageTypeMenu => 'Menú';

  @override
  String get adminActivityMediaDetails => 'Detalls multimèdia';

  @override
  String get adminNetworkingOtherPublishedUriHint =>
      'p. ex. 192.168.1.0/24=http://192.168.1.5:8096';

  @override
  String get adminMetadataFieldOriginalLanguage => 'Idioma original';

  @override
  String get adminMetadataFieldDateAdded => 'Data d\'afegiment';

  @override
  String get adminMetadataFieldArtists => 'Artistes';

  @override
  String get adminMetadataFieldAlbumArtists => 'Artistes de l\'àlbum';

  @override
  String get adminMetadataFieldAlbum => 'Àlbum';

  @override
  String get adminMetadataFieldSeriesName => 'Nom de la sèrie';

  @override
  String get adminMetadataFieldEpisodeNumber => 'Número d\'episodi';

  @override
  String get adminMetadataFieldSeasonNumber => 'Número de temporada';

  @override
  String get adminMetadataFieldTrackNumber => 'Número de pista';

  @override
  String get adminMetadataFieldDiscNumber => 'Número de disc';

  @override
  String get adminMetadataFieldAirTime => 'Hora d\'emissió';

  @override
  String get adminMetadataFieldRuntime => 'Duració en minuts';

  @override
  String get adminMetadataFieldPlaceOfBirth => 'Lloc de naixement';

  @override
  String get adminMetadataFieldBirthDate => 'Data de naixement';

  @override
  String get adminMetadataFieldBirthYear => 'Any de naixement';

  @override
  String get adminMetadataFieldDeathDate => 'Data de defunció';

  @override
  String get adminMetadataFieldAspectRatio => 'Relació d\'aspecte original';

  @override
  String get adminMetadataFieldAirsBeforeSeason =>
      'S\'emet abans de la temporada';

  @override
  String get adminMetadataFieldAirsAfterSeason =>
      'S\'emet després de la temporada';

  @override
  String get adminMetadataFieldAirsBeforeEpisode =>
      'S\'emet abans de l\'episodi';

  @override
  String get adminMetadataNamesHelp => 'Separa els noms amb un punt i coma.';

  @override
  String get adminMetadataSectionRatings => 'Valoracions';

  @override
  String get adminMetadataItemLocked =>
      'Les metadades d\'aquest element estan bloquejades. Desbloqueja-les abans d\'identificar-lo.';

  @override
  String get adminMetadataNameOrIdRequired =>
      'Introdueix un nom o un identificador extern.';

  @override
  String get adminLibMetadataReaders => 'Lectors de metadades';

  @override
  String adminLibSimilarProvidersFor(String type) {
    return 'Proveïdors d\'elements similars: $type';
  }

  @override
  String get adminLibMediaSegmentProviders =>
      'Proveïdors de segments multimèdia';

  @override
  String get adminLibEnableLibrary => 'Activa la biblioteca';

  @override
  String get adminLibEnableLibraryHelp =>
      'Si desactives la biblioteca, s\'amagarà de totes les vistes d\'usuari.';

  @override
  String get adminLibSaveLyricsWithMedia =>
      'Desa les lletres a les carpetes multimèdia';

  @override
  String get adminLibUseCustomTagDelimiters =>
      'Utilitza un delimitador d\'etiquetes personalitzat';

  @override
  String get adminLibCustomTagDelimiters =>
      'Delimitador d\'etiquetes personalitzat';

  @override
  String get adminLibCustomTagDelimitersHelp =>
      'Caràcters que es tracten com a delimitadors que separen etiquetes.';

  @override
  String get adminLibDelimiterWhitelist => 'Llista blanca del delimitador';

  @override
  String get adminLibDelimiterWhitelistHelp =>
      'Elements que no s\'han de dividir en etiquetes, un per línia.';

  @override
  String get adminLibDownloadLanguages => 'Idiomes de baixada';

  @override
  String get adminLibraryFolderRequired =>
      'Afegeix com a mínim una carpeta a aquesta biblioteca.';

  @override
  String get adminRenameLibraryWarning =>
      'Si canvies el nom d\'una biblioteca, se\'n perden totes les metadades. Procedeix amb precaució.';

  @override
  String adminDeleteLibraryConfirm(String name) {
    return 'Vols eliminar la biblioteca \"$name\"? Els fitxers del disc no se suprimeixen.';
  }

  @override
  String get adminDeleteLibraryLocations =>
      'Aquestes ubicacions multimèdia s\'eliminaran de la biblioteca:';

  @override
  String get adminRefreshMode => 'Mode d\'actualització';

  @override
  String get adminRefreshModeScan => 'Cerca fitxers nous i actualitzats';

  @override
  String get adminRefreshModeMissing => 'Cerca metadades que falten';

  @override
  String get adminReplaceTrickplayImages =>
      'Substitueix les imatges de trickplay existents';

  @override
  String get adminRefreshDialogHelp =>
      'Les metadades s\'actualitzen segons la configuració i els serveis d\'internet activats al tauler de control.';

  @override
  String adminActivityCount(String shown, String total) {
    return '$shown de $total';
  }

  @override
  String get adminLiveTvTabSources => 'Sintonitzadors i guia';

  @override
  String get adminLiveTvTabRecordings => 'Enregistraments';

  @override
  String get adminLiveTvAddTuner => 'Afegeix un dispositiu sintonitzador';

  @override
  String get adminLiveTvEditTuner => 'Edita el dispositiu sintonitzador';

  @override
  String get adminLiveTvTunerType => 'Tipus de sintonitzador';

  @override
  String get adminLiveTvDetectDevices => 'Detecta els meus dispositius';

  @override
  String get adminLiveTvNoNewDevices => 'No s\'han trobat dispositius nous';

  @override
  String get adminLiveTvDrmNote => 'Els canals amb DRM no s\'importaran.';

  @override
  String get adminLiveTvTunerSaved => 'S\'ha desat el sintonitzador';

  @override
  String get adminLiveTvDeleteTuner => 'Suprimeix el dispositiu sintonitzador';

  @override
  String get adminLiveTvDeleteTunerConfirm =>
      'Segur que vols suprimir aquest dispositiu sintonitzador?';

  @override
  String get adminLiveTvDeleteProvider => 'Suprimeix el proveïdor de guia';

  @override
  String get adminLiveTvDeleteProviderConfirm =>
      'Segur que vols suprimir aquest proveïdor de guia?';

  @override
  String get adminLiveTvProviderSaved => 'S\'ha desat el proveïdor de guia';

  @override
  String get adminLiveTvAddProvider => 'Afegeix un proveïdor';

  @override
  String get adminLiveTvRefreshGuide => 'Actualitza les dades de la guia';

  @override
  String get adminLiveTvMapChannels => 'Assigna els canals';

  @override
  String get adminLiveTvNoTunerChannels =>
      'No s\'han trobat canals del sintonitzador';

  @override
  String get adminLiveTvXmltvPathHelp =>
      'Camí o URL d\'un fitxer XMLTV. El servidor el llegeix i en comprova les actualitzacions. Ets responsable de crear i actualitzar el fitxer.';

  @override
  String adminLiveTvSdCreateAccount(String url) {
    return 'Crea un compte a $url';
  }

  @override
  String get adminLiveTvSdSignIn => 'Inicia la sessió';

  @override
  String get adminLiveTvSdLineup => 'Graella de canals';

  @override
  String get adminLiveTvSdSelectLineup =>
      'Selecciona una graella de canals. Si no n\'hi ha cap a la llista, comprova el nom d\'usuari, la contrasenya i el codi postal.';

  @override
  String get adminLiveTvGuideDays =>
      'Nombre de dies de dades de la guia que es baixen';

  @override
  String get adminLiveTvGuideDaysHelp =>
      'Amb més dies pots programar amb més antelació i veure més programació, però la baixada triga més. Automàtic tria un valor segons el nombre de canals.';

  @override
  String get adminLiveTvRecordingPath => 'Camí d\'enregistrament predeterminat';

  @override
  String get adminLiveTvRecordingPathHelp =>
      'On es desen els enregistraments. Si és buit, s\'utilitza la carpeta de dades de programa del servidor.';

  @override
  String get adminLiveTvStartWhenPossible => 'Comença quan sigui possible';

  @override
  String get adminLiveTvStopWhenPossible => 'Atura quan sigui possible';

  @override
  String get adminLiveTvMinutesBefore => 'minuts abans';

  @override
  String get adminLiveTvMinutesAfter => 'minuts després';

  @override
  String get adminLiveTvSectionGuide => 'Dades de la guia';

  @override
  String get adminLiveTvSectionDefaultRecording =>
      'Configuració d\'enregistrament predeterminada';

  @override
  String get adminLiveTvSectionMetadata => 'Metadades dels enregistraments';

  @override
  String adminUserLastActivity(String time) {
    return 'Última activitat $time';
  }

  @override
  String get adminCurrentPassword => 'Contrasenya actual';

  @override
  String get adminChannelAccess => 'Accés als canals';

  @override
  String get adminDeviceAccess => 'Accés als dispositius';

  @override
  String get adminDeleteFromAllLibraries => 'Totes les biblioteques';

  @override
  String get adminUserDisabledBanner =>
      'Aquest usuari està desactivat. Desmarca «Desactivat» a «Permisos» perquè pugui tornar a iniciar la sessió.';

  @override
  String get adminNewPasswordEmpty => 'La contrasenya nova no pot estar buida';

  @override
  String get adminScheduleStartBeforeEnd =>
      'L\'hora d\'inici ha de ser anterior a l\'hora de finalització';

  @override
  String get adminDashboardAlerts => 'Alertes';

  @override
  String get adminSessionGoHome => 'Ves a la pantalla d\'inici';

  @override
  String get adminPlayMethodRemux => 'Remuxatge';

  @override
  String get adminPlayMethodDirectStream => 'Transmissió directa';

  @override
  String get adminPlayMethodDirectPlay => 'Reproducció directa';

  @override
  String get adminLogLevelTrace => 'Traça';

  @override
  String get adminLogLevelDebug => 'Depuració';

  @override
  String get adminLogLevelInformation => 'Informació';

  @override
  String get adminLogLevelWarning => 'Advertiment';

  @override
  String get adminLogLevelError => 'Error';

  @override
  String get adminLogLevelCritical => 'Crític';

  @override
  String get adminLogLevelNone => 'Cap';

  @override
  String get adminActivityAllUsers => 'Tots els usuaris';

  @override
  String adminTaskLastRan(String time, String duration) {
    return 'Última execució $time, amb una durada de $duration.';
  }

  @override
  String get adminTaskResultFailed => 'Ha fallat';

  @override
  String get adminTaskResultCancelled => 'S\'ha cancel·lat';

  @override
  String get adminTaskResultAborted =>
      'S\'ha interromput per l\'aturada del servidor';

  @override
  String adminDurationSecondsShort(String seconds) {
    return '$seconds s';
  }

  @override
  String get adminDeleteTaskTrigger => 'Suprimeix el disparador de la tasca';

  @override
  String get adminDeleteTaskTriggerConfirm =>
      'Segur que vols suprimir aquest disparador de la tasca?';

  @override
  String adminTaskTriggerEveryMinutes(String minutes) {
    return 'Cada $minutes minuts';
  }

  @override
  String adminTaskTriggerEveryHours(String hours) {
    return 'Cada $hours hores';
  }

  @override
  String adminTaskMinutesValue(String minutes) {
    return '$minutes minuts';
  }

  @override
  String adminTaskHoursValue(String hours) {
    return '$hours hores';
  }

  @override
  String get adminTimeLimitHours => 'Límit de temps (hores)';

  @override
  String get adminTranscodingDecodingFor =>
      'Activa la descodificació de maquinari per a';

  @override
  String get adminTranscodingThreadCountHelp =>
      'El nombre màxim de fils que pot fer servir una transcodificació. Amb menys fils es redueix l\'ús de la CPU, però pot ser massa lent per a una reproducció fluida.';

  @override
  String get adminTranscodingThreadMax => 'Màxim';

  @override
  String get adminTranscodingFfmpegPath => 'Camí de l\'FFmpeg';

  @override
  String get adminTranscodingFfmpegPathHelp =>
      'L\'FFmpeg que executa el servidor. Es configura al servidor, no aquí.';

  @override
  String get adminTranscodingAudioSeek =>
      'Estratègia de desplaçament de l\'àudio';

  @override
  String get adminTranscodingAudioSeekHelp =>
      'Com gestiona el servidor l\'àudio quan et desplaces en un flux HLS.';

  @override
  String get adminTranscodingTrimCopiedAudio => 'Retalla l\'àudio copiat';

  @override
  String get adminTranscodingTranscodeAudio => 'Transcodifica l\'àudio';

  @override
  String get adminResumeMinAudiobookMinutes =>
      'Temps mínim per reprendre audiollibres (minuts)';

  @override
  String get adminResumeMinAudiobookHelp =>
      'Els audiollibres aturats abans d\'aquest temps compten com a no reproduïts.';

  @override
  String get adminResumeAudiobookRemaining =>
      'Minuts restants d\'un audiollibre per poder-lo reprendre';

  @override
  String get adminResumeAudiobookRemainingHelp =>
      'Els audiollibres aturats amb menys d\'aquests minuts per acabar compten com a reproduïts.';

  @override
  String get adminBrandingSplashSection => 'Pantalla de presentació';

  @override
  String get adminBrandingSectionWebClient => 'Client web';

  @override
  String get adminBrandingSplashSizeHint =>
      'Les imatges personalitzades han de tenir una relació d\'aspecte de 16x9 i una mida mínima de 1920x1080.';

  @override
  String get adminNetworkingSectionServerAddress =>
      'Configuració de l\'adreça del servidor';

  @override
  String get adminNetworkingSectionHttps => 'Configuració d\'HTTPS';

  @override
  String get adminNetworkingSectionRemoteAccess =>
      'Configuració de l\'accés remot';

  @override
  String get adminNetworkingSectionIpProtocols => 'Protocols IP';

  @override
  String get adminNetworkingSectionDiscovery => 'Descobriment de xarxa';

  @override
  String get adminNetworkingSectionFirewall =>
      'Configuració del tallafoc i del proxy';

  @override
  String get adminNetworkingLocalHttpPort => 'Número de port HTTP local';

  @override
  String get adminNetworkingLocalHttpPortHelp =>
      'Número de port TCP del servidor HTTP.';

  @override
  String get adminNetworkingEnableHttpsHelp =>
      'Escolta al port HTTPS. Perquè tingui efecte, també cal configurar un certificat vàlid.';

  @override
  String get adminNetworkingLocalHttpsPort => 'Número de port HTTPS local';

  @override
  String get adminNetworkingLocalHttpsPortHelp =>
      'Número de port TCP del servidor HTTPS.';

  @override
  String get adminNetworkingBaseUrlHelp =>
      'Afegeix un subdirectori a l\'URL del servidor, per exemple https://example.com/jellyfin.';

  @override
  String get adminNetworkingBindAddress =>
      'Vincula a una adreça de xarxa local';

  @override
  String get adminNetworkingBindAddressHelp =>
      'Substitueix l\'adreça IP local del servidor HTTP. Deixa-ho buit per vincular-lo a totes les adreces. Cal reiniciar per aplicar el canvi.';

  @override
  String get adminNetworkingLanNetworksHelp =>
      'Adreces IP o entrades IP/màscara de xarxa de les xarxes que es tracten com a locals per als límits d\'amplada de banda i d\'accés remot. Deixa-ho buit per tractar totes les adreces RFC1918 com a locals.';

  @override
  String get adminNetworkingKnownProxiesHelp =>
      'Adreces IP o noms d\'amfitrió dels proxies que hi ha davant d\'aquest servidor. Cal per llegir les capçaleres X-Forwarded-For. Cal reiniciar per aplicar el canvi.';

  @override
  String get adminNetworkingCustomCertPath =>
      'Camí del certificat SSL personalitzat';

  @override
  String get adminNetworkingCertPathHelp =>
      'Camí a un fitxer PKCS #12 amb un certificat i una clau privada, per a TLS en un domini personalitzat.';

  @override
  String get adminNetworkingCertPasswordHelp =>
      'Introdueix la contrasenya si el certificat en necessita una.';

  @override
  String get adminNetworkingAllowRemote =>
      'Permet les connexions remotes a aquest servidor';

  @override
  String get adminNetworkingAllowRemoteHelp =>
      'Si està desactivat, es bloquegen totes les connexions remotes.';

  @override
  String get adminNetworkingRemoteIpFilterHelp =>
      'Adreces IP o entrades IP/màscara de xarxa de xarxes remotes. Deixa-ho buit per permetre totes les adreces remotes.';

  @override
  String get adminNetworkingRemoteIpFilterMode =>
      'Mode del filtre d\'adreces IP remotes';

  @override
  String get adminNetworkingPublicHttpPortHelp =>
      'El port públic assignat al port HTTP local.';

  @override
  String get adminNetworkingPublicHttpsPortHelp =>
      'El port públic assignat al port HTTPS local.';

  @override
  String get adminNetworkingAutoDiscoveryLabel =>
      'Activa el descobriment automàtic';

  @override
  String get adminNetworkingAutoDiscoveryHelp =>
      'Permet que les aplicacions trobin aquest servidor al port UDP 7359.';

  @override
  String get adminNetworkingSamePublishedUri =>
      'Utilitza el mateix URI publicat del servidor per a l\'accés intern i extern';

  @override
  String get adminNetworkingPublishedUri => 'URI publicat del servidor';

  @override
  String get adminNetworkingPublishedUriHelp =>
      'Substitueix l\'URI que proporciona el servidor, segons la interfície o l\'adreça IP del client.';

  @override
  String get adminNetworkingInternalUri => 'URI intern';

  @override
  String get adminNetworkingInternalUriHelp =>
      'URI publicat del servidor per a l\'accés intern.';

  @override
  String get adminNetworkingExternalUri => 'URI extern';

  @override
  String get adminNetworkingExternalUriHelp =>
      'URI publicat del servidor per a l\'accés extern.';

  @override
  String get adminNetworkingOtherPublishedUris => 'Altres URI publicats';

  @override
  String get adminNetworkingOtherPublishedUrisHelp =>
      'URI per a una subxarxa o interfície, escrits com a subxarxa=URI.';

  @override
  String get adminBackupsHelp =>
      'Crea i restaura instantànies del servidor. Poden incloure la base de dades, les metadades, els subtítols i les imatges de trickplay.';

  @override
  String get adminBackupDisclaimer =>
      'Segons la mida de la biblioteca, la còpia de seguretat pot trigar una estona.';

  @override
  String get adminBackupTasksWarningTitle =>
      'Hi ha tasques programades en execució';

  @override
  String get adminBackupTasksWarning =>
      'Atura aquestes tasques o espera que acabin abans de crear una còpia de seguretat.';

  @override
  String get adminBackupArchiveNotFound =>
      'El servidor no ha trobat aquest arxiu de còpia de seguretat.';

  @override
  String get adminRestoreInProgress => 'Restauració en curs';

  @override
  String get adminRestoreWaitingForServer =>
      'S\'està esperant que el servidor torni a estar disponible.';

  @override
  String get adminRestoreSucceeded => 'Restauració completada';

  @override
  String get adminLogWatch => 'Segueix';

  @override
  String get adminLogStopWatching => 'Deixa de seguir';

  @override
  String get adminPluginInstallConfirmTitle =>
      'Confirma la instal·lació del connector';

  @override
  String get adminPluginInstallDisclaimer =>
      'Instal·lar un connector de tercers comporta riscos. Pot contenir codi inestable o maliciós, i pot canviar en qualsevol moment. Instal·la només connectors d\'autors de confiança i assabenta\'t del que poden fer, com ara consultar serveis externs, alentir les exploracions de la biblioteca o afegir feina en segon pla.';

  @override
  String get adminGroupOverview => 'Visió general';

  @override
  String get adminGroupLibrary => 'Biblioteca';

  @override
  String get adminGroupPlayback => 'Reproducció';

  @override
  String get adminGroupPeople => 'Persones';

  @override
  String get adminGroupSystem => 'Sistema';

  @override
  String get adminAreasLabel => 'Àrees d\'administració';

  @override
  String get adminPagesLabel => 'Pàgines';

  @override
  String get adminPageDescDashboard =>
      'Estat del servidor, sessions i activitat recent';

  @override
  String get adminPageDescAnalytics =>
      'Mida de les biblioteques, còdecs i formats';

  @override
  String get adminPageDescActivity => 'Tot el que ha passat al servidor';

  @override
  String get adminPageDescTasks =>
      'Exploracions, neteges i els seus disparadors';

  @override
  String get adminPageDescLibraries =>
      'Carpetes, escàners i recuperadors de metadades';

  @override
  String get adminPageDescDisplay =>
      'Com es mostren les biblioteques als usuaris';

  @override
  String get adminPageDescMetadata => 'Idioma, país i imatges predeterminats';

  @override
  String get adminPageDescNfo => 'Lectura i desament de fitxers NFO de Kodi';

  @override
  String get adminPageDescLiveTv =>
      'Sintonitzadors, dades de la guia i enregistraments';

  @override
  String get adminPageDescTranscoding =>
      'Acceleració de maquinari, codificadors, mapatge de tons';

  @override
  String get adminPageDescResume =>
      'Quan es considera que un element s\'ha començat o reproduït';

  @override
  String get adminPageDescStreaming => 'Límit de taxa de bits remota';

  @override
  String get adminPageDescTrickplay =>
      'Miniatures de previsualització en desplaçar-se';

  @override
  String get adminPageDescUsers => 'Comptes, accés i control parental';

  @override
  String get adminPageDescDevices =>
      'Dispositius amb la sessió iniciada i els seus noms';

  @override
  String get adminPageDescApiKeys => 'Claus per a aplicacions i scripts';

  @override
  String get adminPageDescSettings =>
      'Nom del servidor, idioma, camins, rendiment';

  @override
  String get adminPageDescBranding =>
      'Missatge d\'inici de sessió, CSS personalitzat, pantalla de presentació';

  @override
  String get adminPageDescNetworking => 'Ports, HTTPS, LAN i accés remot';

  @override
  String get adminPageDescPlugins => 'Connectors instal·lats i el catàleg';

  @override
  String get adminPageDescRepositories => 'D\'on provenen els connectors';

  @override
  String get adminPageDescBackups =>
      'Crea i restaura còpies de seguretat del servidor';

  @override
  String get adminPageDescLogs => 'Fitxers de registre del servidor';

  @override
  String adminSearchSettingsHint(int count) {
    return 'Cerca entre $count opcions';
  }

  @override
  String get adminSearchNoResults => 'Cap opció coincideix';

  @override
  String get adminSearchClear => 'Esborra la cerca';

  @override
  String get adminUnsavedChanges => 'Canvis sense desar';

  @override
  String get adminDiscard => 'Descarta';

  @override
  String get adminLeaveTitle => 'Vols descartar els canvis no desats?';

  @override
  String get adminLeaveMessage =>
      'Els canvis d\'aquesta pàgina encara no s\'han desat.';

  @override
  String get adminKeepEditing => 'Continua editant';

  @override
  String get adminDashboardLoadFailed => 'No s\'ha pogut carregar el tauler';

  @override
  String get adminMediaOverview => 'Visió general dels mitjans';

  @override
  String get adminMediaTotalsError =>
      'No s\'han pogut carregar els totals dels mitjans del servidor.';

  @override
  String get adminMediaOverviewSubtitle =>
      'Una lectura ràpida de quant de contingut hi ha en aquest servidor.';

  @override
  String adminPluginUpdatesAvailable(int count) {
    return 'Actualitzacions del connector disponibles: $count';
  }

  @override
  String adminPluginsRequiringRestart(int count) {
    return 'Connectors que requereixen reinici: $count';
  }

  @override
  String adminFailedScheduledTasks(int count) {
    return 'Tasques programades fallides: $count';
  }

  @override
  String get analyticsMediaDistribution => 'Distribució de mitjans';

  @override
  String get analyticsVideoCodecs => 'Còdecs de vídeo';

  @override
  String get analyticsAudioCodecs => 'Còdecs d\'àudio';

  @override
  String get analyticsContainers => 'Contenidors';

  @override
  String get analyticsTopGenres => 'Gèneres principals';

  @override
  String get analyticsReleaseYears => 'Anys de llançament';

  @override
  String get analyticsContentRatings => 'Classificacions de contingut';

  @override
  String get analyticsRuntimeBuckets => 'Franges de duració';

  @override
  String get analyticsFileFormats => 'Formats de fitxer';

  @override
  String get analyticsNoData => 'No hi ha dades disponibles.';

  @override
  String get adminServerInfo => 'Informació del servidor';

  @override
  String get adminRestartPending => 'Reiniciar pendent';

  @override
  String get adminServerPaths => 'Rutes del servidor';

  @override
  String get adminServerActions => 'Accions del servidor';

  @override
  String get adminRestartServer => 'Reinicieu el servidor';

  @override
  String get adminShutdownServer => 'Apagar el servidor';

  @override
  String get adminLibraryScanStarted =>
      'S\'ha iniciat l\'exploració de la biblioteca';

  @override
  String errorGeneric(String error) {
    return 'Error: $error';
  }

  @override
  String get adminServerRebootInProgress => 'Reinici del servidor en curs';

  @override
  String get adminServerRebootMessage =>
      'S\'està reiniciant el servidor, reinicieu Moonfin';

  @override
  String get adminActiveSessions => 'Sessions actives';

  @override
  String get adminSessionsLoadFailed => 'No s\'han pogut carregar les sessions';

  @override
  String get adminNoActiveSessions => 'No hi ha sessions actives';

  @override
  String get adminRecentActivity => 'Activitat recent';

  @override
  String get adminNoRecentActivity => 'Cap activitat recent';

  @override
  String adminCommandFailed(String error) {
    return 'L\'ordre ha fallat: $error';
  }

  @override
  String get adminSendMessage => 'Enviar missatge';

  @override
  String get adminMessageTextHint => 'Text del missatge';

  @override
  String get adminSetVolume => 'Estableix el volum';

  @override
  String get sessionPrev => 'Anterior';

  @override
  String get sessionRewind => 'Rebobinar';

  @override
  String get sessionForward => 'Endavant';

  @override
  String get sessionNext => 'Següent';

  @override
  String get sessionVolumeDown => 'Vol -';

  @override
  String get sessionVolumeUp => 'Vol +';

  @override
  String get uhd4k => '4K';

  @override
  String get nowPlaying => 'Reproduint';

  @override
  String get volume => 'Volum';

  @override
  String get actions => 'Accions';

  @override
  String get videoCodec => 'Còdec de vídeo';

  @override
  String get audioCodec => 'Còdec d\'àudio';

  @override
  String get hwAccel => 'Accel. HW';

  @override
  String get completion => 'Finalització';

  @override
  String get adminClearDates => 'Dates clares';

  @override
  String get adminActivitySeverityAll => 'Totes les gravetats';

  @override
  String get adminActivityDateRange => 'Interval de dates';

  @override
  String adminActivityLoadFailed(String error) {
    return 'No s\'ha pogut carregar el registre d\'activitat: $error';
  }

  @override
  String get adminNoActivityEntries => 'No hi ha entrades d\'activitat';

  @override
  String get adminEditDeviceName => 'Edita el nom del dispositiu';

  @override
  String get adminCustomName => 'Nom personalitzat';

  @override
  String get adminDeviceNameUpdated =>
      'S\'ha actualitzat el nom del dispositiu';

  @override
  String adminDeviceUpdateFailed(String error) {
    return 'No s\'ha pogut actualitzar el dispositiu: $error';
  }

  @override
  String get adminDeleteDevice => 'Suprimeix el dispositiu';

  @override
  String get adminDeviceDeleted => 'S\'ha suprimit el dispositiu';

  @override
  String adminDeviceDeleteFailed(String error) {
    return 'No s\'ha pogut suprimir el dispositiu: $error';
  }

  @override
  String adminRemoveDeviceConfirm(String name) {
    return 'Vols eliminar el dispositiu «$name»? L\'usuari haurà d\'iniciar la sessió de nou en aquest dispositiu.';
  }

  @override
  String get adminDeleteAllDevices => 'Suprimeix tots els dispositius';

  @override
  String adminDeleteAllDevicesConfirm(int count) {
    return 'Vols eliminar $count dispositius? Els usuaris afectats hauran d\'iniciar la sessió de nou. El teu dispositiu actual no es veurà afectat.';
  }

  @override
  String get adminDevicesDeletedAll => 'S\'han eliminat els dispositius';

  @override
  String adminDevicesDeletedPartial(int count) {
    return 'S\'han eliminat alguns dispositius; $count no s\'han pogut eliminar.';
  }

  @override
  String get adminDevicesLoadFailed =>
      'No s\'han pogut carregar els dispositius';

  @override
  String get adminSearchDevices => 'Dispositius de cerca';

  @override
  String get adminThisDevice => 'Aquest dispositiu';

  @override
  String get adminEditName => 'Edita el nom';

  @override
  String get adminLibrariesLoadFailed =>
      'No s\'han pogut carregar les biblioteques';

  @override
  String get adminNoLibraries => 'No s\'ha configurat cap biblioteca';

  @override
  String get adminScanAllLibraries => 'Escaneja totes les biblioteques';

  @override
  String get adminAddLibrary => 'Afegeix biblioteca';

  @override
  String adminScanFailed(String error) {
    return 'No s\'ha pogut iniciar l\'exploració: $error';
  }

  @override
  String get adminRenameLibrary => 'Canvia el nom de la biblioteca';

  @override
  String get adminNewName => 'Nou nom';

  @override
  String adminLibraryRenamed(String name) {
    return 'S\'ha canviat el nom de la biblioteca a \"$name\"';
  }

  @override
  String adminRenameFailed(String error) {
    return 'No s\'ha pogut canviar el nom: $error';
  }

  @override
  String get adminDeleteLibrary => 'Suprimeix la biblioteca';

  @override
  String adminLibraryDeleted(String name) {
    return 'S\'ha suprimit la biblioteca \"$name\"';
  }

  @override
  String adminLibraryDeleteFailed(String error) {
    return 'No s\'ha pogut suprimir la biblioteca: $error';
  }

  @override
  String adminAddPathFailed(String error) {
    return 'No s\'ha pogut afegir el camí: $error';
  }

  @override
  String get adminRemovePath => 'Elimina el camí';

  @override
  String adminRemovePathConfirm(String path) {
    return 'Vols suprimir \"$path\" d\'aquesta biblioteca?';
  }

  @override
  String adminRemovePathFailed(String error) {
    return 'No s\'ha pogut eliminar el camí: $error';
  }

  @override
  String get adminLibraryLoadFailed => 'No s\'ha pogut carregar la biblioteca';

  @override
  String get adminNoMediaPaths => 'No s\'ha configurat cap camí multimèdia';

  @override
  String get adminAddPath => 'Afegeix un camí';

  @override
  String get adminBrowseFilesystem =>
      'Navega pel sistema de fitxers del servidor:';

  @override
  String get adminPreferredMetadataLanguage => 'Idioma de metadades preferit';

  @override
  String get adminMetadataLanguageHint => 'p. ex. en, de, fr';

  @override
  String get adminMetadataCountryCode => 'Codi de país de metadades';

  @override
  String get adminMetadataCountryHint => 'p. ex. EUA, DE, FR';

  @override
  String get adminLibraryTabPaths => 'Camins';

  @override
  String get adminLibraryTabOptions => 'Opcions';

  @override
  String get adminLibraryTabDownloaders => 'Descarregadors';

  @override
  String get adminLibMetadataSavers => 'Desadors de metadades';

  @override
  String get adminLibSubtitleDownloaders => 'Descarregadors de subtítols';

  @override
  String get adminLibLyricDownloaders => 'Descarregadors de lletres';

  @override
  String adminLibMetadataDownloadersFor(String type) {
    return 'Descarregadors de metadades: $type';
  }

  @override
  String adminLibImageFetchersFor(String type) {
    return 'Obtenidors d\'imatges: $type';
  }

  @override
  String get adminLibNoDownloaders =>
      'Aquest servidor no ofereix cap descarregador per a aquest tipus de biblioteca.';

  @override
  String get adminLibrarySectionGeneral => 'General';

  @override
  String get adminLibrarySectionMetadata => 'Metadades';

  @override
  String get adminLibrarySectionEmbedded => 'Informació incrustada';

  @override
  String get adminLibrarySectionSubtitles => 'Subtítols';

  @override
  String get adminLibrarySectionImages => 'Imatges';

  @override
  String get adminLibrarySectionSeries => 'Sèries';

  @override
  String get adminLibrarySectionMusic => 'Música';

  @override
  String get adminLibrarySectionMovies => 'Pel·lícules';

  @override
  String get adminLibRealtimeMonitor => 'Activa la supervisió en temps real';

  @override
  String get adminLibRealtimeMonitorHint =>
      'Detecta els canvis als fitxers i processa\'ls automàticament.';

  @override
  String get adminLibEnablePhotos => 'Mostra les fotos';

  @override
  String get adminLibSaveLocalMetadata =>
      'Desa les il·lustracions a les carpetes multimèdia';

  @override
  String get adminLibRefreshInterval => 'Actualització automàtica de metadades';

  @override
  String get adminLibRefreshNever => 'Mai';

  @override
  String get adminLibDefault => 'Predeterminat';

  @override
  String get adminLibDisplayTitle => 'Visualització';

  @override
  String get adminLibDisplaySection => 'Visualització de la biblioteca';

  @override
  String get adminLibFolderView =>
      'Mostra una vista de carpetes per veure les carpetes multimèdia simples';

  @override
  String get adminLibSpecialsInSeasons =>
      'Mostra els especials dins de les temporades en què es van emetre';

  @override
  String get adminLibGroupMovies => 'Agrupa les pel·lícules en col·leccions';

  @override
  String get adminLibGroupShows => 'Agrupa les sèries en col·leccions';

  @override
  String get adminLibExternalSuggestions =>
      'Mostra contingut extern als suggeriments';

  @override
  String get adminLibDateAddedSection => 'Comportament de la data d\'addició';

  @override
  String get adminLibDateAddedLabel => 'Utilitza la data d\'addició de';

  @override
  String get adminLibDateAddedImport => 'Data d\'exploració a la biblioteca';

  @override
  String get adminLibDateAddedFile => 'Data de creació del fitxer';

  @override
  String get adminLibMetadataTitle => 'Metadades i imatges';

  @override
  String get adminLibMetadataLangSection => 'Idioma preferit de les metadades';

  @override
  String get adminLibChaptersSection => 'Capítols';

  @override
  String get adminLibDummyChapterDuration =>
      'Durada dels capítols simulats (segons)';

  @override
  String get adminLibDummyChapterDurationHint =>
      'Durada dels capítols generats per al contingut que no en té. Estableix-ho a 0 per desactivar-ho.';

  @override
  String get adminLibChapterImageResolution =>
      'Resolució de les imatges dels capítols';

  @override
  String get adminLibNfoTitle => 'Configuració NFO';

  @override
  String get adminLibNfoHelp =>
      'Les metadades NFO són compatibles amb Kodi i clients similars. La configuració s\'aplica a totes les biblioteques que desen metadades NFO.';

  @override
  String get adminLibKodiUser =>
      'Usuari del qual es desaran les dades de visualització als fitxers NFO';

  @override
  String get adminLibSaveImagePaths =>
      'Desa els camins de les imatges als fitxers NFO';

  @override
  String get adminLibPathSubstitution =>
      'Activa la substitució de camins per als camins d\'imatge dels NFO';

  @override
  String get adminLibExtraThumbs =>
      'Copia les imatges d\'extrafanart a una carpeta extrathumbs';

  @override
  String get adminLibNone => 'Cap';

  @override
  String adminLibRefreshDays(int days) {
    return '$days dies';
  }

  @override
  String get adminLibEmbeddedTitles => 'Utilitza els títols incrustats';

  @override
  String get adminLibEmbeddedExtrasTitles =>
      'Utilitza els títols incrustats per als extres';

  @override
  String get adminLibEmbeddedEpisodeInfos =>
      'Utilitza la informació d\'episodi incrustada';

  @override
  String get adminLibAllowEmbeddedSubtitles =>
      'Permet els subtítols incrustats';

  @override
  String get adminLibEmbeddedAllowAll => 'Permet-ho tot';

  @override
  String get adminLibEmbeddedAllowText => 'Només text';

  @override
  String get adminLibEmbeddedAllowImage => 'Només imatge';

  @override
  String get adminLibEmbeddedAllowNone => 'Cap';

  @override
  String get adminLibSkipIfEmbeddedSubs =>
      'Omet la baixada si hi ha subtítols incrustats';

  @override
  String get adminLibSkipIfAudioMatches =>
      'Omet la baixada si la pista d\'àudio coincideix amb l\'idioma de baixada';

  @override
  String get adminLibRequirePerfectMatch =>
      'Exigeix una coincidència perfecta dels subtítols';

  @override
  String get adminLibSaveSubtitlesWithMedia =>
      'Desa els subtítols a les carpetes multimèdia';

  @override
  String get adminLibChapterImageExtraction =>
      'Extreu les imatges dels capítols';

  @override
  String get adminLibChapterImagesDuringScan =>
      'Extreu les imatges dels capítols durant l\'exploració de la biblioteca';

  @override
  String get adminLibTrickplayExtraction =>
      'Activa l\'extracció d\'imatges de trickplay';

  @override
  String get adminLibTrickplayDuringScan =>
      'Extreu les imatges de trickplay durant l\'exploració de la biblioteca';

  @override
  String get adminLibSaveTrickplayWithMedia =>
      'Desa les imatges de trickplay a les carpetes multimèdia';

  @override
  String get adminLibAutomaticSeriesGrouping =>
      'Combina automàticament les sèries repartides en diverses carpetes';

  @override
  String get adminLibSeasonZeroName =>
      'Nom que es mostra per a la temporada zero';

  @override
  String get adminLibLufsScan =>
      'Activa l\'anàlisi LUFS per a la normalització d\'àudio';

  @override
  String get adminLibPreferNonstandardArtist =>
      'Prefereix l\'etiqueta d\'artistes no estàndard';

  @override
  String get adminLibAutoAddToCollection =>
      'Afegeix automàticament les pel·lícules a les col·leccions';

  @override
  String get adminLibraryNameRequired =>
      'El nom de la biblioteca és obligatori';

  @override
  String adminLibraryCreateFailed(String error) {
    return 'No s\'ha pogut crear la biblioteca: $error';
  }

  @override
  String get adminLibraryName => 'Nom de la biblioteca';

  @override
  String get adminSelectedPaths => 'Camins seleccionats:';

  @override
  String get adminCreateLibrary => 'Crear biblioteca';

  @override
  String get paths => 'Camins:';

  @override
  String get adminDisableUser => 'Desactiva l\'usuari';

  @override
  String get adminEnableUser => 'Habilita l\'usuari';

  @override
  String adminDisableUserConfirm(String name) {
    return 'Vols desactivar $name? No podran iniciar la sessió.';
  }

  @override
  String adminEnableUserConfirm(String name) {
    return 'Habilitar $name? Podran tornar a iniciar la sessió.';
  }

  @override
  String adminUserDisabled(String name) {
    return 'Usuari \"$name\" desactivat';
  }

  @override
  String adminUserEnabled(String name) {
    return 'Usuari \"$name\" habilitat';
  }

  @override
  String adminUserPolicyUpdateFailed(String error) {
    return 'No s\'ha pogut actualitzar la política d\'usuari: $error';
  }

  @override
  String get adminUsersLoadFailed => 'No s\'han pogut carregar els usuaris';

  @override
  String get adminSearchUsers => 'Cerca usuaris';

  @override
  String get adminEditUser => 'Edita usuari';

  @override
  String get adminAddUser => 'Afegeix usuari';

  @override
  String adminUserCreateFailed(String error) {
    return 'No s\'ha pogut crear l\'usuari: $error';
  }

  @override
  String get adminCreateUser => 'Crea usuari';

  @override
  String get adminPasswordOptional => 'Contrasenya (opcional)';

  @override
  String get adminUsernameRequired => 'El nom d\'usuari no pot estar buit';

  @override
  String adminSaveFailed(String error) {
    return 'No s\'ha pogut desar: $error';
  }

  @override
  String get adminPasswordsMismatch => 'Les contrasenyes no coincideixen';

  @override
  String adminFailed(String error) {
    return 'Fallat: $error';
  }

  @override
  String get adminUserLoadFailed => 'No s\'ha pogut carregar l\'usuari';

  @override
  String get adminDeleteUser => 'Suprimeix l\'usuari';

  @override
  String get admin => 'Admin';

  @override
  String get adminFullAccessWarning =>
      'Els administradors tenen accés complet al servidor. Concediu amb precaució.';

  @override
  String get administrator => 'Administrador';

  @override
  String get adminHiddenUser => 'Usuari ocult';

  @override
  String get adminAllowMediaPlayback => 'Permet la reproducció multimèdia';

  @override
  String get adminAllowAudioTranscoding =>
      'Permet la transcodificació d\'àudio';

  @override
  String get adminAllowVideoTranscoding =>
      'Permet la transcodificació de vídeo';

  @override
  String get adminAllowRemuxing => 'Permet el remuxatge';

  @override
  String get adminForceRemoteTranscoding =>
      'Força la transcodificació de la font remota';

  @override
  String get adminAllowContentDownloading => 'Permet la baixada de contingut';

  @override
  String get adminAllowPublicSharing => 'Permet la compartició pública';

  @override
  String get adminAllowRemoteControl =>
      'Permetre el control remot d\'altres usuaris';

  @override
  String get adminAllowSharedDeviceControl =>
      'Permet el control compartit del dispositiu';

  @override
  String get adminAllowRemoteAccess => 'Permet l\'accés remot';

  @override
  String get adminLeaveEmptyNoLimit => 'Deixeu buit sense límit';

  @override
  String get adminMaxActiveSessions => 'Màxim de sessions actives';

  @override
  String get adminAllowLiveTvAccess =>
      'Permet l\'accés a la televisió en directe';

  @override
  String get adminAllowLiveTvManagement => 'Permet la gestió de TV en directe';

  @override
  String get adminAllowCollectionManagement =>
      'Permetre la gestió de la col·lecció';

  @override
  String get adminAllowSubtitleManagement => 'Permet la gestió de subtítols';

  @override
  String get adminAllowLyricManagement => 'Permetre la gestió de les lletres';

  @override
  String get adminEnableAllLibraryAccess =>
      'Habilita l\'accés a totes les biblioteques';

  @override
  String get adminChangePassword => 'Canvia la contrasenya';

  @override
  String get adminNewPassword => 'Contrasenya nova';

  @override
  String get adminConfirmPassword => 'Confirmeu la contrasenya';

  @override
  String get adminSetPassword => 'Estableix la contrasenya';

  @override
  String get adminResetPassword => 'Restableix la contrasenya';

  @override
  String get adminPasswordReset => 'Restableix la contrasenya';

  @override
  String get adminPasswordUpdated => 'Contrasenya actualitzada';

  @override
  String get adminUserSettings => 'Configuració d\'usuari';

  @override
  String get adminLibraryAccess => 'Accés a la Biblioteca';

  @override
  String get adminEnableAllDevices => 'Activa l\'accés a tots els dispositius';

  @override
  String get adminEnableAllChannels => 'Activa l\'accés a tots els canals';

  @override
  String get adminParentalControl => 'Control parental';

  @override
  String get adminMaxParentalRating => 'Classificació per edats màxima permesa';

  @override
  String get adminMaxParentalRatingHint =>
      'El contingut amb una classificació superior s\'amagarà a aquest usuari.';

  @override
  String get adminParentalRatingNone => 'Cap';

  @override
  String get adminBlockUnratedItems =>
      'Bloqueja els elements sense classificació o amb classificació no reconeguda';

  @override
  String get adminUnratedBook => 'Llibres';

  @override
  String get adminUnratedChannelContent => 'Canals';

  @override
  String get adminUnratedLiveTvChannel => 'TV en directe';

  @override
  String get adminUnratedMovie => 'Pel·lícules';

  @override
  String get adminUnratedMusic => 'Música';

  @override
  String get adminUnratedTrailer => 'Tràilers';

  @override
  String get adminUnratedSeries => 'Sèries';

  @override
  String get adminAccessSchedules => 'Horaris d\'accés';

  @override
  String get adminAccessSchedulesHint =>
      'Permet l\'accés només durant els horaris programats a continuació. Si no s\'ha definit cap horari, l\'accés es permet tot el dia.';

  @override
  String get adminAddSchedule => 'Afegeix un horari';

  @override
  String get adminScheduleDay => 'Dia';

  @override
  String get adminScheduleStart => 'Inici';

  @override
  String get adminScheduleEnd => 'Fi';

  @override
  String get adminDayEveryday => 'Cada dia';

  @override
  String get adminDayWeekday => 'Dia laborable';

  @override
  String get adminDayWeekend => 'Cap de setmana';

  @override
  String get adminDaySunday => 'Diumenge';

  @override
  String get adminDayMonday => 'Dilluns';

  @override
  String get adminDayTuesday => 'Dimarts';

  @override
  String get adminDayWednesday => 'Dimecres';

  @override
  String get adminDayThursday => 'Dijous';

  @override
  String get adminDayFriday => 'Divendres';

  @override
  String get adminDaySaturday => 'Dissabte';

  @override
  String get adminAllowedTags => 'Etiquetes permeses';

  @override
  String get adminAllowedTagsHint =>
      'Només es mostra el contingut amb aquestes etiquetes. Deixa-ho buit per permetre-ho tot.';

  @override
  String get adminBlockedTags => 'Etiquetes bloquejades';

  @override
  String get adminBlockedTagsHint =>
      'El contingut amb aquestes etiquetes s\'amaga a aquest usuari.';

  @override
  String get adminAddTag => 'Afegeix una etiqueta';

  @override
  String get adminAuthProvider => 'Proveïdor d\'autenticació';

  @override
  String get adminPasswordResetProvider =>
      'Proveïdor de restabliment de contrasenya';

  @override
  String get adminLoginAttemptsBeforeLockout =>
      'Màxim d\'intents d\'inici de sessió fallits abans del bloqueig';

  @override
  String get adminLoginAttemptsHint =>
      'Estableix-ho a 0 per al valor predeterminat, o a -1 per desactivar el bloqueig.';

  @override
  String get adminSyncPlayAccess => 'Accés a SyncPlay';

  @override
  String get adminSyncPlayCreateAndJoin => 'Permet crear grups i unir-s\'hi';

  @override
  String get adminSyncPlayJoin => 'Permet unir-se a grups';

  @override
  String get adminSyncPlayNone => 'Sense accés';

  @override
  String get adminContentDeletionFolders =>
      'Permet la supressió de contingut de';

  @override
  String get adminResetPasswordWarning =>
      'Això eliminarà la contrasenya. L\'usuari podrà iniciar sessió sense contrasenya.';

  @override
  String adminServerReturnedHttp(int status) {
    return 'El servidor ha retornat HTTP $status';
  }

  @override
  String adminDeleteUserConfirm(String name) {
    return 'Esteu segur que voleu suprimir $name?';
  }

  @override
  String adminUserDeleted(String name) {
    return 'S\'ha suprimit l\'usuari \"$name\"';
  }

  @override
  String adminUserDeleteFailed(String error) {
    return 'No s\'ha pogut suprimir l\'usuari: $error';
  }

  @override
  String get adminCreateApiKey => 'Crea una clau d\'API';

  @override
  String get adminAppName => 'Nom de l\'aplicació';

  @override
  String get adminApiKeyCreated => 'S\'ha creat la clau de l\'API';

  @override
  String get adminApiKeyCreatedNoToken =>
      'La clau s\'ha creat correctament. El servidor no ha retornat el testimoni. Comproveu les claus de l\'API del servidor.';

  @override
  String get adminKeyCopied => 'S\'ha copiat la clau al porta-retalls';

  @override
  String adminApiKeyCreateFailed(String error) {
    return 'No s\'ha pogut crear la clau: $error';
  }

  @override
  String get adminKeyTokenMissing =>
      'Falta el testimoni de clau a la resposta del servidor';

  @override
  String get adminRevokeApiKey => 'Revoca la clau de l\'API';

  @override
  String adminRevokeKeyConfirm(String name) {
    return 'Voleu revocar la clau per a $name?';
  }

  @override
  String get adminApiKeyRevoked => 'S\'ha revocat la clau de l\'API';

  @override
  String adminApiKeyRevokeFailed(String error) {
    return 'No s\'ha pogut revocar la clau: $error';
  }

  @override
  String get adminApiKeysLoadFailed =>
      'No s\'han pogut carregar les claus de l\'API';

  @override
  String get adminApiKeysTitle => 'Claus API';

  @override
  String get adminCreateKey => 'Crea clau';

  @override
  String get adminNoApiKeys => 'No s\'han trobat claus API';

  @override
  String get adminUnknownApp => 'Aplicació desconeguda';

  @override
  String adminApiKeyTokenCreated(String token, String created) {
    return 'Token: $token\\nCreat: $created';
  }

  @override
  String get adminBackupOptionsTitle => 'Crea una còpia de seguretat';

  @override
  String get adminBackupDatabase => 'Base de dades';

  @override
  String get adminBackupDatabaseAlways => 'Sempre inclosa';

  @override
  String get adminBackupMetadata => 'Metadades';

  @override
  String get adminBackupSubtitles => 'Subtítols';

  @override
  String get adminBackupTrickplay => 'Imatges de trickplay';

  @override
  String get adminCreatingBackup => 'S\'està creant una còpia de seguretat...';

  @override
  String get adminBackupCreated => 'Còpia de seguretat creada correctament';

  @override
  String adminBackupCreateFailed(String error) {
    return 'No s\'ha pogut crear una còpia de seguretat: $error';
  }

  @override
  String get adminBackupPathMissing =>
      'Falta la ruta de còpia de seguretat a la resposta del servidor';

  @override
  String adminBackupManifest(String name) {
    return 'Manifest: $name';
  }

  @override
  String adminManifestLoadFailed(String error) {
    return 'No s\'ha pogut carregar el manifest: $error';
  }

  @override
  String get adminConfirmRestore => 'Confirmeu la restauració';

  @override
  String get adminRestoringBackup =>
      'S\'està restaurant la còpia de seguretat...';

  @override
  String adminRestoreFailed(String error) {
    return 'No s\'ha pogut restaurar la còpia de seguretat: $error';
  }

  @override
  String get adminBackupsLoadFailed =>
      'No s\'han pogut carregar les còpies de seguretat';

  @override
  String get adminCreateBackup => 'Crea una còpia de seguretat';

  @override
  String get adminNoBackups => 'No s\'han trobat còpies de seguretat';

  @override
  String get adminViewDetails => 'Veure detalls';

  @override
  String get restore => 'Restaurar';

  @override
  String get adminLogsLoadFailed =>
      'No s\'han pogut carregar els registres del servidor';

  @override
  String get adminNoLogFiles => 'No s\'han trobat fitxers de registre';

  @override
  String get adminLogCopied => 'S\'ha copiat el registre al porta-retalls';

  @override
  String get adminSaveLogFile => 'Desa el fitxer de registre';

  @override
  String adminSavedTo(String path) {
    return 'Desat a $path';
  }

  @override
  String adminFileSaveFailed(String error) {
    return 'No s\'ha pogut desar el fitxer: $error';
  }

  @override
  String adminLogFileLoadFailed(String fileName) {
    return 'No s\'ha pogut carregar $fileName';
  }

  @override
  String get adminSearchInLog => 'Cerca al registre';

  @override
  String get adminNoMatchingLines => 'No hi ha línies coincidents';

  @override
  String adminTasksLoadFailed(String error) {
    return 'No s\'han pogut carregar les tasques: $error';
  }

  @override
  String get adminNoScheduledTasks => 'No s\'han trobat tasques programades';

  @override
  String get adminNoTasksMatchFilter =>
      'Cap tasca coincideix amb el filtre actual';

  @override
  String adminTaskStartFailed(String error) {
    return 'No s\'ha pogut iniciar la tasca: $error';
  }

  @override
  String adminTaskStopFailed(String error) {
    return 'No s\'ha pogut aturar la tasca: $error';
  }

  @override
  String adminTaskLoadFailed(String error) {
    return 'No s\'ha pogut carregar la tasca: $error';
  }

  @override
  String get adminRunNow => 'Corre ara';

  @override
  String adminTriggerRemoveFailed(String error) {
    return 'No s\'ha pogut eliminar l\'activador: $error';
  }

  @override
  String adminTriggerAddFailed(String error) {
    return 'No s\'ha pogut afegir l\'activador: $error';
  }

  @override
  String get adminLastExecution => 'Última Execució';

  @override
  String get adminTriggers => 'Disparadors';

  @override
  String get adminAddTrigger => 'Afegeix un disparador';

  @override
  String get adminNoTriggers => 'No s\'ha configurat cap activador';

  @override
  String get adminTriggerType => 'Tipus de disparador';

  @override
  String get adminNoLimit => 'Sense límit';

  @override
  String adminHours(String hours) {
    return '$hours hora(es)';
  }

  @override
  String get adminDayOfWeek => 'Dia de la setmana';

  @override
  String get adminSearchPlugins => 'Cerca connectors...';

  @override
  String adminPluginToggleFailed(String error) {
    return 'No s\'ha pogut canviar el connector: $error';
  }

  @override
  String get adminUninstallPlugin => 'Desinstal·leu el connector';

  @override
  String adminUninstallPluginConfirm(String name) {
    return 'Esteu segur que voleu desinstal·lar \"$name\"?';
  }

  @override
  String adminPluginUninstallFailed(String error) {
    return 'No s\'ha pogut desinstal·lar el connector: $error';
  }

  @override
  String adminPackageInstallFailed(String error) {
    return 'No s\'ha pogut instal·lar el paquet: $error';
  }

  @override
  String adminPluginUpdateFailed(String error) {
    return 'No s\'ha pogut instal·lar l\'actualització: $error';
  }

  @override
  String adminPluginsLoadFailed(String error) {
    return 'No s\'han pogut carregar els connectors: $error';
  }

  @override
  String get adminNoPluginsMatchSearch =>
      'Cap connector coincideix amb la vostra cerca';

  @override
  String get adminNoPluginsInstalled => 'No hi ha connectors instal·lats';

  @override
  String adminInstallUpdate(String version) {
    return 'Instal·la l\'actualització (v$version)';
  }

  @override
  String adminCatalogLoadFailed(String error) {
    return 'No s\'ha pogut carregar el catàleg: $error';
  }

  @override
  String get adminNoPackagesMatchSearch =>
      'No hi ha cap paquet que coincideixi amb la vostra cerca';

  @override
  String get adminNoPackagesAvailable => 'No hi ha paquets disponibles';

  @override
  String get adminExperimentalIntegration => 'Integració experimental';

  @override
  String get adminExperimentalWarning =>
      'La integració de la configuració del connector encara és experimental. És possible que algunes pàgines de configuració no es mostrin correctament.';

  @override
  String get continueAction => 'Continua';

  @override
  String adminPluginRemoveAfterRestart(String name) {
    return '\"$name\" s\'eliminarà després de reiniciar el servidor';
  }

  @override
  String adminUninstallFailed(String error) {
    return 'No s\'ha pogut desinstal·lar: $error';
  }

  @override
  String adminPluginUpdating(String name, String version) {
    return 'S\'està actualitzant \"$name\" a v$version...';
  }

  @override
  String adminPluginLoadFailed(String error) {
    return 'No s\'ha pogut carregar el connector: $error';
  }

  @override
  String get adminPluginNotFound => 'No s\'ha trobat el connector';

  @override
  String adminPluginVersion(String version) {
    return 'Versió $version';
  }

  @override
  String get adminEnablePlugin => 'Activa el connector';

  @override
  String get adminPluginSettingsPage => 'Pàgina de configuració del connector';

  @override
  String get adminRevisionHistory => 'Historial de revisions';

  @override
  String get adminNoChangelog => 'No hi ha registre de canvis disponible.';

  @override
  String get adminRemoveRepository => 'Elimina el repositori';

  @override
  String adminRemoveRepositoryConfirm(String name) {
    return 'Esteu segur que voleu eliminar \"$name\"?';
  }

  @override
  String adminRepositoriesSaveFailed(String error) {
    return 'No s\'han pogut desar els dipòsits: $error';
  }

  @override
  String adminRepositoriesLoadFailed(String error) {
    return 'No s\'han pogut carregar els dipòsits: $error';
  }

  @override
  String get adminRepositoryNameHint => 'p. ex. Jellyfin Estable';

  @override
  String get adminRepositoryUrl => 'URL del repositori';

  @override
  String get adminAddEntry => 'Afegeix una entrada';

  @override
  String get adminInvalidUrl => 'URL no vàlid';

  @override
  String adminPluginSettingsLoadFailed(String error) {
    return 'No es pot carregar la configuració del connector: $error';
  }

  @override
  String adminCouldNotOpenUrl(String uri) {
    return 'No s\'ha pogut obrir $uri';
  }

  @override
  String get adminOpenInBrowser => 'Obre al navegador';

  @override
  String get adminOpenExternally => 'Obrir a l\'exterior';

  @override
  String get adminGeneralSettings => 'Configuració general';

  @override
  String get adminServerName => 'Nom del servidor';

  @override
  String get adminPreferredMetadataCountry => 'País de metadades preferit';

  @override
  String get adminCachePath => 'Camí de la memòria cau';

  @override
  String get adminMetadataPath => 'Camí de metadades';

  @override
  String get adminLibraryScanConcurrency =>
      'Concurrència d\'exploració de biblioteques';

  @override
  String get adminParallelImageEncodingLimit =>
      'Límit de codificació d\'imatges paral·leles';

  @override
  String get adminSlowResponseThreshold => 'Llindar de resposta lenta (ms)';

  @override
  String get adminBrandingLoadFailed =>
      'No s\'ha pogut carregar la configuració de marca';

  @override
  String get adminLoginDisclaimer =>
      'Exempció de responsabilitat d\'inici de sessió';

  @override
  String get adminLoginDisclaimerHint =>
      'HTML que es mostra a sota del formulari d\'inici de sessió';

  @override
  String get adminCustomCss => 'CSS personalitzat';

  @override
  String get adminCustomCssHint =>
      'CSS personalitzat aplicat a la interfície web';

  @override
  String get adminEnableSplashScreen => 'Activa la pantalla de presentació';

  @override
  String get adminStreamingLoadFailed =>
      'No s\'ha pogut carregar la configuració de transmissió';

  @override
  String get adminStreamingDescription =>
      'Estableix límits globals de velocitat de bits de transmissió per a connexions remotes.';

  @override
  String get adminRemoteBitrateLimitMbps =>
      'Límit de velocitat de bits del client remot (Mbps)';

  @override
  String get adminLeaveEmptyForUnlimited => 'Deixeu buit o 0 per il·limitat';

  @override
  String get adminPlaybackLoadFailed =>
      'No s\'ha pogut carregar la configuració de reproducció';

  @override
  String get adminHardwareAcceleration => 'Acceleració de maquinari';

  @override
  String get adminVaapiDevice => 'Dispositiu VA-API';

  @override
  String get adminEnableHardwareEncoding =>
      'Activa la codificació de maquinari';

  @override
  String get adminEnableHardwareDecoding =>
      'Activa la descodificació de maquinari per a:';

  @override
  String get adminEncodingThreads => 'Codificació de fils';

  @override
  String get adminAutomatic => '0 = automàtic';

  @override
  String get adminTranscodingTempPath => 'Ruta temporal de transcodificació';

  @override
  String get adminEnableFallbackFont => 'Activa el tipus de lletra alternatiu';

  @override
  String get adminFallbackFontPath => 'Ruta de la font alternativa';

  @override
  String get adminAllowSegmentDeletion => 'Permet la supressió de segments';

  @override
  String get adminSegmentKeepSeconds => 'Manteniment del segment (segons)';

  @override
  String get adminThrottleBuffering => 'Limita la memòria intermèdia';

  @override
  String get adminTrickplayLoadFailed =>
      'No s\'ha pogut carregar la configuració de Trickplay';

  @override
  String get adminEnableHardwareAcceleration =>
      'Activa l\'acceleració de maquinari';

  @override
  String get adminEnableKeyFrameExtraction =>
      'Activa l\'extracció només de fotogrames clau';

  @override
  String get adminKeyFrameSubtitle => 'Més ràpid però amb menor precisió';

  @override
  String get adminScanBehavior => 'Comportament d\'escaneig';

  @override
  String get adminProcessPriority => 'Prioritat del procés';

  @override
  String get adminImageSettings => 'Configuració de la imatge';

  @override
  String get adminIntervalMs => 'Interval (ms)';

  @override
  String get adminCaptureFrameSubtitle =>
      'Amb quina freqüència capturar fotogrames';

  @override
  String get adminWidthResolutions => 'Resolucions d\'amplada';

  @override
  String get adminTileWidth => 'Amplada de rajoles';

  @override
  String get adminTileHeight => 'Alçada de rajoles';

  @override
  String get adminQualitySubtitle =>
      'Valors més baixos = millor qualitat, fitxers més grans';

  @override
  String get adminProcessThreads => 'Processar fils';

  @override
  String get adminResumeLoadFailed =>
      'No s\'ha pogut carregar la configuració del currículum';

  @override
  String get adminResumeDescription =>
      'Configureu quan s\'ha de marcar el contingut com a reproduït parcialment o totalment.';

  @override
  String get adminMinResumePercentage => 'Percentatge mínim de currículum';

  @override
  String get adminMinResumeSubtitle =>
      'El contingut s\'ha de reproduir més enllà d\'aquest percentatge per desar el progrés';

  @override
  String get adminMaxResumePercentage => 'Percentatge màxim de currículum';

  @override
  String get adminMaxResumeSubtitle =>
      'El contingut es considera que s\'ha reproduït completament després d\'aquest percentatge';

  @override
  String get adminMinResumeDuration => 'Durada mínima del currículum (segons)';

  @override
  String get adminMinResumeDurationSubtitle =>
      'Els elements més curts que aquest no es poden reprendre';

  @override
  String get adminMinAudiobookResume =>
      'Percentatge mínim de currículum d\'audiollibre';

  @override
  String get adminMaxAudiobookResume =>
      'Percentatge màxim de currículum d\'audiollibres';

  @override
  String get adminNetworkingLoadFailed =>
      'No s\'ha pogut carregar la configuració de xarxa';

  @override
  String get adminNetworkingWarning =>
      'Els canvis a la configuració de la xarxa poden requerir un reinici del servidor.';

  @override
  String get adminEnableRemoteAccess => 'Activa l\'accés remot';

  @override
  String get ports => 'Ports';

  @override
  String get adminHttpPort => 'Port HTTP';

  @override
  String get adminHttpsPort => 'Port HTTPS';

  @override
  String get adminPublicHttpsPort => 'Port HTTPS públic';

  @override
  String get adminBaseUrl => 'URL base';

  @override
  String get adminBaseUrlHint => 'p. ex. /jellyfin';

  @override
  String get https => 'HTTPS';

  @override
  String get adminEnableHttps => 'Activa HTTPS';

  @override
  String get adminLocalNetwork => 'Xarxa local';

  @override
  String get adminLocalNetworkAddresses => 'Adreces de xarxa local';

  @override
  String get adminKnownProxies => 'Proxies coneguts';

  @override
  String get adminRemoteIpFilter => 'Filtre IP remot';

  @override
  String get adminRemoteIpFilterEntries => 'Filtre IP remot';

  @override
  String get adminCertificatePath => 'Ruta del certificat';

  @override
  String get whitelist => 'Llista blanca';

  @override
  String get blacklist => 'Llista negra';

  @override
  String get notSet => 'No configurat';

  @override
  String adminMetadataLoadFailed(String error) {
    return 'No s\'han pogut carregar les metadades: $error';
  }

  @override
  String get adminRefreshMetadata => 'Actualitza les metadades';

  @override
  String get recursive => 'Recursiu';

  @override
  String get adminReplaceAllMetadata => 'Substituïu totes les metadades';

  @override
  String get adminMetadataRefreshRequested =>
      'S\'ha sol·licitat l\'actualització de metadades';

  @override
  String adminMetadataRefreshFailed(String error) {
    return 'No s\'han pogut actualitzar les metadades: $error';
  }

  @override
  String get adminNoRemoteMatches => 'No s\'han trobat coincidències remotes';

  @override
  String get adminRemoteResults => 'Resultats a distància';

  @override
  String get adminRemoteMetadataApplied => 'S\'han aplicat metadades remotes';

  @override
  String adminRemoteSearchFailed(String error) {
    return 'La cerca remota ha fallat: $error';
  }

  @override
  String get adminUpdateContentType => 'Actualitza el tipus de contingut';

  @override
  String get adminContentType => 'Tipus de contingut';

  @override
  String get adminContentTypeUpdated =>
      'S\'ha actualitzat el tipus de contingut';

  @override
  String adminContentTypeUpdateFailed(String error) {
    return 'No s\'ha pogut actualitzar el tipus de contingut: $error';
  }

  @override
  String get adminMetadataEditorLoadFailed =>
      'No s\'ha pogut carregar l\'editor de metadades';

  @override
  String get adminNoPeopleEntries => 'No hi ha entrades de persones';

  @override
  String get adminNoExternalIds =>
      'No hi ha cap identificació externa disponible';

  @override
  String adminImageUpdated(String imageType) {
    return 'S\'ha actualitzat la imatge $imageType';
  }

  @override
  String adminImageDownloadFailed(String error) {
    return 'No s\'ha pogut baixar la imatge: $error';
  }

  @override
  String get adminUnsupportedImageFormat => 'Format d\'imatge no compatible';

  @override
  String get adminImageReadFailed =>
      'No s\'ha pogut llegir la imatge seleccionada';

  @override
  String adminImageUploaded(String imageType) {
    return 'S\'ha penjat la imatge $imageType';
  }

  @override
  String adminImageUploadFailed(String error) {
    return 'No s\'ha pogut carregar la imatge: $error';
  }

  @override
  String adminDeleteImage(String imageType) {
    return 'Suprimeix la imatge $imageType';
  }

  @override
  String adminImageDeleted(String imageType) {
    return 'S\'ha suprimit la imatge $imageType';
  }

  @override
  String adminImageDeleteFailed(String error) {
    return 'No s\'ha pogut suprimir la imatge: $error';
  }

  @override
  String get adminAllProviders => 'Tots els proveïdors';

  @override
  String get adminNoRemoteImages => 'No s\'han trobat imatges remotes';

  @override
  String adminTunerDiscoveryFailed(String error) {
    return 'Ha fallat el descobriment del sintonitzador: $error';
  }

  @override
  String get adminTunerTypeM3u => 'Sintonitzador M3U';

  @override
  String get adminTunerTypeHdHomerun => 'HDHomeRun';

  @override
  String get adminTunerFileOrUrl => 'Fitxer o URL';

  @override
  String get adminTunerIpAddress => 'Adreça IP del sintonitzador';

  @override
  String get adminTunerFriendlyName => 'Nom descriptiu';

  @override
  String get adminTunerUserAgent => 'Agent d\'usuari';

  @override
  String get adminTunerCount => 'Límit de connexions simultànies';

  @override
  String get adminTunerCountHelp =>
      'Nombre màxim de fluxos que permet el sintonitzador alhora. Estableix-ho a 0 per il·limitat.';

  @override
  String get adminTunerFallbackBitrate =>
      'Taxa de bits màxima de transmissió alternativa';

  @override
  String get adminTunerImportFavoritesOnly =>
      'Importa només els canals preferits';

  @override
  String get adminTunerAllowHwTranscoding =>
      'Permet la transcodificació per maquinari';

  @override
  String get adminTunerAllowFmp4 =>
      'Permet el contenidor de transcodificació fMP4';

  @override
  String get adminTunerAllowStreamSharing => 'Permet compartir fluxos';

  @override
  String get adminTunerEnableStreamLooping => 'Activa la repetició de fluxos';

  @override
  String get adminTunerIgnoreDts => 'Ignora DTS';

  @override
  String get adminTunerReadAtNativeFramerate =>
      'Llegeix l\'entrada a la velocitat de fotogrames nativa';

  @override
  String get adminProviderXmltv => 'XMLTV';

  @override
  String get adminProviderSchedulesDirect => 'Schedules Direct';

  @override
  String get adminXmltvPath => 'Fitxer o URL';

  @override
  String get adminXmltvMoviePrefix => 'Prefix de pel·lícula';

  @override
  String get adminXmltvMovieCategories => 'Categories de pel·lícules';

  @override
  String get adminXmltvCategoriesHelp =>
      'Separa les categories amb una barra vertical.';

  @override
  String get adminXmltvKidsCategories => 'Categories infantils';

  @override
  String get adminXmltvNewsCategories => 'Categories de notícies';

  @override
  String get adminXmltvSportsCategories => 'Categories d\'esports';

  @override
  String get adminSdUsername => 'Nom d\'usuari';

  @override
  String get adminSdPassword => 'Contrasenya';

  @override
  String get adminSdCountry => 'País';

  @override
  String get adminSdCountrySelect => 'Selecciona un país';

  @override
  String get adminSdPostalCode => 'Codi postal';

  @override
  String get adminEnableAllTuners => 'Activa tots els sintonitzadors';

  @override
  String adminTunerRemoveFailed(String error) {
    return 'No s\'ha pogut eliminar el sintonitzador: $error';
  }

  @override
  String adminProviderRemoveFailed(String error) {
    return 'No s\'ha pogut eliminar el proveïdor: $error';
  }

  @override
  String get adminSeriesRecordingPath => 'Ruta d\'enregistrament de la sèrie';

  @override
  String get adminMovieRecordingPath => 'Camí d\'enregistrament de pel·lícules';

  @override
  String get adminGuideDaysAuto => 'Automàtic';

  @override
  String get adminRecordingPostProcessor =>
      'Camí de l\'aplicació de postprocessament';

  @override
  String get adminRecordingPostProcessorArgs => 'Arguments del postprocessador';

  @override
  String get adminSaveRecordingNfo =>
      'Desa les metadades NFO dels enregistraments';

  @override
  String get adminSaveRecordingImages =>
      'Desa les imatges dels enregistraments';

  @override
  String get adminLiveTvSectionPaths => 'Camins d\'enregistrament';

  @override
  String get adminLiveTvSectionPostProcessing => 'Postprocessament';

  @override
  String adminSettingsSaveFailed(String error) {
    return 'No s\'ha pogut desar la configuració: $error';
  }

  @override
  String get adminLiveTvLoadFailed =>
      'No s\'ha pogut carregar l\'administració de TV en directe';

  @override
  String get adminTunerDevices => 'Dispositius sintonitzadors';

  @override
  String get adminNoTunerHosts =>
      'No s\'ha configurat cap host de sintonitzador';

  @override
  String get adminGuideProviders => 'Proveïdors de guies';

  @override
  String get adminGuideRefreshStarted =>
      'S\'ha iniciat l\'actualització de les dades de la guia';

  @override
  String get adminGuideRefreshUnavailable =>
      'La tasca d\'actualització de la guia no està disponible en aquest servidor.';

  @override
  String get adminNoListingProviders =>
      'No s\'ha configurat cap proveïdor de llista';

  @override
  String get adminSettingsSaved => 'S\'ha desat la configuració';

  @override
  String get adminBackupsNotAvailable =>
      'Les còpies de seguretat no estan disponibles en aquesta compilació del servidor.';

  @override
  String get adminRestoreWarning1 =>
      'La restauració substituirà TOTES les dades actuals del servidor per les dades de còpia de seguretat.';

  @override
  String get adminRestoreWarning2 =>
      'La configuració actual del servidor, els usuaris i les dades de la biblioteca se sobreescriuran.';

  @override
  String get adminRestoreWarning3 =>
      'El servidor es reiniciarà després de la restauració.';

  @override
  String adminRestoreConfirmMessage(String name) {
    return 'Voleu restaurar la còpia de seguretat $name ara?';
  }

  @override
  String get adminBackupsTitle => 'Còpies de seguretat';

  @override
  String get adminUnknownDate => 'Data desconeguda';

  @override
  String get adminUnnamedBackup => 'Còpia de seguretat sense nom';

  @override
  String get adminApply => 'Aplica';

  @override
  String get adminLogsTitle => 'Registres del servidor';

  @override
  String get adminLogsNewestFirst => 'El més nou primer';

  @override
  String get adminLogsOldestFirst => 'El més vell primer';

  @override
  String get adminLogsJustNow => 'Just ara';

  @override
  String adminLogsMinutesAgo(int minutes) {
    return 'Fa ${minutes}m';
  }

  @override
  String adminLogsHoursAgo(int hours) {
    return 'Fa ${hours}h';
  }

  @override
  String adminLogsDaysAgo(int days) {
    return 'Fa ${days}d';
  }

  @override
  String adminLogViewerLoadFailed(String fileName) {
    return 'No s\'ha pogut carregar $fileName';
  }

  @override
  String adminLogViewerMatches(int count) {
    return '$count coincideixen';
  }

  @override
  String get adminLogViewerNoMatches => 'No hi ha línies coincidents';

  @override
  String get adminMetadataEditorTitle => 'Editor de metadades';

  @override
  String get adminMetadataIdentify => 'Identifica';

  @override
  String get adminMetadataType => 'Tipus';

  @override
  String get adminMetadataDetails => 'Detalls';

  @override
  String get adminMetadataExternalIds => 'Identificadors externs';

  @override
  String get adminMetadataImages => 'Imatges';

  @override
  String get adminMetadataFieldTitle => 'Títol';

  @override
  String get adminMetadataFieldSortTitle => 'Ordena el títol';

  @override
  String get adminMetadataFieldOriginalTitle => 'Títol original';

  @override
  String get adminMetadataFieldPremiereDate => 'Data d\'estrena (AAAA-MM-DD)';

  @override
  String get adminMetadataFieldEndDate => 'Data de finalització (AAAA-MM-DD)';

  @override
  String get adminMetadataFieldProductionYear => 'Any de producció';

  @override
  String get adminMetadataFieldOfficialRating => 'Classificació oficial';

  @override
  String get adminMetadataFieldCommunityRating => 'Valoració de la comunitat';

  @override
  String get adminMetadataFieldCriticRating => 'Valoració de la crítica';

  @override
  String get adminMetadataFieldCustomRating => 'Puntuació personalitzada';

  @override
  String get adminMetadataFieldTagline => 'Eslogan';

  @override
  String get adminMetadataFieldOverview => 'Visió general';

  @override
  String get adminMetadataFieldDisplayOrder => 'Ordre de visualització';

  @override
  String get adminMetadataDisplayOrderAired => 'Emès';

  @override
  String get adminMetadataDisplayOrderOriginalAirDate =>
      'Data d\'emissió original';

  @override
  String get adminMetadataDisplayOrderAbsolute => 'Absolut';

  @override
  String get adminMetadataDisplayOrderDvd => 'DVD';

  @override
  String get adminMetadataDisplayOrderDigital => 'Digital';

  @override
  String get adminMetadataDisplayOrderStoryArc => 'Arc argumental';

  @override
  String get adminMetadataDisplayOrderProduction => 'Producció';

  @override
  String get adminMetadataDisplayOrderTv => 'TV';

  @override
  String get adminMetadataDisplayOrderAlternate => 'Alternatiu';

  @override
  String get adminMetadataDisplayOrderRegional => 'Regional';

  @override
  String get adminMetadataDisplayOrderAlternateDvd => 'DVD alternatiu';

  @override
  String get adminMetadataDisplayOrderDateModified => 'Data de modificació';

  @override
  String get adminMetadataDisplayOrderSortName => 'Ordenar per nom';

  @override
  String get adminMetadataDisplayOrderReleaseDate => 'Data de publicació';

  @override
  String get adminMetadataSettings => 'Configuració de metadades';

  @override
  String get adminMetadataDownloadLanguage => 'Idioma de baixada preferit';

  @override
  String get adminMetadataCountryRegion => 'País/Regió';

  @override
  String get adminMetadataInheritHelp =>
      'Deixa-ho com a Predeterminat per heretar la configuració d\'un element principal o de la configuració predeterminada del servidor.';

  @override
  String get adminMetadataField3DFormat => 'Format 3D';

  @override
  String get adminMetadataPersonKindActor => 'Actor';

  @override
  String get adminMetadataPersonKindDirector => 'Director';

  @override
  String get adminMetadataPersonKindComposer => 'Compositor';

  @override
  String get adminMetadataPersonKindWriter => 'Escriptor';

  @override
  String get adminMetadataPersonKindGuestStar => 'Estrella convidada';

  @override
  String get adminMetadataPersonKindProducer => 'Productor';

  @override
  String get adminMetadataPersonKindConductor => 'Director d\'orquestra';

  @override
  String get adminMetadataPersonKindLyricist => 'Lletrista';

  @override
  String get adminMetadataPersonKindArranger => 'Arranjador';

  @override
  String get adminMetadataPersonKindEngineer => 'Enginyer';

  @override
  String get adminMetadataPersonKindMixer => 'Mesclador';

  @override
  String get adminMetadataPersonKindRemixer => 'Remesclador';

  @override
  String get adminMetadataPersonKindCreator => 'Creador';

  @override
  String get adminMetadataPersonKindArtist => 'Artista';

  @override
  String get adminMetadataPersonKindAlbumArtist => 'Artista d\'àlbum';

  @override
  String get adminMetadataPersonKindAuthor => 'Autor';

  @override
  String get adminMetadataPersonKindIllustrator => 'Il·lustrador';

  @override
  String get adminMetadataPersonKindPenciller => 'Dibuixant';

  @override
  String get adminMetadataPersonKindInker => 'Entintador';

  @override
  String get adminMetadataPersonKindColorist => 'Colorista';

  @override
  String get adminMetadataPersonKindLetterer => 'Rotulista';

  @override
  String get adminMetadataPersonKindCoverArtist => 'Artista de portada';

  @override
  String get adminMetadataPersonKindEditor => 'Editor';

  @override
  String get adminMetadataPersonKindTranslator => 'Traductor';

  @override
  String get adminMetadataPersonKindNarrator => 'Narrador';

  @override
  String get adminMetadataAirDays => 'Dies d\'emissió';

  @override
  String get adminMetadataLockItem =>
      'Bloqueja aquest element per evitar futurs canvis de metadades';

  @override
  String get adminMetadataEnabledFields => 'Camps habilitats';

  @override
  String get adminMetadataEnabledFieldsHelp =>
      'Desselecciona un camp per bloquejar-lo i evitar que les seves dades siguin modificades.';

  @override
  String get adminMetadataLockFieldName => 'Nom';

  @override
  String get adminMetadataLockFieldOverview => 'Resum';

  @override
  String get adminMetadataLockFieldGenres => 'Gèneres';

  @override
  String get adminMetadataLockFieldOfficialRating => 'Classificació per edats';

  @override
  String get adminMetadataLockFieldCast => 'Persones';

  @override
  String get adminMetadataLockFieldProductionLocations =>
      'Ubicacions de producció';

  @override
  String get adminMetadataLockFieldBirthLocation => 'Lloc de naixement';

  @override
  String get adminMetadataLockFieldRuntime => 'Duració';

  @override
  String get adminMetadataLockFieldStudios => 'Estudis';

  @override
  String get adminMetadataLockFieldTags => 'Etiquetes';

  @override
  String get adminMetadataGenres => 'Gèneres';

  @override
  String get adminMetadataTags => 'Etiquetes';

  @override
  String get adminMetadataStudios => 'Estudis';

  @override
  String get adminMetadataPeople => 'Gent';

  @override
  String get adminMetadataAddGenre => 'Afegeix gènere';

  @override
  String get adminMetadataAddTag => 'Afegeix una etiqueta';

  @override
  String get adminMetadataAddStudio => 'Afegeix estudi';

  @override
  String get adminMetadataAddPerson => 'Afegeix una persona';

  @override
  String get adminMetadataEditPerson => 'Edita la persona';

  @override
  String get adminMetadataRole => 'Rol';

  @override
  String get adminMetadataImagePrimary => 'primària';

  @override
  String get adminMetadataImageBackdrop => 'Teló de fons';

  @override
  String get adminMetadataImageLogo => 'Logotip';

  @override
  String get adminMetadataImageBanner => 'Bandera';

  @override
  String get adminMetadataImageThumb => 'Miniatura';

  @override
  String get adminMetadataProvider => 'Proveïdor';

  @override
  String adminMetadataImageUpdated(String imageType) {
    return 'S\'ha actualitzat la imatge $imageType';
  }

  @override
  String adminMetadataImageUploaded(String imageType) {
    return 'S\'ha penjat la imatge $imageType';
  }

  @override
  String adminMetadataImageDeleted(String imageType) {
    return 'S\'ha suprimit la imatge $imageType';
  }

  @override
  String adminMetadataImageDownloadFailed(String error) {
    return 'No s\'ha pogut baixar la imatge: $error';
  }

  @override
  String get adminMetadataImageReadFailed =>
      'No s\'ha pogut llegir la imatge seleccionada';

  @override
  String adminMetadataImageUploadFailed(String error) {
    return 'No s\'ha pogut carregar la imatge: $error';
  }

  @override
  String adminMetadataDeleteImageTitle(String imageType) {
    return 'Suprimeix la imatge $imageType';
  }

  @override
  String get adminMetadataDeleteImageContent =>
      'Això elimina la imatge actual de l\'element.';

  @override
  String adminMetadataImageDeleteFailed(String error) {
    return 'No s\'ha pogut suprimir la imatge: $error';
  }

  @override
  String adminMetadataChooseImage(String imageType) {
    return 'Trieu la imatge $imageType';
  }

  @override
  String get adminMetadataUpload => 'Carrega';

  @override
  String get adminMetadataUpdate => 'Actualització';

  @override
  String get adminMetadataRemoteImage => 'Imatge remota';

  @override
  String get adminPluginsInstalled => 'Instal·lat';

  @override
  String get adminPluginsCatalog => 'Catàleg';

  @override
  String get adminPluginsActive => 'Actius';

  @override
  String get adminPluginsRestart => 'Reinicieu';

  @override
  String get adminPluginsRestartRequired => 'Cal reiniciar';

  @override
  String get adminPluginsNoSearchResults =>
      'Cap connector coincideix amb la vostra cerca';

  @override
  String get adminPluginsNoneInstalled => 'No hi ha connectors instal·lats';

  @override
  String get adminPluginsNoneActive => 'Cap plugin actiu';

  @override
  String get adminPluginsNoneRequireRestart =>
      'Cap plugin requereix un reinici del servidor';

  @override
  String adminPluginsUpdateAvailable(String version) {
    return 'Actualització disponible: v$version';
  }

  @override
  String get adminPluginsUpdateAvailableGeneric => 'Actualització disponible';

  @override
  String get adminPluginsPendingRemoval =>
      'Pendent d\'eliminació després del reinici';

  @override
  String get adminPluginsChangesPending => 'Canvis pendents de reinici';

  @override
  String get adminPluginsEnable => 'Activa';

  @override
  String get adminPluginsDisable => 'Desactivar';

  @override
  String get adminPluginsInstallUpdate => 'Instal·leu l\'actualització';

  @override
  String adminPluginsInstallUpdateVersioned(String version) {
    return 'Instal·la l\'actualització (v$version)';
  }

  @override
  String get adminPluginsCatalogNoSearchResults =>
      'No hi ha cap paquet que coincideixi amb la vostra cerca';

  @override
  String get adminPluginsCatalogEmpty => 'No hi ha paquets disponibles';

  @override
  String adminPluginsInstalling(String name) {
    return '\"$name\" s\'està instal·lant...';
  }

  @override
  String get adminPluginDetailExperimental => 'Integració experimental';

  @override
  String get adminPluginDetailExperimentalContent =>
      'La integració de la configuració del connector encara és experimental. És possible que alguns camps o dissenys encara no es representin correctament.';

  @override
  String get adminPluginDetailToggle404 =>
      'No s\'ha pogut canviar el connector. El servidor no ha pogut trobar aquesta versió del connector. Prova d\'actualitzar els connectors i, a continuació, torna-ho a provar.';

  @override
  String get adminPluginDetailToggleDioError =>
      'No s\'ha pogut canviar el connector. Si us plau, comproveu els registres del servidor per obtenir més informació.';

  @override
  String adminPluginDetailSettingsTitle(String name) {
    return '$name Configuració';
  }

  @override
  String get adminPluginDetailDetails => 'Detalls';

  @override
  String get adminPluginDetailDeveloper => 'Desenvolupador';

  @override
  String get adminPluginDetailRepository => 'Repositori';

  @override
  String get adminPluginDetailBundled => 'Empaquetat';

  @override
  String get adminPluginDetailEnablePlugin => 'Activa el connector';

  @override
  String get adminPluginDetailRestartRequired =>
      'Cal reiniciar el servidor perquè els canvis tinguin efecte.';

  @override
  String get adminPluginDetailRemovalPending =>
      'Aquest connector s\'eliminarà després de reiniciar el servidor.';

  @override
  String get adminPluginDetailMalfunctioned =>
      'Aquest connector ha funcionat malament i és possible que no funcioni correctament.';

  @override
  String get adminPluginDetailNotSupported =>
      'Aquest connector no és compatible amb la versió actual del servidor.';

  @override
  String get adminPluginDetailSuperseded =>
      'Aquest connector ha estat substituït per una versió més recent.';

  @override
  String adminReposLoadFailed(String error) {
    return 'No s\'han pogut carregar els dipòsits: $error';
  }

  @override
  String get adminReposRemoveTitle => 'Elimina el repositori';

  @override
  String adminReposRemoveConfirm(String name) {
    return 'Esteu segur que voleu eliminar \"$name\"?';
  }

  @override
  String get adminReposRemove => 'Elimina';

  @override
  String adminReposSaveFailed(String error) {
    return 'No s\'han pogut desar els dipòsits: $error';
  }

  @override
  String get adminReposEmpty => 'No s\'ha configurat cap repositori';

  @override
  String get adminReposEmptySubtitle =>
      'Afegiu un repositori per explorar els connectors disponibles';

  @override
  String get adminReposUnnamed => '(sense nom)';

  @override
  String get adminReposEditTitle => 'Edita el repositori';

  @override
  String get adminReposAddTitle => 'Afegeix un repositori';

  @override
  String get adminReposUrl => 'URL del repositori';

  @override
  String get adminReposNameHint => 'p. ex. Jellyfin Estable';

  @override
  String get adminPluginSettingsInvalidUrl => 'URL no vàlid';

  @override
  String get adminGeneralSettingsTitle => 'Configuració general';

  @override
  String get adminGeneralMetadataLanguage => 'Idioma de metadades preferit';

  @override
  String get adminGeneralMetadataLanguageHint => 'p. ex. en, de, fr';

  @override
  String get adminGeneralMetadataCountry => 'País de metadades preferit';

  @override
  String get adminGeneralMetadataCountryHint => 'p. ex. EUA, DE, FR';

  @override
  String get adminGeneralLibraryScanConcurrency =>
      'Concurrència d\'exploració de biblioteques';

  @override
  String get adminGeneralImageEncodingLimit =>
      'Límit de codificació d\'imatges paral·leles';

  @override
  String get adminUnknownError => 'Error desconegut';

  @override
  String get adminBrowse => 'Navega';

  @override
  String get adminCloseBrowser => 'Tanca el navegador';

  @override
  String get adminNetworkingTitle => 'Treball en xarxa';

  @override
  String get adminNetworkingRestartWarning =>
      'Els canvis a la configuració de la xarxa poden requerir un reinici del servidor.';

  @override
  String get adminNetworkingEnableHttps => 'Activa HTTPS';

  @override
  String get adminNetworkingAddressHint => 'p. ex. 192.168.1.0/24';

  @override
  String get adminNetworkingKnownProxies => 'Proxies coneguts';

  @override
  String get adminNetworkingProxyHint => 'p. ex. 10.0.0.1';

  @override
  String get adminNetworkingWhitelist => 'Llista blanca';

  @override
  String get adminNetworkingBlacklist => 'Llista negra';

  @override
  String get adminNetworkingAddEntry => 'Afegeix una entrada';

  @override
  String get adminBrandingTitle => 'Marca';

  @override
  String get adminBrandingLoginDisclaimer =>
      'Exempció de responsabilitat d\'inici de sessió';

  @override
  String get adminBrandingLoginDisclaimerHint =>
      'HTML que es mostra a sota del formulari d\'inici de sessió';

  @override
  String get adminBrandingCustomCss => 'CSS personalitzat';

  @override
  String get adminBrandingCustomCssHint =>
      'CSS personalitzat aplicat a la interfície web';

  @override
  String get adminBrandingEnableSplash => 'Activa la pantalla de presentació';

  @override
  String get adminBrandingSplashUpload => 'Carrega una imatge';

  @override
  String get adminBrandingSplashUploaded =>
      'S\'ha actualitzat la pantalla de presentació';

  @override
  String get adminBrandingSplashUploadFailed =>
      'No s\'ha pogut carregar la pantalla de presentació';

  @override
  String get adminBrandingSplashDeleted =>
      'S\'ha eliminat la pantalla de presentació';

  @override
  String get adminBrandingNoSplash =>
      'Cap pantalla de presentació personalitzada';

  @override
  String get adminPlaybackHwAccel => 'Acceleració de maquinari';

  @override
  String get adminPlaybackHwAccelLabel => 'Acceleració de maquinari';

  @override
  String get adminPlaybackEnableHwEncoding =>
      'Activa la codificació de maquinari';

  @override
  String get adminPlaybackQsvDevice => 'Dispositiu QSV';

  @override
  String get adminPlaybackEnhancedNvdec =>
      'Activa el descodificador NVDEC millorat';

  @override
  String get adminPlaybackPreferNativeDecoder =>
      'Prefereix el descodificador per maquinari natiu del sistema';

  @override
  String get adminPlaybackColorDepth10Hevc => 'Descodificació HEVC de 10 bits';

  @override
  String get adminPlaybackColorDepth10Vp9 => 'Descodificació VP9 de 10 bits';

  @override
  String get adminPlaybackColorDepth10HevcRext =>
      'Descodificació HEVC RExt de 8/10 bits';

  @override
  String get adminPlaybackColorDepth12HevcRext =>
      'Descodificació HEVC RExt de 12 bits';

  @override
  String get adminPlaybackHwEncodingSection => 'Codificació per maquinari';

  @override
  String get adminPlaybackAllowHevcEncoding => 'Permet la codificació HEVC';

  @override
  String get adminPlaybackAllowAv1Encoding => 'Permet la codificació AV1';

  @override
  String get adminPlaybackIntelLowPowerH264 =>
      'Activa el codificador H.264 de baix consum d\'Intel';

  @override
  String get adminPlaybackIntelLowPowerHevc =>
      'Activa el codificador HEVC de baix consum d\'Intel';

  @override
  String get adminPlaybackToneMapping => 'Mapatge de tons';

  @override
  String get adminPlaybackEnableTonemapping => 'Activa el mapatge de tons';

  @override
  String get adminPlaybackEnableVppTonemapping =>
      'Activa el mapatge de tons VPP';

  @override
  String get adminPlaybackEnableVtTonemapping =>
      'Activa el mapatge de tons de VideoToolbox';

  @override
  String get adminPlaybackTonemappingAlgorithm =>
      'Algorisme de mapatge de tons';

  @override
  String get adminPlaybackTonemappingMode => 'Mode de mapatge de tons';

  @override
  String get adminPlaybackTonemappingRange => 'Interval de mapatge de tons';

  @override
  String get adminPlaybackTonemappingDesat =>
      'Dessaturació del mapatge de tons';

  @override
  String get adminPlaybackTonemappingPeak => 'Pic del mapatge de tons';

  @override
  String get adminPlaybackTonemappingParam => 'Paràmetre del mapatge de tons';

  @override
  String get adminPlaybackVppTonemappingBrightness =>
      'Brillantor del mapatge de tons VPP';

  @override
  String get adminPlaybackVppTonemappingContrast =>
      'Contrast del mapatge de tons VPP';

  @override
  String get adminPlaybackEncoderPreset => 'Predefinit del codificador';

  @override
  String get adminPlaybackH264Crf => 'CRF de codificació H.264';

  @override
  String get adminPlaybackH265Crf => 'CRF de codificació H.265 (HEVC)';

  @override
  String get adminPlaybackDeinterlaceMethod => 'Mètode de desentrellaçat';

  @override
  String get adminPlaybackDeinterlaceDoubleRate =>
      'Duplica la velocitat de fotogrames en desentrellaçar';

  @override
  String get adminPlaybackAudioSection => 'Àudio';

  @override
  String get adminPlaybackEnableAudioVbr =>
      'Activa la codificació d\'àudio VBR';

  @override
  String get adminPlaybackDownmixBoost => 'Amplificació del downmix d\'àudio';

  @override
  String get adminPlaybackDownmixAlgorithm => 'Algorisme de downmix a estèreo';

  @override
  String get adminPlaybackMaxMuxingQueue =>
      'Mida màxima de la cua de multiplexació';

  @override
  String get adminPlaybackAutoOption => 'Auto';

  @override
  String get adminPlaybackEncoding => 'Codificació';

  @override
  String get adminPlaybackEncodingThreads => 'Codificació de fils';

  @override
  String get adminPlaybackFallbackFont =>
      'Activa el tipus de lletra alternatiu';

  @override
  String get adminPlaybackFallbackFontPath => 'Ruta de la font alternativa';

  @override
  String get adminPlaybackStreaming => 'Transmissió en continu';

  @override
  String get adminResumeVideo => 'Vídeo';

  @override
  String get adminResumeAudiobooks => 'Audiollibres';

  @override
  String get adminStreamingBitrateLimit =>
      'Límit de velocitat de bits del client remot (Mbps)';

  @override
  String get adminStreamingBitrateLimitHint => 'Deixeu buit o 0 per il·limitat';

  @override
  String get adminTrickplayHwAccel => 'Activa l\'acceleració de maquinari';

  @override
  String get adminTrickplayHwEncoding => 'Activa la codificació de maquinari';

  @override
  String get adminTrickplayKeyFrameOnly =>
      'Activa l\'extracció només de fotogrames clau';

  @override
  String get adminTrickplayKeyFrameOnlySubtitle =>
      'Més ràpid però amb menor precisió';

  @override
  String get adminTrickplayNonBlocking => 'Sense bloqueig';

  @override
  String get adminTrickplayBlocking => 'Bloqueig';

  @override
  String get adminTrickplayPriorityHigh => 'Alt';

  @override
  String get adminTrickplayPriorityAboveNormal => 'Per sobre del normal';

  @override
  String get adminTrickplayPriorityNormal => 'Normal';

  @override
  String get adminTrickplayPriorityBelowNormal => 'Per sota de la normalitat';

  @override
  String get adminTrickplayPriorityIdle => 'Inactiu';

  @override
  String get adminTrickplayImageSettings => 'Configuració de la imatge';

  @override
  String get adminTrickplayInterval => 'Interval (ms)';

  @override
  String get adminTrickplayIntervalSubtitle =>
      'Amb quina freqüència capturar fotogrames';

  @override
  String get adminTrickplayWidthResolutionsHint =>
      'Amplades de píxels separades per comes (p. ex., 320)';

  @override
  String get adminTrickplayQuality => 'Qualitat';

  @override
  String get adminTrickplayQScale => 'Escala de qualitat';

  @override
  String get adminTrickplayQScaleSubtitle =>
      'Valors més baixos = millor qualitat, fitxers més grans';

  @override
  String get adminTrickplayJpegQuality => 'Qualitat JPEG';

  @override
  String get adminTrickplayProcessing => 'Tramitació';

  @override
  String get adminTasksEmpty => 'No s\'han trobat tasques programades';

  @override
  String get adminTasksNoFilterMatch =>
      'Cap tasca coincideix amb el filtre actual';

  @override
  String get adminTaskCancelling => 'S\'està cancel·lant...';

  @override
  String get adminTaskRunning => 'Córrer...';

  @override
  String get adminTaskNeverRun => 'No córrer mai';

  @override
  String get adminTaskStop => 'Atura';

  @override
  String get adminRunningTasks => 'Tasques en execució';

  @override
  String get adminTaskRun => 'Corre';

  @override
  String get adminTaskDetailLastExecution => 'Última Execució';

  @override
  String get adminTaskDetailStarted => 'Començat';

  @override
  String get adminTaskDetailEnded => 'S\'ha acabat';

  @override
  String get adminTaskDetailDuration => 'Durada';

  @override
  String get adminTaskDetailErrorLabel => 'Error:';

  @override
  String adminTaskTriggerDaily(String time) {
    return 'Cada dia a $time';
  }

  @override
  String adminTaskTriggerWeekly(String day, String time) {
    return 'Cada $day a $time';
  }

  @override
  String get adminTaskTriggerStartup => 'A l\'inici de l\'aplicació';

  @override
  String get adminTaskTriggerTypeDaily => 'Diàriament';

  @override
  String get adminTaskTriggerTypeWeekly => 'Setmanalment';

  @override
  String get adminTaskTriggerTypeInterval => 'En un interval';

  @override
  String get adminTaskTriggerIntervalLabel => 'Interval';

  @override
  String get adminTaskTriggerEveryHour => 'Cada hora';

  @override
  String adminTaskTriggerHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hores',
      one: '1 hora',
    );
    return '$_temp0';
  }

  @override
  String get adminTaskTriggerTime => 'Temps';

  @override
  String get adminActivityJustNow => 'Just ara';

  @override
  String get adminActivityLastHour => 'Última hora';

  @override
  String get adminActivityToday => 'Avui';

  @override
  String get adminActivityYesterday => 'Ahir';

  @override
  String get adminActivityOlder => 'Més vell';

  @override
  String adminActivityDaysAgo(int days) {
    return 'Fa ${days}d';
  }

  @override
  String adminActivityHoursAgo(int hours) {
    return 'Fa ${hours}h';
  }

  @override
  String adminActivityMinutesAgo(int minutes) {
    return 'Fa ${minutes}m';
  }

  @override
  String get adminActivityNow => 'ara';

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
    return '$day/$month';
  }

  @override
  String get adminTrickplayDescription =>
      'Configura la generació d\'imatges Trickplay per a les miniatures de previsualització de cerca.';

  @override
  String get adminNetworkingPublicHttpsPort => 'Port HTTPS públic';

  @override
  String get adminNetworkingBaseUrl => 'URL base';

  @override
  String get adminNetworkingBaseUrlHint => 'p. ex. /jellyfin';

  @override
  String get adminNetworkingPublicHttpPort => 'Port HTTP públic';

  @override
  String get adminNetworkingRequireHttps => 'Exigeix HTTPS';

  @override
  String get adminNetworkingRequireHttpsHint =>
      'Redirigeix totes les sol·licituds remotes a HTTPS. No té cap efecte si el servidor no té un certificat vàlid.';

  @override
  String get adminNetworkingCertPassword => 'Contrasenya del certificat';

  @override
  String get adminNetworkingEnableIpv4 => 'Activa IPv4';

  @override
  String get adminNetworkingEnableIpv6 => 'Activa IPv6';

  @override
  String get adminNetworkingLocalSubnets => 'Xarxes LAN';

  @override
  String get adminNetworkingRemoteIpFilterLabel => 'Filtre IP remot';

  @override
  String get adminPlaybackVaapiDevice => 'Dispositiu VA-API';

  @override
  String get adminPlaybackAutomatic => '0 = automàtic';

  @override
  String get adminPlaybackTranscodeTempPath =>
      'Ruta temporal de transcodificació';

  @override
  String get adminPlaybackSegmentDeletion => 'Permet la supressió de segments';

  @override
  String get adminPlaybackSegmentKeep => 'Manteniment del segment (segons)';

  @override
  String get adminPlaybackThrottleBuffering => 'Limita la memòria intermèdia';

  @override
  String get adminPlaybackThrottleDelay => 'Retard de limitació (segons)';

  @override
  String get adminPlaybackEnableSubtitleExtraction =>
      'Permet l\'extracció de subtítols sobre la marxa';

  @override
  String get adminResumeMinPct => 'Percentatge mínim de currículum';

  @override
  String get adminResumeMinPctSubtitle =>
      'El contingut s\'ha de reproduir més enllà d\'aquest percentatge per desar el progrés';

  @override
  String get adminResumeMaxPct => 'Percentatge màxim de currículum';

  @override
  String get adminResumeMaxPctSubtitle =>
      'El contingut es considera que s\'ha reproduït completament després d\'aquest percentatge';

  @override
  String get adminResumeMinDuration => 'Durada mínima del currículum (segons)';

  @override
  String get adminResumeMinDurationSubtitle =>
      'Els elements més curts que aquest no es poden reprendre';

  @override
  String get adminTrickplayScanBehavior => 'Comportament d\'escaneig';

  @override
  String get adminTrickplayProcessPriority => 'Prioritat del procés';

  @override
  String get adminTrickplayTileWidth => 'Amplada de rajoles';

  @override
  String get adminTrickplayTileHeight => 'Alçada de rajoles';

  @override
  String get adminTrickplayProcessThreads => 'Processar fils';

  @override
  String get adminTrickplayWidthResolutions => 'Resolucions d\'amplada';

  @override
  String get adminMetadataDefault => 'Per defecte';

  @override
  String get adminMetadataContentTypeUpdated =>
      'S\'ha actualitzat el tipus de contingut';

  @override
  String adminMetadataContentTypeFailed(String error) {
    return 'No s\'ha pogut actualitzar el tipus de contingut: $error';
  }

  @override
  String get adminGeneralSlowResponseThreshold =>
      'Llindar de resposta lenta (ms)';

  @override
  String get adminGeneralEnableSlowResponse =>
      'Activa els avisos de resposta lenta';

  @override
  String get adminGeneralQuickConnect => 'Activa Quick Connect';

  @override
  String get adminGeneralSectionServer => 'Servidor';

  @override
  String get adminGeneralSectionMetadata => 'Metadades';

  @override
  String get adminGeneralSectionPaths => 'Camins';

  @override
  String get adminGeneralSectionPerformance => 'Rendiment';

  @override
  String get adminGeneralCachePath => 'Camí de la memòria cau';

  @override
  String get adminGeneralMetadataPath => 'Camí de metadades';

  @override
  String get adminGeneralServerName => 'Nom del servidor';

  @override
  String get adminGeneralDisplayLanguage => 'Idioma de visualització preferit';

  @override
  String get adminSettingsLoadFailed =>
      'No s\'ha pogut carregar la configuració';

  @override
  String adminChannelMappingsUpdateFailed(String error) {
    return 'No s\'han pogut actualitzar els mapes: $error';
  }

  @override
  String adminTimeLimitDuration(String duration) {
    return 'Límit de temps: $duration';
  }

  @override
  String get folders => 'Carpetes';

  @override
  String get libraries => 'Biblioteques';

  @override
  String get syncPlay => 'SyncPlay';

  @override
  String get syncPlayDisabledTitle => 'SyncPlay desactivat';

  @override
  String get syncPlayDisabledMessage =>
      'Activeu SyncPlay a Configuració per utilitzar la reproducció sincronitzada.';

  @override
  String get syncPlayServerUnsupportedTitle => 'Servidor no compatible';

  @override
  String get syncPlayServerUnsupportedMessage =>
      'SyncPlay requereix un servidor Jellyfin. El servidor actual no ho admet.';

  @override
  String get syncPlayGroupFallbackName => 'Grup SyncPlay';

  @override
  String get syncPlayGroupTooltip => 'Grup SyncPlay';

  @override
  String syncPlayParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count participants',
      one: '$count participant',
    );
    return '$_temp0';
  }

  @override
  String get syncPlayIgnoreWait => 'Ignora l\'espera';

  @override
  String get syncPlayIgnoreWaitSubtitle =>
      'No mantingueu el grup aixecat mentre aquest dispositiu es guarda a la memòria intermèdia';

  @override
  String get syncPlayContinueLocallyNoWait =>
      'Continueu localment sense esperar membres lents';

  @override
  String get syncPlayRepeat => 'Repetiu';

  @override
  String get syncPlayRepeatSubtitle =>
      'Torna a reproduir un element o tota la cua';

  @override
  String get syncPlayRepeatOne => 'Un';

  @override
  String get syncPlayShuffleSubtitle =>
      'Reprodueix la cua en ordre o de manera aleatòria';

  @override
  String get syncPlayShuffleModeShuffled => 'Remenat';

  @override
  String get syncPlayShuffleModeSorted => 'Ordenat';

  @override
  String get syncPlayParticipantYou => 'Tu';

  @override
  String syncPlayGroupSubtitle(String participants, String detail) {
    return '$participants · $detail';
  }

  @override
  String get syncPlayNothingQueued => 'encara no hi ha res a la cua';

  @override
  String get syncPlayOthersCanJoinHint =>
      'Els altres s\'hi poden unir des de la seva pantalla de SyncPlay mentre aquest grup existeixi.';

  @override
  String get syncPlaySyncCurrentQueue =>
      'Sincronitza la cua de reproducció actual';

  @override
  String get syncPlaySyncCurrentQueueSubtitle =>
      'Substituïu la cua del grup pel que es reprodueix localment';

  @override
  String get syncPlayLeaveGroup => 'Abandonar el grup';

  @override
  String get syncPlayGroupQueue => 'Cua de grup';

  @override
  String syncPlayQueueItemFallback(int index) {
    return 'Element $index';
  }

  @override
  String get syncPlayPlayNow => 'Reprodueix';

  @override
  String get syncPlayCreateNewGroup => 'Crea un grup nou';

  @override
  String get syncPlayCreateGroupSubtitle =>
      'Mira-ho amb tothom qui s\'hi uneixi';

  @override
  String get syncPlayGroupName => 'Nom del grup';

  @override
  String get syncPlayDefaultGroupName => 'El meu grup de SyncPlay';

  @override
  String get syncPlayCreateGroup => 'Crear grup';

  @override
  String get syncPlayAvailableGroups => 'Grups disponibles';

  @override
  String syncPlayAvailableGroupsCount(int count) {
    return 'Grups disponibles · $count';
  }

  @override
  String get syncPlayNoGroupsAvailable => 'No hi ha grups disponibles';

  @override
  String get syncPlayNoGroupsAvailableHint =>
      'Els grups que creïn altres persones en aquest servidor apareixeran aquí.';

  @override
  String get syncPlayJoinGroupQuestion => 'Vols unir-te al grup de SyncPlay?';

  @override
  String get syncPlayJoinGroupWarning =>
      'Unir-se a un grup de SyncPlay pot substituir la vostra cua de reproducció actual. Continuar?';

  @override
  String get syncPlayJoinReplacesQueueNote =>
      'Unir-te a un grup pot substituir la teva cua de reproducció actual.';

  @override
  String get syncPlayJoin => 'Uneix-te';

  @override
  String get syncPlayStateIdle => 'Inactiu';

  @override
  String get syncPlayStateWaiting => 'Esperant';

  @override
  String get syncPlayStatePaused => 'En pausa';

  @override
  String get syncPlayStatePlaying => 'Reproduint';

  @override
  String syncPlayUserJoinedGroup(String userName) {
    return '$userName s\'ha unit al grup SyncPlay';
  }

  @override
  String syncPlayUserLeftGroup(String userName) {
    return '$userName va sortir del grup SyncPlay';
  }

  @override
  String get syncPlayAccessDeniedTitle => 'Accés a SyncPlay denegat';

  @override
  String get syncPlayAccessDeniedMessage =>
      'No teniu accés a un o més elements d\'aquest grup de SyncPlay. Demaneu al propietari del grup que verifiqui els permisos de la biblioteca o escolliu una cua diferent.';

  @override
  String syncPlaySyncingPlaybackToGroup(String groupName) {
    return 'S\'està sincronitzant la reproducció amb $groupName';
  }

  @override
  String get voiceSearchUnavailable => 'La cerca per veu no està disponible.';

  @override
  String get dolbyVisionDirectPlayFailedTitle =>
      'La reproducció directa de Dolby Vision ha fallat';

  @override
  String get dolbyVisionDirectPlayFailedMessage =>
      'La reproducció directa no s\'ha pogut iniciar per a aquest flux de Dolby Vision. Tornar a provar d\'utilitzar la transcodificació del servidor?';

  @override
  String get retryWithTranscode => 'Torna-ho a provar amb la transcodificació';

  @override
  String get dolbyVisionNotSupportedTitle => 'Dolby Vision no compatible';

  @override
  String get dolbyVisionNotSupportedMessage =>
      'Aquest dispositiu no pot descodificar el contingut Dolby Vision directament. Utilitzeu la alternativa HDR10 o sol·liciteu la transcodificació del servidor.';

  @override
  String get rememberMyChoice => 'Recordeu la meva elecció';

  @override
  String get playHdr10Fallback => 'Reprodueix HDR10 alternativa';

  @override
  String get requestTranscode => 'Sol·licita la transcodificació';

  @override
  String integrationRowsDiscoveredCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# files descobertes',
      one: '# fila descoberta',
    );
    return '$_temp0';
  }

  @override
  String get seeAll => 'Veure-ho tot';

  @override
  String get noItems => 'No hi ha articles';

  @override
  String get switchUser => 'Canvia d\'usuari';

  @override
  String get remoteControl => 'Control remot';

  @override
  String get mediaBarLoading => 'S\'està carregant la barra multimèdia...';

  @override
  String get mediaBarError => 'La barra multimèdia no s\'ha pogut carregar';

  @override
  String get offlineServerUnavailable =>
      'Connectat a Internet, però el servidor actual no està disponible.';

  @override
  String get offlineNoInternet =>
      'Estàs fora de línia. Només el contingut baixat està disponible.';

  @override
  String get offlineFileNotAvailable => 'Fitxer no disponible';

  @override
  String get offlineSwitchServer => 'Canvia de servidor';

  @override
  String get offlineSavedMedia => 'Baixades';

  @override
  String get offlineBannerTitle => 'No tens connexió';

  @override
  String get offlineBannerSubtitle => 'Es mostren les teves baixades';

  @override
  String get serverUnreachableBannerTitle =>
      'No es pot connectar amb el teu servidor';

  @override
  String get serverUnreachableBannerSubtitle =>
      'Es reprodueix des de les baixades fins que torni';

  @override
  String get castGoogleCast => 'Google Cast';

  @override
  String get castAirPlay => 'AirPlay';

  @override
  String get castDlna => 'DLNA';

  @override
  String get castRemotePlayback => 'Reproducció remota';

  @override
  String castControlFailed(String error) {
    return 'El control de l\'emissió ha fallat: $error';
  }

  @override
  String castKindControls(String kind) {
    return 'Controls de $kind';
  }

  @override
  String get castDeviceVolume => 'Volum del dispositiu';

  @override
  String get castVolumeUnavailable => 'No disponible';

  @override
  String castStopKind(String kind) {
    return 'Atura $kind';
  }

  @override
  String get audioLabel => 'Àudio';

  @override
  String get subtitlesLabel => 'Subtítols';

  @override
  String get pinConfirmTitle => 'Confirmeu el PIN';

  @override
  String get pinSetTitle => 'Estableix el PIN';

  @override
  String get pinEnterTitle => 'Introduïu el PIN';

  @override
  String get pinReenterToConfirm =>
      'Torna a introduir el teu PIN per confirmar';

  @override
  String pinEnterNDigit(int length) {
    return 'Introduïu un PIN de $length';
  }

  @override
  String pinEnterYourNDigit(int length) {
    return 'Introduïu el vostre PIN de dígits $length';
  }

  @override
  String get kidsMode => 'Mode infantil';

  @override
  String get kidsModeSubtitle =>
      'Simplifica l\'aplicació i bloqueja la sortida amb un PIN';

  @override
  String get kidsModeExit => 'Surt del mode infantil';

  @override
  String get kidsModeExitSubtitle =>
      'Introdueix el PIN per recuperar l\'aplicació completa';

  @override
  String get kidsModeNoPin =>
      'No hi ha cap PIN del mode infantil en aquest dispositiu, així que el mode infantil es manté activat. Si esborres les dades de l\'aplicació, es desactiva.';

  @override
  String get kidsShowsTitle => 'Les meves sèries';

  @override
  String get kidsShowsSayIt => 'Digues-ho';

  @override
  String get kidsShowsSpellIt => 'Lletreja-ho';

  @override
  String get kidsShowsEmpty => 'Encara no hi ha sèries aquí';

  @override
  String get kidsSpellPickLetter => 'Tria una lletra';

  @override
  String kidsSpellNoMatch(String letters) {
    return 'No hi ha res que es digui «$letters»';
  }

  @override
  String get kidsSpellTryAnother =>
      'Prova una altra lletra o tria\'n un d\'aquests';

  @override
  String get kidsMoviesTitle => 'Les meves pel·lícules';

  @override
  String get kidsMoviesEmpty => 'Encara no hi ha pel·lícules aquí';

  @override
  String get kidsGamesTitle => 'Els meus jocs';

  @override
  String get kidsGamesEmpty => 'Encara no hi ha jocs aquí';

  @override
  String kidsHomeGreeting(String name) {
    return 'Hola, $name!';
  }

  @override
  String kidsModeAsk(String names) {
    return 'Demana-ho a $names';
  }

  @override
  String get kidsModeAskSubtitle =>
      'Els envia un missatge perquè desactivin el mode infantil';

  @override
  String kidsModeAskOr(String first, String last) {
    return '$first o $last';
  }

  @override
  String kidsModeAskWaiting(String names) {
    return 'S\'està esperant que $names respongui';
  }

  @override
  String kidsModeAskYes(String title) {
    return '$title ha dit que sí';
  }

  @override
  String kidsModeAskNo(String title) {
    return '$title ha dit que ara no';
  }

  @override
  String get kidsModeAskEnded =>
      'No ha respost ningú. Ho pots tornar a demanar més tard.';

  @override
  String get kidsModeAskFailed =>
      'No s\'ha pogut enviar el missatge. Torna-ho a provar.';

  @override
  String kidsAskTitle(String name) {
    return '$name vol sortir del mode infantil';
  }

  @override
  String kidsAskBody(String name) {
    return 'Si ho aproves, es desactivarà el mode infantil al dispositiu que fa servir $name.';
  }

  @override
  String kidsAskApproved(String name) {
    return 'S\'està desactivant el mode infantil per a $name';
  }

  @override
  String kidsAskDenied(String name) {
    return 'El mode infantil continua activat per a $name';
  }

  @override
  String kidsAskAlreadyAnswered(String title) {
    return '$title ja ha respost';
  }

  @override
  String get kidsAskGone => 'Aquesta sol·licitud ja ha acabat';

  @override
  String get kidsAskInKidsMode =>
      'Aquest dispositiu és en mode infantil, així que un adult ha de respondre des del seu propi dispositiu.';

  @override
  String kidsModePinToSwitchUser(String name) {
    return 'Introdueix el PIN del mode infantil per canviar a $name';
  }

  @override
  String get kidsPlayerWords => 'Paraules a la pantalla';

  @override
  String get kidsPlayerAlmostDone => 'Ja gairebé està!';

  @override
  String get pinIncorrect => 'PIN incorrecte';

  @override
  String pinTryAgainIn(String wait) {
    return 'Massa intents. Torna-ho a provar d\'aquí a $wait.';
  }

  @override
  String get pinMismatch => 'Els PIN no coincideixen';

  @override
  String get pinForgot => 'Heu oblidat el PIN?';

  @override
  String get pinClear => 'Neteja';

  @override
  String get pinBackspace => 'Retrocés';

  @override
  String get quickConnectAuthorized =>
      'S\'ha autoritzat la sol·licitud de Quick Connect.';

  @override
  String get quickConnectInvalidOrExpired =>
      'El codi de Quick Connect no és vàlid o ha caducat.';

  @override
  String get quickConnectNotSupported =>
      'Quick Connect no és compatible amb aquest servidor.';

  @override
  String get quickConnectAuthorizeFailed =>
      'No s\'ha pogut autoritzar el codi de Quick Connect.';

  @override
  String get quickConnectDisabled =>
      'Quick Connect està desactivat en aquest servidor.';

  @override
  String get quickConnectForbidden =>
      'El vostre compte no pot autoritzar aquesta sol·licitud de Quick Connect.';

  @override
  String get quickConnectNotFound =>
      'No s\'ha trobat el codi de Quick Connect. Proveu amb un codi nou.';

  @override
  String quickConnectFailedWithMessage(String message) {
    return 'Quick Connect ha fallat: $message';
  }

  @override
  String get quickConnectEnterCode => 'Introduïu el codi';

  @override
  String get quickConnectAuthorize => 'Autoritzar';

  @override
  String remoteCommandFailed(String error) {
    return 'L\'ordre ha fallat: $error';
  }

  @override
  String get remoteControlTitle => 'Control remot';

  @override
  String get remoteFailedToLoadSessions =>
      'No s\'han pogut carregar les sessions';

  @override
  String get remoteNoSessions => 'Sense sessions controlables';

  @override
  String get remoteStartPlayback =>
      'Inicia la reproducció en un altre dispositiu';

  @override
  String get unknownUser => 'Desconegut';

  @override
  String get unknownItem => 'Desconegut';

  @override
  String get remoteNothingPlaying => 'No es reprodueix res en aquesta sessió';

  @override
  String get castingStarted =>
      'L\'emissió ha començat al dispositiu seleccionat';

  @override
  String castingFailed(String error) {
    return 'No s\'ha pogut començar a emetre: $error';
  }

  @override
  String get noRemoteDevices =>
      'No hi ha cap dispositiu de reproducció remota disponible.';

  @override
  String get noRemoteDevicesIos =>
      'No hi ha cap dispositiu de reproducció remota disponible.\n\nA iOS, és possible que els objectius d\'AirPlay no estiguin disponibles al simulador.';

  @override
  String get trackActionPlayNext => 'Reproduir a continuació';

  @override
  String get trackActionViewDetails => 'Veure detalls';

  @override
  String get trackActionAddToQueue => 'Afegeix a la cua';

  @override
  String get trackActionAddToPlaylist => 'Afegeix a la llista de reproducció';

  @override
  String get trackActionCancelDownload => 'Cancel·la la baixada';

  @override
  String get trackActionDeleteFromPlaylist =>
      'Suprimeix de la llista de reproducció';

  @override
  String get trackActionMoveUp => 'Mou cap amunt';

  @override
  String get trackActionMoveDown => 'Mou cap avall';

  @override
  String get trackActionRemoveFromFavorites => 'Elimina dels preferits';

  @override
  String get trackActionAddToFavorites => 'Afegeix a Preferits';

  @override
  String get trackActionGoToAlbum => 'Vés a l\'àlbum';

  @override
  String get trackActionGoToArtist => 'Vés a Artista';

  @override
  String trackActionDownloading(String name) {
    return 'S\'està baixant $name...';
  }

  @override
  String get trackActionDeletedFile => 'S\'ha suprimit el fitxer baixat';

  @override
  String get trackActionDeleteFileFailed =>
      'No s\'ha pogut suprimir el fitxer baixat';

  @override
  String get shuffleBy => 'Barrejar per';

  @override
  String get shuffleLibrary => 'Biblioteca';

  @override
  String get shuffleGenre => 'Gènere';

  @override
  String get posterDisplayTitle => 'Mostra';

  @override
  String get posterImageType => 'Tipus d\'imatge';

  @override
  String get imageTypePoster => 'Pòster';

  @override
  String get imageTypeThumbnail => 'Miniatura';

  @override
  String get imageTypeBanner => 'Bandera';

  @override
  String get playlistAddFailed =>
      'No s\'ha pogut afegir a la llista de reproducció';

  @override
  String get playlistCreateFailed =>
      'No s\'ha pogut crear la llista de reproducció';

  @override
  String get playlistNew => 'Nova llista de reproducció';

  @override
  String get playlistCreate => 'Crear';

  @override
  String get playlistCreateNew => 'Crea una nova llista de reproducció';

  @override
  String get playlistNoneFound => 'No s\'han trobat llistes de reproducció';

  @override
  String get addToPlaylist => 'Afegeix a la llista de reproducció';

  @override
  String get removeFromPlaylist => 'Elimina de la llista de reproducció';

  @override
  String removeFromPlaylistConfirm(String item, String playlist) {
    return 'Vols eliminar $item de $playlist?';
  }

  @override
  String get removeFromPlaylistFailed =>
      'No s\'ha pogut eliminar de la llista de reproducció';

  @override
  String get lyricsNotAvailable => 'No hi ha lletra disponible';

  @override
  String get upNext => 'A continuació';

  @override
  String get playNext => 'Reproduir a continuació';

  @override
  String get stillWatchingContent =>
      'La reproducció s\'ha posat en pausa. Encara estàs mirant?';

  @override
  String get stillWatchingStop => 'Atura';

  @override
  String get stillWatchingContinue => 'Continua';

  @override
  String skipSegment(String segment) {
    return 'Omet $segment';
  }

  @override
  String get liveTv => 'TV en directe';

  @override
  String get continueWatchingAndNextUp => 'Continueu mirant i a continuació';

  @override
  String downloadingBatchProgress(int current, int total, String fileName) {
    return 'S\'està baixant $current/$total — $fileName';
  }

  @override
  String downloadingFile(String fileName) {
    return 'S\'està baixant $fileName';
  }

  @override
  String get nextEpisode => 'Següent episodi';

  @override
  String get moreFromThisSeason => 'Més d\'aquesta temporada';

  @override
  String get playerTooltipPlaybackSpeed => 'Velocitat de reproducció';

  @override
  String get playerTooltipCastControls => 'Controls d\'emissió';

  @override
  String get playerTooltipPlaybackQuality => 'Taxa de bits';

  @override
  String get playerTooltipEnterFullscreen => 'Entra a pantalla completa';

  @override
  String get playerTooltipExitFullscreen => 'Sortir de pantalla completa';

  @override
  String get playerTooltipFloatOnTop => 'Flota a sobre';

  @override
  String get playerTooltipExitFloatOnTop =>
      'Desactiva el flotador a la part superior';

  @override
  String get playerTooltipPictureInPicture => 'Imatge sobre imatge';

  @override
  String get playerTooltipExitPictureInPicture =>
      'Surt de la imatge sobre imatge';

  @override
  String get playerPlayingInPictureInPicture =>
      'S\'està reproduint en imatge sobre imatge';

  @override
  String get playerTooltipLockLandscape => 'Paisatge de bloqueig';

  @override
  String get playerTooltipUnlockOrientation => 'Permetre la rotació';

  @override
  String get playerTooltipPrevious => 'Anterior';

  @override
  String get playerTooltipSeekBack => 'Busca enrere';

  @override
  String get playerTooltipSeekForward => 'Busca endavant';

  @override
  String get playerTooltipMinimize => 'Minimitza el reproductor';

  @override
  String get miniPlayerOpenPlayer => 'Obre el reproductor';

  @override
  String get contextMenuMarkWatched => 'Marca com a vist';

  @override
  String get contextMenuMarkUnwatched => 'Marca com a no vist';

  @override
  String get contextMenuAddToFavorites => 'Afegeix a Preferits';

  @override
  String get contextMenuRemoveFromFavorites => 'Elimina dels preferits';

  @override
  String get contextMenuGoToSeason => 'Ves a la temporada';

  @override
  String get contextMenuGoToSeries => 'Vés a Sèrie';

  @override
  String get contextMenuHideFromContinueWatching => 'Amaga de Continuar mirant';

  @override
  String get contextMenuHideFromNextUp => 'Amaga d\'A continuació';

  @override
  String get contextMenuAddToCollection => 'Afegeix a una col·lecció';

  @override
  String get contextMenuRemoveFromCollection => 'Elimina de la col·lecció';

  @override
  String removeFromCollectionConfirm(String item, String collection) {
    return 'Vols eliminar $item de $collection? L\'element es manté a la teva biblioteca.';
  }

  @override
  String get removeFromCollectionFailed =>
      'No s\'ha pogut eliminar de la col·lecció';

  @override
  String get settingsAdministrationSubtitle =>
      'Accediu al panell d\'administració del servidor';

  @override
  String get settingsDynamicContent => 'Contingut dinàmic';

  @override
  String get settingsDynamicContentSubtitle =>
      'Barra multimèdia i superposicions visuals';

  @override
  String get settingsAboutSubtitle =>
      'Versió de l\'aplicació, informació legal i crèdits';

  @override
  String get settingsSortServersBy => 'Ordena servidors per';

  @override
  String get settingsLastUsed => 'Darrer ús';

  @override
  String get settingsAlphabetical => 'Alfabètic';

  @override
  String get settingsAllowSelfSignedCerts =>
      'Permet els certificats autosignats';

  @override
  String get settingsAllowSelfSignedCertsSubtitle =>
      'Confia en els servidors que utilitzen certificats TLS autosignats o d\'una CA privada. Activa-ho només per als servidors que controlis. Això desactiva la validació de certificats per a totes les connexions.';

  @override
  String get untrustedServerCertificate =>
      'No es confia en el certificat d\'aquest servidor. Si és el teu propi servidor i fa servir un certificat autosignat o privat, pots permetre\'l aquí.';

  @override
  String get clientCertTitle => 'Certificat de client';

  @override
  String clientCertHost(String host) {
    return 'Certificat per a $host';
  }

  @override
  String get clientCertChooseFile => 'Tria un fitxer';

  @override
  String get clientCertPassword => 'Contrasenya del certificat';

  @override
  String get clientCertStartUpload => 'Envia des del telèfon';

  @override
  String get clientCertUploadHint =>
      'Escaneja aquest codi amb el telèfon, o obre l\'adreça al seu navegador, i després tria el fitxer i introdueix-ne la contrasenya.';

  @override
  String get clientCertStopUpload => 'Deixa d\'esperar';

  @override
  String get clientCertNoFileData =>
      'No s\'ha pogut llegir el fitxer. Torna-ho a provar.';

  @override
  String get clientCertPickFailed =>
      'No s\'ha pogut obrir el selector de fitxers.';

  @override
  String get clientCertUploadFailed =>
      'No s\'ha pogut iniciar la pàgina de pujada. Torna-ho a provar.';

  @override
  String get clientCertNoSecureStorage =>
      'Aquest dispositiu no té emmagatzematge segur, així que no es pot desar el certificat. A Linux, instal·la libsecret i torna-ho a provar.';

  @override
  String get clientCertDecodeFailed =>
      'No s\'ha pogut llegir aquest fitxer com a certificat. Assegura\'t que sigui un .p12 o un .pfx.';

  @override
  String get clientCertWrongPassword =>
      'Aquesta contrasenya no desbloqueja aquest certificat.';

  @override
  String get clientCertRequired =>
      'Aquest servidor necessita un certificat de client (mTLS). Afegeix-ne un per a aquest amfitrió per continuar.';

  @override
  String clientCertExpired(String date) {
    return 'El certificat d\'aquest servidor va caducar el $date. Substitueix-lo per continuar.';
  }

  @override
  String get clientCertAddButton => 'Afegeix un certificat de client';

  @override
  String get settingsClientCertificates => 'Certificats de client';

  @override
  String get settingsClientCertificatesSubtitle =>
      'Certificats que aquesta aplicació presenta als servidors que en requereixen un (mTLS)';

  @override
  String get clientCertSubject => 'Subjecte';

  @override
  String clientCertExpires(String date) {
    return 'Caduca el $date';
  }

  @override
  String get clientCertReplace => 'Substitueix';

  @override
  String get clientCertAdd => 'Afegeix un certificat';

  @override
  String get clientCertAddHostPrompt =>
      'Quin amfitrió necessita un certificat?';

  @override
  String get itemBlockedByParentalControls => 'Això no està disponible';

  @override
  String get blockedRatingsCeilingHint =>
      'Bloquejar una classificació també bloqueja totes les superiors.';

  @override
  String get blockedRatingsUnrankedSection =>
      'Bloqueja només aquesta classificació';

  @override
  String get settingsHomePage => 'Pàgina d\'inici';

  @override
  String get settingsTwentyFourHourClock => 'Rellotge de 24 hores';

  @override
  String get settingsTwentyFourHourClockSubtitle =>
      'Utilitzeu el format de 24 hores allà on es mostri el rellotge';

  @override
  String get settingsDateFormat => 'Format de la data';

  @override
  String get settingsDateFormatDescription =>
      'Tria entre mes-dia, dia-mes o el format predeterminat de la configuració regional per a les dates del calendari i d\'estrena';

  @override
  String get dateFormatSystem => 'Predeterminat de la configuració regional';

  @override
  String get dateFormatMonthDay => 'Mes / Dia (nov. 10)';

  @override
  String get dateFormatDayMonth => 'Dia / Mes (10 nov.)';

  @override
  String get settingsShowShuffleButtonInNavigation =>
      'Mostra el botó «Sorprèn-me» a la barra de navegació';

  @override
  String get settingsShowGenresButtonInNavigation =>
      'Mostra el botó de gèneres a la barra de navegació';

  @override
  String get settingsShowFavoritesButtonInNavigation =>
      'Mostra el botó de preferits a la barra de navegació';

  @override
  String get settingsShowLiveTvButtonInNavigation =>
      'Mostra el botó de TV en directe a la barra de navegació quan el servidor tingui una biblioteca de TV en directe';

  @override
  String get settingsShowLibrariesButtonInNavigation =>
      'Mostra el botó de biblioteques a la barra de navegació';

  @override
  String get settingsShowSeerrButtonInNavigation =>
      'Mostra el botó de Seerr a la barra de navegació';

  @override
  String get settingsAlwaysExpandNavbarLabels =>
      'Mostra sempre les etiquetes de text a la barra de navegació superior';

  @override
  String get settingsLibraryVisibilitySubtitle =>
      'Commuta la visibilitat de la pàgina d\'inici per biblioteca. Reinicieu Moonfin perquè els canvis tinguin efecte.';

  @override
  String get settingsMediaBarAndLocalPreviews =>
      'Barra multimèdia i visualitzacions prèvies locals';

  @override
  String get settingsVisualOverlays => 'Superposicions visuals';

  @override
  String get settingsSeasonalSurprise => 'Sorpresa de temporada';

  @override
  String get useNativeEmulator => 'Emulació nativa';

  @override
  String get useNativeEmulatorSubtitle =>
      'Juga a jocs amb nuclis natius en lloc del reproductor web d\'EmulatorJS';

  @override
  String get emulatorCores => 'Nuclis de l\'emulador';

  @override
  String get emulatorCoresSubtitle =>
      'Descargueu sistemes per jugar a jocs de manera nativa';

  @override
  String get emulatorCoresDescription =>
      'Tria quins sistemes vols instal·lar. Els nuclis els proporciona el projecte libretro i permeten que els jocs s’executin de manera nativa, en lloc de fer-ho dins d’una vista del navegador.';

  @override
  String get emulatorCoreDownloading => 'Baixant';

  @override
  String get emulatorCoreUnavailable => 'No disponible per aquest dispositiu';

  @override
  String get emulatorCoreDownloadFailed =>
      'No s\'ha pogut baixar el nucli. Verifica la connexió i torna-ho a provar.';

  @override
  String emulatorCoreResetSettings(String system) {
    return 'Restabliu la configuració del $system als valors per defecte';
  }

  @override
  String get emulatorCoreSettingsReset =>
      'Configuració restablida als valors per defecte.';

  @override
  String get emulatorCoreResetSettingsFailed =>
      'No s\'ha pogut restablir la configuració. Verifiqueu la vostra connexió i torneu-ho a provar.';

  @override
  String get downloadedGames => 'Jocs baixats';

  @override
  String get downloadedGamesSubtitle =>
      'Allibera espai ocupat pels fitxers del joc';

  @override
  String get downloadedGamesDescription =>
      'Els jocs es copien a aquest dispositiu abans d’executar-se. Elimina els que hagis acabat per alliberar espai. Les partides guardades es conserven al servidor i no s\'eliminen.';

  @override
  String get downloadedGamesEmpty =>
      'Encara no s\'ha baixat cap joc en aquest dispositiu.';

  @override
  String downloadedGamesTotal(int count, String size) {
    return '$count jocs, $size';
  }

  @override
  String get removeAllDownloadedGames => 'Elimina-ho tot';

  @override
  String removeDownloadedGameConfirm(String title) {
    return 'Eliminar $title d\'aquest dispositiu? Es tornarà a baixar la propera vegada que el juguis.';
  }

  @override
  String get removeAllDownloadedGamesConfirm =>
      'Eliminar tots els jocs baixats d\'aquest dispositiu? Es tornaran a baixar la propera vegada que els juguis.';

  @override
  String get settingsHigh => 'Alt';

  @override
  String get settingsLow => 'Baixa';

  @override
  String get settingsCustomPath => 'Camí personalitzat';

  @override
  String get settingsEnterDownloadFolderPath =>
      'Introduïu el camí de la carpeta de baixades';

  @override
  String get settingsConcurrentDownloads => 'Baixades concurrents';

  @override
  String get settingsConcurrentDownloadsDescription =>
      'Nombre màxim d\'elements per baixar alhora.';

  @override
  String get settingsAppInfo => 'INFORMACIÓ DE L\'APP';

  @override
  String get settingsReportAnIssue => 'Informar d\'un problema';

  @override
  String get settingsReportAnIssueSubtitle =>
      'Obriu el rastrejador de problemes a GitHub';

  @override
  String get settingsJoinDiscord => 'Uneix-te a Discord';

  @override
  String get settingsJoinDiscordSubtitle => 'Xateja amb la comunitat';

  @override
  String get settingsJoinTheDiscord => 'Uneix-te al Discord';

  @override
  String get settingsSupportMoonfin => 'Suport Moonfin';

  @override
  String get settingsSupportMoonfinSubtitle => 'Dona un cafè al desenvolupador';

  @override
  String get settingsLegal => 'LEGAL';

  @override
  String get settingsLicenses => 'Llicències';

  @override
  String get settingsOpenSourceLicenseNotices =>
      'Avisos de llicència de codi obert';

  @override
  String get settingsPrivacyPolicy => 'Política de privadesa';

  @override
  String get settingsPrivacyPolicySubtitle =>
      'Com Moonfin gestiona les vostres dades';

  @override
  String get settingsCheckForUpdates => 'Comproveu si hi ha actualitzacions';

  @override
  String get settingsCheckForUpdatesSubtitle =>
      'Comproveu l\'últim llançament de Moonfin';

  @override
  String get settingsBoth => 'Tots dos';

  @override
  String get settingsShuffleContentTypeFilter =>
      'Barreja el filtre de tipus de contingut';

  @override
  String get settingsAudioPreferencesSubtitle =>
      'Pistes d\'àudio, processament i opcions de transmissió';

  @override
  String get settingsAutomationAndQueueSubtitle =>
      'Reproducció i seqüenciació automàtica';

  @override
  String get settingsSyncplaySubtitle =>
      'Mira contingut amb amics d\'aquest servidor, tots sincronitzats';

  @override
  String get settingsSkipIntrosAndOutros => 'Ometeu introduccions i altres?';

  @override
  String settingsMediaSegmentTypeAction(String segment) {
    return '$segment Segments';
  }

  @override
  String get settingsMediaSegmentCountdown => 'Compte enrere per els segments';

  @override
  String get settingsProgressBar => 'Barra de progrés';

  @override
  String get settingsTimer => 'Temporitzador';

  @override
  String get settingsNone => 'Cap';

  @override
  String get settingsSkipButtonAutoHide =>
      'Amaga automàticament el botó per saltar';

  @override
  String get settingsSkipButtonAutoHideDescription =>
      'Desactiva automàticament el botó per saltar l\'intro i l\'outro després de pocs segons.';

  @override
  String get settingsPromptUser => 'Usuari prompte';

  @override
  String get settingsSkip => 'Saltar';

  @override
  String get settingsDoNothing => 'No fer res';

  @override
  String get settingsMaxBitrateDescription =>
      'Limiteu la taxa de bits de transmissió. El contingut per sobre d\'aquest llindar es transcodificarà per adaptar-se.';

  @override
  String get settingsMaxResolutionDescription =>
      'Limiteu la resolució màxima que demanarà el reproductor. El contingut de més alta resolució es transcodificarà cap avall.';

  @override
  String get settingsPlayerZoomDescription =>
      'Com s\'ha d\'escalar el vídeo per adaptar-se a la pantalla. «Ampliar per omplir» amplia la imatge fins que omple la pantalla i en retalla les vores. No detecta les franges negres.';

  @override
  String get settingsPlaybackEngineAndroidTv =>
      'Motor de reproducció (Android TV)';

  @override
  String get settingsPlaybackEngineAndroidTvDescription =>
      'Trieu el motor de reproducció predeterminat als dispositius Android TV. Els canvis s\'apliquen a la següent sessió de reproducció.';

  @override
  String get settingsPlaybackEngineMedia3Recommended => 'Media3 (recomanat)';

  @override
  String get settingsPlaybackEngineMpvLegacy => 'mpv (legat)';

  @override
  String get settingsRedetectDisplay => 'Torna a detectar la pantalla';

  @override
  String get settingsRedetectDisplayDescription =>
      'Torna a preguntar al televisor quins formats HDR admet. Utilitza-ho si els títols en Dolby Vision o HDR10 es transcodifiquen després d\'encendre el televisor o el receptor amb retard.';

  @override
  String get settingsDisplayIsSdr => 'El meu televisor no és HDR';

  @override
  String get settingsDisplayIsSdrDescription =>
      'Deixa d\'anunciar la compatibilitat amb HDR per a aquesta pantalla. Utilitza-ho només si la detecció continua informant d\'un HDR que el televisor no pot mostrar realment.';

  @override
  String settingsDisplayRedetected(String formats) {
    return 'S\'ha tornat a detectar la pantalla: $formats';
  }

  @override
  String get settingsDisplayNoHdrDetected => 'No s\'ha detectat cap format HDR';

  @override
  String get settingsDisplayMarkedSdr => 'S\'ha desat la pantalla com a SDR';

  @override
  String get settingsDolbyVisionFallback => 'Dolby Vision Alternativa';

  @override
  String get settingsDolbyVisionFallbackDescription =>
      'Comportament dels títols Dolby Vision en dispositius sense descodificació Dolby Vision.';

  @override
  String get settingsAskEachTime => 'Preguntar cada cop';

  @override
  String get settingsPreferHdr10Fallback => 'Preferiu la alternativa HDR10';

  @override
  String get settingsPreferServerTranscode =>
      'Prefereix la transcodificació del servidor';

  @override
  String get settingsDolbyVisionProfile7DirectPlay =>
      'Dolby Vision Perfil 7 Direct Play';

  @override
  String get settingsDolbyVisionProfile7DirectPlayDescription =>
      'Controla si els fluxos de capa de millora del perfil Dolby Vision 7 han de dirigir la reproducció.';

  @override
  String get settingsAutoAftkrtEnabled => 'Auto';

  @override
  String get settingsEnabledOnThisDevice => 'Habilitat';

  @override
  String get settingsDisabledPreferTranscode => 'Desactivat';

  @override
  String get settingsResumeRewindDescription =>
      'Quan es reprèn la reproducció (des de Continuar mirant o des de la pàgina d\'un element multimèdia), quants segons s\'han de rebobinar?';

  @override
  String get settingsUnpauseRewindDescription =>
      'Quan es reprèn la reproducció després de prémer el botó de pausa, quants segons s\'han de rebobinar?';

  @override
  String get settingsSkipBackLengthDescription =>
      'Quants segons cal saltar enrere després de prémer el botó de rebobinar.';

  @override
  String get settingsOneSecond => '1 segon';

  @override
  String get settingsThreeSeconds => '3 segons';

  @override
  String get settingsFortyFiveSeconds => '45 segons';

  @override
  String get settingsSixtySeconds => '60 segons';

  @override
  String get settingsSkipForwardLengthDescription =>
      'Quants segons cal saltar endavant després de prémer el botó d\'avançament ràpid.';

  @override
  String get settingsHideControlsAfter => 'Amaga els controls després de';

  @override
  String get settingsHideControlsAfterDescription =>
      'Quant de temps es mantenen els controls del reproductor a la pantalla després de l\'última pulsació de botó, toc o moviment del ratolí.';

  @override
  String get settingsHdrControlsDimming => 'Atenua els controls en HDR';

  @override
  String get settingsHdrControlsDimmingDescription =>
      'El blanc es veu molt més brillant al costat del vídeo HDR, així que els controls del reproductor s\'atenuen aquesta quantitat mentre es reprodueix.';

  @override
  String get settingsBitstreamAc3ToExternalDecoder =>
      'Bitstream AC3 a descodificador extern';

  @override
  String get settingsCinemaMode => 'Mode cinema';

  @override
  String get settingsCinemaModeSubtitle =>
      'Reprodueix tràilers/prerolls abans d\'una funció principal';

  @override
  String get settingsCinemaModeEpisodes => 'Mode Cinema per a episodis';

  @override
  String get settingsCinemaModeEpisodesSubtitle =>
      'També reprodueix prerolls abans dels episodis de televisió';

  @override
  String get settingsNextUpDisplayDescription =>
      'Ampliat mostra una targeta completa amb il·lustració i descripció de l\'episodi. Minimal mostra una superposició de compte enrere compacta. Desactivat amaga completament el missatge.';

  @override
  String get settingsShort => 'Curta';

  @override
  String get settingsLong => 'Llarg';

  @override
  String get settingsVeryLong => 'Molt llarg';

  @override
  String get settingsVideoStartDelay => 'Retard d\'inici de vídeo';

  @override
  String settingsMillisecondsValue(int value) {
    return '$value ms';
  }

  @override
  String get settingsLiveTvDirect => 'Reproducció nativa de TV en directe';

  @override
  String get settingsLiveTvDirectSubtitle =>
      'Activa la reproducció directa per a la televisió en directe';

  @override
  String get settingsOpenGroups => 'Watch Parties obertes';

  @override
  String get settingsOpenGroupsSubtitle =>
      'Inicia\'n una o uneix-te a una que ja hagi començat';

  @override
  String get settingsSyncplayEnabled => 'Watch Parties';

  @override
  String get settingsSyncplayEnabledSubtitle =>
      'Mira contingut amb amics d\'aquest servidor, tots sincronitzats';

  @override
  String get settingsSyncplayButton => 'Mostra el botó de Watch Parties';

  @override
  String get settingsSyncplayButtonSubtitle =>
      'Mostra el botó de Watch Parties a la barra de navegació';

  @override
  String get settingsSyncplayAdvancedCorrection => 'Correcció avançada';

  @override
  String get settingsSyncplayAdvancedCorrectionSubtitle =>
      'Retards i desplaçament addicional';

  @override
  String get settingsSyncplaySyncCorrection => 'Correcció de sincronització';

  @override
  String get settingsSyncplaySyncCorrectionSubtitle =>
      'Mantén aquest dispositiu sincronitzat amb la sala';

  @override
  String get settingsSyncplaySpeedToSync => 'Velocitat per sincronitzar';

  @override
  String get settingsSyncplaySpeedToSyncSubtitle =>
      'Reprodueix una mica més ràpid o més lent per posar-te al dia';

  @override
  String get settingsSyncplaySkipToSync => 'Salta per sincronitzar';

  @override
  String get settingsSyncplaySkipToSyncSubtitle =>
      'Salta endavant quan vagi massa desfasat';

  @override
  String get settingsSyncplayMinimumSpeedDelay => 'Retard de velocitat mínima';

  @override
  String get settingsSyncplayMaximumSpeedDelay => 'Retard de velocitat màxima';

  @override
  String get settingsSyncplaySpeedDuration => 'Velocitat Durada';

  @override
  String get settingsSyncplayMinimumSkipDelay => 'Retard mínim de salt';

  @override
  String get settingsSyncplayExtraOffset =>
      'Desplaçament addicional de SyncPlay';

  @override
  String get onNow => 'Ara';

  @override
  String get collections => 'Col·leccions';

  @override
  String get lastPlayed => 'Última reproducció';

  @override
  String libraryNameWithServer(String libraryName, String serverName) {
    return '$libraryName ($serverName)';
  }

  @override
  String latestLibraryName(String libraryName) {
    return 'Novetats a $libraryName';
  }

  @override
  String recentlyReleasedLibraryName(String libraryName) {
    return 'Estrenes a $libraryName';
  }

  @override
  String get autoplayNextEpisode =>
      'Reprodueix automàticament el següent episodi';

  @override
  String get autoplayNextEpisodeSubtitle =>
      'Reprodueix automàticament el següent episodi quan estigui disponible.';

  @override
  String get skipSilenceTitle => 'Saltar el silenci';

  @override
  String get skipSilenceSubtitle =>
      'Omet automàticament els segments d\'àudio silenciosos quan el flux ho admet.';

  @override
  String get allowExternalAudioEffectsTitle =>
      'Permet efectes d\'àudio externs';

  @override
  String get allowExternalAudioEffectsSubtitle =>
      'Permet que les aplicacions d\'equalitzador i efectes (per exemple, Wavelet) s\'adjuntin a les sessions de reproducció Media3.';

  @override
  String get disableTunnelingTitle => 'Desactiva el túnel';

  @override
  String get disableTunnelingSubtitle =>
      'Força la reproducció sense túnel. Útil en dispositius amb discontinuïtats d\'àudio/vídeo de túnel.';

  @override
  String get enableTunnelingTitle => 'Habilita tunneling';

  @override
  String get enableTunnelingSubtitle =>
      'Avançat. Envia àudio i vídeo a través d\'una ruta de maquinari acoblada. Desactivat per defecte perquè causa caigudes d\'àudio / vídeo en alguns dispositius.';

  @override
  String get mapDolbyVisionP7Title =>
      'Reprodueix sempre el perfil 7 de Dolby Vision com a HDR10';

  @override
  String get mapDolbyVisionP7Subtitle =>
      'Omet la conversió al perfil 8 i converteix els fluxos del perfil Dolby Vision 7 a HEVC compatible amb HDR10. Utilitza-ho si els fluxos convertits es mostren incorrectament.';

  @override
  String get stripDolbyVisionHdr10PlusTitle =>
      'Reprodueix Dolby Vision amb HDR10+ com a HDR10+';

  @override
  String get stripDolbyVisionHdr10PlusSubtitle =>
      'Elimina la capa Dolby Vision dels vídeos que també tenen HDR10+. Activa-ho si aquests vídeos es reprodueixen amb so però amb la pantalla en negre.';

  @override
  String get subtitlesUseEmbeddedStyles =>
      'Utilitza els estils de subtítols incrustats';

  @override
  String get subtitlesUseEmbeddedStylesSubtitle =>
      'Apliqueu colors, tipus de lletra i posicionament incrustats a la pista de subtítols. Desactiva l\'ús de les teves preferències d\'estil de subtítols.';

  @override
  String get subtitlesUseEmbeddedFontSizes =>
      'Utilitza les mides de lletra dels subtítols incrustats';

  @override
  String get subtitlesUseEmbeddedFontSizesSubtitle =>
      'Apliqueu consells de mida de lletra incrustats a la pista de subtítols. Desactiveu l\'ús de la mida dels subtítols de les vostres preferències d\'estil.';

  @override
  String get showMediaDetailsOnLibraryPage =>
      'Mostra els detalls del contingut multimèdia';

  @override
  String get showMediaDetailsOnLibraryPageDescription =>
      'Mostra els detalls de l\'item seleccionat a dalt la pàgina de Biblioteca.';

  @override
  String get libraryCardTitles => 'Títols sota els pòsters';

  @override
  String get libraryCardTitlesDescription =>
      'Mostra el títol i els detalls de cada element sota la seva il·lustració a les graelles de les biblioteques.';

  @override
  String get useDetailedSubHeadings => 'Utilitzeu subtítols detallats';

  @override
  String get useDetailedSubHeadingsDescription =>
      'Mostra una subfila detallada o mínima a les pàgines de la biblioteca.';

  @override
  String get savedThemesDeleteDialogTitle => 'Vols suprimir el tema desat?';

  @override
  String savedThemesDeleteDialogMessage(String themeName) {
    return 'Vols suprimir \"$themeName\" de la memòria cau d\'aquest dispositiu?';
  }

  @override
  String get themeStore => 'Botiga de temes';

  @override
  String get themeStoreSubtitle => 'Cerca i guarda temes de la comunitat';

  @override
  String get themeStoreDescription =>
      'Guarda un tema per a usarlo com els altres temes guardats.';

  @override
  String get themeStoreEmpty => 'No hi ha temes disponibles en aquest moment.';

  @override
  String get themeStoreLoadFailed =>
      'No s\'ha pogut carregar la botiga de temes. Verifica la teva connexió i intenta-ho de nou.';

  @override
  String get themeStoreSave => 'Desa';

  @override
  String get themeStoreSaveAndApply => 'Guardar i aplicar';

  @override
  String get themeStoreSaved => 'Guardat';

  @override
  String get themeStoreInvalidMessage => 'Aquest tema no s\'ha pogut carregar.';

  @override
  String get themeStoreNetworkErrorMessage =>
      'No s\'ha pogut baixar aquest tema. Comprova la connexió i torna-ho a provar.';

  @override
  String themeStoreSavedMessage(String themeName) {
    return 'Guardat \"$themeName\".';
  }

  @override
  String savedThemesDeletedMessage(String themeName) {
    return 'S\'ha suprimit \"$themeName\" d\'aquest dispositiu.';
  }

  @override
  String savedThemesDeleteFailedMessage(String themeName) {
    return 'No s\'ha pogut suprimir \"$themeName\".';
  }

  @override
  String get savedThemesTitle => 'Temes desats';

  @override
  String get savedThemesEmpty =>
      'No s\'ha trobat cap tema desat per a aquest servidor.';

  @override
  String get savedThemesListDescription =>
      'Temes del teu servidor i els que has desat de la botiga de temes. Aquí només es poden eliminar els temes de la botiga de temes.';

  @override
  String savedThemesCurrentThemeId(String themeId) {
    return '$themeId • Actualment actiu';
  }

  @override
  String get savedThemesDeleteTooltip => 'Suprimeix el tema desat';

  @override
  String get savedThemesManageSubtitle =>
      'Gestiona els temes de connectors baixats en aquest dispositiu';

  @override
  String get themePreview => 'Vista prèvia';

  @override
  String get themePreviewKeep => 'Mantenir';

  @override
  String get themePreviewRevert => 'Reverteix';

  @override
  String themeLayoutPromptTitle(String themeName) {
    return '$themeName té el seu propi disseny';
  }

  @override
  String themeLayoutPromptMessage(String settings) {
    return 'Vols fer servir el seu disseny també en aquest dispositiu? Canviarà: $settings.';
  }

  @override
  String get themeLayoutUse => 'Fes servir el seu disseny';

  @override
  String get themeLayoutKeepMine => 'Mantén el meu';

  @override
  String get themeLayoutRestore => 'Restaura el meu disseny anterior';

  @override
  String get themeLayoutScreens => 'Disposició de la pàgina de detalls';

  @override
  String get themeLayoutMediaBar => 'Disposició de la barra multimèdia';

  @override
  String get themeScreenLayouts => 'Utilitza la disposició del tema';

  @override
  String themeMediaBarLayoutSubtitle(String themeName) {
    return '$themeName organitza la barra multimèdia a la seva manera, en lloc del mode de dalt';
  }

  @override
  String themeScreenLayoutsSubtitle(String themeName) {
    return '$themeName organitza aquesta pàgina a la seva manera, en lloc de l\'estil de dalt';
  }

  @override
  String get themeEditor => 'Editor de temes';

  @override
  String get themeEditorSubtitle =>
      'Obriu l\'editor de temes Moonfin al vostre navegador';

  @override
  String get homeScreen => 'Pantalla d\'inici';

  @override
  String get bottomBar => 'Barra inferior';

  @override
  String get homeRowsStyleClassic => 'Clàssic';

  @override
  String get homeRowsStyleModern => 'Modern';

  @override
  String get homeRowsStyleCarousel => 'Carrusel';

  @override
  String get homeRowsSection => 'Files d\'inici';

  @override
  String get rowsType => 'Tipus de files';

  @override
  String get rowsTypeDescription =>
      'El clàssic manté el tipus d\'imatge per fila i la superposició d\'informació. Modern utilitza files de retrat a fons. Carrusel afegeix un panell de detalls sota cada fila.';

  @override
  String get modernCardsOnMyMediaRow =>
      'Targetes modernes a la fila «La meva biblioteca»';

  @override
  String get modernCardsOnMyMediaRowDescription =>
      'Mostra pòsters personalitzables que s\'amplien en enfocar-los. Desactiva-ho per mostrar sempre la miniatura apaïsada.';

  @override
  String get homeRowsAllRows => 'Totes les files';

  @override
  String get homeRowsAllRowsTypeDescription =>
      'Ho fan servir les files configurades per seguir «Totes les files»';

  @override
  String get homeRowsAllRowsImageTypeDescription =>
      'Imatge de la targeta per a les files configurades per seguir «Totes les files»';

  @override
  String get homeRowTypeCarouselDescription => 'Panell de detalls sota la fila';

  @override
  String get homeRowTypeModernDescription =>
      'Línia d\'informació breu sota la targeta';

  @override
  String get homeRowTypeClassicDescription =>
      'Tria un tipus d\'imatge; detalls a dalt de la pantalla d\'inici';

  @override
  String get homeRowTypeClassicPlainDescription =>
      'Les targetes mantenen la forma, sense detalls';

  @override
  String get homeRowFollowAllRows => 'Segueix «Totes les files»';

  @override
  String homeRowFollowAllRowsNow(String type) {
    return '$type ara mateix';
  }

  @override
  String homeRowFollowAllRowsLine(String type) {
    return 'Segueix «Totes les files» ($type)';
  }

  @override
  String get homeRowDetailsOn => 'Detalls activats';

  @override
  String get homeRowDetailsOff => 'Detalls desactivats';

  @override
  String get homeRowDetailsCarouselDescription =>
      'Mostra els detalls de l\'element enfocat al panell sota la fila';

  @override
  String get homeRowDetailsModernDescription =>
      'Mostra les valoracions i la visió general de l\'element enfocat sota la seva targeta';

  @override
  String get homeRowDetailsClassicDescription =>
      'Mostra els detalls de l\'element enfocat a la part superior de la pantalla d\'inici';

  @override
  String get homeRowImageTypeDescription =>
      'Imatge de les targetes d\'aquesta fila';

  @override
  String get homeRowOptions => 'Opcions';

  @override
  String get homeRowShowOnHome => 'Mostra a l\'inici';

  @override
  String get homeRowMusicNote =>
      'Les files de música mantenen les caràtules quadrades i mai no mostren detalls, per això aquí no s\'ofereixen «Carrusel», «Tipus d\'imatge» ni «Detalls».';

  @override
  String get homeRowMyMediaNote =>
      '«Els meus mitjans» manté les rajoles de les biblioteques i mai no mostra detalls, per això aquí no s\'ofereixen «Carrusel», «Tipus d\'imatge» ni «Detalls».';

  @override
  String get homeRowMergedNextUpNote =>
      'Fusionada amb «Continua mirant», que defineix l\'aspecte d\'aquesta fila.';

  @override
  String get sortOrder => 'Ordre de classificació';

  @override
  String get ascending => 'Ascendent';

  @override
  String get descending => 'Descendent';

  @override
  String get displayFavoritesRows => 'Mostra les files de preferits';

  @override
  String get displayFavoritesRowsSubtitle =>
      'Mostra pel·lícules, sèries i altres files preferides a les seccions d\'inici.';

  @override
  String get favoritesRowSorting => 'Classificació de files de preferits';

  @override
  String get favoritesRowSortingDescription =>
      'Ordena les files de Preferits per data afegida, data de llançament, alfabèticament i molt més.';

  @override
  String get favoritesRowSortOrderDescription =>
      'Ordena les files de favorits en ordre ascendent o descendent.';

  @override
  String get displayCollectionsRows => 'Mostra les files de les col·leccions';

  @override
  String get displayCollectionsRowsSubtitle =>
      'Mostra les files de les col·leccions a les seccions d\'inici.';

  @override
  String get collectionsRowSorting => 'Classificació de files de col·leccions';

  @override
  String get collectionsRowSortingDescription =>
      'Ordena les files de les col·leccions per data afegida, data de llançament, alfabèticament i molt més.';

  @override
  String get collectionsRowSortOrderDescription =>
      'Ordena les files de les col·leccions en ordre ascendent o descendent.';

  @override
  String get collectionsRowShowEpisodes => 'Mostra els episodis individuals';

  @override
  String get collectionsRowShowEpisodesSubtitle =>
      'Expandir les sèries per mostrar cada episodi per separat.';

  @override
  String get displayGenresRows => 'Mostra les files de gèneres';

  @override
  String get displayGenresRowsSubtitle =>
      'Mostra les files de gèneres a les seccions d\'inici.';

  @override
  String get genresRowSorting => 'Classificació de files de gèneres';

  @override
  String get genresRowSortingDescription =>
      'Ordena les files de gèneres per data afegida, data de llançament, alfabèticament i molt més.';

  @override
  String get genresRowSortOrderDescription =>
      'Ordena les files de gèneres en ordre ascendent o descendent.';

  @override
  String get genresRowItems => 'Gèneres Elements de fila';

  @override
  String get genresRowItemsDescription =>
      'Mostra pel·lícules, sèries o totes dues a les files Gèneres.';

  @override
  String get displayStudiosRows => 'Mostra la fila de l\'estudi';

  @override
  String get displayStudiosRowsSubtitle =>
      'Mostra la fila de l\'estudi a les seccions d\'inici.';

  @override
  String get sinceYouWatched => 'Ja que vas veure';

  @override
  String get sinceYouWatchedRowTitle => 'Ja que vas veure';

  @override
  String sinceYouWatchedItemRowTitle(String title) {
    return 'Ja que vas veure «$title»';
  }

  @override
  String sinceYouWatchedRowNumber(int number) {
    return 'Fila $number de «Ja que vas veure»';
  }

  @override
  String get displaySinceYouWatchedRows =>
      'Mostra les files de «Ja que vas veure»';

  @override
  String get displaySinceYouWatchedRowsSubtitle =>
      'Mostra i personalitza les files de «Ja que vas veure» a les seccions d\'inici.';

  @override
  String get sinceYouWatchedSource => 'Font de les recomanacions';

  @override
  String get sinceYouWatchedSourceDescription =>
      'Tria la font de les recomanacions (Recomanacions Moonfin, l\'algorisme local personalitzat; Recomanacions del servidor, del teu servidor multimèdia; o les mètriques de similitud de TMDb. Nota: les recomanacions en línia requereixen la integració amb Seerr).';

  @override
  String get sinceYouWatchedSourceLocal => 'Recomanacions Moonfin';

  @override
  String get sinceYouWatchedSourceServer => 'Recomanacions del servidor';

  @override
  String get sinceYouWatchedSourceOnline => 'Similitud de TMDb';

  @override
  String get sinceYouWatchedSourceType => 'Tipus de font';

  @override
  String get sinceYouWatchedSourceTypeDescription =>
      'Tria el tipus d\'elements que es recomanaran';

  @override
  String get sinceYouWatchedSourceItem => 'Element font';

  @override
  String get sinceYouWatchedSourceItemDescription =>
      'Tria en quin element d\'origen es basen les recomanacions';

  @override
  String get sinceYouWatchedRecentlyWatched => 'Vist recentment';

  @override
  String get sinceYouWatchedNumRows => 'Nombre de files a afegir';

  @override
  String get sinceYouWatchedNumRowsDescription =>
      'Tria quantes files de «Ja que vas veure» vols mostrar (1-5)';

  @override
  String get sinceYouWatchedIncludeWatched => 'Inclou el que ja s\'ha vist';

  @override
  String get sinceYouWatchedIncludeWatchedSubtitle =>
      'Inclou els elements vistos a les recomanacions';

  @override
  String get studiosRowSorting => 'Ordenació de files d\'estudi';

  @override
  String get studiosRowSortingDescription =>
      'Fila d\'estudi per nom, afegit recentment, i més.';

  @override
  String get studiosRowSortOrderDescription =>
      'Trieu l\'ordre de classificació ascendent o descendent.';

  @override
  String get selectStudiosToInclude => 'Selecciona estudis per incloure';

  @override
  String get selectStudiosToIncludeDescription =>
      'Seleccioneu quins estudis s\'han d\'incloure a la fila d\'inici.';

  @override
  String get selectAllStudios => 'Selecciona-ho tot';

  @override
  String get deselectAllStudios => 'Deselecciona-ho tot';

  @override
  String get tvStudiosFilter => 'Estudis de TV';

  @override
  String get movieStudiosFilter => 'Estudis de cinema';

  @override
  String get selectedStudiosFilter => 'Estudis seleccionats';

  @override
  String get unselectedStudiosFilter => 'Estudis no seleccionats';

  @override
  String get filtersHeader => 'Filtres';

  @override
  String get showHeader => 'Mostra';

  @override
  String get displayPlaylistsRows =>
      'Mostra les files de llistes de reproducció';

  @override
  String get displayPlaylistsRowsSubtitle =>
      'Mostra les files de llistes de reproducció a les seccions d\'inici.';

  @override
  String get playlistsRowSorting =>
      'Ordenació de les files de llistes de reproducció';

  @override
  String get playlistsRowSortingDescription =>
      'Ordena les files de llistes de reproducció per data d\'addició, data d\'estrena, alfabèticament i més.';

  @override
  String get playlistsRowSortOrderDescription =>
      'Ordena les files de la llista de reproducció en ordre ascendent o descendent.';

  @override
  String get playlistsRowShowEpisodes => 'Mostrar els episodis individuals';

  @override
  String get playlistsRowShowEpisodesSubtitle =>
      'Expandir les sèries per mostrar cada episodi per separat.';

  @override
  String get displayAudioRows => 'Mostra les files d\'àudio';

  @override
  String get displayAudioRowsSubtitle =>
      'Mostra les files d\'àudio a les seccions d\'inici.';

  @override
  String get audioRowsSorting => 'Ordenació de les files d\'àudio';

  @override
  String get audioRowsSortingDescription =>
      'Ordena les files d\'àudio per data d\'addició, data d\'estrena, alfabèticament i més.';

  @override
  String get audioRowsSortOrderDescription =>
      'Ordena les files d\'àudio en ordre ascendent o descendent.';

  @override
  String get sorting => 'Ordenació';

  @override
  String get imdbRowsSorting => 'Ordenació de les files d\'IMDb';

  @override
  String get imdbRowsSortingDescription =>
      'Ordena les files d\'IMDb per nom, data d\'estrena, valoració i més.';

  @override
  String get imdbRowsSortOrderDescription =>
      'Ordena les files d\'IMDb en ordre ascendent o descendent.';

  @override
  String get tmdbRowsSorting => 'Ordenació de les files de TMDB';

  @override
  String get tmdbRowsSortingDescription =>
      'Ordena les files de TMDB per nom, data d\'estrena, valoració i més.';

  @override
  String get tmdbRowsSortOrderDescription =>
      'Ordena les files de TMDB en ordre ascendent o descendent.';

  @override
  String get seerrRowsSorting => 'Ordenació de les files de Seerr';

  @override
  String get seerrRowsSortingDescription =>
      'Ordena les files de Seerr per nom, data d\'estrena, valoració i més.';

  @override
  String get seerrRowsSortOrderDescription =>
      'Ordena les files de Seerr en ordre ascendent o descendent.';

  @override
  String get externalRowSortDefault => 'Predeterminat (ordre de la llista)';

  @override
  String get externalRowSortName => 'Nom';

  @override
  String get externalRowSortReleaseDate => 'Data d\'estrena';

  @override
  String get externalRowSortRating => 'Valoració';

  @override
  String get externalRowSortPopularity => 'Popularitat';

  @override
  String get externalRowSortShuffle => 'Aleatori';

  @override
  String get audioPlaylists => 'Llistes de reproducció d\'àudio';

  @override
  String get appearance => 'Aparença';

  @override
  String get layout => 'Disposició';

  @override
  String get theme => 'Tema';

  @override
  String get keyboard => 'Teclat';

  @override
  String get navButtons => 'Botons';

  @override
  String get rendering => 'Renderització';

  @override
  String get mpvConfiguration => 'Configuració d\'MPV';

  @override
  String get cardSize => 'Mida de la targeta';

  @override
  String get externalPlayerApp => 'Aplicació de reproductor extern';

  @override
  String get externalPlayerAppDescription =>
      'Defineix un reproductor extern per activar l\'opció de reproduir amb una pulsació llarga';

  @override
  String get externalPlayerAskEachTimeSubtitle =>
      'Mostra el selector d\'aplicacions quan s\'iniciï la reproducció.';

  @override
  String get loadingInstalledPlayers =>
      'S\'estan carregant els reproductors instal·lats...';

  @override
  String get connection => 'Connexió';

  @override
  String get locallyDecodedCodecs => 'Còdecs descodificats localment';

  @override
  String get transcodeTargetCodecs =>
      'Còdecs de destinació de la transcodificació';

  @override
  String get passthrough => 'Passthrough';

  @override
  String get supportedOnThisDevice => 'Compatible amb aquest dispositiu';

  @override
  String get notSupportedOnThisDevice =>
      'No és compatible amb aquest dispositiu';

  @override
  String get mediaPlayerBehavior => 'Comportament del reproductor multimèdia';

  @override
  String get playbackEnhancements => 'Millores de reproducció';

  @override
  String get alwaysOn => 'Sempre encès.';

  @override
  String get replaceSkipOutroWithNextUpDisplay =>
      'Substituïu Skip Outro per Next Up Display';

  @override
  String get replaceSkipOutroWithNextUpDisplaySubtitle =>
      'Mostra la superposició Next Up en lloc del botó Salta Outro.';

  @override
  String get playerRouting => 'Encaminament del reproductor';

  @override
  String get preferSoftwareDecoders =>
      'Prefereix els descodificadors de programari';

  @override
  String get preferSoftwareDecodersSubtitle =>
      'Utilitzeu FFmpeg (àudio) i libgav1 (AV1) abans dels descodificadors de maquinari. Desactiveu-lo si es trenca el pas d\'àudio HDMI.';

  @override
  String get hevcSoftwareDirectPlay =>
      'Reproducció nativa d\'HEVC (descodificació per programari)';

  @override
  String get hevcSoftwareDirectPlaySubtitle =>
      'Reprodueix HEVC fins a 1080p des del fitxer original en lloc de demanar al servidor que el transcodifiqui. Aquest Apple TV el descodifica per programari, així que els fitxers exigents de 10 bits o amb una taxa de bits alta poden anar a batzegades.';

  @override
  String get av1SoftwareUhdDirectPlay =>
      'Reproducció nativa d\'AV1 en 4K (descodificació per programari)';

  @override
  String get av1SoftwareUhdDirectPlaySubtitle =>
      'Reprodueix AV1 per sobre de 1080p, inclòs HDR10, des del fitxer original en lloc de demanar al servidor que el transcodifiqui. Aquest dispositiu descodifica AV1 per programari, així que els fitxers 4K pesants o amb una taxa de bits alta poden anar a batzegades.';

  @override
  String get cadenceSlowdown => '24 fps fluids en un televisor de 60 Hz';

  @override
  String get cadenceSlowdownSubtitle =>
      'Quan Match Frame Rate està desactivat, reprodueix el vídeo de 24 fps un 0,1 % més lent perquè s\'ajusti al televisor sense perdre fotogrames. No s\'utilitza quan l\'àudio passa directament a un receptor.';

  @override
  String get upscaleLowResolutionVideo =>
      'Augmenta la resolució del vídeo per sota de 1080p';

  @override
  String get upscaleLowResolutionVideoSubtitle =>
      'Fa més nítid el vídeo SD i 720p perquè s\'ajusti a la pantalla. Requereix iOS, tvOS o macOS 26 i consumeix més energia. L\'HDR i el Dolby Vision es reprodueixen com sempre.';

  @override
  String get upscaleFullHdVideo => 'Augmenta la resolució del vídeo 1080p';

  @override
  String get upscaleFullHdVideoSubtitle =>
      'Fa més nítid el vídeo 1080p en pantalles de resolució superior a 1080p, com ara un televisor 4K. Requereix iOS, tvOS o macOS 26 i consumeix més energia. A l\'Apple TV, el Dolby Atmos dins de Dolby Digital Plus es reprodueix com a so envoltant normal.';

  @override
  String get upscaleAnimationLineArt =>
      'Augmenta la resolució de l\'anime amb un escalador per a dibuix lineal';

  @override
  String get upscaleAnimationLineArtSubtitle =>
      'Fa servir un escalador pensat per a l\'animació dibuixada a les sèries d\'animació i a tot el que sigui del gènere Anime, fins a 1080p. Requereix iOS, tvOS o macOS 26 i consumeix més energia.';

  @override
  String get hdrToneMapping => 'Mapatge de tons HDR';

  @override
  String get hdrToneMappingDescription =>
      'Estableix aquí la brillantor màxima de la pantalla, i Moonfin aplicarà el mapatge de tons als títols HDR10 masteritzats amb més brillantor, en lloc de fer-ho la pantalla. Requereix tvOS o macOS 26. El Dolby Vision i l\'HDR10+ es reprodueixen com sempre. A l\'Apple TV, el Dolby Atmos en Dolby Digital Plus es reprodueix com a so envoltant normal.';

  @override
  String get binauralHeadphones => 'Àudio binaural per als auriculars';

  @override
  String get binauralHeadphonesSubtitle =>
      'Reprodueix l\'àudio 5.1 i 7.1 com a estèreo 3D, de manera que el so envoltant t\'arriba de tot arreu. Només s\'utilitza mentre hi ha auriculars connectats.';

  @override
  String get atmosSpeakerLayout => 'Disposició dels altaveus Atmos';

  @override
  String get atmosSpeakerLayoutDescription =>
      'Manté el Dolby Atmos als vídeos que descodifica el mateix Apple TV, com ara AV1. Tria la disposició dels altaveus del teu receptor o barra de so, o deixa-ho desactivat si no té Atmos.';

  @override
  String get loudnessTarget => 'Sonoritat objectiu';

  @override
  String get loudnessTargetDescription =>
      'Apuja les pel·lícules i les sèries mesclades amb poc volum fins a una sonoritat uniforme. Mai no abaixa res. Mentre està activat, l\'Atmos es reprodueix com a so envoltant normal i el passthrough es desactiva.';

  @override
  String get loudnessTargetStandard => 'Estàndard (-24 LUFS)';

  @override
  String get loudnessTargetLoud => 'Fort (-16 LUFS)';

  @override
  String get bufferAhead => 'Búfer anticipat';

  @override
  String get bufferAheadDescription =>
      'Fins on es carrega per endavant un vídeo mentre es reprodueix. Un valor més alt ajuda amb una connexió feble, però fa servir més emmagatzematge. No afecta la TV en directe ni els vídeos transcodificats.';

  @override
  String get bufferAheadWholeVideo => 'Vídeo sencer';

  @override
  String get cadenceTipTitle => 'Activa Match Frame Rate';

  @override
  String get cadenceTipMessage =>
      'Aquest vídeo no es pot reproduir de manera fluida amb la freqüència de refresc actual del televisor. A l\'Apple TV, obre Settings > Video and Audio > Match Content i activa Match Frame Rate.';

  @override
  String get cadenceTipSlowdownHint =>
      'O activa «24 fps fluids en un televisor de 60 Hz» a Moonfin, a Reproducció > Qualitat i descodificació.';

  @override
  String get useExternalPlayer => 'Utilitza sempre un reproductor extern';

  @override
  String get useExternalPlayerSubtitle =>
      'Obriu la reproducció de vídeo a l\'aplicació externa seleccionada a Android TV.';

  @override
  String get externalPlayerLiveTvOnly => 'Només TV en directe';

  @override
  String get externalPlayerLiveTvOnlySubtitle =>
      'Utilitza el reproductor extern per a la TV en directe i reprodueix tota la resta amb el reproductor integrat.';

  @override
  String get automaticQueuing => 'Cua automàtica';

  @override
  String get preferSdhSubtitles => 'Preferiu els subtítols SDH';

  @override
  String get preferSdhSubtitlesSubtitle =>
      'Doneu prioritat a les pistes de subtítols SDH/CC quan feu la selecció automàtica.';

  @override
  String get preferTextSubtitles => 'Prefereix els subtítols de text';

  @override
  String get preferTextSubtitlesSubtitle =>
      'Prioritza els subtítols basats en text (SRT, VTT) per sobre dels formats basats en imatge (PGS, VobSub).';

  @override
  String get preferExternalSubtitles => 'Prefereix els subtítols externs';

  @override
  String get preferExternalSubtitlesSubtitle =>
      'Prioritza els fitxers de subtítols externs per sobre de les pistes incrustades.';

  @override
  String get rewindSubtitles => 'Subtítols en els retrocessos curts';

  @override
  String get rewindSubtitlesDescription =>
      'Amb els subtítols desactivats, si tornes enrere 30 segons o menys, es mostren fins que la reproducció arriba al punt on eres.';

  @override
  String get quickSubtitleToggle => 'Commutació ràpida de subtítols';

  @override
  String get quickSubtitleToggleDescriptionTv =>
      'Prem Amunt mentre els controls estan amagats o prem breument el botó CC del comandament per activar i desactivar els subtítols. Mantén premut CC per triar una pista.';

  @override
  String get quickSubtitleToggleDescriptionMobile =>
      'Toca el botó de subtítols per activar i desactivar els subtítols. Mantén-lo premut per triar una pista.';

  @override
  String get quickSubtitleToggleDescriptionDesktop =>
      'Prem C o fes clic al botó de subtítols per activar i desactivar els subtítols. Mantén premut el botó per triar una pista.';

  @override
  String get quickSubtitleToggleToast =>
      'Notificació de commutació de subtítols';

  @override
  String get quickSubtitleToggleToastDescription =>
      'Mostra una notificació breu en commutar ràpidament els subtítols.';

  @override
  String get playerSubtitlesOff => 'Subtítols: desactivats';

  @override
  String playerSubtitlesOn(String track) {
    return 'Subtítols: $track';
  }

  @override
  String get playerNoSubtitlesAvailable => 'No hi ha subtítols disponibles';

  @override
  String get webDiagnostics => 'Diagnòstic web';

  @override
  String get webDiagnosticsTitle => 'Moonfin Diagnòstic web';

  @override
  String get webDiagnosticsIntro =>
      'Utilitzeu aquesta pàgina per diagnosticar problemes de connectivitat del navegador (CORS, contingut mixt i configuració de descobriment).';

  @override
  String get webDiagnosticsDetectedMixedContentFailure =>
      'S\'ha detectat un error de contingut mixt';

  @override
  String get webDiagnosticsDetectedCorsPreflightFailure =>
      'S\'ha detectat una fallada CORS/preflight';

  @override
  String get webDiagnosticsMixedContentFailureBody =>
      'Moonfin ha detectat una pàgina HTTPS que intentava trucar a un URL de servidor HTTP. Els navegadors bloquegen aquesta sol·licitud abans que arribi al vostre servidor.';

  @override
  String get webDiagnosticsCorsFailureBody =>
      'Moonfin ha detectat un error de sol·licitud a nivell de navegador que sol ser causat per la falta de capçaleres CORS o de comprovació prèvia al servidor multimèdia.';

  @override
  String webDiagnosticsTargetUrl(String url) {
    return 'URL de destinació: $url';
  }

  @override
  String webDiagnosticsDetail(String detail) {
    return 'Detall: $detail';
  }

  @override
  String get webDiagnosticsCurrentRuntimeContext =>
      'Context d\'execució actual';

  @override
  String get webDiagnosticsOrigin => 'Origen';

  @override
  String get webDiagnosticsScheme => 'Esquema';

  @override
  String get webDiagnosticsPluginMode => 'Mode de connector';

  @override
  String get webDiagnosticsWebRtcScan => 'Escaneig WebRTC';

  @override
  String get webDiagnosticsForcedServerUrl => 'URL del servidor forçat';

  @override
  String get webDiagnosticsDefaultServerUrl => 'URL del servidor predeterminat';

  @override
  String get webDiagnosticsDiscoveryProxyUrl =>
      'URL del servidor intermediari de descoberta';

  @override
  String get notConfigured => 'no configurat';

  @override
  String get webDiagnosticsMixedContent => 'Contingut mixt';

  @override
  String get webDiagnosticsMixedContentDetected =>
      'Aquesta pàgina es carrega mitjançant HTTPS, però un o més URL configurats són HTTP. Els navegadors impedeixen que les pàgines HTTPS cridin a les API HTTP.';

  @override
  String get webDiagnosticsMixedContentFix =>
      'Solució: doneu servei al vostre servidor multimèdia o punt final del servidor intermediari mitjançant HTTPS o carregueu Moonfin mitjançant HTTP només a xarxes locals de confiança.';

  @override
  String get webDiagnosticsNoMixedContentDetected =>
      'No s\'ha detectat cap configuració òbvia de contingut mixt des de la configuració actual del temps d\'execució.';

  @override
  String get webDiagnosticsCorsChecklist => 'Llista de verificació CORS';

  @override
  String get webDiagnosticsCorsChecklistItem1 =>
      '• Permet l\'origen del navegador a Access-Control-Allow-Origin.';

  @override
  String get webDiagnosticsCorsChecklistItem2 =>
      '• Inclou Autorització, X-Emby-Autorització i X-Emby-Token a Access-Control-Allow-Headers.';

  @override
  String get webDiagnosticsCorsChecklistItem3 =>
      '• Exposa Content-Range i Accept-Ranges per a la transmissió i el comportament de recerca.';

  @override
  String get webDiagnosticsCorsChecklistItem4 =>
      '• Retorna el 204 a les sol·licituds de vol previ a OPCIONS.';

  @override
  String get webDiagnosticsHeaderSnippetTitle =>
      'Exemple de fragment de capçalera (estil nginx)';

  @override
  String get note => 'Nota';

  @override
  String get webDiagnosticsNonWebNote =>
      'Aquesta ruta de diagnòstic està pensada per a compilacions web. Si ho veieu en una altra plataforma, és possible que aquestes comprovacions no s\'apliquin.';

  @override
  String get backToServerSelect => 'Torna a la selecció del servidor';

  @override
  String get signOutAllUsers => 'Tanqueu la sessió de tots els usuaris';

  @override
  String get voiceSearchPermissionPermanentlyDenied =>
      'El permís del micròfon està denegat permanentment. Activeu-lo a la configuració del sistema.';

  @override
  String get voiceSearchPermissionRequired =>
      'Es requereix permís de micròfon per a la cerca per veu.';

  @override
  String get voiceSearchNoMatch => 'No ho vaig agafar. Torna-ho a provar.';

  @override
  String get voiceSearchNoSpeechDetected => 'No s\'ha detectat cap parla.';

  @override
  String get voiceSearchMicrophoneError => 'Error del micròfon.';

  @override
  String get voiceSearchNeedsInternet => 'La cerca per veu necessita Internet.';

  @override
  String get voiceSearchServiceBusy =>
      'El servei de veu està ocupat. Torna-ho a provar.';

  @override
  String get microphonePermissionPermanentlyDenied =>
      'El permís del micròfon està denegat permanentment.';

  @override
  String get microphonePermissionDenied =>
      'S\'ha denegat el permís del micròfon.';

  @override
  String get speechRecognitionUnavailable =>
      'El reconeixement de veu no està disponible en aquest dispositiu.';

  @override
  String get openIosRoutePicker => 'Obriu el selector de rutes d\'iOS';

  @override
  String get airPlayRoutePickerUnavailable =>
      'El selector de rutes AirPlay no està disponible en aquest dispositiu.';

  @override
  String get videos => 'Vídeos';

  @override
  String get programs => 'Programes';

  @override
  String get songs => 'Cançons';

  @override
  String get photoAlbums => 'Àlbums de fotos';

  @override
  String get photos => 'Fotos';

  @override
  String get people => 'Gent';

  @override
  String get recentlyReleasedEpisodes => 'Episodis publicats recentment';

  @override
  String get watchAgain => 'Mira de nou';

  @override
  String get guestAppearances => 'Aparicions de convidats';

  @override
  String get appearancesSeerr => 'Aparicions (Seerr)';

  @override
  String get crewContributionsSeerr => 'Contribucions de l\'equip (Seerr)';

  @override
  String get personWebsite => 'Lloc web oficial';

  @override
  String get watchWithGroup => 'Veure amb grup';

  @override
  String get watchPartyGroupSubtitles => 'Subtítols per a tothom';

  @override
  String get watchPartyOwnSubtitles => 'A elecció de cadascú';

  @override
  String get watchPartyLobby => 'A la sala d\'espera';

  @override
  String get watchPartyUpNextLabel => 'Següent';

  @override
  String get watchPartyRoomSettings => 'Configuració de la sala';

  @override
  String get watchPartyCodeOrLink => 'Codi de la sala o enllaç d\'invitació';

  @override
  String get watchPartyCopyInvite => 'Copia l\'enllaç d\'invitació';

  @override
  String get watchPartyInviteCopied => 'S\'ha copiat l\'enllaç d\'invitació';

  @override
  String get watchPartyLetEveryoneVote =>
      'Permet que tothom voti les pel·lícules';

  @override
  String get watchPartyVoteHelp =>
      'Afegeix pel·lícules perquè tothom les voti i després reprodueix la que vulguis. Els episodis de sèries els continues triant tu.';

  @override
  String get watchPartyGuestVoteHelp =>
      'Vota el que vulguis veure. L\'amfitrió en reprodueix una.';

  @override
  String get watchPartySearchMovies => 'Cerca pel·lícules';

  @override
  String get watchPartyNoSuggestions =>
      'Encara no hi ha pel·lícules per votar.';

  @override
  String get watchPartySuggested =>
      'S\'ha afegit a la votació de la Watch Party';

  @override
  String watchPartyVoteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vots',
      one: '$count vot',
    );
    return '$_temp0';
  }

  @override
  String get watchParty => 'Watch Party';

  @override
  String get watchPartyUnavailable => 'Aquest servidor no ofereix Watch Party.';

  @override
  String get watchPartyRoomCode => 'Codi de la sala';

  @override
  String get watchPartyStart => 'Inicia una Watch Party';

  @override
  String get watchPartyPickTitle =>
      'Obre un títol i tria «Veure amb grup» per escollir què mira tothom.';

  @override
  String get watchPartyWaitingForHost =>
      'S\'està esperant que l\'amfitrió triï alguna cosa.';

  @override
  String get watchPartyShareCode =>
      'Els altres s\'hi uneixen amb aquest codi des de la seva pantalla de Watch Party.';

  @override
  String get watchPartyReconnecting => 'S\'està reconnectant...';

  @override
  String get watchPartyOffline => 'fora de línia';

  @override
  String get watchPartyStartForEveryone => 'Inicia per a tothom';

  @override
  String watchPartyResumeAt(String time) {
    return 'Reprèn a $time';
  }

  @override
  String get watchPartyStartFromBeginning => 'Comença des del principi';

  @override
  String watchPartyResumeWhere(String name) {
    return 'On ho va deixar $name, el punt menys avançat de la sala.';
  }

  @override
  String get watchPartyResumeEarliest =>
      'El punt menys avançat al qual ha arribat algú de la sala.';

  @override
  String get watchPartyResumeYours =>
      'On ho vas deixar. Tothom comença des d\'aquí.';

  @override
  String watchPartyResumeNotStarted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count persones encara no l\'han començat.',
      one: '1 persona encara no l\'ha començat.',
    );
    return '$_temp0';
  }

  @override
  String get watchPartyBackToLobby => 'Torna a la sala d\'espera';

  @override
  String get watchPartyGuestsCanPause =>
      'Els convidats poden reproduir i posar en pausa';

  @override
  String get watchPartyEnd => 'Finalitza per a tothom';

  @override
  String get watchPartyEnded => 'La Watch Party ha finalitzat.';

  @override
  String get watchPartyStaged => 'Triat per a la Watch Party';

  @override
  String watchPartyUpNext(String title) {
    return 'Següent: $title';
  }

  @override
  String get watchParties => 'Watch Parties';

  @override
  String get watchPartyStartWith => 'Inicia les festes amb';

  @override
  String get watchPartyServiceMoonbaseHint =>
      'Xat, reaccions i votacions. Funciona amb Moonbase.';

  @override
  String get watchPartyServiceSyncPlayHint =>
      'El de Jellyfin. Els amics que facin servir altres apps de Jellyfin s\'hi poden unir.';

  @override
  String get watchPartyServiceNote =>
      'Pots unir-te a sales de tots dos tipus. Això només tria el que inicies tu.';

  @override
  String get watchPartyDuringParty => 'Durant una festa';

  @override
  String get watchPartyChatOverlay => 'Mostra el xat sobre el vídeo';

  @override
  String get watchPartyChatOverlaySubtitle =>
      'Els missatges nous es mostren uns segons';

  @override
  String get watchPartyAlerts => 'Alertes de festes';

  @override
  String get watchPartyAlertsSubtitle =>
      'Avisa\'m quan algú d\'aquest servidor n\'iniciï una';

  @override
  String get watchPartyJoinWithCode => 'Uneix-te amb un codi';

  @override
  String get watchPartyOnThisServer => 'En aquest servidor';

  @override
  String watchPartyCountOnServer(int count) {
    return '$count en aquest servidor';
  }

  @override
  String get watchPartyRoomsHint =>
      'Necessites accés a l\'element per unir-t\'hi. Una sala es tanca quan en surt l\'última persona.';

  @override
  String get watchPartyRoomsEmpty =>
      'Aquí apareixen les Watch Parties que pots veure. T\'han passat un codi? Tria «Uneix-te amb un codi».';

  @override
  String get watchPartyPasteHint =>
      'També hi pots enganxar un enllaç d\'invitació. En un telèfon, l\'enllaç obre Moonfin directament a la Watch Party.';

  @override
  String watchPartyWatchingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count espectadors',
      one: '$count espectador',
    );
    return '$_temp0';
  }

  @override
  String watchPartyHostsParty(String name) {
    return 'Watch Party de $name';
  }

  @override
  String get watchPartyEveryoneControlsShort => 'Tothom controla';

  @override
  String get watchPartyVotingNow => 'Es vota què veure';

  @override
  String get watchPartyNeedsMoonbase =>
      'Les Watch Parties necessiten Moonbase en aquest servidor';

  @override
  String get watchPartyNeedsMoonbaseHint =>
      'Demana a qui gestiona el servidor que instal·li el connector Moonbase. A Jellyfin, SyncPlay funciona igualment sense aquest connector.';

  @override
  String get watchPartyWrongPin =>
      'Aquest PIN no ha funcionat. Torna-ho a provar.';

  @override
  String get watchPartyTooManyTries => 'Massa intents. Espera un minut.';

  @override
  String get watchPartyFull => 'Aquesta Watch Party és plena.';

  @override
  String get watchPartyNoSuchCode => 'Cap sala no té aquest codi.';

  @override
  String get watchPartyNoAccess => 'No tens accés al que estan veient.';

  @override
  String get watchPartyRemoved =>
      'L\'amfitrió t\'ha expulsat de la Watch Party.';

  @override
  String get watchPartyYours => 'La teva Watch Party';

  @override
  String get watchPartyInviteHint =>
      'Enganxa\'l a qualsevol xat. Obre una pàgina d\'aquest servidor amb un botó «Obre a Moonfin».';

  @override
  String get watchPartySendInvite => 'Envia la invitació';

  @override
  String get watchPartyScanInvite =>
      'Escaneja-ho amb el telèfon per obtenir l\'enllaç d\'invitació i envia\'l des d\'allà. O simplement comparteix el codi.';

  @override
  String get watchPartyStartsTogether =>
      'La reproducció espera que el reproductor de tothom estigui a punt, 10 segons com a màxim, i després fa un compte enrere 3, 2, 1.';

  @override
  String get watchPartyStatusInSync => 'Sincronitzat';

  @override
  String get watchPartyStatusCatchingUp => 'Posant-se al dia';

  @override
  String get watchPartyStatusBuffering => 'Carregant';

  @override
  String get watchPartyStatusNotWatching => 'No està mirant';

  @override
  String get watchPartyStatusReady => 'A punt';

  @override
  String get watchPartyStatusJoining => 'Unint-se';

  @override
  String get watchPartyHost => 'Amfitrió';

  @override
  String watchPartyWaitingFor(String name) {
    return 'S\'està esperant el reproductor de $name';
  }

  @override
  String watchPartyWaitingForCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'S\'estan esperant $count reproductors',
      one: 'S\'està esperant $count reproductor',
    );
    return '$_temp0';
  }

  @override
  String watchPartyStartingAnyway(int seconds) {
    return 'Començarà igualment d\'aquí a $seconds s';
  }

  @override
  String get watchPartyStartingTogether => 'Comencem tots alhora';

  @override
  String watchPartyToastPaused(String name) {
    return '$name ha posat en pausa';
  }

  @override
  String watchPartyToastResumed(String name) {
    return '$name ha reprès la reproducció';
  }

  @override
  String watchPartyToastSkipped(String name, String time) {
    return '$name ha saltat a $time';
  }

  @override
  String watchPartyToastJoined(String name) {
    return '$name s\'ha unit';
  }

  @override
  String watchPartyToastLeft(String name) {
    return '$name ha marxat';
  }

  @override
  String watchPartyToastSwitched(String name, String title) {
    return '$name ha canviat a $title';
  }

  @override
  String get watchPartyToastYouAreHost => 'Ara ets l\'amfitrió';

  @override
  String watchPartyToastNewHost(String name) {
    return 'Ara $name és l\'amfitrió';
  }

  @override
  String get watchPartyToastEveryoneControls =>
      'Ara tothom pot controlar la reproducció';

  @override
  String get watchPartyToastHostControls =>
      'Ara només l\'amfitrió controla la reproducció';

  @override
  String get watchPartyOnlyHostControls =>
      'Només l\'amfitrió pot controlar la reproducció.';

  @override
  String get watchPartyToastReconnecting =>
      'S\'està tornant a connectar a la Watch Party...';

  @override
  String get watchPartyToastReconnected => 'Has tornat a la Watch Party';

  @override
  String watchPartyToastEnded(String name) {
    return '$name ha finalitzat la Watch Party';
  }

  @override
  String get watchPartyChat => 'Xat';

  @override
  String get watchPartySendToParty => 'Envia a la Watch Party';

  @override
  String get watchPartyBackToClose => 'Prem Enrere per tancar';

  @override
  String get watchPartyType => 'Escriu';

  @override
  String get watchPartyReplyHaha => 'Haha';

  @override
  String get watchPartyReplyNoWay => 'No pot ser';

  @override
  String get watchPartyReplyPausePlease => 'Pausa, si us plau';

  @override
  String get watchPartyReplyBrb => 'Ara torno';

  @override
  String get watchPartyReplyAgain => 'Un altre cop!';

  @override
  String get watchPartyReactionLove => 'M\'encanta';

  @override
  String get watchPartyReactionHaha => 'Haha';

  @override
  String get watchPartyReactionWow => 'Uau';

  @override
  String get watchPartyReactionSad => 'Trist';

  @override
  String get watchPartyReactionFire => 'Foc';

  @override
  String get watchPartyReactionPopcorn => 'Crispetes';

  @override
  String get watchPartyMakeHost => 'Fes amfitrió';

  @override
  String get watchPartyEveryoneControls =>
      'Tothom pot controlar la reproducció';

  @override
  String get watchPartyEveryoneControlsHint =>
      'Tothom pot reproduir, posar en pausa i saltar';

  @override
  String get watchPartyRoomPin => 'PIN de la sala';

  @override
  String get watchPartyRoomPinHint =>
      'Demana un PIN abans que algú s\'hi uneixi';

  @override
  String get watchPartyPinDigits => 'De 4 a 8 dígits';

  @override
  String get watchPartyLeave => 'Surt';

  @override
  String watchPartyLeaveHandsOver(String name) {
    return 'Surt · $name fa d\'amfitrió';
  }

  @override
  String watchPartyStartedBy(String name) {
    return '$name ha iniciat una Watch Party';
  }

  @override
  String watchPartyInLobbyCount(String title, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$title · $count a la sala d\'espera',
      one: '$title · $count a la sala d\'espera',
    );
    return '$_temp0';
  }

  @override
  String get watchPartyFirstOnHome =>
      'És la primera de la fila Watch Parties de l\'inici';

  @override
  String watchPartyAddServerQuestion(String address) {
    return 'Aquesta invitació és per a un servidor que encara no has afegit, $address. Afegeix-lo i inicia la sessió per unir-t\'hi.';
  }

  @override
  String get disk => 'Disc';

  @override
  String get openInBrowser => 'Obre al navegador';

  @override
  String get achievementBadges => 'Insígnies de fites';

  @override
  String get achievementBadgesSubtitle =>
      'Insígnies, rangs i missions que guanyes pel que mires';

  @override
  String get achievementsBadges => 'Insígnies';

  @override
  String achievementsBadgeCount(int unlocked, int total) {
    return '$unlocked de $total insígnies';
  }

  @override
  String get achievementsUnlockToasts => 'Notificacions de desbloqueig';

  @override
  String get achievementsUnlockToastsSubtitle =>
      'Mostra una notificació quan desbloquegis una insígnia';

  @override
  String get achievementsUnlockedNotification => 'Fita desbloquejada';

  @override
  String achievementsUnlockedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fites desbloquejades',
      one: '$count fita desbloquejada',
    );
    return '$_temp0';
  }

  @override
  String achievementsUnlockedMore(int count) {
    return '+$count més';
  }

  @override
  String get achievementsQuests => 'Missions';

  @override
  String achievementsQuestCount(int count) {
    return '$count completades';
  }

  @override
  String get achievementsLeaderboard => 'Classificació';

  @override
  String get achievementsLeaderboardSubtitle =>
      'Com et compares amb els altres usuaris d\'aquest servidor';

  @override
  String get achievementsRecap => 'Resum';

  @override
  String get achievementsRecapSubtitle => 'Què has vist darrerament';

  @override
  String get achievementsLibraryCompletion => 'Progrés de les biblioteques';

  @override
  String achievementsLibraryCount(int count) {
    return '$count biblioteques';
  }

  @override
  String achievementsScore(int score) {
    return '$score punts';
  }

  @override
  String get achievementsScoreLabel => 'Puntuació';

  @override
  String get achievementsTopRank => 'Has arribat al rang màxim';

  @override
  String achievementsPointsToNextRank(int points, String tier) {
    return '$points punts per a $tier';
  }

  @override
  String achievementsCurrentStreak(int days) {
    return 'Ratxa de $days dies';
  }

  @override
  String achievementsBestStreak(int days) {
    return 'Millor: $days dies';
  }

  @override
  String get achievementsShowcase => 'Vitrina';

  @override
  String get achievementsUnlocked => 'Desbloquejades';

  @override
  String get achievementsLocked => 'Bloquejades';

  @override
  String get achievementsNothingHere => 'Encara no hi ha res aquí.';

  @override
  String get achievementsHiddenBadge => 'Fita oculta';

  @override
  String achievementsUnlockedOn(String date) {
    return 'Desbloquejada el $date';
  }

  @override
  String achievementsPoints(int points) {
    return '$points pts';
  }

  @override
  String get achievementsDailyQuests => 'Diàriament';

  @override
  String get achievementsWeeklyQuests => 'Setmanalment';

  @override
  String achievementsQuestReward(int points) {
    return '+$points';
  }

  @override
  String get achievementsRerollDaily => 'Canvia les missions diàries';

  @override
  String get achievementsRerollWeekly => 'Canvia les missions setmanals';

  @override
  String get achievementsRerollOffer => 'Canvia aquest conjunt per un altre';

  @override
  String get achievementsRerollSpentDaily =>
      'Ja utilitzat avui; torna a mitjanit UTC';

  @override
  String get achievementsRerollSpentWeekly =>
      'Ja utilitzat aquesta setmana; torna dilluns UTC';

  @override
  String get achievementsRerollConfirm => 'Vols canviar aquestes missions?';

  @override
  String get achievementsRerollConfirmBody =>
      'Tens un canvi diari i un de setmanal, i això te\'l gasta.';

  @override
  String get achievementsRerollFailed =>
      'No s\'han pogut canviar aquestes missions.';

  @override
  String get achievementsSuggested => 'Elements suggerits per mirar';

  @override
  String get achievementsNoSuggestions =>
      'No hi ha res a suggerir per a aquesta insígnia.';

  @override
  String get achievementsProgressLabel => 'Progrés';

  @override
  String get achievementsLoadout => 'Equipament';

  @override
  String get achievementsLoadoutSubtitle =>
      'Punts per gastar i els potenciadors que tens';

  @override
  String get achievementsAppearance => 'Aparença';

  @override
  String get achievementsAppearanceSubtitle =>
      'L\'avatar i el títol del teu perfil';

  @override
  String get achievementsAvatars => 'Avatars';

  @override
  String get achievementsTitles => 'Títols';

  @override
  String get achievementsEquipped => 'Equipat';

  @override
  String get achievementsOwned => 'Adquirit';

  @override
  String achievementsEarnedAt(int score) {
    return 'S\'aconsegueix amb $score punts acumulats';
  }

  @override
  String get achievementsAppearanceEmpty =>
      'Aquest servidor no té cap avatar ni títol per portar.';

  @override
  String get achievementsAppearanceFailed =>
      'No s\'ha pogut canviar l\'aspecte del perfil.';

  @override
  String get achievementsPowerUps => 'Potenciadors';

  @override
  String get achievementsStats => 'Estadístiques';

  @override
  String get achievementsStatsSubtitle =>
      'Els teus rècords i com va el servidor';

  @override
  String get achievementsStatsWatched => 'Vist';

  @override
  String get achievementsStatsBests => 'Rècords';

  @override
  String get achievementsStatsHabits => 'Hàbits';

  @override
  String get achievementsStatsVariety => 'Varietat';

  @override
  String get achievementsStatsServer => 'Aquest servidor';

  @override
  String get achievementsStatsClock => 'Quan mires';

  @override
  String get achievementsStatItems => 'Elements vistos';

  @override
  String get achievementsStatMovies => 'Pel·lícules vistes';

  @override
  String get achievementsStatSeries => 'Sèries acabades';

  @override
  String get achievementsStatHours => 'Hores vistes';

  @override
  String get achievementsStatDays => 'Dies de visionat';

  @override
  String get achievementsStatRewatches => 'Revisionats';

  @override
  String get achievementsStatBestWatchStreak => 'Millor ratxa de visionat';

  @override
  String get achievementsStatBestLoginStreak =>
      'Millor ratxa d\'inicis de sessió';

  @override
  String get achievementsStatMostEpisodes => 'Més episodis en un dia';

  @override
  String get achievementsStatMostMovies => 'Més pel·lícules en un dia';

  @override
  String get achievementsStatLongestItem => 'Element més llarg';

  @override
  String get achievementsStatBestCombo => 'Millor combo';

  @override
  String get achievementsStatLateNight => 'Sessions de nit';

  @override
  String get achievementsStatEarlyMorning => 'Sessions de bon matí';

  @override
  String get achievementsStatWeekend => 'Sessions de cap de setmana';

  @override
  String get achievementsStatDaysSignedIn => 'Dies amb sessió iniciada';

  @override
  String get achievementsStatLibraries => 'Biblioteques visitades';

  @override
  String get achievementsStatGenres => 'Gèneres vistos';

  @override
  String get achievementsStatDecades => 'Dècades vistes';

  @override
  String get achievementsStatCountries => 'Països vistos';

  @override
  String get achievementsStatLanguages => 'Idiomes vistos';

  @override
  String get achievementsStatUsers => 'Usuaris';

  @override
  String get achievementsStatBadgesUnlocked => 'Insígnies desbloquejades';

  @override
  String get achievementsStatScoreEarned => 'Punts aconseguits';

  @override
  String get achievementsStatCommonBadge => 'Insígnia més comuna';

  @override
  String get achievementsActivity => 'Activitat';

  @override
  String get achievementsActivitySubtitle =>
      'Què ha desbloquejat el servidor darrerament';

  @override
  String achievementsActivityUnlocked(String user, String badge) {
    return '$user ha desbloquejat $badge';
  }

  @override
  String get achievementsShop => 'Botiga';

  @override
  String get achievementsShopSubtitle => 'Gasta punts en més potenciadors';

  @override
  String achievementsShopPack(String name, int count) {
    return '$name ×$count';
  }

  @override
  String get achievementsShopEmpty => 'Ara mateix no hi ha res a la venda.';

  @override
  String get achievementsBuyConfirm => 'Vols comprar-ho?';

  @override
  String get achievementsBuyConfirmBody =>
      'Surt directament de la teva reserva de punts.';

  @override
  String get achievementsBuyFailed => 'No s\'ha pogut comprar.';

  @override
  String get achievementsScoreBank => 'Reserva de punts';

  @override
  String get achievementsBoost => 'Impuls d\'XP';

  @override
  String get achievementsBoostBody =>
      'Duplica la puntuació durant una hora. Si el tornes a utilitzar, l\'hora torna a començar.';

  @override
  String get achievementsDoubleCredit => 'Doble recompte';

  @override
  String get achievementsDoubleCreditBody =>
      'El següent que acabis compta doble per a les insígnies.';

  @override
  String get achievementsStreakFreeze => 'Congelació de ratxa';

  @override
  String get achievementsStreakFreezeBody =>
      'Cobreix un dia que hagis perdut. Només en pots guardar un.';

  @override
  String achievementsPowerUpHeld(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count disponibles',
      one: '1 disponible',
      zero: 'Cap disponible',
    );
    return '$_temp0';
  }

  @override
  String get achievementsPowerUpActive => 'Actiu ara';

  @override
  String get achievementsUsePowerUp => 'Vols utilitzar aquest potenciador?';

  @override
  String get achievementsUsePowerUpBody =>
      'Es gasta tan bon punt ho confirmis.';

  @override
  String get achievementsPowerUpFailed =>
      'No s\'ha pogut utilitzar aquest potenciador.';

  @override
  String get achievementsHours => 'Hores';

  @override
  String get achievementsStreak => 'Ratxa';

  @override
  String get achievementsPeriodWeek => 'Setmana';

  @override
  String get achievementsPeriodMonth => 'Mes';

  @override
  String get achievementsPeriodYear => 'Any';

  @override
  String achievementsDaysWatched(int count) {
    return '$count dies de visionat';
  }

  @override
  String achievementsBadgesEarned(int count) {
    return '$count insígnies aconseguides';
  }

  @override
  String get achievementsTopDirectors => 'Directors més vistos';

  @override
  String get achievementsTopActors => 'Actors més vistos';

  @override
  String get achievementsLoadFailed =>
      'No s\'han pogut carregar les teves fites.';

  @override
  String get friends => 'Amics';

  @override
  String get friendsSubtitle =>
      'Mira qui està en línia i xateja amb la gent d\'aquest servidor';

  @override
  String get friendsShowButton => 'Mostra el botó d\'amics';

  @override
  String get friendsShowButtonSubtitle =>
      'Amics i xat del connector Insígnies de fites';

  @override
  String get friendsMessages => 'Missatges';

  @override
  String friendsUnreadCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count missatges sense llegir',
      one: '1 missatge sense llegir',
      zero: 'Cap missatge sense llegir',
    );
    return '$_temp0';
  }

  @override
  String get friendsRequests => 'Sol·licituds d\'amistat';

  @override
  String friendsRequestCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count t\'estan esperant',
      one: '1 t\'està esperant',
      zero: 'No hi ha res pendent',
    );
    return '$_temp0';
  }

  @override
  String get friendsAdd => 'Afegeix amics';

  @override
  String get friendsAddSubtitle => 'Troba gent d\'aquest servidor';

  @override
  String get friendsPrivacy => 'Privadesa';

  @override
  String get friendsPrivacySubtitle => 'Què poden veure els teus amics';

  @override
  String get friendsOnline => 'En línia';

  @override
  String get friendsOffline => 'Fora de línia';

  @override
  String get friendsNone =>
      'Encara no tens amics. Afegeix gent d\'aquest servidor per veure-la aquí.';

  @override
  String friendsWatching(String title) {
    return 'Veient $title';
  }

  @override
  String friendsLastWatched(String title) {
    return 'Últim vist: $title';
  }

  @override
  String friendsLastSeen(String time) {
    return 'Última connexió $time';
  }

  @override
  String get friendsLoadFailed =>
      'No s\'ha pogut carregar. Comprova la connexió i torna-ho a provar.';

  @override
  String get friendsActionFailed =>
      'No ha funcionat. Torna-ho a provar d\'aquí a un moment.';

  @override
  String get friendsIncoming => 'Pendents de la teva resposta';

  @override
  String get friendsOutgoing => 'Enviades per tu';

  @override
  String get friendsNoRequests => 'No hi ha sol·licituds d\'amistat.';

  @override
  String get friendsAccept => 'Accepta';

  @override
  String get friendsDecline => 'Declinar';

  @override
  String get friendsCancelRequest => 'Cancel·la la sol·licitud';

  @override
  String friendsRequestFrom(String name) {
    return '$name t\'ha enviat una sol·licitud d\'amistat';
  }

  @override
  String friendsCancelRequestBody(String name) {
    return 'Vols retirar la sol·licitud que has enviat a $name?';
  }

  @override
  String get friendsSearchHint => 'Cerca persones';

  @override
  String get friendsNoMatches => 'Ningú no coincideix amb aquest nom.';

  @override
  String friendsRequestSent(String name) {
    return 'S\'ha enviat la sol·licitud a $name';
  }

  @override
  String get friendsSendRequest => 'Afegeix com a amic';

  @override
  String get friendsSendMessage => 'Enviar missatge';

  @override
  String friendsOpenItem(String title) {
    return 'Obre $title';
  }

  @override
  String get friendsRemove => 'Elimina dels amics';

  @override
  String friendsRemoveBody(String name) {
    return 'Vols eliminar $name dels teus amics? Més endavant podràs tornar a afegir aquesta persona.';
  }

  @override
  String get friendsBlock => 'Bloqueja';

  @override
  String get friendsUnblock => 'Desbloqueja';

  @override
  String friendsBlockBody(String name) {
    return 'Vols bloquejar $name? Cap de vosaltres no podrà enviar missatges directes a l\'altre. Els xats de grup que compartiu continuaran oberts.';
  }

  @override
  String friendsUnblockBody(String name) {
    return 'Vols desbloquejar $name?';
  }

  @override
  String get friendsBlocked => 'Usuaris bloquejats';

  @override
  String friendsProfileHidden(String name) {
    return '$name té el perfil privat.';
  }

  @override
  String get friendsAppearOffline => 'Mostra\'m fora de línia';

  @override
  String get friendsAppearOfflineSubtitle =>
      'Els amics sempre et veuran fora de línia';

  @override
  String get friendsHideNowPlaying => 'Amaga el que estic veient';

  @override
  String get friendsHideNowPlayingSubtitle =>
      'Els amics et continuaran veient en línia, però no què s\'està reproduint';

  @override
  String get friendsHideLastWatched => 'Amaga el meu últim visionat';

  @override
  String get friendsHideLastWatchedSubtitle =>
      'Els amics no veuran què vas veure per última vegada mentre estiguis fora de línia';

  @override
  String get friendsMessageNotifications => 'Notificacions de missatges';

  @override
  String get friendsMessageNotificationsSubtitle =>
      'Mostra un bàner quan un amic t\'enviï un missatge';

  @override
  String get friendsMuteDuringPlayback => 'Silencia durant la reproducció';

  @override
  String get friendsMuteDuringPlaybackSubtitle =>
      'Cap bàner de missatges mentre es reprodueix un vídeo o un joc';

  @override
  String get friendsSaveFailed => 'No s\'ha pogut desar la configuració.';

  @override
  String get chatNew => 'Missatge nou';

  @override
  String get chatNewSubtitle => 'Comença un xat amb un amic';

  @override
  String get chatNewGroup => 'Grup nou';

  @override
  String get chatNewGroupSubtitle => 'Xateja amb diversos amics alhora';

  @override
  String get chatNone => 'Encara no hi ha missatges.';

  @override
  String get chatYou => 'Tu';

  @override
  String chatYouSaid(String text) {
    return 'Tu: $text';
  }

  @override
  String get chatPhoto => 'Foto';

  @override
  String get chatEmoji => 'Emoji';

  @override
  String get chatEmojiSearch => 'Cerca emojis';

  @override
  String get chatNoRecentEmoji => 'No hi ha emojis recents';

  @override
  String get chatViewPhoto => 'Mostra la foto';

  @override
  String get chatHint => 'Escriu un missatge';

  @override
  String get chatAttach => 'Envia una foto';

  @override
  String get chatEdited => 'editat';

  @override
  String get chatSeen => 'Llegit';

  @override
  String get chatSent => 'Enviat';

  @override
  String get chatEditing => 'S\'està editant el missatge';

  @override
  String get chatMessageOptions => 'Opcions del missatge';

  @override
  String get chatDeleteBody => 'Vols suprimir aquest missatge per a tothom?';

  @override
  String get chatClear => 'Buida la conversa';

  @override
  String get chatClearBody =>
      'Vols suprimir tots els missatges d\'aquest xat per a tots els participants?';

  @override
  String get chatGroupInfo => 'Informació del grup';

  @override
  String get chatGroupName => 'Nom del grup';

  @override
  String chatMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count membres',
      one: '1 membre',
    );
    return '$_temp0';
  }

  @override
  String get chatOwner => 'Propietari';

  @override
  String get chatAdmin => 'Admin';

  @override
  String get chatMakeAdmin => 'Fes administrador';

  @override
  String get chatRemoveAdmin => 'Retira els permisos d\'administrador';

  @override
  String get chatRemoveMember => 'Elimina del grup';

  @override
  String get chatAddMember => 'Afegeix persones';

  @override
  String get chatNobodyToAdd => 'No queda ningú per afegir.';

  @override
  String get chatLeave => 'Abandonar el grup';

  @override
  String get chatLeaveBody =>
      'Vols abandonar aquest grup? Algú t\'hi haurà de tornar a afegir perquè hi puguis tornar.';

  @override
  String get chatCreate => 'Crear grup';

  @override
  String get chatPickMembers => 'Tria almenys dos amics';

  @override
  String chatNewMessageFrom(String name) {
    return 'Missatge nou de $name';
  }

  @override
  String get chatImageTooLarge => 'Aquesta imatge supera els 8 MB.';

  @override
  String get chatImageUnsupported =>
      'Només es poden enviar imatges PNG, JPEG, GIF i WebP.';

  @override
  String get embeddedBrowserNotAvailable =>
      'El navegador incrustat no està disponible en aquesta plataforma.';

  @override
  String get adminRestartServerConfirmation =>
      'Esteu segur que voleu reiniciar el servidor?';

  @override
  String get adminShutdownServerConfirmation =>
      'Esteu segur que voleu tancar el servidor? Haureu de reiniciar-lo manualment.';

  @override
  String get internal => 'Interna';

  @override
  String get idle => 'Inactiu';

  @override
  String get os => 'OS';

  @override
  String get adminNoUsersFound => 'No s\'han trobat usuaris';

  @override
  String get adminNoUsersMatchSearch =>
      'Cap usuari coincideix amb la teva cerca';

  @override
  String get adminNoDevicesFound => 'No s\'ha trobat cap dispositiu';

  @override
  String get adminNoDevicesMatchCurrentFilters =>
      'Cap dispositiu coincideix amb els filtres actuals';

  @override
  String get remoteAccess => 'Accés remot';

  @override
  String get localOnly => 'Només local';

  @override
  String get adminMediaAnalyticsLoadFailed =>
      'No s\'han pogut carregar les analítiques multimèdia';

  @override
  String get analyticsCombinedAcrossLibraries =>
      'Analítiques combinades a totes les biblioteques multimèdia.';

  @override
  String get analyticsTopArtists => 'Els millors artistes';

  @override
  String get analyticsTopAuthors => 'Autors principals';

  @override
  String get analyticsTopContributors => 'Col·laboradors principals';

  @override
  String analyticsLibrariesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count biblioteques',
      one: '1 biblioteca',
    );
    return '$_temp0';
  }

  @override
  String get analyticsNoIndexedMediaTotals =>
      'Encara no hi ha cap total de mitjans indexats disponible per a aquesta selecció.';

  @override
  String get analyticsLibraryDetails => 'Detalls de la biblioteca';

  @override
  String get analyticsLibraryBreakdown => 'Desglossament de la biblioteca';

  @override
  String get analyticsNoLibrariesAvailable =>
      'No hi ha biblioteques disponibles.';

  @override
  String get analyticsLibraryShare => 'Proporció d\'elements per biblioteca';

  @override
  String get analyticsTopRating => 'Valoració més habitual';

  @override
  String get analyticsTypicalRuntime => 'Durada típica';

  @override
  String analyticsShareOfItems(String percent) {
    return '$percent% dels elements';
  }

  @override
  String get adminServerAdministrationTitle => 'Administració del servidor';

  @override
  String get adminServerPathData => 'Dades';

  @override
  String get adminServerPathImageCache => 'Memòria cau d\'imatges';

  @override
  String get adminServerPathCache => 'Memòria cau';

  @override
  String get adminServerPathLogs => 'Registres';

  @override
  String get adminServerPathMetadata => 'Metadades';

  @override
  String get adminServerPathTranscode => 'Transcodificar';

  @override
  String get adminServerPathWeb => 'Web';

  @override
  String get adminNoServerPathsReturned =>
      'Aquest servidor no ha retornat cap camí de servidor.';

  @override
  String adminPercentUsed(int percent) {
    return '$percent% utilitzat';
  }

  @override
  String get userActivity => 'Activitat de l\'usuari';

  @override
  String get systemEvents => 'Esdeveniments del sistema';

  @override
  String get needsAttention => 'Necessita atenció';

  @override
  String get homeVideos => 'Vídeos de la llar';

  @override
  String get mixedContent => 'Contingut mixt';

  @override
  String get homeVideosAndPhotos => 'Vídeos i fotos d\'inici';

  @override
  String get mixedMoviesAndShows => 'Pel·lícules i Sèries barrejades';

  @override
  String get dolbyVision => 'Dolby Vision';

  @override
  String get noRecordingsFound => 'No s\'han trobat enregistraments';

  @override
  String noImagePagesFoundInArchive(String extension) {
    return 'No s\'han trobat pàgines d\'imatge dins de l\'arxiu .$extension.';
  }

  @override
  String embeddedRendererFailed(int code, String description) {
    return 'Ha fallat el renderitzador incrustat ($code): $description';
  }

  @override
  String epubRendererFailed(int code, String description) {
    return 'El renderitzador EPUB ha fallat ($code): $description';
  }

  @override
  String missingLocalFileForReader(String uri) {
    return 'Falta el fitxer local per al lector: $uri';
  }

  @override
  String httpStatusWhileOpeningBookData(int status, String uri) {
    return 'HTTP $status mentre obre les dades del llibre de $uri';
  }

  @override
  String get noReadableBookEndpointAvailable =>
      'No hi ha cap punt final de llibre llegible disponible';

  @override
  String unsupportedComicArchiveFormat(String extension) {
    return 'Format d\'arxiu de còmics no compatible: .$extension';
  }

  @override
  String get cbrExtractionPluginUnavailable =>
      'El connector d\'extracció CBR no està disponible en aquesta plataforma.';

  @override
  String get failedToExtractCbrArchive =>
      'No s\'ha pogut extreure l\'arxiu .cbr.';

  @override
  String get cb7ExtractionUnavailable =>
      'L\'extracció CB7 no està disponible en aquesta plataforma.';

  @override
  String get cb7ExtractionPluginUnavailable =>
      'El connector d\'extracció CB7 no està disponible en aquesta plataforma.';

  @override
  String get autoHdrSwitching => 'Canvi automàtic HDR';

  @override
  String get autoHdrSwitchingDescription =>
      'Activa automàticament HDR per a la reproducció de vídeo HDR i restaura el mode de visualització en sortir.';

  @override
  String get whenFullscreen => 'Quan a pantalla completa';

  @override
  String get changeArtwork => 'Canvia la il·lustració';

  @override
  String get missing => 'Falta';

  @override
  String get clearAllArtworkButton => 'Esborrar totes les il·lustracions?';

  @override
  String get clearAllArtworkWarning =>
      'Segur que vols esborrar totes les il·lustracions baixades?';

  @override
  String get confirmClear => 'Confirma l\'esborrat';

  @override
  String confirmClearMessage(String itemType) {
    return 'Segur que vols esborrar aquesta imatge ($itemType)?';
  }

  @override
  String get uploadButton => 'Carregar?';

  @override
  String get resolutionLabel => 'Resolució: ';

  @override
  String get onlyShowInterfaceLanguage =>
      'Mostra només les il·lustracions en l\'idioma de la interfície';

  @override
  String get confirmClearAll => 'Confirma l\'esborrat de tot';

  @override
  String get imageUploadSuccess => 'La imatge s\'ha carregat correctament!';

  @override
  String imageUploadFailed(String error) {
    return 'No s\'ha pogut carregar la imatge: $error';
  }

  @override
  String imageDownloadFailed(String error) {
    return 'No s\'ha pogut establir la imatge: $error';
  }

  @override
  String imageDeleteFailed(String error) {
    return 'No s\'ha pogut suprimir la imatge: $error';
  }

  @override
  String clearAllArtworkFailed(String error) {
    return 'No s\'han pogut esborrar totes les il·lustracions: $error';
  }

  @override
  String get yes => 'Sí';

  @override
  String get posterCategory => 'Pòster';

  @override
  String get backdropsCategory => 'Fons';

  @override
  String get bannerCategory => 'Bàner';

  @override
  String get logoCategory => 'Logotip';

  @override
  String get thumbnailCategory => 'Miniatura';

  @override
  String get artCategory => 'Art';

  @override
  String get discArtCategory => 'Art del disc';

  @override
  String get screenshotCategory => 'Captura de pantalla';

  @override
  String get boxCoverCategory => 'Portada de la caixa';

  @override
  String get boxRearCoverCategory => 'Contraportada de la caixa';

  @override
  String get menuArtCategory => 'Art del menú';

  @override
  String get confirmItemPoster => 'pòster';

  @override
  String get confirmItemBackdrop => 'fons';

  @override
  String get confirmItemBanner => 'bàner';

  @override
  String get confirmItemLogo => 'logotip';

  @override
  String get confirmItemThumbnail => 'miniatura';

  @override
  String get confirmItemArt => 'art';

  @override
  String get confirmItemDiscArt => 'art del disc';

  @override
  String get confirmItemScreenshot => 'captura de pantalla';

  @override
  String get confirmItemBoxCover => 'portada de la caixa';

  @override
  String get confirmItemBoxRearCover => 'contraportada de la caixa';

  @override
  String get confirmItemMenuArt => 'art del menú';

  @override
  String get resolutionAll => 'Totes';

  @override
  String get resolutionHigh => 'Alta (1080p+)';

  @override
  String get resolutionMedium => 'Mitjana (720p)';

  @override
  String get resolutionLow => 'Baixa (<720p)';

  @override
  String get sources => 'Fonts';

  @override
  String get audiobookChapters => 'Capítols';

  @override
  String get audiobookBookmarks => 'Marcadors';

  @override
  String get audiobookNotes => 'Notes';

  @override
  String get audiobookQueue => 'Cua';

  @override
  String get audiobookTimeline => 'Cronologia';

  @override
  String get audiobookTimelineEmpty => 'La cronologia és buida';

  @override
  String get audiobookFocusedTimeline => 'Cronologia enfocada';

  @override
  String get audiobookFullTimeline => 'Cronologia completa';

  @override
  String get audiobookExportBookmarks => 'Exporta els marcadors';

  @override
  String get audiobookExportNotes => 'Exporta les notes';

  @override
  String get audiobookExportAll => 'Exporta-ho tot';

  @override
  String audiobookExportSuccess(String path) {
    return 'S\'ha exportat a $path';
  }

  @override
  String audiobookExportFailed(String error) {
    return 'L\'exportació ha fallat: $error';
  }

  @override
  String get audiobookLyrics => 'Lletres';

  @override
  String get audiobookAddBookmark => 'Afegeix un marcador';

  @override
  String get audiobookAddNote => 'Afegeix una nota';

  @override
  String get audiobookEditNote => 'Edita la nota';

  @override
  String get audiobookNoteHint => 'Escriu una nota per a aquest moment';

  @override
  String get audiobookSleepTimer => 'Temporitzador de son';

  @override
  String get audiobookSleepOff => 'Desactivat';

  @override
  String get audiobookSleepEndOfChapter => 'Final del capítol';

  @override
  String get audiobookSleepCustom => 'Personalitzat';

  @override
  String audiobookSleepRemaining(String remaining) {
    return 'Queden $remaining';
  }

  @override
  String audiobookSleepMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mins',
      one: '1 min',
    );
    return '$_temp0';
  }

  @override
  String get audiobookPlaybackSpeed => 'Velocitat de reproducció';

  @override
  String get audiobookRemainingTime => 'Restant';

  @override
  String get audiobookElapsedTime => 'Transcorregut';

  @override
  String audiobookSkipBackSeconds(int seconds) {
    return 'Enrere ${seconds}s';
  }

  @override
  String audiobookSkipForwardSeconds(int seconds) {
    return 'Endavant ${seconds}s';
  }

  @override
  String get audiobookPreviousChapter => 'Capítol anterior';

  @override
  String get audiobookNextChapter => 'Capítol següent';

  @override
  String audiobookChapterIndicator(int current, int total) {
    return 'Capítol $current de $total';
  }

  @override
  String get audiobookNoChapters => 'Cap capítol';

  @override
  String get audiobookNoBookmarks => 'Encara no hi ha cap marcador';

  @override
  String get audiobookNoNotes => 'Encara no hi ha cap nota';

  @override
  String audiobookBookmarkAdded(String position) {
    return 'Marcador afegit a $position';
  }

  @override
  String get audiobookSpeedReset => 'Restableix a 1.0x';

  @override
  String audiobookSpeedCustomLabel(String value) {
    return '${value}x';
  }

  @override
  String get audiobookSave => 'Desa';

  @override
  String get audiobookCancel => 'Cancel·la';

  @override
  String get audiobookDelete => 'Suprimeix';

  @override
  String get subtitlePreferencesDescription =>
      'Canvia els modes de subtítols, els idiomes predeterminats, l\'aparença i les opcions de renderització.';

  @override
  String get subtitleRendering => 'Renderització dels subtítols';

  @override
  String get displayOptions => 'Opcions de visualització';

  @override
  String get releaseDateAscending => 'Data d\'estrena (Ascendent)';

  @override
  String get releaseDateDescending => 'Data d\'estrena (Descendent)';

  @override
  String get groupContributions => 'Agrupa les contribucions';

  @override
  String get groupMultipleRoles => 'Agrupa múltiples rols';

  @override
  String get libraryWriteAccessWarningTitle =>
      'Avís d\'accés d\'escriptura a la biblioteca';

  @override
  String get libraryWriteAccessHowToFix => 'Com solucionar-ho:';

  @override
  String get libraryWriteAccessFixSteps =>
      '1. Concedeix permisos d\'escriptura a l\'usuari del servei Jellyfin (p. ex., jellyfin o el PUID/PGID de Docker) per a les carpetes de la teva biblioteca multimèdia al servidor.\n\n2. O bé ves al tauler de control de Jellyfin -> Biblioteques, edita aquesta biblioteca i desactiva \'Desa les il·lustracions a les carpetes multimèdia\' per emmagatzemar-les a la base de dades interna de Jellyfin.';

  @override
  String get dismiss => 'Descarta';

  @override
  String libraryWriteAccessProactiveBody(
    String libraryName,
    String failedPath,
  ) {
    return 'La teva biblioteca «$libraryName» està configurada per desar les il·lustracions directament a les carpetes multimèdia (\'Desa les il·lustracions a les carpetes multimèdia\' està activat). Tanmateix, Jellyfin ha comprovat l\'accés d\'escriptura i no té permís per escriure fitxers en aquest directori:\n\n$failedPath';
  }

  @override
  String get libraryWriteAccessReactiveBody =>
      'Sembla que Jellyfin no ha pogut actualitzar la il·lustració. La teva biblioteca està configurada per desar les il·lustracions directament a les carpetes multimèdia (\'Desa les il·lustracions a les carpetes multimèdia\' està activat). Aquest error normalment es produeix quan el procés del servidor Jellyfin no té permís per escriure fitxers als teus directoris multimèdia.';

  @override
  String get replay => 'Torna a reproduir';

  @override
  String get fileInformation => 'Informació del fitxer';

  @override
  String fileSizeFormat(Object size, Object format) {
    return 'Mida: $size  •  Format: $format';
  }

  @override
  String dateCreatedFormat(Object date) {
    return 'Data d\'addició: $date';
  }

  @override
  String showAllAudioTracks(int count) {
    return 'Mostra totes les pistes d\'àudio ($count)';
  }

  @override
  String showAllSubtitleTracks(int count) {
    return 'Mostra totes les pistes de subtítols ($count)';
  }

  @override
  String get checkingDirectPlay =>
      'S\'està comprovant la capacitat de reproducció nativa...';

  @override
  String get directPlayCapabilityLabel => 'Capacitat de reproducció nativa: ';

  @override
  String get forced => 'Forçat';

  @override
  String get transcodeContainerNotSupported =>
      'El reproductor no admet el format del contenidor.';

  @override
  String get transcodeVideoCodecNotSupported =>
      'El còdec de vídeo no és compatible.';

  @override
  String get transcodeAudioCodecNotSupported =>
      'El còdec d\'àudio no és compatible.';

  @override
  String get transcodeSubtitleCodecNotSupported =>
      'El format dels subtítols no és compatible (cal incrustar-los al vídeo).';

  @override
  String get transcodeAudioProfileNotSupported =>
      'El perfil d\'àudio no és compatible.';

  @override
  String get transcodeVideoProfileNotSupported =>
      'El perfil de vídeo no és compatible.';

  @override
  String get transcodeVideoLevelNotSupported =>
      'El nivell de vídeo no és compatible.';

  @override
  String get transcodeVideoResolutionNotSupported =>
      'Aquest dispositiu no admet la resolució del vídeo.';

  @override
  String get transcodeVideoBitDepthNotSupported =>
      'La profunditat de bits del vídeo no és compatible.';

  @override
  String get transcodeVideoFramerateNotSupported =>
      'La velocitat de fotogrames del vídeo no és compatible.';

  @override
  String get transcodeContainerBitrateExceedsLimit =>
      'La taxa de bits del fitxer supera el límit de transmissió.';

  @override
  String get transcodeVideoBitrateExceedsLimit =>
      'La taxa de bits del vídeo supera el límit de transmissió.';

  @override
  String get transcodeAudioBitrateExceedsLimit =>
      'La taxa de bits de l\'àudio supera el límit de transmissió.';

  @override
  String get transcodeAudioChannelsNotSupported =>
      'El nombre de canals d\'àudio no és compatible.';

  @override
  String transcodeAudioCodecWithCodec(String codec) {
    return 'El còdec d\'àudio ($codec) no s\'admet de manera nativa.';
  }

  @override
  String transcodeAudioCodecHintPassthrough(String codec) {
    return 'Consell: si el teu receptor d\'àudio o barra de so admet $codec, activa Passthrough d\'àudio a la configuració d\'Àudio.';
  }

  @override
  String transcodeAudioChannelsExceeded(int channels) {
    return 'El nombre de canals d\'àudio (${channels}ch) supera el límit del reproductor.';
  }

  @override
  String get transcodeAudioChannelsHint =>
      'Consell: ajusta «Màxim de canals d\'àudio» o la mescla a menys canals a la configuració d\'Àudio.';

  @override
  String get transcodeSubtitleBurnInAssDisabled =>
      'Els subtítols ASS/SSA requereixen transcodificació perquè la reproducció nativa està desactivada.';

  @override
  String get transcodeSubtitleBurnInAssHint =>
      'Consell: activa «Reproducció nativa d\'ASS/SSA» a la configuració de Reproducció per reproduir-los sense transcodificar.';

  @override
  String get transcodeSubtitleBurnInPgsDisabled =>
      'Els subtítols PGS requereixen transcodificació perquè la reproducció nativa està desactivada.';

  @override
  String get transcodeSubtitleBurnInPgsHint =>
      'Consell: activa «Reproducció nativa de PGS» a la configuració de Reproducció per reproduir-los sense transcodificar.';

  @override
  String transcodeSubtitleNotSupportedWithCodec(String codec) {
    return 'El format de subtítols ($codec) no s\'admet de manera nativa i s\'ha d\'incrustar a la imatge.';
  }

  @override
  String transcodeBitrateExceededWithValues(
    String fileBitrate,
    String maxBitrate,
  ) {
    return 'La taxa de bits del fitxer ($fileBitrate) supera el límit de reproducció en línia configurat ($maxBitrate).';
  }

  @override
  String transcodeServerBitrateExceededWithValues(
    String fileBitrate,
    String maxBitrate,
  ) {
    return 'La taxa de bits del fitxer ($fileBitrate) supera el límit de transmissió definit al servidor ($maxBitrate).';
  }

  @override
  String get transcodeBitrateHint =>
      'Consell: augmenta «Taxa de bits de transmissió màxima» a la configuració de Reproducció per permetre la reproducció directa en línia.';

  @override
  String get transcodeResolutionHint =>
      'Consell: augmenta «Resolució màxima» a la configuració de Reproducció per permetre la reproducció directa en línia.';

  @override
  String get transcodeVideoRangeNotSupported =>
      'Aquesta pantalla no admet el rang dinàmic del vídeo (per exemple, Dolby Vision / HDR).';

  @override
  String get transcodeDolbyVisionProfile7ElDisabled =>
      'La reproducció nativa de la capa de millora del Dolby Vision Perfil 7 està desactivada.';

  @override
  String get transcodeDolbyVisionProfile7ElHint =>
      'Consell: activa «Dolby Vision Perfil 7 Direct Play» a la configuració de Reproducció si la teva pantalla ho admet.';

  @override
  String get transcodeDolbyVisionFallbackPreferenceTranscode =>
      'Segons la configuració de l\'usuari, es prefereix la transcodificació com a alternativa per al Dolby Vision.';

  @override
  String get transcodeDolbyVisionFallbackHint =>
      'Consell: estableix «Dolby Vision Alternativa» a «Reprodueix com a HDR10» a la configuració de Reproducció per evitar la transcodificació.';

  @override
  String get transcodeDisplayReportsNoHdr =>
      'La pantalla connectada no informa que admeti HDR ni Dolby Vision.';

  @override
  String get transcodeDisplayLacksHdr10ForFallback =>
      'La pantalla connectada no admet HDR10, que cal per a l\'alternativa del Dolby Vision.';

  @override
  String get transcodeAudioSampleRateNotSupported =>
      'La freqüència de mostreig de l\'àudio no s\'admet.';

  @override
  String get transcodeAudioBitDepthNotSupported =>
      'La profunditat de bits de l\'àudio no s\'admet.';

  @override
  String get transcodeRefFramesNotSupported =>
      'Els fotogrames de referència del vídeo superen els límits del reproductor.';

  @override
  String get transcodeAnamorphicVideoNotSupported =>
      'El vídeo anamòrfic no s\'admet.';

  @override
  String get transcodeInterlacedVideoNotSupported =>
      'El vídeo entrellaçat no s\'admet.';

  @override
  String get transcodeSecondaryAudioNotSupported =>
      'La pista d\'àudio secundària requereix transcodificació.';

  @override
  String get transcodeDirectPlayError =>
      'La reproducció nativa no s\'admet per a aquest format multimèdia.';

  @override
  String get sortServerOrder => 'Ordre del servidor';

  @override
  String get sortAlphabetical => 'Alfabètic';

  @override
  String get sortReleaseAscending => 'Ordre d\'estrena (ascendent)';

  @override
  String get sortReleaseDescending => 'Ordre d\'estrena (descendent)';

  @override
  String get sortCustomDragDrop => 'Personalitzat (arrossega i deixa anar)';

  @override
  String sortCurrent(String option) {
    return 'Ordenació: $option';
  }

  @override
  String get playlistSortOptions =>
      'Opcions d\'ordenació de la llista de reproducció';

  @override
  String playlistSortPill(String sort) {
    return 'Ordre: $sort';
  }

  @override
  String playlistFilterPill(String filter) {
    return 'Filtre: $filter';
  }

  @override
  String get resetSort => 'Restableix l\'ordenació';

  @override
  String rewatchSeasonEpisode(int season, int episode) {
    return 'Torna a veure T$season:E$episode';
  }

  @override
  String get rewatchPlaylist => 'Torna a veure la llista de reproducció';

  @override
  String get noSubtitlesFound => 'No s\'han trobat subtítols.';

  @override
  String get adminControls => 'Controls d\'administració';

  @override
  String get impellerRendering => 'Motor de renderització (Impeller)';

  @override
  String get impellerRenderingSubtitle =>
      'Impeller és el renderitzador de GPU modern de Flutter, per a animacions més fluides i menys interrupcions. En alguns descodificadors de TV i GPU antigues pot provocar defectes visuals o vídeo en negre; desactiva\'l si en detectes. Automàtic tria el millor valor predeterminat per al teu dispositiu. Reinicia Moonfin per aplicar-ho.';

  @override
  String get impellerAuto => 'Automàtic';

  @override
  String get impellerOn => 'Activat';

  @override
  String get impellerOff => 'Desactivat';

  @override
  String get impellerRestartTitle => 'Cal reiniciar';

  @override
  String get impellerRestartMessage =>
      'Moonfin s\'ha de reiniciar per canviar el motor de renderització. Tanca l\'aplicació ara i torna a obrir-la per aplicar-ho.';

  @override
  String get impellerCloseNow => 'Tanca l\'aplicació ara';

  @override
  String get adminRefreshLibrary => 'Actualitza la biblioteca';

  @override
  String get adminRefreshAllLibraries => 'Actualitza totes les biblioteques';

  @override
  String get adminRepoSortDateOldest => 'Data d\'addició (més antigues primer)';

  @override
  String get adminRepoSortDateNewest => 'Data d\'addició (més recents primer)';

  @override
  String get adminRepoSortNameAsc => 'Alfabètic (A a Z)';

  @override
  String get adminRepoSortNameDesc => 'Alfabètic (Z a A)';

  @override
  String adminAnalyticsLoadingProgress(int percentage) {
    return 'S\'està carregant l\'analítica del servidor... $percentage%';
  }

  @override
  String get adminLibChapterImageResolutionMatchSource => 'Igual que l\'origen';

  @override
  String get imdbTop250Movies => 'Top 250 pel·lícules a IMDb';

  @override
  String get imdbTop250TvShows => 'Top 250 sèries a IMDb';

  @override
  String get imdbMostPopularMovies => 'Pel·lícules més populars a IMDb';

  @override
  String get imdbMostPopularTvShows => 'Sèries més populars a IMDb';

  @override
  String get imdbLowestRatedMovies => 'Pel·lícules pitjor valorades a IMDb';

  @override
  String get imdbTopEnglishMovies => 'Millors pel·lícules en anglès a IMDb';

  @override
  String get addToWatchlist => 'Afegir a la llista de seguiment';

  @override
  String get removeFromWatchlist => 'Treure de la llista de seguiment';

  @override
  String get watchlistUpdateFailed =>
      'No s\'ha pogut actualitzar la llista de seguiment';

  @override
  String get adminSearchParameters => 'Paràmetres de cerca';

  @override
  String get adminCurrentMetadata => 'Metadades actuals';

  @override
  String get adminLabelYear => 'Any';

  @override
  String get adminReplaceImages => 'Substitueix les imatges existents';

  @override
  String get adminBackToSearch => 'Tornar al formulari de cerca';

  @override
  String get grouping => 'Agrupament';

  @override
  String get groupByType => 'Grup per tipus';

  @override
  String get playlistTypes => 'Tipus de llistes de reproducció';

  @override
  String get playlistTypeVideo => 'Vídeo';

  @override
  String get playlistTypeMusicVideo => 'Vídeo musical';

  @override
  String get playlistTypeAudio => 'Àudio (Música)';

  @override
  String get playlistTypeAudiobook => 'Audiollibre';

  @override
  String get playlistTypeBook => 'Llibre';

  @override
  String get playlistTypePhoto => 'Foto';

  @override
  String get playlistTypeMixed => 'Mesclat';

  @override
  String get videoPlaylistsSection => 'Llistes de reproducció de vídeo';

  @override
  String get musicVideoPlaylistsSection =>
      'Llistes de reproducció de vídeos musicals';

  @override
  String get audioPlaylistsSection => 'Llistes de reproducció de música';

  @override
  String get audiobookPlaylistsSection =>
      'Llistes de reproducció d\'audiollibres';

  @override
  String get bookPlaylistsSection => 'Llistes de reproducció de llibres';

  @override
  String get photoPlaylistsSection => 'Llistes de reproducció de fotos';

  @override
  String get mixedPlaylistsSection => 'Llistes de reproducció mixtes';

  @override
  String get currentTime => 'Hora actual';

  @override
  String get playbackTimeDisplay => 'Temps a la barra de progrés';

  @override
  String get settingsPlaybackTimeDisplayDescription =>
      'Tria quines etiquetes de temps apareixen al voltant de la barra de progrés de reproducció.';

  @override
  String get playbackTimeTotal => 'Duració total';

  @override
  String get playbackTimeRemaining => 'Temps restant';

  @override
  String get playbackTimeEndsAt => 'Acaba a';

  @override
  String get playbackTimeElapsed => 'Temps transcorregut';

  @override
  String get playbackTimeVideoSection => 'Reproductor de vídeo';

  @override
  String get playbackTimeMusicSection => 'Reproductor de música';

  @override
  String get playbackTimeSlotDescription =>
      'Tria què es mostra aquí, o amaga-ho.';

  @override
  String get playbackTimeAboveBarLeft => 'Sobre la barra, a l\'esquerra';

  @override
  String get playbackTimeAboveBarCenter => 'Sobre la barra, al centre';

  @override
  String get playbackTimeAboveBarRight => 'Sobre la barra, a la dreta';

  @override
  String get playbackTimeBelowBarLeft => 'Sota la barra, a l\'esquerra';

  @override
  String get playbackTimeBelowBarCenter => 'Sota la barra, al centre';

  @override
  String get playbackTimeBelowBarRight => 'A sota de la barra, a la dreta';

  @override
  String get settingsMusicPlaybackTimeDescription =>
      'Tria què es mostra al costat dret de la barra de progrés de la música.';

  @override
  String get groupByTitle => 'Agrupar per';

  @override
  String get groupByDecade => 'Dècada (Any)';

  @override
  String get groupByParentalRating => 'Classificació per edats';

  @override
  String get groupByStudio => 'Estudi';

  @override
  String get showAlphabeticalFilters => 'Mostra l\'alfabet';

  @override
  String get libraryFolderView => 'Vista de carpetes';

  @override
  String get personalRatingStyle => 'Estil de puntuació personal';

  @override
  String get personalRatingThumbs => 'M\'agrada / no m\'agrada';

  @override
  String get personalRatingStars => '5 estrelles';

  @override
  String get personalRatingNumeric => 'Puntuació numèrica d\'1 a 10';

  @override
  String get personalRatingIntervals => 'Intervals de valoració';

  @override
  String get personalRatingIntervalWhole => 'Enter (1)';

  @override
  String get personalRatingIntervalHalf => 'Mig (0,5)';

  @override
  String get personalRatingIntervalQuarter => 'Quart (0,25)';

  @override
  String get rate => 'Puntuar';

  @override
  String get like => 'M\'agrada';

  @override
  String get dislike => 'No m\'agrada';

  @override
  String get personalRatingClear => 'Suprimir la puntuació';

  @override
  String get personalRatingRated => 'Puntuat';

  @override
  String get personalRatingMine => 'La meva valoració';

  @override
  String get personalRatingSaveFailed => 'No s\'ha pogut desar la valoració';

  @override
  String get increase => 'Incrementar';

  @override
  String get decrease => 'Disminuir';

  @override
  String personalRatingOutOfTen(String rating) {
    return '$rating / 10';
  }

  @override
  String personalRatingOutOfFive(String rating) {
    return '$rating / 5';
  }

  @override
  String get filterInProgress => 'En progrés';

  @override
  String get filterUnreleased => 'No publicat';

  @override
  String get filterTrailers => 'Tràilers';

  @override
  String get filterExtras => 'Extres';

  @override
  String get filterThemeSongs => 'Cançons temàtiques';

  @override
  String get filterThemeVideos => 'Vídeos temàtics';

  @override
  String get source => 'Font';

  @override
  String get years => 'Anys';

  @override
  String get audioLanguage => 'Idioma de l\'àudio';

  @override
  String get subtitleLanguage => 'Idioma dels subtítols';

  @override
  String get clearFilters => 'Netejar filtres';

  @override
  String get seerrShortcutsRow => 'Navegació de Seerr';

  @override
  String get seerrReleased => 'Publicat';

  @override
  String get seerrMinRating => 'Puntuació mínima';

  @override
  String get seerrMinVotes => 'Vots mínims';

  @override
  String get seerrOriginalLanguage => 'Idioma Original';

  @override
  String get seerrRuntime => 'Duració';

  @override
  String get seerrStatusReturning => 'En emissió';

  @override
  String get seerrStatusPlanned => 'Planificat';

  @override
  String get seerrStatusInProduction => 'En producció';

  @override
  String get seerrStatusCanceled => 'Cancel·lat';

  @override
  String get seerrStatusPilot => 'Episodi pilot';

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
  String get subtitleHdrSeparate => 'Estil HDR separat';

  @override
  String get subtitleHdrSeparateSubtitle =>
      'El blanc és molt més brillant en HDR que en SDR, així que un estil més apagat aquí evita l\'enlluernament';

  @override
  String get subtitleBold => 'Text en negreta';

  @override
  String get subtitleStrokeWidth => 'Gruix del contorn del text';

  @override
  String get subtitleFont => 'Tipus de lletra';

  @override
  String get subtitleFontDescription =>
      'Els tipus de lletra es baixen de Google Fonts la primera vegada que els tries';

  @override
  String subtitleFontDownloadFailed(String font) {
    return 'No s\'ha pogut baixar $font';
  }

  @override
  String get subtitleShadow => 'Ombra del text';

  @override
  String get subtitleShadowIntensity => 'Intensitat de l\'ombra';

  @override
  String get subtitleShadowOffset => 'Desplaçament de l\'ombra';

  @override
  String get subtitleShadowBlur => 'Difuminat de l\'ombra';

  @override
  String get scrollSensitivity => 'Sensibilitat del desplaçament';

  @override
  String get scrollSensitivitySubtitle =>
      'Quant es desplaça un clic de la roda del ratolí';

  @override
  String get mediaDetailsAndSpoilers => 'Detalls dels mitjans i spoilers';

  @override
  String get openTrailersExternally => 'Obre els tràilers en aplicació externa';

  @override
  String get openTrailersExternallySubtitle =>
      'Els tràilers s\'obren a l\'aplicació de YouTube o al navegador en lloc del reproductor integrat';

  @override
  String get hideDetailsMediaDescription => 'Amaga la descripció dels mitjans';

  @override
  String get hideDetailsMediaDescriptionSubtitle =>
      'Amaga el text descriptiu de la pel·lícula o de l\'episodi.';

  @override
  String get toggleMediaDescriptionVisibility =>
      'Commuta la visibilitat de les descripcions dels mitjans';

  @override
  String get toggleMediaDescriptionVisibilityDescription =>
      'Amaga les descripcions dels mitjans a diverses pàgines de detalls.';

  @override
  String get mediaDescriptionVisibilityTitle =>
      'Visibilitat de les descripcions dels mitjans';

  @override
  String get hideMediaDescriptionMovie => 'Pàgines de pel·lícules';

  @override
  String get hideMediaDescriptionMovieSubtitle =>
      'Amaga les descripcions a les pàgines de detalls de les pel·lícules';

  @override
  String get hideMediaDescriptionShow => 'Pàgines de sèries';

  @override
  String get hideMediaDescriptionShowSubtitle =>
      'Amaga les descripcions a les pàgines de detalls de les sèries';

  @override
  String get hideMediaDescriptionSeason => 'Pàgines de temporades';

  @override
  String get hideMediaDescriptionSeasonSubtitle =>
      'Amaga les descripcions a les pàgines de detalls de les temporades';

  @override
  String get hideMediaDescriptionEpisode => 'Pàgines d\'episodis';

  @override
  String get hideMediaDescriptionEpisodeSubtitle =>
      'Amaga les descripcions a les pàgines de detalls dels episodis, a les llistes d\'episodis de les temporades i al calaix del reproductor';

  @override
  String get hideMediaDescriptionBoxSet => 'Pàgines de col·leccions';

  @override
  String get hideMediaDescriptionBoxSetSubtitle =>
      'Amaga les descripcions a les pàgines de col·leccions i de recopilatoris';

  @override
  String get detailUseSeriesThumbnails => 'Utilitza les miniatures de la sèrie';

  @override
  String get detailUseSeriesThumbnailsSubtitle =>
      'Substitueix totes les miniatures a la pàgina de detalls clàssica per la miniatura de la sèrie';

  @override
  String get minimalistEpisodeDetails => 'Detalls dels episodis a Minimalista';

  @override
  String get minimalistEpisodeDetailsSubtitle =>
      'Mostra la descripció, la durada i el progrés de cada episodi a les targetes d\'episodi de Minimalista.';

  @override
  String get hideHomeMediaDescription => 'Amaga la descripció dels mitjans';

  @override
  String get hideHomeMediaDescriptionSubtitle =>
      'Amaga el text descriptiu de la pel·lícula o de l\'episodi.';

  @override
  String get hideHomeWatchProgress => 'Amaga el progrés de visualització';

  @override
  String get hideHomeWatchProgressSubtitle =>
      'Amaga la barra de progrés als pòsters del contingut que has començat a veure.';

  @override
  String get hideHomeUnwatchedCount => 'Amaga el recompte de no vistos';

  @override
  String get hideHomeUnwatchedCountSubtitle =>
      'Amaga la insígnia que mostra quants episodis queden per veure.';

  @override
  String get continueWatchingAndNextUpHeader =>
      'Continuar mirant i A continuació';

  @override
  String get setupSkip => 'Omet la configuració';

  @override
  String get setupNavbarQuestion => 'On hauria d\'anar la navegació?';

  @override
  String get setupMediaBarQuestion =>
      'Quin aspecte hauria de tenir la part superior de la pantalla d\'inici?';

  @override
  String get setupHomeRowsQuestion =>
      'Quin aspecte vols per a les teves files?';

  @override
  String get setupDetailQuestion =>
      'Com hauria de ser l\'aspecte d\'una pel·lícula o d\'una sèrie quan la obres?';

  @override
  String get setupTourQuestion =>
      'Ja està tot a punt. Aquí tens què més hi ha.';

  @override
  String get setupPlaybackLanguages => 'Idiomes de reproducció';

  @override
  String get setupOptional => 'Opcional';

  @override
  String get setupStyleClassic => 'Clàssic';

  @override
  String get setupStyleModern => 'Modern';

  @override
  String get setupRowsClassicHint =>
      'Compacte. Més files a la pantalla alhora.';

  @override
  String get setupRowsModernHint => 'Targetes més grans amb títols a sota.';

  @override
  String get setupRowsCarouselHint =>
      'Pòsters amb un gran panell de detalls a sota.';

  @override
  String get setupDetailClassicHint => 'Tot està centrat en una sola columna.';

  @override
  String get setupDetailModernHint =>
      'Cinemàtic, amb pestanyes per al repartiment i els extres.';

  @override
  String get setupStyleSpotlight => 'Spotlight';

  @override
  String get setupDetailSpotlightHint =>
      'Centrat en la imatge principal, amb targetes emergents per al repartiment i els extres.';

  @override
  String get setupStyleNouveau => 'Nouveau';

  @override
  String get setupDetailNouveauHint =>
      'A pantalla completa, amb les seccions apilades en lloc de pestanyes.';

  @override
  String get setupStyleMinimalist => 'Minimalista';

  @override
  String get setupDetailMinimalistHint =>
      'La il·lustració, un botó de reproducció i els episodis.';

  @override
  String get setupStyleStage => 'Escenari';

  @override
  String get setupDetailStageHint =>
      'El pòster al davant, amb el botó de reproducció a sota i els detalls al costat.';

  @override
  String get setupStylePremiere => 'Estrena';

  @override
  String get setupDetailPremiereHint =>
      'El títol centrat sobre un teló de fons a pantalla completa, amb tota la resta a sota al llarg de la pàgina.';

  @override
  String get setupStyleQuickLook => 'Vista ràpida';

  @override
  String get setupDetailQuickLookHint =>
      'Un calaix sobre la pantalla on eres, amb el botó de reproducció i el més bàsic, i la pàgina completa a només una pulsació.';

  @override
  String get setupStyleFrost => 'Esmerilat';

  @override
  String get setupDetailFrostHint =>
      'El títol en una finestra de vidre sobre la seva il·lustració difuminada, amb pestanyes sota els botons.';

  @override
  String get setupStyleMarquee => 'Marquesina';

  @override
  String get setupDetailMarqueeHint =>
      'Pestanyes il·luminades sobre el títol, una entrada per reproduir i cada part de la pàgina darrere la seva pròpia pestanya.';

  @override
  String get marqueeNowShowing => 'En cartellera';

  @override
  String get marqueeDirectorsWriters => 'Direcció i guió';

  @override
  String get marqueePartOf => 'Forma part de';

  @override
  String marqueeEpisodeNumber(int episode) {
    return 'E$episode';
  }

  @override
  String marqueeEpisodeRange(int first, int last) {
    return 'E$first-$last';
  }

  @override
  String get marqueeDirectPlayYes => 'Reproducció nativa en aquest dispositiu';

  @override
  String get marqueeEpisodeDetails => 'Detalls de l\'episodi';

  @override
  String get marqueeOpenSeason => 'Obre la temporada';

  @override
  String get marqueeNowReading => 'Llegint ara';

  @override
  String marqueeSeriesBook(String series, int number) {
    return '$series, llibre $number';
  }

  @override
  String marqueeChapterOf(int number, int count) {
    return 'Capítol $number de $count';
  }

  @override
  String get marqueePerson => 'Persona';

  @override
  String marqueeInTitles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'En $count títols',
      one: 'En 1 títol',
    );
    return '$_temp0';
  }

  @override
  String get marqueeComingSoon => 'Properament';

  @override
  String get marqueeNotInLibrary => 'No és a la teva biblioteca';

  @override
  String marqueeRequestedOn(String date) {
    return 'Sol·licitat: $date';
  }

  @override
  String get marqueeArtist => 'Artista';

  @override
  String marqueeItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elements',
      one: '1 element',
    );
    return '$_temp0';
  }

  @override
  String marqueeFilmCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pel·lícules',
      one: '1 pel·lícula',
    );
    return '$_temp0';
  }

  @override
  String marqueeFilmOf(int position, int count) {
    return '$position de $count';
  }

  @override
  String marqueeInLibrary(int count) {
    return '$count a la teva biblioteca';
  }

  @override
  String get marqueeDirectPlayNo => 'Es transcodifica en aquest dispositiu';

  @override
  String get setupNavbarStyleQuestion =>
      'Quin aspecte ha de tenir la barra inferior?';

  @override
  String get setupTopNavbarStyleQuestion =>
      'Quin aspecte ha de tenir la barra superior?';

  @override
  String get setupSidebarStyleQuestion =>
      'Quin aspecte ha de tenir la barra lateral?';

  @override
  String get setupNavbarStyleDockHint =>
      'Una càpsula flotant amb etiquetes sota cada pestanya.';

  @override
  String get setupNavbarStyleSplitHint =>
      'La cerca té el seu propi botó i la barra s\'encongeix mentre et desplaces.';

  @override
  String get setupNavbarStyleStripHint =>
      'Una barra d\'amplada completa al llarg de la vora inferior.';

  @override
  String get setupPickALook => 'Tria un aspecte';

  @override
  String get setupTourMoreHeader => 'Hi ha més esperant a Configuració';

  @override
  String get setupTourBulletRequests => 'Sol·licituds de Seerr';

  @override
  String get setupTourBulletThemes => 'Temes personalitzats';

  @override
  String get setupTourBulletDownloads => 'Baixades offline';

  @override
  String get setupTourBulletMore => 'I molt més';

  @override
  String setupStepOf(int current, int total) {
    return 'Pas $current de $total';
  }

  @override
  String get setupCurrent => 'Actual';

  @override
  String get setupMoonbaseTitle => 'Afegeix Moonbase al servidor';

  @override
  String get setupMoonbaseHint =>
      'Un connector de servidor gratuït que desbloqueja més funcions de Moonfin';

  @override
  String get setupMoonbaseIntro =>
      'Moonbase és gratuït i s\'executa al teu servidor. Amb ell, Moonfin obté:';

  @override
  String get setupMoonbaseAskAdmin =>
      'Només un administrador del servidor el pot instal·lar. Envia-li aquest enllaç.';

  @override
  String get setupMoonbaseManualSteps =>
      'Cal fer uns quants passos al servidor per instal·lar-lo. Els tens tots en aquest enllaç.';

  @override
  String get setupMoonbaseInstalling => 'S\'està instal·lant Moonbase...';

  @override
  String get setupMoonbaseInstalled =>
      'Moonbase està instal·lat. S\'activarà quan es reiniciï el servidor, cosa que aturarà tot el que s\'estigui reproduint ara mateix.';

  @override
  String get setupMoonbaseRestarting =>
      'El servidor s\'està reiniciant. Moonbase s\'activarà quan torni a estar disponible.';

  @override
  String get moonbaseFeatureSync =>
      'Configuració sincronitzada entre els teus dispositius';

  @override
  String get moonbaseFeatureRatings =>
      'Valoracions addicionals i ressenyes de TMDB';

  @override
  String get moonbaseFeatureRows =>
      'Files personalitzades a partir de les teves llistes preferides';

  @override
  String get moonbaseFeatureGames =>
      'Jocs retro amb partides desades sincronitzades';

  @override
  String get moonbaseFeatureCalendar => 'Un calendari del que arriba aviat';

  @override
  String get moonbaseFeatureCollections =>
      'El teu propi ordre per a cada col·lecció';

  @override
  String get moonbaseFeatureMessages =>
      'Missatges de l\'administrador del servidor';

  @override
  String setupMoonbaseInstallFailed(String error) {
    return 'No s\'ha pogut instal·lar Moonbase. $error';
  }

  @override
  String get setupTvHint =>
      'Amunt i avall per previsualitzar · OK per triar · Enrere dues vegades per ometre';

  @override
  String get setupNavbarTopHint =>
      'Pestanyes a la part superior de la pantalla.';

  @override
  String get setupNavbarLeftHint =>
      'Una barra estreta d\'icones al costat esquerre.';

  @override
  String get setupNavbarBottomHint =>
      'Pestanyes a la vora inferior, a l\'abast del polze.';

  @override
  String get setupMediaBarMoonfinHint =>
      'Il·lustració gran amb el títol, els detalls i la visió general superposats.';

  @override
  String get setupMediaBarMakdHint =>
      'Il·lustració gran encapçalada per un logotip gran del títol.';

  @override
  String get setupMediaBarBookshelfHint =>
      'Títols col·locats com a lloms de llibres, amb el destacat de cara.';

  @override
  String get setupMediaBarGalleryHint =>
      'El títol destacat obert, amb els següents alineats al costat.';

  @override
  String get setupMediaBarBannerHint =>
      'Un bàner més baix sobre les teves files, perquè n\'hi càpiguen més a la pantalla.';

  @override
  String get setupMediaBarAyaHint =>
      'La il·lustració primer, en un plafó amb marc, i les teves files just a sota.';

  @override
  String get setupMediaBarOffHint =>
      'Sense zona destacada. L\'inici s\'obre directament a les teves files.';

  @override
  String get runSetupAgain => 'Iniciar la configuració de nou';

  @override
  String get serverMessages => 'Missatges';

  @override
  String get serverMessagesEmpty =>
      'Encara no hi ha missatges del teu servidor';

  @override
  String get serverMessagesMarkAllRead => 'Marca-ho tot com a llegit';

  @override
  String get serverMessagesShowButton => 'Mostra el botó de missatges';

  @override
  String get serverMessagesShowButtonSubtitle =>
      'Afegeix un botó al menú per als missatges enviats per l\'administrador del teu servidor';

  @override
  String get showBookDiscoverTab =>
      'Mostra la pestanya Descobreix a les biblioteques de llibres';

  @override
  String get showBookDiscoverTabDescription =>
      'Explora títols d\'Open Library i LibriVox a les teves biblioteques de llibres i audiollibres';

  @override
  String get bookFoldersAsSeries =>
      'Tracta les carpetes de llibres com a sèries';

  @override
  String get bookFoldersAsSeriesDescription =>
      'Tracta les carpetes que contenen llibres com a sèries en lloc de basar-te en les metadades de cada llibre';

  @override
  String get autoDownloadNewEpisodes =>
      'Baixa automàticament els episodis nous';

  @override
  String get autoDownloadStop => 'Atura la baixada automàtica';

  @override
  String autoDownloadKeepUnwatchedSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Baixa els episodis nous, amb un màxim de $count de no vistos alhora',
      one: 'Baixa els episodis nous, amb un màxim d\'1 de no vist alhora',
      zero: 'Baixa tots els episodis nous',
    );
    return '$_temp0';
  }

  @override
  String autoDownloadStopSubtitle(String quality) {
    return 'Activat • $quality';
  }

  @override
  String get autoDownloadTranscodedForegroundNote =>
      'Les qualitats transcodificades només es baixen mentre Moonfin està obert. La qualitat original també es baixa en segon pla.';

  @override
  String get autoDownloadTranscodedRunningNote =>
      'Les baixades transcodificades no es poden reprendre després d\'una interrupció i tornen a començar des del principi. La qualitat original sí que es pot reprendre.';

  @override
  String get autoDownloadForegroundOnly =>
      'Només es baixa mentre Moonfin està obert';

  @override
  String get autoDownloadQualityTitle => 'Qualitat de la baixada automàtica';

  @override
  String autoDownloadEnabledFor(String title) {
    return 'S\'ha activat la baixada automàtica per a $title';
  }

  @override
  String autoDownloadStoppedFor(String title) {
    return 'S\'ha aturat la baixada automàtica per a $title';
  }

  @override
  String get smartDownloadsSection => 'Baixades intel·ligents';

  @override
  String get smartDownloadsEnable => 'Baixa els episodis següents';

  @override
  String get smartDownloadsEnableDescription =>
      'Quan acabes un episodi en qualsevol dispositiu, Moonfin baixa els següents. Els episodis que baixa s\'eliminen un cop vistos.';

  @override
  String get smartDownloadsKeepReady => 'Episodis que es mantenen baixats';

  @override
  String smartDownloadsKeepReadySubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Manté baixats els $count episodis següents',
      one: 'Manté baixat el següent episodi',
    );
    return '$_temp0';
  }

  @override
  String get smartDownloadsKeepReadyLowered =>
      'Els episodis que ja s\'han baixat es queden al dispositiu. El nou nombre s\'aplica a les baixades futures.';

  @override
  String get autoDownloadSection => 'Baixades automàtiques';

  @override
  String get autoDownloadEnable => 'Activa les baixades automàtiques';

  @override
  String get autoDownloadEnableSubtitle =>
      'Baixa els episodis nous de les sèries que segueixes. Els episodis existents encara es poden baixar manualment.';

  @override
  String get autoDownloadKeepUnwatched => 'Conserva els episodis no vistos';

  @override
  String get autoDownloadKeepAll => 'Tots';

  @override
  String get autoDownloadDelete => 'Elimina els episodis baixats';

  @override
  String get autoDownloadDeleteFollowedSubtitle =>
      'Quan s\'han d\'eliminar els episodis baixats de les sèries que segueixes, després de veure\'ls';

  @override
  String get removeWatchedDownloads => 'Elimina les baixades vistes';

  @override
  String get removeWatchedDownloadsSubtitle =>
      'Quan s\'han d\'eliminar els episodis i les pel·lícules que has baixat tu mateix. Només s\'eliminen els que vegis després d\'activar aquesta opció';

  @override
  String get removeWatchedAsk => 'Pregunta-m\'ho';

  @override
  String get deleteFinishedDownloadTitle => 'Vols suprimir aquesta baixada?';

  @override
  String deleteFinishedDownloadMessage(String title) {
    return 'Has acabat $title. Suprimeix-ne la baixada per alliberar espai, o conserva-la i no t\'ho tornarem a preguntar.';
  }

  @override
  String get notNow => 'Ara no';

  @override
  String get keepDownloaded => 'Mantén baixat';

  @override
  String get keepDownloadedSubtitle =>
      'No ho eliminis mai automàticament després de veure-ho';

  @override
  String get autoDownloadDeleteNever => 'Mai';

  @override
  String get autoDownloadDeleteImmediately => 'Just després de veure\'ls';

  @override
  String get autoDownloadDeleteAfterDay => '1 dia després de veure\'ls';

  @override
  String get autoDownloadDeleteAfterWeek => '1 setmana després de veure\'ls';

  @override
  String get autoDownloadBackgroundRefresh => 'Comprova en segon pla';

  @override
  String get autoDownloadBackgroundRefreshSubtitle =>
      'Permet que el sistema comprovi periòdicament si hi ha episodis nous mentre Moonfin està tancat';

  @override
  String get autoDownloadBackgroundRefreshDenied =>
      'Background App Refresh està desactivat per a Moonfin. Activa\'l a iOS Settings.';

  @override
  String get autoDownloadBackgroundRestrictedAndroid =>
      'L\'ús en segon pla està restringit per a Moonfin a Android Settings.';

  @override
  String get autoDownloadCheckNow => 'Comprova ara';

  @override
  String get autoDownloadChecking => 'S\'està comprovant...';

  @override
  String get autoDownloadNeverChecked => 'Encara no s\'ha comprovat';

  @override
  String autoDownloadLastCheck(String when, int queued) {
    String _temp0 = intl.Intl.pluralLogic(
      queued,
      locale: localeName,
      other: '$queued episodis a la cua',
      one: '1 episodi a la cua',
      zero: 'res de nou',
    );
    return 'Última comprovació $when: $_temp0';
  }

  @override
  String autoDownloadLastCheckFailed(String when, String error) {
    return 'L\'última comprovació $when ha fallat: $error';
  }

  @override
  String get autoDownloadFollowedSeries => 'Sèries seguides';

  @override
  String get autoDownloadNoSubscriptions =>
      'Obre una sèrie i tria «Baixa automàticament els episodis nous» al seu menú de baixada';

  @override
  String get autoDownloadRemove => 'Deixa de seguir';

  @override
  String get autoDownloadStorageFull => 'No hi ha prou emmagatzematge';

  @override
  String get autoDownloadWaitingForWifi => 'S\'està esperant la WiFi';

  @override
  String get downloadNotificationRunning => 'Baixant';

  @override
  String downloadNotificationRunningBatch(int done, int total) {
    return 'Baixant ($done/$total)';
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
      other: 'Baixades completades',
      one: 'Baixada completada',
    );
    return '$_temp0';
  }

  @override
  String downloadNotificationSaved(String name) {
    return 'S\'ha desat $name per veure\'l fora de línia';
  }

  @override
  String downloadNotificationSavedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elements desats per veure\'ls fora de línia',
      one: '1 element desat per veure\'l fora de línia',
    );
    return '$_temp0';
  }

  @override
  String downloadNotificationSeriesEpisodes(String series, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count episodis',
      one: '1 episodi',
    );
    return '$series: $_temp0';
  }

  @override
  String get downloadNotificationFailedTitle => 'Ha fallat la baixada';

  @override
  String downloadNotificationFailedBody(String name, String error) {
    return '$name: $error';
  }

  @override
  String get serverMessagesNotificationTitle => 'Missatge remot';

  @override
  String get serverMessagesNotificationReceived => 'Missatge rebut';

  @override
  String get downloadStorageLimitReached =>
      'S\'ha assolit el límit d\'emmagatzematge. Allibera espai o augmenta el límit.';

  @override
  String downloadNotEnoughStorage(String needed, String free) {
    return 'No hi ha prou emmagatzematge: calen $needed i només n\'hi ha $free de lliures';
  }

  @override
  String get autoDownloadStorageFullTitle =>
      'No hi ha prou emmagatzematge per als episodis nous';

  @override
  String autoDownloadStorageFullBody(int count, String name, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hi ha $count episodis esperant espai.',
      one: '$name necessita $size.',
    );
    return '$_temp0 Allibera espai o augmenta el límit de baixada.';
  }

  @override
  String get pageTransitions => 'Transicions de pàgina';

  @override
  String get pageTransitionsSubtitle =>
      'Ajusta el temps d\'esvaïment en navegar entre pàgines';

  @override
  String get navigationSpeed => 'Velocitat de navegació';

  @override
  String get navigationSpeedSubtitle =>
      'Ajusta la rapidesa amb què l\'indicador d\'enfocament es mou entre elements i files';

  @override
  String get modernCardsTransitionSpeed =>
      'Velocitat de transició de les targetes modernes';

  @override
  String get modernCardsTransitionSpeedSubtitle =>
      'Ajusta la velocitat de l\'animació en ampliar les targetes modernes enfocades';

  @override
  String get animationSpeedExtraSlow => 'Molt lenta';

  @override
  String get animationSpeedSlow => 'Lenta';

  @override
  String get animationSpeedMedium => 'Mitjana';

  @override
  String get animationSpeedFast => 'Ràpida';

  @override
  String get animationSpeedOff => 'Desactivat';

  @override
  String get pageTransitionFadeNone => 'Sense esvaïment';

  @override
  String get pageTransitionFadeShort => 'Esvaïment curt';

  @override
  String get pageTransitionFadeMedium => 'Esvaïment mitjà';

  @override
  String get pageTransitionFadeLong => 'Esvaïment llarg';

  @override
  String get siriRemoteSwipeSensitivity =>
      'Sensibilitat del lliscament al panell tàctil';

  @override
  String get siriRemoteSwipeSensitivityDescription =>
      'Fins on es mou el focus amb cada lliscament al panell tàctil del Siri Remote';

  @override
  String get appleTvHomeScreen => 'Pantalla d\'inici de l\'Apple TV';

  @override
  String get topShelf => 'Top Shelf';

  @override
  String get topShelfDescription =>
      'El que mostra la pantalla d\'inici de l\'Apple TV a sobre de la icona de Moonfin quan està seleccionada. Aquesta configuració només es desa en aquest dispositiu.';

  @override
  String get topShelfLatestMedia => 'Contingut més recent';

  @override
  String get topShelfAppBanner => 'Bàner de Moonfin';

  @override
  String get keepVideoClearOfDynamicIsland =>
      'Mantén el vídeo apartat de la Dynamic Island';

  @override
  String get keepVideoClearOfDynamicIslandDescription =>
      'En horitzontal, l\'allotjament de la càmera tapa una vora de la pantalla. Això manté la imatge apartada, cosa que només té efecte en vídeos prou amples per arribar-hi.';

  @override
  String get bottomNavbarStyle => 'Estil de la barra inferior';

  @override
  String get bottomNavbarStyleDock => 'Dock';

  @override
  String get bottomNavbarStyleSplit => 'Dividida';

  @override
  String get bottomNavbarStyleStrip => 'Franja';

  @override
  String get bottomNavbarTabs => 'Pestanyes de la barra inferior';

  @override
  String get bottomNavbarTabsDescription =>
      'Fixa fins a 3 pestanyes entre Inici i Tu. Tota la resta és al centre de la barra inferior.';

  @override
  String get bottomNavbarTabsAutomatic => 'Automàtic';

  @override
  String get bottomNavbarTabsPinned => 'Fixades';

  @override
  String get bottomNavbarTabsAvailable => 'Disponibles';

  @override
  String get bottomNavbarTabsReset => 'Restableix a automàtic';

  @override
  String get bottomNavbarTabsLimit =>
      'Pots fixar fins a 3 pestanyes. Treu-ne una per fixar-ne una altra.';

  @override
  String get bottomNavbarTabTurnedOff => 'Desactivada a «Botons»';

  @override
  String get bottomNavbarSplitSearchNote =>
      'A l\'estil «Dividida», la cerca sempre té el seu propi botó.';

  @override
  String get bottomNavbarButtonsNote =>
      'Aquests botons decideixen què es mostra al centre de la barra inferior i quines pestanyes pots fixar a la barra inferior. Les pestanyes que ja són a la barra no s\'hi mostren.';

  @override
  String get navYou => 'Tu';

  @override
  String get cinemaSkipPrerolls => 'Botó per saltar del mode cinema';

  @override
  String get cinemaSkipPrerollsDescription =>
      'Mostra un botó «Salta» durant els tràilers, els anuncis i altres vídeos previs del mode cinema.';

  @override
  String get detailsPage => 'Pàgina de detalls';

  @override
  String get storageAndDownloads => 'Emmagatzematge i baixades';

  @override
  String get integrations => 'Integracions';

  @override
  String get settingsSync => 'Sincronització de la configuració';

  @override
  String get settingsSyncSubtitle =>
      'Sincronització amb el connector Moonbase i perfils de personalització';

  @override
  String get navigationBar => 'Barra de navegació';

  @override
  String get homeRows => 'Files';

  @override
  String get arrangeRows => 'Organitza les files';

  @override
  String get arrangeRowsSubtitle =>
      'Activa i desactiva les files i mou-les amb Esquerra i Dreta';

  @override
  String get homeRowsSubtitle =>
      'Activa o desactiva les files i canvia\'n l\'ordre';

  @override
  String get rowOptions => 'Opcions de les files';

  @override
  String get rowOptionsSubtitle => 'Ordenació i contingut de cada fila';

  @override
  String get imageTypePerRow => 'Tipus d\'imatge per fila';

  @override
  String get externalSources => 'Fonts externes';

  @override
  String get qualityAndDecoding => 'Qualitat i descodificació';

  @override
  String get qualityAndDecodingSubtitle =>
      'Taxa de bits, resolució, descodificació, HDR i Dolby Vision';

  @override
  String get skippingAndAutoplay => 'Salts i reproducció automàtica';

  @override
  String get advancedPlayback => 'Reproducció avançada';

  @override
  String get advancedPlaybackSubtitle =>
      'Encaminament del reproductor, reproductors externs i mpv';

  @override
  String get advancedPlaybackOpenInExternalPlayer =>
      'Obre al reproductor extern';

  @override
  String get advancedPlaybackTranscodeHigh =>
      'Flux de transcodificació: qualitat alta (1080p)';

  @override
  String get advancedPlaybackTranscodeMedium =>
      'Flux de transcodificació: qualitat mitjana (720p)';

  @override
  String get advancedPlaybackTranscodeLow =>
      'Flux de transcodificació: qualitat baixa (480p)';

  @override
  String get settingsAccountSubtitle =>
      'Inici de sessió, codi PIN, mode infantil, controls parentals i sincronització de la configuració';

  @override
  String get settingsGeneralSubtitle =>
      'Llengua, rellotge, entrada i rendiment';

  @override
  String get settingsAppearanceSubtitle =>
      'Navegació, pantalla d\'inici, biblioteques, pàgina de detalls i temes';

  @override
  String get settingsHomeScreenSubtitle =>
      'Files, barra de mitjans, aspecte i fonts externes';

  @override
  String get settingsLibrariesEntrySubtitle =>
      'Visibilitat i ordre de les biblioteques, i pàgines de biblioteca';

  @override
  String get settingsDetailsPageSubtitle =>
      'Disposició, botons, seccions, valoracions i música del tema';

  @override
  String get settingsPlaybackSubtitle =>
      'Reproductor, qualitat, àudio, subtítols, salts i Watch Parties';

  @override
  String get settingsStorageSubtitle =>
      'Baixades, ubicació d\'emmagatzematge i memòria cau d\'imatges';

  @override
  String get settingsServicesSubtitle => 'Seerr i insígnies de fites';

  @override
  String get settingsSignInSection => 'Inici de sessió';

  @override
  String get settingsFamilySection => 'Família';

  @override
  String get settingsServersSection => 'Servidors';

  @override
  String get settingsLanguageSection => 'Llengua';

  @override
  String get settingsInputSection => 'Entrada';

  @override
  String get settingsMotionSection => 'Moviment';

  @override
  String get settingsContentsSection => 'Continguts';

  @override
  String get settingsLooksSection => 'Aspecte';

  @override
  String get settingsAudioAndSubtitlesSection => 'Àudio i subtítols';

  @override
  String get settingsSkippingAndQueueSection => 'Salts i cua';

  @override
  String get settingsWatchTogetherSection => 'Watch Parties';

  @override
  String get settingsAdvancedSection => 'Avançat';

  @override
  String get settingsDecodingAndRenderingSection =>
      'Descodificació i renderització';

  @override
  String get settingsAudioStreamSection => 'Flux d\'àudio';

  @override
  String get settingsAudioOutputSection => 'Sortida d\'àudio';

  @override
  String get settingsPassthroughSettingsSection =>
      'Configuració del passthrough';

  @override
  String get settingsSeerrHomePageRowsSection =>
      'Files de Seerr de la pàgina d\'inici';

  @override
  String get settingsSavedCustomHomeRowsSection =>
      'Files d\'inici personalitzades desades';

  @override
  String get settingsRewatchSection => 'Torna a veure';

  @override
  String get favoritesSwitchViewSection => 'Canvia de vista';

  @override
  String get playerSettingsSubtitle =>
      'Controls, avançar i retrocedir, botons del reproductor i previsualització';

  @override
  String get siloPasswordChangeTitle => 'Tria una contrasenya nova';

  @override
  String get siloPasswordChangeMessage =>
      'Aquest compte té una contrasenya temporal. Tria\'n una de nova per acabar d\'iniciar la sessió.';

  @override
  String get siloPasswordChangeNew => 'Contrasenya nova';

  @override
  String get siloPasswordChangeConfirm => 'Confirma la contrasenya nova';

  @override
  String get siloPasswordChangeSubmit => 'Canvia la contrasenya';

  @override
  String siloPasswordChangeTooShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Fes servir almenys $count caràcters',
      one: 'Fes servir almenys 1 caràcter',
    );
    return '$_temp0';
  }

  @override
  String get siloPasswordChangeTooLong => 'La contrasenya és massa llarga';

  @override
  String get siloPasswordChangeMismatch => 'Les contrasenyes no coincideixen';

  @override
  String get siloPasswordChangeSameAsTemporary =>
      'Tria una contrasenya diferent de la temporal';

  @override
  String get siloPasswordChangeFailed =>
      'No s\'ha pogut canviar la contrasenya. Torna-ho a provar.';

  @override
  String get siloPasswordChangeUnavailable =>
      'Aquest compte té una contrasenya temporal i aquest servidor no permet canviar-la aquí. Canvia-la a l\'aplicació web de Silo i torna a iniciar la sessió.';

  @override
  String get siloPasswordChangedSignInAgain =>
      'S\'ha canviat la contrasenya. Inicia la sessió amb la contrasenya nova.';

  @override
  String get siloServerRowSubtitle => 'Del teu servidor';

  @override
  String get playlistSortReleaseDate => 'Data d\'estrena';

  @override
  String get playlistSortCriticRating => 'Valoració de la crítica';

  @override
  String get playlistSortRuntime => 'Duració';

  @override
  String get playlistSortLastPlayed => 'Última reproducció';

  @override
  String get playlistSortPlayCount => 'Nombre de reproduccions';

  @override
  String get playlistSortRandom => 'Aleatori';

  @override
  String playlistFilterActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count actius',
      one: '1 actiu',
    );
    return '$_temp0';
  }

  @override
  String get playlistNoMatchingTracks =>
      'Cap pista coincideix amb els filtres actius';

  @override
  String get librarySortPlaylistOrder => 'Ordre de la llista de reproducció';

  @override
  String get librarySortDateAdded => 'Data d\'afegiment';

  @override
  String get librarySortDateEpisodeAdded => 'Data d\'afegiment de l\'episodi';

  @override
  String get librarySortParentalRating => 'Classificació per edats';

  @override
  String get librarySortMyRating => 'La meva valoració';

  @override
  String get librarySortAlbumArtist => 'Artista de l\'àlbum';

  @override
  String get librarySortAlbum => 'Àlbum';

  @override
  String get librarySortArtist => 'Artista';

  @override
  String get librarySortTrackNumber => 'Número de pista';

  @override
  String get librarySortGenre => 'Gènere';

  @override
  String get librarySortFoldersFirst => 'Primer les carpetes';

  @override
  String get librarySortLength => 'Durada';

  @override
  String get homeScreenBackdrop => 'Teló de fons de la pantalla d\'inici';

  @override
  String get homeScreenBackdropFullScreen => 'Pantalla completa';

  @override
  String get homeScreenBackdropCorner => 'Cantonada';

  @override
  String get homeScreenBackdropTop => 'A dalt';

  @override
  String get detailsScreenBackdrop => 'Teló de fons de la pantalla de detalls';

  @override
  String get shuffleBackdrops => 'Telons de fons en ordre aleatori';

  @override
  String get shuffleBackdropsDescription =>
      'Mostra els telons de fons en l\'ordre del servidor o en ordre aleatori';

  @override
  String get backdropDuration => 'Durada del teló de fons';

  @override
  String get detailsBackdropSize => 'Mida del teló de fons';

  @override
  String get detailsBackdropFullScreen => 'Pantalla completa';

  @override
  String get detailsBackdropFit => 'Ajustar';

  @override
  String get libraryBackdrops => 'Telons de fons de les biblioteques';

  @override
  String get playbackInfoChannel => 'Canal';

  @override
  String get playbackInfoProgram => 'Programa';

  @override
  String get playbackInfoWhy => 'Motiu';

  @override
  String get playbackInfoServerCompatibilityCheck =>
      'Comprovació de compatibilitat del servidor';

  @override
  String get playbackInfoBitrateUnavailable => 'Taxa de bits no disponible';

  @override
  String get playbackInfoQualityLimit => 'Límit de qualitat';

  @override
  String get playbackInfoFrameRate => 'Velocitat de fotogrames';

  @override
  String get playbackInfoDelivery => 'Lliurament';

  @override
  String get playbackInfoFile => 'Fitxer';

  @override
  String get playbackInfoTechnical => 'Informació tècnica';

  @override
  String get playbackInfoDevice => 'Dispositiu';

  @override
  String get playbackInfoAudioRoute => 'Sortida d\'àudio';

  @override
  String get playbackInfoSurround51 => '5.1 envoltant';

  @override
  String get playbackInfoSurround71 => '7.1 envoltant';

  @override
  String playbackInfoChannelCount(int count) {
    return '$count canals';
  }

  @override
  String get playbackInfoBurnedIn => 'Incrustats pel servidor';

  @override
  String playbackInfoOriginal(String value, String original) {
    return '$value (original $original)';
  }

  @override
  String playbackInfoConvertedFrom(String value, String source) {
    return '$value (convertit des de $source)';
  }

  @override
  String playbackInfoResolutionConverted(
    String name,
    String size,
    String source,
  ) {
    return '$name ($size, convertit des de $source)';
  }

  @override
  String get playbackInfoNoteDirectPlay =>
      'S\'està reproduint el fitxer original tal com és.';

  @override
  String get playbackInfoNoteDirectStream =>
      'El servidor està reempaquetant el fitxer sense convertir-lo.';

  @override
  String get playbackInfoNoteLiveRelay =>
      'El servidor retransmet el canal sense convertir-lo.';

  @override
  String playbackInfoFrameRateFrom(String rate, String source) {
    return '$rate fps ($source)';
  }

  @override
  String get playbackInfoRateSourceHeader => 'capçalera del flux';

  @override
  String get playbackInfoRateSourceMeasured => 'mesurada';

  @override
  String get playbackInfoRateSourceServer => 'servidor';

  @override
  String get playbackInfoServerFrameRate =>
      'Velocitat de fotogrames del servidor';

  @override
  String get playbackInfoScan => 'Escombratge';

  @override
  String get playbackInfoProgressive => 'Progressiu';

  @override
  String get playbackInfoInterlaced => 'Entrellaçat';

  @override
  String get playbackInfoRepeatedFields => 'Amb telecinema (camps repetits)';

  @override
  String get playbackInfoHdmiOutput => 'Sortida HDMI';

  @override
  String playbackInfoDisplayMode(String width, String height, String rate) {
    return '$width×$height @ $rate Hz';
  }

  @override
  String get playbackInfoRateCorrections => 'Correccions de freqüència';

  @override
  String get playbackInfoAudioOutput => 'Sortida';

  @override
  String playbackInfoPassthroughOf(String codec) {
    return 'Passthrough ($codec)';
  }

  @override
  String playbackInfoDecodedTo(String channels) {
    return 'Descodificat ($channels)';
  }

  @override
  String get playbackInfoNoteTranscodeVideo =>
      'El servidor està convertint el vídeo perquè aquest dispositiu el pugui reproduir.';

  @override
  String get playbackInfoNoteTranscodeAudio =>
      'El servidor està convertint l\'àudio perquè aquest dispositiu el pugui reproduir.';

  @override
  String get playbackInfoNoteTranscodeBoth =>
      'El servidor està convertint el vídeo i l\'àudio perquè aquest dispositiu els pugui reproduir.';

  @override
  String get playbackInfoNoteTranscodeUnknown =>
      'El servidor està convertint aquest fitxer perquè aquest dispositiu el pugui reproduir.';

  @override
  String get playbackInfoNoteTranscodeVideoBitrate =>
      'El servidor està convertint el vídeo per no superar el límit de transmissió.';

  @override
  String get playbackInfoNoteTranscodeAudioBitrate =>
      'El servidor està convertint l\'àudio per no superar el límit de transmissió.';

  @override
  String get playbackInfoNoteTranscodeBothBitrate =>
      'El servidor està convertint el vídeo i l\'àudio per no superar el límit de transmissió.';

  @override
  String get playbackInfoNoteTranscodeUnknownBitrate =>
      'El servidor està convertint aquest fitxer per no superar el límit de transmissió.';

  @override
  String get playbackInfoNoteOffline => 'S\'està reproduint una còpia baixada.';

  @override
  String get playbackInfoWhyForced =>
      'La transcodificació està forçada a la configuració';

  @override
  String get playbackInfoWhyBitrate =>
      'La taxa de bits supera el límit de transmissió';

  @override
  String get playbackInfoWhyContainer =>
      'Aquest dispositiu no pot reproduir aquest tipus de fitxer';

  @override
  String get playbackInfoWhyVideo =>
      'Aquest dispositiu no pot reproduir aquest format de vídeo';

  @override
  String get playbackInfoWhyHdr =>
      'Aquest dispositiu no pot mostrar aquest format HDR';

  @override
  String get playbackInfoWhyAudio =>
      'Aquest dispositiu no pot reproduir aquest format d\'àudio';

  @override
  String get playbackInfoWhySubtitles =>
      'Els subtítols s\'estan incrustant al vídeo';

  @override
  String get playbackInfoWhyOther =>
      'No s\'ha pogut reproduir el fitxer directament';

  @override
  String playbackInfoWhyBitrateLimit(String bitrate, String limit) {
    return '$bitrate supera el límit de transmissió de $limit';
  }

  @override
  String playbackInfoWhyContainerName(String container) {
    return 'Aquest dispositiu no pot obrir fitxers $container';
  }

  @override
  String playbackInfoWhyVideoCodec(String codec) {
    return 'Aquest dispositiu no pot reproduir vídeo $codec';
  }

  @override
  String playbackInfoWhyVideoProfileUnknown(String codec) {
    return 'El servidor no ha pogut verificar el perfil $codec d\'aquest flux.';
  }

  @override
  String playbackInfoWhyVideoProfile(String codec, String profile) {
    return 'Aquest dispositiu no pot reproduir vídeo $codec $profile';
  }

  @override
  String playbackInfoWhyVideoLevel(String codec, String level) {
    return 'Aquest dispositiu no pot reproduir vídeo $codec de nivell $level';
  }

  @override
  String playbackInfoWhyVideoBitDepth(int bits) {
    return 'Aquest dispositiu no pot reproduir vídeo de $bits bits';
  }

  @override
  String playbackInfoWhyVideoResolution(String resolution) {
    return 'Aquest dispositiu no pot reproduir vídeo $resolution';
  }

  @override
  String playbackInfoWhyVideoFrameRate(String fps) {
    return 'Aquest dispositiu no pot reproduir vídeo a $fps fps';
  }

  @override
  String get playbackInfoWhyInterlaced =>
      'Aquest dispositiu no pot reproduir vídeo entrellaçat';

  @override
  String get playbackInfoWhyAnamorphic =>
      'Aquest dispositiu no pot reproduir vídeo anamòrfic';

  @override
  String playbackInfoWhyHdrName(String range) {
    return 'Aquest dispositiu no pot mostrar $range';
  }

  @override
  String playbackInfoWhyAudioCodec(String format) {
    return 'Aquest dispositiu no pot reproduir àudio $format';
  }

  @override
  String playbackInfoWhyAudioProfile(String fullFormat) {
    return 'Aquest dispositiu no pot reproduir $fullFormat';
  }

  @override
  String playbackInfoWhyAudioChannels(String channels) {
    return 'Aquest dispositiu no pot reproduir àudio $channels';
  }

  @override
  String playbackInfoWhyAudioSampleRate(String rate) {
    return 'Aquest dispositiu no pot reproduir àudio a $rate kHz';
  }

  @override
  String playbackInfoWhyAudioBitDepth(int bits) {
    return 'Aquest dispositiu no pot reproduir àudio de $bits bits';
  }

  @override
  String get playbackInfoWhyAudioExternal =>
      'La pista d\'àudio és en un fitxer separat';

  @override
  String get playbackInfoWhySecondaryAudio =>
      'Aquest dispositiu només pot reproduir la primera pista d\'àudio';

  @override
  String playbackInfoWhySubtitleFormat(String format) {
    return 'Els subtítols $format s\'estan incrustant al vídeo';
  }

  @override
  String get playbackInfoDroppedFrames => 'Fotogrames perduts';

  @override
  String get playFromServer => 'Reprodueix des del servidor';

  @override
  String get settingsApplePlayerUi => 'Reproductor de vídeo';

  @override
  String get settingsApplePlayerUiStandard => 'Estàndard';

  @override
  String get settingsApplePlayerUiNative => 'Natiu d\'estil Apple';

  @override
  String get playerTransportPosition => 'Botons de reproducció';

  @override
  String get playerTransportPositionDescription =>
      'Mostra els botons de reproduir, saltar i desplaçar-se al mig del vídeo o acoblats a la barra inferior';

  @override
  String get playerTransportOnScreen => 'A la pantalla';

  @override
  String get playerTransportDocked => 'Acoblat';

  @override
  String get incompleteRecording => 'Incomplet';

  @override
  String incompleteRecordingMinutes(int recorded, int expected) {
    return '$recorded de $expected min';
  }

  @override
  String completeShowingScheduled(String dateTime) {
    return 'Emissió completa programada: $dateTime';
  }

  @override
  String completeCopyRecorded(String dateTime) {
    return 'Còpia completa enregistrada: $dateTime';
  }

  @override
  String get noCompleteShowingFound => 'No s\'ha trobat cap emissió completa';

  @override
  String get keepAsComplete => 'Mantén com a complet';

  @override
  String get keptAsComplete => 'Marcat com a complet';

  @override
  String get unableToKeepAsComplete => 'No s\'ha pogut marcar com a complet';

  @override
  String recordPromptTitle(String name) {
    return 'Enregistra $name';
  }

  @override
  String recordPromptStarted(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other:
          'Aquesta emissió ha començat fa $minutes minuts, així que l\'enregistrament no en tindrà l\'inici.',
      one: 'Aquesta emissió ha començat fa 1 minut, així que l\'enregistrament no en tindrà l\'inici.',
    );
    return '$_temp0';
  }

  @override
  String get recordPromptAlsoRecordLater =>
      'Vols enregistrar també l\'emissió futura per tenir un enregistrament complet?';

  @override
  String get recordPromptSearchLater =>
      'Vols enregistrar automàticament una emissió futura quan se\'n trobi una, per tenir un enregistrament complet?';

  @override
  String get recordPromptNow => 'Ara';

  @override
  String get recordPromptLater => 'Emissió futura';

  @override
  String recordPromptAired(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Ja s\'han emès $minutes min',
      one: 'Ja s\'ha emès 1 min',
    );
    return '$_temp0';
  }

  @override
  String get recordPromptUncertainMatch =>
      'Coincidència només pel títol i la descripció. Comprova que sigui el mateix programa.';

  @override
  String get recordPromptDescriptionsDiffer =>
      'Les descripcions són diferents; pot ser un altre programa.';

  @override
  String recordPromptSameEpisode(int season, int episode) {
    return 'Mateix episodi (T$season:E$episode)';
  }

  @override
  String get recordPromptAlreadyScheduled =>
      'Ja està programat per enregistrar';

  @override
  String get recordPromptTomorrow => 'Demà';

  @override
  String get recordNowOnly => 'Enregistra només ara';

  @override
  String recordNowAnd(String when) {
    return 'Enregistra ara i $when';
  }

  @override
  String get recordNowAndLater => 'Enregistra ara i l\'emissió futura';

  @override
  String recordOnlyLater(String when) {
    return 'Enregistra només $when';
  }

  @override
  String get recordLaterShowingOnly => 'Enregistra només l\'emissió futura';

  @override
  String get laterShowingOnlyRequested => 'S\'enregistrarà l\'emissió futura.';

  @override
  String get unableToRequestLaterShowingOnly =>
      'No s\'ha pogut sol·licitar l\'emissió futura, així que no s\'enregistrarà res.';

  @override
  String get laterShowingRequested =>
      'S\'ha començat a enregistrar. També s\'enregistrarà una emissió posterior.';

  @override
  String get unableToRequestLaterShowing =>
      'S\'ha començat a enregistrar, però no s\'ha pogut sol·licitar una emissió posterior.';

  @override
  String get siloCodeSignIn => 'Inicia la sessió amb un codi';

  @override
  String siloCodeSignInInstruction(String address) {
    return 'Escaneja el codi QR amb el telèfon o ves a $address en qualsevol dispositiu amb la sessió iniciada i introdueix aquest codi:';
  }

  @override
  String get siloCodeSignInInstructionNoLink =>
      'Introdueix aquest codi a Silo en un dispositiu on tinguis la sessió iniciada:';

  @override
  String get siloCodeSignInOpened =>
      'S\'ha trobat el codi. Aprova l\'inici de sessió a l\'altre dispositiu.';

  @override
  String get siloCodeSignInDenied => 'S\'ha rebutjat aquest inici de sessió.';

  @override
  String get siloCodeSignInNewCode => 'Obtén un codi nou';

  @override
  String get siloCodeSignInOff =>
      'L\'inici de sessió amb codi està desactivat en aquest servidor.';

  @override
  String get siloCodeSignInPasswordChangeRequired =>
      'Aquest compte té una contrasenya temporal. Inicia la sessió una vegada amb la contrasenya per substituir-la.';

  @override
  String get siloApproveSignIn => 'Aprova un inici de sessió';

  @override
  String get siloApproveSignInHint =>
      'Codi que es mostra a l\'altre dispositiu';

  @override
  String get siloApproveSignInApprove => 'Aprovar';

  @override
  String get siloApproveSignInDone =>
      'S\'ha aprovat. L\'altre dispositiu està iniciant la sessió.';

  @override
  String get siloApproveSignInNoRequest =>
      'No hi ha cap inici de sessió pendent amb aquest codi. Comprova\'l o obtén un codi nou a l\'altre dispositiu.';

  @override
  String get siloNativeOfferTitle => 'Vols connectar-te directament a Silo?';

  @override
  String siloNativeOfferMessage(String serverName, String address) {
    return 'Aquesta adreça és el servei compatible amb Jellyfin de $serverName. Moonfin es pot connectar directament a Silo a $address, amb les funcions pròpies de Silo.';
  }

  @override
  String get siloNativeOfferUse => 'Fes servir Silo';

  @override
  String get siloNativeOfferKeep => 'Mantén Jellyfin';

  @override
  String get siloAppUpdateRequired =>
      'Aquest servidor Silo necessita una versió més nova de Moonfin. Actualitza Moonfin per fer-lo servir.';

  @override
  String get siloServerUpdateRequired =>
      'Aquest servidor Silo és massa antic per a aquesta versió de Moonfin. Actualitza Silo per fer-lo servir.';

  @override
  String get siloTooManyAttempts =>
      'Massa intents. Torna-ho a provar més tard.';

  @override
  String siloTooManyAttemptsWait(String wait) {
    return 'Massa intents. Torna-ho a provar d\'aquí a $wait.';
  }

  @override
  String get siloServerBusy =>
      'El servidor està ocupat o encara s\'està iniciant. Torna-ho a provar més tard.';

  @override
  String siloServerBusyWait(String wait) {
    return 'El servidor està ocupat o encara s\'està iniciant. Torna-ho a provar d\'aquí a $wait.';
  }

  @override
  String siloWaitSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count segons',
      one: '1 segon',
    );
    return '$_temp0';
  }

  @override
  String siloWaitMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minuts',
      one: '1 minut',
    );
    return '$_temp0';
  }

  @override
  String get siloPlaybackUnavailable =>
      'La reproducció no està disponible en aquest servidor Silo.';

  @override
  String get siloPlaybackUpdateRequired =>
      'Aquest servidor Silo necessita una versió més nova de Moonfin per reproduir.';

  @override
  String get siloPlaybackEndedOnServer =>
      'S\'ha finalitzat la reproducció al servidor Silo.';

  @override
  String get siloPlaybackStoppedOnServer =>
      'S\'ha aturat la reproducció al servidor Silo.';

  @override
  String siloPinTitle(String name) {
    return 'PIN de $name';
  }

  @override
  String get siloPinHint => 'PIN';

  @override
  String get siloPinUnlock => 'Desbloqueja';

  @override
  String get siloPinRemember => 'Recorda el PIN en aquest dispositiu';

  @override
  String get siloPinWrong => 'Aquest PIN no és correcte.';

  @override
  String get siloPinLocked =>
      'Massa PIN incorrectes. Torna-ho a provar més tard.';

  @override
  String siloPinLockedWait(String wait) {
    return 'Massa PIN incorrectes. Torna-ho a provar d\'aquí a $wait.';
  }

  @override
  String get siloPinFailed =>
      'No s\'ha pogut comprovar el PIN. Torna-ho a provar.';

  @override
  String trailerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tràilers',
      one: '1 tràiler',
    );
    return '$_temp0';
  }

  @override
  String trailerNumber(int number) {
    return 'Tràiler $number';
  }

  @override
  String get subtitled => 'Subtitulat';

  @override
  String get rommAccount => 'Compte de RomM';

  @override
  String get rommAccountIntro =>
      'Enllaça el teu compte de RomM per jugar des de la teva biblioteca de RomM i conservar les partides desades a RomM.';

  @override
  String get rommLinkAccount => 'Enllaça el compte de RomM';

  @override
  String get rommLinkInstructions =>
      'Inicia la sessió a RomM i introdueix aquest codi per enllaçar el teu compte.';

  @override
  String rommLinkScanOrVisit(String url) {
    return 'Escaneja el codi QR amb el telèfon o ves a $url';
  }

  @override
  String get rommOpen => 'Obre RomM';

  @override
  String get rommWaitingForApproval =>
      'S\'està esperant que aprovis el codi a RomM...';

  @override
  String rommLinkedAs(String username) {
    return 'Enllaçat com a $username';
  }

  @override
  String get rommLinked => 'El teu compte de RomM està enllaçat.';

  @override
  String get rommUnlinkNote =>
      'En desenllaçar-lo, Moonfin deixa de fer servir la teva clau de RomM. La clau es manté a RomM fins que l\'eliminis dels testimonis de l\'API de RomM.';

  @override
  String get rommUnlink => 'Desenllaça';

  @override
  String get rommLinkExpired =>
      'El codi ha caducat abans de ser aprovat. Torna a enllaçar per obtenir-ne un de nou.';

  @override
  String get rommLinkDenied => 'S\'ha rebutjat l\'enllaç a RomM.';

  @override
  String get rommUnreachable =>
      'Moonfin no ha pogut connectar amb RomM. Torna-ho a provar d\'aquí a un moment.';

  @override
  String get rommNotAvailable =>
      'Aquest servidor no té cap biblioteca de RomM.';

  @override
  String get rommAccountLoadFailed =>
      'No s\'ha pogut carregar el teu compte de RomM.';

  @override
  String get reviews => 'Ressenyes';

  @override
  String get detailSectionReviews => 'Ressenyes';

  @override
  String spotlightReviewsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ressenyes',
      one: '1 ressenya',
    );
    return '$_temp0';
  }

  @override
  String get readOnTmdb => 'Llegeix-la a TMDB';

  @override
  String get addServerButtonSubtitle =>
      'Per adreça, o amb un compte de Plex o d\'Emby Connect';

  @override
  String get addServerChooseHow => 'Tria com et vols connectar.';

  @override
  String get addServerAddressChoice =>
      'Jellyfin, Emby o Silo a la teva xarxa o en línia';

  @override
  String get addServerPlexChoice =>
      'Fes servir el teu compte de Plex per trobar-ne els servidors';

  @override
  String get addServerAddressHelp =>
      'La mateixa adreça que obriries en un navegador, inclòs el port.';

  @override
  String get addServerDetectNote =>
      'Funciona amb Jellyfin, Emby i Silo. Una adreça de Plex obre l\'inici de sessió de Plex.';

  @override
  String addServerChecking(String address) {
    return 'S\'està comprovant $address';
  }

  @override
  String get addServerUnreachableDetail =>
      'Comprova l\'adreça i el port, i que el servidor estigui en funcionament.';

  @override
  String get addServerFound => 'S\'ha trobat el servidor';

  @override
  String get addServerFoundNote => 'Continua per triar qui inicia la sessió.';

  @override
  String get addServerUseDifferentAddress => 'Fes servir una altra adreça';

  @override
  String musicArtistCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count artistes',
      one: '1 artista',
    );
    return '$_temp0';
  }

  @override
  String musicSongCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cançons',
      one: '1 cançó',
    );
    return '$_temp0';
  }

  @override
  String musicPlaylistCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count llistes de reproducció',
      one: '1 llista de reproducció',
    );
    return '$_temp0';
  }

  @override
  String musicPlayCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count reproduccions',
      one: '1 reproducció',
    );
    return '$_temp0';
  }

  @override
  String get allArtists => 'Tots els artistes';

  @override
  String get libraryZToA => 'Z-A';

  @override
  String get musicSortYear => 'Any';

  @override
  String get musicFilter => 'Filtre';

  @override
  String get musicGenreFilterTitle => 'Filtra per gènere';

  @override
  String get openAlbum => 'Obre l\'àlbum';

  @override
  String get openPlaylist => 'Obre la llista de reproducció';

  @override
  String get allSongsAToZ => 'Totes les cançons de la A a la Z';

  @override
  String get musicMix => 'Mescla';

  @override
  String get musicMixEverything => 'Tot';

  @override
  String get musicMixEverythingSubtitle => '300 cançons a l\'atzar';

  @override
  String get mostPlayed => 'Més reproduïdes';

  @override
  String get musicMixMostPlayedSubtitle => 'El teu top 100';

  @override
  String get musicMixFreshArrivals => 'Novetats';

  @override
  String get musicMixFreshArrivalsSubtitle => 'Les 100 cançons més noves';

  @override
  String get musicMixRediscover => 'Redescobreix';

  @override
  String get musicMixRediscoverSubtitle =>
      'Preferides que fa temps que no escoltes';

  @override
  String get musicSortMostAlbums => 'Més àlbums';

  @override
  String bookSeriesPosition(int index, int total) {
    return 'Llibre $index de $total';
  }

  @override
  String bookFavoriteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count preferits',
      one: '1 preferit',
    );
    return '$_temp0';
  }

  @override
  String get bookSortZToA => 'Z-A';

  @override
  String get bookSortMostTitles => 'Més títols';

  @override
  String get bookSurpriseMe => 'Sorprèn-me';

  @override
  String get bookShuffleAudiobooks => 'Reprodueix un audiollibre a l\'atzar';

  @override
  String get bookStartReading => 'Comença a llegir';

  @override
  String get bookOtherBooks => 'Altres llibres';

  @override
  String get bookDiscoverSearchBooks => 'Cerca a Open Library';

  @override
  String get bookDiscoverSearchAudiobooks => 'Cerca a LibriVox';

  @override
  String get bookDiscoverFeatured => 'Destacat';

  @override
  String get bookReaderControlsAutoHide =>
      'Els controls s\'amaguen automàticament';

  @override
  String get bookReaderControlsStayVisible => 'Els controls es queden visibles';

  @override
  String get settingsLivePreview => 'Vista prèvia en directe';

  @override
  String get settingsHide => 'Amaga la configuració';

  @override
  String get settingsShow => 'Mostra la configuració';

  @override
  String settingsPreviewShowsOn(String screen) {
    return 'Es mostra a la vista prèvia de $screen';
  }

  @override
  String get settingsPreviewNotShown => 'No es mostra a la vista prèvia';

  @override
  String settingsPreviewAudioRowsOffInHomeRows(String group, String disabled) {
    return 'Els àlbums, els artistes i les llistes de reproducció d\'àudio estan tots desactivats. Per mostrar-ne algun, ves a «Files», obre $group a $disabled i activa\'l.';
  }

  @override
  String settingsPreviewAudioRowsOffInHomeRowsSwitchOff(
    String setting,
    String group,
    String disabled,
  ) {
    return 'Per veure els àlbums, els artistes o les llistes de reproducció d\'àudio a l\'inici, primer activa $setting. Després ves a «Files», obre $group a $disabled i activa\'n algun.';
  }

  @override
  String settingsPreviewCollectionsOffInHomeRows(
    String group,
    String disabled,
  ) {
    return 'La fila Col·leccions està desactivada. Per mostrar-la, ves a «Files», obre $group a $disabled i activa-la.';
  }

  @override
  String settingsPreviewCollectionsOffInHomeRowsSwitchOff(
    String setting,
    String group,
    String disabled,
  ) {
    return 'Per veure la fila Col·leccions a l\'inici, primer activa $setting. Després ves a «Files», obre $group a $disabled i activa-la.';
  }

  @override
  String get settingsPreviewRowsOffInKidsMode =>
      'El mode infantil manté aquestes files fora de la pantalla d\'inici, així que aquesta configuració no la canvia.';

  @override
  String settingsPreviewNeedsRowInRows(String disabled) {
    return 'Activa una fila a «Files», a $disabled';
  }

  @override
  String settingsPreviewNeedsSwitchAndRow(String setting) {
    return 'Activa $setting i després activa una fila a «Files»';
  }

  @override
  String get settingsPreviewKeptOffByKidsMode =>
      'El mode infantil ho manté fora de la pantalla d\'inici';

  @override
  String get settingsPreviewAudioRowsEmpty =>
      'No hi ha música per mostrar, així que la pantalla d\'inici omet aquestes files.';

  @override
  String get settingsPreviewRowsEmpty =>
      'No hi ha res per mostrar en aquestes files, així que la pantalla d\'inici les omet.';

  @override
  String get settingsPreviewCollectionsEmpty =>
      'No hi ha col·leccions per mostrar, així que la pantalla d\'inici omet aquesta fila.';

  @override
  String get settingsPreviewShowEpisodesNote =>
      'Això només canvia les files de les col·leccions individuals afegides a «Files». La fila Col·leccions no canvia.';

  @override
  String get settingsPreviewSaved => 'Desat';

  @override
  String get smartSearch => 'Cerca intel·ligent';

  @override
  String smartSearchOnSeerr(String seerr) {
    return 'Cerca intel·ligent a $seerr';
  }

  @override
  String get calendar => 'Calendari';

  @override
  String get showCalendarButton => 'Mostra el botó del calendari';

  @override
  String get showCalendarButtonSubtitle =>
      'Mostra el calendari de properes estrenes d\'episodis i pel·lícules a la barra de navegació';

  @override
  String get calendarFullCalendar => 'Calendari complet';

  @override
  String get calendarUpcoming => 'Properament';

  @override
  String get calendarRecentlyAired => 'Emès recentment';

  @override
  String get calendarRemindMe => 'Recorda-m\'ho';

  @override
  String get calendarReminderSet => 'Recordatori definit';

  @override
  String get calendarReminderFailed => 'No s\'ha pogut desar el recordatori';

  @override
  String get calendarReadyToWatch => 'Llest per veure';

  @override
  String get calendarComingUpThisWeek => 'Properament aquesta setmana';

  @override
  String get calendarNothingUpcoming => 'No hi ha res previst';

  @override
  String get calendarNothingRecent => 'No s\'ha emès res recentment';

  @override
  String get calendarEmptyDay => 'No hi ha res aquest dia';

  @override
  String get calendarStartsIn => 'Comença d\'aquí a';

  @override
  String get calendarUnitDays => 'dies';

  @override
  String get calendarUnitHours => 'h';

  @override
  String get calendarUnitMinutes => 'min';

  @override
  String calendarDayAtTime(String day, String time) {
    return '$day a les $time';
  }

  @override
  String get calendarAllDay => 'Tot el dia';

  @override
  String get calendarBadgeSeriesPremiere => 'Estrena de la sèrie';

  @override
  String get calendarBadgeSeasonPremiere => 'Temporada nova';

  @override
  String get calendarBadgeSeasonFinale => 'Final de temporada';

  @override
  String get calendarBadgeMidseasonFinale => 'Final de mitja temporada';

  @override
  String get calendarBadgeSeriesFinale => 'Final de la sèrie';

  @override
  String get calendarBadgeNew => 'NOU';

  @override
  String get calendarStatusInLibrary => 'A la biblioteca';

  @override
  String get calendarNotMonitored => 'No monitorat';

  @override
  String get calendarMovieDetails => 'Detalls de la pel·lícula';

  @override
  String get calendarProblemAdminsOnly =>
      'En aquest servidor, el calendari només és per als administradors.';

  @override
  String get calendarProblemNeedsSeerr =>
      'Cal que un administrador iniciï la sessió a Seerr a Moonfin perquè es pugui carregar el calendari.';

  @override
  String get calendarProblemNotConfigured =>
      'Encara no hi ha cap servidor de Sonarr o Radarr enllaçat.';

  @override
  String get calendarProblemFailed => 'No s\'ha pogut carregar el calendari.';

  @override
  String get calendarSettingsSubtitle =>
      'Estil, filtres i accions del calendari';

  @override
  String get calendarSettingsView => 'Veure';

  @override
  String get calendarSettingsStyle => 'Estil del calendari';

  @override
  String get calendarSettingsStyleDescription =>
      'Què obre el botó del calendari. En tots dos casos, el mes complet és a un botó de distància.';

  @override
  String get calendarSettingsStyleAgenda => 'Agenda';

  @override
  String get calendarSettingsStyleCountdown => 'Compte enrere';

  @override
  String get calendarSettingsWeekStart => 'La setmana comença';

  @override
  String get calendarSettingsWhatShows => 'Què es mostra';

  @override
  String get calendarSettingsScope => 'Mostra';

  @override
  String get calendarSettingsScopeDescription =>
      '«Les meves sèries» mostra les sèries que has marcat com a preferides o que has començat a veure';

  @override
  String get calendarSettingsScopeEverything => 'Tot';

  @override
  String get calendarSettingsScopeMyShows => 'Les meves sèries';

  @override
  String get calendarSettingsUnmonitored => 'Inclou els no monitorats';

  @override
  String get calendarSettingsUnmonitoredSubtitle =>
      'Mostra també els episodis i les pel·lícules que Sonarr i Radarr no tenen configurats per baixar';

  @override
  String get calendarSettingsSpecials => 'Especials';

  @override
  String get calendarSettingsSpecialsSubtitle =>
      'Episodis de la temporada 0, com ara extres i especials de festes';

  @override
  String get calendarSettingsBadges => 'Etiquetes d\'estrena i de final';

  @override
  String get calendarSettingsBadgesSubtitle =>
      'Marca les estrenes, els finals i les temporades noves';

  @override
  String get calendarSettingsColorBy => 'Color segons';

  @override
  String get calendarSettingsColorByDescription =>
      '«Tipus» distingeix els episodis de les pel·lícules. «Estat» mostra què hi ha a la biblioteca, què arriba aviat o què falta.';

  @override
  String get calendarSettingsColorByType => 'Tipus';

  @override
  String get calendarSettingsImageType => 'Imatge de la targeta';

  @override
  String get calendarSettingsImageTypeDescription =>
      'La il·lustració de les files de compte enrere';

  @override
  String get calendarSettingsSpoilerSafe => 'Sense espòilers';

  @override
  String get calendarSettingsSpoilerSafeSubtitle =>
      'Amaga els títols i les imatges dels episodis de les sèries que no tens al dia';

  @override
  String get calendarSettingsActions => 'Accions';

  @override
  String get calendarSettingsSelectAction => 'En seleccionar un element';

  @override
  String get calendarSettingsSelectActionDescription =>
      'Què fa OK o un toc en un element que ja és a la biblioteca';

  @override
  String get calendarSettingsSelectDetails => 'Obre els detalls';

  @override
  String get calendarSettingsSelectPlay => 'Reprodueix si és a la biblioteca';

  @override
  String get calendarSettingsRequestButton => 'Botó de sol·licitud';

  @override
  String get calendarSettingsRequestButtonSubtitle =>
      'Mostra el botó de sol·licitud de Seerr a les pel·lícules i temporades que falten';

  @override
  String get calendarSettingsReminders => 'Recordatoris';

  @override
  String get calendarSettingsRemindersSubtitle =>
      'Mostra «Recorda-m\'ho», que envia una notificació quan un títol arriba a la biblioteca';

  @override
  String get calendarRowSeeAll => 'Targeta «Veure-ho tot»';

  @override
  String get calendarRowSeeAllSubtitle =>
      'Acaba les files de properes estrenes amb una targeta que obre el calendari';

  @override
  String get showNextAirDate => 'Data de la propera emissió al final';

  @override
  String get showNextAirDateSubtitle =>
      'Quan el següent episodi encara no és a la biblioteca, la targeta de final d\'episodi indica quan s\'emet';

  @override
  String get afterHoursTitle => 'After Hours';

  @override
  String get afterHoursUnlocked => 'S\'ha desbloquejat After Hours';

  @override
  String afterHoursPressesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pulsacions més',
      one: '1 pulsació més',
    );
    return '$_temp0';
  }

  @override
  String afterHoursTapsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tocs més',
      one: '1 toc més',
    );
    return '$_temp0';
  }

  @override
  String get afterHoursPlay => 'Reprodueix';

  @override
  String get afterHoursLeaderboards => 'Classificacions';

  @override
  String get afterHoursTop3 => 'Top 3';

  @override
  String afterHoursScoresFrom(String server) {
    return 'Puntuacions de $server';
  }

  @override
  String get afterHoursScoresOnDevice => 'Puntuacions d\'aquest dispositiu';

  @override
  String get afterHoursGameOver => 'Fi de la partida';

  @override
  String afterHoursNewRank(int rank) {
    return 'Nou #$rank a la classificació';
  }

  @override
  String get afterHoursPlayAgain => 'Torna a jugar';

  @override
  String get afterHoursBackToArcade => 'Torna a la sala de jocs';

  @override
  String get afterHoursArcade => 'Sala de jocs';

  @override
  String get afterHoursLandscapeNote => 'Gira a horitzontal mentre jugues';

  @override
  String get afterHoursTouch => 'Tàctil';

  @override
  String get afterHoursNewTag => 'NOU';

  @override
  String get afterHoursNoScores => 'Encara no hi ha puntuacions';

  @override
  String get afterHoursPerfect => 'PERFECTE';

  @override
  String get afterHoursBoxSet => 'ESTOIG';

  @override
  String get afterHoursBufferRun => 'Buffer Run';

  @override
  String get afterHoursBufferRunGenre =>
      'Corredor infinit amb inversió de gravetat';

  @override
  String get afterHoursBufferRunPitch =>
      'El corredor de la pantalla de càrrega per fi té on anar. El doble salt i la inversió de gravetat el porten al sostre.';

  @override
  String get afterHoursBufferRunRemote =>
      'OK salta; torna-hi a l\'aire per canviar de costat. Avall per esmunyir-te. Al sostre, Amunt i Avall s\'inverteixen.';

  @override
  String get afterHoursBufferRunTouch =>
      'Toca per saltar i torna a tocar a l\'aire per invertir la gravetat. Fes lliscar el dit cap al costat per on corres per esmunyir-te.';

  @override
  String get afterHoursFastForward => 'Fast Forward';

  @override
  String get afterHoursFastForwardGenre => 'Corredor de tres carrils';

  @override
  String get afterHoursFastForwardPitch =>
      'Un esprint per tres passadissos del vestíbul. Salta per sobre de les coses baixes i recorda que els carretons de crispetes no s\'aparten per ningú.';

  @override
  String get afterHoursFastForwardRemote =>
      'Amunt i Avall canvien de carril. OK salta.';

  @override
  String get afterHoursFastForwardTouch =>
      'Fes lliscar el dit amunt o avall per canviar de carril. Toca per saltar.';

  @override
  String get afterHoursCableCrawl => 'Cable Crawl';

  @override
  String get afterHoursCableCrawlGenre => 'Serp en quadrícula';

  @override
  String get afterHoursCableCrawlPitch =>
      'Guia un cable HDMI per darrere del moble de la tele i connecta\'l al senyal. Cada barra el fa més llarg.';

  @override
  String get afterHoursCableCrawlRemote =>
      'Les fletxes giren. El cable no s\'atura mai.';

  @override
  String get afterHoursCableCrawlTouch => 'Fes lliscar el dit per girar.';

  @override
  String get afterHoursCaseStack => 'Case Stack';

  @override
  String get afterHoursCaseStackGenre => 'Apilador d\'un sol botó';

  @override
  String get afterHoursCaseStackPitch =>
      'Construeix una torre de capses de Blu-ray fins a l\'alçada de la prestatgeria, cadascuna amb un títol de la teva biblioteca. El que sobresurt es retalla, així que encerta-les de ple.';

  @override
  String get afterHoursCaseStackRemote => 'OK deixa caure la capsa.';

  @override
  String get afterHoursCaseStackTouch => 'Toca on sigui per deixar caure.';

  @override
  String get afterHoursPixelPurge => 'Pixel Purge';

  @override
  String get afterHoursPixelPurgeGenre => 'Trencamaons';

  @override
  String get afterHoursPixelPurgePitch =>
      'Una codificació dolenta ha deixat la imatge plena d\'artefactes de blocs, i baixen una mica cada segon. Fes rebotar el botó de reproducció a la barra de progrés per eliminar-los abans que hi arribin.';

  @override
  String get afterHoursPixelPurgeRemote =>
      'Esquerra i Dreta mouen la barra. La bola surt sola.';

  @override
  String get afterHoursPixelPurgeTouch => 'Arrossega per moure la barra.';

  @override
  String get afterHoursHowToPlay => 'Com s\'hi juga';

  @override
  String get afterHoursStart => 'Inici';

  @override
  String get afterHoursBackToGame => 'Torna al joc';

  @override
  String get afterHoursEnemies => 'Enemics';

  @override
  String get afterHoursObstacles => 'Obstacles';

  @override
  String get afterHoursPowerups => 'Potenciadors';

  @override
  String get afterHoursCastShieldLine => 'Un escut que aguanta un cop.';

  @override
  String get afterHoursCastPointsLine => '25 punts cadascuna.';

  @override
  String get afterHoursCastLagBat => 'Ratpenat del retard';

  @override
  String get afterHoursCastLagBatLine =>
      'Baixa en picat a l\'altura del cap. Esmuny-te per sota.';

  @override
  String get afterHoursCastGremlin => 'Follet d\'estàtica';

  @override
  String get afterHoursCastGremlinLine =>
      'Salta per terra o pel sostre cap a tu. Salta\'l.';

  @override
  String get afterHoursCastCable => 'Rotlle de cable';

  @override
  String get afterHoursCastCableLine => 'Baix, a terra o al sostre. Salta\'l.';

  @override
  String get afterHoursCastBanner => 'Cartell carregant';

  @override
  String get afterHoursCastBannerLine =>
      'Esmuny-te sota el cartell. El pal és una paret a l\'altra banda.';

  @override
  String get afterHoursCastSkipIntro => 'Salta la introducció';

  @override
  String get afterHoursCastSkipIntroLine =>
      'Tres segons d\'embranzida que ho destrossen tot.';

  @override
  String get afterHoursCastPopcorn => 'Crispetes';

  @override
  String get afterHoursCastRollingReel => 'Bobina solta';

  @override
  String get afterHoursCastRollingReelLine =>
      'Roda pel teu carril més de pressa del que corres. Salta-la.';

  @override
  String get afterHoursCastUsher => 'Acomodador';

  @override
  String get afterHoursCastUsherLine =>
      'Camina cap a tu i canvia de carril un cop.';

  @override
  String get afterHoursCastVelvetRope => 'Cordó de vellut';

  @override
  String get afterHoursCastVelvetRopeLine =>
      'Baix. Salta\'l o canvia de carril.';

  @override
  String get afterHoursCastPopcornCart => 'Carretó de crispetes';

  @override
  String get afterHoursCastPopcornCartLine =>
      'Massa alt per saltar-lo. Canvia de carril.';

  @override
  String get afterHoursCastFrontRowPass => 'Passi de primera fila';

  @override
  String get afterHoursCastMagnet => 'Imant';

  @override
  String get afterHoursCastMagnetLine =>
      'Atrau les entrades de tots els carrils durant vuit segons.';

  @override
  String get afterHoursCastTicket => 'Entrada';

  @override
  String get afterHoursCastBug => 'Insecte d\'interferències';

  @override
  String get afterHoursCastBugLine => 'Va voltant a l\'atzar.';

  @override
  String get afterHoursCastTangle => 'Embolic';

  @override
  String get afterHoursCastTangleLine => 'Persegueix lentament el teu endoll.';

  @override
  String get afterHoursCastStatic => 'Estàtic';

  @override
  String get afterHoursCastStaticLine =>
      'Una cel·la morta. N\'apareix una cada tres senyals.';

  @override
  String get afterHoursCastBrick => 'Transformador';

  @override
  String get afterHoursCastBrickLine => 'Un bloc de 2 per 2 cada cinc senyals.';

  @override
  String get afterHoursCastGhost => 'Fantasma';

  @override
  String get afterHoursCastGhostLine =>
      'Cinc segons travessant-ho tot menys la vora.';

  @override
  String get afterHoursCastSnip => 'Tisorada';

  @override
  String get afterHoursCastSnipLine =>
      'Talla el cable per la meitat per obtenir punts extra.';

  @override
  String get afterHoursCastSignal => 'Senyal';

  @override
  String get afterHoursCastSignalLine => 'Punts i dos segments més.';

  @override
  String get afterHoursCastShelfCat => 'Gat de la prestatgeria';

  @override
  String get afterHoursCastShelfCatLine =>
      'Colpeja una capsa quan arriba i fa que llisqui més de pressa.';

  @override
  String get afterHoursCastBluCase => 'Capsa de Blu-ray';

  @override
  String get afterHoursCastBluCaseLine =>
      'Un títol de la teva biblioteca. El que sobresurt es retalla.';

  @override
  String get afterHoursCastSteelbook => 'Steelbook';

  @override
  String get afterHoursCastSteelbookLine =>
      'Una de cada deu capses. Llisca molt més de pressa.';

  @override
  String get afterHoursCastPerfect => 'Caiguda perfecta';

  @override
  String get afterHoursCastPerfectLine =>
      'Encerta-la de ple i la pila s\'eixampla una mica.';

  @override
  String get afterHoursCastBoxSet => 'Estoig';

  @override
  String get afterHoursCastBoxSetLine =>
      'Tres caigudes perfectes seguides l\'eixamplen molt més.';

  @override
  String get afterHoursCastDeadPixel => 'Píxel mort';

  @override
  String get afterHoursCastDeadPixelLine =>
      'Cau dels blocs eliminats. Si l\'atrapes, la barra s\'escurça.';

  @override
  String get afterHoursCastMacroblock => 'Macrobloc';

  @override
  String get afterHoursCastMacroblockLine => 'Un cop l\'elimina.';

  @override
  String get afterHoursCastKeyframe => 'Fotograma clau';

  @override
  String get afterHoursCastKeyframeLine =>
      'Aguanta tres cops i deixa anar un potenciador.';

  @override
  String get afterHoursCastHdrLine =>
      'Una barra de progrés el doble d\'ampla durant vuit segons.';

  @override
  String get afterHoursCastBufferNet => 'Búfer';

  @override
  String get afterHoursCastBufferNetLine =>
      'Una xarxa sota la barra que salva una errada.';

  @override
  String get afterHoursBufferRunCardTouch =>
      'Toca per saltar; torna-hi a l\'aire per canviar de costat. Fes lliscar el dit cap al teu costat per esmunyir-te.';

  @override
  String get afterHoursPixelPurgeCardRemote =>
      'Esquerra i Dreta mouen la barra.';

  @override
  String get remoteMediaNotificationTitle =>
      'Notificació de reproducció remota';

  @override
  String get remoteMediaNotificationSubtitle =>
      'Mostra els controls multimèdia del sistema quan miris contingut en un altre dispositiu';

  @override
  String get remoteActivityWatching => 'S\'està mirant a Moonfin';

  @override
  String get remoteActivityListening => 'S\'està escoltant a Moonfin';

  @override
  String get clickpadSeeking => 'Permet desplaçar-se pel vídeo amb el clickpad';

  @override
  String get clickpadSeekingDescription =>
      'Quan l\'esquerra, la dreta i els lliscaments al panell tàctil poden desplaçar-se pel vídeo. Si no, el primer clic o lliscament mostra els controls.';

  @override
  String get clickpadSeekingControlsVisible => 'Quan es mostren els controls';

  @override
  String get clickpadSeekingPausedOnly => 'Només en pausa';

  @override
  String get topNavbarStyle => 'Estil de la barra superior';

  @override
  String get topNavbarStyleClassic => 'Clàssic';

  @override
  String get topNavbarStyleTabline => 'Tabline';

  @override
  String get topNavbarStyleAtlas => 'Atlas';

  @override
  String get topNavbarStyleClassicHint => 'La barra estàndard';

  @override
  String get topNavbarStyleTablineHint =>
      'Pestanyes de text amb un subratllat, sense píndola';

  @override
  String get topNavbarStyleAtlasHint =>
      'Les pestanyes obren un panell amb dreceres i il·lustracions';

  @override
  String get sidebarStyle => 'Estil de la barra lateral';

  @override
  String get sidebarStyleClassic => 'Clàssic';

  @override
  String get sidebarStyleReel => 'Bobina';

  @override
  String get sidebarStyleMosaic => 'Mosaic';

  @override
  String get sidebarStyleClassicHint => 'La barra lateral estàndard';

  @override
  String get sidebarStyleReelHint => 'Una roda que gira entre les destinacions';

  @override
  String get sidebarStyleMosaicHint =>
      'Un panell de requadres amb il·lustracions de les biblioteques';

  @override
  String navContinueIn(String section) {
    return 'Continua a $section';
  }

  @override
  String navFeatured(String title) {
    return 'Destacat: $title';
  }

  @override
  String get navOpenMenu => 'Obre el menú';

  @override
  String get navReelSwipeHint =>
      'Llisca per fer-la girar i toca el centre per anar-hi';

  @override
  String siloSectionBecauseYouEnjoy(String genres) {
    return 'Perquè t\'agraden $genres';
  }

  @override
  String get siloSectionBecauseYouWatched => 'Perquè vas veure';

  @override
  String siloSectionBecauseYouWatchedTitle(String title) {
    return 'Perquè vas veure $title';
  }

  @override
  String get siloSectionForYou => 'Per a tu';

  @override
  String get siloSectionHiddenGems => 'Joies amagades';

  @override
  String get siloSectionHighlyRatedInLibrary =>
      'Molt ben valorat a la teva biblioteca';

  @override
  String get siloSectionNextInYourSeries => 'El següent de les teves sèries';

  @override
  String get siloSectionPickedFromYourHistory => 'Triat del teu historial';

  @override
  String get siloSectionPopularOnServer => 'Popular en aquest servidor';

  @override
  String get siloSectionProfilesLikeYouEnjoyed =>
      'Han agradat a perfils com el teu';

  @override
  String get siloSectionRandomPicks => 'Seleccions aleatòries';

  @override
  String get siloSectionRecentlyAddedAudiobooks =>
      'Audiollibres afegits recentment';

  @override
  String get siloSectionRecentlyAddedEbooks =>
      'Llibres electrònics afegits recentment';

  @override
  String siloSectionRecentlyAddedIn(String library) {
    return 'Afegit recentment a $library';
  }

  @override
  String get siloSectionRecentlyAddedManga => 'Manga afegit recentment';

  @override
  String get siloSectionRecentlyAddedMovies =>
      'Pel·lícules afegides recentment';

  @override
  String get siloSectionRecentlyAddedTv => 'TV afegida recentment';

  @override
  String get siloSectionRecentlyReleasedAudiobooks =>
      'Audiollibres publicats recentment';

  @override
  String get siloSectionRecentlyReleasedEbooks =>
      'Llibres electrònics publicats recentment';

  @override
  String siloSectionRecentlyReleasedEpisodesIn(String library) {
    return 'Episodis publicats recentment a $library';
  }

  @override
  String siloSectionRecentlyReleasedIn(String library) {
    return 'Publicat recentment a $library';
  }

  @override
  String get siloSectionRecentlyReleasedManga => 'Manga publicat recentment';

  @override
  String get siloSectionRecentlyReleasedMovies =>
      'Pel·lícules publicades recentment';

  @override
  String get siloSectionRecommendedForYou => 'Recomanat per a tu';

  @override
  String get siloSectionReturningShows => 'Sèries en emissió';

  @override
  String get siloSectionSeasonalChristmasClassics => 'Clàssics de Nadal';

  @override
  String get siloSectionSeasonalChristmasComedies => 'Comèdies de Nadal';

  @override
  String get siloSectionSeasonalChristmasFamily => 'Nadal en família';

  @override
  String get siloSectionSeasonalChristmasFavorites => 'Preferits de Nadal';

  @override
  String get siloSectionSeasonalChristmasHallmark => 'Nadal de Hallmark';

  @override
  String get siloSectionSeasonalChristmasRomcoms =>
      'Comèdies romàntiques de Nadal';

  @override
  String get siloSectionSeasonalEasterFaith => 'Històries de Pasqua';

  @override
  String get siloSectionSeasonalEasterFamily => 'Pel·lícules de Pasqua';

  @override
  String get siloSectionSeasonalFamilyMovieNightFavorites =>
      'Preferits de la família';

  @override
  String get siloSectionSeasonalFamilyMovieNight => 'Nit de cinema en família';

  @override
  String get siloSectionSeasonalHalloweenAnimated => 'Halloween animat';

  @override
  String get siloSectionSeasonalHalloweenFamily => 'Halloween en família';

  @override
  String get siloSectionSeasonalHalloweenFavorites => 'Preferits de Halloween';

  @override
  String get siloSectionSeasonalHalloweenHorror => 'Terror de Halloween';

  @override
  String get siloSectionSeasonalHalloweenTv => 'TV de Halloween';

  @override
  String get siloSectionSeasonalNewYearFavorites => 'Pel·lícules de Cap d\'Any';

  @override
  String get siloSectionSeasonalSaturdayMorningCartoons =>
      'Dibuixos animats de dissabte al matí';

  @override
  String get siloSectionSeasonalSaturdayMorningModern =>
      'Preferits de dissabte al matí';

  @override
  String get siloSectionSeasonalSaturdayMorningNineties =>
      'Matins de dissabte dels anys 90';

  @override
  String get siloSectionSeasonalStPatricksIrishFilm => 'Cinema irlandès';

  @override
  String get siloSectionSeasonalStPatricksIrishTv => 'TV irlandesa';

  @override
  String get siloSectionSeasonalSummerBlockbusters =>
      'Èxits de taquilla d\'estiu';

  @override
  String get siloSectionSeasonalSummerClassicSummer =>
      'Pel·lícules clàssiques d\'estiu';

  @override
  String get siloSectionSeasonalSummerNostalgia => 'Nostàlgia d\'estiu';

  @override
  String get siloSectionSeasonalThanksgivingFavorites =>
      'Pel·lícules d\'Acció de Gràcies';

  @override
  String get siloSectionSeasonalThanksgivingFeelGood =>
      'Preferits que et fan sentir bé';

  @override
  String get siloSectionSeasonalValentinesFavorites =>
      'Preferits de Sant Valentí';

  @override
  String get siloSectionSeasonalValentinesLoveStories =>
      'Històries d\'amor clàssiques';

  @override
  String get siloSectionSeasonalValentinesRomanticDramas => 'Drames romàntics';

  @override
  String get siloSectionSeasonalValentinesRomcoms =>
      'Comèdies romàntiques de Sant Valentí';

  @override
  String get siloSectionSeasonalPicks => 'Seleccions de temporada';

  @override
  String siloSectionTopGenre(String genre) {
    return 'El millor de $genre';
  }

  @override
  String get siloSectionTopPicksToday => 'Millors recomanacions d\'avui';

  @override
  String get siloSectionTopRated => 'Els més valorats';

  @override
  String get siloSectionTopRatedMovies => 'Pel·lícules més valorades';

  @override
  String get siloSectionTopRatedTv => 'Sèries més valorades';

  @override
  String get siloSectionTrendingOnServer => 'Tendències al servidor';

  @override
  String get siloSectionTrendingThisWeek => 'Tendències d\'aquesta setmana';

  @override
  String get recordingsScopeMine => 'Els meus';

  @override
  String get recordingsScopeEveryone => 'Tothom';

  @override
  String get myRecordings => 'Els meus enregistraments';

  @override
  String get myRecordingsEmpty =>
      'Els enregistraments que programis es mostraran aquí.';

  @override
  String get addToMyRecordings => 'Afegeix als meus enregistraments';

  @override
  String get addedToMyRecordings => 'S\'ha afegit als meus enregistraments';

  @override
  String get addSeriesToMyRecordings =>
      'Afegeix la sèrie als meus enregistraments';

  @override
  String ownerRecordingOne(String name) {
    return '$name ho està enregistrant';
  }

  @override
  String ownerRecordingTwo(String first, String second) {
    return '$first i $second ho estan enregistrant';
  }

  @override
  String ownerRecordingMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count altres usuaris ho estan enregistrant',
    );
    return '$_temp0';
  }

  @override
  String ownerWaitingOne(String name) {
    return '$name també ho està esperant';
  }

  @override
  String ownerWaitingTwo(String first, String second) {
    return '$first i $second també ho estan esperant';
  }

  @override
  String ownerWaitingMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count altres usuaris també ho estan esperant',
    );
    return '$_temp0';
  }

  @override
  String sharedCancelOne(String name) {
    return '$name també té això a «Els meus enregistraments». Si ho cancel·les, s\'aturarà per a tothom.';
  }

  @override
  String sharedCancelTwo(String first, String second) {
    return '$first i $second també tenen això a «Els meus enregistraments». Si ho cancel·les, s\'aturarà per a tothom.';
  }

  @override
  String sharedCancelMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count usuaris més també tenen això a «Els meus enregistraments». Si ho cancel·les, s\'aturarà per a tothom.',
    );
    return '$_temp0';
  }

  @override
  String sharedDeleteOne(String name) {
    return '$name també té això a «Els meus enregistraments». Si ho suprimeixes, s\'eliminarà per a tothom.';
  }

  @override
  String sharedDeleteTwo(String first, String second) {
    return '$first i $second també tenen això a «Els meus enregistraments». Si ho suprimeixes, s\'eliminarà per a tothom.';
  }

  @override
  String sharedDeleteMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count usuaris més també tenen això a «Els meus enregistraments». Si ho suprimeixes, s\'eliminarà per a tothom.',
    );
    return '$_temp0';
  }

  @override
  String get sharedKeep => 'Mantenir';

  @override
  String get sharedCancelForEveryone => 'Cancel·la per a tothom';

  @override
  String get sharedDeleteForEveryone => 'Suprimeix per a tothom';

  @override
  String get sharedSeriesChange =>
      'Altres usuaris també enregistren aquesta sèrie. Els canvis s\'aplicaran a tothom.';

  @override
  String get sharedKeepAsIs => 'Deixa-ho tal com està';

  @override
  String get sharedChangeForEveryone => 'Canvia per a tothom';

  @override
  String get showOriginalTitle => 'Mostra el títol original';

  @override
  String get showOriginalTitleDetailsDescription =>
      'Mostra el títol original a les pàgines de detalls quan és diferent del títol localitzat';

  @override
  String get showOriginalTitleLibraryDescription =>
      'Mostra el títol original als elements de la biblioteca quan és diferent del títol localitzat';

  @override
  String get originalTitleModeOff => 'Desactivat';

  @override
  String get originalTitleModeReplace => 'Mostra el títol original';

  @override
  String get originalTitleModeSubtitle => 'Mostra com a subtítol';

  @override
  String get originalTitleModeParentheses => 'Mostra entre parèntesis';

  @override
  String get readerLayoutSingle => 'Pàgina única';

  @override
  String get readerLayoutTwoPage => 'Doble pàgina';

  @override
  String get readerLayoutVertical => 'Vertical';

  @override
  String get readerRightToLeft => 'De dreta a esquerra (manga)';

  @override
  String get readerLeftToRight => 'D\'esquerra a dreta';

  @override
  String get readerThumbnails => 'Miniatures';

  @override
  String get readerHighlight => 'Subratlla';

  @override
  String get readerHighlightSaved => 'S\'ha desat el subratllat';

  @override
  String get readerTextSelected => 'Text seleccionat';

  @override
  String get readerSearchInDocument => 'Cerca al document';

  @override
  String get readerContents => 'Continguts';

  @override
  String get readerHighlights => 'Subratllats';

  @override
  String get readerNoHighlights => 'Encara no hi ha cap subratllat';

  @override
  String get readerSettings => 'Configuració de lectura';

  @override
  String get readerThemeOriginal => 'Original';

  @override
  String get readerThemePaper => 'Paper';

  @override
  String get readerThemeQuiet => 'Tranquil';

  @override
  String get readerThemeCalm => 'Calma';

  @override
  String get readerThemeNight => 'Nit';

  @override
  String get readerFontSystem => 'Sistema';

  @override
  String get readerFontSerif => 'Serif';

  @override
  String get readerFontSans => 'Sans';

  @override
  String get readerFontMono => 'Mono';

  @override
  String get readerJustify => 'Justifica';

  @override
  String get readerBold => 'Negreta';

  @override
  String get readerScroll => 'Desplaçament';

  @override
  String get readerInvertColors => 'Inverteix els colors';

  @override
  String get readerMarkRead => 'Marca com a llegit';

  @override
  String get readerReload => 'Torna a carregar';

  @override
  String get readerFontBook => 'Llibre';

  @override
  String get readerLinkFailed => 'No s\'ha pogut obrir aquest enllaç';

  @override
  String get readerFitPage => 'Ajusta a la pàgina';

  @override
  String get readerFitWidth => 'Ajusta a l\'amplada';

  @override
  String get readerFitHeight => 'Ajusta a l\'alçada';

  @override
  String get readerZoom => 'Zoom';

  @override
  String get readerReadNextIssue => 'Llegeix el número següent';

  @override
  String get readerPdfWrongPassword => 'Aquesta contrasenya no obre aquest PDF';

  @override
  String get shufflePickBadge => 'AJUDA\'M A TRIAR';

  @override
  String shufflePickProgress(int current, int total) {
    return 'Pregunta $current de $total';
  }

  @override
  String shufflePickProgressShort(int current, int total) {
    return '$current de $total';
  }

  @override
  String get shufflePickYourAnswers => 'LES TEVES RESPOSTES';

  @override
  String get shufflePickChange => 'Canvia';

  @override
  String shufflePickQuestionCaption(int number) {
    return 'PREGUNTA $number';
  }

  @override
  String get shufflePickTypeTitle => 'Pel·lícula o sèrie?';

  @override
  String get shufflePickTypeSub =>
      'Tria\'n una o deixa que sigui qualsevol de les dues.';

  @override
  String get shufflePickMovie => 'Una pel·lícula';

  @override
  String get shufflePickShow => 'Una sèrie';

  @override
  String get shufflePickEither => 'Qualsevol de les dues';

  @override
  String get shufflePickAnythingGoes => 'Tant se val';

  @override
  String get shufflePickMovieOrShow => 'Pel·lícula o sèrie';

  @override
  String shufflePickMovieCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString pel·lícules',
      one: '1 pel·lícula',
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
      other: '$countString sèries',
      one: '1 sèrie',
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
      other: '$countString títols',
      one: '1 títol',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickLibraryTitle => 'Quina biblioteca?';

  @override
  String get shufflePickLibrarySubMovies =>
      'Només es mostren les biblioteques amb pel·lícules.';

  @override
  String get shufflePickLibrarySubShows =>
      'Només es mostren les biblioteques amb sèries.';

  @override
  String get shufflePickLibrarySubBoth =>
      'Només es mostren les biblioteques amb pel·lícules o sèries.';

  @override
  String get shufflePickAllLibraries => 'Totes les biblioteques';

  @override
  String get shufflePickGenreTitle => 'Tens algun gènere en ment?';

  @override
  String get shufflePickGenreSub => 'Tria\'n un o deixa-ho obert.';

  @override
  String get shufflePickAnyGenre => 'Qualsevol gènere';

  @override
  String get shufflePickTimeTitle => 'Quant de temps tens?';

  @override
  String get shufflePickTimeSub => 'Només triarem pel·lícules que hi encaixin.';

  @override
  String get shufflePickTimeShort => 'Menys de 90 minuts';

  @override
  String get shufflePickTimeShortHint => 'Alguna cosa ràpida';

  @override
  String get shufflePickTimeNormal => 'Unes 2 hores';

  @override
  String get shufflePickTimeNormalHint => 'Una nit de cinema normal';

  @override
  String get shufflePickTimeLong => 'Una epopeia';

  @override
  String get shufflePickTimeLongHint => 'Les llargues són benvingudes';

  @override
  String get shufflePickDoesntMatter => 'Tant se val';

  @override
  String get shufflePickAnyLength => 'Qualsevol durada';

  @override
  String get shufflePickSeenTitle => 'Ja l\'has vista?';

  @override
  String get shufflePickSeenSub =>
      'Limita\'t a les noves o torna a una de les teves preferides de sempre.';

  @override
  String get shufflePickSomethingNew => 'Alguna cosa nova';

  @override
  String get shufflePickSomethingNewHint => 'No l\'he vista';

  @override
  String get shufflePickRewatch => 'Una per tornar a veure';

  @override
  String get shufflePickRewatchHint => 'Una preferida de sempre';

  @override
  String get shufflePickSeenOrNot => 'Vist o no';

  @override
  String get shufflePickProgressTitle => 'Alguna cosa nova o continuar veient?';

  @override
  String get shufflePickProgressSub =>
      'Comença una sèrie nova o reprèn-ne una.';

  @override
  String get shufflePickStartNew => 'Comença alguna cosa nova';

  @override
  String get shufflePickStartNewHint => 'Sèries que no has començat';

  @override
  String get shufflePickKeepWatching => 'Continua veient';

  @override
  String get shufflePickKeepWatchingHint => 'Reprèn on ho vas deixar';

  @override
  String get shufflePickNewOrStarted => 'Nou o començat';

  @override
  String get shufflePickSurprise => 'Sorprèn-me';

  @override
  String get shufflePickPicked => 'TRIAT PER A TU';

  @override
  String get shufflePickClosest => 'COINCIDÈNCIA MÉS PROPERA';

  @override
  String shufflePickRelaxed(int count, String answers) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Res no coincidia amb totes les respostes, així que aquesta proposta no té en compte les teves respostes de $answers.',
      one:
          'Res no coincidia amb totes les respostes, així que aquesta proposta no té en compte la teva resposta de $answers.',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickRelaxSeen => 'ja l\'he vista';

  @override
  String get shufflePickRelaxProgress => 'nou o començat';

  @override
  String get shufflePickRelaxTime => 'temps';

  @override
  String get shufflePickRelaxGenre => 'gènere';

  @override
  String get shufflePickRelaxLibrary => 'biblioteca';

  @override
  String shufflePickAnd(String first, String second) {
    return '$first i $second';
  }

  @override
  String get shufflePickMoreInfo => 'Més informació';

  @override
  String get shufflePickNotThisOne => 'Aquest no';

  @override
  String get shufflePickShuffleAgain => 'Torna a barrejar';

  @override
  String get shufflePickStartOver => 'Torna a començar';

  @override
  String shufflePickCount(int current, int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: 'Proposta $current de $totalString coincidències',
      one: 'Proposta $current d\'1 coincidència',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickAlsoFits => 'TAMBÉ ENCAIXA';

  @override
  String get shufflePickInProgress => 'En curs';

  @override
  String get shufflePickNothing => 'No hi ha res per triar';

  @override
  String get shufflePickLoadFailed =>
      'No s\'ha pogut carregar des del servidor.';

  @override
  String get subtitleSyncTitle => 'Sincronitza amb l\'àudio';

  @override
  String get subtitleSyncAction => 'Sincronitza';

  @override
  String get subtitleSyncReset => 'Restableix la temporització';

  @override
  String get subtitleSyncOriginalTiming => 'Temporització original';

  @override
  String get subtitleSyncHint =>
      'El servidor escolta l\'àudio i desplaça els subtítols perquè hi coincideixin. En un vídeo llarg, això pot trigar uns minuts.';

  @override
  String get subtitleSyncQueued => 'S\'està esperant el servidor';

  @override
  String get subtitleSyncAnalyzing => 'S\'està escoltant l\'àudio';

  @override
  String get subtitleSyncMatching => 'S\'estan ajustant els subtítols';

  @override
  String get subtitleSyncAlreadySynced =>
      'Els subtítols ja coincideixen amb l\'àudio.';

  @override
  String get subtitleSyncNoMatch =>
      'Aquests subtítols no coincideixen amb l\'àudio. Probablement són d\'una altra versió.';

  @override
  String get subtitleSyncNoAudio =>
      'El servidor no pot llegir l\'àudio d\'aquest vídeo.';

  @override
  String get subtitleSyncUnavailable =>
      'Ara mateix el servidor no pot sincronitzar els subtítols. Torna-ho a provar més tard.';

  @override
  String get subtitleSyncChanged =>
      'Els subtítols han canviat mentre es sincronitzaven. Torna-ho a provar.';

  @override
  String get subtitleSyncFailed =>
      'No s\'han pogut sincronitzar els subtítols.';

  @override
  String get subtitleSyncResetDone =>
      'S\'ha restaurat la temporització original.';

  @override
  String get subtitleSyncError =>
      'No s\'ha pogut connectar amb la sincronització de subtítols del servidor.';

  @override
  String get subtitleSyncForbidden =>
      'Aquest compte no pot sincronitzar subtítols.';

  @override
  String subtitleSyncSynced(String offset) {
    return 'Sincronitzats ($offset)';
  }

  @override
  String get subtitleSyncStillRunning =>
      'El servidor encara està sincronitzant. La nova temporització es mostrarà la pròxima vegada que es carreguin els subtítols.';

  @override
  String get favoriteMoviesRow => 'Pel·lícules preferides';

  @override
  String get favoriteSeriesRow => 'Sèries preferides';

  @override
  String get favoriteEpisodesRow => 'Episodis preferits';

  @override
  String get favoritePeopleRow => 'Persones preferides';

  @override
  String get favoriteArtistsRow => 'Artistes preferits';

  @override
  String get favoriteMusicVideosRow => 'Vídeos musicals preferits';

  @override
  String get favoriteAlbumsRow => 'Àlbums preferits';

  @override
  String get favoriteSongsRow => 'Cançons preferides';

  @override
  String get imdbListsTitle => 'Llistes d\'IMDb';

  @override
  String get imdbListsSubtitle => 'Ordena les files dels rànquings d\'IMDb.';

  @override
  String get tmdbListsTitle => 'Llistes de TMDB';

  @override
  String get tmdbListsSubtitle => 'Ordena les files dels rànquings de TMDB.';

  @override
  String get tmdbListsNeedsKey =>
      'Cal configurar una clau d\'API de TMDB a la configuració de Moonbase per fer servir aquesta funció.';

  @override
  String get seerrRowsTitle => 'Files de Seerr';

  @override
  String get seerrRowsSubtitle =>
      'Configura les fileres de descoberta de Seerr.';

  @override
  String get customRowsTitle => 'Files personalitzades';

  @override
  String get customRowsSubtitle =>
      'AVANÇAT: configura files d\'inici personalitzades a partir de diverses fonts.';

  @override
  String get mediaTypeBadgesTitle => 'Insígnies de tipus de mitjà';

  @override
  String get mediaTypeBadgesSubtitle =>
      'Mostra les etiquetes PEL·LÍCULA / SÈRIE a les targetes externes de les files d\'inici';

  @override
  String get refreshCustomRowsTitle => 'Actualitza les files personalitzades';

  @override
  String get refreshCustomRowsSubtitle =>
      'Força una actualització completa de la memòria cau de les files personalitzades.';

  @override
  String get refreshCustomRowsProgressTitle =>
      'S\'estan actualitzant les files personalitzades';

  @override
  String get refreshCustomRowsProgressBody =>
      'S\'estan actualitzant les teves files personalitzades i la seva memòria cau...';

  @override
  String get refreshCustomRowsDone =>
      'S\'han actualitzat les teves files personalitzades.';

  @override
  String refreshCustomRowsFailed(String detail) {
    return 'No s\'han pogut actualitzar les files personalitzades: $detail';
  }

  @override
  String get rewatchRowTitle => 'Torna a veure';

  @override
  String get displayRewatchRow => 'Mostra la fila de tornar a veure';

  @override
  String get displayRewatchRowSubtitle =>
      'Mostra la fila de tornar a veure a les seccions d\'inici.';

  @override
  String get rewatchSortDescription =>
      'Tria el mètode d\'ordenació dels elements completats';

  @override
  String get rewatchSortRecentlyWatched => 'Vist recentment';

  @override
  String get rewatchSortRandom => 'Aleatori';

  @override
  String get rewatchIncludeMovies => 'Inclou les pel·lícules';

  @override
  String get rewatchIncludeMoviesSubtitle =>
      'Mostra les pel·lícules vistes a la fila de tornar a veure';

  @override
  String get rewatchIncludeShows => 'Inclou les sèries';

  @override
  String get rewatchIncludeShowsSubtitle =>
      'Mostra les sèries vistes a la fila de tornar a veure';

  @override
  String get rewatchIncludeCollections => 'Inclou les col·leccions';

  @override
  String get rewatchIncludeCollectionsSubtitle =>
      'Mostra les col·leccions vistes a la fila de tornar a veure';

  @override
  String get homeRowKindCollections => 'Fila de col·leccions';

  @override
  String homeRowKindCollectionsFrom(String server) {
    return 'Fila de col·leccions de $server';
  }

  @override
  String get homeRowKindGenres => 'Fila de gèneres';

  @override
  String get homeRowKindPlaylists => 'Fila de llistes de reproducció';

  @override
  String get homeRowKindAudio => 'Fila d\'àudio';

  @override
  String get stillWatchingPromptDescription =>
      'Pregunta si vols continuar mirant després de X episodis consecutius.';

  @override
  String get audioRedetectTitle =>
      'Torna a detectar i aplica la configuració recomanada';

  @override
  String get audioRedetectSubtitle =>
      'Torna a executar la detecció d\'àudio i restableix la configuració recomanada.';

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
